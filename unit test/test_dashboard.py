from datetime import date, datetime, timezone
from http.server import ThreadingHTTPServer
import importlib.util
from pathlib import Path
import tempfile
from threading import Thread
import unittest
from urllib.request import urlopen


SCRIPT_PATH = Path(__file__).resolve().parents[1] / "scripts" / "dashboard.py"
SPEC = importlib.util.spec_from_file_location("dashboard", SCRIPT_PATH)
DASHBOARD = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(DASHBOARD)


NOW = datetime(2026, 9, 12, 12, 0, tzinfo=timezone.utc)


def now_provider():
    return NOW


def write_csv(root, text, day=NOW.date()):
    path = DASHBOARD.current_csv_path(root, day)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text)


HEADER = "timestamp,sequence,battery_mv,panel_mv,battery_ma,panel_w\n"
ROW_1 = "2026-09-12T00:00:01+00:00,1,13210,18470,840,15\n"
ROW_2 = "2026-09-12T00:00:02+00:00,2,13220,18480,850,16\n"


class DashboardTests(unittest.TestCase):
    def test_current_day_snapshot_uses_valid_rows(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_csv(root, HEADER + ROW_1)
            payload = DASHBOARD.dashboard_payload(root, now_provider)

            self.assertTrue(payload["snapshot"])
            self.assertEqual(payload["day"], "2026-09-12")
            self.assertEqual(payload["samples"][0]["panel_w"], 15)

    def test_missing_or_empty_csv_has_no_samples(self):
        with tempfile.TemporaryDirectory() as directory:
            payload = DASHBOARD.dashboard_payload(Path(directory), now_provider)
            self.assertEqual(payload["samples"], [])

    def test_malformed_final_row_is_ignored(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_csv(root, HEADER + ROW_1 + "2026-09-12T00:00:03+00:00,3,broken")
            payload = DASHBOARD.dashboard_payload(root, now_provider)
            self.assertEqual([sample["sequence"] for sample in payload["samples"]], [1])

    def test_incremental_response_contains_only_new_rows(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_csv(root, HEADER + ROW_1 + ROW_2)
            payload = DASHBOARD.dashboard_payload(root, now_provider, "2026-09-12", "1")
            self.assertFalse(payload["snapshot"])
            self.assertEqual([sample["sequence"] for sample in payload["samples"]], [2])

    def test_incremental_response_after_pico_restart_uses_row_offset(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            restart_rows = (
                "2026-09-12T00:00:03+00:00,1,13230,18490,860,17\n"
                "2026-09-12T00:00:04+00:00,2,13240,18500,870,18\n"
            )
            write_csv(root, HEADER + ROW_1 + ROW_2 + restart_rows)
            payload = DASHBOARD.dashboard_payload(root, now_provider, "2026-09-12", "3")

            self.assertFalse(payload["snapshot"])
            self.assertEqual([sample["sequence"] for sample in payload["samples"]], [2])

    def test_old_client_day_receives_replacement_snapshot(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_csv(root, HEADER + ROW_1)
            payload = DASHBOARD.dashboard_payload(root, now_provider, "2026-09-11", "99")
            self.assertTrue(payload["snapshot"])
            self.assertEqual([sample["sequence"] for sample in payload["samples"]], [1])

    def test_available_days_are_valid_and_newest_first(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            write_csv(root, HEADER, date(2026, 9, 10))
            write_csv(root, HEADER, date(2026, 9, 11))
            path = root / "data" / "processed"
            (path / "vedirect_not-a-day.csv").write_text(HEADER)
            (path / "session.csv").write_text(HEADER)

            self.assertEqual(DASHBOARD.available_days(root), ["2026-09-11", "2026-09-10"])

    def test_historical_day_is_always_a_full_snapshot(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            historical_day = date(2026, 9, 11)
            historical_row = "2026-09-11T00:00:01+00:00,1,13210,18470,840,15\n"
            write_csv(root, HEADER + historical_row, historical_day)
            payload = DASHBOARD.dashboard_payload(
                root, now_provider, "2026-09-12", "99", historical_day.isoformat()
            )

            self.assertTrue(payload["snapshot"])
            self.assertEqual(payload["day"], "2026-09-11")
            self.assertEqual([sample["sequence"] for sample in payload["samples"]], [1])

    def test_chart_page_includes_axes_and_metric_scales(self):
        self.assertIn("const ticks = [min, (min + max) / 2, max]", DASHBOARD.PAGE)
        self.assertIn("field === 'battery_ma' || field === 'panel_w'", DASHBOARD.PAGE)
        self.assertIn("context.fillText(midpoint", DASHBOARD.PAGE)

    def test_voltage_route_and_page_controls(self):
        with tempfile.TemporaryDirectory() as directory:
            server = ThreadingHTTPServer(
                ("127.0.0.1", 0), DASHBOARD.make_handler(Path(directory), now_provider)
            )
            thread = Thread(target=server.serve_forever, daemon=True)
            thread.start()
            try:
                with urlopen(f"http://127.0.0.1:{server.server_port}/voltage") as response:
                    self.assertEqual(response.status, 200)
                    self.assertEqual(response.read().decode(), DASHBOARD.VOLTAGE_PAGE)
            finally:
                server.shutdown()
                thread.join()
                server.server_close()

        page = DASHBOARD.VOLTAGE_PAGE
        self.assertIn('id="start" type="time"', page)
        self.assertIn('id="end" type="time"', page)
        self.assertIn("clockSeconds(sample.timestamp) <= slot.end", page)
        self.assertIn("end: end + 59", page)
        self.assertIn("autoEnd", page)
        self.assertIn("'#ff6b6b'", page)
        self.assertIn("'#5aa9ff'", page)
        self.assertIn("context.setLineDash(dash)", page)


if __name__ == "__main__":
    unittest.main()
