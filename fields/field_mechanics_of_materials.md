---
tags: [field]
---

# Mechanics of Materials

<!-- BEGIN GENERATED: links -->
**Priority:** high · **Order:** 18 of 42

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Evenly spread load](../physics/classical_mechanics/statics/uniform_load/uniform_load.md) | `F = w * L; x_F = L / 2` | Derived formula | Proved from its stated assumptions |

### [Materials and solid mechanics](../physics/materials_and_solid_mechanics/materials_and_solid_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Bending strain](../physics/materials_and_solid_mechanics/bending/bending_strain/bending_strain.md) | `eps = y / R_b` | Derived formula | Proved from its stated assumptions |
| [Bending stress](../physics/materials_and_solid_mechanics/bending/bending_stress/bending_stress.md) | `sigma = M * y / I` | Derived formula | Proved from its stated assumptions |
| [Bulk modulus](../physics/materials_and_solid_mechanics/elasticity/bulk_modulus/bulk_modulus.md) | `dp = -K * dV / V_0` | Experimental formula | Stated, not proved |
| [Euler buckling](../physics/materials_and_solid_mechanics/buckling/euler_buckling/euler_buckling.md) | `P_cr = pi**2 * E * I / L**2` | Derived formula | Proved from its stated assumptions |
| [Fatigue life (Basquin)](../physics/materials_and_solid_mechanics/fatigue/basquin_fatigue/basquin_fatigue.md) | `sigma_a * N_f**b = C_1` | Experimental formula | Stated, not proved |
| [Griffith's fracture stress](../physics/materials_and_solid_mechanics/fracture/griffith_fracture/griffith_fracture.md) | `sigma_f = sqrt(2 * E * gam_s / (pi * a))` | Derived formula | Proved from its stated assumptions |
| [Hooke's law for materials](../physics/materials_and_solid_mechanics/elasticity/youngs_modulus/youngs_modulus.md) | `sigma = E * eps` | Experimental formula | Stated, not proved |
| [Hooke's law for shear](../physics/materials_and_solid_mechanics/elasticity/shear_modulus/shear_modulus.md) | `tau = G * gam` | Experimental formula | Stated, not proved |
| [Normal strain](../physics/materials_and_solid_mechanics/strain/normal_strain/normal_strain.md) | `eps = dL / L_0` | Definition | Stated, not proved |
| [Normal stress](../physics/materials_and_solid_mechanics/stress/normal_stress/normal_stress.md) | `sigma = F / A` | Definition | Stated, not proved |
| [Paris's law for crack growth](../physics/materials_and_solid_mechanics/fatigue/paris_crack_growth/paris_crack_growth.md) | `da_dN = C_p * dK**m_p` | Experimental formula | Stated, not proved |
| [Poisson's ratio](../physics/materials_and_solid_mechanics/elasticity/poisson_ratio/poisson_ratio.md) | `nu = -eps_t / eps_l` | Definition | Stated, not proved |
| [Sag of a beam with a central load](../physics/materials_and_solid_mechanics/bending/beam_sag_point_load/beam_sag_point_load.md) | `d = F * L**3 / (48 * E * I)` | Derived formula | Proved from its stated assumptions |
| [Sag of a beam with an even load](../physics/materials_and_solid_mechanics/bending/beam_sag_uniform_load/beam_sag_uniform_load.md) | `d = 5 * w * L**4 / (384 * E * I)` | Derived formula | Proved from its stated assumptions |
| [Second moment of area of a rectangle](../physics/materials_and_solid_mechanics/bending/rectangle_second_moment/rectangle_second_moment.md) | `I = b * h**3 / 12` | Derived formula | Proved from its stated assumptions |
| [Stretch of a rod](../physics/materials_and_solid_mechanics/elasticity/rod_extension/rod_extension.md) | `dL = F * L_0 / (A * E)` | Derived formula | Proved from its stated assumptions |
| [Thermal stress in a fixed bar](../physics/materials_and_solid_mechanics/thermal_expansion/thermal_stress/thermal_stress.md) | `sigma = -E * alpha * dT` | Derived formula | Proved from its stated assumptions |
| [Twisting a round shaft](../physics/materials_and_solid_mechanics/torsion/shaft_torsion/shaft_torsion.md) | `J = pi * R**4 / 2; phi = T * L / (G * J); tau_max = T * R / J` | Derived formula | Proved from its stated assumptions |
| [Von Mises stress](../physics/materials_and_solid_mechanics/stress/von_mises_stress/von_mises_stress.md) | `sigma_v = sqrt(sigma**2 + 3 * tau**2)` | Definition | Stated, not proved |

## Objects

- [Loaded shelf](../objects/loaded_shelf/loaded_shelf.md)
- [Paper clip](../objects/paper_clip/paper_clip.md)
<!-- END GENERATED: links -->
