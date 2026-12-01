---
tags: [result, derived]
---

# Satellite: total energy in a circular orbit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E = -G * M * m / (2 * r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E` | total mechanical energy | `J` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `M` | planet mass | `kg` |
| `m` | satellite mass | `kg` |
| `r` | distance between centres | `m` |

- **Conditions:** `G > 0`; `M > 0`; `m > 0`; `r > 0`
- **Assumes:** circular orbit around a much heavier planet; no drag or thrust; zero potential energy at infinite distance
- **Doesn't apply to:** oval orbits without replacing r; orbits with drag or thrust
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The total energy is negative because the satellite is **bound by gravity**. A larger circular orbit has more total energy, even though its speed is lower.

## Worked example

For a 1000 kg satellite, 7.0 × 10⁶ m from Earth's centre, the energy is `−6.67 × 10⁻¹¹ × 5.97 × 10²⁴ × 1000 / (2 × 7.0 × 10⁶) ≈ −2.84 × 10¹⁰ J` (made-up mass and orbit).

## When it works

It doesn't include the satellite's internal or stored energy. An oval orbit needs half of its longest diameter in place of `r`.

## Common mistakes

- Thinking a larger orbit must be faster because it has more total energy.
- Using height above the ground.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Satellite](../../satellite.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Circular orbit speed](../../../../physics/astrophysics_and_cosmology/orbits/circular_orbit_speed/circular_orbit_speed.md), [Kinetic energy](../../../../physics/classical_mechanics/energy/kinetic_energy/kinetic_energy.md), [Gravitational energy of two objects](../../../../physics/classical_mechanics/gravity/gravitational_potential_energy_general/gravitational_potential_energy_general.md)
- **Situations:** [Satellite: In a circular orbit](../../situations/satellite_orbiting.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-4-satellite-orbits-and-energy>: Energy of a circular orbit
<!-- END GENERATED: links -->
