import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parent))

import fixture
from check import check
from generate import generate


class GenerateTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        fixture.build(self.root)

    def read(self, path):
        return (self.root / path).read_text()

    def test_result_is_valid_and_stable(self):
        self.assertTrue(generate(self.root))
        self.assertEqual(generate(self.root), [])
        self.assertEqual(check(self.root), [])

    def test_check_only_changes_nothing(self):
        before = self.read("physics/mech/forces/push/push.md")
        self.assertIn("physics/mech/forces/push/push.md", generate(self.root, check_only=True))
        self.assertEqual(self.read("physics/mech/forces/push/push.md"), before)
        self.assertFalse((self.root / "home.md").exists())

    def test_handwritten_text_is_kept(self):
        path = "physics/mech/forces/push/push.md"
        special = r"My text with \1, \g<0> and $x$."
        fixture.write(self.root / path, self.read(path).replace("Text.", special, 1))
        generate(self.root)
        with open(self.root / path, "a") as note:
            note.write("\nWritten after the links.\n")
        self.assertEqual(generate(self.root), [])
        text = self.read(path)
        self.assertIn(special, text)
        self.assertTrue(text.endswith("\nWritten after the links.\n"))

    def test_edits_inside_generated_parts_are_replaced(self):
        generate(self.root)
        path = self.root / "physics/mech/forces/push/push.md"
        original = path.read_text()
        path.write_text(original.replace("**Law**", "**Wrong**"))
        self.assertEqual(generate(self.root), ["physics/mech/forces/push/push.md"])
        self.assertEqual(path.read_text(), original)

    def test_links_go_both_ways(self):
        generate(self.root)
        push = self.read("physics/mech/forces/push/push.md")
        self.assertIn("**Used to derive:** [Total](../total/total.md)", push)
        self.assertIn("[Cart: Rolling](../../../../objects/cart/situations/cart_rolling.md)", push)
        self.assertIn("**Objects:** [Cart]", push)
        self.assertIn("[Wheel]", push)
        self.assertIn("[Forces](../forces.md)", push)
        self.assertIn("[Dynamics](../../../../fields/field_dynamics.md)", push)
        cart = self.read("objects/cart/cart.md")
        self.assertIn("**Parts:** [Wheel](../wheel/wheel.md)", cart)
        self.assertIn("[Cart_speed](results/cart_speed/cart_speed.md)", cart)
        self.assertIn("### Physics by sector", cart)
        self.assertIn("[Push]", self.read("objects/cart/situations/cart_rolling.md"))
        self.assertIn("[Push]", self.read("physics/mech/forces/forces.md"))
        self.assertIn("[Push]", self.read("fields/field_dynamics.md"))
        self.assertIn("[Cart]", self.read("fields/field_dynamics.md"))
        self.assertIn("**Used in results:** [Cart_speed]",
                      self.read("physics/mech/forces/pull/pull.md"))

    def test_progress_is_honest(self):
        generate(self.root)
        mech = self.read("physics/mech/mech.md")
        self.assertIn("3 of 4 rules done", mech)
        self.assertIn("**Reviewed by a person:** 0 of 3", mech)
        self.assertIn("`later` (planned)", mech)
        self.assertIn("not agreed yet", self.read("physics/heat/heat.md"))
        self.assertIn("2 of 2 derived formulas and results proved", self.read("home.md"))

    def test_tags(self):
        generate(self.root)
        for path, tag in [("physics/mech/forces/push/push.md", "rule, law"),
                          ("objects/cart/results/cart_speed/cart_speed.md", "result, derived"),
                          ("objects/cart/cart.md", "object"), ("home.md", "home"),
                          ("objects/cart/situations/cart_rolling.md", "situation"),
                          ("physics/mech/mech.md", "sector"), ("fields/field_dynamics.md", "field"),
                          ("physics/mech/forces/forces.md", "topic")]:
            self.assertTrue(self.read(path).startswith(f"---\ntags: [{tag}]\n---\n\n# "), path)


if __name__ == "__main__":
    unittest.main()
