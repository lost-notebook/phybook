---
tags: [rule, definition]
---

# Body's mechanical efficiency

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
eta_b = W_m / E_m
```

| Symbol | Meaning | Unit |
|---|---|---|
| `eta_b` | mechanical efficiency, where 1 is 100% | none |
| `W_m` | useful mechanical work | `J` |
| `E_m` | chemical energy used by the body during the activity | `J` |

- **Conditions:** `W_m >= 0`; `E_m > 0`
- **Assumes:** steady activity; work and energy are for the same time; the source says whether resting energy is included
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Only some of the energy your body uses becomes mechanical work. Most of the rest becomes heat, which is why exercise warms you up.

## Worked example

A cyclist does 100 000 J of work while using 450 000 J of energy (made-up values). Their efficiency is `100000 / 450000 ≈ 0.22`.

## When it works

Say whether you include the energy the body uses at rest. Leaving it out gives a higher value. When you hold something still, you do no mechanical work on it, but your muscles still use energy.

## Common mistakes

- Comparing values that count resting energy differently.
- Thinking zero mechanical work means the body uses no energy.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Body mechanics](../body_mechanics.md)
- **Fields:** [Biomechanics](../../../../fields/field_biomechanics.md)
- **Related:** [Work](../../../classical_mechanics/energy/work/work.md), [Heat engine efficiency](../../../thermodynamics_and_heat_transfer/heat_engines/engine_efficiency/engine_efficiency.md)
- **Situations:** [Human arm holding a weight: Holding a weight still](../../../../objects/human_arm/situations/human_arm_holding.md)
- **Objects:** [Human arm holding a weight](../../../../objects/human_arm/human_arm.md)

## Sources

- <https://openstax.org/books/college-physics-2e/pages/7-6-conservation-of-energy>: Efficiency as useful output divided by energy input
- <https://openstax.org/books/college-physics-2e/pages/7-8-work-energy-and-power-in-humans>: How the body turns food energy into useful work and other forms
<!-- END GENERATED: links -->
