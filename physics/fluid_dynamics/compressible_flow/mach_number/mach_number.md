---
tags: [rule, definition]
---

# Mach number

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
Ma = v / c
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Ma` | Mach number | none |
| `v` | speed relative to the air | `m/s` |
| `c` | speed of sound in the same air | `m/s` |

- **Conditions:** `v >= 0`; `c > 0`
- **Assumes:** both speeds are for the same air
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Mach number compares an object's speed with the speed of sound in the air around it. It helps show when changes in air density matter. Below about Mach 0.3, they're usually small.

## Worked example

An aircraft flies at 170 m/s where the speed of sound is 340 m/s (made-up values). Its Mach number is `170 / 340 = 0.50`.

## When it works

Use the **local** speed of sound, which changes with temperature. Air moving around an object can be faster than the object itself.

## Common mistakes

- Using one speed of sound at every height.
- Using speed over the ground when there's wind.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Compressible flow](../compressible_flow.md)
- **Fields:** [Aerodynamics](../../../../fields/field_aerodynamics.md), [Ballistics](../../../../fields/field_ballistics.md)
- **Related:** [Air drag](../../drag/air_drag/air_drag.md), [Ballistic coefficient and drag](../../../classical_mechanics/ballistics/drag_deceleration/drag_deceleration.md), [Pressure jump across a normal shock](../../explosions_and_blast_waves/normal_shock_pressure/normal_shock_pressure.md), [Speed of sound in a gas](../../../waves_and_acoustics/sound/gas_sound_speed/gas_sound_speed.md)

## Sources

- <https://www.grc.nasa.gov/www/k-12/airplane/mach.html>: Mach number as speed divided by the speed of sound
<!-- END GENERATED: links -->
