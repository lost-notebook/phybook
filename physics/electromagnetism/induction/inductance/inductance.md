---
tags: [rule, definition]
---

# Inductance

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
V = L * di_dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V` | voltage drop across the inductor, in the direction of the current | `V` |
| `L` | inductance | `H` |
| `di_dt` | rate of change of the current | `A/s` |

- **Conditions:** `L > 0`
- **Assumes:** constant inductance; resistance of the inductor is handled separately
- **Doesn't apply to:** saturated cores
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An inductor resists **changes** in current. Here, `V` is its voltage drop in the direction of the current. The voltage generated inside it, called its EMF, has the opposite sign: `−L di/dt`.

## Worked example

Current through a 0.010 H inductor rises at 200 A/s (made-up values). The voltage across it is `0.010 × 200 = 2.0 V`.

## When it works

Use it when inductance stays constant. An iron core can saturate at high current, which lowers its inductance. **Suddenly stopping the current can create a dangerous voltage.**

## Common mistakes

- Mixing up the voltage drop and the generated EMF. They have opposite signs.
- Saying an ideal inductor has a voltage when its current is steady.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Induction](../induction.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [RL circuit switching on](../../circuits/rl_current/rl_current.md), [Energy stored in an inductor](../inductor_energy/inductor_energy.md)
- **Related:** [Faraday's law for a coil](../faraday_coil/faraday_coil.md), [AC impedance of a series RLC circuit](../../circuits/rlc_impedance/rlc_impedance.md), [Magnetic field inside a long solenoid](../../magnetism/solenoid_magnetic_field/solenoid_magnetic_field.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/14-2-self-inductance-and-inductors>: Self-inductance, and the voltage from a changing current
<!-- END GENERATED: links -->
