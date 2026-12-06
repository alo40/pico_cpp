## 1. Focused voltage page

- [x] 1.1 Add a `/voltage` response to the existing dashboard HTTP handler
  without changing the main dashboard or read-only data endpoints.
- [x] 1.2 Build the voltage page controls for recorded-day selection and native
  start/end time selection, including live and historical status states.
- [x] 1.3 Reuse the existing full-snapshot and incremental live-row protocol;
  implement `Today (live)` auto-follow from midnight through the latest sample
  until a user edits either time control.

## 2. Time-filtered voltage rendering

- [x] 2.1 Filter browser-held samples by the logger-local timestamp clock using
  inclusive minute bounds; render distinct invalid-range, empty-slot, and
  unavailable-data states.
- [x] 2.2 Render one responsive high-DPI Canvas with a shared selected-slot
  time axis and two independently scaled stacked voltage bands.
- [x] 2.3 Draw reduced battery samples as a labeled solid red trace and reduced
  PV samples as a labeled dashed blue trace, retaining per-pixel extrema and
  readable gridlines and value labels at narrow widths.

## 3. Verification

- [x] 3.1 Extend dashboard tests to cover the `/voltage` route and its rendered
  controls and visual-series contract.
- [x] 3.2 Run the dashboard syntax check and unit tests, then validate the
  OpenSpec change strictly.
- [ ] 3.3 Manually verify live auto-follow, fixed time slots, historical-day
  selection, invalid and empty ranges, and desktop/mobile rendering at
  `/voltage`.
- [ ] 3.4 Update `docs/PROJECT.md` after implementation and relevant
  verification pass.
