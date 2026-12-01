import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parent))

import fixture
import yaml
from check import check

PUSH = "physics/mech/forces/push/"
TOTAL = "physics/mech/forces/total/"
CART = "objects/cart/object.yaml"
RESULT = "objects/cart/results/cart_speed/"
LIST = "physics/mech/checklist.yaml"


class CheckTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        fixture.build(self.root)

    def edit(self, path, change):
        data = yaml.safe_load((self.root / path).read_text())
        change(data)
        fixture.dump(self.root / path, data)

    def replace(self, path, old, new):
        text = (self.root / path).read_text()
        self.assertIn(old, text)
        (self.root / path).write_text(text.replace(old, new))

    def expect(self, message):
        errors = check(self.root)
        self.assertTrue(any(message in e for e in errors), f"{message!r} not in {errors}")

    def test_valid_library(self):
        self.assertEqual(check(self.root), [])

    # Rules

    def test_bad_meta(self):
        cases = [
            (lambda d: d.pop("symbols"), "missing symbols"),
            (lambda d: d.update(id="other"), "match its folder name"),
            (lambda d: d.update(kind="guess"), "kind `guess`"),
            (lambda d: d.update(lean_status="maybe"), "lean_status `maybe`"),
            (lambda d: d.update(unit_check="never"), "unit_check `never`"),
            (lambda d: d.update(fields=["magic"]), "field `magic`"),
            (lambda d: d.update(fields=[]), "at least one field"),
            (lambda d: d.update(fields="dynamics"), "must be a list"),
            (lambda d: d.update(topic="cooling"), "must match its folders"),
            (lambda d: d.update(also_in=["magic"]), "also_in sector `magic`"),
            (lambda d: d.update(also_in=["mech"]), "must not repeat"),
            (lambda d: d.update(assumes=[]), "must say what it assumes"),
            (lambda d: d["symbols"]["F"].pop("unit"), "needs a meaning and a unit"),
            (lambda d: d.update(formula="F = m"), "unit check failed"),
            (lambda d: d["symbols"].update(z={"meaning": "z", "unit": "1"}), "not in the formula"),
            (lambda d: d.update(sources=[]), "at least one source"),
            (lambda d: d.update(sources=[{"url": "https://openstax.org/x"}]), "what it supports"),
            (lambda d: d["sources"][0].update(url="https://example.com"), "isn't approved"),
            (lambda d: d["sources"][0].update(url="http://openstax.org"), "isn't approved"),
            (lambda d: d["sources"][0].update(url="https://notopenstax.org"), "isn't approved"),
            (lambda d: d["review"].update(physics="fine"), "review.physics `fine`"),
            (lambda d: d["review"].pop("lean_meaning"), "review.lean_meaning"),
            (lambda d: d.update(related=["ghost"]), "related has `ghost`"),
            (lambda d: d.update(same_effect_as=["push"]), "same_effect_as has `push`"),
            (lambda d: d.update(lean_status="proved"), "only derived entries"),
        ]
        original = (self.root / PUSH / "meta.yaml").read_text()
        for change, message in cases:
            with self.subTest(message):
                self.edit(PUSH + "meta.yaml", change)
                self.expect(message)
                (self.root / PUSH / "meta.yaml").write_text(original)

    def test_listed_pages_are_exact(self):
        def use(url):
            self.edit(PUSH + "meta.yaml", lambda d: d["sources"][0].update(url=url))

        page = "https://notes.example.edu/course/a.pdf"
        use(page)
        self.assertEqual(check(self.root), [])
        for url in ("https://notes.example.edu/", "https://notes.example.edu/course/b.pdf",
                    page + "/more", page + "?x=1", page + "#page=2",
                    "http://notes.example.edu/course/a.pdf",
                    "http://notes.example.edu/insecure.pdf",
                    "https://www.notes.example.edu/course/a.pdf",
                    "https://notes.example.edu.evil.com/course/a.pdf"):
            with self.subTest(url=url):
                use(url)
                self.expect("isn't approved")

    def test_manual_units_are_not_checked(self):
        self.edit(PUSH + "meta.yaml", lambda d: d.update(formula="F = dp/dt of x",
                                                         unit_check="manual"))
        self.assertEqual(check(self.root), [])

    def test_unreadable_yaml(self):
        (self.root / PUSH / "meta.yaml").write_text("a: [")
        self.expect("meta.yaml")

    def test_missing_note_and_section(self):
        self.replace(PUSH + "push.md", "## Common mistakes", "## Other")
        self.expect("no `## Common mistakes`")
        (self.root / PUSH / "push.md").unlink()
        self.expect("missing note")

    # Lean

    def test_banned_lean(self):
        for word in ("sorry", "admit", "axiom", "native_decide", "unsafe"):
            with self.subTest(word):
                path = self.root / TOTAL / "Proof.lean"
                original = path.read_text()
                path.write_text(original + f"\n{word}\n")
                self.expect(f"banned `{word}`")
                path.write_text(original + f"\n-- {word}\n/- {word} /- x -/ {word} -/\n")
                self.assertEqual(check(self.root), [])
                path.write_text(original)

    def test_bad_lean_files(self):
        cases = [
            ("Formula.lean", "namespace Phybook.total", "namespace Other", "must use `namespace"),
            ("Formula.lean", "def formula", "def other", "needs `def formula`"),
            ("Formula.lean", "def assumptions", "def other", "needs `def assumptions`"),
            ("Formula.lean", "assumptions x → formula", "formula", "needs `abbrev statement"),
            ("Formula.lean", "forces.push", "forces.pull", "doesn't match the Lean imports"),
            ("Proof.lean", "proof : statement", "proof : True", "needs `theorem proof"),
            ("Proof.lean", ", assumptions x", ", 0 < x", "theorem assumptions_possible"),
            ("Proof.lean", "public import physics", "-- import physics", "import its own"),
        ]
        for name, old, new, message in cases:
            with self.subTest(message):
                original = (self.root / TOTAL / name).read_text()
                self.replace(TOTAL + name, old, new)
                self.expect(message)
                (self.root / TOTAL / name).write_text(original)

    def test_missing_lean_files(self):
        (self.root / TOTAL / "Proof.lean").unlink()
        self.expect("must have Proof.lean")
        (self.root / PUSH / "Formula.lean").unlink()
        self.expect("missing Formula.lean")

    def test_derived_cannot_be_only_stated(self):
        self.edit(TOTAL + "meta.yaml", lambda d: d.update(lean_status="stated"))
        self.expect("must be `proved` or `not_proved_yet`")

    def test_cannot_rely_on_unproved_entry(self):
        (self.root / TOTAL / "Proof.lean").unlink()
        self.edit(TOTAL + "meta.yaml", lambda d: d.update(lean_status="not_proved_yet"))
        self.expect("Lean work isn't finished")
        self.edit(RESULT + "meta.yaml", lambda d: d.update(derived_from=["total"]))
        self.replace(RESULT + "Formula.lean", "forces.pull", "forces.total")
        self.expect("relies on `total`")

    # Objects

    def test_bad_objects(self):
        def s(d):
            return d["situations"][0]

        cases = [
            (lambda d: d.pop("directions"), "missing directions"),
            (lambda d: d.update(directions=""), "directions and signs"),
            (lambda d: d.update(parts=["ghost"]), "part `ghost`"),
            (lambda d: d.update(rules=["ghost"]), "uses `ghost`"),
            (lambda d: d.update(fields=["magic"]), "field `magic`"),
            (lambda d: d["properties"]["mass"].pop("unit"), "property `mass`"),
            (lambda d: d["properties"]["mass"].update(unit="pound"), "property `mass`"),
            (lambda d: d.update(results=["ghost"]), "result `ghost`"),
            (lambda d: s(d).update(results=[]), "not used in any situation"),
            (lambda d: s(d).update(id="rolling"), "must start with `cart_`"),
            (lambda d: s(d).update(id="cart_flying"), "its note is missing"),
            (lambda d: s(d).update(id="cart_flying"), "isn't in object.yaml"),
            (lambda d: s(d).pop("conditions"), "is missing conditions"),
            (lambda d: s(d).update(conditions=[]), "must list its conditions"),
            (lambda d: s(d).update(other_rules=["ghost"]), "uses `ghost`"),
            (lambda d: s(d)["effects"][0].update(calculate_with="ghost"), "uses `ghost`"),
            (lambda d: s(d)["effects"][0].pop("calculate_with"), "has no rule"),
            (lambda d: s(d)["effects"][0].pop("direction"), "a name and a direction"),
            (lambda d: s(d)["effects"].append(dict(s(d)["effects"][0], name=" PUSH ")),
             "listed 2 times"),
            (lambda d: s(d)["effects"].append(
                {"name": "more", "direction": "up", "calculate_with": "total"}),
             "can't be a separate effect"),
        ]
        original = (self.root / CART).read_text()
        for change, message in cases:
            with self.subTest(message):
                self.edit(CART, change)
                self.expect(message)
                (self.root / CART).write_text(original)

    def test_effect_can_use_a_listed_missing_rule(self):
        def change(d):
            d["situations"][0]["effects"][0].pop("calculate_with")
            d["situations"][0]["missing_rules"] = ["push force"]

        self.edit(CART, change)
        self.assertEqual(check(self.root), [])

    def test_same_effect_used_twice(self):
        self.edit(PUSH + "meta.yaml", lambda d: d.update(same_effect_as=["pull"]))
        self.edit(CART, lambda d: d["situations"][0]["effects"].append(
            {"name": "pull", "direction": "forward", "calculate_with": "pull"}))
        self.expect("describe the same effect")

    def test_bad_results(self):
        original = (self.root / RESULT / "meta.yaml").read_text()
        for change, message in [(lambda d: d.update(kind="law"), "must have kind `derived`"),
                                (lambda d: d.update(object="wheel"), "object must be `cart`")]:
            with self.subTest(message):
                self.edit(RESULT + "meta.yaml", change)
                self.expect(message)
                (self.root / RESULT / "meta.yaml").write_text(original)
        self.edit(CART, lambda d: d.update(results=[]))
        self.expect("isn't listed in its object's results")

    # The whole library

    def test_duplicate_ids_and_notes(self):
        fixture.write(self.root / "objects/wheel/push.md", "# Copy\n")
        self.expect("several notes have this name")
        fixture.dump(self.root / "physics/heat/cooling/push/meta.yaml", fixture.meta("push"))
        self.expect("used more than once")

    def test_empty_topic(self):
        fixture.write(self.root / "physics/heat/cooling/cooling.md", "# Cooling\n")
        self.expect("has no rules")

    def test_loops(self):
        self.edit(PUSH + "meta.yaml", lambda d: d.update(derived_from=["total"]))
        self.expect("loop in derived_from")
        self.edit("objects/wheel/object.yaml", lambda d: d.update(parts=["cart"]))
        self.expect("loop in parts")

    def test_bad_checklists(self):
        cases = [
            (lambda d: d.update(status="maybe"), "status must be"),
            (lambda d: d["rules"].pop(0), "isn't on its sector's checklist"),
            (lambda d: d["rules"].append(dict(d["rules"][0])), "listed more than once"),
            (lambda d: d["rules"][3].update(status="done"), "marked done, but it doesn't exist"),
            (lambda d: d["rules"][0].update(status="planned"), "can't still be `planned`"),
            (lambda d: d["rules"][0].update(status="soon"), "status `soon`"),
            (lambda d: d["rules"][0].update(kind="definition"), "a different kind"),
            (lambda d: d["rules"][3].update(topic="cooling"), "topic `cooling`"),
        ]
        original = (self.root / LIST).read_text()
        for change, message in cases:
            with self.subTest(message):
                self.edit(LIST, change)
                self.expect(message)
                (self.root / LIST).write_text(original)
        (self.root / LIST).unlink()
        self.expect("missing checklist.yaml")

    def test_links(self):
        fixture.write(self.root / "README.md",
                      "[a](physics/mech/forces/push/push.md#x) [b](https://x.org) `[c](no.md)`\n")
        self.assertEqual(check(self.root), [])
        fixture.write(self.root / "README.md", "[a](missing.md)\n")
        self.expect("broken link `missing.md`")
        fixture.write(self.root / "objects/wheel/wheel.md", "[[push]]\n")
        self.expect("wiki links")


if __name__ == "__main__":
    unittest.main()
