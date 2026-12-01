---
tags: [rule, experimental]
---

# Ideal diode equation

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
I = I_0 * (exp(e_q * V / (k_B * T)) - 1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | current through the diode | `A` |
| `I_0` | measured saturation current | `A` |
| `e_q` | size of an electron's charge | `C` |
| `V` | voltage across the diode's junction, positive when forward | `V` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature of the junction | `K` |

- **Conditions:** `I_0 > 0`; `e_q > 0`; `k_B > 0`; `T > 0`
- **Assumes:** ideal p–n junction; I_0 matches this diode and temperature; no breakdown; the diode's extra resistance can be ignored; current produced by light can be ignored
- **Doesn't apply to:** reverse breakdown; high currents without allowing for extra resistance; junctions where light produces noticeable current, such as working solar cells
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A diode lets current flow easily one way and almost blocks it the other way. In the forward direction, the current rises **very quickly** with voltage. This is the ideal model, where `I_0` is measured.

## Worked example

A diode has `I_0 = 1.0 × 10⁻¹² A` at 300 K, where `k_B T / e ≈ 0.0259 V`. At 0.60 V, the current is about `10⁻¹² × (e^(0.60 / 0.0259) − 1) ≈ 0.012 A` (made-up values).

## When it works

Many real diodes need an extra number, called an ideality factor, and their internal resistance matters at high current. `I_0` changes a lot with temperature, so always use a value for the diode's actual temperature. This doesn't cover reverse breakdown. If light produces noticeable current, as in a working solar cell, the equation needs another term.

## Common mistakes

- Connecting an LED straight to a battery, with nothing to limit the current.
- Using one `I_0` at every temperature.
- Assuming every diode drops exactly 0.7 V.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electronics](../electronics.md)
- **Also in:** [Condensed matter](../../../condensed_matter/condensed_matter.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md), [Solid-State Physics](../../../../fields/field_solid_state_physics.md)
- **Related:** [Built-in voltage of a p–n junction](../../../condensed_matter/semiconductors/built_in_voltage/built_in_voltage.md)
- **Situations:** [Battery-powered LED light: On](../../../../objects/led_light/situations/led_light_on.md)
- **Objects:** [Battery-powered LED light](../../../../objects/led_light/led_light.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/9-7-semiconductor-devices>: Current through an ideal p–n junction diode
- <https://ocw.mit.edu/courses/2-627-fundamentals-of-photovoltaics-fall-2013/05acc0e68da1e76e03e54df54fdcfcf8_MIT2_627F13_lec06.pdf>: Separate diode equations with and without current produced by light (slide 13)
<!-- END GENERATED: links -->
