---
tags: [rule, derived]
---

# Dip angle of Earth's magnetic field

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
tan(I) = 2 * tan(lam_m)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `I` | dip angle of the field below the horizontal, positive when it points down | `rad` |
| `lam_m` | magnetic latitude, positive towards the geomagnetic north pole | `rad` |

- **Conditions:** `lam_m > -pi/2`; `lam_m < pi/2`; `I > -pi/2`; `I < pi/2`
- **Assumes:** the field is a single central dipole; measured at the same distance from the centre; not at a magnetic pole
- **Doesn't apply to:** the magnetic poles; places with strong local magnetic anomalies
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** need checking by a person
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A compass needle free to tilt dips downward in the north and upward in the south. The **dip angle** depends on magnetic latitude: it's flat at the magnetic equator and points straight down at the magnetic pole. Rocks record this angle when they form, so it tells geologists the **magnetic latitude where they formed**.

## Worked example

At a made-up magnetic latitude of 30°, `tan(I) = 2 × tan(30°) = 1.15`, so the field dips at about 49°.

## When it works

It assumes a perfect central dipole, so it's only roughly right on the real Earth. It isn't defined at the magnetic poles, where the field has no horizontal part.

## Common mistakes

- Using geographic latitude instead of magnetic latitude.
- Forgetting the factor 2.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Geomagnetism](../geomagnetism.md)
- **Fields:** [Geophysics](../../../../fields/field_geophysics.md)
- **Builds on:** [Magnetic field of a dipole, such as Earth's](../geomagnetic_dipole_field/geomagnetic_dipole_field.md)

## Sources

- <https://ocw.mit.edu/courses/12-201-essentials-of-geophysics-fall-2004/ch3pdf.pdf>: Dip angle of a dipole field from magnetic latitude, tan I = 2 tan λ
<!-- END GENERATED: links -->
