## Why

The current SysML model records components and connections but does not explain why those components exist, which functions they perform, or how project requirements trace to the deployed system. Refining it with the layered pattern demonstrated by the repository examples will make the architecture useful for design review rather than only a validated topology.

## What Changes

- Reorganize `architecture/architecture.sysml` into five explicit layers: general vocabulary, requirements, functional behavior, logical design, and deployed product context.
- Model the SmartSolar MPPT as an external source at the monitoring-system boundary.
- Define the principal data items and directed functional handoffs from VE.Direct reception through local analysis.
- Add requirements for valid-only publication, Mac-independent logging, read-only dashboard access, and local-only notebook analysis.
- Trace requirements to functions and allocate functions to the Pico, Raspberry Pi, dashboard, synchronization host, and Jupyter components.
- Preserve the existing firmware, host behavior, processed CSV schema, and single-file SysML scope.
- Validate the refined model with Syside 1.1.0, treating warnings as errors.

## Capabilities

### New Capabilities

- `layered-sysml-architecture`: A validated, layered SysML v2 architecture that traces project requirements through functions and logical components to the deployed solar-monitoring configuration.

### Modified Capabilities

None.

## Impact

- Replaces the organization and detail level of `architecture/architecture.sysml`.
- Uses `architecture/examples/Model_Mini_All.sysml` as the primary structural pattern and the Turtle example for traceability conventions.
- Uses `docs/PROJECT.md` and the implemented data path as the source of truth.
- Does not change firmware, Python scripts, services, data files, or runtime dependencies.
