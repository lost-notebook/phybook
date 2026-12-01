---
tags: [rule, experimental]
---

# Paschen voltage for a gas gap

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
V_b = B_g * p * d / log(A_g * p * d / log(1 / g_s))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_b` | gas breakdown voltage | `V` |
| `B_g` | measured gas constant | `V/(Pa*m)` |
| `p` | gas pressure | `Pa` |
| `d` | gap between electrodes | `m` |
| `A_g` | measured gas constant | `1/(Pa*m)` |
| `g_s` | average new electrons released at the electrode for each arriving ion | none |

- **Conditions:** `B_g > 0`; `p > 0`; `d > 0`; `A_g > 0`; `g_s > 0`; `g_s < 1`; `A_g*p*d > log(1/g_s)`
- **Assumes:** uniform electric field in a steady gas gap; constants match the gas, temperature, pressure and field; g_s is much less than 1; the two logarithms are positive; gap isn't microscopic
- **Doesn't apply to:** electrical safety; tiny gaps; sharp electrodes or uneven fields
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Gas can start conducting when electrons release enough new electrons through collisions. The voltage depends on pressure **multiplied by distance**. It can be high when this product is either too small or too large. Here, `log` means the natural logarithm (ln). This source uses `ln(1/γ)`, which is close to `ln(1 + 1/γ)` when `γ` is small.

## Worked example

If `pd = 1.0` Pa·m, `A_g = 10` per Pa·m, `B_g = 250` V/(Pa·m) and `g_s = 0.010`, the voltage is `250 / ln(10 / ln(100)) ≈ 322 V` (made-up constants).

## When it works

Use matching measured constants. Sharp points, dirty surfaces, changing voltage and tiny gaps can change the result. **Never use this to choose insulation or a safe distance. High voltage can kill.**

## Common mistakes

- Using it when either logarithm isn't positive.
- Mixing pressure and distance units with the constants.
- Using it for electrical safety.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Plasma properties](../plasma_properties.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md), [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Situations:** [Neon sign: Starting to glow](../../../../objects/neon_sign/situations/neon_sign_starting.md)
- **Objects:** [Neon sign](../../../../objects/neon_sign/neon_sign.md)

## Sources

- <https://web.mit.edu/course/22/22.09/ClassHandouts/Charged%20Particle%20Accel/CHAP09.PDF>: Equation 9.46: Paschen's law, using ln(1/γ), and some limits
<!-- END GENERATED: links -->
