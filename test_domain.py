import sys
from pathlib import Path
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parent))
from domain import evaluate

class DomainTests(unittest.TestCase):
    def test_case_1(self):
        self.assertEqual(evaluate(4, 5), 'low')

    def test_case_2(self):
        self.assertEqual(evaluate(5, 5), 'normal')

    def test_invalid(self):
        with self.assertRaises(ValueError):
            evaluate(-1, 5)

if __name__ == '__main__':
    unittest.main()
