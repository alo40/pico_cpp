## Purpose

Provide a read-only detailed voltage view for comparing battery and PV trends
over a selected interval from a retained or live daily measurement record.

## ADDED Requirements

### Requirement: Detailed voltage dashboard access
The system SHALL provide a read-only detailed voltage dashboard alongside the
existing main dashboard. It SHALL not modify measurement files, acquisition,
or logger operation.

#### Scenario: Detailed dashboard opens
- **WHEN** a trusted-LAN user requests the detailed voltage dashboard URL
- **THEN** the system SHALL return a voltage-focused dashboard interface

### Requirement: Daily record selection
The detailed voltage dashboard SHALL offer `Today (live)` and all available
daily processed CSV dates in newest-first order. A selected recorded date SHALL
display its valid measurements as a static view.

#### Scenario: User selects a recorded day
- **WHEN** a user selects an available recorded date
- **THEN** the dashboard SHALL display battery and PV voltage data from that
  date without live polling

#### Scenario: User returns to today
- **WHEN** a user selects `Today (live)`
- **THEN** the dashboard SHALL load the current local day's valid measurements
  and incorporate appended valid rows without requiring a page reload

### Requirement: Time slot selection
The detailed voltage dashboard SHALL provide start and end time controls for a
same-day interval. The plotted horizontal range SHALL represent the requested
slot boundaries, including periods with no valid samples.

#### Scenario: User selects a valid time slot
- **WHEN** a user provides a start time that is not later than the end time
- **THEN** the dashboard SHALL display only samples within that inclusive slot
  and label the shared time axis with that slot's boundaries

#### Scenario: User provides an invalid time slot
- **WHEN** a user provides an end time earlier than the start time
- **THEN** the dashboard SHALL show a validation message and SHALL not plot the
  invalid interval

#### Scenario: Time slot contains no samples
- **WHEN** a valid selected time slot contains no valid measurements
- **THEN** the dashboard SHALL report that no samples exist in the selected
  slot

### Requirement: Live interval default and update behavior
For `Today (live)`, the initial time slot SHALL run from midnight through the
latest valid sample. The slot end SHALL advance with later samples until the
user changes the end-time control. A manually selected time slot SHALL remain
unchanged while live rows arrive.

#### Scenario: Live dashboard initially opens
- **WHEN** `Today (live)` has valid measurements and the user has not changed
  the time controls
- **THEN** the dashboard SHALL display midnight through the latest valid sample

#### Scenario: Live data arrives before user changes the end time
- **WHEN** a later valid sample is appended while the default live interval is
  active
- **THEN** the dashboard SHALL extend the displayed interval through that sample

#### Scenario: User fixes a live time slot
- **WHEN** a user changes either time control while viewing `Today (live)`
- **THEN** later live samples SHALL not alter the selected time slot

### Requirement: Stacked distinguishable voltage plots
The dashboard SHALL render battery voltage and PV voltage in separate stacked
plot bands within one responsive canvas. Both bands SHALL share the selected
time axis and each SHALL use an independently padded voltage scale. Battery
voltage SHALL use a solid red trace and PV voltage SHALL use a dashed blue
trace, with persistent text labels identifying each trace.

#### Scenario: Voltage measurements are displayed
- **WHEN** the selected slot contains valid battery and PV voltage measurements
- **THEN** the dashboard SHALL render both series against the same selected time
  interval while keeping their vertical scales independent

#### Scenario: Viewer distinguishes voltage series
- **WHEN** the dashboard renders the voltage plots
- **THEN** each series SHALL remain identifiable through both its text label and
  its color and line-style combination

#### Scenario: Narrow viewport is displayed
- **WHEN** the detailed voltage dashboard is viewed on a narrow viewport
- **THEN** the canvas and controls SHALL remain visible and usable without
  horizontal page scrolling
