---
tags: [rule, derived]
---

# Non-inverting op-amp

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
V_out = V_in * (R_1 + R_2) / R_2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_out` | output voltage | `V` |
| `V_in` | input voltage | `V` |
| `R_1` | resistor from the output to the inverting input | `ohm` |
| `R_2` | resistor from the inverting input to ground | `ohm` |

- **Conditions:** `R_1 > 0`; `R_2 > 0`
- **Assumes:** ideal op-amp with negative feedback; its two inputs are at the same voltage; no current flows into its inputs; the output stays within its limits
- **Doesn't apply to:** an output at its limit; high frequencies near the op-amp's limit; inverting amplifiers
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An op-amp amplifies the voltage difference between its two inputs. Negative feedback makes the amplifier's gain depend almost entirely on **two resistors**. The resistors act as a voltage divider, which Lean uses in the proof.

## Worked example

With `R_1 = 90 kΩ` and `R_2 = 10 kΩ`, the gain is 10, so a 0.20 V input gives 2.0 V (made-up values).

## When it works

Use it when the circuit is stable, and within the op-amp's limits. The output can't go beyond what its power supply allows. Real op-amps also have limits on speed and current.

## Common mistakes

- Swapping the resistors. Sources may label them differently.
- Expecting an output higher than the supply voltage.
- Using it for an inverting amplifier.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electronics](../electronics.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Voltage divider](../../circuits/voltage_divider/voltage_divider.md)

## Sources

- <https://ocw.mit.edu/courses/6-002-circuits-and-electronics-spring-2007/8dcd447b7211b053e4dac01d80555d89_6002_l19.pdf>: The ideal op-amp model and a non-inverting amplifier with two feedback resistors
<!-- END GENERATED: links -->
