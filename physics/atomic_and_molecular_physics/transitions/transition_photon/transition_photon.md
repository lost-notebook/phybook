---
tags: [rule, law]
---

# Photon from an atomic energy change

<!-- BEGIN GENERATED: facts -->
**Law**

```text
E_p = E_u - E_d
```

| Symbol | Meaning | Unit |
|---|---|---|
| `E_p` | photon energy | `J` |
| `E_u` | higher energy level | `J` |
| `E_d` | lower energy level | `J` |

- **Conditions:** `E_u > E_d`
- **Assumes:** one photon is given off or absorbed; atom recoil can be ignored
- **Doesn't apply to:** changes involving several photons; very accurate energies that need recoil
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

An atom can give off or absorb a photon when its energy changes. The photon's energy equals the **difference** between the levels. Not every energy change happens easily; selection rules also matter.

## Worked example

Dropping from −3.4 eV to −13.6 eV gives a photon with `−3.4 − (−13.6) = 10.2` eV.

## When it works

Use it when one photon is involved. Recoil and the surroundings can slightly change the energy. Some changes use two photons.

## Common mistakes

- Using one energy level instead of the difference.
- Assuming every possible energy change is likely.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Transitions](../transitions.md)
- **Fields:** [Atomic and Molecular Physics](../../../../fields/field_atomic_and_molecular_physics.md), [Optics](../../../../fields/field_optics.md), [Photonics](../../../../fields/field_photonics.md)
- **Related:** [Photon energy](../../../quantum_mechanics/quantum_states/photon_energy/photon_energy.md), [Hydrogen spectral lines](../../spectra/hydrogen_spectrum/hydrogen_spectrum.md)

## Sources

- <https://openstax.org/books/university-physics-volume-3/pages/6-4-bohrs-model-of-the-hydrogen-atom>: Photon energy and changes between energy levels
<!-- END GENERATED: links -->
