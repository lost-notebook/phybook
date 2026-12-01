---
tags: [rule, derived]
---

# Torricelli's law

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
v = sqrt(2 * g * h)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v` | ideal speed of the fluid leaving the hole | `m/s` |
| `g` | strength of gravity | `m/s^2` |
| `h` | height of the surface above the hole | `m` |

- **Conditions:** `g > 0`; `h >= 0`; `v >= 0`
- **Assumes:** same pressure at the surface and where the fluid leaves; surface barely moves; no friction; constant density
- **Doesn't apply to:** sealed tanks under pressure; large holes compared with the tank
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Ideal fluid leaves a small hole at the same speed it would reach by falling from the surface. Fluid leaves a deeper hole faster. This uses Bernoulli's equation with the same pressure at both points and almost no movement at the surface.

## Worked example

A hole is 1.0 m below the surface of the water, where `g = 9.81 m/s²` (made-up values). The ideal speed is `√(2 × 9.81 × 1.0) ≈ 4.4 m/s`.

## When it works

Use it for a small hole in a wide, open tank. Real flow is slower because of friction. The stream also gets narrower after a sharp-edged hole, which reduces the flow rate.

## Common mistakes

- Measuring depth from the bottom of the tank.
- Using it for a sealed tank that's under pressure.
- Multiplying by the full area of the hole without allowing for the stream getting narrower.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Fluid flow](../fluid_flow.md)
- **Fields:** [Fluid Mechanics](../../../../fields/field_fluid_mechanics.md)
- **Builds on:** [Bernoulli's equation](../bernoulli_equation/bernoulli_equation.md)
- **Used in results:** [Water tank and tap: ideal flow rate](../../../../objects/water_tank_and_tap/results/water_tank_and_tap_flow_rate/water_tank_and_tap_flow_rate.md)
- **Situations:** [Water tank and tap: Open, with friction ignored](../../../../objects/water_tank_and_tap/situations/water_tank_and_tap_flowing.md)
- **Objects:** [Water tank and tap](../../../../objects/water_tank_and_tap/water_tank_and_tap.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/14-6-bernoullis-equation>: Bernoulli's equation, used here for a tank with a small hole
<!-- END GENERATED: links -->
