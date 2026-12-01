---
tags: [object]
---

# Motor with propeller

<!-- BEGIN GENERATED: facts -->
**Directions and signs:** Up is positive for movement. Weight, thrust and drag are given as sizes, along with the direction each one acts. For spinning, the propeller's direction is positive.

| Property | Meaning | Unit |
|---|---|---|
| `m` | mass of everything being lifted | `kg` |
| `m_unit` | mass of the unit without extra load | `kg` |
| `T_max` | maximum thrust in the actual conditions | `N` |
| `D` | propeller diameter | `m` |
| `A_b` | body area used to measure air drag | `m^2` |
| `A_s` | body area in the propeller's airflow | `m^2` |
<!-- END GENERATED: facts -->

The propeller spins horizontally, with its shaft pointing up. A frictionless guide lets the whole unit move **only up and down**, and stops the motor's body from spinning. There is no wind.

Here, `m` is the mass of everything being lifted, including any extra load.

- **Thrust and the air pushed down are the same effect.** Count it only once.
- **Gravity always acts**, on the ground and in the air. G-force is different: it's how heavy the unit feels.
- **Ideal hover power isn't battery power.** The battery must supply more.
- To find the maximum extra mass, you must provide the maximum thrust. Phybook can't yet work it out from the battery and motor.

<!-- BEGIN GENERATED: links -->
## Connections

- **Parts:** [Motor](../motor/motor.md), [Propeller](../propeller/propeller.md)
- **Fields:** [Dynamics](../../fields/field_dynamics.md), [Aerodynamics](../../fields/field_aerodynamics.md), [Propulsion Physics](../../fields/field_propulsion_physics.md), [Rotational Dynamics](../../fields/field_rotational_dynamics.md), [Electromagnetism](../../fields/field_electromagnetism.md)

### Missing rules

- maximum thrust from the battery and motor
<!-- END GENERATED: links -->
