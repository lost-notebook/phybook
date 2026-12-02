---
tags: [rule, law]
---

# Conductance of a perfect nanowire

<!-- BEGIN GENERATED: facts -->
**Law**

```text
G = 2 * e**2 * M / h
```

| Symbol | Meaning | Unit |
|---|---|---|
| `G` | electrical conductance | `S` |
| `e` | elementary charge | `C` |
| `M` | number of channels the electrons can travel in | none |
| `h` | Planck constant | `J*s` |

- **Conditions:** `e > 0`; `h > 0`; `M >= 1`
- **Assumes:** electrons travel through without scattering; perfect contacts that don't reflect electrons; each channel holds two spin states; small voltage
- **Doesn't apply to:** wires where electrons scatter; partly reflecting contacts
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

In a wire only a few atoms wide, electrons can travel in only a few **channels**. Even with no scattering, each channel has a limited conductance of `2 e² / h`. So a perfect single-channel wire still has a resistance of about **12.9 kΩ**, mostly at its contacts. Ohm's law, where a longer wire has more resistance, doesn't apply here.

## Worked example

For one channel, `G = 2 × (1.602 × 10⁻¹⁹)² × 1 / (6.626 × 10⁻³⁴) = 7.75 × 10⁻⁵ S`, which is a resistance of about 12.9 kΩ.

## When it works

Use it for very short, clean conductors where electrons don't scatter. In ordinary wires, scattering makes the conductance lower and depend on length. If electrons are partly reflected, each channel gives less than `2 e² / h`.

## Common mistakes

- Applying Ohm's law to a wire only a few atoms wide.
- Forgetting the factor 2 for the two spin states.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Nanoscale physics](../nanoscale_physics.md)
- **Fields:** [Nanoscience](../../../../fields/field_nanoscience.md), [Electronics](../../../../fields/field_electronics.md)
- **Related:** [Ohm's law](../../../electromagnetism/circuits/ohms_law/ohms_law.md)

## Sources

- <https://ocw.mit.edu/courses/6-701-introduction-to-nanoelectronics-spring-2010/mit6_701_s10_coursetextbook.pdf>: Conductance of a wire with no scattering, 2e²/h for each channel
- <https://physics.nist.gov/cgi-bin/cuu/Value?conqu2e2sh>: Value of the conductance quantum
<!-- END GENERATED: links -->
