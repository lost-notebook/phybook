---
tags: [rule, law]
---

# Newton's law of gravitation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
F = G * m_1 * m_2 / r**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F` | size of the pull between the objects | `N` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `m_1` | mass of the first object | `kg` |
| `m_2` | mass of the second object | `kg` |
| `r` | distance between their centres | `m` |

- **Conditions:** `G > 0`; `m_1 > 0`; `m_2 > 0`; `r > 0`
- **Assumes:** point masses, or spheres whose mass is spread evenly around the centre; weak gravity
- **Doesn't apply to:** very strong gravity; overlapping objects
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Every pair of masses pulls on each other. Doubling the distance between their centres makes the pull **four times weaker**. Each object pulls on the other equally hard.

## Worked example

With `G ≈ 6.67 × 10⁻¹¹ N·m²/kg²`, two 1000 kg spheres whose centres are 2.0 m apart pull on each other with `6.67 × 10⁻¹¹ × 1000 × 1000 / 2.0² ≈ 1.7 × 10⁻⁵ N` (made-up masses and distance).

## When it works

It works for small objects far apart, and for spheres that don't overlap. Very strong gravity needs general relativity.

## Common mistakes

- Measuring from the surface instead of the centre.
- Forgetting to square the distance.
- Thinking the heavier object pulls harder than the lighter one.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity](../gravity.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Used to derive:** [Circular orbit speed](../../../astrophysics_and_cosmology/orbits/circular_orbit_speed/circular_orbit_speed.md), [Strength of gravity from a sphere](../surface_gravity/surface_gravity.md)
- **Related:** [Newton's third law](../../dynamics/newton_third_law/newton_third_law.md), [Gravitational energy of two objects](../gravitational_potential_energy_general/gravitational_potential_energy_general.md), [Extra gravity from a flat slab of rock (Bouguer correction)](../../../earth_and_environmental_physics/gravity_and_isostasy/bouguer_slab_gravity/bouguer_slab_gravity.md), [Coulomb's law](../../../electromagnetism/electrostatics/coulombs_law/coulombs_law.md)
- **Situations:** [Satellite: In a circular orbit](../../../../objects/satellite/situations/satellite_orbiting.md)
- **Objects:** [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-1-newtons-law-of-universal-gravitation>: The law, and measuring distance between centres
<!-- END GENERATED: links -->
