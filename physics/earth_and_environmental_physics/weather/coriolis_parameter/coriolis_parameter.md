---
tags: [rule, law]
---

# Coriolis acceleration

<!-- BEGIN GENERATED: facts -->
**Law**

```text
f_c = 2 * Omega * sin(phi)
a_c = f_c * v
```

| Symbol | Meaning | Unit |
|---|---|---|
| `f_c` | Coriolis parameter | `rad/s` |
| `Omega` | Earth's spin rate, about 7.292 × 10⁻⁵ rad/s | `rad/s` |
| `phi` | latitude, positive in the north | `rad` |
| `a_c` | sideways horizontal acceleration; its sign shows the side | `m/s^2` |
| `v` | horizontal speed relative to the ground | `m/s` |

- **Conditions:** `v >= 0`
- **Assumes:** observed from the rotating Earth; only the effect of horizontal motion on horizontal acceleration is included
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Seen from the rotating Earth, moving air appears to turn to the **right in the Northern Hemisphere** and the **left in the Southern Hemisphere**. This effect comes from using a rotating reference frame.

## Worked example

At 45° north, `f_c = 2 × 7.292 × 10⁻⁵ × sin(45°) ≈ 1.03 × 10⁻⁴ rad/s`. Air moving at 10 m/s has an acceleration of about 0.0010 m/s² (made-up speed).

## When it works

It matters most for large or long-lasting movements. It's far too weak to decide which way a sink usually drains. Near the equator, this part becomes very small.

## Common mistakes

- Including it when you're using a frame that isn't rotating.
- Using it to explain how a sink drains.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Weather](../weather.md)
- **Fields:** [Atmospheric Physics](../../../../fields/field_atmospheric_physics.md)
- **Used to derive:** [Geostrophic wind](../geostrophic_wind/geostrophic_wind.md)

## Sources

- <https://ocw.mit.edu/courses/12-800-fluid-dynamics-of-the-atmosphere-and-ocean-fall-2004/63da77dcb61a8b0ece8f3d028f81bc53_lecture16.pdf>: The Coriolis parameter and force balances
<!-- END GENERATED: links -->
