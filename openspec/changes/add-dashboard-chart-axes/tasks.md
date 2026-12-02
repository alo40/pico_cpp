## 1. Canvas value axes

- [x] 1.1 Calculate a bounded plot rectangle and three labeled value ticks for
  each chart, including a safe range when all values are equal.
- [x] 1.2 Render aligned Y-axis labels and subtle horizontal gridlines before
  drawing the existing reduced measurement strokes.
- [x] 1.3 Apply padded automatic ranges to voltage charts and zero-inclusive
  ranges to battery-current and panel-power charts.

## 2. Canvas time axes

- [x] 2.1 Render midnight, interval midpoint, and live/historical end labels
  within the horizontal plot rectangle.
- [x] 2.2 Preserve the existing full interval and point-reduction behavior
  while mapping measurements to the new plot rectangle.

## 3. Verification

- [x] 3.1 Run the dashboard Python tests and syntax check.
- [ ] 3.2 Manually verify live and historical charts on desktop and narrow
  mobile layouts, including narrow voltage ranges, zero-only power, and
  one-direction current.
