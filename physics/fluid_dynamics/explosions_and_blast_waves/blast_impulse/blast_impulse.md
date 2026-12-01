---
tags: [rule, definition]
---

# Blast impulse on each square metre

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
i_s = integral of excess pressure over the positive phase
```

| Symbol | Meaning | Unit |
|---|---|---|
| `i_s` | positive impulse on each square metre | `Pa*s` |
| `p_ex` | pressure above the surrounding pressure | `Pa` |
| `t` | time since the blast arrived | `s` |
| `t_p` | length of the positive phase | `s` |

- **Conditions:** `t_p > 0`
- **Assumes:** pressure is measured throughout the positive phase
- **Doesn't apply to:** safety decisions by itself
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A blast's effect depends on both its **peak pressure** and **how long the pressure lasts**. Impulse adds up the excess pressure over time.

## Worked example

If excess pressure falls evenly from 2000 Pa to zero in 0.010 s, the impulse is `2000 × 0.010 / 2 = 10` Pa·s (made-up values).

## When it works

Say whether pressure is measured beside the blast or on a surface that reflects it. Reflected pressure can be much greater. **Don't use impulse alone to decide whether people are safe.**

## Common mistakes

- Mixing pressure beside the blast and reflected pressure.
- Ignoring peak pressure and flying debris.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Explosions and blast waves](../explosions_and_blast_waves.md)
- **Fields:** [Explosion Physics](../../../../fields/field_explosion_physics.md)
- **Related:** [Impulse](../../../classical_mechanics/momentum/impulse/impulse.md)
- **Situations:** [Bursting balloon: Bursting](../../../../objects/bursting_balloon/situations/bursting_balloon_bursting.md)
- **Objects:** [Bursting balloon](../../../../objects/bursting_balloon/bursting_balloon.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/19750024118/downloads/19750024118.pdf>: Positive impulse, peak pressure and blast effects
<!-- END GENERATED: links -->
