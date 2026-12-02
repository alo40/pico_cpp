## 1. Correct The Model

- [x] 1.1 Replace invalid and reserved identifiers in `architecture/architecture.sysml` with Syside-compatible names.
- [x] 1.2 Correct part, connection, and flow declarations until the structural model has no Syside syntax or semantic diagnostics.

## 2. Refine Architecture Boundaries

- [x] 2.1 Model the MPPT, Pico acquisition, Raspberry Pi logging/storage, dashboard, Mac synchronization, and Jupyter analysis as distinct architectural elements.
- [x] 2.2 Model VE.Direct, USB serial, Raspberry Pi storage, read-only dashboard consumption, synchronization, and Mac-local analysis relationships according to `docs/PROJECT.md`.
- [x] 2.3 Ensure the model preserves Pico, dashboard, Mac, and Jupyter data-ownership boundaries.

## 3. Validate

- [x] 3.1 Run `.venv/bin/syside check architecture/architecture.sysml` and resolve every error and warning.
- [x] 3.2 Review the final model against `docs/PROJECT.md` and confirm the modeled responsibilities and data flow remain consistent.
