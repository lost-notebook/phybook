---
tags: [rule, definition]
---

# Capacitance

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
C = Q / V
```

| Symbol | Meaning | Unit |
|---|---|---|
| `C` | capacitance | `F` |
| `Q` | size of the charge on each plate | `C` |
| `V` | size of the voltage between the plates | `V` |

- **Conditions:** `Q > 0`; `V > 0`
- **Assumes:** the two plates have equal and opposite charges; charge is proportional to voltage
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Capacitance is how much charge a capacitor stores for each volt. Its two plates hold equal and opposite charges, so its **total charge is zero**.

## Worked example

A capacitor holds 0.0012 C on one plate and −0.0012 C on the other, with 12 V between them (made-up values). Its capacitance is `0.0012 / 12 = 0.00010 F`, or 100 µF.

## When it works

Use it when charge is proportional to voltage. The capacitance of some real capacitors changes with voltage, temperature or age.

## Common mistakes

- Adding the charges on both plates.
- Using µF without converting to farads.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electrostatics](../electrostatics.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Energy stored in a capacitor](../capacitor_energy/capacitor_energy.md), [Capacitance of an isolated sphere](../isolated_sphere_capacitance/isolated_sphere_capacitance.md), [Parallel-plate capacitor](../parallel_plate_capacitor/parallel_plate_capacitor.md)
- **Related:** [RC circuit charging](../../circuits/rc_charging/rc_charging.md), [AC impedance of a series RLC circuit](../../circuits/rlc_impedance/rlc_impedance.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/8-1-capacitors-and-capacitance>: Capacitance as charge divided by voltage
<!-- END GENERATED: links -->
