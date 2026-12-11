# Layered SysML Architecture Specification

## Purpose

Define a layered SysML v2 architecture that explains the solar-monitoring system from requirements through deployed components and preserves its data-ownership boundaries.

## Requirements

### Requirement: Five-layer architecture organization
The architecture model SHALL organize the monitoring system into identifiable general, requirements, functional, design, and product-context layers within one SysML file.

#### Scenario: Reviewer navigates the model
- **WHEN** a reviewer opens `architecture/architecture.sysml`
- **THEN** the reviewer can distinguish shared vocabulary, system requirements, technology-independent functions, logical components and interfaces, and the deployed configuration

### Requirement: Monitoring system boundary
The architecture model SHALL place the SmartSolar MPPT outside the monitoring system and SHALL represent VE.Direct data as the external input to monitoring acquisition.

#### Scenario: External source is inspected
- **WHEN** a reviewer examines the deployed product context
- **THEN** the MPPT is shown as an external source connected to the monitoring system rather than as an internally implemented monitoring component

### Requirement: Valid measurement publication traceability
The architecture model SHALL trace the requirement that only complete, checksum-valid VE.Direct blocks produce published measurements to the validation and publication functions and to the Pico component that performs them.

#### Scenario: Valid block is traced
- **WHEN** a complete VE.Direct block has a valid checksum
- **THEN** the modeled functional path permits a validated measurement snapshot and Pico USB publication

#### Scenario: Invalid block is traced
- **WHEN** a VE.Direct block is incomplete or has an invalid checksum
- **THEN** the modeled requirement and function boundary do not permit that block to produce a published measurement

### Requirement: Continuous edge logging boundary
The architecture model SHALL show that the Raspberry Pi receives Pico USB output and owns persistent raw and processed storage independently of Mac availability.

#### Scenario: Mac is unavailable
- **WHEN** the Mac is disconnected or powered off
- **THEN** the modeled Raspberry Pi logging path remains complete from USB reception to raw and processed storage

### Requirement: Data provenance and timestamp ownership
The architecture model SHALL distinguish received Pico serial bytes, Pico-published measurement values, Raspberry Pi timestamped processed rows, and Mac-local synchronized copies.

#### Scenario: Processed row provenance is inspected
- **WHEN** a reviewer traces a processed CSV row
- **THEN** the Pico owns its sequence and measurement values while the Raspberry Pi logger owns the timezone-aware timestamp and processed-file write

#### Scenario: Raw log provenance is inspected
- **WHEN** a reviewer traces raw logging
- **THEN** the raw data is identified as the serial bytes received by the Raspberry Pi from the Pico rather than the original MPPT wire stream

### Requirement: Read-only visualization and offline analysis boundaries
The architecture model SHALL show the browser dashboard as a read-only processed-data consumer and Jupyter as a consumer of synchronized Mac-local processed data.

#### Scenario: Dashboard relationships are inspected
- **WHEN** a reviewer examines the dashboard interfaces
- **THEN** the dashboard has no direct Pico serial relationship and no measurement-storage write relationship

#### Scenario: Notebook relationships are inspected
- **WHEN** a reviewer examines the analysis interfaces
- **THEN** Jupyter does not initiate synchronization and reads only the synchronized local data copy

### Requirement: Requirement and function allocation
Each modeled architecture requirement SHALL trace to at least one system function, and each system function SHALL be allocated to the logical component that performs it.

#### Scenario: Traceability is reviewed
- **WHEN** a reviewer follows a modeled requirement into the architecture
- **THEN** the model identifies both the answering function and its responsible logical component

### Requirement: Syside validation
The architecture model SHALL pass Syside 1.1.0 validation without errors or warnings.

#### Scenario: Strict model check
- **WHEN** a developer runs `.venv/bin/syside check architecture/architecture.sysml --warnings-as-errors`
- **THEN** Syside reports that all checks passed
