---
tags: [result, derived]
---

# Balloon: extra internal energy of the air

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
E_x = 4 * pi * r**3 * dp / (3 * (gamma - 1))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_x` | extra internal energy compared with air at outside pressure | `J` |
| `r` | balloon radius | `m` |
| `dp` | inside pressure minus outside pressure | `Pa` |
| `gamma` | ratio of specific heats | none |

- **Conditions:** `r > 0`; `dp >= 0`; `gamma > 1`
- **Assumes:** round balloon filled with ideal gas; compared with the same volume at outside pressure; energy in the rubber isn't included
- **Doesn't apply to:** sound energy or safety predictions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

This gives the extra internal energy of the air because its pressure is higher. It isn't the energy of the sound, and **it doesn't include the stretched rubber**.

## Worked example

A balloon has a 0.15 m radius and 2000 Pa of extra pressure, with `γ = 1.4`. The gas difference is `4π × 0.15³ × 2000 / (3 × 0.4) ≈ 71 J` (made-up values).

## When it works

Use it only for this energy comparison. It can't predict how loud the pop is, how fast pieces move or whether it's safe.

## Common mistakes

- Using the full inside pressure as `dp`.
- Treating it as the sound's energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Object:** [Bursting balloon](../../bursting_balloon.md)
- **Fields:** [Explosion Physics](../../../../fields/field_explosion_physics.md)
- **Builds on:** [Extra internal energy in compressed gas](../../../../physics/thermodynamics_and_heat_transfer/gases/compressed_gas_energy/compressed_gas_energy.md)
- **Situations:** [Bursting balloon: Bursting](../../situations/bursting_balloon_bursting.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/3-5-heat-capacities-of-an-ideal-gas>: Specific heats and internal energy of ideal gases
<!-- END GENERATED: links -->
