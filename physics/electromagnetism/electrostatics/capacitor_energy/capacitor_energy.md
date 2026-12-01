---
tags: [rule, derived]
---

# Energy stored in a capacitor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
U = C * V**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | stored energy | `J` |
| `C` | capacitance | `F` |
| `V` | voltage between the plates | `V` |

- **Conditions:** `C > 0`; `V >= 0`
- **Assumes:** constant capacitance; charged from zero
- **Doesn't apply to:** capacitance that changes with voltage
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

As a capacitor charges, each extra bit of charge takes more work, because the voltage is higher. Lean adds up this work with an integral. Doubling the voltage stores **four times** the energy.

## Worked example

A 100 µF capacitor at 12 V stores `0.00010 × 12² / 2 = 0.0072 J` (made-up values).

## When it works

Use it when capacitance stays constant. **A charged capacitor can be dangerous**, even after the power is switched off.

## Common mistakes

- Forgetting the ½.
- Assuming a capacitor is safe once it's unplugged.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Capacitance](../capacitance/capacitance.md)
- **Related:** [Energy stored in an inductor](../../induction/inductor_energy/inductor_energy.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/8-3-energy-stored-in-a-capacitor>: Energy stored in a capacitor
<!-- END GENERATED: links -->
