## Why

The current `architecture/architecture.sysml` model does not parse cleanly with Syside 1.1.0, reporting six errors and one warning, and it only partially represents the project's documented operational architecture. A validated structural model is needed before the SysML architecture can be extended reliably.

## What Changes

- Correct SysML v2 syntax and semantic errors in the architecture model.
- Refine the model to represent the documented acquisition, persistent storage, read-only dashboard, synchronization, and offline analysis boundaries.
- Represent the principal communication and data-flow relationships without duplicating implementation details from `docs/PROJECT.md`.
- Establish repeatable Syside validation for the model.
- Keep requirements, state machines, detailed firmware internals, and deployment behavior outside this change.

## Capabilities

### New Capabilities

- `sysml-architecture-model`: A SysML v2 structural model of the solar-monitoring system that is consistent with the canonical project architecture and passes Syside validation.

### Modified Capabilities

None.

## Impact

- Affects `architecture/architecture.sysml` and its validation workflow.
- Uses the existing Syside 1.1.0 development environment; no firmware or host runtime behavior changes.
- Treats `docs/PROJECT.md` as the canonical source for modeled system boundaries and responsibilities.
