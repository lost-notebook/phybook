---
tags: [rule, derived]
---

# Escape speed

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v_e = sqrt(2 * G * M / r)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_e` | lowest ideal escape speed | `m/s` |
| `G` | gravitational constant | `N*m^2/kg^2` |
| `M` | mass being escaped | `kg` |
| `r` | starting distance from its centre | `m` |

- **Conditions:** `G > 0`; `M > 0`; `r > 0`
- **Assumes:** launch with no thrust or drag afterward; larger mass stays almost still; only its gravity matters; outside an evenly balanced, non-spinning sphere
- **Doesn't apply to:** rockets that continue using thrust; air drag; launch planning
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

At this speed, an object has just enough kinetic energy to get far away, where its speed approaches zero. It can move in **any direction that doesn't hit the planet**. Lean uses conservation of energy.

## Worked example

At Earth's surface, without air or spin, this is `√(2 × 6.67 × 10⁻¹¹ × 5.97 × 10²⁴ / (6.37 × 10⁶)) ≈ 11 200 m/s`.

## When it works

Rockets can continue using their engines, so they don't need to reach this speed immediately. Air drag and Earth's spin also matter. This isn't a launch calculator.

## Common mistakes

- Thinking every rocket must instantly reach this speed.
- Including continuous rocket thrust in this energy balance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Orbits](../orbits.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Classical Mechanics](../../../../fields/field_classical_mechanics.md)
- **Builds on:** [Kinetic energy](../../../classical_mechanics/energy/kinetic_energy/kinetic_energy.md), [Gravitational energy of two objects](../../../classical_mechanics/gravity/gravitational_potential_energy_general/gravitational_potential_energy_general.md), [Conservation of mechanical energy](../../../classical_mechanics/energy/mechanical_energy_conservation/mechanical_energy_conservation.md)
- **Related:** [Circular orbit speed](../circular_orbit_speed/circular_orbit_speed.md)
- **Situations:** [Satellite: In a circular orbit](../../../../objects/satellite/situations/satellite_orbiting.md)
- **Objects:** [Satellite](../../../../objects/satellite/satellite.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/13-3-gravitational-potential-energy-and-total-energy>: Escape velocity and total energy
<!-- END GENERATED: links -->
