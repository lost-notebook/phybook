---
tags: [field]
---

# Solid-State Physics

<!-- BEGIN GENERATED: links -->
**Priority:** high · **Order:** 20 of 42

## Rules

### [Statistical mechanics](../physics/statistical_mechanics/statistical_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Fermi–Dirac distribution](../physics/statistical_mechanics/quantum_statistics/fermi_dirac_distribution/fermi_dirac_distribution.md) | `f_n = 1 / (exp((E - mu_c) / (k_B * T)) + 1)` | Law | Stated, not proved |

### [Electromagnetism](../physics/electromagnetism/electromagnetism.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Ideal diode equation](../physics/electromagnetism/electronics/diode_equation/diode_equation.md) | `I = I_0 * (exp(e_q * V / (k_B * T)) - 1)` | Experimental formula | Stated, not proved |

### [Optics](../physics/optics/optics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Approximate LED wavelength](../physics/optics/light_sources_and_detectors/led_wavelength/led_wavelength.md) | `lam = h * c_0 / E_g` | Derived formula | Proved from its stated assumptions |

### [Quantum mechanics](../physics/quantum_mechanics/quantum_mechanics.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Photon energy](../physics/quantum_mechanics/quantum_states/photon_energy/photon_energy.md) | `E = h * f` | Law | Stated, not proved |

### [Condensed matter](../physics/condensed_matter/condensed_matter.md)

| Rule | Formula | Kind | Lean |
|---|---|---|---|
| [Bragg's law](../physics/condensed_matter/crystals/bragg_law/bragg_law.md) | `2 * d * sin(theta) = m * lam` | Derived formula | Proved from its stated assumptions |
| [Built-in voltage of a p–n junction](../physics/condensed_matter/semiconductors/built_in_voltage/built_in_voltage.md) | `V_bi = (k_B * T / q) * log(N_A * N_D / n_i**2)` | Derived formula | Proved from its stated assumptions |
| [Carriers in an n-type semiconductor](../physics/condensed_matter/semiconductors/doped_carriers/doped_carriers.md) | `n = N_D; p = n_i**2 / N_D` | Derived formula | Proved from its stated assumptions |
| [Carriers in an undoped semiconductor](../physics/condensed_matter/semiconductors/intrinsic_concentration/intrinsic_concentration.md) | `n_i = sqrt(N_c * N_v) * exp(-E_g / (2 * k_B * T))` | Derived formula | Proved from its stated assumptions |
| [Critical field of a type-I superconductor](../physics/condensed_matter/superconductivity/superconductor_critical_field/superconductor_critical_field.md) | `B_c = B_c0 * (1 - (T / T_c)**2)` | Experimental formula | Stated, not proved |
| [Density of a cubic crystal](../physics/condensed_matter/crystals/cubic_crystal_density/cubic_crystal_density.md) | `rho = n * M / (N_A * a**3)` | Derived formula | Proved from its stated assumptions |
| [Drude conductivity](../physics/condensed_matter/electron_bands/drude_conductivity/drude_conductivity.md) | `sigma = n * e**2 * tau / m_e` | Derived formula | Proved from its stated assumptions |
| [Electrons and holes in a semiconductor](../physics/condensed_matter/semiconductors/mass_action/mass_action.md) | `n * p = N_c * N_v * exp(-E_g / (k_B * T))` | Derived formula | Proved from its stated assumptions |
| [Fermi energy of free electrons](../physics/condensed_matter/electron_bands/fermi_energy/fermi_energy.md) | `E_F = hbar**2 * (3 * pi**2 * n)**(2/3) / (2 * m_e)` | Derived formula | Proved from its stated assumptions |
| [Hall voltage](../physics/condensed_matter/semiconductors/hall_voltage/hall_voltage.md) | `V_H = i * B / (n * q * t)` | Derived formula | Proved from its stated assumptions |
| [Magnetic field in a simple material](../physics/condensed_matter/magnetic_materials/magnetic_susceptibility/magnetic_susceptibility.md) | `B = (1 + chi) * B_0` | Experimental formula | Stated, not proved |
| [Vibrations in a line of atoms](../physics/condensed_matter/lattice_vibrations/lattice_wave_frequency/lattice_wave_frequency.md) | `omega = 2 * sqrt(K / m) * abs(sin(k * a / 2))` | Derived formula | Proved from its stated assumptions |

## Objects

- [Silicon solar cell](../objects/solar_cell/solar_cell.md)
<!-- END GENERATED: links -->
