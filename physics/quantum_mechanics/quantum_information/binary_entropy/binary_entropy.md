---
tags: [rule, derived]
---

# Information entropy of a yes-or-no outcome

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
H = p * log2(1 / p) + (1 - p) * log2(1 / (1 - p))
```

| Symbol | Meaning | Unit |
|---|---|---|
| `H` | average information from one outcome, in bits | none |
| `p` | chance of one of the two outcomes | none |

- **Conditions:** `p >= 0`; `p <= 1`
- **Assumes:** exactly two possible outcomes
- **Doesn't apply to:** more than two outcomes
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

For anything with two outcomes, like a coin, the entropy depends only on the chance `p` of one outcome. It is **1 bit for a fair coin** and drops to 0 as the outcome becomes certain.

## Worked example

For a made-up bent coin with `p = 0.10`, `H = 0.10 × log₂(10) + 0.90 × log₂(1/0.90) = 0.47` bits.

## When it works

Use it for any two-outcome event. It is the two-outcome case of Shannon's entropy, so don't add the two together.

## Common mistakes

- Expecting more than 1 bit from two outcomes.
- Using natural logs and calling the answer bits.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum information](../quantum_information.md)
- **Fields:** [Quantum Information](../../../../fields/field_quantum_information.md)
- **Builds on:** [Information entropy (Shannon)](../shannon_entropy/shannon_entropy.md)

## Sources

- <https://ocw.mit.edu/courses/6-050j-information-and-entropy-spring-2008/9921b96adbff86032bdf478cabe5d187_MIT6_050JS08_chapter5.pdf>: Entropy of a two-outcome source, largest at 1 bit when the chance is 0.5
<!-- END GENERATED: links -->
