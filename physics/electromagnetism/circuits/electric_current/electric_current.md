---
tags: [rule, definition]
---

# Electric current

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
i = dQ / dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `i` | average current | `A` |
| `dQ` | charge that passes a point | `C` |
| `dt` | time taken | `s` |

- **Conditions:** `dt > 0`
- **Assumes:** charge is counted as positive in the chosen direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Current is how much charge passes a point each second. By convention, it points the way positive charge would move. In metal wires, electrons actually drift **the other way**.

## Worked example

6.0 C passes through a wire in 3.0 s (made-up values). The average current is `6.0 / 3.0 = 2.0 A`.

## When it works

This gives the average current over time. For the current at one moment, use the rate at which charge passes.

## Common mistakes

- Thinking current gets used up in a circuit. Energy is transferred, but the charge keeps moving.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Circuits](../circuits.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Used to derive:** [Magnetic force on a wire](../../magnetism/magnetic_force_on_wire/magnetic_force_on_wire.md)
- **Related:** [Drude conductivity](../../../condensed_matter/electron_bands/drude_conductivity/drude_conductivity.md), [Kirchhoff's current law](../kirchhoff_current_law/kirchhoff_current_law.md)
- **Situations:** [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md), [Ionisation smoke detector: Checking for smoke](../../../../objects/smoke_detector/situations/smoke_detector_monitoring.md)
- **Objects:** [Battery-powered LED light](../../../../objects/led_light/led_light.md), [Ionisation smoke detector](../../../../objects/smoke_detector/smoke_detector.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/9-1-electrical-current>: Current as the charge passing each second
<!-- END GENERATED: links -->
