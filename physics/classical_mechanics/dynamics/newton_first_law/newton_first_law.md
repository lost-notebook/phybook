---
tags: [rule, law]
---

# Newton's first law

<!-- BEGIN GENERATED: facts -->
**Law**

```text
if F_net(t) = 0 at all times, then v is constant
```

| Symbol | Meaning | Unit |
|---|---|---|
| `F_net` | net outside force along one direction | `N` |
| `v` | velocity along the same direction | `m/s` |
| `t` | time | `s` |

- **Assumes:** non-accelerating reference frame
- **Doesn't apply to:** accelerating reference frames
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

With no net force, an object stays still or keeps moving at the same velocity. It doesn't need a force to keep it moving, only one to **change** its velocity.

## Worked example

A puck slides at 3.0 m/s on ice with almost no friction (made-up value). With no net force, it keeps moving at 3.0 m/s in the same direction.

## When it works

It works in reference frames that aren't accelerating. The ground is usually close enough. In a braking bus, objects can seem to move without a force because the bus itself is accelerating.

## Common mistakes

- Thinking a moving object must have a net force on it.
- Thinking zero net force means there are no forces. They may just balance.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Dynamics](../dynamics.md)
- **Fields:** [Dynamics](../../../../fields/field_dynamics.md)
- **Related:** [Newton's second law](../newton_second_law/newton_second_law.md)
- **Situations:** [Ball: Thrown, with air drag ignored](../../../../objects/ball/situations/ball_thrown.md), [Bicycle wheel: Rolling at a steady speed](../../../../objects/bicycle_wheel/situations/bicycle_wheel_rolling.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md), [Bicycle wheel](../../../../objects/bicycle_wheel/bicycle_wheel.md)

## Sources

- <https://openstax.org/books/university-physics-volume-1/pages/5-2-newtons-first-law>: An object keeps its velocity unless a net outside force acts on it
<!-- END GENERATED: links -->
