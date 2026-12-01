---
tags: [rule, derived]
---

# Two equal masses joined by springs

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
omega_1 = sqrt(k / m)
omega_2 = sqrt((k + 2 * k_c) / m)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `omega_1` | angular frequency when both masses move together | `rad/s` |
| `omega_2` | angular frequency when they move in opposite directions | `rad/s` |
| `k` | constant of each outer spring | `N/m` |
| `m` | mass of each object | `kg` |
| `k_c` | constant of the spring between them | `N/m` |

- **Conditions:** `m > 0`; `k > 0`; `k_c >= 0`
- **Assumes:** two equal masses moving along one line; identical outer springs attached to fixed walls; ideal springs; no damping
- **Doesn't apply to:** different masses or outer springs; damping
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Two joined masses have two simple ways to vibrate, called **modes**. When they move together, the middle spring doesn't stretch. When they move in opposite directions, it stretches twice as far as each mass moves, so the vibration is faster. Any other motion is a mix of these two modes.

For simple harmonic motion, each mode has its own force balance: `k A = m ω₁² A` and `(k + 2k_c) A = m ω₂² A`. Lean starts with these.

## Worked example

With `m = 1.0 kg`, `k = 100 N/m` and `k_c = 22 N/m`, the angular frequencies are `√(100 / 1.0) = 10` and `√(144 / 1.0) = 12` rad/s (made-up values).

## When it works

Use it for this symmetrical setup. Different masses or springs need a more general method, using eigenvalues.

## Common mistakes

- Using it when the masses or outer springs are different.
- Expecting every motion to have just one frequency.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Oscillations](../oscillations.md)
- **Fields:** [Vibrations and Oscillations](../../../../fields/field_vibrations_and_oscillations.md)
- **Related:** [Hooke's law for a spring](../../forces/spring_force/spring_force.md), [Simple harmonic motion](../simple_harmonic_motion/simple_harmonic_motion.md), [Vibrations in a line of atoms](../../../condensed_matter/lattice_vibrations/lattice_wave_frequency/lattice_wave_frequency.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/15-1-simple-harmonic-motion>: Angular frequency from mass and spring stiffness
<!-- END GENERATED: links -->
