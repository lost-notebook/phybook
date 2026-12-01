---
tags: [rule, experimental]
---

# Sabine's reverberation formula

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
T_60 = k_S * V / A
```

| Symbol | Meaning | Unit |
|---|---|---|
| `T_60` | time for the sound level to drop by 60 dB | `s` |
| `k_S` | constant, about 0.161 s/m for air at 20 °C | `s/m` |
| `V` | room volume | `m^3` |
| `A` | total absorption area | `m^2` |

- **Conditions:** `k_S > 0`; `V > 0`; `A > 0`
- **Assumes:** sound spread evenly around the room in all directions; low to moderate absorption, spread fairly evenly; absorption by the air can be ignored
- **Doesn't apply to:** outdoors; strong or very uneven absorption
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Reverberation time is how long sound lingers after its source stops. Large rooms with hard surfaces have longer reverberation.

## Worked example

A 200 m³ room has an absorption area of 17 m² (made-up values). Its reverberation time is `0.161 × 200 / 17 ≈ 1.9 s`.

## When it works

Use it for rooms where absorption is fairly even. It becomes less accurate when absorption is strong or mostly on one surface. In large halls, air absorbs some high-frequency sound too.

## Common mistakes

- Using 0.161 with feet. It only works with metres.
- Using it outdoors or in a nearly echo-free room.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Sound](../sound.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Related:** [Sound absorption area](../absorption_area/absorption_area.md), [Sound intensity level](../sound_level/sound_level.md)
- **Situations:** [Loudspeaker: Playing in an open space](../../../../objects/loudspeaker/situations/loudspeaker_open_space.md)
- **Objects:** [Loudspeaker](../../../../objects/loudspeaker/loudspeaker.md)

## Sources

- <https://ntrs.nasa.gov/api/citations/20150023091/downloads/20150023091.pdf>: Equation 1: Sabine's formula, where 0.161 comes from and its limits
<!-- END GENERATED: links -->
