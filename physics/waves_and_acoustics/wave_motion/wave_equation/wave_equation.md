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

- **Conditions:** `v > 0`
- **Assumes:** one dimension; sum of two smooth shapes moving in opposite directions at the same constant speed; either shape can be zero
- **Doesn't apply to:** waves whose speed depends on frequency; waves that lose energy or are driven; large waves; changing wave speed; waves spreading in two or three dimensions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Smooth shapes moving at speed `v` in either direction follow this equation, and so does their sum. That includes **standing waves**, even though their shape changes. Lean proves this for `y = g(x − v t) + h(x + v t)`, where `g` and `h` can be differentiated twice. It doesn't prove that every solution has this form.

## Worked example

For `y = 0.10 sin(2x − 6t)` in SI units, `v = 6 / 2 = 3.0 m/s`. Also, `y_tt = −36y` and `y_xx = −4y`, so `−36y = 3.0² × (−4y)` (made-up wave).

## When it works

Use it for small waves on an ideal string, sound in still air and light in empty space. A shape with a sharp corner isn't smooth enough for this proof. If wave speed depends on frequency, a whole group of waves needs another equation.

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

- <https://openstax.org/books/university-physics-volume-1/pages/16-2-mathematics-of-waves>: The linear wave equation and adding its solutions
- <https://openstax.org/books/university-physics-volume-1/pages/16-6-standing-waves-and-resonance>: A standing wave as the sum of two waves moving in opposite directions
<!-- END GENERATED: links -->
