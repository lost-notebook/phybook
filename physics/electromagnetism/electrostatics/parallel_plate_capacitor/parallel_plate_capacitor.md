---
tags: [rule, derived]
---

# Parallel-plate capacitor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
C = eps * A / d
```

| Symbol | Meaning | Unit |
|---|---|---|
| `C` | capacitance | `F` |
| `eps` | permittivity of the material between the plates | `F/m` |
| `A` | area of one plate | `m^2` |
| `d` | distance between the plates | `m` |

- **Conditions:** `eps > 0`; `A > 0`; `d > 0`
- **Assumes:** wide, parallel plates close together; edge effects can be ignored; one uniform material between the plates
- **Doesn't apply to:** plates far apart compared with their size
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Larger plates that are closer together hold more charge for each volt. Lean starts with the uniform field between ideal plates, `E = Q / (εA)`, which comes from Gauss's law. Without a material between the plates, `ε₀ ≈ 8.85 × 10⁻¹² F/m`.

## Worked example

Two 0.010 m² plates are 0.0010 m apart in air (made-up values). Their capacitance is `8.85 × 10⁻¹² × 0.010 / 0.0010 ≈ 8.9 × 10⁻¹¹ F`, or 89 pF.

## When it works

Use it when the gap is much smaller than the plates. Fields near the edges make the real value a little different.

## Common mistakes

- Using the total area of both plates.
- Using the permittivity of empty space when another material fills the gap.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Voltage in a uniform electric field](../uniform_field_voltage/uniform_field_voltage.md), [Capacitance](../capacitance/capacitance.md)
- **Related:** [Maxwell's equations (integral form)](../../maxwells_equations/maxwell_equations/maxwell_equations.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/8-1-capacitors-and-capacitance>: Capacitance of parallel plates
- <https://openstax.org/books/university-physics-volume-2/pages/8-4-capacitor-with-a-dielectric>: Effect of a material between the plates
<!-- END GENERATED: links -->
