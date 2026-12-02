## Context

See `proposal.md` for motivation. The current one-file model has a reserved identifier (`analysis`) and connector declarations that Syside 1.1.0 cannot resolve without diagnostics. `docs/PROJECT.md` defines the authoritative operational boundaries, and the repository already contains Syside 1.1.0 in `.venv`.

## Goals / Non-Goals

**Goals:**

- Produce a small, valid SysML v2 structural model that exposes the system's operational elements and data boundaries.
- Make `.venv/bin/syside check architecture/architecture.sysml` the acceptance check.
- Use names that do not conflict with SysML v2 reserved words or standard-library semantics.

**Non-Goals:**

- Modeling the Pico's internal C modules, VE.Direct parser rules, OLED rendering, systemd services, timing, state behavior, requirements traceability, or physical solar hardware beyond the MPPT boundary.
- Adding a SysML build system, external dependency, generated diagrams, or a second model file.

## Decisions

### Keep one model file and one system definition

`architecture/architecture.sysml` remains the sole model file, with `SolarMonitoringSystem` as the top-level structural definition and one named system usage. This is enough for the current architecture and avoids premature package decomposition.

Alternative considered: separate files for data, deployment, and component structure. Rejected because the model is small and there is no reuse boundary yet.

### Model responsibility-bearing elements, not source modules

The model represents MPPT, Pico acquisition, Raspberry Pi logging/storage, dashboard, Mac synchronization, and Jupyter analysis as architectural elements. Connections and flows express the documented operational handoffs and data ownership restrictions.

Alternative considered: map each C file and Python script directly. Rejected because it would turn a system architecture model into an implementation inventory and duplicate repository documentation.

### Use Syside as the normative validator

The implementation will iteratively use `.venv/bin/syside check architecture/architecture.sysml` and retain only constructs that report zero diagnostics under the installed Syside 1.1.0 release. Names such as `analysis` will be replaced with non-reserved, unambiguous identifiers such as `jupyterAnalysis`.

Alternative considered: validate only against generic SysML v2 examples. Rejected because Syside is available in the project and reports the actual parser and semantic diagnostics used by developers.

### Preserve documented ownership restrictions in relationships

The model will make the Raspberry Pi the writer of raw and processed measurements; it will show the dashboard and Jupyter as consumers. The Mac synchronization element will be separate from Jupyter analysis.

Alternative considered: a single Raspberry Pi component connected directly to the Mac analysis element. Rejected because it erases the dashboard's read-only contract and the synchronization versus analysis separation.

## Risks / Trade-offs

- [Syside accepts a narrower subset of SysML v2 notation than expected] -> Validate after each model revision and prefer the simplest accepted structural notation.
- [A minimal model omits implementation details] -> Retain `docs/PROJECT.md` as the canonical detailed architecture document; extend the model only when a concrete architecture question requires it.
- [Model behavior diverges from the codebase] -> Compare modeled boundaries against `docs/PROJECT.md` and existing firmware/host ownership rules before validation.

## Migration Plan

1. Replace the current model with a Syside-valid structural representation.
2. Run the Syside check from the project root.
3. If validation fails, correct the reported model diagnostics before accepting the change.
4. No runtime deployment, data migration, or rollback procedure is required because this change affects architecture documentation only.
