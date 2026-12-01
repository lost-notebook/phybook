---
tags: [rule, derived]
---

# Galaxy mass from rotation speed

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
M = v**2 * r / G
```

| Symbol | Meaning | Unit |
|---|---|---|
| `M` | mass inside radius r in this simple model | `kg` |
| `v` | circular orbit speed | `m/s` |
| `r` | distance from the galaxy's centre | `m` |
| `G` | gravitational constant | `N*m^2/kg^2` |

- **Conditions:** `v >= 0`; `r > 0`; `G > 0`
- **Assumes:** circular orbits; mass is spread evenly in every direction from the centre; other motion can be ignored
- **Doesn't apply to:** a galaxy's total mass; accurate results for disk-shaped galaxies
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Stars and gas orbiting a galaxy reveal how much mass is inside their orbits. Many galaxies don't slow with distance as expected from their visible matter, which is strong evidence for **dark matter**. Lean rearranges the circular orbit formula.

## Worked example

At `v = 2.2 × 10⁵ m/s` and `r = 2.5 × 10²⁰ m`, the estimated mass is `(2.2 × 10⁵)² × 2.5 × 10²⁰ / (6.67 × 10⁻¹¹) ≈ 1.8 × 10⁴¹ kg` (approximate values).

## When it works

Galaxies aren't perfectly round, so this is an estimate. Accurate results need the galaxy's shape, angle and other motion.

## Common mistakes

- Treating the result as the galaxy's total mass.
- Ignoring the galaxy's angle when measuring speed.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Galaxies](../galaxies.md)
- **Fields:** [Astrophysics and Cosmology](../../../../fields/field_astrophysics_and_cosmology.md)
- **Builds on:** [Circular orbit speed](../../orbits/circular_orbit_speed/circular_orbit_speed.md)

## Sources

- <https://imagine.gsfc.nasa.gov/educators/galaxies/imagine/imagine_book_2009.pdf>: Finding mass from orbital speed and distance
- <https://openstax.org/books/astronomy-2e/pages/25-3-the-mass-of-the-galaxy>: Mass inside an orbit, and dark matter
<!-- END GENERATED: links -->
