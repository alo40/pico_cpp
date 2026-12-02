## Why

The dashboard's charts show only minimum and maximum values plus endpoint time
labels, making trend magnitude and timing difficult to judge. Clear axes and
gridlines are needed to interpret live and historical measurements safely.

## What Changes

- Add labeled Y-axis ticks and subtle horizontal gridlines to all dashboard
  charts.
- Add midnight, midpoint, and final-sample/now X-axis labels.
- Use automatic padded scales for voltage and zero-based scales for current and
  panel power.
- Reserve chart margins so labels do not overlap the plotted measurements.

## Capabilities

### New Capabilities
- `dashboard-chart-axes`: Readable, metric-appropriate axes for dashboard
  charts in live and historical views.

### Modified Capabilities
- None.

## Impact

- Affects the native Canvas rendering in `scripts/dashboard.py`.
- Adds focused dashboard rendering tests without changing CSV files, APIs,
  logger behavior, or dependencies.
