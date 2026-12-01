---
tags: [rule, derived]
---

# Propulsive efficiency

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
eta_p = 2 / (1 + v_e / v_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eta_p` | propulsive efficiency | none |
| `v_e` | exhaust speed relative to the engine | `m/s` |
| `v_0` | flight speed relative to the air | `m/s` |

- **Conditions:** `v_0 > 0`; `v_e > v_0`
- **Assumes:** air-breathing engine moving forward; same mass flow rate in and out; exit pressure matches outside pressure; still air ahead of the engine
- **Doesn't apply to:** rockets; hovering; overall engine efficiency
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This shows how much of the power added to the flow pushes the vehicle forward. Moving **more air more gently** is usually more efficient, which is why many airliners have large fans. Lean divides useful power, `F v_0`, by the kinetic energy added each second.

## Worked example

A plane flies at 200 m/s, and its exhaust leaves at 300 m/s relative to the engine (made-up values). Its propulsive efficiency is `2 / (1 + 300 / 200) = 0.80`.

## When it works

It doesn't include losses inside the engine. Don't use it for rockets, or when stationary, such as while hovering.

## Common mistakes

- Treating it as the engine's overall efficiency.
- Using it for a rocket or a hovering drone.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Jet and rocket propulsion](../jet_and_rocket_propulsion.md)
- **Fields:** [Propulsion Physics](../../../../fields/field_propulsion_physics.md)
- **Builds on:** [General thrust equation](../general_thrust/general_thrust.md), [Power from a moving force](../../../classical_mechanics/energy/mechanical_power/mechanical_power.md)
- **Related:** [Betz limit](../../../earth_and_environmental_physics/renewable_energy/betz_limit/betz_limit.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node86.html>: Propulsive efficiency
<!-- END GENERATED: links -->
