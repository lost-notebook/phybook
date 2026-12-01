---
tags: [rule, definition]
---

# Kinetic energy

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
K = m * v**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `K` | kinetic energy | `J` |
| `m` | mass | `kg` |
| `v` | speed | `m/s` |

- **Conditions:** `m > 0`
- **Assumes:** speeds much lower than the speed of light; motion from place to place, not spinning
- **Doesn't apply to:** speeds close to the speed of light
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Kinetic energy is the energy an object has because it's moving. Doubling its speed gives it **four times** as much.

## Worked example

A 2.0 kg ball moves at 3.0 m/s (made-up values). Its kinetic energy is `2.0 × 3.0² / 2 = 9.0 J`.

## When it works

Use it at everyday speeds. If the object is also spinning, use the speed of its centre of mass and add its rotational kinetic energy. The value depends on what you measure the speed from.

## Common mistakes

- Forgetting the ½ or the square.
- Leaving out rotational energy for a rolling or spinning object.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Energy](../energy.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Escape speed](../../../astrophysics_and_cosmology/orbits/escape_speed/escape_speed.md), [Hydrogen energy levels (Bohr model)](../../../atomic_and_molecular_physics/hydrogen_atom/bohr_hydrogen_energy/bohr_hydrogen_energy.md), [Work–energy theorem](../work_energy_theorem/work_energy_theorem.md), [Elastic collision along a line](../../momentum/elastic_collision/elastic_collision.md), [Rotational kinetic energy](../../rotational_motion/rotational_kinetic_energy/rotational_kinetic_energy.md), [Power carried by wind](../../../earth_and_environmental_physics/renewable_energy/wind_power/wind_power.md), [Bernoulli's equation](../../../fluid_dynamics/fluid_flow/bernoulli_equation/bernoulli_equation.md), [Root-mean-square speed of gas molecules](../../../statistical_mechanics/kinetic_theory/rms_molecular_speed/rms_molecular_speed.md), [Energy of a mass vibrating on a spring](../../../waves_and_acoustics/vibration/vibration_energy/vibration_energy.md)
- **Used in results:** [Bicycle wheel: total rolling energy](../../../../objects/bicycle_wheel/results/bicycle_wheel_rolling_energy/bicycle_wheel_rolling_energy.md), [Swing: speed at the lowest point](../../../../objects/playground_swing/results/playground_swing_speed/playground_swing_speed.md), [Satellite: total energy in a circular orbit](../../../../objects/satellite/results/satellite_orbit_energy/satellite_orbit_energy.md)
- **Related:** [Momentum](../../momentum/linear_momentum/linear_momentum.md), [Relativistic energy](../../../relativity/relativistic_energy_and_momentum/relativistic_energy/relativistic_energy.md)
- **Situations:** [Ball: Bouncing on a floor, with air drag ignored](../../../../objects/ball/situations/ball_bouncing.md), [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md), [Car: Braking](../../../../objects/car/situations/car_braking.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md), [Car](../../../../objects/car/car.md), [Playground swing](../../../../objects/playground_swing/playground_swing.md), [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/7-2-kinetic-energy>: Kinetic energy from mass and speed
<!-- END GENERATED: links -->
