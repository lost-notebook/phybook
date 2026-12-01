#!/usr/bin/env python3
"""Check every proof in Lean. Run `lake build` first.

Usage: python3 scripts/check_proofs.py

For each Proof.lean, Lean must confirm that:
  - `proof` proves exactly the entry's `statement`
  - `assumptions_possible` exists
  - both use only Lean's standard axioms
"""

from __future__ import annotations

import re
import subprocess
import sys

from library import Library, load, module_name

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
REPORT = re.compile(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)")


def proved(lib: Library) -> list[str]:
    return [i for i, e in lib.entries.items() if (e.path / "Proof.lean").is_file()]


def lean_file(lib: Library, ids: list[str]) -> str:
    lines = [f"import {module_name(lib, lib.entries[i].path / 'Proof.lean')}" for i in ids]
    for i in ids:
        lines += [f"example : Phybook.{i}.statement := Phybook.{i}.proof",
                  f"#print axioms Phybook.{i}.proof",
                  f"#print axioms Phybook.{i}.assumptions_possible"]
    return "\n".join(lines) + "\n"


def problems(ids: list[str], output: str) -> list[str]:
    """Compare Lean's axiom reports with what's allowed."""
    found = {name: {a.strip() for a in axioms.split(",") if a.strip()}
             for name, axioms in REPORT.findall(output)}
    errors = []
    for i in ids:
        for theorem in ("proof", "assumptions_possible"):
            name = f"Phybook.{i}.{theorem}"
            if name not in found:
                errors.append(f"{name}: Lean gave no report")
            elif found[name] - ALLOWED:
                errors.append(f"{name}: uses {', '.join(sorted(found[name] - ALLOWED))}")
    return errors


def main() -> int:
    lib = load()
    ids = proved(lib)
    if not ids:
        print("OK: there are no proofs yet.")
        return 0
    path = lib.root / ".lake" / "check_proofs.lean"
    path.parent.mkdir(exist_ok=True)
    path.write_text(lean_file(lib, ids), encoding="utf-8")
    result = subprocess.run(["lake", "env", "lean", str(path)], cwd=lib.root,
                            capture_output=True, text=True)
    output = result.stdout + result.stderr
    if result.returncode != 0:
        print(output)
        print("Lean found an error. Run `lake build`, then try again.")
        return 1
    errors = problems(ids, output)
    for error in errors:
        print(f"  - {error}")
    if errors:
        return 1
    print(f"OK: {len(ids)} proof(s) checked.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
