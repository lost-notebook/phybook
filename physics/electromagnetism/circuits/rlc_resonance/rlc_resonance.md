---
tags: [rule, derived]
---

# RLC resonance

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
omega_0 = 1 / sqrt(L * C)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega_0` | resonant angular frequency | `rad/s` |
| `L` | inductance | `H` |
| `C` | capacitance | `F` |

- **Conditions:** `L > 0`; `C > 0`
- **Assumes:** series RLC circuit; steady sine-wave AC; constant L and C
- **Doesn't apply to:** parallel circuits with significant resistance
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

At resonance, the effects of the inductor and capacitor cancel, so impedance is at its lowest and current is at its highest. Lean finds the frequency where the two effects are equal. This is how many radio tuners choose a station.

## Worked example

With `L = 0.010 H` and `C = 1.0 µF`, the resonant frequency is `1 / √(0.010 × 1.0 × 10⁻⁶) = 10 000 rad/s`, or about 1600 Hz (made-up values).

## When it works

Use it for a series RLC circuit. Some parallel circuits with resistance have a slightly different resonant frequency. **At resonance, the inductor and capacitor voltages can be much higher than the supply voltage.**

## Common mistakes

- Treating the answer as a frequency in hertz. Divide by 2π first.
- Thinking the inductor and capacitor voltages are low at resonance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md), [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Related:** [AC impedance of a series RLC circuit](../rlc_impedance/rlc_impedance.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/15-5-resonance-in-an-ac-circuit>: Resonance in a series RLC circuit
<!-- END GENERATED: links -->
