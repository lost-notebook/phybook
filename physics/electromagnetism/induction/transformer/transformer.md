---
tags: [rule, derived]
---

# Ideal transformer

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
V_s / V_p = N_s / N_p
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_s` | voltage across the secondary coil | `V` |
| `V_p` | voltage across the primary coil | `V` |
| `N_s` | number of turns in the secondary coil | none |
| `N_p` | number of turns in the primary coil | none |

- **Conditions:** `V_p != 0`; `N_s > 0`; `N_p > 0`
- **Assumes:** the same changing flux passes through every turn in both coils; no resistance in the coils; both voltages are measured at the same moment, or both are RMS values
- **Doesn't apply to:** steady DC
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A transformer uses changing magnetic flux to change an AC voltage. The coil with more turns has the higher voltage. An ideal transformer doesn't create power, so raising the voltage lowers the current.

## Worked example

A transformer has 1000 primary turns and 50 secondary turns, with 230 V across its primary coil (made-up values). The secondary voltage is `230 × 50 / 1000 = 11.5 V`.

## When it works

Use it for AC. Steady DC doesn't work, because the flux isn't changing. Real transformers lose some energy and voltage. **Mains voltage can kill, so leave mains work to a qualified person.**

## Common mistakes

- Using it with steady DC.
- Thinking a higher voltage means more power.
- Mixing peak and RMS voltages.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Induction](../induction.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md), [Electronics](../../../../fields/field_electronics.md)
- **Builds on:** [Faraday's law for a coil](../faraday_coil/faraday_coil.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/15-6-transformers>: How voltage depends on the number of turns
<!-- END GENERATED: links -->
