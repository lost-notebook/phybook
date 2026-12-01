"""Build a small, valid library in a temporary folder."""

from pathlib import Path

import yaml

NOTE = """# {title}

## What it means

Text.

## Worked example

Text.

## When it works

Text.

## Common mistakes

Text.
"""


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def dump(path: Path, data: dict) -> None:
    write(path, yaml.safe_dump(data, sort_keys=False, allow_unicode=True))


def meta(entry_id: str, **changes) -> dict:
    data = {
        "id": entry_id, "title": entry_id.capitalize(), "kind": "law", "sector": "mech",
        "topic": "forces", "also_in": [], "fields": ["dynamics"], "formula": "F = m * a",
        "unit_check": "automatic",
        "symbols": {"F": {"meaning": "force", "unit": "N"},
                    "m": {"meaning": "mass", "unit": "kg"},
                    "a": {"meaning": "acceleration", "unit": "m/s^2"}},
        "constraints": [], "assumes": ["constant mass"], "does_not_apply_to": [],
        "derived_from": [], "same_effect_as": [], "related": [], "lean_status": "stated",
        "sources": [{"url": "https://openstax.org/x", "supports": "formula"}],
        "review": {"physics": "pending", "lean_meaning": "pending"},
    }
    data.update(changes)
    return data


def lean(entry_id: str, imports: str = "", derived: bool = False) -> str:
    text = f"module\n\npublic import Mathlib\n{imports}\nnamespace Phybook.{entry_id}\n"
    text += "def formula (x : ℝ) : Prop := x = x\n"
    if derived:
        text += "def assumptions (x : ℝ) : Prop := 0 < x\n"
        text += "abbrev statement : Prop := ∀ x : ℝ, assumptions x → formula x\n"
    return text + f"end Phybook.{entry_id}\n"


def proof(entry_id: str, module: str) -> str:
    return (f"module\n\npublic import {module}.Formula\n\nnamespace Phybook.{entry_id}\n"
            "theorem proof : statement := by simp [formula]\n"
            "theorem assumptions_possible : ∃ x : ℝ, assumptions x := ⟨1, one_pos⟩\n"
            f"end Phybook.{entry_id}\n")


def build(root: Path) -> None:
    dump(root / "taxonomy.yaml", {
        "sectors": {"mech": {"name": "Mechanics", "topics": {"forces": "Forces"}},
                    "heat": {"name": "Heat", "topics": {"cooling": "Cooling"}}},
        "fields": {"dynamics": {"name": "Dynamics", "priority": "essential", "order": 1}},
        "kinds": ["law", "definition", "derived", "experimental"],
        "lean_statuses": ["stated", "proved", "not_proved_yet"],
        "review_statuses": ["pending", "approved", "changes_requested"],
        "checklist_statuses": ["planned", "in_progress", "done"],
        "unit_checks": ["automatic", "manual"],
    })
    dump(root / "sources.yaml", {"sources": [{"name": "OpenStax", "host": "openstax.org"}],
                                  "pages": ["https://notes.example.edu/course/a.pdf",
                                            "http://notes.example.edu/insecure.pdf"]})
    forces = root / "physics/mech/forces"
    for rule in ("push", "pull"):
        dump(forces / rule / "meta.yaml", meta(rule))
        write(forces / rule / f"{rule}.md", NOTE.format(title=rule))
        write(forces / rule / "Formula.lean", lean(rule))
    dump(forces / "total/meta.yaml", meta("total", kind="derived", lean_status="proved",
                                          derived_from=["push"]))
    write(forces / "total/total.md", NOTE.format(title="total"))
    write(forces / "total/Formula.lean",
          lean("total", "public import physics.mech.forces.push.Formula\n", True))
    write(forces / "total/Proof.lean", proof("total", "physics.mech.forces.total"))
    dump(root / "physics/mech/checklist.yaml", {"status": "agreed", "rules": [
        {"id": "push", "kind": "law", "topic": "forces", "status": "done"},
        {"id": "pull", "kind": "law", "topic": "forces", "status": "done"},
        {"id": "total", "kind": "derived", "topic": "forces", "status": "done"},
        {"id": "later", "kind": "law", "topic": "forces", "status": "planned"}]})
    dump(root / "physics/heat/checklist.yaml", {"status": "not_agreed_yet", "rules": []})

    def obj(object_id: str, **changes) -> None:
        data = {"id": object_id, "title": object_id.capitalize(), "fields": ["dynamics"],
                "directions": "Up is positive.", "parts": [],
                "properties": {"mass": {"meaning": "mass", "unit": "kg"}},
                "rules": ["push"], "situations": [], "results": [], "missing_rules": []}
        data.update(changes)
        dump(root / f"objects/{object_id}/object.yaml", data)
        write(root / f"objects/{object_id}/{object_id}.md", f"# {object_id}\n")

    obj("wheel")
    obj("cart", parts=["wheel"], results=["cart_speed"], situations=[{
        "id": "cart_rolling", "title": "Rolling", "conditions": ["flat ground"],
        "effects": [{"name": "push", "direction": "forward", "calculate_with": "push",
                     "also_described_by": ["total"]}],
        "other_rules": ["pull"], "results": ["cart_speed"], "missing_rules": []}])
    write(root / "objects/cart/situations/cart_rolling.md", "# Rolling\n\nText.\n")
    result = root / "objects/cart/results/cart_speed"
    data = meta("cart_speed", kind="derived", lean_status="proved", derived_from=["pull"],
                object="cart")
    for key in ("sector", "topic", "also_in"):
        del data[key]
    dump(result / "meta.yaml", data)
    write(result / "cart_speed.md", NOTE.format(title="Cart speed"))
    write(result / "Formula.lean",
          lean("cart_speed", "public import physics.mech.forces.pull.Formula\n", True))
    write(result / "Proof.lean", proof("cart_speed", "objects.cart.results.cart_speed"))
    write(root / "README.md", "# Test\n")
