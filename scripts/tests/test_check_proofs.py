import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parent))

import fixture
from check_proofs import lean_file, problems, proved
from library import load

GOOD = ("'Phybook.x.proof' depends on axioms: [propext,\n Classical.choice, Quot.sound]\n"
        "'Phybook.x.assumptions_possible' does not depend on any axioms\n")


class CheckProofsTests(unittest.TestCase):
    def test_finds_every_proof(self):
        with tempfile.TemporaryDirectory() as temp:
            fixture.build(Path(temp))
            lib = load(Path(temp))
            self.assertEqual(sorted(proved(lib)), ["cart_speed", "total"])
            code = lean_file(lib, proved(lib))
            self.assertIn("import objects.cart.results.cart_speed.Proof", code)
            self.assertIn("example : Phybook.total.statement := Phybook.total.proof", code)

    def test_standard_axioms_are_allowed(self):
        self.assertEqual(problems(["x"], GOOD), [])

    def test_other_axioms_are_reported(self):
        for axiom in ("sorryAx", "Lean.ofReduceBool", "my_law"):
            errors = problems(["x"], GOOD.replace("propext", axiom))
            self.assertEqual(errors, [f"Phybook.x.proof: uses {axiom}"])

    def test_missing_reports_are_errors(self):
        self.assertEqual(len(problems(["x", "y"], GOOD)), 2)


if __name__ == "__main__":
    unittest.main()
