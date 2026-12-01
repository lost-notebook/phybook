---
tags: [rule, derived]
---

# AC impedance of a series RLC circuit

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
Z = sqrt(R**2 + (omega * L - 1 / (omega * C))**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Z` | size of the impedance | `ohm` |
| `R` | resistance | `ohm` |
| `omega` | angular frequency of the AC supply | `rad/s` |
| `L` | inductance | `H` |
| `C` | capacitance | `F` |

- **Conditions:** `R > 0`; `omega > 0`; `L > 0`; `C > 0`
- **Assumes:** resistor, inductor and capacitor are in series; steady sine-wave AC; constant R, L and C
- **Doesn't apply to:** the moments just after switching on; signals that aren't sine waves, unless each frequency is handled separately
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Impedance is like resistance for AC. The inductor and capacitor work against each other, so subtract their effects before combining the result with the resistance. Lean uses complex numbers, where the impedance is `R + j(ωL − 1/(ωC))`. `Z` is its size.

## Worked example

With `R = 30 Ω`, `ωL = 70 Ω` and `1/(ωC) = 30 Ω`, `Z = √(30² + 40²) = 50 Ω` (made-up values).

## When it works

Use it after the circuit settles, with one AC frequency. For supplies with several frequencies, work out each one separately. Use peak values together or RMS values together.

## Common mistakes

- Adding the three values directly.
- Using frequency in hertz instead of angular frequency, `ω = 2πf`.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Related:** [Ohm's law](../ohms_law/ohms_law.md), [Inductance](../../induction/inductance/inductance.md), [Capacitance](../../electrostatics/capacitance/capacitance.md), [Forced vibration](../../../classical_mechanics/oscillations/forced_amplitude/forced_amplitude.md), [RLC resonance](../rlc_resonance/rlc_resonance.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/15-3-rlc-series-circuits-with-ac>: Impedance of a series RLC circuit
<!-- END GENERATED: links -->
