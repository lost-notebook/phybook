---
tags: [rule, derived]
---

# Spacetime interval

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
c_0**2 * t**2 - x**2 = c_0**2 * t_p**2 - x_p**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `c_0` | speed of light in empty space | `m/s` |
| `t` | time in frame S | `s` |
| `x` | position in frame S | `m` |
| `t_p` | time in frame S' | `s` |
| `x_p` | position in frame S' | `m` |

- **Conditions:** `c_0 > 0`
- **Assumes:** Lorentz transformation applies; the other event is at both frames' zero position and time; motion in one direction
- **Doesn't apply to:** strongly curved spacetime
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Different frames may measure different times and distances between events, but they agree on this **combination**. Lean proves it from the Lorentz transformation.

## Worked example

In one frame, an event happens at `x′ = 0` after 10 s. At `0.60c_0`, another frame measures 12.5 s and 7.5 light-seconds. Both give `10² − 0² = 12.5² − 7.5² = 100`, using seconds and light-seconds (made-up values).

## When it works

Use differences between any two events, including all three space directions when needed. This version is for flat spacetime.

## Common mistakes

- Adding time and space terms instead of subtracting them.
- Using it in strongly curved spacetime.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Spacetime](../spacetime.md)
- **Fields:** [Relativity](../../../../fields/field_relativity.md)
- **Builds on:** [Lorentz factor](../lorentz_factor/lorentz_factor.md), [Lorentz transformation](../lorentz_transformation/lorentz_transformation.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/5-5-the-lorentz-transformation>: Spacetime and the Lorentz transformation
<!-- END GENERATED: links -->
