---
tags: [rule, definition]
---

# Gravitational energy of two objects

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
U = -G * M * m / r
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | gravitational potential energy | `J` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `M` | larger mass | `kg` |
| `m` | smaller mass | `kg` |
| `r` | distance between their centres | `m` |

- **Conditions:** `G > 0`; `M > 0`; `m > 0`; `r > 0`
- **Assumes:** point masses or non-overlapping spheres whose mass is spread evenly around the centre; zero energy when they're infinitely far apart; weak gravity
- **Doesn't apply to:** overlapping objects; very strong gravity
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Gravity pulls masses together, so this energy is negative when zero is set at infinite distance. It's useful when gravity **changes with height**.

## Worked example

Two 1000 kg objects with centres 2.0 m apart have energy `−6.67 × 10⁻¹¹ × 1000 × 1000 / 2.0 ≈ −3.3 × 10⁻⁵ J` (made-up values).

## When it works

Use it outside spheres or between small masses. Near Earth's surface, changes are close to `mgh` for small heights.

## Common mistakes

- Measuring from a planet's surface.
- Dropping the minus sign.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity](../gravity.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Escape speed](../../../astrophysics_and_cosmology/orbits/escape_speed/escape_speed.md)
- **Used in results:** [Satellite: total energy in a circular orbit](../../../../objects/satellite/results/satellite_orbit_energy/satellite_orbit_energy.md)
- **Related:** [Newton's law of gravitation](../universal_gravitation/universal_gravitation.md), [Gravitational energy near the Earth's surface](../../energy/gravitational_potential_energy/gravitational_potential_energy.md)
- **Situations:** [Satellite: In a circular orbit](../../../../objects/satellite/situations/satellite_orbiting.md)
- **Objects:** [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-3-gravitational-potential-energy-and-total-energy>: Gravitational potential energy
<!-- END GENERATED: links -->
