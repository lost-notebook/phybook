---
tags: [rule, definition]
---

# Voltage

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
V_ab = W_ab / q
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_ab` | voltage from a to b | `V` |
| `W_ab` | work done by the electric force as the charge moves from a to b | `J` |
| `q` | charge that moves | `C` |

- **Conditions:** `q != 0`
- **Assumes:** the work doesn't depend on the path
- **Doesn't apply to:** paths around changing magnetic fields
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Voltage is the energy difference for each coulomb between two points. Here, `V_ab` is positive when point a is at a **higher** voltage than point b. It's always measured **between two points**.

## Worked example

The electric force does 12 J of work as 1.0 C moves from a to b (made-up values). So a is `12 / 1.0 = 12 V` higher than b.

## When it works

Use it when the work doesn't depend on the path. Changing magnetic fields can make it depend on the path, so voltage needs more care there.

## Common mistakes

- Giving the voltage at one point without saying what it's measured from.
- Mixing up voltage and current.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Voltage in a uniform electric field](../uniform_field_voltage/uniform_field_voltage.md)
- **Related:** [Work](../../../classical_mechanics/energy/work/work.md), [Kirchhoff's voltage law](../../circuits/kirchhoff_voltage_law/kirchhoff_voltage_law.md)
- **Situations:** [Neon sign: Starting to glow](../../../../objects/neon_sign/situations/neon_sign_starting.md)
- **Objects:** [Neon sign](../../../../objects/neon_sign/neon_sign.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/7-2-electric-potential-and-potential-difference>: Potential difference as energy per unit of charge
<!-- END GENERATED: links -->
