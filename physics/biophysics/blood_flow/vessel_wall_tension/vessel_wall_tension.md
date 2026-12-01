---
tags: [rule, derived]
---

# Tension in a blood vessel wall (Laplace)

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T_w = p * r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_w` | tension around the wall for each metre of vessel | `N/m` |
| `p` | pressure inside minus pressure outside | `Pa` |
| `r` | vessel radius | `m` |

- **Conditions:** `r > 0`
- **Assumes:** round tube with a thin wall; vessel is still and its wall is balanced; same pressure all around the inside, and the same outside
- **Doesn't apply to:** thick walls; spheres; medical diagnosis
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Pressure stretches the wall of a vessel. At the same pressure, a **wider vessel has more tension**. Imagine cutting the vessel in half along its length. Lean balances the pressure on one half with tension at the **two cut edges**.

## Worked example

A vessel has a 0.010 m radius and 13 000 Pa more pressure inside than outside (made-up values). Its wall tension is `13000 × 0.010 = 130 N/m`.

## When it works

Use it when the wall is thin compared with the radius. Many real blood vessels have thicker, flexible walls that aren't the same throughout. **Don't use this to diagnose a health problem.**

## Common mistakes

- Using the diameter instead of the radius.
- Mixing up wall tension (N/m) and wall stress (Pa). Stress is tension divided by wall thickness.
- Using it for a sphere. Its wall tension is half as large.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Blood flow](../blood_flow.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md), [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Builds on:** [Pressure](../../../fluid_dynamics/pressure/fluid_pressure/fluid_pressure.md), [Balanced forces](../../../classical_mechanics/statics/force_equilibrium/force_equilibrium.md)
- **Related:** [Poiseuille's law](../../../fluid_dynamics/viscosity/poiseuille_flow/poiseuille_flow.md), [Normal stress](../../../materials_and_solid_mechanics/stress/normal_stress/normal_stress.md)

## Sources

- <https://web.mit.edu/course/3/3.11/www/modules/pv.pdf>: Force balance for a thin-walled cylinder
<!-- END GENERATED: links -->
