import unittest
from pathlib import Path
from check_transcript import check, EXPECTED

LOG = (Path(__file__).resolve().parents[1]/"evidence/pari-2.19.1-linux.txt").read_text()

class TranscriptTests(unittest.TestCase):
    def test_valid(self):
        self.assertEqual(check(LOG), EXPECTED)
    def test_missing_row(self):
        with self.assertRaises(ValueError):
            check(LOG.replace("ROW 1349 7 1009 1051 302 801 431 491\n", ""))
    def test_missing_ideal(self):
        with self.assertRaises(ValueError):
            check(LOG.replace("IDEAL_OK 1349\n", ""))
    def test_modified_symbol(self):
        with self.assertRaises(ValueError):
            check(LOG.replace("431 491", "431 1", 1))
    def test_error_with_success_marker(self):
        with self.assertRaises(ValueError):
            check(LOG.replace("UNIT_OK", "*** error\nUNIT_OK"))
    def test_missing_success(self):
        with self.assertRaises(ValueError):
            check(LOG.replace("BSD114_VERIFY_ALL_OK", ""))
