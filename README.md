# RecordingStudioMetrics

Shared metrics and analytics for Recording Studio recordables and ordinary Active Record models. Define a metric once, then execute it from Admin, API, jobs, host dashboards, and named MCP tools.

This gem is the calculation engine. It does not render charts, authenticate callers, or own recordable business logic. Upgrade notes live in `UPGRADING.md`.

Companion pins used by the dummy host: Recording Studio dummy GitHub tag `v7.17.0`, Accessible dummy GitHub tag `v0.70.0`, Root Switchable dummy GitHub tag `v0.22.1`, API dummy GitHub tag `v1.33.0`, Moveable dummy GitHub tag `v6.1.1` (`require: false`, for API), Icons dummy GitHub tag `v0.5.0` (`require: false`, for Moveable), Admin dummy GitHub tag `v2.34.1`, Orderable dummy GitHub tag `v0.12.4` (`require: false`, for Admin), Logs dummy GitHub tag `v0.9.0`, Trashable dummy GitHub tag `v1.3.4` (`require: false`), Cache dummy GitHub tag `v0.10.0`, FlatPack dummy GitHub tag `v0.5.42`.

## Architecture

- **Definitions** — registered in the gem that owns the model (`RecordingStudioMetrics.register`).
- **Calculations** — `RecordingStudioMetrics.execute` runs one identifier against a trusted context.
- **Presentation** — Admin, host views, or agents format the result. This gem returns JSON-ready result objects, not chart library config.
- **API exposure** — opt-in. Registration never publishes an endpoint.

## Installation

```ruby
gem "recording_studio_metrics", github: "bowerbird-app/RecordingStudio_metrics"
```

```bash
bundle install
bin/rails generate recording_studio_metrics:install
```

## Configuration

```ruby
RecordingStudioMetrics.configure do |config|
  config.default_timezone = "UTC"
  config.max_timeseries_buckets = 400
  config.max_reporting_period = 366.days
  config.cache_enabled = true
  config.default_cache_ttl = 5.minutes
  config.layout = nil
end
```

`layout` defaults to `nil`. A `nil` setting uses `RecordingStudio.configuration.layout`, then `recording_studio/default_layout`. Pass a layout name, `false`, or a callable that accepts `controller:`. `RecordingStudio::Layout.accept` validates the value. Call `recording_studio_layout` from the controller. Do not hard-code `layout "recording_studio/default_layout"`.

## Registering metrics

Recordable-owning gems register from their own initializer. Do not put business-specific metrics in this gem, and do not patch models.

Simple:

```ruby
RecordingStudioMetrics.register(:members, model: Member, scope_attribute: :workspace_id) do
  count :total, title: "Total members"
end

result = RecordingStudioMetrics.execute(
  "members.total",
  context: RecordingStudioMetrics::Context.new(actor: current_user, scope: :root, workspace_id: workspace.id)
)
result.value
```

Complex (child recordings, no N+1):

```ruby
RecordingStudioMetrics.register(:projects, model: Project, scope_attribute: :workspace_id) do
  custom :with_images, result_type: :scalar do |relation, _context|
    relation.where(id: ProjectImage.select(:project_id)).distinct.count
  end
end
```

`scope_value:` chooses which already-authorized context value is compared to `scope_attribute`. The default `:workspace_id` uses `Context#resolved_workspace_id` (`workspace_id`, else the root or access recording's recordable id). Pass `:root_recording_id` when the table is keyed by the root recording's id (`root_recording.id`), as RecordingStudio_logs summaries are. That opt-in still reads from the trusted context; it does not take ids from filters or callers. Other values raise `ArgumentError` at registration. If the opt-in is set and the context has no root recording, Metrics does not fall back to `workspace_id`; execution fails closed unless an `authorized_relation` is already on the context.

Custom calculators receive the already-authorized relation. Use that relation. Do not start from `Model.all`.

## Standard types

`count`, `sum`, `average`, `breakdown`, `timeseries`, plus `custom`. Measurement and grouping stay separate: a time series can count rows or sum a field (`measurement: :sum`).

Filters must be declared. Unknown names, unknown operators, and undeclared columns are rejected. Values are bound as query parameters.

Time series use half-open windows (`start` inclusive, `end` exclusive) and chronological buckets. Count and sum zero-fill empty buckets unless the metric sets `fill_gaps: false`, which omits those buckets. Timestamp columns use timezone-aware `date_trunc` on PostgreSQL in the request timezone, or `bucket_timezone:` when the metric pins one (for example `"UTC"`). `date` columns truncate the calendar value with no timezone (`date_trunc(interval, column::timestamp)::date`). Their filter runs from the calendar day of `start_at` through the day that contains `end_at`, and stops on `end_at`'s own day when that instant is midnight, so coarser buckets do not pull in days outside the window. `start_at` and `end_at` accept a time or a string parsed in the request timezone; a string that does not parse, a non-time value, or an invalid timezone raises `RecordingStudioMetrics::Errors::InvalidDateRange`. Missing periods for averages stay empty (`nil`), not a fake zero. Creation-in-period is not the same as population-at-end-of-period; set `semantics:` when you mean the latter. Population-at-end counts treat `deleted_at` (or `removal_column:`, such as `trashed_at`) as the instant the row left the population.

## Scope and authorization

Trusted `RecordingStudioMetrics::Context` only. Scope is never taken from metric filters or API query params.

| Scope | Required |
| --- | --- |
| `recording` | access recording or authorized relation |
| `root` | root recording, workspace id, or authorized relation |
| `site` | `site_authorized: true` |

Missing actor/system identity, scope, or workspace isolation fails closed. Root metrics never include other workspaces. Site metrics require an explicit site flag.

## Discovery

```ruby
RecordingStudioMetrics.definitions
RecordingStudioMetrics.find("members.total")
RecordingStudioMetrics.for_resource(:members)
RecordingStudioMetrics.discover(context: context, api: :admin)
RecordingStudioMetrics.discover(context: context, api: :admin, resource: :members)
```

Discovery does not calculate. `discover(api:)` returns only metrics exposed to that named API. `resource:` limits the catalog to one resource; the API catalog takes `filters[resource]=members`.

Each catalog entry includes `unit`, `group_by`, `supported_intervals`, `default_interval`, `date_range` (`supported`, `max_period_seconds`, `max_buckets`), `timezone` (the configured default; the `timezone` query param overrides it), and `freshness`. Registrations may set `group_by:`, `min_group_size:`, and `freshness:`. Without them `group_by` is empty and freshness reflects cache settings.

## Grouping

```ruby
count :total, group_by: %i[country status]
RecordingStudioMetrics.execute("members.total", context: context, group_by: "country")
```

`group_by` (API query param of the same name) must be one of the metric's catalog `group_by` columns, otherwise `InvalidGroupBy` (422). It works on count, sum, average, and created-during-period time series, with `from`/`to`/`interval` and filters. The result keeps the ungrouped `value` or `data` and adds `group_by`, `groups` (`[{ key:, value: }]`, or `[{ key:, data: [...] }]` for time series), and `other`.

Pass `labels:` when a group key needs a display name. The callable receives the kept values and the grouped column, and returns a Hash of raw value to string. Each row is matched on the raw value, then on that value as a string. Breakdown `data` rows and `groups` rows include `label` next to `key` when the string is present. Leave a value out, or return a blank string, and that row has no `label`. Metrics does not query other tables. Without `labels:`, the row hashes stay the same. `other` has no `label`. `labels:` is accepted on a breakdown, and on a count, sum, average, or created-during-period time series that declares `group_by:`. Any other metric raises `ArgumentError` at registration.

```ruby
breakdown :by_version,
          field: :terms_version_id,
          labels: ->(values, _column) { Version.where(id: values).pluck(:id, :title).to_h }
# [{ key: "a1-uuid", label: "v2.1", value: 12 }, { key: "b2-uuid", value: 4 }]
```

Privacy: groups with fewer rows than `config.min_group_size` (default 5; per-metric `min_group_size:`) are merged into `other` (`{ groups: <merged group count>, value: }` or `{ groups:, data: }`) without their keys. Count and sum merge by addition and average by row-weighted mean, so kept groups plus `other` equal the total. For time series the threshold uses each group's rows across the whole requested period.

## API integration

Optional. Requires RecordingStudio_api. Endpoints are GET-only. RS_API v0.7.0 matches registered routes by HTTP verb as well as path.

```ruby
RecordingStudioMetrics.expose_to_api("members.total", api: :admin)
RecordingStudioMetrics::Api.register!(api: :admin)
```

Handlers only call `discover` / `execute` and raise RS_API error classes for 404 / 403 / 422. See `docs/companion-changes.md` for remaining companion hooks.

Execute query params: `filters`, `interval`, `group_by`, `start` (aliases: `from`, `start_at`), `end` (aliases: `to`, `end_at`), `timezone`. If `start` and `from` (or `end` and `to`) are both provided with different values, the request fails with `InvalidDateRange`.

Site-wide models (no workspace column) stay denied over the API unless the owning gem passes its own access check at registration:

```ruby
RecordingStudioMetrics.register(
  :users,
  model: User,
  blast_radius: :site,
  api_authorize: ->(context) {
    RecordingStudioAccessible.authorized?(
      actor: context.actor,
      recording: context.access_recording,
      role: :view
    )
  }
) do
  count :total, title: "Everyone on the site", expose: { api: [:admin] }
end
```

`api_authorize` stays on the registering gem. Metrics does not teach Accessible or Admin auth. The hook receives the RS_API request context. Falsy denies with 403 and hides the metric from discovery. Truthy on a `blast_radius: :site` resource grants site scope for that call. Omit it and `Context.from_api` behaves as before.

## MCP integration

Optional. Requires RecordingStudio_mcp on the host. This gem does not depend on it. When MCP is loaded, `RecordingStudioMetrics::McpCopy.register!` names the catalog endpoints after `Api.register!(api:)`.

```ruby
RecordingStudioMetrics::Api.register!(api: :operations)
RecordingStudioMcp.register_server(:operations, api: :operations) do
  include_tools *RecordingStudioMetrics::McpCopy.tool_names
end
```

`McpCopy.tool_names` is `operations_metrics_index` and `operations_metrics_show`. Pass `api: :admin` or `api: :public` when the catalog lives on that named API. Hyphenated per-metric names (`users-total`) still come from MCP's catalog tools. Scope still comes from the trusted Context on the connection, not from tool arguments.

## Admin integration

Optional result adapters. `RecordingStudioMetrics::Admin` maps an Admin (or host) context into `execute` and formats scalars / `{ name:, data: [{ x:, y: }] }` series. It does not authorize Admin, build Admin widgets, or check Accessible. Admin's mount gate stays Accessible. The gem or host that owns the screen registers widgets with Admin:

```ruby
RecordingStudioAdmin.register_widget(
  RecordingStudioAdmin::Widget.new("metrics.members.total", blast_radius: :root) do
    type :number
    title "Total members"
    value RecordingStudioMetrics::Admin.summary_value("members.total")
  end
)
```

`chart_series` returns `[{ name:, data: [{ x:, y: }, ...] }]`, the point shape ApexCharts 3.45.1 plots. Host screens can also use `summary_value`, `chart_series_proc`, and `attach_filters(..., only:)` against the existing Screen `summary` / `chart` / `widget` / `filter` API. Chosen screen filter values are passed into `execute`. Screen has no `metric_card` / `metric_chart` hook yet; do not monkey-patch Screen.

## Caching

Works without RecordingStudio_cache. When that gem is loaded and the context has a Recording, fetches use `RecordingStudioCache.fetch` with vary: identifier, definition version, authorization scope, filters, interval, timezone. Site-wide metrics without a Recording fall back to `Rails.cache`. Metrics may set `cache_for: 5.minutes` or `cacheable: false`. Cached values are only as fresh as the TTL.

## Performance

Prefer SQL aggregates. Bound reporting windows. Index `created_at` and workspace/root foreign keys used in filters. Custom metrics should `COUNT(DISTINCT parent.id)` when joining children.

## Testing

```bash
bundle exec rake test
bundle exec rake test:all
```

Dummy login: `admin@admin.com` / `Password`. Dummy GitHub tags are listed at the top of this README.
