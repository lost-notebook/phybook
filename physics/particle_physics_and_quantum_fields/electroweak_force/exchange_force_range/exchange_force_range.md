---
tags: [rule, derived]
---

# Estimated range of a force

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
d = hbar / (m * c_0)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `d` | estimated range | `m` |
| `hbar` | reduced Planck constant | `J*s` |
| `m` | mass of the exchange particle | `kg` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `hbar > 0`; `m > 0`; `c_0 > 0`
- **Assumes:** exchange particle has mass; rough estimate using energy and time uncertainty; not a full quantum field calculation
- **Doesn't apply to:** an exact range; the strong force between quarks
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Forces carried by heavier particles usually act over shorter distances. This helps explain why the weak force, carried by heavy W and Z particles, has a **very short range**. Lean uses the estimates `Δt = ħ/(mc₀²)` and `d = c₀Δt`.

## Worked example

A W boson has a mass of about `1.42 × 10⁻²⁵ kg`. This gives `1.055 × 10⁻³⁴ / (1.42 × 10⁻²⁵ × 2.998 × 10⁸) ≈ 2.5 × 10⁻¹⁸ m`.

## When it works

This is only an estimate, **not a sharp limit**. Don't use it for the strong force between quarks, which is carried by gluons with no mass.

## Common mistakes

- Treating it as an exact cutoff.
- Using it for the strong force between quarks.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electroweak force](../electroweak_force.md)
- **Fields:** [Particle Physics and Quantum Fields](../../../../fields/field_particle_physics_and_quantum_fields.md)
- **Builds on:** [Relativistic energy](../../../relativity/relativistic_energy_and_momentum/relativistic_energy/relativistic_energy.md)
- **Related:** [Heisenberg uncertainty principle](../../../quantum_mechanics/operators_and_measurement/uncertainty_principle/uncertainty_principle.md), [W boson mass from the Higgs field](../../higgs_mechanism/w_boson_mass/w_boson_mass.md), [Potential from a force carried by a massive particle](../../quantum_fields/yukawa_potential/yukawa_potential.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/11-5-the-standard-model>: Estimating the range of the weak force
<!-- END GENERATED: links -->
