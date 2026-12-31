# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.12.0] - 2026-12-31

### Changed
- Root and dummy Gemfiles pin Recording Studio `v7.17.0` (`~> 7.17`) and FlatPack `v0.5.42` (`~> 0.5`). Dummy companions: Accessible `v0.70.0`, API `v1.33.0`, Moveable `v6.1.1`, Icons `v0.5.0`, Admin `v2.34.1`, Orderable `v0.12.4` (`require: false`, required by Admin 2.34), Logs `v0.9.0`, Trashable `v1.3.4`, Cache `v0.10.0`, and Root Switchable `v0.22.1`.
- These are development and test GitHub pins. Runtime gemspec floors stay `recording_studio` `>= 7.0`, `< 8.0`. Metric registration, `execute`, API exposure, and Admin helper contracts are unchanged.
- Security: lockfile-only dependency updates (action_text-trix 2.1.21, bootsnap 1.27.1, crass 1.0.10, kamal 2.13.0, nokogiri 1.20.0, rdoc 8.2.0, simplecov 1.3.3).

### Upgrade notes
- Pin `recording_studio_metrics`, `~> 0.12.0`. No migration in this gem.
- Hosts that load Recording Studio 7.17 need FlatPack `>= 0.5.19`. Hosts that load Admin 2.34 also need Orderable `>= 0.12.4`, `< 1.0`.

## [0.11.1] - 2026-12-16

### Changed
- Dummy app now pins RecordingStudio_api `v1.31.0`.
- Root and dummy lockfiles bump `rack` to `3.2.9`, `websocket-driver` to `0.9.2`, and `websocket-extensions` to `0.3.0` for Bundler Audit (PR #37).
- No gem code changes.

### Upgrade notes
- Pin `recording_studio_metrics`, `~> 0.11.1`. No migration.
- Metric registration, `execute`, API exposure, and Admin helper contracts are unchanged.

## [0.11.0] - 2026-11-25

### Added
- Named Recording Studio MCP tools for the catalog endpoints when the host loads `recording_studio_mcp`: `operations_metrics_index` and `operations_metrics_show` by default (`include_tools *RecordingStudioMetrics::McpCopy.tool_names`). `tool_names(api: :admin)` and `tool_names(api: :public)` match `Api.register!(api:)`. `RecordingStudioMetrics::McpCopy` owns MCP titles, descriptions, input copy, and outputs. MCP stays optional.

### Changed
- OpenAPI summaries and parameter descriptions on the metrics endpoints are REST wording. Agent-facing copy lives in `McpCopy`.
- Root and dummy lockfiles use `puma` `8.1.3`. Dummy also uses `net-ssh` `7.3.10` and `brakeman` `8.1.1`. `.ruby-version` is `3.3.14`.

### Upgrade notes
- Pin `recording_studio_metrics`, `~> 0.11.0`. No migration.
- Metric `execute`, filters, grouping, and GET-only API behaviour are unchanged.
- Hyphenated catalog metric tool names (`users-total`) still come from Recording Studio MCP. Named endpoint tools keep `operations_metrics_index` / `operations_metrics_show` (and the same pattern for other named APIs).
- Hosts that load MCP include `*RecordingStudioMetrics::McpCopy.tool_names` on the operations server after `Api.register!(api: :operations)`. Use `tool_names(api: :admin)` when the catalog is on the admin API.
- See `UPGRADING.md`.

## [0.10.0] - 2026-11-19

### Changed
- Root and dummy Gemfiles pin Recording Studio `v7.8.0` (`~> 7.8`) and FlatPack `v0.2.0` (`~> 0.2`). Dummy companions: Accessible `v0.55.0`, API `v1.19.0`, Moveable `v6.0.3`, Icons `v0.4.2`, Admin `v2.19.1`, Logs `v0.8.2`, Trashable `v1.2.3`, Cache `v0.7.1`, and Root Switchable `v0.16.1`.
- The dummy importmap drops the `flat_pack/heroicons` pin. `test/dummy/install_page.html` drops that pin and the `flat-pack--icon` controller. Metric registration and `execute` are unchanged.

### Upgrade notes
- Hosts MUST run the Recording Studio 7.4, 7.5 and 7.7 migrations if they have not.
- flat_pack 0.2.0 is supported; hosts moving to 0.2 must remove the manual `flat_pack/heroicons` importmap pin and any `flat-pack--icon` controller registration.
- The gemspec still requires `recording_studio` `>= 7.0`, `< 8.0`. Hosts on FlatPack 0.1.x can stay there.

## [0.9.2] - 2026-11-18

### Changed
- Root and dummy Gemfiles pin Recording Studio `v7.7.1` and FlatPack `v0.1.378`. Dummy companions: Accessible `v0.54.0`, API `v1.15.0`, Moveable `v6.0.1`, Icons `v0.4.1`, Admin `v2.19.0`, Logs `v0.8.1`, and Trashable `v1.2.0`. Cache stays `v0.7.0`. Root Switchable stays `v0.16.0`.
- Dummy `config/recording_studio_api.yml` is a minimal `shared: {}` file so API 1.15 can boot. Metric registration and `execute` are unchanged.

### Upgrade notes
- See `UPGRADING.md`. The gemspec still requires `recording_studio` `>= 7.0`, `< 8.0`. Hosts that load API 1.15 also need Recording Studio `>= 7.7` and Accessible `>= 0.50`.

## [0.9.1] - 2026-11-17

### Changed
- Root and dummy Gemfiles pin the latest GitHub release of each companion: Recording Studio `v7.4.0`, FlatPack `v0.1.377`, Accessible `v0.45.1`, API `v1.2.1`, Moveable `v6.0.0`, Icons `v0.4.0`, Admin `v2.18.0`, Logs `v0.8.0`, Trashable `v1.0.0`, Cache `v0.7.0`, and Root Switchable `v0.16.0`. Metric registration and `execute` are unchanged.
- Root and dummy lockfiles use `puma` `8.1.1`. `8.0.2` is the version in the Puma advisories fixed in `8.0.3`.

## [0.9.0] - 2026-11-15

### Changed
- Require `recording_studio` `>= 7.0`, `< 8.0`. Root and dummy Gemfiles pin tag `v7.0.0`. FlatPack stays `v0.1.366`.
- Dummy companions that cannot resolve core 7 move with it: Accessible `v0.43.1`, Admin `v2.16.0`, Trashable `v0.16.1`, Root Switchable `v0.15.1`. API stays `v0.23.1`, Moveable `v4.1.1`, Icons `v0.2.1`, Logs `v0.7.4`, Cache `v0.6.3`.
- `RecordingStudio.root_recording_for` only finds a root. Seeds and tests that create a root call `RecordingStudio.create_root_recording!`. The dummy `authorize_write` allows that create when `root_recording` is nil. Later writes still need a role on the root.
- Seeds look up kept child recordings with `RecordingStudio::Recording.kept`. Trashable 0.16 no longer defines `recording_studio_trashable_kept_sql`.
- Dummy lockfile updates `msgpack` to `1.8.7`.

### Upgrade notes
- See `UPGRADING.md`. Hosts on Recording Studio 6.x need 7.0.0 before this gem. Paths that created a root by looking it up call `create_root_recording!` and allow that write when `root_recording` is nil.

## [0.8.0] - 2026-11-06

### Changed
- Metrics stays a thin counter. `RecordingStudioMetrics::Admin` no longer checks for or builds `RecordingStudioAdmin::Widget`. Hosts and owning gems register Admin widgets with Admin, then call `summary_value` / `chart_series_proc`.
- Admin adapters autoload; the gem boot path no longer requires Admin.
- `api_authorize` remains a per-resource hook on `register`. Metrics does not teach Accessible or Admin auth.
- Dummy and root lockfiles pin Recording Studio tag `v6.5.0`. Dummy companions: Accessible `v0.24.2`, API `v0.18.4`, Moveable `v4.1.1`, Icons `v0.2.1`, Logs `v0.7.4`, Trashable `v0.12.3`. Admin stays `v2.8.2`.
- Dummy `config.authorize_write` uses Accessible (`:edit` on the root; Access writes via `AccessCreationContext` or `:admin`). Not `actor.present?`.

### Upgrade notes
- See `UPGRADING.md`. Replace `RecordingStudioMetrics::Admin.widget` with `RecordingStudioAdmin::Widget.new` plus `summary_value` / `chart_series_proc`.

## [0.7.3] - 2026-11-05

### Changed
- Root and dummy lockfiles use Rails `8.1.4.1`. Rack stays `3.2.8`, Loofah `2.25.3`, Nokogiri `1.19.7`, `rails-html-sanitizer` `1.7.2`. Dummy `net-ssh` stays `7.3.8`.

### Upgrade notes
- See `UPGRADING.md`. Metric, API, and Admin call contracts are unchanged.

## [0.7.2] - 2026-11-04

### Changed
- Dummy and root lockfiles pin Recording Studio tag `v6.3.0` and FlatPack tag `v0.1.341`.
- Dummy companion pins: Accessible `v0.24.0`, API `v0.17.1`, Logs `v0.7.2`, Trashable `v0.12.0`, Cache `v0.6.1`, Root Switchable `v0.11.3`, Admin `v2.8.2`.
- Dummy API stays on `v0.17.1`: `v0.18.1` needs `recording_studio_moveable` `~> 4.0`, which is not on RubyGems and is not a dummy Gemfile gem.
- Stop tracking `test/dummy/coverage/` (already gitignored as `coverage/`).
- Dummy Root Switchable initializer leaves `config.layout` unset. Tag `v0.11.3` rejects `:application_layout`.
- Root and dummy lockfiles use Loofah `2.25.3`, Nokogiri `1.19.7`, and `rails-html-sanitizer` `1.7.2`.

### Upgrade notes
- See `UPGRADING.md`. Metric, API, and Admin call contracts are unchanged. Gemspec still requires `recording_studio` `>= 6.1.0`. Hosts that want the dummy’s companion set should match these GitHub tags.

## [0.7.1] - 2026-11-02

### Changed
- Dummy host pins Logs at tag `v0.7.1` and no longer uses the Bundler specification shim.
- Dummy root-switch `return_to` checks rescue `ActionController::RoutingError` only.
- Root and dummy lockfiles use Rack `3.2.8`.

### Upgrade notes
- See `UPGRADING.md`. Metric, API, and Admin call contracts are unchanged.

## [0.7.0] - 2026-10-27

### Changed
- Require `recording_studio` `>= 6.1.0`. The dummy pins Recording Studio tag `v6.1.0`, Flatpack `0.1.319`, Admin `v2.7.0`, and Logs `v0.7.0`.
- `RecordingStudioMetrics::Configuration#layout` defaults to `nil` and is validated by `RecordingStudio::Layout.accept`.
- Engine and dummy controllers call `recording_studio_layout`. Dummy pages set `content_for :title` and `:subtitle`, use `flat_pack_page_nav` for back, and `register_page_nav` for the sign-out action.

### Upgrade notes
- See `UPGRADING.md`. Existing metric, API, and Admin calls keep current behaviour.

## [0.6.1] - 2026-10-22

### Added
- Optional register option `scope_value:` (`:workspace_id` default, or `:root_recording_id`).
  It chooses which already-authorized context value is compared to `scope_attribute`.
  Use `:root_recording_id` when the table is keyed by the root recording's id
  (for example RecordingStudio_logs summaries), not the workspace/recordable id.
  That opt-in uses only the root recording's id; it does not fall back to
  `workspace_id`. Other values raise `ArgumentError` at registration.

### Upgrade notes
- Existing metrics keep today's workspace resolution. No action unless a metric
  must filter by `root_recording.id`. See `UPGRADING.md`.

## [0.6.0] - 2026-10-22

### Added
- Per-metric `bucket_timezone:` for time-series rollups. Default is the request/context timezone.
- Per-metric `fill_gaps:` (`true` for count and sum). Set `false` to omit empty buckets instead of filling `0`.
- Per-metric `removal_column:` for population-at-end counts. Default `deleted_at` (pass `trashed_at` for Trashable).
- Definition keys are allowlisted. Unknown options raise `ArgumentError` at registration.

### Changed
- Invalid context timezones and non-time window values raise `RecordingStudioMetrics::Errors::InvalidDateRange`.
- Missing YAML config is still ignored; invalid config raises.
- Install generator no longer injects Tailwind `@source` paths.
- Engine home controller, root route, and unused pages migration are gone.
- Committed `coverage/` output is removed and gitignored.

### Upgrade notes
- See `UPGRADING.md`. Existing registrations keep current behaviour. New options are opt-in.

## [0.5.0] - 2026-10-19

### Changed
- `Admin.chart_series` points are `{ x:, y: }` hashes. ApexCharts 3.45.1 (via Flatpack) treats `[date, value]` pairs as `x=0`, so the chart is empty.

### Upgrade notes
- Callers that read pair points (`point[0]`, `point[1]`) should read `x` and `y`.

### Added
- Catalog entries include `group_by`, `date_range`, `timezone`, and `freshness`.
- Registration options `group_by:` (default `[]`) and `freshness:` (from cache settings).
- `discover(resource:)` and API `filters[resource]`. Unknown catalog filters are rejected.
- Execute `group_by` (Ruby and API). Values must be in the metric's catalog list or `InvalidGroupBy` (422). Allowed on count, sum, average, and created-during-period time series. Registering it on breakdown, custom, or population-at-end series raises `ArgumentError`.
- Results keep the ungrouped total and add `groups` plus `other`.
- Groups smaller than `min_group_size` (default 5) merge into unlabeled `other`.

## [0.4.0] - 2026-10-16

### Added
- Optional `labels:` callable. It receives kept group values and the grouped column, and returns a Hash of raw value to display string. Breakdown `data` and `group_by` `groups` rows include `label` when that string is present. Blank labels are omitted. `other` has no `label`. The callable is not in catalog metadata or `#version`.
- `labels:` is allowed on breakdowns, and on count, sum, average, or created-during-period time series that declare `group_by:`. Other metrics raise `ArgumentError`.

### Upgrade notes
- No host change is required. Pass `labels:` when a group key needs a display name. Callers that only read `key` keep working.

## [0.3.0] - 2026-10-13

### Added
- Metric query params accept `from` as an alias for `start` and `to` as an alias for `end` (API execute endpoint and OpenAPI catalog).
- When both forms are provided with different values, raises `RecordingStudioMetrics::Errors::InvalidDateRange`. Matching values are accepted. Existing `start`/`end` and legacy `start_at`/`end_at` behaviour is unchanged.

## [0.2.2] - 2026-10-09

### Fixed
- Time series on `date` columns include the calendar day of a non-midnight `end_at`, so the default window includes today. The range starts on `start_at`'s calendar day and does not include other days from a week, month, or year bucket.
- `date` columns truncate with `date_trunc(interval, column::timestamp)::date`, so a stored day stays on that day in every timezone. Timestamp columns still use timezone-aware `date_trunc`.
- String `start_at` and `end_at` values are parsed in the request timezone. Unparseable values raise `RecordingStudioMetrics::Errors::InvalidDateRange`.

### Upgrade notes
- Charts of a `date` column now include the day that contains `end_at`, including today when the end is left as the current time, and leave out days before `start_at` or after `end_at`. Each row stays on its own date in every timezone. Timestamp-column series are unchanged.
- Pass a time, or a string parsed in the request timezone, for `start_at` and `end_at`. Values that do not parse raise `InvalidDateRange`.

## [0.2.0] - 2026-10-09

### Added
- Optional `api_authorize:` callable on `RecordingStudioMetrics.register` so an owning gem can apply its own API access check.
- When that callable is truthy for a `blast_radius: :site` resource, API execute and discovery use site scope. Falsy denies with 403 and hides the metric. Resources without the callable are unchanged.

### Upgrade notes
- No host change is required. Site metrics remain denied over the API unless the owning gem passes `api_authorize:`.

## [0.1.0] - 2026-10-08

### Added
- `RecordingStudioMetrics` registry, DSL, execution, discovery, and result contract.
- Standard metric types: count, sum, average, breakdown, time series, and custom calculators.
- Fail-closed authorization context with recording, root/workspace, and site scopes.
- Optional Recording Studio API GET endpoint registration and Admin result adapters.
- Optional cache keys that include authorization scope.
- Dummy host examples for members, projects, and child-image metrics.

### Fixed
- Context workspace/root/recording isolation is always applied; metric `scope:` lambdas run on top of it.
- API discovery, missing recording ids, and Admin site flags fail closed.
- API handlers raise RS_API error classes (404/403/422) instead of returning errors as HTTP 200.
- Breakdown supports sum and average; historical timeseries computes population at end of period.
- PostgreSQL `date_trunc` is isolated behind an adapter; standard metrics wrap database errors.

[Unreleased]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.12.0...HEAD
[0.12.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.11.1...v0.12.0
[0.11.1]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.11.0...v0.11.1
[0.11.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.10.0...v0.11.0
[0.10.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.9.2...v0.10.0
[0.9.2]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.9.1...v0.9.2
[0.9.1]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.9.0...v0.9.1
[0.9.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.8.0...v0.9.0
[0.8.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.7.3...v0.8.0
[0.7.3]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.7.2...v0.7.3
[0.7.2]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.7.1...v0.7.2
[0.7.1]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.6.1...v0.7.0
[0.6.1]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.6.0...v0.6.1
[0.6.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.5.0...v0.6.0
[0.5.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.2.2...v0.3.0
[0.2.2]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.2.1...v0.2.2
[0.2.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/bowerbird-app/RecordingStudio_metrics/releases/tag/v0.1.0
