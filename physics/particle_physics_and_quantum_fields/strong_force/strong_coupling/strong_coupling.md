---
tags: [rule, law]
---

# Strength of the strong force

<!-- BEGIN GENERATED: facts -->
**Law**

```text
alpha_s = 12 * pi / ((33 - 2 * n_f) * log(Q_e**2 / Lam**2))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `alpha_s` | strength of the strong interaction | none |
| `n_f` | number of quark types included at this energy | none |
| `Q_e` | energy scale of the interaction | `J` |
| `Lam` | measured QCD scale, as an energy | `J` |

- **Conditions:** `Lam > 0`; `Q_e > Lam`; `n_f is a whole number from 0 to 16`
- **Assumes:** lowest-order formula with three colours; energy scale is far above Lam; Lam matches the chosen number of quark types
- **Doesn't apply to:** energies near or below Lam; accurate work without higher-order terms
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The strong force between quarks gets **weaker at higher energies**. This is called asymptotic freedom. At low energies the interaction gets stronger, so this simple formula stops working.

The MIT slides use momentum transfer. This rule writes that scale and `Λ` as energies.

## Worked example

With `n_f = 5`, `Q_e = 91 GeV` and `Lam = 0.20 GeV`, the strength is `12π / ((33 − 2 × 5) × ln((91 / 0.20)²)) ≈ 0.13` (made-up `Lam`).

## When it works

Use it only when `Q_e` is far above `Lam`. Accurate work needs more terms. `Lam` depends on the number of quark types and the calculation method.

## Common mistakes

- Using it near or below `Lam`.
- Thinking the result going to infinity near `Lam` is a real prediction.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Strong force](../strong_force.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Related:** [Fine-structure constant](../../quantum_electrodynamics/fine_structure_constant/fine_structure_constant.md), [Strength of electromagnetism at high energy](../../quantum_electrodynamics/qed_running_coupling/qed_running_coupling.md)

## Sources

- <https://ocw.mit.edu/courses/8-701-introduction-to-nuclear-and-particle-physics-fall-2020/b8c3b6df081f29cf3584208c0448f7c9_MIT8_701f20_lec5.5.pdf>: How the strong coupling changes with energy (slide 6)
<!-- END GENERATED: links -->
