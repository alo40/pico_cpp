## Context

See `proposal.md` for motivation. The current model is a flat structural topology with item and connection definitions. `Model_Mini_All.sysml` demonstrates a compact five-layer progression, while the Turtle example demonstrates requirement allocation and function-to-design traceability. `docs/PROJECT.md` remains authoritative for system responsibilities and data semantics.

## Goals / Non-Goals

**Goals:**

- Make one measurement traceable from external VE.Direct input through validation, publication, storage, synchronization, and local analysis.
- Separate requirements, technology-independent functions, logical design, and deployed occurrences.
- Preserve the distinctions between raw received bytes, published measurement values, Pi-timestamped processed rows, and synchronized copies.
- Keep the model small enough to review as a single file and validate with the installed Syside 1.1.0 CLI.

**Non-Goals:**

- Modeling MPPT charge-control behavior, the physical panel and battery, detailed C/Python source modules, systemd lifecycle, dashboard presentation, notebook calculations, or every VE.Direct parser field.
- Changing runtime behavior, adding generated views, introducing a custom SysML library, or copying either example wholesale.
- Adding operating-mode state machines before the project has a concrete state-based architecture question.

## Decisions

### Use five nested packages in one root package

The root `SolarMonitoringArchitecture` package will contain `Solar_General`, `Solar_Requirements`, `Solar_Functional`, `Solar_Design`, and `Solar_Product`. This follows the Mini example while retaining one independently checkable file.

Alternative considered: split each layer into a separate file. Rejected because the current model is small and the request explicitly favors a basic, approachable architecture document.

### Treat the MPPT as an external actor

The monitoring system begins at the VE.Direct receiving interface. `SmartSolarMPPT` appears in the product context and connects to the monitoring system, but monitoring requirements are not allocated to it.

Alternative considered: include the MPPT as an internal subsystem. Rejected because this repository neither implements nor controls its charging behavior.

### Model data semantics as distinct item definitions

The general layer will distinguish at least `VEDirectBlock`, `ValidatedMeasurement`, `PicoUSBRow`, `RawSerialRecord`, `ProcessedMeasurementRow`, and synchronized raw/processed copies. `ProcessedMeasurementRow` will expose the documented fields and make timestamp ownership explicit in documentation.

Alternative considered: reuse one generic measurement item throughout. Rejected because it hides the transformations and incorrectly suggests that MPPT input, Pi raw files, processed CSV, and Mac copies are the same artifact.

### Express behavior with actions and directed flows

The functional layer will define actions for receiving, validating, publishing, retaining raw input, producing processed rows, displaying local data, presenting dashboard data, synchronizing retained data, and analyzing local data. Typed action parameters and directed flows will expose transformations and prevent component connections from standing in for behavior.

Alternative considered: keep only structural connections. Rejected because connections answer who can communicate, not what transformation occurs or who owns the result.

### Trace requirements in a dedicated context

Requirements will have stable short IDs, statements, rationales, and subjects. A traceability context will allocate each requirement to relevant functions. The design layer will allocate or perform those functions on Pico, Raspberry Pi logger/storage, dashboard, Mac synchronization, and Jupyter components.

Alternative considered: place satisfaction claims only in the deployed product context. Rejected because satisfaction alone does not explain which function answers each requirement.

### Separate logical design from deployment

The design layer defines reusable component roles, ports, and interfaces. The product layer creates the deployed monitoring system plus external MPPT and records requirement satisfaction. Raspberry Pi-owned logger, stores, and dashboard will remain visibly grouped; Mac-owned synchronization, local copies, and Jupyter will remain visibly grouped.

Alternative considered: represent every service and store as root-level peers. Rejected because it obscures host ownership and makes the Mac appear necessary for continuous acquisition.

### Use only standard SysML v2 constructs supported by Syside

The implementation will validate incrementally with warnings treated as errors. It will prefer packages, definitions, usages, requirements, actions, items, ports, interfaces, allocations, and satisfaction relationships already demonstrated by the examples.

Alternative considered: add custom table or diagram views. Rejected because the example view library is not bundled and is unnecessary for the architecture contract.

## Risks / Trade-offs

- [The model duplicates prose from `docs/PROJECT.md`] -> Keep documentation concise and model only semantics needed for traceability and ownership.
- [Requirement constraints become artificial or uncheckable] -> Use textual statements and structural traceability unless a real model attribute supports a meaningful constraint.
- [Directed functional flows and design interfaces drift apart] -> Use matching item types and verify each function is allocated to the component exposing the corresponding interface.
- [The model grows beyond a basic architecture document] -> Limit the first refinement to the documented end-to-end data path and four core operational boundaries.

## Migration Plan

1. Replace the flat model with the five-layer package skeleton and validate it.
2. Add general items and requirements, validating after each layer.
3. Add functional actions, parameters, flows, and requirement allocations.
4. Add logical parts, interfaces, function allocations, and host ownership.
5. Add the deployed product context with the external MPPT and satisfaction claims.
6. Run Syside with warnings treated as errors and compare the final trace against `docs/PROJECT.md`.

Rollback is a normal source revert because this change modifies architecture documentation only.
