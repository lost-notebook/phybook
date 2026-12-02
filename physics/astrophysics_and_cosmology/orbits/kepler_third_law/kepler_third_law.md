---
tags: [rule, derived]
---

# Kepler's third law for a circular orbit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
T**2 = 4 * pi**2 * r**3 / (G * M)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T` | orbital period | `s` |
| `r` | distance between centres | `m` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `M` | mass being orbited | `kg` |

- **Conditions:** `r > 0`; `G > 0`; `M > 0`
- **Assumes:** circular orbit around a much larger mass, for this proof; no drag, thrust or other forces
- **Doesn't apply to:** masses of similar size without using their total mass
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Larger orbits take longer. This law also works for oval orbits when you use half their longest diameter as `r`. **The proof covers circular orbits.**

## Worked example

At 7.0 × 10⁶ m from Earth's centre, the period is `2π × √((7.0 × 10⁶)³ / (6.67 × 10⁻¹¹ × 5.97 × 10²⁴)) ≈ 5830 s`, or about 97 minutes.

## When it works

If the masses are similar, use their combined mass and the size of their relative orbit. Other objects can change an orbit.

## Common mistakes

- Using distance from the planet's surface.
- Using the larger mass alone when both masses are similar.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Orbits](../orbits.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Circular orbit speed](../circular_orbit_speed/circular_orbit_speed.md), [Speed of a point on a spinning object](../../../classical_mechanics/rotational_motion/tangential_speed/tangential_speed.md), [Period and angular frequency](../../../classical_mechanics/oscillations/oscillation_period/oscillation_period.md)
- **Related:** [Turning of an orbit from general relativity](../../../relativity/relativistic_gravity/perihelion_precession/perihelion_precession.md)
- **Situations:** [Satellite: In a circular orbit](../../../../objects/satellite/situations/satellite_orbiting.md)
- **Objects:** [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-5-keplers-laws-of-planetary-motion>: Kepler's third law
<!-- END GENERATED: links -->
