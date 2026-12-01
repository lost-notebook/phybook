---
tags: [rule, law]
---

# Pressure jump across a normal shock

<!-- BEGIN GENERATED: facts -->
**Law**

```text
p_2 / p_1 = (2 * gamma * Ma**2 - (gamma - 1)) / (gamma + 1)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `p_2` | absolute pressure after the shock | `Pa` |
| `p_1` | absolute pressure before the shock | `Pa` |
| `gamma` | ratio of specific heats | none |
| `Ma` | Mach number of the incoming flow, seen from the shock | none |

- **Conditions:** `p_1 > 0`; `gamma > 1`; `Ma >= 1`
- **Assumes:** ideal gas with constant specific heats; thin shock at right angles to the flow; no heat transfer
- **Doesn't apply to:** shocks at an angle; very hot gases whose properties change
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Pressure jumps almost instantly across a shock wave. A faster shock makes a larger jump. These relations come from conservation of mass, momentum and energy across the shock.

## Worked example

With `γ = 1.4` and Mach 2, the ratio is `(2 × 1.4 × 2² − 0.4) / 2.4 = 4.5`.

## When it works

Measure the incoming flow relative to the **shock**. For a blast moving through still air, use the shock's speed. At very high temperatures, gas properties change, so you need a fuller model.

## Common mistakes

- Using it for a shock at an angle.
- Using Mach numbers below 1.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Explosions and blast waves](../explosions_and_blast_waves.md)
- **Fields:** [Explosion Physics](../../../../fields/field_explosion_physics.md), [Aerodynamics](../../../../fields/field_aerodynamics.md)
- **Related:** [Mach number](../../compressible_flow/mach_number/mach_number.md), [Radius of a strong blast wave (Sedov–Taylor)](../strong_blast_radius/strong_blast_radius.md)

## Sources

- <https://www.grc.nasa.gov/www/k-12/airplane/normal.html>: Normal shock relations, including the pressure ratio
<!-- END GENERATED: links -->
