---
tags: [rule, law]
---

# Time-independent Schrödinger equation

<!-- BEGIN GENERATED: facts -->
**Law**

```text
-hbar**2 * psi_xx(x) / (2 * m) + U(x) * psi(x) = E * psi(x)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `hbar` | reduced Planck constant | `J*s` |
| `psi_xx` | second derivative of the wave function | `1/m^2.5` |
| `m` | particle mass | `kg` |
| `U` | potential energy | `J` |
| `psi` | real wave function | `1/m^0.5` |
| `E` | state's energy | `J` |

- **Conditions:** `hbar > 0`; `m > 0`
- **Assumes:** one particle moves in one direction; potential energy doesn't change over time; speed is much lower than light; smooth real wave function in this Lean version
- **Doesn't apply to:** states that change over time; particles close to the speed of light; sharp boundaries without boundary conditions
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This finds states with one definite energy. A useful solution must also fit its boundaries and have a total probability of 1, so confined particles often have only **certain energies**.

## Worked example

A flat wave function isn't allowed inside an infinite box because it must be zero at the walls.

## When it works

This version covers one dimension and smooth potentials. Walls or sharp edges need boundary conditions. Use another equation for states that change over time or move close to light speed.

## Common mistakes

- Ignoring boundary conditions.
- Using it for every moving quantum state.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Schrödinger equation](../schrodinger_equation.md)
- **Fields:** [Quantum Mechanics](../../../../fields/field_quantum_mechanics.md)
- **Used to derive:** [Particle in an infinite box](../../quantum_systems/particle_in_box/particle_in_box.md)
- **Related:** [First-order quantum energy change](../../perturbation_theory/first_order_energy_shift/first_order_energy_shift.md), [Tunnelling through a wide, high barrier](../../quantum_systems/barrier_tunnelling/barrier_tunnelling.md), [Quantum harmonic oscillator](../../quantum_systems/quantum_oscillator/quantum_oscillator.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/7-4-the-quantum-particle-in-a-box>: The Schrödinger equation for a particle in a box
<!-- END GENERATED: links -->
