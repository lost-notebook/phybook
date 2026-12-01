---
tags: [rule, experimental]
---

# Hall–Petch relation

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
sigma_y = sigma_0 + k_y / sqrt(d)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma_y` | yield strength | `Pa` |
| `sigma_0` | measured constant | `Pa` |
| `k_y` | measured constant | `Pa*m^0.5` |
| `d` | average grain diameter | `m` |

- **Conditions:** `k_y > 0`; `d > 0`
- **Assumes:** constants match the material and temperature; grain size is in the tested range
- **Doesn't apply to:** extremely small grains
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Most metals are made of many tiny crystals, called grains. Smaller grains usually make a metal **stronger**, because the boundaries between them make it harder for the metal to change shape permanently.

## Worked example

With `σ_0 = 100 MPa`, `k_y = 0.50 MPa·m^0.5` and grains of 25 µm, the yield strength is `100 + 0.50 / √(0.000025) = 200` MPa (made-up values).

## When it works

NASA says the relation works for grains from about 1 mm down to 1 µm. For extremely small grains, it can stop working or even reverse.

## Common mistakes

- Mixing units between `k_y` and `d`.
- Using it for grains only a few nanometres wide.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Material structure](../material_structure.md)
- **Fields:** [Materials Physics](../../../../fields/field_materials_physics.md)
- **Situations:** [Paper clip: Being bent back and forth](../../../../objects/paper_clip/situations/paper_clip_bending.md)
- **Objects:** [Paper clip](../../../../objects/paper_clip/paper_clip.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20240000329/downloads/20240000329.pdf>: The Hall–Petch relation and the grain sizes it covers
<!-- END GENERATED: links -->
