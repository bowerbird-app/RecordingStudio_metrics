# Companion gem changes

RecordingStudioMetrics integrates only through extension points the companion gems already expose. This run does not open PRs on those repositories.

## RecordingStudio_api (v1.33.0)

Done here: `RecordingStudioMetrics::Api.register!(api:)` calls `RecordingStudioApi.register_endpoint` for GET-only `metrics` and `metrics/:resource/:name`. Handlers call `discover` / `execute`. Unknown, unauthorized, and invalid-filter errors are raised as `RecordingStudioApi::NotFoundError`, `AuthorizationError`, and `InvalidActionInputError` so `ApiController` maps them to 404 / 403 / 422. The dummy pin is GitHub tag `v1.33.0` (`~> 1.33`). Gemspec floors are unchanged: Recording Studio `>= 7.7`, Accessible `>= 0.50`, Moveable `>= 5.0`, `< 7.0`, Logs `>= 0.8.0`, and Trashable `>= 0.17.0`. The dummy pins Moveable `v6.1.1` and Icons `v0.5.0` with `require: false`.

API 1.26 requires `root_type` on every API, including public. The dummy sets `root_type: Workspace` in `config/recording_studio_api.yml`.

API 1.31 reads response field types from `output_keys` or the field. A field that passes `openapi:` raises `ConfigurationError`. This gem registers no recordable types and no fields. The `openapi:` hash passed to `register_endpoint` is endpoint documentation (summary, description, tags, query parameters) and stays valid. `returns:` stays unset, so lookup keeps the generic object schema.

1. Dispatch registered endpoints by HTTP verb as well as path. **Done in RS_API v0.6.7+** (`registered_endpoint_request_match` uses `match(path:, http_verb:)`). Metrics stays GET-only by registration, not because the dispatcher ignores the verb.

## RecordingStudio_mcp

Done here: `RecordingStudioMetrics::McpCopy` calls `register_tool` for each catalog endpoint the host registered (`{api}_metrics_index`, `{api}_metrics_show`). Hosts include `*RecordingStudioMetrics::McpCopy.tool_names` (operations names by default). MCP is optional; the gemspec does not depend on it. Hyphenated catalog metric tools stay in the MCP gem.

Needed from the API gem:

2. Optional: a documented hook to attach OpenAPI query parameters for filters/interval/start/end without putting that logic in each handler. (This gem currently passes an `openapi[:parameters]` array on the execute endpoint.)
3. Optional: `RegisteredEndpointsController` support for handler `{ json:, status: }` results. Status codes currently require raising the API error classes above.

## RecordingStudio_admin (v2.34.1)

Done here: `RecordingStudioMetrics::Admin` converts results into scalar values and `{ name:, data: [{ x:, y: }] }` series. It does not construct `RecordingStudioAdmin::Widget` or authorize Admin. The dummy host builds Admin widgets with Admin's Widget API and `summary_value` / `chart_series_proc`. `Admin.attach_filters(screen, identifier, only:)` maps chosen metric filters onto `Screen.filter` and passes chosen filter values into `execute`. The dummy app registers a `MetricsAnalyticsScreen` that uses those public APIs. The dummy pin is GitHub tag `v2.34.1`. Admin `v2.34.1` also loads RecordingStudio_logs and RecordingStudio_orderable. The dummy pin for Logs is GitHub tag `v0.9.0`. The dummy pin for Orderable is GitHub tag `v0.12.4` (`require: false`).

Needed from the Admin gem:

1. `RecordingStudioAdmin::Screen.metric_card(identifier, **)` and `metric_chart(identifier, **)` DSL methods that call the metrics execution service. Screen currently has `summary`, `chart`, `widget`, and `query` only.
2. Optional: a first-class filter bridge so a declared metric filter can be attached as a screen filter without copying filter metadata by hand. (`Admin.attach_filters(..., only:)` is the host-side workaround.)

## RecordingStudio_cache (v0.10.0)

Done here: when Cache is loaded and the context has a Recording (`id` + `root_recording_id`), fetches use `RecordingStudioCache.fetch` with a vary hash that includes metric id, definition version, authorization scope, filters, interval, and timezone.

The dummy pin is GitHub tag `v0.10.0`. Hosts with access should add the gem.

Needed from the Cache gem:

1. A non-recording fetch API for site-wide metrics (no Recording object). Site-wide metrics currently fall back to `Rails.cache` so we do not invent a fake recording key.

## Recording Studio core

No core change is required to register metrics. Recordable-owning gems call `RecordingStudioMetrics.register` from their own initializers. When a grouped metric's keys are opaque (ids, UUIDs), the owning gem passes `labels:` on that definition. Follow-up work in gems such as RecordingStudio_terms_and_conditions adopts this hook. Metrics does not resolve those records itself.
