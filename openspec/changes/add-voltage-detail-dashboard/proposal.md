## Why

The existing dashboard separates battery and panel voltage into small charts,
which makes close inspection across a chosen part of a day awkward. A focused
voltage view should make both trends readable over the same time interval
without adding a second data service or altering logger data.

## What Changes

- Add a read-only `/voltage` dashboard route alongside the existing dashboard.
- Show battery and PV voltage in two stacked plots within one responsive Canvas,
  sharing a selected time interval but using independent voltage scales.
- Provide recorded-day selection and native start/end time controls for any
  same-day time slot.
- Use visually distinct red solid battery and blue dashed PV traces, with
  labels that do not rely on color alone.
- Keep `Today (live)` polling and make its default range midnight through the
  latest available sample; historical views remain static.

## Capabilities

### New Capabilities
- `voltage-detail-dashboard`: Read-only selectable-day and selectable-time
  detailed comparison of battery and PV voltage.

### Modified Capabilities
- None.

## Impact

- Affects `scripts/dashboard.py` and `unit test/test_dashboard.py`.
- Reuses the existing `/api/data` and `/api/days` endpoints, processed CSV
  schema, dashboard service, and standard-library-only runtime.
- Adds no dependencies, data writes, logger changes, ports, or services.
