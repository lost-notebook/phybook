---
tags: [rule, derived]
---

# Drift across electric and magnetic fields

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_E = E / B
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_E` | size of the average drift speed | `m/s` |
| `E` | size of the electric field | `V/m` |
| `B` | size of the magnetic field | `T` |

- **Conditions:** `E >= 0`; `B > 0`
- **Assumes:** steady, uniform fields at right angles; electric field is weak enough for a low-speed drift; no collisions
- **Doesn't apply to:** frequent collisions; fields that aren't at right angles; drift speeds near the speed of light
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

With electric and magnetic fields at right angles, charged particles circle while drifting sideways. The drift is at right angles to **both** fields. It's the same for positive and negative charges and doesn't depend on mass. At this average velocity, electric and magnetic forces balance.

## Worked example

With `E = 1000 V/m` and `B = 0.10 T`, the drift speed is `1000 / 0.10 = 10 000 m/s` (made-up values).

## When it works

Use vectors to find the drift direction, which is the direction of `E × B`. If the fields aren't at right angles, the part of the electric field along `B` speeds up charges.

## Common mistakes

- Thinking opposite charges drift in opposite directions.
- Using it when collisions stop particles circling freely.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Charged-particle motion](../charged_particle_motion.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md)
- **Builds on:** [Electric field](../../../electromagnetism/electrostatics/electric_field/electric_field.md), [Size of the magnetic force on a charge](../../../electromagnetism/magnetism/magnetic_force_on_charge/magnetic_force_on_charge.md)
- **Related:** [Circular motion in a magnetic field](../cyclotron_motion/cyclotron_motion.md), [Hall voltage](../../../condensed_matter/semiconductors/hall_voltage/hall_voltage.md)

## Sources

- <https://descanso.jpl.nasa.gov/SciTechBook/series1/Goebel_03_Chap3_plasphys.pdf>: The E cross B drift
<!-- END GENERATED: links -->
