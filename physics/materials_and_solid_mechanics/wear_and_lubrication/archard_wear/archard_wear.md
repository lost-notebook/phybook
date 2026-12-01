---
tags: [rule, experimental]
---

# Sliding wear (Archard)

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
V_w = K_w * N * s / (3 * H)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_w` | volume worn away | `m^3` |
| `K_w` | measured wear coefficient | none |
| `N` | normal force | `N` |
| `s` | sliding distance | `m` |
| `H` | hardness of the surface being worn | `Pa` |

- **Conditions:** `K_w >= 0`; `N >= 0`; `s >= 0`; `H > 0`
- **Assumes:** steady sliding wear; K_w was measured in matching conditions; hardness is given as a pressure
- **Doesn't apply to:** conditions where K_w wasn't measured; new surfaces that are still wearing in
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Pressing harder or sliding farther wears away more material, while a harder surface wears less. **This version includes a 3**, matching MIT's definition of the wear coefficient.

## Worked example

With `K_w = 1.0 × 10⁻⁴`, a 50 N force, 1000 m of sliding and a hardness of `1.0 × 10⁹ Pa`, the volume worn away is `0.0001 × 50 × 1000 / (3 × 10⁹) ≈ 1.7 × 10⁻⁹ m³` (made-up values).

## When it works

`K_w` can vary by many times with the materials, lubrication, speed and temperature, so treat the result as a rough estimate.

## Common mistakes

- Using a `K` from a source that leaves out the 3. That makes the answer three times too small.
- Using Vickers hardness (kgf/mm²) without converting to pascals.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wear and lubrication](../wear_and_lubrication.md)
- **Fields:** [Tribology](../../../../fields/field_tribology.md)
- **Situations:** [Brake pad and disc: Braking](../../../../objects/disc_brake/situations/disc_brake_braking.md)
- **Objects:** [Brake pad and disc](../../../../objects/disc_brake/disc_brake.md)

## Sources

- <https://ocw.mit.edu/courses/2-800-tribology-fall-2004/82f5d26bac44fb5122a5818d56163da5_ch4a_wear_intro.pdf>: Slide 3: the wear coefficient, K = 3VH / (normal load × sliding distance)
<!-- END GENERATED: links -->
