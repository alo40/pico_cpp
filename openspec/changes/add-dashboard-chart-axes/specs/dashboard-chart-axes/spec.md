## Purpose

Make live and historical dashboard charts readable by displaying meaningful
numeric and time axes that match each chart's represented measurement range.

## ADDED Requirements

### Requirement: Charts display labeled value axes
The dashboard SHALL display a vertical value axis for each battery voltage,
panel voltage, battery current, and panel power chart. Each axis SHALL show at
least a low, midpoint, and high labeled value with the chart's displayed unit,
and horizontal gridlines SHALL align with the labeled values.

#### Scenario: Measurements are displayed
- **WHEN** a chart has valid measurements
- **THEN** its plotted values, value labels, and gridlines SHALL share the same
  vertical scale without overlapping the measurement trace

### Requirement: Chart scales fit their measurement type
Voltage charts SHALL use an automatically calculated range with visible space
above and below the recorded voltage values. Battery-current and panel-power
charts SHALL include zero in their displayed vertical range.

#### Scenario: Voltage changes within a narrow range
- **WHEN** voltage measurements occupy a narrow non-zero range
- **THEN** the chart SHALL show their variation using a padded automatic scale
  rather than a fixed nominal system-voltage range

#### Scenario: Current or power has one direction only
- **WHEN** all displayed current or power values are positive or all are
  negative
- **THEN** the chart SHALL still display the zero reference on its value axis

### Requirement: Charts display labeled time axes
The dashboard SHALL display time labels for the start, midpoint, and end of the
interval represented by every chart. The start label SHALL be local midnight;
the live-view end label SHALL identify the current end of live data, and a
historical-view end label SHALL identify the final sample time.

#### Scenario: Live chart is updated
- **WHEN** a live chart receives valid measurements
- **THEN** its time axis SHALL show midnight, an interval midpoint, and a live
  end label aligned to the represented time range

#### Scenario: Historical chart is displayed
- **WHEN** a historical day is selected
- **THEN** its time axis SHALL show midnight, an interval midpoint, and the
  historical final-sample time
