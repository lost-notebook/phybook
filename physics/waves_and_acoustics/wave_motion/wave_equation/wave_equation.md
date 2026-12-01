---
tags: [rule, derived]
---

# Wave equation

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
y_tt = v**2 * y_xx
```

| Symbol | Meaning | Unit |
|---|---|---|
| `y_tt` | second rate of change of y over time | `m/s^2` |
| `v` | wave speed | `m/s` |
| `y_xx` | second rate of change of y along the wave | `1/m` |

- **Conditions:** `v != 0`
- **Assumes:** shape keeps moving at a constant speed without changing; smooth shape
- **Doesn't apply to:** waves that change shape as they travel
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Any smooth shape that moves at speed `v` without changing follows this equation. Lean proves it for **any** smooth shape, `y = g(x − v t)`, using derivatives.

## Worked example

For `y = 0.10 sin(2x − 6t)` in SI units, `v = 6 / 2 = 3.0 m/s`. Also, `y_tt = −36y` and `y_xx = −4y`, so `−36y = 3.0² × (−4y)` (made-up wave).

## When it works

Use it for small waves on an ideal string, sound in still air and light in empty space. Waves that spread out or change shape can need other equations.

## Common mistakes

- Mixing up the wave's speed and the speed of the material moving in it.
- Using it for every kind of wave, such as deep-water waves.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Wave motion](../wave_motion.md)
- **Fields:** [Wave Physics](../../../../fields/field_wave_physics.md)
- **Related:** [Speed of electromagnetic waves](../../../electromagnetism/electromagnetic_waves/electromagnetic_wave_speed/electromagnetic_wave_speed.md), [Klein–Gordon frequency of a free field](../../../particle_physics_and_quantum_fields/quantum_fields/klein_gordon_dispersion/klein_gordon_dispersion.md)
- **Situations:** [Guitar string: After being plucked](../../../../objects/guitar_string/situations/guitar_string_plucked.md)
- **Objects:** [Guitar string](../../../../objects/guitar_string/guitar_string.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/16-2-mathematics-of-waves>: The linear wave equation
<!-- END GENERATED: links -->
