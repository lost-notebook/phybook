---
tags: [rule, derived]
---

# Euler buckling

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
P_cr = pi**2 * E * I / L**2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `P_cr` | ideal buckling load | `N` |
| `E` | Young's modulus | `Pa` |
| `I` | smallest second moment of area | `m^4` |
| `L` | length between the ends | `m` |

- **Conditions:** `E > 0`; `I > 0`; `L > 0`
- **Assumes:** small strains, within the elastic range; uniform material with the same properties in every direction; long, slender, straight beam; flat cross-sections stay flat and at right angles to the beam; perfectly straight column, with the load exactly in the middle; both ends are held in place but free to turn
- **Doesn't apply to:** safe design loads; short columns that yield first; other end conditions
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A long, thin column can **suddenly bend sideways** before its material is crushed. Doubling its length makes the buckling load four times smaller. Lean uses the first bending shape, `A sin(πx/L)`, in the balance `E I y″ = −P y`. Here, `k = π/L`.

## Worked example

A 1.0 m column has `E = 2.0 × 10¹¹ Pa` and `I = 1.0 × 10⁻⁹ m⁴`. Its ideal buckling load is `π² × 2.0 × 10¹¹ × 1.0 × 10⁻⁹ / 1.0² ≈ 1970 N` (made-up values).

## When it works

Other end conditions change this load. Real columns aren't perfectly straight, so they can fail at a lower load. Short columns may yield first. **This isn't a safe design load.**

## Common mistakes

- Using the larger second moment of area. A column buckles in its weakest direction.
- Treating it as a safe load.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Buckling](../buckling.md)
- **Fields:** [Mechanics of Materials](../../../../fields/field_mechanics_of_materials.md)

## Sources

- <https://web.mit.edu/16.unified/www/SPRING/materials/Lectures/M4.7-Unified09.pdf>: Buckling load of a column with ends that can turn, and the effect of other end conditions
<!-- END GENERATED: links -->
