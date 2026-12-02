# Phybook

A physics library made of **two connected rule books**:

| Book | Question it answers |
|---|---|
| **Physics** | What are the laws and formulas in each sector of physics? |
| **Objects** | What acts on an object in a given situation, and which formulas describe it? |

For example, the [**motor with propeller**](objects/motor_with_propeller/motor_with_propeller.md) page shows what acts on it on the ground, while hovering, while climbing and while descending. It links to the formulas that apply, estimates its full-power thrust from the battery, motor and propeller, works out how much extra mass it can hover with, and lists any missing rules.

> **Status:** Phybook is being built one rule at a time. Open [`home.md`](home.md) for the latest totals, or a sector page to see its progress. Every topic has at least one rule, but some planned rules are still missing.
>
> **An entry hasn't been fully reviewed by a person unless its page says both reviews are approved.** Its Lean status is shown separately.

## How it's organised

- **Sectors and topics** are where rules are stored, such as Fluid dynamics → Drag. Each rule is stored once.
- **Fields** are pages for browsing: 30 cover everyday physics, such as Aerodynamics, and 12 cover other physics, such as Relativity. One rule can appear on several field pages without being copied.
- **Objects** link each situation to the rules that apply.

## What each part contains

- **Rules for 18 sectors of physics**, from classical mechanics to cosmology. Each sector has its own checklist of core rules. Rules that haven't been added yet are marked `planned`.
- **Clear formulas**, with explanations, units, conditions, limits and sources.
- **Lean 4 formulas** that can be reused in later proofs. Derived formulas are proved from stated assumptions, or clearly marked as not proved yet. Lean can't prove that a formula matches the real world, so each entry also needs human review.
- **Object pages** that link each situation to the rules that apply, without copying them.
- **Obsidian links** from objects to their formulas and sectors, and back again. The notes are also readable without Obsidian.

Phybook is a library, not a simulator. It doesn't contain every physics formula, but its checklists show what's done and what's missing.

### Still missing in the newest areas

Chaos theory, soft matter, nanoscience, quantum information and geophysics now have their own topics and rules. Magnetostatics, electrodynamics, general relativity, cosmology, particle physics and quantum field theory have more rules. Some well-known formulas are still missing, because no approved source supports them yet or because a choice between versions is needed:

| Area | Missing |
|---|---|
| Chaos theory | Lyapunov exponent of a map |
| Soft matter | Pressure inside a drop, radius of gyration, rubber stiffness |
| Nanoscience | Charging energy of a small particle (two common versions), quantum dot energy |
| Quantum information | Holevo bound, no-cloning, fidelity |
| Geophysics | Moment magnitude (unit convention to choose), total strength of a dipole field |
| Magnetostatics and electrodynamics | Biot–Savart law, field of a current loop, radiated power of an accelerating charge |
| General relativity and cosmology | Bending of light, Hawking temperature, Friedmann equation for curved space |
| Particle physics | Compton wavelength (two common versions) |

## Getting started

**To read it:** open `home.md` on GitHub, or open the whole project folder in Obsidian. Obsidian's local graph is best for exploring one note.

**To check it:** install [elan](https://github.com/leanprover/elan), Python 3 and PyYAML, then run:

```bash
lake exe cache get                          # download Mathlib's prebuilt files (several GB)
lake build                                  # compile every Lean file
python3 scripts/check_proofs.py             # check the proofs
python3 scripts/check.py                    # check files, units, links and more
python3 scripts/generate.py --check         # check that the notes are up to date
python3 -m unittest discover scripts/tests  # test the scripts
```

Connections between notes are written in YAML files. After changing one, run `python3 scripts/generate.py` to update the notes. Don't edit the parts marked `GENERATED`.

## Project files

| File | What it's for |
|---|---|
| [`home.md`](home.md) | Start here |
| [`physics/`](physics/physics.md) | Book 1: rules by sector and topic |
| [`objects/`](objects/objects.md) | Book 2: objects and their situations |
| `fields/` | Pages for 30 everyday fields and 12 other fields |
| [`taxonomy.yaml`](taxonomy.yaml) | Allowed sectors, topics, fields, kinds and statuses |
| [`sources.yaml`](sources.yaml) | Websites and exact pages that entries may cite |
| `templates/` | Starting files for new entries |
| `scripts/` | Scripts that update and check the library |
| [`CHANGELOG.md`](CHANGELOG.md) | What changed and why |
| [`NOTICE`](NOTICE) | Copyright and which licence covers what |

## Licence

Copyright 2026 [Ash310u](https://github.com/Ash310u).

- **Code:** [Apache License 2.0](LICENSE). This covers Lean files, scripts, and build and CI configuration.
- **Everything else:** [CC BY 4.0](LICENSE-CONTENT). This includes explanations, notes, diagrams and metadata.

This split doesn't cover the licence texts themselves.
