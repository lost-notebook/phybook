---
tags: [rule, definition]
---

# Plasma beta

<!-- BEGIN GENERATED: facts -->
**Definition**

```text
beta = p / p_B
```

| Symbol | Meaning | Unit |
|---|---|---|
| `beta` | plasma beta | none |
| `p` | total plasma pressure | `Pa` |
| `p_B` | magnetic pressure | `Pa` |

- **Conditions:** `p >= 0`; `p_B > 0`
- **Assumes:** both pressures use matching places or averages
- **Doesn't apply to:** deciding by itself whether plasma is stable or confined well
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Beta compares plasma pressure with magnetic pressure. A small value means the plasma's pressure is small compared with the magnetic pressure. **It doesn't prove the plasma is stable or confined well.**

## Worked example

If plasma pressure is 20 000 Pa and magnetic pressure is 400 000 Pa, `β = 20000 / 400000 = 0.050` (made-up values).

## When it works

Include pressure from both electrons and ions. Fusion devices often use an average beta or only part of the magnetic field, so check the definition.

## Common mistakes

- Including only electron pressure.
- Comparing values from different definitions.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Confinement](../confinement.md)
- **Fields:** [Plasma Physics](../../../../fields/field_plasma_physics.md)
- **Related:** [Magnetic pressure](../../magnetohydrodynamics/magnetic_pressure/magnetic_pressure.md)

## Sources

- <https://ocw.mit.edu/courses/22-611j-introduction-to-plasma-physics-i-fall-2003/05a1bba54c1ba9ff2208355d70120ce0_chap4.pdf>: The ratio of kinetic and magnetic pressure, called beta
<!-- END GENERATED: links -->
