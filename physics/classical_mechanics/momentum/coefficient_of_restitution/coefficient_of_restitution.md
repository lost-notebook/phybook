---
tags: [rule, experimental]
---

# Coefficient of restitution

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
e = v_after / v_before
```

| Symbol | Meaning | Unit |
|---|---|---|
| `e` | coefficient of restitution | none |
| `v_after` | relative speed just after the collision | `m/s` |
| `v_before` | relative speed just before the collision | `m/s` |

- **Conditions:** `v_before > 0`; `v_after >= 0`
- **Assumes:** e was measured for these objects in similar conditions; motion along the line of impact
- **Doesn't apply to:** conditions where e wasn't measured
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This number shows how bouncy a collision is. In an elastic collision, `e = 1`. If the objects don't separate, `e = 0`. Most collisions are somewhere in between.

## Worked example

A ball hits the floor at 10 m/s and bounces up at 8.0 m/s (made-up values), so `e = 8.0 / 10 = 0.80`.

## When it works

Use a value measured for the same two materials in similar conditions. It depends on **both objects**, and can change with speed, temperature and shape. Use only speeds along the line of impact. If a collision releases stored energy, such as a small explosion, `e` can be greater than 1.

## Common mistakes

- Using speeds over the ground when both objects are moving. Use their speed relative to each other.
- Treating it as the fraction of energy kept. For a ball bouncing off a fixed floor, that fraction is `e²`.
- Using the same `e` at every speed without checking.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Momentum](../momentum.md)
- **Also in:** [Materials and solid mechanics](../../../materials_and_solid_mechanics/materials_and_solid_mechanics.md)
- **Fields:** [Classical Mechanics](../../../../fields/field_classical_mechanics.md), [Ballistics](../../../../fields/field_ballistics.md)
- **Used in results:** [Ball: bounce height without air drag](../../../../objects/ball/results/ball_bounce_height/ball_bounce_height.md)
- **Related:** [Elastic collision along a line](../elastic_collision/elastic_collision.md), [Collision where objects stick together](../inelastic_collision/inelastic_collision.md)
- **Situations:** [Ball: Bouncing on a floor, with air drag ignored](../../../../objects/ball/situations/ball_bouncing.md)
- **Objects:** [Ball](../../../../objects/ball/ball.md)

## Sources

- <https://ocw.mit.edu/courses/8-01sc-classical-mechanics-fall-2016/mit8_01scs22_chapter15.pdf>: Section 15.3, equation 15.3.1: the definition, and what e = 1 and e < 1 mean
<!-- END GENERATED: links -->
