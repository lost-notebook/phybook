---
tags: [rule, derived]
---

# Centripetal force

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
F_c = m * v**2 / r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_c` | net force needed toward the centre | `N` |
| `m` | mass | `kg` |
| `v` | speed | `m/s` |
| `r` | radius of the circle | `m` |

- **Conditions:** `m > 0`; `r > 0`; `v >= 0`
- **Assumes:** circular motion at constant speed; constant mass
- **Doesn't apply to:** the whole net force when speed is changing
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

To move in a circle, an object needs a net force toward the centre. This **isn't an extra force**. It comes from real forces, such as friction, tension or gravity.

## Worked example

A 0.50 kg toy car goes round a circle with a radius of 2.0 m at 4.0 m/s (made-up values). It needs a net force of `0.50 × 4.0² / 2.0 = 4.0 N` toward the centre.

## When it works

Use it for circular motion at constant speed. If the speed changes, there's also a force along the path. Use a reference frame that isn't accelerating.

## Common mistakes

- Adding centripetal force to the real forces that already provide it.
- Adding an outward centrifugal force in a non-accelerating reference frame.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Dynamics](../dynamics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md), [Vehicle Dynamics](../../../../fields/field_vehicle_dynamics.md)
- **Builds on:** [Centripetal acceleration](../../motion/centripetal_acceleration/centripetal_acceleration.md), [Newton's second law](../newton_second_law/newton_second_law.md)
- **Used to derive:** [Circular orbit speed](../../../astrophysics_and_cosmology/orbits/circular_orbit_speed/circular_orbit_speed.md), [Hydrogen energy levels (Bohr model)](../../../atomic_and_molecular_physics/hydrogen_atom/bohr_hydrogen_energy/bohr_hydrogen_energy.md), [Simple walking speed limit](../../../biophysics/body_mechanics/walking_speed_limit/walking_speed_limit.md), [Banked turn without friction](../../vehicle_dynamics/banked_turn/banked_turn.md), [Flat-road cornering limit](../../vehicle_dynamics/cornering_limit/cornering_limit.md), [Circular motion in a magnetic field](../../../plasma_physics/charged_particle_motion/cyclotron_motion/cyclotron_motion.md), [Wave speed on a string](../../../waves_and_acoustics/wave_motion/string_wave_speed/string_wave_speed.md)
- **Situations:** [Car: Steady cornering](../../../../objects/car/situations/car_cornering.md), [Playground swing: Swinging freely](../../../../objects/playground_swing/situations/playground_swing_swinging.md), [Satellite: In a circular orbit](../../../../objects/satellite/situations/satellite_orbiting.md)
- **Objects:** [Car](../../../../objects/car/car.md), [Playground swing](../../../../objects/playground_swing/playground_swing.md), [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/6-3-centripetal-force>: The net force needed for circular motion
<!-- END GENERATED: links -->
