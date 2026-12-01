---
tags: [situation]
---

# Brake pad and disc: Braking

<!-- BEGIN GENERATED: links -->
**Object:** [Brake pad and disc](../disc_brake.md)

**Conditions:** disc is turning; both pads push equally; constant friction coefficient

| Effect | Direction | Calculate with | Also described by (don't add again) |
|---|---|---|---|
| friction from the first pad | opposite to the disc's motion | [Kinetic friction](../../../physics/classical_mechanics/friction/kinetic_friction/kinetic_friction.md) | – |
| friction from the second pad | opposite to the disc's motion | [Kinetic friction](../../../physics/classical_mechanics/friction/kinetic_friction/kinetic_friction.md) | – |
| torque from the wheel through the hub | in the direction of spin when the wheel drives the disc | [Newton's second law for rotation](../../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md) | – |

**Other rules:** [Torque](../../../physics/classical_mechanics/rotational_motion/torque/torque.md), [Rotational power](../../../physics/classical_mechanics/rotational_motion/rotational_power/rotational_power.md), [Newton's second law for rotation](../../../physics/classical_mechanics/rotational_motion/rotational_second_law/rotational_second_law.md), [Sliding wear (Archard)](../../../physics/materials_and_solid_mechanics/wear_and_lubrication/archard_wear/archard_wear.md), [Heat needed to change temperature](../../../physics/thermodynamics_and_heat_transfer/temperature/specific_heat/specific_heat.md)

**Results:** [Disc brake: braking torque](../results/disc_brake_torque/disc_brake_torque.md)

**Missing rules:** how brake friction changes with temperature
<!-- END GENERATED: links -->

The two pads are on opposite sides, so each has its **own** friction force. The pads' pushes balance, but both friction forces slow the disc. **Their torque isn't the total torque on the disc.** Include the wheel's torque, and the moment of inertia of everything that turns together. This page covers torques about the axle, not the disc's weight or the support forces from the hub.

Friction mostly turns the disc's energy into heat. Hot brakes may lose friction, which is called brake fade. Once the disc stops, use static friction instead.
