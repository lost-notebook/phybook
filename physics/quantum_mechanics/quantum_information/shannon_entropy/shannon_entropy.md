---
tags: [rule, definition]
---

# Information entropy (Shannon)

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
H = sum_i p_i * log2(1 / p_i)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `H` | average information from one outcome, in bits | none |
| `p_i` | chance of outcome i | none |

- **Conditions:** `p_i >= 0`; `sum of p_i = 1`
- **Assumes:** a fixed list of possible outcomes; the chances add up to 1; outcomes with zero chance add nothing
- **Doesn't apply to:** continuous values
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Entropy measures **how unpredictable** something is, or how much you learn on average from one result. A fair coin gives 1 bit. A coin that always lands heads gives 0 bits, because you learn nothing. It's highest when every outcome is equally likely.

## Worked example

A made-up source has two outcomes with chances 0.25 and 0.75. Its entropy is `H = 0.25 × log₂(4) + 0.75 × log₂(1/0.75) = 0.81` bits.

## When it works

Use base-2 logs to get bits. With natural logs, the unit is the nat. It applies to a fixed list of separate outcomes, not to continuous values.

## Common mistakes

- Mixing up bits and nats by using the wrong log.
- Using chances that don't add up to 1.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Quantum information](../quantum_information.md)
- **Fields:** [Quantum Information](../../../../fields/field_quantum_information.md), [Statistical Mechanics](../../../../fields/field_statistical_mechanics.md)
- **Used to derive:** [Information entropy of a yes-or-no outcome](../binary_entropy/binary_entropy.md)
- **Related:** [Boltzmann's entropy formula](../../../statistical_mechanics/microstates/boltzmann_entropy/boltzmann_entropy.md), [Entropy of a quantum state (von Neumann)](../von_neumann_entropy/von_neumann_entropy.md)

## Sources

- <https://ocw.mit.edu/courses/6-050j-information-and-entropy-spring-2008/9921b96adbff86032bdf478cabe5d187_MIT6_050JS08_chapter5.pdf>: Entropy of a source in bits, between 0 and log2 of the number of outcomes
<!-- END GENERATED: links -->
