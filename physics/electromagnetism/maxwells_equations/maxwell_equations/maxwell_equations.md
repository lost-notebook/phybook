---
tags: [rule, law]
---

# Maxwell's equations (integral form)

<!-- BEGIN GENERATED: facts -->
**Law**

```text
Phi_Es = Q / eps_0
Phi_Bs = 0
circ_E = -dPhi_B
circ_B = mu_0 * (I + eps_0 * dPhi_E)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `Phi_Es` | electric flux out through a closed surface | `V*m` |
| `Q` | total charge inside the closed surface | `C` |
| `eps_0` | permittivity of empty space | `F/m` |
| `Phi_Bs` | magnetic flux out through the closed surface | `Wb` |
| `circ_E` | electric field added up around a closed loop | `V` |
| `dPhi_B` | rate of change of magnetic flux through the loop | `V` |
| `circ_B` | magnetic field added up around the loop | `T*m` |
| `mu_0` | permeability of empty space | `T*m/A` |
| `I` | total current through the loop | `A` |
| `dPhi_E` | rate of change of electric flux through the loop | `V*m/s` |

- **Conditions:** `eps_0 > 0`; `mu_0 > 0`
- **Assumes:** all charges and currents are included, even those inside materials; classical physics; fixed surfaces and loops; the loop and the surface across it use the same right-hand rule
- **Doesn't apply to:** quantum effects; moving loops, without allowing for their motion
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

These four laws describe electric and magnetic fields in classical physics:

1. **Gauss's law:** electric charge creates electric flux through a closed surface.
2. **Gauss's law for magnetism:** the magnetic flux out of any closed surface is zero, so isolated magnetic poles have never been found.
3. **Faraday's law:** changing magnetic flux creates an electric field around a loop. The minus sign is **Lenz's law**: the effect opposes the change that caused it.
4. **The Ampère–Maxwell law:** currents and changing electric flux create a magnetic field around a loop.

The Lean formula treats the fluxes and loop totals as given numbers. **It doesn't work them out from the fields.**

## Worked example

A closed surface contains 1.0 nC of charge (made-up value). The total electric flux out of it is `1.0 × 10⁻⁹ / (8.85 × 10⁻¹²) ≈ 113 V·m`, whatever its shape.

## When it works

They cover electricity, magnetism and light in classical physics. Very small systems can need quantum electrodynamics. In materials, either count **every** charge and current or use the version written for materials.

## Common mistakes

- Getting the direction of the loop or surface wrong.
- Thinking zero total flux means there's no field anywhere.
- Leaving out changing electric flux when a capacitor is charging.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Maxwell's equations](../maxwells_equations.md)
- **Fields:** [Electromagnetism](../../../../fields/field_electromagnetism.md)
- **Used to derive:** [Faraday's law for a coil](../../induction/faraday_coil/faraday_coil.md), [Magnetic field inside a long solenoid](../../magnetism/solenoid_magnetic_field/solenoid_magnetic_field.md), [Magnetic field inside a toroid](../../magnetism/toroid_magnetic_field/toroid_magnetic_field.md), [Magnetic field around a long wire](../../magnetism/wire_magnetic_field/wire_magnetic_field.md)
- **Related:** [Parallel-plate capacitor](../../electrostatics/parallel_plate_capacitor/parallel_plate_capacitor.md), [Lorentz force](../../magnetism/lorentz_force/lorentz_force.md), [Speed of electromagnetic waves](../../electromagnetic_waves/electromagnetic_wave_speed/electromagnetic_wave_speed.md), [Electric and magnetic fields in a light wave](../../electromagnetic_waves/em_wave_field_ratio/em_wave_field_ratio.md)

## Sources

- <https://openstax.org/books/university-physics-volume-2/pages/16-1-maxwells-equations-and-electromagnetic-waves>: Maxwell's equations in integral form
<!-- END GENERATED: links -->
