---
tags: [rule, derived]
---

# Drude conductivity

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
sigma = n * e**2 * tau / m_e
```

| Symbol | Meaning | Unit |
|---|---|---|
| `sigma` | electrical conductivity | `S/m` |
| `n` | moving electrons in each cubic metre | `1/m^3` |
| `e` | size of an electron's charge | `C` |
| `tau` | average time used in the model between collisions | `s` |
| `m_e` | effective mass of the electrons | `kg` |

- **Conditions:** `n > 0`; `e > 0`; `tau > 0`; `m_e > 0`
- **Assumes:** steady current in a small electric field; simple Drude model with one kind of electron
- **Doesn't apply to:** superconductors; strong electric fields
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In this simple model, an electric field makes electrons drift, while collisions hold them back. Lean starts with the average drift speed, `v = eEτ/m_e`, then uses `J = n e v` and `J = σE`. `J` is the current through each square metre.

## Worked example

With `n = 8.5 × 10²⁸` per m³, `τ = 2.5 × 10⁻¹⁴ s` and `m_e = 9.11 × 10⁻³¹ kg`, `σ = 8.5 × 10²⁸ × (1.602 × 10⁻¹⁹)² × 2.5 × 10⁻¹⁴ / (9.11 × 10⁻³¹) ≈ 6.0 × 10⁷ S/m` (approximate values for copper).

## When it works

It's useful for simple conductors, but it gives some properties of real metals wrongly. Quantum theory explains why only electrons near the Fermi energy matter most. Superconductors need another model.

## Common mistakes

- Thinking electrons drift through a wire at the speed of light.
- Using it for a superconductor.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electron bands](../electron_bands.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Related:** [Ohm's law](../../../electromagnetism/circuits/ohms_law/ohms_law.md), [Electric current](../../../electromagnetism/circuits/electric_current/electric_current.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/9-3-resistivity-and-resistance>: Conductivity and resistivity
- <https://openstax.org/books/university-physics-volume-3/pages/9-4-free-electron-model-of-metals>: Free electrons in metals
<!-- END GENERATED: links -->
