---
tags: [rule, definition]
---

# Average velocity

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
v_avg = dx / dt
```

| Symbol | Meaning | Unit |
|---|---|---|
| `v_avg` | average velocity | `m/s` |
| `dx` | displacement | `m` |
| `dt` | time taken | `s` |

- **Conditions:** `dt > 0`
- **Assumes:** motion along one direction
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Average velocity is displacement divided by the time it took. It doesn't show how the speed changed along the way.

## Worked example

A cyclist's displacement is 100 m in 20 s (made-up values). The average velocity is `100 / 20 = 5.0 m/s`.

## When it works

Use it over any time interval longer than zero. For the velocity at one moment, use instantaneous velocity.

## Common mistakes

- Using distance travelled when the object turns around. That gives average speed.
- Averaging two speeds that lasted for different lengths of time.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Motion](../motion.md)
- **Fields:** [Kinematics](../../../../fields/field_kinematics.md)
- **Used to derive:** [Wave speed, frequency and wavelength](../../../waves_and_acoustics/wave_motion/wave_speed/wave_speed.md)
- **Related:** [Displacement](../displacement/displacement.md), [Average acceleration](../average_acceleration/average_acceleration.md), [Instantaneous velocity](../instantaneous_velocity/instantaneous_velocity.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/3-1-position-displacement-and-average-velocity>: Average velocity as displacement divided by time
<!-- END GENERATED: links -->
