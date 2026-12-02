## Context

`scripts/dashboard.py` draws the four dashboard charts with native Canvas. The
current renderer plots reduced measurement strokes and prints only the minimum,
maximum, midnight, and final endpoint labels. See `proposal.md` and the
`dashboard-chart-axes` specification for the required presentation.

## Goals / Non-Goals

**Goals:**
- Make the graph scale and represented time interval legible in the existing
  live and historical views.
- Preserve the complete dataset and current point-reduction behavior.
- Keep the dashboard dependency-free and read-only.

**Non-Goals:**
- Add interactive zooming, panning, hover tooltips, or a charting library.
- Change the processed CSV schema, acquisition, logger, or dashboard API.
- Infer battery state of charge, irradiance, or other unmeasured quantities.

## Decisions

### Use three evenly spaced value ticks and matching gridlines

Each chart will display low, midpoint, and high tick values with horizontal
gridlines at those values. Three ticks fit the compact two-column mobile layout
while showing enough scale context. More tick marks would crowd the 150 px
mobile canvases; min/max-only labels do not provide an axis.

### Use a hybrid range policy

Voltage ranges will be calculated from their displayed values plus a small
margin. Battery current and panel power will expand their data range to include
zero before adding any needed degenerate-range margin. This preserves voltage
detail while making charge/discharge and generation/no-generation direction
readable.

Fixed nominal voltage ranges were rejected because they would conceal the
small changes that the dashboard is intended to show. Fully automatic ranges
for current and power were rejected because a one-sided series would hide its
zero reference.

### Label the actual represented time interval

The horizontal axis will show local midnight, the calculated midpoint between
midnight and the final represented sample, and the existing live `now` or
historical final-sample label. The plotted horizontal mapping already uses this
same interval, so labels and data remain consistent for partial days.

### Reserve a plot rectangle before drawing data

The renderer will define left, right, top, and bottom margins for axis text,
then draw gridlines and measurement strokes inside the remaining rectangle.
This avoids overlap without adding responsive DOM elements or separate charts.

## Risks / Trade-offs

- [Automatic scale changes between days] → Present labels with consistent
  units and retain the latest-value cards for direct comparison.
- [Small mobile canvas can crowd labels] → Use exactly three ticks and compact
  `HH:MM` time labels within fixed plot margins.
- [All values are equal] → Expand the computed range around that value so the
  trace, ticks, and gridlines remain visible.

## Migration Plan

Deploy as a normal dashboard script update. Existing browser clients receive
the new Canvas rendering on page reload; no data migration or rollback action
beyond restoring the prior script is required.
