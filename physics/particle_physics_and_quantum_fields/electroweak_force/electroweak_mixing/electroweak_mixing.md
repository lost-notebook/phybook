---
tags: [rule, law]
---

# Couplings of the electroweak force

<!-- BEGIN GENERATED: facts -->
**Law**

```text
g_w * sin(theta_w) = g_e
g_z * cos(theta_w) = g_e
```

| Symbol | Meaning | Unit |
|---|---|---|
| `g_w` | coupling of the W part of the weak force | none |
| `g_z` | coupling of the other (hypercharge) part | none |
| `g_e` | electromagnetic coupling | none |
| `theta_w` | weak mixing angle | `rad` |

- **Conditions:** `theta_w > 0`; `theta_w < pi/2`
- **Assumes:** Standard Model; lowest order, ignoring how couplings change with energy
- **Doesn't apply to:** higher-order calculations without corrections
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In the Standard Model, electromagnetism and the weak force come from one **electroweak** force. The **weak mixing angle** sets how they share it, linking the strength of electromagnetism to the strengths of the two weak parts.

## Worked example

With a made-up mixing angle where `sin(theta_w) = 0.48` and `g_e = 0.30`, the W coupling is `g_w = 0.30 / 0.48 = 0.63`.

## When it works

It holds at the simplest level of the Standard Model. The couplings slowly change with collision energy, so give the energy when quoting values.

## Common mistakes

- Mixing up couplings with the fine-structure constant, which is the electromagnetic coupling squared over 4π.
- Ignoring the energy at which the couplings are given.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electroweak force](../electroweak_force.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [W boson mass from the Higgs field](../../higgs_mechanism/w_boson_mass/w_boson_mass.md), [Fine-structure constant](../../quantum_electrodynamics/fine_structure_constant/fine_structure_constant.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/c89f9c5c4fe7a4edb396329a6b80088d_MIT8_701f20_lec6.2.pdf>: Electroweak mixing links the weak couplings and the electric charge
<!-- END GENERATED: links -->
