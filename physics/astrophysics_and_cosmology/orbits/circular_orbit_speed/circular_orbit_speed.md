---
tags: [rule, derived]
---

# Circular orbit speed

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_o = sqrt(G * M / r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_o` | orbital speed | `m/s` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `M` | mass being orbited | `kg` |
| `r` | distance between centres | `m` |

- **Conditions:** `G > 0`; `M > 0`; `r > 0`
- **Assumes:** circular orbit around a much larger mass; no drag, thrust or other forces; weak gravity
- **Doesn't apply to:** oval orbits; orbits with significant drag
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a circular orbit, gravity provides the centripetal force. A smaller orbit needs a faster speed. **The satellite's own mass cancels out.**

## Worked example

At 7.0 × 10⁶ m from Earth's centre, the speed is `√(6.67 × 10⁻¹¹ × 5.97 × 10²⁴ / (7.0 × 10⁶)) ≈ 7540 m/s`.

## When it works

Measure from the planet's centre. Oval orbits change speed, and low satellites can slow down because of air drag.

## Common mistakes

- Using height above the ground as `r`.
- Thinking there's no gravity in orbit. Astronauts and their spacecraft are in free fall together.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Orbits](../orbits.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Newton's law of gravitation](../../../classical_mechanics/gravity/universal_gravitation/universal_gravitation.md), [Centripetal force](../../../classical_mechanics/dynamics/centripetal_force/centripetal_force.md)
- **Used to derive:** [Galaxy mass from rotation speed](../../galaxies/galaxy_enclosed_mass/galaxy_enclosed_mass.md), [Kepler's third law for a circular orbit](../kepler_third_law/kepler_third_law.md)
- **Used in results:** [Satellite: total energy in a circular orbit](../../../../objects/satellite/results/satellite_orbit_energy/satellite_orbit_energy.md)
- **Related:** [Escape speed](../escape_speed/escape_speed.md)
- **Situations:** [Satellite: In a circular orbit](../../../../objects/satellite/situations/satellite_orbiting.md)
- **Objects:** [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-4-satellite-orbits-and-energy>: Speed of circular orbits
<!-- END GENERATED: links -->
