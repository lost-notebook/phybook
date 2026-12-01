---
tags: [rule, derived]
---

# Net heat radiation to the surroundings

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P_net = e * sigma * A * (T**4 - T_s**4)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P_net` | overall heat radiated away | `W` |
| `e` | emissivity of the object | none |
| `sigma` | Stefan–Boltzmann constant | `W/(m^2*K^4)` |
| `A` | surface area of the object | `m^2` |
| `T` | absolute temperature of the object | `K` |
| `T_s` | absolute temperature of the surroundings | `K` |

- **Conditions:** `e >= 0`; `e <= 1`; `sigma > 0`; `A > 0`; `T > 0`; `T_s > 0`
- **Assumes:** surroundings are large and at one temperature; the surface doesn't face itself; emissivity and absorptivity are the same
- **Doesn't apply to:** nearby surfaces that partly face each other; direct sunlight, unless it's added
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An object radiates heat and absorbs some from its surroundings. This is the difference. If the surroundings are hotter, the answer is negative, so the object gains heat.

## Worked example

A 1.0 m² surface at 310 K, with `e = 0.90`, is in a room at 293 K (made-up values). It radiates away `0.90 × 5.67 × 10⁻⁸ × (310⁴ − 293⁴) ≈ 95 W` overall.

## When it works

Use it for a small object in large surroundings, such as a room. Two surfaces close together need a formula for their shape and position. Sunlight must be handled separately.

## Common mistakes

- Subtracting the temperatures before raising them to the fourth power.
- Using Celsius instead of kelvin.
- Using it for an object in direct sunlight without adding the sunlight.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Thermal radiation](../thermal_radiation.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Builds on:** [Stefan–Boltzmann law](../stefan_boltzmann_law/stefan_boltzmann_law.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../../../objects/cup_of_tea/situations/cup_of_tea_cooling.md)
- **Objects:** [Cup of tea](../../../../objects/cup_of_tea/cup_of_tea.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/1-6-mechanisms-of-heat-transfer>: Net radiation between an object and its surroundings
- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node135.html>: Kirchhoff's law, which links emitting and absorbing heat, and its limits
<!-- END GENERATED: links -->
