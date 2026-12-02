## Purpose

Define a validated SysML v2 structural view of the solar-monitoring system and its operational data boundaries.

## ADDED Requirements

### Requirement: Validated structural architecture model
The project SHALL provide `architecture/architecture.sysml` as a syntactically and semantically valid SysML v2 model that Syside 1.1.0 checks without errors or warnings.

#### Scenario: Syside checks the architecture model
- **WHEN** a developer runs `.venv/bin/syside check architecture/architecture.sysml` from the project root
- **THEN** the command reports no errors or warnings for the model

### Requirement: Operational system decomposition
The model SHALL represent the SmartSolar MPPT, Raspberry Pi Pico acquisition component, Raspberry Pi logging and dashboard host, Mac synchronization host, and local Jupyter analysis as distinct architectural elements.

#### Scenario: Architecture elements are inspected
- **WHEN** a developer reviews the SolarMonitoringSystem decomposition
- **THEN** each documented operational element is represented by a distinct named part or contained component

### Requirement: Data ownership boundaries
The model SHALL represent VE.Direct acquisition from the MPPT through the Pico, USB serial publication to the Raspberry Pi, Raspberry Pi-owned raw and processed storage, read-only dashboard consumption of processed data, Raspberry Pi-to-Mac synchronization, and Mac-local Jupyter analysis.

#### Scenario: Data flow is traced through the model
- **WHEN** a developer follows the modeled connections and flows
- **THEN** the path distinguishes acquisition, storage, dashboard consumption, synchronization, and offline analysis

#### Scenario: Dashboard ownership is inspected
- **WHEN** a developer reviews the dashboard element and its relationships
- **THEN** it consumes processed data without a direct Pico serial connection or a measurement-file write relationship

#### Scenario: Analysis ownership is inspected
- **WHEN** a developer reviews the Jupyter analysis element and its relationships
- **THEN** it consumes Mac-local synchronized data without initiating synchronization or participating in continuous acquisition

### Requirement: Canonical architecture consistency
The model SHALL use `docs/PROJECT.md` as the source of truth for component responsibilities and data-flow semantics.

#### Scenario: Model and project documentation are compared
- **WHEN** a developer compares the model with the documented architecture
- **THEN** the model does not assign persistent storage to the Pico or continuous acquisition responsibility to the Mac
