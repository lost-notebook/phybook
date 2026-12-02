---
tags: [rule, derived]
---

# Energy of light climbing out of gravity

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_inf = E_R * sqrt(1 - 2 * G * M / (R * c_0**2))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_inf` | energy of the light measured far away | `J` |
| `E_R` | energy of the light where it was sent out | `J` |
| `G` | gravitational constant | `m^3/(kg*s^2)` |
| `M` | mass of the body | `kg` |
| `R` | distance from the centre where the light was sent out | `m` |
| `c_0` | speed of light in empty space | `m/s` |

- **Conditions:** `G > 0`; `M > 0`; `c_0 > 0`; `R > 2 * G * M / c_0**2`; `E_R >= 0`
- **Assumes:** body that doesn't spin, with empty space outside it; sender and receiver not moving; receiver very far away; sent from outside the Schwarzschild radius
- **Doesn't apply to:** light from inside the Schwarzschild radius; moving senders or receivers
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Light climbing away from a massive body **loses energy**, so its colour shifts towards red. It is the **same effect as gravitational time dilation**: clocks near the body run slow, so the light's waves arrive far away at a lower rate. Don't add the two together.

## Worked example

Light sent from a made-up neutron star of `2.8 × 10³⁰ kg` and radius `1.2 × 10⁴ m` keeps `√(1 − 2 × 6.674 × 10⁻¹¹ × 2.8 × 10³⁰ / (1.2 × 10⁴ × (3.00 × 10⁸)²)) = 0.81` of its energy far away.

## When it works

Use it for light sent from outside a non-spinning body to a receiver far away. Light from inside the Schwarzschild radius never escapes. Moving senders also give a Doppler shift, which is a separate effect.

## Common mistakes

- Adding this to gravitational time dilation for the same light.
- Using it for a moving sender without the Doppler shift.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Gravity](../relativistic_gravity.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md), [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Builds on:** [Gravitational time dilation](../gravitational_time_dilation/gravitational_time_dilation.md), [Schwarzschild radius](../../black_holes/schwarzschild_radius/schwarzschild_radius.md)
- **Describes the same effect as:** [Gravitational time dilation](../gravitational_time_dilation/gravitational_time_dilation.md)

## Sources

- <https://ocw.mit.edu/courses/8-033-introduction-to-relativity-and-spacetime-physics-fall-2024/mit8_033_f24_lec19.pdf>: Light loses energy climbing out of gravity, E∞ = E_R·sqrt(1 − 2GM/(Rc²))
<!-- END GENERATED: links -->
