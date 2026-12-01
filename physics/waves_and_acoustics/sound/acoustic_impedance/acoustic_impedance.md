---
tags: [rule, definition]
---

# Acoustic impedance

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Z = rho * c
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Z` | characteristic acoustic impedance | `Pa*s/m` |
| `rho` | density of the material | `kg/m^3` |
| `c` | speed of sound in the material | `m/s` |

- **Conditions:** `rho > 0`; `c > 0`
- **Assumes:** small plane sound wave; losses can be ignored
- **Doesn't apply to:** close to a small sound source
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Acoustic impedance links sound pressure to how fast the material moves. When two materials have very different impedances, **most of the sound reflects** where they meet.

## Worked example

Air has a density of 1.2 kg/m³, and sound travels through it at 343 m/s. Its impedance is `1.2 × 343 ≈ 412` Pa·s/m.

## When it works

Use it for plane waves in a uniform material. Close to a small source, pressure and movement have a different relationship.

## Common mistakes

- Mixing it up with electrical impedance.
- Using air's density with water's speed of sound.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Sound](../sound.md)
- **Fields:** [Acoustics](../../../../fields/field_acoustics.md)
- **Situations:** [Loudspeaker: Playing in an open space](../../../../objects/loudspeaker/situations/loudspeaker_open_space.md)
- **Objects:** [Loudspeaker](../../../../objects/loudspeaker/loudspeaker.md)

## Sources

- <https://web.mit.edu/6.014/www/handouts/lecture24_notes.pdf>: Characteristic acoustic impedance for plane waves
<!-- END GENERATED: links -->
