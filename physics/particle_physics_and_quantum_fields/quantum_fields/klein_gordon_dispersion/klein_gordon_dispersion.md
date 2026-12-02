---
tags: [rule, derived]
---

# Klein–Gordon frequency of a free field

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
omega**2 = (c_0 * k)**2 + (m * c_0**2 / hbar)**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega` | angular frequency | `rad/s` |
| `c_0` | speed of light in empty space | `m/s` |
| `k` | wave number | `rad/m` |
| `m` | rest mass | `kg` |
| `hbar` | reduced Planck constant | `J*s` |

- **Conditions:** `c_0 > 0`; `m >= 0`; `hbar > 0`
- **Assumes:** free relativistic scalar field; one wave with one frequency
- **Doesn't apply to:** interacting fields
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The Klein–Gordon equation describes a simple quantum field without spin. A wave in that field has this frequency. Lean combines the energy–momentum relation with **`E = ħω` and `p = ħk`**. It doesn't prove the field equation itself.

## Worked example

If `c₀k = 3.0` and `mc₀²/ħ = 4.0`, in the same frequency units, then `ω = √(3.0² + 4.0²) = 5.0` in those units (made-up values).

## When it works

Use it for free fields. Interactions can change it. Electrons have spin, so their full field uses the Dirac equation, though its free waves follow the same energy formula.

## Common mistakes

- Treating the Klein–Gordon field as an electron's full quantum field.
- Ignoring interactions when they matter.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum fields](../quantum_fields.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md), [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md), [Relativity](../../../../fields/field_relativity.md)
- **Builds on:** [Energy–momentum relation](../../../relativity/relativistic_energy_and_momentum/energy_momentum_relation/energy_momentum_relation.md)
- **Related:** [Wave equation](../../../waves_and_acoustics/wave_motion/wave_equation/wave_equation.md), [De Broglie wavelength](../../../quantum_mechanics/quantum_states/de_broglie_wavelength/de_broglie_wavelength.md), [Potential from a force carried by a massive particle](../yukawa_potential/yukawa_potential.md)

## Sources

- <https://ocw.mit.edu/courses/8-323-relativistic-quantum-field-theory-i-spring-2023/1JJCeeqqOswjWCNy_08ITgFhsfEHkFRcC_transcript.pdf>: The Klein–Gordon equation and relativistic fields
<!-- END GENERATED: links -->
