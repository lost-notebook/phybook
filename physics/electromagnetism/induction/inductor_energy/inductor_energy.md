---
tags: [rule, derived]
---

# Energy stored in an inductor

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
U = L * i**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `U` | stored energy | `J` |
| `L` | inductance | `H` |
| `i` | current | `A` |

- **Conditions:** `L > 0`; `i >= 0`
- **Assumes:** constant inductance; current starts at zero
- **Doesn't apply to:** saturated cores
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An inductor stores energy in its magnetic field. Its power is `P = V i`, and its voltage is `L di/dt`, so each small rise in current stores `L i di` of energy. Lean adds this up with an integral.

## Worked example

A 0.010 H inductor carries 2.0 A (made-up values). It stores `0.010 × 2.0² / 2 = 0.020 J`.

## When it works

Use it when inductance stays constant. If the circuit is suddenly opened, this energy has to go somewhere, often into a spark.

## Common mistakes

- Forgetting the ½.
- Using it for a saturated core.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Induction](../induction.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Inductance](../inductance/inductance.md)
- **Related:** [Energy stored in a capacitor](../../electrostatics/capacitor_energy/capacitor_energy.md), [Electrical power](../../circuits/electrical_power/electrical_power.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/14-3-energy-in-a-magnetic-field>: Energy stored in an inductor
<!-- END GENERATED: links -->
