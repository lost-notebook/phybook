---
tags: [field]
---

# Astrophysics and Cosmology

<!-- BEGIN GENERATED: links -->
**Priority:** low · **Order:** 37 of 42

## Rules

### [Classical mechanics](../physics/classical_mechanics/classical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Gravitational energy of two objects](../physics/classical_mechanics/gravity/gravitational_potential_energy_general/gravitational_potential_energy_general.md) | `U = -G * M * m / r` | Definition | Stated, not proved |

### [Fluid dynamics](../physics/fluid_dynamics/fluid_dynamics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Radius of a strong blast wave (Sedov–Taylor)](../physics/fluid_dynamics/explosions_and_blast_waves/strong_blast_radius/strong_blast_radius.md) | `R = S * (E * t**2 / rho_0)**(1/5)` | Law | Stated, not proved |

### [Thermodynamics and heat transfer](../physics/thermodynamics_and_heat_transfer/thermodynamics_and_heat_transfer.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Wien's displacement law](../physics/thermodynamics_and_heat_transfer/thermal_radiation/wien_law/wien_law.md) | `lam_max = b_w / T` | Law | Stated, not proved |

### [Relativity](../physics/relativity/relativity.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Einstein field equations](../physics/relativity/curved_spacetime/einstein_field_equations/einstein_field_equations.md) | `G_ab = (8 * pi * G / c_0**4) * T_ab for every pair of spacetime directions a, b` | Law | Stated, not proved |
| [Energy of light climbing out of gravity](../physics/relativity/relativistic_gravity/gravitational_redshift/gravitational_redshift.md) | `E_inf = E_R * sqrt(1 - 2 * G * M / (R * c_0**2))` | Derived formula | Proved from its stated assumptions |
| [Gravitational time dilation](../physics/relativity/relativistic_gravity/gravitational_time_dilation/gravitational_time_dilation.md) | `dtau = dt * sqrt(1 - R_s / r)` | Derived formula | Proved from its stated assumptions |
| [Radius where light can orbit a black hole](../physics/relativity/black_holes/photon_sphere_radius/photon_sphere_radius.md) | `r_ph = 3 * G * M / c_0**2` | Law | Stated, not proved |
| [Schwarzschild radius](../physics/relativity/black_holes/schwarzschild_radius/schwarzschild_radius.md) | `R_s = 2 * G * M / c_0**2` | Definition | Stated, not proved |
| [Turning of an orbit from general relativity](../physics/relativity/relativistic_gravity/perihelion_precession/perihelion_precession.md) | `dphi_dt = 6 * pi * G * M / (a * (1 - e**2) * P * c_0**2)` | Law | Stated, not proved |

### [Nuclear physics](../physics/nuclear_physics/nuclear_physics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Electric barrier to nuclear fusion](../physics/nuclear_physics/fusion/fusion_coulomb_barrier/fusion_coulomb_barrier.md) | `U = k * Z_1 * Z_2 * e**2 / r` | Law | Stated, not proved |

### [Astrophysics and cosmology](../physics/astrophysics_and_cosmology/astrophysics_and_cosmology.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Chandrasekhar white-dwarf mass limit](../physics/astrophysics_and_cosmology/compact_objects/chandrasekhar_limit/chandrasekhar_limit.md) | `M_ch = k_ch * M_s` | Law | Stated, not proved |
| [Circular orbit speed](../physics/astrophysics_and_cosmology/orbits/circular_orbit_speed/circular_orbit_speed.md) | `v_o = sqrt(G * M / r)` | Derived formula | Proved from its stated assumptions |
| [Cosmological redshift](../physics/astrophysics_and_cosmology/expansion_of_the_universe/cosmological_redshift/cosmological_redshift.md) | `z = (lam_o - lam_e) / lam_e` | Definition | Stated, not proved |
| [Critical density of the universe](../physics/astrophysics_and_cosmology/expansion_of_the_universe/critical_density/critical_density.md) | `rho_c = 3 * H**2 / (8 * pi * G)` | Definition | Stated, not proved |
| [Density parameter of the universe](../physics/astrophysics_and_cosmology/expansion_of_the_universe/density_parameter/density_parameter.md) | `Omega = rho / rho_c` | Definition | Stated, not proved |
| [Escape speed](../physics/astrophysics_and_cosmology/orbits/escape_speed/escape_speed.md) | `v_e = sqrt(2 * G * M / r)` | Derived formula | Proved from its stated assumptions |
| [Expansion rate of a flat universe (Friedmann equation)](../physics/astrophysics_and_cosmology/expansion_of_the_universe/friedmann_flat/friedmann_flat.md) | `H**2 = 8 * pi * G * rho / 3` | Law | Stated, not proved |
| [Galaxy mass from rotation speed](../physics/astrophysics_and_cosmology/galaxies/galaxy_enclosed_mass/galaxy_enclosed_mass.md) | `M = v**2 * r / G` | Derived formula | Proved from its stated assumptions |
| [Hubble time](../physics/astrophysics_and_cosmology/expansion_of_the_universe/hubble_time/hubble_time.md) | `t_H = 1 / H_0` | Definition | Stated, not proved |
| [Hubble–Lemaître law](../physics/astrophysics_and_cosmology/expansion_of_the_universe/hubble_law/hubble_law.md) | `v_h = H_0 * d` | Experimental formula | Stated, not proved |
| [Kepler's third law for a circular orbit](../physics/astrophysics_and_cosmology/orbits/kepler_third_law/kepler_third_law.md) | `T**2 = 4 * pi**2 * r**3 / (G * M)` | Derived formula | Proved from its stated assumptions |
| [Past temperature of the cosmic background](../physics/astrophysics_and_cosmology/early_universe/background_temperature/background_temperature.md) | `T = T_0 * (1 + z)` | Derived formula | Proved from its stated assumptions |
| [Red giant luminosity and core growth](../physics/astrophysics_and_cosmology/stellar_evolution/red_giant_core_growth/red_giant_core_growth.md) | `Lum = eps * mdot * c_0**2` | Law | Stated, not proved |
| [Redshift from the expansion of space](../physics/astrophysics_and_cosmology/expansion_of_the_universe/scale_factor_redshift/scale_factor_redshift.md) | `1 + z = a_o / a_e` | Law | Stated, not proved |
| [Simple star luminosity](../physics/astrophysics_and_cosmology/stars/star_luminosity/star_luminosity.md) | `Lum = 4 * pi * sigma * R**2 * T**4` | Derived formula | Proved from its stated assumptions |

## Objects

- [Satellite](../objects/satellite/satellite.md)
<!-- END GENERATED: links -->
