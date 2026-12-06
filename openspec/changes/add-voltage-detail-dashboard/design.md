## Context

See proposal.md for motivation and `specs/voltage-detail-dashboard/spec.md` for
the behavior contract. `scripts/dashboard.py` already serves the dashboard and
read-only daily-data endpoints. Its browser client owns the complete selected
day's valid samples, so selecting a time slot does not require a new endpoint
or a second server process.

## Goals / Non-Goals

**Goals:**
- Reuse the existing server, daily data source, live polling, and day discovery.
- Keep a chosen time slot stable and make both voltage trends readable at
  desktop and narrow viewport widths.
- Preserve current dashboard behavior at `/`.

**Non-Goals:**
- Change the processed CSV schema, logger, Pico firmware, service unit, or
  existing dashboard page.
- Add cross-day ranges, saved filters, zoom/pan gestures, chart libraries, or
  server-side time-range queries.

## Decisions

### Serve a focused page at `/voltage`

The existing HTTP handler will return a second embedded page at `/voltage`,
while `/`, `/api/data`, and `/api/days` retain their current behavior. The new
page will use the same full snapshot and incremental live-row protocol as the
main dashboard.

A separate script, port, or service would duplicate validation, day selection,
and deployment behavior without providing a user benefit.

### Filter the browser-held samples by logger-local clock text

The page will offer native `<input type="time">` controls. It will compare the
`HH:MM:SS` portion of each stored ISO timestamp to a start bound of `HH:MM:00`
and an end bound of `HH:MM:59`, making selected minutes inclusive. This retains
the source timestamp's logger-local clock and avoids browser-local timezone
conversion.

The default state begins at `00:00`. While viewing `Today (live)`, an
auto-follow flag sets the end control to the latest sample's minute after each
update. Changing either time control clears that flag. Historical selection
loads its static snapshot and retains the current controls.

Fixed time presets and server-side range parameters were rejected: native
controls cover arbitrary same-day intervals with less UI and no API change.

### Draw stacked independent bands in one Canvas

One responsive high-DPI Canvas will reserve a shared X-axis and divide the
remaining plot space into battery and PV bands. Each band calculates a padded
range from only its visible samples and draws its own three value labels and
horizontal gridlines. The shared X transform maps the requested start and end
boundaries, so gaps remain gaps rather than stretching the observed samples.

Battery uses a solid red stroke and PV a dashed blue stroke. Each band receives
a persistent text title, so meaning is not conveyed by color alone. The
existing per-pixel extrema reduction will be applied independently to each
visible voltage series, retaining short-lived extrema without drawing every
daily point.

An overlaid shared scale was rejected because the PV range would flatten small
battery changes. Dual-axis overlay was rejected because a visual crossing would
not represent equal voltage.

### Render explicit empty and invalid states

If the end time precedes the start time, the page will show a validation message
and leave the plot empty. A valid range with no samples will instead show a
no-samples message. Existing unavailable-data handling remains distinct from
both states.

## Risks / Trade-offs

- [Minute-resolution controls cannot select sub-minute slots] -> The logger
  normally records about once per second; native minute controls are sufficient
  for the focused browser view.
- [A selected slot can contain many daily samples] -> Retain per-pixel extrema
  reduction for each band.
- [Live samples have an unexpected timestamp offset] -> Use the timestamp's
  stored clock component, not the browser clock, for filtering and labels.
- [Automatic scale changes while new live rows arrive] -> This correctly keeps
  the selected interval legible; users can freeze a time slot by editing either
  control.

## Migration Plan

1. Deploy the updated existing dashboard script through the current service
   workflow; no service-unit change is needed.
2. Open `/voltage` on the trusted LAN and verify live and historical ranges,
   narrow viewport layout, invalid ranges, and empty slots.
3. Roll back by restoring the prior dashboard script and restarting only the
   dashboard service; the logger and stored CSV files are unaffected.
