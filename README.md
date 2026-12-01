# Phybook

A physics library made of **two connected rule books**:

| Book | Question it answers |
|---|---|
| **Physics** | What are the laws and formulas in each sector of physics? |
| **Objects** | What acts on an object in a given situation, and which formulas describe it? |

For example, the planned **motor with propeller** entry will show what acts on it on the ground, while hovering and while climbing. It will link to the formulas for weight, thrust, air drag and motor torque, and work out how much extra mass it can lift.

> **Status:** the project is planned, but the library hasn't been built yet. There are no physics entries, Lean proofs, scripts or Obsidian settings so far.

## Planned features

- **16 sectors of physics**, from classical mechanics to cosmology. Each will have its own checklist of core rules.
- **Clear formulas**, with explanations, units, conditions, limits and sources.
- **Lean 4 formulas** that can be reused in later proofs. Derived formulas will be proved from stated assumptions. Lean can't prove that a formula matches the real world, so people will also review each entry.
- **Object pages** that link each situation to the rules that apply, without copying them.
- **Obsidian links** from objects to their formulas and sectors, and back again. The notes will also be readable without Obsidian.

Phybook is a library, not a simulator. It won't contain every physics formula, but its checklists will show what's done and what's missing.

## Project files

| File | What it's for |
|---|---|
| [`CHANGELOG.md`](CHANGELOG.md) | What changed and why |
| [`NOTICE`](NOTICE) | Copyright and which licence covers what |

## Licence

Copyright 2026 [Ash310u](https://github.com/Ash310u).

- **Code:** [Apache License 2.0](LICENSE). This covers Lean files, scripts, and build and CI configuration.
- **Everything else:** [CC BY 4.0](LICENSE-CONTENT). This includes explanations, notes, diagrams and metadata.

This split doesn't cover the licence texts themselves.
