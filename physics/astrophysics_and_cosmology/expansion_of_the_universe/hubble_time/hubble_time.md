---
tags: [rule, definition]
---

# Hubble time

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
t_H = 1 / H_0
```

| Symbol | Meaning | Unit |
|---|---|---|
| `t_H` | Hubble time | `s` |
| `H_0` | Hubble constant | `1/s` |

- **Conditions:** `H_0 > 0`
- **Assumes:** the expansion rate is known now; as an age estimate, the expansion rate is assumed never to have changed
- **Doesn't apply to:** exact ages
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Run the expansion backwards at a steady rate and all galaxies meet at one time in the past. That time is the **Hubble time**. It is a rough estimate of the **age of the universe**.

## Worked example

For a made-up `H_0 = 2.2 × 10⁻¹⁸ /s`, `t_H = 1 / (2.2 × 10⁻¹⁸) = 4.5 × 10¹⁷ s`, about 14 billion years.

## When it works

It assumes the expansion rate never changed. In reality, the rate has changed, so the true age differs from this by a factor that depends on what the universe contains.

## Common mistakes

- Treating it as the exact age of the universe.
- Forgetting to convert the Hubble constant to 1/s.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Expansion of the universe](../expansion_of_the_universe.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Related:** [Hubble–Lemaître law](../hubble_law/hubble_law.md)

## Sources

- <https://openstax.org/books/astronomy-2e/pages/29-1-the-age-of-the-universe>: Age of the universe estimated as 1/H, called the Hubble time
<!-- END GENERATED: links -->
