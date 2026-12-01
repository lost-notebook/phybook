---
tags: [rule, definition]
---

# Biot number

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Bi = h * L_c / k_s
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Bi` | Biot number | none |
| `h` | convection coefficient | `W/(m^2*K)` |
| `L_c` | the object's volume divided by its surface area | `m` |
| `k_s` | thermal conductivity of the solid | `W/(m*K)` |

- **Conditions:** `h > 0`; `L_c > 0`; `k_s > 0`
- **Assumes:** the whole surface used for L_c exchanges heat with the fluid
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

The Biot number compares how hard it is for heat to move **inside** an object with how hard it is for heat to leave its surface. If it's small, usually below about 0.1, the object's temperature is nearly the same throughout.

## Worked example

A small metal part has `L_c = 0.0050 m` and `k_s = 50 W/(m·K)`, with `h = 10 W/(m²·K)`. So `Bi = 10 × 0.0050 / 50 = 0.0010` (made-up values). Its temperature is nearly the same throughout.

## When it works

Use the conductivity of the **solid**, not the fluid. Sources may define the length differently, so use the guideline that goes with your definition.

## Common mistakes

- Using the fluid's conductivity. That gives a different value, called the Nusselt number.
- Using the 0.1 guideline with a different definition of length.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Convection](../convection.md)
- **Fields:** [Heat Transfer](../../../../fields/field_heat_transfer.md)
- **Related:** [Convection (Newton's law of cooling)](../newton_convection/newton_convection.md), [Fourier's law for a flat wall](../../conduction/fourier_conduction/fourier_conduction.md), [Cooling over time](../newton_cooling/newton_cooling.md)
- **Situations:** [Cup of tea: Cooling in a covered cup](../../../../objects/cup_of_tea/situations/cup_of_tea_cooling.md)
- **Objects:** [Cup of tea](../../../../objects/cup_of_tea/cup_of_tea.md)

## Sources

- <https://web.mit.edu/16.unified/www/FALL/thermodynamics/notes/node129.html>: Biot number, and when an object can be treated as having one temperature
- <https://ntrs.nasa.gov/api/citations/20040070814/downloads/20040070814.pdf>: The Biot number, with L as volume divided by surface area (pages 1 and 6)
- <https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=907480>: The 0.1 guideline, using volume divided by surface area, except for spheres, where it uses the diameter (page 612, PDF page 7)
<!-- END GENERATED: links -->
