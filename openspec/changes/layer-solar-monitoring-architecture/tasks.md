## 1. Establish The Layered Model

- [x] 1.1 Replace the flat model organization with the five-package `Solar_General`, `Solar_Requirements`, `Solar_Functional`, `Solar_Design`, and `Solar_Product` skeleton inside `SolarMonitoringArchitecture`.
- [x] 1.2 Define the distinct data items for VE.Direct input, validated measurements, Pico USB rows, Pi raw records, Pi processed rows, and synchronized Mac-local copies.
- [x] 1.3 Run Syside with warnings as errors and correct diagnostics in the general layer before proceeding.

## 2. Model Requirements And Functions

- [x] 2.1 Define identified requirements with statements, rationales, and subjects for valid-only publication, Mac-independent logging, read-only dashboard access, and local-only notebook analysis.
- [x] 2.2 Define technology-independent actions with typed inputs and outputs for acquisition, validation, publication, raw retention, processed-row creation, local display, dashboard presentation, synchronization, and analysis.
- [x] 2.3 Connect the actions with directed flows that preserve raw-data provenance, Raspberry Pi timestamp ownership, and separate raw and processed synchronization paths.
- [x] 2.4 Add a traceability context that allocates every modeled requirement to the functions that answer it.
- [x] 2.5 Run Syside with warnings as errors and correct diagnostics in the requirements and functional layers.

## 3. Model Design And Deployment

- [x] 3.1 Define logical Pico, Raspberry Pi, storage, dashboard, Mac synchronization, local-copy, and Jupyter components with ports and interfaces matching the functional item types.
- [x] 3.2 Allocate or perform every modeled function on its responsible logical component and preserve Raspberry Pi and Mac host ownership boundaries.
- [x] 3.3 Define the deployed product context with the SmartSolar MPPT outside the monitoring system and connect it only through the VE.Direct boundary.
- [x] 3.4 Add product-context satisfaction claims for the applicable monitoring requirements.

## 4. Verify The Architecture

- [x] 4.1 Run `.venv/bin/syside check architecture/architecture.sysml --warnings-as-errors` and resolve every diagnostic.
- [x] 4.2 Trace valid and invalid VE.Direct blocks through requirements, functions, and the Pico allocation to confirm only valid complete measurements can be published.
- [x] 4.3 Compare the model against `docs/PROJECT.md` and the implemented logger/synchronization paths to confirm timestamp, storage, dashboard, synchronization, and notebook ownership.
- [x] 4.4 Inspect the final diff to confirm the change is limited to the architecture model and its OpenSpec task state.
