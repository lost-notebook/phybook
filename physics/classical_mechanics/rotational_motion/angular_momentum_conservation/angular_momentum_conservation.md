---
tags: [rule, law]
---

# Conservation of angular momentum

<!-- BEGIN GENERATED: facts -->
**Law**

```text
L_i = L_f
```

| Symbol | Meaning | Unit |
|---|---|---|
| `L_i` | starting angular momentum about the axis | `kg*m^2/s` |
| `L_f` | final angular momentum about the same axis | `kg*m^2/s` |

- **Assumes:** no net outside torque about the axis
- **Doesn't apply to:** a significant net outside torque
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

With no net outside torque, angular momentum stays the same. A skater who pulls in their arms lowers their moment of inertia, so they spin faster. Pulling in their arms takes work, so their **rotational energy increases**.

## Worked example

A skater spins at 4.0 rad/s with `I = 3.0 kg·m²`, then pulls in their arms so `I = 1.5 kg·m²` (made-up values). Angular momentum stays at 12 kg·m²/s, so they now spin at `12 / 1.5 = 8.0 rad/s`.

## When it works

Use it when the net outside torque about the axis is zero or too small to matter. An object can change shape, as long as you use its new moment of inertia.

## Common mistakes

- Assuming rotational energy stays the same too.
- Using different axes for the start and end.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Rotational motion](../rotational_motion.md)
- **Fields:** [Rotational Dynamics](../../../../fields/field_rotational_dynamics.md)
- **Related:** [Angular momentum](../angular_momentum/angular_momentum.md), [Conservation of momentum for two objects](../../momentum/momentum_conservation/momentum_conservation.md), [Rotational kinetic energy](../rotational_kinetic_energy/rotational_kinetic_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/11-3-conservation-of-angular-momentum>: Angular momentum conservation with no net outside torque
<!-- END GENERATED: links -->
