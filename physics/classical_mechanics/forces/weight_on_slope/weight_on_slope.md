---
tags: [rule, definition]
---

# Weight on a slope

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
W_par = W * sin(theta)
W_perp = W * cos(theta)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `W_par` | part of the weight acting down the slope | `N` |
| `W_perp` | part of the weight pressing into the slope | `N` |
| `W` | size of the weight | `N` |
| `theta` | slope angle from horizontal | `rad` |

- **Conditions:** `W > 0`; `theta >= 0`; `theta < pi/2`
- **Assumes:** flat slope at a constant angle
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Weight points straight down. On a slope, it helps to split it into two parts: one down the slope and one into it. Together, they **are** the weight, so don't add the weight again.

## Worked example

A box weighing 20 N is on a 30° slope (made-up values). The part down the slope is `20 × sin 30° = 10 N`, and the part into it is `20 × cos 30° ≈ 17.3 N`.

## When it works

Use it for a flat slope, with the angle measured from horizontal. In the formula, angles are in radians, so set your calculator to match the units you use.

## Common mistakes

- Swapping sine and cosine.
- Adding the two parts as well as the full weight.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Forces](../forces.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md), [Statics](../../../../fields/field_statics.md)
- **Used to derive:** [Normal force on a slope](../slope_normal_force/slope_normal_force.md), [Angle where sliding starts](../../friction/sliding_angle/sliding_angle.md), [Angle where an object tips](../../statics/tipping_angle/tipping_angle.md), [Steady glide](../../../fluid_dynamics/lift/glide_ratio/glide_ratio.md)
- **Used in results:** [Box on a ramp: acceleration while sliding down](../../../../objects/box_on_ramp/results/box_on_ramp_sliding_acceleration/box_on_ramp_sliding_acceleration.md)
- **Related:** [Weight](../weight/weight.md), [Force needed at a steady speed](../../vehicle_dynamics/road_load/road_load.md)
- **Situations:** [Box on a ramp: At rest](../../../../objects/box_on_ramp/situations/box_on_ramp_at_rest.md), [Box on a ramp: Sliding down](../../../../objects/box_on_ramp/situations/box_on_ramp_sliding_down.md), [Car: Driving at a steady speed](../../../../objects/car/situations/car_steady_speed.md), [Paper plane: Steady glide](../../../../objects/paper_plane/situations/paper_plane_gliding.md)
- **Objects:** [Box on a ramp](../../../../objects/box_on_ramp/box_on_ramp.md), [Car](../../../../objects/car/car.md), [Paper plane](../../../../objects/paper_plane/paper_plane.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-6-common-forces>: Splitting weight into parts along and into a slope
<!-- END GENERATED: links -->
