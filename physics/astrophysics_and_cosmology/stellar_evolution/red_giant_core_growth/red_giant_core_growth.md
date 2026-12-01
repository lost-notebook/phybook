---
tags: [rule, law]
---

# Red giant luminosity and core growth

<!-- BEGIN GENERATED: facts -->
**Law**

```text
Lum = eps * mdot * c_0**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Lum` | star's luminosity | `W` |
| `eps` | fraction of rest energy released, about 0.007 for hydrogen | none |
| `mdot` | rate hydrogen burns and the helium core grows | `kg/s` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `eps > 0`; `eps < 1`; `mdot >= 0`; `c_0 > 0`
- **Assumes:** low-mass star on the red giant branch; hydrogen burns in a thin shell around a helium core; this burning provides all its luminosity
- **Doesn't apply to:** stars burning helium; stars that get significant energy from other sources
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

After hydrogen runs out in its centre, a low-mass star burns hydrogen in a **shell around its helium core**. The helium this makes increases the core's mass. A brighter star must burn hydrogen faster, so its core also grows faster.

## Worked example

If the core grows at `6.0 × 10¹⁴ kg/s`, then `0.007 × 6.0 × 10¹⁴ × (2.998 × 10⁸)² ≈ 3.8 × 10²⁹ W` (made-up growth rate).

## When it works

Use it for this stage only. Other stages can have other fuels or more than one source of energy. It doesn't show how the star's brightness changes over time without a rule linking brightness and core mass.

## Common mistakes

- Using it when helium is also burning.
- Thinking all of the hydrogen's mass becomes energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Stellar evolution](../stellar_evolution.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md), [Nuclear Physics](../../../../fields/field_nuclear_physics.md)
- **Related:** [Simple star luminosity](../../stars/star_luminosity/star_luminosity.md), [Relativistic energy](../../../relativity/relativistic_energy_and_momentum/relativistic_energy/relativistic_energy.md)

## Sources

- <https://ocw.mit.edu/courses/8-901-astrophysics-i-spring-2006/3be00d8feb60af7efdf62202d83f4627_ps5.pdf>: Luminosity from hydrogen burning and core growth in red giants
<!-- END GENERATED: links -->
