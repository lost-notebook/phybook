# Changelog

Every change to Phybook, newest first. Each entry says what changed and why.

## 2026-12-02: Update the README for the newest areas

- **Changed:** `README.md`
- **What:** The README no longer lists chaos theory, soft matter, nanoscience, quantum information and geophysics as planned. It now lists the formulas still missing in these areas and in the expanded ones.
- **Why:** All of the new topics now have rules.

## 2026-12-02: Fix notes and conditions for ten relativity, cosmology and particle rules

- **Changed:** `gravitational_redshift`, `perihelion_precession`, `critical_density`, `density_parameter`, `scale_factor_redshift`, `hubble_time`, `decay_width`, `center_of_mass_energy`, `qed_running_coupling`, `yukawa_potential`
- **What:** Gravitational redshift is now marked as the same effect as gravitational time dilation, so the two can't be counted together. The density parameter now uses the total density. The QED coupling now says Q is the four-momentum transfer in scattering. Other notes now state their assumptions and no longer make claims their sources don't support. Formulas are unchanged, and both reviews stay pending.
- **Why:** An independent review found missing conditions and claims that went beyond the sources.

## 2026-12-02: Rename the hypercharge coupling in electroweak mixing

- **Changed:** `electroweak_mixing`
- **What:** The hypercharge coupling is now written g_y instead of g_z. The meaning is unchanged, and both reviews stay pending.
- **Why:** In the cited source, g_z is the coupling of the Z boson, a different quantity.

## 2026-12-02: Limit lepton family conservation to exclude neutrino oscillations

- **Changed:** `lepton_number_conservation`
- **What:** The rule now says that neutrino oscillations change family lepton numbers, and that the total lepton number is, as far as anyone knows, conserved. The formula is unchanged. The physics review stays pending.
- **Why:** The rule's own source says family lepton numbers vary in neutrino oscillations. An independent review found the missing limit.

## 2026-12-02: Fix notes and conditions for five geophysics rules

- **Changed:** `half_space_heat_flow`, `bulk_modulus`, `p_wave_speed`, `s_wave_speed`, `seismic_moment`
- **What:** Heat flow from cooling ocean floor no longer claims to fit young floor: its source says measured heat flow near the ridge crest is much lower. The P-wave and S-wave rules now list the same limits as their notes. Unsupported claims were removed. Formulas and Lean files are unchanged, and both reviews stay pending.
- **Why:** An independent review found a note that contradicted its source and conditions missing from the YAML.

## 2026-12-02: Fix angle and sign conventions for Earth's dipole field

- **Changed:** `geomagnetic_dipole_field`, `geomagnetic_inclination`
- **What:** The dipole field's angle is now measured from the end of the axis the moment points to, near Earth's geographic South Pole, as in the source. The dip-angle rule now uses a downward-positive dip angle and a north-positive latitude in its Lean assumptions, and limits the dip angle to between -90° and 90°. The formulas are unchanged. Both reviews stay pending.
- **Why:** An independent review found that the stated meanings of the angles didn't match the signs used, and that a dip angle of 90° could pass at the equator.

## 2026-12-02: Fix notes and conditions for soft matter and quantum information rules

- **Changed:** 15 entries in `condensed_matter/soft_matter`, `quantum_mechanics/quantum_information`, `stokes_law` and `einstein_relation`
- **What:** Added sources for Stokes's law (smooth flow below a Reynolds number of about 1) and for spreading in three dimensions. Stokes's law and air drag are now marked as the same effect, so they can't be added together. Stokes–Einstein diffusion now states that the drift is steady. Measurement chances for a qubit is now a law, not a definition, because it is a postulate. Notes no longer make claims their sources don't support. Formulas are unchanged, and both reviews stay pending.
- **Why:** An independent review found conditions and claims that went beyond the cited sources.

## 2026-12-02: Add potential from a force carried by a massive particle rule

- **Changed:** `yukawa_potential`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add strength of electromagnetism at high energy rule

- **Changed:** `qed_running_coupling`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add couplings of the electroweak force rule

- **Changed:** `electroweak_mixing`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add collision energy of two particles meeting head-on rule

- **Changed:** `center_of_mass_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add branching fraction of a particle decay rule

- **Changed:** `branching_fraction`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add decay width of an unstable particle rule

- **Changed:** `decay_width`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add lepton number conservation rule

- **Changed:** `lepton_number_conservation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add Hubble time rule

- **Changed:** `hubble_time`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add redshift from the expansion of space rule

- **Changed:** `scale_factor_redshift`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add expansion rate of a flat universe (Friedmann equation) rule

- **Changed:** `friedmann_flat`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add density parameter of the universe rule

- **Changed:** `density_parameter`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add critical density of the universe rule

- **Changed:** `critical_density`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add turning of an orbit from general relativity rule

- **Changed:** `perihelion_precession`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add energy of light climbing out of gravity rule

- **Changed:** `gravitational_redshift`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add radius where light can orbit a black hole rule

- **Changed:** `photon_sphere_radius`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for general relativity, cosmology and particle physics.

## 2026-12-02: Add general relativity, cosmology and particle physics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for general relativity, cosmology and particle physics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-02: Add heat flow from cooling ocean floor rule

- **Changed:** `half_space_heat_flow`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add dip angle of Earth's magnetic field rule

- **Changed:** `geomagnetic_inclination`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add magnetic field of a dipole, such as Earth's rule

- **Changed:** `geomagnetic_dipole_field`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add depth of a mountain's root (Airy isostasy) rule

- **Changed:** `airy_isostatic_root`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add extra gravity from a flat slab of rock (Bouguer correction) rule

- **Changed:** `bouguer_slab_gravity`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add seismic moment of an earthquake rule

- **Changed:** `seismic_moment`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add speed of S waves (seismic shear waves) rule

- **Changed:** `s_wave_speed`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add speed of P waves (seismic pressure waves) rule

- **Changed:** `p_wave_speed`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add bulk modulus rule

- **Changed:** `bulk_modulus`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for geophysics.

## 2026-12-02: Add geophysics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for geophysics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-02: Fix notes for six chaos and nanoscale rules

- **Changed:** `feigenbaum_ratio`, `logistic_map`, `lyapunov_separation_growth`, `lorenz_equations`, `fractal_dimension`, `barrier_tunnelling`
- **What:** Feigenbaum ratio's example now uses clearly made-up values, because the old ones were rounded real values that hid the true first ratio. The tunnelling example uses a wider barrier so the approximation fits, and its note says it approximates an exact result. Other notes now say where each formula comes from and drop claims their sources don't make. Fractal dimension no longer assumes the shape looks the same at every scale. Formulas and Lean files are unchanged, and both reviews stay pending.
- **Why:** An independent review found a misleading example and claims that went beyond the sources.

## 2026-12-02: Add entropy of a quantum state (von Neumann) rule

- **Changed:** `von_neumann_entropy`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add information entropy of a yes-or-no outcome rule

- **Changed:** `binary_entropy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add information entropy (Shannon) rule

- **Changed:** `shannon_entropy`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add number of basis states of several qubits rule

- **Changed:** `qubit_register_states`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add measurement chances from the Bloch sphere angle rule

- **Changed:** `qubit_bloch_probabilities`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add measurement chances for a qubit rule

- **Changed:** `qubit_probabilities`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add spring constant of a flexible polymer chain rule

- **Changed:** `entropic_spring_constant`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add size of a flexible polymer chain rule

- **Changed:** `freely_jointed_chain_size`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add spread of a randomly moving particle rule

- **Changed:** `brownian_rms_displacement`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add osmotic pressure of a dilute solution rule

- **Changed:** `osmotic_pressure`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add height a liquid climbs in a narrow tube rule

- **Changed:** `capillary_rise`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add pressure inside a soap bubble rule

- **Changed:** `bubble_pressure`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add surface tension rule

- **Changed:** `surface_tension`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add diffusion of a small sphere in a liquid (Stokes–Einstein) rule

- **Changed:** `stokes_einstein_diffusion`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add diffusion and mobility (Einstein relation) rule

- **Changed:** `einstein_relation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add drag on a small, slow sphere (Stokes's law) rule

- **Changed:** `stokes_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for soft matter and quantum information.

## 2026-12-02: Add soft matter and quantum information rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for soft matter and quantum information as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-02: Clarify six new electromagnetism notes

- **Changed:** `radiation_pressure`, `em_wave_field_ratio`, `em_wave_intensity`, `dipole_torque`, `toroid_magnetic_field`, `parallel_wire_force`
- **What:** Notes now explain the steps their proofs assume, and drop claims their sources don't make. Force between two parallel wires now assumes the wires carry no overall charge, and the field ratio in a light wave no longer lists a separate far-from-the-source condition. Formulas and Lean files are unchanged, and both reviews stay pending.
- **Why:** An independent review found notes that went beyond their sources or didn't explain an assumed step.

## 2026-12-02: Derive motional EMF from the magnetic force on charges

- **Changed:** `motional_emf`
- **What:** The rule is now proved from the magnetic force on the rod's moving charges, not from Faraday's law for a coil. The formula is unchanged. The rails condition was replaced by a steady-speed condition, and the note says the voltage exists without a closed circuit. Both reviews stay pending.
- **Why:** Faraday's law for a coil assumes the coil doesn't move or change shape, so it didn't apply to a sliding rod. An independent review found this.

## 2026-12-02: Add capacitance of an isolated sphere rule

- **Changed:** `isolated_sphere_capacitance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add tunnelling through a wide, high barrier rule

- **Changed:** `barrier_tunnelling`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add surface-to-volume ratio of a sphere rule

- **Changed:** `sphere_surface_to_volume`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add conductance of a perfect nanowire rule

- **Changed:** `conductance_quantum`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add fractal dimension from box counting rule

- **Changed:** `fractal_dimension`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add Lorenz equations rule

- **Changed:** `lorenz_equations`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add Feigenbaum ratio of period doublings rule

- **Changed:** `feigenbaum_ratio`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add growth of a small difference in a chaotic system rule

- **Changed:** `lyapunov_separation_growth`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add steady value of the logistic map rule

- **Changed:** `logistic_fixed_point`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add logistic map rule

- **Changed:** `logistic_map`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for chaos theory and nanoscience.

## 2026-12-02: Add chaos theory and nanoscience rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for chaos theory and nanoscience as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-02: Add topics for the planned physics areas

- **Changed:** `taxonomy.yaml`, sector notes, `README.md`
- **What:** Added 8 topics: nonlinear dynamics and chaos (Classical mechanics), soft matter and nanoscale physics (Condensed matter), quantum information (Quantum mechanics), and seismology, geomagnetism, gravity and isostasy, and geothermal heat (Earth and environmental physics). They have no rules yet.
- **Why:** The owner asked for chaos theory, soft matter, nanoscience, quantum information and geophysics. Storing them as topics keeps one main sector for each rule.

## 2026-12-02: Add voltage across a moving rod rule

- **Changed:** `motional_emf`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add pressure of light on an absorbing surface rule

- **Changed:** `radiation_pressure`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add intensity of a light wave rule

- **Changed:** `em_wave_intensity`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add electric and magnetic fields in a light wave rule

- **Changed:** `em_wave_field_ratio`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add torque on a current loop in a magnetic field rule

- **Changed:** `dipole_torque`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add magnetic dipole moment of a coil rule

- **Changed:** `magnetic_dipole_moment`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add force between two parallel wires rule

- **Changed:** `parallel_wire_force`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add magnetic field inside a toroid rule

- **Changed:** `toroid_magnetic_field`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add magnetic field inside a long solenoid rule

- **Changed:** `solenoid_magnetic_field`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for magnetostatics and electrodynamics.

## 2026-12-02: Add magnetostatics and electrodynamics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for magnetostatics and electrodynamics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-02: Add pages for five more fields

- **Changed:** `taxonomy.yaml`, `fields/`, `home.md`, `README.md`
- **What:** Added field pages for Chaos Theory, Soft Matter Physics, Nanoscience, Quantum Information and Geophysics. They have no rules yet. The README lists them as planned, along with the areas that have only a few rules: magnetostatics, electrodynamics, general relativity, cosmology, particle physics and quantum field theory.
- **Why:** The owner asked for these areas. Each needs a page before its rules are added.

## 2026-12-01: Remove five unused web.mit.edu pages

- **Changed:** `sources.yaml`
- **What:** Five pages were removed from the allowed list, leaving 22: the photodiode catalogue, rope rescue paper, space suit paper, scanned fluid notes and fracture notes.
- **Why:** No entry uses them now. Their entries use MIT OpenCourseWare, NASA or NIST instead.

## 2026-12-01: Add a source for motor shaft torque

- **Changed:** `motor_shaft_torque`
- **What:** A NASA contractor report now supports the formula. The technical note stays because it supports using the no-load current to estimate friction. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** The report covers the formula, but doesn't include the no-load current estimate.

## 2026-12-01: Replace a motor source for full-power thrust

- **Changed:** `motor_with_propeller_full_power_thrust`
- **What:** A NASA contractor report replaces the technical note. The other three sources stay. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** The report includes the resistance, back-EMF and friction used in this result.

## 2026-12-01: Replace the source for photodiode response

- **Changed:** `photodiode_response`
- **What:** NASA and NIST reports replace a company catalogue. NASA's formula matches ours when there's no built-in gain (G = 1). The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** NASA supports the formula and the effects of gain and the band gap. NIST supports quantum efficiency and the bright-light limit.

## 2026-12-01: Replace the source for pipe pressure loss

- **Changed:** `pipe_pressure_loss`
- **What:** Three MIT OpenCourseWare lectures and a NASA report replace the scanned course notes. The lectures give the loss as head, so multiply by rho*g to get our pressure formula. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** Together, they cover the formula, its conditions, friction factors and other losses. The status of the old notes was unclear.

## 2026-12-01: Replace a source for Poiseuille's law

- **Changed:** `poiseuille_flow`
- **What:** An MIT OpenCourseWare lecture replaces the scanned course notes. The OpenStax source stays. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** The lecture works out the speed pattern used in the proof. The status of the old notes was unclear.

## 2026-12-01: Replace the source for belt friction

- **Changed:** `belt_friction`
- **What:** An MIT OpenCourseWare chapter replaces a rope rescue paper. Its labels are different: T_A is our T_2, and T_B is our T_1. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** The chapter works out the same formula and balance for a small part of the rope, and is course material.

## 2026-12-01: Replace the source for the walking Froude number

- **Changed:** `walking_froude_number`
- **What:** An MIT OpenCourseWare book replaces a research paper. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** The book gives the same formula, covers lower gravity and is course material.

## 2026-12-01: Add sources for the Biot number

- **Changed:** `biot_number`
- **What:** A NASA report now supports using volume divided by surface area. A NIST paper supports the 0.1 guideline with that length, except for spheres. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending. The guideline still needs a source for spheres that uses volume divided by surface area.
- **Why:** The existing source doesn't include this length or the 0.1 guideline. NIST uses the diameter for spheres.

## 2026-12-01: Add a source for the heat exchanger correction factor

- **Changed:** `heat_exchanger_rate`
- **What:** A NASA report now supports the flow correction factor and using U with its matching area. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending. The same-direction formula still needs a source.
- **Why:** The existing source describes crossed flow but doesn't give a correction factor.

## 2026-12-01: Replace the sources for Griffith fracture

- **Changed:** `griffith_fracture`
- **What:** A NASA report now supports the energy and fracture stress for a crack inside a plate. The MIT OpenCourseWare copy of the old source supports the edge-crack factor. The formula, conditions, note and Lean files are unchanged, and the reviews were already pending.
- **Why:** The old source gave the same final formula, but used a simplified energy calculation for an edge crack.

## 2026-12-01: Update .gitignore

- **Changed:** `.gitignore`
- **What:** Updated the list of private files that Git ignores.
- **Why:** To keep private files out of every updated copy of the project, not just one computer.

## 2026-12-01: List the missing air torque on the motor body

- **Changed:** all five `motor_with_propeller` situations
- **What:** Each situation now says that the guide torque result works only if air puts very little torque on the motor body. The rule for this torque is listed as missing. The result itself is unchanged.
- **Why:** The result ignores this torque, but the situations didn't say so. It may matter in some of them.

## 2026-12-01: Explain when the LED diode conditions apply

- **Changed:** `led_light_on`
- **What:** All the ideal diode conditions, including the one about light, now apply only when using that equation. The resistor result can still use the data sheet's LED voltage at the chosen current. The result itself is unchanged.
- **Why:** Real LEDs may not match the ideal diode equation, and the resistor result doesn't use it.

## 2026-12-01: Replace the source for the walking speed limit

- **Changed:** `walking_speed_limit`
- **What:** An MIT OpenCourseWare book replaces the old source. It uses the same model for the limit, and also covers the real walk-to-run change and race walking speeds. The note now says that the limit is only a rough estimate for real people. The formula, conditions and Lean files are unchanged, and the reviews were already pending.
- **Why:** The old source didn't support the `√(gL)` limit.

## 2026-12-01: Limit crack growth cycles that squeeze the crack

- **Changed:** `paris_crack_growth`
- **What:** The rule now leaves out cycles that squeeze the crack, unless `dK` is calculated the same way as it was for `C_p`. The note gives the MIT method as an example. The formula and Lean file are unchanged, and the reviews were already pending.
- **Why:** Different ways of calculating `dK` can give different values, so `C_p` works only with the method used to measure it.

## 2026-12-01: Limit bending stress to small rotations

- **Changed:** `bending_stress`, `loaded_shelf_even_load`
- **What:** Bending stress now covers only small rotations, and the shelf situation that uses it includes small rotations and strains. Bending stress's formula and Lean files are unchanged, and its reviews were already pending.
- **Why:** Bending stress uses `bending_strain`, and its source also starts with small rotations.

## 2026-12-01: Limit paper clip strain to small bends

- **Changed:** `paper_clip`, `paper_clip_bending`, `paper_clip_surface_strain`
- **What:** The strain result and its situation now cover only small bends in a straight part of the wire. Strain in large bends is listed as missing. A 0.10% strain example replaces the 10% one. The result's formula and Lean files are unchanged, and its reviews were already pending.
- **Why:** The result uses `bending_strain`, which covers only small bends. The old page said it also worked after the wire started to bend permanently, but its source doesn't support that.

## 2026-12-01: Limit bending strain to small bends

- **Changed:** `bending_strain`
- **What:** It now covers only small rotations and strains in something that starts straight. A 0.10% strain example replaces the 10% one. Its formula and Lean files are unchanged. Its reviews were already pending. The two entries that build on it are updated in the next commits.
- **Why:** Its source uses small rotations and doesn't support the old large-bend example.

## 2026-12-01: Include quarks in baryon number conservation

- **Changed:** `baryon_number_conservation`
- **What:** The rule now uses fractions, so it includes quarks (+1/3) and antiquarks (−1/3). It has quark examples and an OpenStax source. Its reviews were already pending, and no Lean file imports it.
- **Why:** The old Lean formula allowed only whole numbers, so it left out quarks. Adding up the quarks gives the usual values for whole particles.

## 2026-12-01: Allow only listed pages from web.mit.edu

- **Changed:** `sources.yaml`, `scripts/library.py`, `scripts/check.py`, script tests and `README.md`
- **What:** Allows the 27 web.mit.edu pages still cited, instead of the whole site. Adds tests for other pages, subdomains, similar-looking URLs and URLs without HTTPS.
- **Why:** The site also hosts personal files and work from outside MIT. These pages can stay while they're replaced over time, but being listed doesn't mean they support an entry.

## 2026-12-01: Correct the source description for belt friction

- **Changed:** `belt_friction`
- **What:** Says the source requires radians, not that it explains why. Both reviews stay pending.
- **Why:** The source doesn't explain why the angle is in radians. The rule is unchanged.

## 2026-12-01: Correct source descriptions for hover power

- **Changed:** `ideal_hover_power`, `motor_with_propeller_hover_power` and `drone_hover_power`
- **What:** Says the source gives a typical difference between ideal and real power, not the reason for it. Both reviews stay pending.
- **Why:** The source doesn't explain why real power is higher. The formulas are unchanged.

## 2026-12-01: Add a correct source for von Mises stress

- **Changed:** `von_mises_stress`
- **What:** Adds a NASA source for the formula, and warns about a misprint in the MIT source. Both reviews stay pending.
- **Why:** The MIT source doesn't square the shear stresses in its general formula. Phybook's formula was already correct.

## 2026-12-01: Replace the source for the wind turbine limit

- **Changed:** `wind_turbine_power_limit`
- **What:** Uses an MIT OpenCourseWare source that covers turbines. Both reviews stay pending.
- **Why:** The old source covered propellers, not turbines. The result is unchanged.

## 2026-12-01: Replace the source for the Betz limit

- **Changed:** `betz_limit`
- **What:** Uses an MIT OpenCourseWare source that works out the limit. The NASA source stays. Both reviews stay pending.
- **Why:** The old source covered propellers, not turbines, and didn't include the limit. The rule is unchanged.

## 2026-12-01: Replace the source for laser threshold

- **Changed:** `laser_threshold`
- **What:** Uses an MIT OpenCourseWare source with both mirrors and the threshold formula. Both reviews stay pending.
- **Why:** The old source only covered one partly transmitting mirror. The rule is unchanged.

## 2026-12-01: Replace the source for the mass-action law

- **Changed:** `mass_action`
- **What:** Uses an MIT OpenCourseWare source with the full formula and its starting equations. Both reviews stay pending.
- **Why:** The old source didn't include the full formula. The rule is unchanged.

## 2026-12-01: Explain the friction limit for the ladder

- **Changed:** `ladder_at_rest` and `ladder_friction`
- **What:** Adds "at rest" to the situation, explains the friction limit and cites its source. Both reviews stay pending.
- **Why:** The formula gives the friction needed to stay at rest. It only matches the actual friction if the ladder can stay at rest. The formula and Lean files are unchanged.

## 2026-12-01: Exclude ground torque for the motor with propeller

- **Changed:** `motor_with_propeller_on_ground`
- **What:** Says the ground puts no torque on the motor body about the propeller's axis.
- **Why:** The guide torque result already excludes other outside torques, but friction with the ground could add one. The flight situations are unchanged.

## 2026-12-01: Require a load above zero for the shelf

- **Changed:** `loaded_shelf_sag`
- **What:** Requires a load above zero on the page and in Lean, with a new Lean example. Both reviews stay pending.
- **Why:** The load rule it uses already needs this.

## 2026-12-01: Say the shelf ends can turn freely

- **Changed:** `loaded_shelf_sag` and `loaded_shelf_even_load`
- **What:** Says the ends are supported but free to turn, and adds the missing beam conditions. Both reviews stay pending.
- **Why:** The beam rule already needs these conditions. The formula is unchanged.

## 2026-12-01: Add the temperature condition to bending stress

- **Changed:** `bending_stress`
- **What:** Says the temperature must be constant. Both reviews stay pending.
- **Why:** The Young's modulus rule it uses already needs this condition.

## 2026-12-01: Cover both bending directions in bending stress

- **Changed:** `bending_stress`
- **What:** Covers bending both ways and straight beams, and keeps every layer length above zero. Both reviews stay pending.
- **Why:** The old proof only covered a positive bending moment, but the page allows either sign and zero. The formula is unchanged. No other Lean file imports this rule.

## 2026-12-01: Add the missing limits to the lensmaker's equation

- **Changed:** `lensmaker_equation`
- **What:** Excludes lenses with no finite focal length and says the proof doesn't cover flat surfaces. Both reviews stay pending.
- **Why:** The Lean proof already needed these limits, but the page left them out. The formula and proof are unchanged.

## 2026-12-01: Add the yielding condition to crack growth

- **Changed:** `paris_crack_growth`
- **What:** Says the yielded zone at the crack tip must be small, and adds a NASA source. Both reviews stay pending.
- **Why:** Stress intensity describes the crack under this condition. No other entry depends on this rule.

## 2026-12-01: Add the light condition to the LED light

- **Changed:** `led_light_on`
- **What:** Says current produced by light falling on the LED can be ignored.
- **Why:** The diode equation needs this condition.

## 2026-12-01: Add the light condition to the diode equation

- **Changed:** `diode_equation`
- **What:** Says current produced by light must be small enough to ignore, and adds a source. Both reviews stay pending.
- **Why:** This formula leaves out current produced by light. The LED light is the only object that uses it, and its page gets this condition in the next change.

## 2026-12-01: Limit how sharply the paper clip can bend

- **Changed:** `paper_clip_surface_strain`
- **What:** Adds d_w < 2*R_b to the page and Lean. Both reviews stay pending.
- **Why:** At or beyond this limit, the inside of the bend would have zero or negative length.

## 2026-12-01: Keep layer lengths above zero in bending strain

- **Changed:** `bending_strain`
- **What:** Adds y > -R_b to the page and Lean. Both reviews stay pending.
- **Why:** Without this limit, a layer on the inside of a bend could have zero or negative length. Bending stress is updated separately, and the paper clip result has its own limit.

## 2026-12-01: Remove the size limit from normal strain

- **Changed:** `normal_strain`
- **What:** Describes average engineering strain at any size, and keeps the final length above zero. Both reviews stay pending.
- **Why:** Its source gives the definition without a size limit. Rules that need small strain already say so. The formula is unchanged.

## 2026-12-01: Explain the smooth shape limit for a guitar string

- **Changed:** `guitar_string_plucked`
- **What:** Says the wave equation proof doesn't cover a perfectly sharp pluck.
- **Why:** A sharp corner isn't smooth enough for the proof.

## 2026-12-01: Cover waves in both directions in the wave equation

- **Changed:** `wave_equation`
- **What:** Proves the equation for waves travelling both ways, including standing waves. Uses v > 0 on the page and in Lean. Both reviews stay pending.
- **Why:** The old limits wrongly excluded standing waves, and the page and Lean had different speed conditions. No other Lean file imports this rule.

## 2026-12-01: Allow quark charges in charge conservation

- **Changed:** `electric_charge_conservation`
- **What:** Uses fractions instead of whole numbers, and adds a source for quark charges. Both reviews stay pending.
- **Why:** Quark charges are thirds. Whole-number charges still work the same way. No other Lean file imports this rule.

## 2026-12-01: Define group velocity at one wave number

- **Changed:** `group_velocity`
- **What:** Defines group velocity at one chosen wave number. Both reviews stay pending.
- **Why:** The old definition needed a slope at every wave number, but its deep-water example has no slope at 0. No other Lean file imports it.

## 2026-12-01: Update library status in the README

- **Changed:** `README.md`
- **What:** Says every topic has at least one rule and shows how planned rules are marked.
- **Why:** The README still said some checklists were empty, which is no longer true.

## 2026-12-01: List missing rules as planned

- **Changed:** checklists for classical mechanics, fluid dynamics, optics, and thermodynamics and heat transfer
- **What:** Adds six missing rules as planned: flame speed, flammability limits of mixed fuels, wind drift, drag coefficient and Mach number, peak blast overpressure, and number of fibre modes.
- **Why:** These rules still need a suitable approved source or a choice between versions, so the checklists shouldn't look complete.

## 2026-12-01: Update missing rules for the rain cloud

- **Changed:** `rain_cloud`
- **What:** Removes the moist lapse rate from the missing rules.
- **Why:** The rule now exists. It isn't linked to this situation because the air isn't saturated yet.

## 2026-12-01: Add radius of a strong blast wave (Sedov–Taylor) rule

- **Changed:** `strong_blast_radius`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the strong blast wave.

## 2026-12-01: Add the strong blast wave rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for the strong blast wave as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add cooling rate of rising saturated air rule

- **Changed:** `moist_lapse_rate`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the last missing topics.

## 2026-12-01: Add W boson mass from the Higgs field rule

- **Changed:** `w_boson_mass`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the last missing topics.

## 2026-12-01: Add strength of the strong force rule

- **Changed:** `strong_coupling`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the last missing topics.

## 2026-12-01: Add Alfvén speed rule

- **Changed:** `alfven_speed`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the last missing topics.

## 2026-12-01: Add the last missing topics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for the last missing topics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Fix how the car cornering limits are compared

- **Changed:** `car_cornering`
- **What:** Turns the rollover limit into a speed before comparing it, and links centripetal acceleration.
- **Why:** A speed and an acceleration can't be compared directly.

## 2026-12-01: Remove the weightless lever from the human arm

- **Changed:** `human_arm_holding`
- **What:** Removes the lever rule.
- **Why:** The lever rule ignores the arm's own weight, but this situation includes it.

## 2026-12-01: Fix the friction link for the box on a ramp

- **Changed:** `box_on_ramp_at_rest`
- **What:** Finds friction from balanced forces. The static friction rule is listed only as a limit.
- **Why:** Static friction is only as large as needed, and isn't always at its limit.

## 2026-12-01: Fix the friction link for the ladder

- **Changed:** `ladder_at_rest`
- **What:** Finds friction from balanced forces. The static friction rule is listed only as a limit.
- **Why:** Static friction is only as large as needed, and isn't always at its limit.

## 2026-12-01: Add missing forces to the wind turbine

- **Changed:** `wind_turbine_running`
- **What:** Adds the rotor's weight and support force. Lists the wind force rule as missing.
- **Why:** Newton's second law alone can't give the wind's push.

## 2026-12-01: Remove pipe rule from paper plane

- **Changed:** `paper_plane_gliding`
- **What:** Removes the pipe Reynolds number rule and lists the missing rule for a wing.
- **Why:** The existing rule is only for flow in round pipes.

## 2026-12-01: Remove unsuitable rules from football flight

- **Changed:** `football_in_flight`
- **What:** Removes the drag-free path and pipe Reynolds number rules. Lists the missing rule for a ball.
- **Why:** Drag matters here, and the Reynolds number rule is only for pipes.

## 2026-12-01: Fix pressure in the flowing water tank

- **Changed:** `water_tank_and_tap_flowing`
- **What:** Uses Bernoulli's equation for moving water and still-water pressure only inside the tank. Removes two pipe rules.
- **Why:** Still-water pressure doesn't apply at a flowing opening, and this situation has no pipe.

## 2026-12-01: Add wheel torque to the disc brake

- **Changed:** `disc_brake_braking`
- **What:** Adds the wheel's torque and explains that this page covers torques about the axle.
- **Why:** Pad friction alone doesn't give the disc's total torque.

## 2026-12-01: Remove beats from a single guitar string

- **Changed:** `guitar_string_plucked`
- **What:** Removes the beat frequency rule.
- **Why:** Beats need two sounds with similar frequencies, but this situation has one ideal string.

## 2026-12-01: Remove plasma rules from starting neon sign

- **Changed:** `neon_sign_starting`
- **What:** Removes three plasma rules and lists collisions with gas atoms as missing.
- **Why:** These rules need an established plasma, but the gas is only starting to conduct. Collisions also affect its charges.

## 2026-12-01: Remove unsuitable rules from forming rain cloud

- **Changed:** `rain_cloud_forming`
- **What:** Removes the latent heat and constant-temperature pressure rules. Lists the missing pressure rule.
- **Why:** This rising air cools, but water hasn't started to condense.

## 2026-12-01: Remove room rules from outdoor loudspeaker

- **Changed:** `loudspeaker_open_space`
- **What:** Removes the absorption area and Sabine rules.
- **Why:** They're for rooms, but this situation has no reflections.

## 2026-12-01: List missing rubber tension for the balloon

- **Changed:** `bursting_balloon`
- **What:** Lists the rubber tension that opens the tear as a missing rule.
- **Why:** It's a real force with no suitable rule yet.

## 2026-12-01: Add work to the running refrigerator

- **Changed:** `refrigerator_running`
- **What:** Adds the work put into the refrigerant.
- **Why:** The listed energy flows couldn't balance without it. The heat leak still isn't counted twice.

## 2026-12-01: Remove unsuitable rules from solar cell in sunlight

- **Changed:** `solar_cell_in_sunlight`
- **What:** Removes the diode and built-in voltage rules. Lists the photocurrent and heat loss gaps.
- **Why:** The diode rule leaves out current made by light, and the built-in voltage rule doesn't apply in light.

## 2026-12-01: Remove elastic rules from paper clip bending

- **Changed:** `paper_clip_bending`
- **What:** Removes the Young's modulus and Paris crack growth rules. Lists crack growth with large permanent strains as missing.
- **Why:** These rules need mostly elastic behaviour, but this bend changes shape permanently.

## 2026-12-01: Show the assumptions for diffraction grating maxima

- **Changed:** `diffraction_grating_maxima`
- **What:** The note now gives the two starting equations used in the proof.
- **Why:** Readers can see what Lean assumes. The formula and proof are unchanged.

## 2026-12-01: Show the assumptions for double slit maxima

- **Changed:** `double_slit_maxima`
- **What:** The note now gives the two starting equations used in the proof.
- **Why:** Readers can see what Lean assumes. The formula and proof are unchanged.

## 2026-12-01: Fix number of rotational states

- **Changed:** `molecular_rotation`
- **What:** Gives each level 2l + 1 rotational states. Level 0 has one.
- **Why:** The old note said every level had several. The formula is unchanged.

## 2026-12-01: Fix refrigerator performance explanation

- **Changed:** `refrigerator_performance`
- **What:** Says the energy from the work is also released as heat.
- **Why:** The old explanation disagreed with the refrigerator energy balance. The formula and conditions are unchanged.

## 2026-12-01: Add past temperature of the cosmic background rule

- **Changed:** `background_temperature`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add galaxy mass from rotation speed rule

- **Changed:** `galaxy_enclosed_mass`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add Chandrasekhar white-dwarf mass limit rule

- **Changed:** `chandrasekhar_limit`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add red giant luminosity and core growth rule

- **Changed:** `red_giant_core_growth`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add plasma beta rule

- **Changed:** `plasma_beta`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add magnetic pressure rule

- **Changed:** `magnetic_pressure`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add estimated range of a force rule

- **Changed:** `exchange_force_range`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add fine-structure constant rule

- **Changed:** `fine_structure_constant`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add Klein–Gordon frequency of a free field rule

- **Changed:** `klein_gordon_dispersion`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add momentum from space symmetry rule

- **Changed:** `translation_symmetry`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add electric barrier to nuclear fusion rule

- **Changed:** `fusion_coulomb_barrier`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add fission energy from binding energies rule

- **Changed:** `fission_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add critical field of a type-I superconductor rule

- **Changed:** `superconductor_critical_field`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add magnetic field in a simple material rule

- **Changed:** `magnetic_susceptibility`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add vibrations in a line of atoms rule

- **Changed:** `lattice_wave_frequency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add attraction energy of two ions rule

- **Changed:** `ionic_attraction`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add photon from an atomic energy change rule

- **Changed:** `transition_photon`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add electrons in a subshell rule

- **Changed:** `subshell_capacity`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add CHSH limit for local hidden variables rule

- **Changed:** `chsh_limit`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add first-order quantum energy change rule

- **Changed:** `first_order_energy_shift`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add gravitational time dilation rule

- **Changed:** `gravitational_time_dilation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add Einstein field equations rule

- **Changed:** `einstein_field_equations`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add pressure and temperature at a phase change rule

- **Changed:** `phase_boundary_slope`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add vibration size at the natural frequency rule

- **Changed:** `resonance_amplitude`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add energy of a mass vibrating on a spring rule

- **Changed:** `vibration_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the remaining topics.

## 2026-12-01: Add the remaining topics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for the remaining topics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add satellite: total energy in a circular orbit result

- **Changed:** `satellite_orbit_energy`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add situation: Satellite, in a circular orbit

- **Changed:** `satellite_orbiting`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add satellite object

- **Changed:** `satellite`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add speed of electromagnetic waves rule

- **Changed:** `electromagnetic_wave_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Newton's law from a Lagrangian rule

- **Changed:** `lagrangian_particle`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add cosmological redshift rule

- **Changed:** `cosmological_redshift`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Hubble–Lemaître law rule

- **Changed:** `hubble_law`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Wien's displacement law rule

- **Changed:** `wien_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add simple star luminosity rule

- **Changed:** `star_luminosity`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add escape speed rule

- **Changed:** `escape_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Kepler's third law for a circular orbit rule

- **Changed:** `kepler_third_law`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add circular orbit speed rule

- **Changed:** `circular_orbit_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add gravitational energy of two objects rule

- **Changed:** `gravitational_potential_energy_general`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add invariant mass of several particles rule

- **Changed:** `invariant_mass`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add baryon number conservation rule

- **Changed:** `baryon_number_conservation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add conservation of electric charge rule

- **Changed:** `electric_charge_conservation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add energy released in a nuclear reaction rule

- **Changed:** `nuclear_reaction_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add nuclear binding energy rule

- **Changed:** `nuclear_binding_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add approximate nuclear radius rule

- **Changed:** `nuclear_radius`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add rotational energy of a simple molecule rule

- **Changed:** `molecular_rotation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add hydrogen spectral lines rule

- **Changed:** `hydrogen_spectrum`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add hydrogen energy levels (Bohr model) rule

- **Changed:** `bohr_hydrogen_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add electron spin component rule

- **Changed:** `electron_spin`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add quantum harmonic oscillator rule

- **Changed:** `quantum_oscillator`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add particle in an infinite box rule

- **Changed:** `particle_in_box`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add time-independent Schrödinger equation rule

- **Changed:** `schrodinger_time_independent`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add probability of finding a particle rule

- **Changed:** `position_probability`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Heisenberg uncertainty principle rule

- **Changed:** `uncertainty_principle`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add de Broglie wavelength rule

- **Changed:** `de_broglie_wavelength`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Schwarzschild radius rule

- **Changed:** `schwarzschild_radius`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add energy–momentum relation rule

- **Changed:** `energy_momentum_relation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add relativistic energy rule

- **Changed:** `relativistic_energy`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add relativistic momentum rule

- **Changed:** `relativistic_momentum`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add spacetime interval rule

- **Changed:** `spacetime_interval`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add relativistic velocity addition rule

- **Changed:** `relativistic_velocity_addition`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Lorentz transformation rule

- **Changed:** `lorentz_transformation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add length contraction rule

- **Changed:** `length_contraction`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add time dilation rule

- **Changed:** `time_dilation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Lorentz factor rule

- **Changed:** `lorentz_factor`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Bose–Einstein distribution rule

- **Changed:** `bose_einstein_distribution`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Fermi–Dirac distribution rule

- **Changed:** `fermi_dirac_distribution`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add root-mean-square speed of gas molecules rule

- **Changed:** `rms_molecular_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add molecular kinetic energy and temperature rule

- **Changed:** `molecular_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add gas pressure from moving molecules rule

- **Changed:** `kinetic_gas_pressure`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add average energy of a two-level system rule

- **Changed:** `two_level_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Boltzmann probability ratio rule

- **Changed:** `boltzmann_ratio`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add Boltzmann's entropy formula rule

- **Changed:** `boltzmann_entropy`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Low-priority areas.

## 2026-12-01: Add the Low-priority areas rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for the Low-priority areas as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add pages for seven low-priority fields

- **Changed:** `taxonomy.yaml`, `fields/`, `home.md`, `README.md`
- **What:** Added pages for statistical mechanics, relativity, quantum mechanics, atomic and molecular physics, nuclear physics, particle physics and quantum fields, and astrophysics and cosmology. The existing 30 everyday fields keep their order and priorities. Because every field page shows the total, they now say 37 instead of 30.
- **Why:** So people can browse the rules that aren't part of the everyday fields.

## 2026-12-01: Add situation: Neon sign, starting to glow

- **Changed:** `neon_sign_starting`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add neon sign object

- **Changed:** `neon_sign`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add Paschen voltage for a gas gap rule

- **Changed:** `paschen_law`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add Saha equation rule

- **Changed:** `saha_equation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add drift across electric and magnetic fields rule

- **Changed:** `exb_drift_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add circular motion in a magnetic field rule

- **Changed:** `cyclotron_motion`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add electron plasma frequency rule

- **Changed:** `plasma_frequency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add electrons in a Debye sphere rule

- **Changed:** `plasma_parameter`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add electron Debye length rule

- **Changed:** `debye_length`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add fibre-optic cable: length set by power loss result

- **Changed:** `fibre_optic_cable_length`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add situation: Fibre-optic cable, sending light

- **Changed:** `fibre_optic_cable_sending`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add fibre-optic cable object

- **Changed:** `fibre_optic_cable`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add approximate LED wavelength rule

- **Changed:** `led_wavelength`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add photodiode response rule

- **Changed:** `photodiode_response`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add fibre V number rule

- **Changed:** `fibre_v_number`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add power loss in an optical fibre rule

- **Changed:** `fibre_loss`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add numerical aperture of an optical fibre rule

- **Changed:** `fibre_numerical_aperture`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add laser gain needed to start rule

- **Changed:** `laser_threshold`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add wind turbine: ideal power limit result

- **Changed:** `wind_turbine_power_limit`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add situation: Wind turbine, running in steady wind

- **Changed:** `wind_turbine_running`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add wind turbine object

- **Changed:** `wind_turbine`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add Betz limit rule

- **Changed:** `betz_limit`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add power carried by wind rule

- **Changed:** `wind_power`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add Darcy's law for groundwater rule

- **Changed:** `darcy_groundwater`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add Gaussian pollution plume without ground reflection rule

- **Changed:** `gaussian_plume`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add one-layer greenhouse model rule

- **Changed:** `simple_greenhouse`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add simple planet temperature rule

- **Changed:** `planet_temperature`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add smoke detector: source activity over time result

- **Changed:** `smoke_detector_activity`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add situation: Ionisation smoke detector, checking for smoke

- **Changed:** `smoke_detector_monitoring`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add ionisation smoke detector object

- **Changed:** `smoke_detector`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add effective dose rule

- **Changed:** `effective_dose`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add equivalent dose rule

- **Changed:** `equivalent_dose`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add absorbed dose rule

- **Changed:** `absorbed_dose`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add Compton scattering rule

- **Changed:** `compton_shift`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add half-value layer rule

- **Changed:** `half_value_layer`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add radiation passing through a material rule

- **Changed:** `radiation_attenuation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add radioactive activity rule

- **Changed:** `radioactive_activity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add half-life rule

- **Changed:** `half_life`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add radioactive decay rule

- **Changed:** `radioactive_decay`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add balloon: extra internal energy of the air result

- **Changed:** `bursting_balloon_gas_energy`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add situation: Bursting balloon, bursting

- **Changed:** `bursting_balloon_bursting`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add bursting balloon object

- **Changed:** `bursting_balloon`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add extra internal energy in compressed gas rule

- **Changed:** `compressed_gas_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add blast impulse on each square metre rule

- **Changed:** `blast_impulse`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add scaled distance for blast safety rule

- **Changed:** `blast_scaled_distance`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add pressure jump across a normal shock rule

- **Changed:** `normal_shock_pressure`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add rain cloud: height of the cloud base result

- **Changed:** `rain_cloud_base_height`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add situation: Rain cloud, forming in rising air

- **Changed:** `rain_cloud_forming`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add rain cloud object

- **Changed:** `rain_cloud`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add geostrophic wind rule

- **Changed:** `geostrophic_wind`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add Coriolis acceleration rule

- **Changed:** `coriolis_parameter`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add potential temperature rule

- **Changed:** `potential_temperature`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add cooling of rising dry air rule

- **Changed:** `dry_lapse_rate`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add vapour pressure and temperature (Clausius–Clapeyron) rule

- **Changed:** `clausius_clapeyron`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add relative humidity rule

- **Changed:** `relative_humidity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add air pressure with height (constant temperature) rule

- **Changed:** `barometric_formula`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add football: distance to slow down result

- **Changed:** `football_slowing_distance`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add situation: Football, spinning through the air

- **Changed:** `football_in_flight`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add football object

- **Changed:** `football`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add ideal lift of a spinning ball rule

- **Changed:** `spinning_ball_lift`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add speed lost to drag over distance rule

- **Changed:** `drag_speed_loss`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add ballistic coefficient and drag rule

- **Changed:** `drag_deceleration`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the Medium-priority fields.

## 2026-12-01: Add the Medium-priority fields rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for the Medium-priority fields as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add human arm: downward force at the elbow result

- **Changed:** `human_arm_elbow_force`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add situation: Human arm holding a weight, holding a weight still

- **Changed:** `human_arm_holding`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add human arm holding a weight object

- **Changed:** `human_arm`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add Body's mechanical efficiency rule

- **Changed:** `body_efficiency`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add tension in a blood vessel wall (Laplace) rule

- **Changed:** `vessel_wall_tension`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add muscle speed and force (Hill) rule

- **Changed:** `hill_muscle`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add simple walking speed limit rule

- **Changed:** `walking_speed_limit`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add walking Froude number rule

- **Changed:** `walking_froude_number`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add push from the ground on a moving body rule

- **Changed:** `ground_reaction_force`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add muscle force at a joint rule

- **Changed:** `muscle_force_at_joint`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add drone: ideal hover power result

- **Changed:** `drone_hover_power`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add drone: thrust from each propeller result

- **Changed:** `drone_rotor_thrust`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add situation: Drone with four propellers, hovering away from the ground

- **Changed:** `drone_hovering`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add drone with four propellers object

- **Changed:** `drone`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add thrust-specific fuel consumption rule

- **Changed:** `thrust_specific_fuel`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add ideal rocket equation rule

- **Changed:** `rocket_equation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add specific impulse rule

- **Changed:** `specific_impulse`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add propeller efficiency rule

- **Changed:** `propeller_efficiency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add propeller advance ratio rule

- **Changed:** `advance_ratio`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add rotor figure of merit rule

- **Changed:** `figure_of_merit`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add propulsive efficiency rule

- **Changed:** `propulsive_efficiency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add general thrust equation rule

- **Changed:** `general_thrust`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add gas stove: time to heat water result

- **Changed:** `gas_stove_heating_time`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add situation: Gas stove, heating water

- **Changed:** `gas_stove_heating_water`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add gas stove object

- **Changed:** `gas_stove`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add reaction speed and temperature (Arrhenius) rule

- **Changed:** `reaction_rate_constant`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add simple ideal flame temperature rule

- **Changed:** `simple_flame_temperature`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add combustion efficiency rule

- **Changed:** `combustion_efficiency`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add heat from burning fuel rule

- **Changed:** `combustion_heat`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add air needed to burn a hydrocarbon rule

- **Changed:** `hydrocarbon_air_need`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add equivalence ratio rule

- **Changed:** `equivalence_ratio`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add air–fuel ratio rule

- **Changed:** `air_fuel_ratio`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Combustion, Propulsion and Biomechanics.

## 2026-12-01: Add Combustion, Propulsion and Biomechanics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Combustion, Propulsion and Biomechanics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add solar cell: longest useful wavelength result

- **Changed:** `solar_cell_longest_wavelength`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add situation: Silicon solar cell, in sunlight

- **Changed:** `solar_cell_in_sunlight`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add silicon solar cell object

- **Changed:** `solar_cell`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add built-in voltage of a p–n junction rule

- **Changed:** `built_in_voltage`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Hall voltage rule

- **Changed:** `hall_voltage`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add carriers in an n-type semiconductor rule

- **Changed:** `doped_carriers`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add carriers in an undoped semiconductor rule

- **Changed:** `intrinsic_concentration`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add electrons and holes in a semiconductor rule

- **Changed:** `mass_action`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Fermi energy of free electrons rule

- **Changed:** `fermi_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Drude conductivity rule

- **Changed:** `drude_conductivity`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Bragg's law rule

- **Changed:** `bragg_law`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add density of a cubic crystal rule

- **Changed:** `cubic_crystal_density`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add photon energy rule

- **Changed:** `photon_energy`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add paper clip: strain at the outside of the bend result

- **Changed:** `paper_clip_surface_strain`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add situation: Paper clip, being bent back and forth

- **Changed:** `paper_clip_bending`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add paper clip object

- **Changed:** `paper_clip`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add loaded shelf: sag at the middle result

- **Changed:** `loaded_shelf_sag`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add situation: Loaded shelf, carrying an even load

- **Changed:** `loaded_shelf_even_load`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add loaded shelf object

- **Changed:** `loaded_shelf`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Hall–Petch relation rule

- **Changed:** `hall_petch`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add power-law creep rule

- **Changed:** `power_law_creep`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Paris's law for crack growth rule

- **Changed:** `paris_crack_growth`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add fatigue life (Basquin) rule

- **Changed:** `basquin_fatigue`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Griffith's fracture stress rule

- **Changed:** `griffith_fracture`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add diffusion and temperature rule

- **Changed:** `diffusion_temperature`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Fick's second law rule

- **Changed:** `fick_second_law`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Fick's first law rule

- **Changed:** `fick_first_law`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add thermal stress in a fixed bar rule

- **Changed:** `thermal_stress`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add thermal expansion rule

- **Changed:** `linear_thermal_expansion`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add von Mises stress rule

- **Changed:** `von_mises_stress`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Euler buckling rule

- **Changed:** `euler_buckling`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add sag of a beam with an even load rule

- **Changed:** `beam_sag_uniform_load`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add sag of a beam with a central load rule

- **Changed:** `beam_sag_point_load`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add bending stress rule

- **Changed:** `bending_stress`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add bending strain rule

- **Changed:** `bending_strain`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add second moment of area of a rectangle rule

- **Changed:** `rectangle_second_moment`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add twisting a round shaft rule

- **Changed:** `shaft_torsion`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add stretch of a rod rule

- **Changed:** `rod_extension`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Hooke's law for shear rule

- **Changed:** `shear_modulus`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Poisson's ratio rule

- **Changed:** `poisson_ratio`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Hooke's law for materials rule

- **Changed:** `youngs_modulus`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add normal strain rule

- **Changed:** `normal_strain`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add normal stress rule

- **Changed:** `normal_stress`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Mechanics of Materials, Materials Physics and Solid-State Physics.

## 2026-12-01: Add Mechanics of Materials, Materials Physics and Solid-State Physics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Mechanics of Materials, Materials Physics and Solid-State Physics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add camera: distance from lens to sensor result

- **Changed:** `camera_image_distance`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add situation: Camera, focused on an object

- **Changed:** `camera_focused`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add camera object

- **Changed:** `camera`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add Malus's law rule

- **Changed:** `malus_law`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add Rayleigh's resolution limit rule

- **Changed:** `rayleigh_criterion`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add dark lines from a single slit rule

- **Changed:** `single_slit_minima`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add bright lines from a diffraction grating rule

- **Changed:** `diffraction_grating_maxima`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add bright lines from a double slit rule

- **Changed:** `double_slit_maxima`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add Lensmaker's equation rule

- **Changed:** `lensmaker_equation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add image magnification rule

- **Changed:** `image_magnification`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add curved mirror equation rule

- **Changed:** `mirror_equation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add thin lens equation rule

- **Changed:** `thin_lens_equation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add critical angle rule

- **Changed:** `critical_angle`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add Snell's law rule

- **Changed:** `snells_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add refractive index rule

- **Changed:** `refractive_index`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add law of reflection rule

- **Changed:** `law_of_reflection`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add loudspeaker: level change with distance result

- **Changed:** `loudspeaker_level_change`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add situation: Loudspeaker, playing in an open space

- **Changed:** `loudspeaker_open_space`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add loudspeaker object

- **Changed:** `loudspeaker`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add guitar string: lowest frequency result

- **Changed:** `guitar_string_frequency`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add situation: Guitar string, after being plucked

- **Changed:** `guitar_string_plucked`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add guitar string object

- **Changed:** `guitar_string`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add Sabine's reverberation formula rule

- **Changed:** `sabine_reverberation`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add sound absorption area rule

- **Changed:** `absorption_area`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add acoustic impedance rule

- **Changed:** `acoustic_impedance`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add Doppler effect for sound rule

- **Changed:** `doppler_shift`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add air column closed at one end rule

- **Changed:** `closed_pipe_frequency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add air column open at both ends rule

- **Changed:** `open_pipe_frequency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add sound intensity level rule

- **Changed:** `sound_level`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add sound spreading with distance rule

- **Changed:** `spherical_spreading`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add sound intensity rule

- **Changed:** `sound_intensity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add speed of sound in a gas rule

- **Changed:** `gas_sound_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add group velocity rule

- **Changed:** `group_velocity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add phase velocity rule

- **Changed:** `phase_velocity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add power of a wave on a string rule

- **Changed:** `string_wave_power`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add standing waves on a string rule

- **Changed:** `string_standing_wave`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add beats rule

- **Changed:** `beat_frequency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add interference of two equal waves rule

- **Changed:** `two_wave_interference`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add adding waves rule

- **Changed:** `wave_superposition`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add wave speed on a string rule

- **Changed:** `string_wave_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add wave equation rule

- **Changed:** `wave_equation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add wave speed, frequency and wavelength rule

- **Changed:** `wave_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Wave Physics, Acoustics and Optics.

## 2026-12-01: Add Wave Physics, Acoustics and Optics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Wave Physics, Acoustics and Optics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add swing: speed at the lowest point result

- **Changed:** `playground_swing_speed`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add situation: Playground swing, swinging freely

- **Changed:** `playground_swing_swinging`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add playground swing object

- **Changed:** `playground_swing`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add two equal masses joined by springs rule

- **Changed:** `coupled_oscillators`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add quality factor rule

- **Changed:** `quality_factor`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add forced vibration rule

- **Changed:** `forced_amplitude`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add critical damping rule

- **Changed:** `critical_damping`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add damped oscillation rule

- **Changed:** `damped_frequency`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add period of a simple pendulum (small swings) rule

- **Changed:** `pendulum_period`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add period of a mass on a spring rule

- **Changed:** `spring_oscillator_period`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add simple harmonic motion rule

- **Changed:** `simple_harmonic_motion`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add period and angular frequency rule

- **Changed:** `oscillation_period`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add car: total stopping distance result

- **Changed:** `car_stopping_distance`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add situation: Car, steady cornering

- **Changed:** `car_cornering`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add situation: Car, braking

- **Changed:** `car_braking`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add situation: Car, driving at a steady speed

- **Changed:** `car_steady_speed`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add car object

- **Changed:** `car`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add tyre slip while braking rule

- **Changed:** `tyre_slip`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add rollover limit on a flat turn rule

- **Changed:** `rollover_limit`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add banked turn without friction rule

- **Changed:** `banked_turn`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add flat-road cornering limit rule

- **Changed:** `cornering_limit`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add weight transfer while braking rule

- **Changed:** `weight_transfer`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add braking distance rule

- **Changed:** `braking_distance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add driving force from engine torque rule

- **Changed:** `wheel_drive_force`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add force needed at a steady speed rule

- **Changed:** `road_load`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add disc brake: braking torque result

- **Changed:** `disc_brake_torque`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add situation: Brake pad and disc, braking

- **Changed:** `disc_brake_braking`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add brake pad and disc object

- **Changed:** `disc_brake`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add lubrication film parameter rule

- **Changed:** `film_parameter`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add bearing friction (Petrov) rule

- **Changed:** `petrov_bearing_torque`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add sliding wear (Archard) rule

- **Changed:** `archard_wear`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add highest pressure in a round Hertz contact rule

- **Changed:** `hertz_peak_pressure`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add rope or belt around a drum rule

- **Changed:** `belt_friction`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add rolling resistance rule

- **Changed:** `rolling_resistance`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add ladder: friction needed result

- **Changed:** `ladder_friction`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add situation: Ladder against a wall, at rest

- **Changed:** `ladder_at_rest`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add ladder against a wall object

- **Changed:** `ladder`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add angle where an object tips rule

- **Changed:** `tipping_angle`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add two equal bars holding a load rule

- **Changed:** `truss_joint`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add evenly spread load rule

- **Changed:** `uniform_load`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add centre of gravity rule

- **Changed:** `center_of_gravity`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add ideal pulley system rule

- **Changed:** `ideal_pulley`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add ideal lever rule

- **Changed:** `lever`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add balanced torques rule

- **Changed:** `torque_equilibrium`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add balanced forces rule

- **Changed:** `force_equilibrium`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Statics, Tribology, Vehicle Dynamics and Vibrations.

## 2026-12-01: Add Statics, Tribology, Vehicle Dynamics and Vibrations rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Statics, Tribology, Vehicle Dynamics and Vibrations as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Update the motor pages with the new rules

- **Changed:** `motor`, `motor_with_propeller`, `README.md`
- **What:** Linked back-EMF, voltage balance and shaft torque to the motor. Removed the rules we've added from the missing lists, and listed the speed controller as missing. Explained how to use the full-power thrust result.
- **Why:** The motor pages and README were out of date.

## 2026-12-01: Add LED light: series resistor result

- **Changed:** `led_light_resistor`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add situation: Battery-powered LED light, on

- **Changed:** `led_light_on`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add battery-powered LED light object

- **Changed:** `led_light`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add motor with propeller: full-power thrust result

- **Changed:** `motor_with_propeller_full_power_thrust`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add motor: steady current result

- **Changed:** `motor_steady_current`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add situation: Motor, running at a steady speed

- **Changed:** `motor_running_steadily`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add DC motor voltage at steady current rule

- **Changed:** `motor_voltage_balance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add non-inverting op-amp rule

- **Changed:** `op_amp_gain`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add MOSFET current in saturation rule

- **Changed:** `mosfet_saturation`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add ideal diode equation rule

- **Changed:** `diode_equation`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add battery voltage under load rule

- **Changed:** `battery_terminal_voltage`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add RLC resonance rule

- **Changed:** `rlc_resonance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add AC impedance of a series RLC circuit rule

- **Changed:** `rlc_impedance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add RL circuit switching on rule

- **Changed:** `rl_current`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add RC circuit charging rule

- **Changed:** `rc_charging`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add voltage divider rule

- **Changed:** `voltage_divider`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add resistors in parallel rule

- **Changed:** `parallel_resistors`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add resistors in series rule

- **Changed:** `series_resistors`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add Kirchhoff's voltage law rule

- **Changed:** `kirchhoff_voltage_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add Kirchhoff's current law rule

- **Changed:** `kirchhoff_current_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add motor shaft torque rule

- **Changed:** `motor_shaft_torque`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add motor back-EMF rule

- **Changed:** `motor_back_emf`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add energy stored in an inductor rule

- **Changed:** `inductor_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add inductance rule

- **Changed:** `inductance`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add ideal transformer rule

- **Changed:** `transformer`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add Faraday's law for a coil rule

- **Changed:** `faraday_coil`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add magnetic flux rule

- **Changed:** `magnetic_flux`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add magnetic field around a long wire rule

- **Changed:** `wire_magnetic_field`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add Maxwell's equations (integral form) rule

- **Changed:** `maxwell_equations`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add magnetic force on a wire rule

- **Changed:** `magnetic_force_on_wire`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add size of the magnetic force on a charge rule

- **Changed:** `magnetic_force_on_charge`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add Lorentz force rule

- **Changed:** `lorentz_force`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add electric current rule

- **Changed:** `electric_current`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add energy stored in a capacitor rule

- **Changed:** `capacitor_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add parallel-plate capacitor rule

- **Changed:** `parallel_plate_capacitor`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add capacitance rule

- **Changed:** `capacitance`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add voltage in a uniform electric field rule

- **Changed:** `uniform_field_voltage`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add voltage rule

- **Changed:** `voltage`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add electric field of a point charge rule

- **Changed:** `point_charge_field`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add electric field rule

- **Changed:** `electric_field`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add Coulomb's law rule

- **Changed:** `coulombs_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Electromagnetism and Electronics.

## 2026-12-01: Add Electromagnetism and Electronics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Electromagnetism and Electronics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add cup of tea: cooling time result

- **Changed:** `cup_of_tea_cooling_time`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add situation: Cup of tea, cooling in a covered cup

- **Changed:** `cup_of_tea_cooling`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add cup of tea object

- **Changed:** `cup_of_tea`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add refrigerator: heat released to the room result

- **Changed:** `refrigerator_heat_to_room`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add situation: Refrigerator, running steadily

- **Changed:** `refrigerator_running`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add refrigerator object

- **Changed:** `refrigerator`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add heat exchanger rule

- **Changed:** `heat_exchanger_rate`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add log-mean temperature difference rule

- **Changed:** `log_mean_temperature`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add cooling over time rule

- **Changed:** `newton_cooling`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add Biot number rule

- **Changed:** `biot_number`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add net heat radiation to the surroundings rule

- **Changed:** `net_radiation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add Stefan–Boltzmann law rule

- **Changed:** `stefan_boltzmann_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add convection (Newton's law of cooling) rule

- **Changed:** `newton_convection`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add thermal resistances in series rule

- **Changed:** `series_thermal_resistance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add thermal resistance of a flat wall rule

- **Changed:** `wall_thermal_resistance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add thermal resistance rule

- **Changed:** `thermal_resistance`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add Fourier's law for a flat wall rule

- **Changed:** `fourier_conduction`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add Carnot limit for a refrigerator rule

- **Changed:** `refrigerator_limit`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add refrigerator performance (COP) rule

- **Changed:** `refrigerator_performance`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add refrigerator energy balance rule

- **Changed:** `refrigerator_balance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add Carnot limit on efficiency rule

- **Changed:** `carnot_limit`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add heat engine efficiency rule

- **Changed:** `engine_efficiency`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add heat engine energy balance rule

- **Changed:** `heat_engine_balance`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add second law of thermodynamics rule

- **Changed:** `second_law_thermodynamics`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add entropy change at constant temperature rule

- **Changed:** `entropy_change`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add ideal gas with no heat transfer rule

- **Changed:** `adiabatic_process`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add work by a gas at constant temperature rule

- **Changed:** `isothermal_work`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add work by a gas at constant pressure rule

- **Changed:** `constant_pressure_work`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add first law of thermodynamics rule

- **Changed:** `first_law_thermodynamics`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add latent heat rule

- **Changed:** `latent_heat`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add heat needed to change temperature rule

- **Changed:** `specific_heat`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add ideal gas law rule

- **Changed:** `ideal_gas_law`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add zeroth law of thermodynamics rule

- **Changed:** `zeroth_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add celsius to kelvin rule

- **Changed:** `celsius_to_kelvin`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Thermodynamics and Heat Transfer.

## 2026-12-01: Add Thermodynamics and Heat Transfer rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Thermodynamics and Heat Transfer as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add paper plane: steady glide distance result

- **Changed:** `paper_plane_glide_distance`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add situation: Paper plane, steady glide

- **Changed:** `paper_plane_gliding`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add paper plane object

- **Changed:** `paper_plane`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add water tank and tap: ideal flow rate result

- **Changed:** `water_tank_and_tap_flow_rate`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add situation: Water tank and tap, open, with friction ignored

- **Changed:** `water_tank_and_tap_flowing`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add water tank and tap object

- **Changed:** `water_tank_and_tap`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Mach number rule

- **Changed:** `mach_number`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add induced drag coefficient rule

- **Changed:** `induced_drag`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add stall speed in level flight rule

- **Changed:** `stall_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add terminal speed rule

- **Changed:** `terminal_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add steady glide rule

- **Changed:** `glide_ratio`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add lift-to-drag ratio rule

- **Changed:** `lift_to_drag_ratio`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add lift rule

- **Changed:** `lift_force`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add dynamic pressure rule

- **Changed:** `dynamic_pressure`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add pressure loss in a pipe (Darcy–Weisbach) rule

- **Changed:** `pipe_pressure_loss`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Poiseuille's law rule

- **Changed:** `poiseuille_flow`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Reynolds number for a pipe rule

- **Changed:** `reynolds_number`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Newton's law of viscosity rule

- **Changed:** `newton_viscosity`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Torricelli's law rule

- **Changed:** `torricelli_law`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Bernoulli's equation rule

- **Changed:** `bernoulli_equation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add continuity equation rule

- **Changed:** `continuity_equation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add volume flow rate rule

- **Changed:** `volume_flow_rate`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Archimedes' principle rule

- **Changed:** `buoyant_force`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add hydraulic press rule

- **Changed:** `hydraulic_press`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Pascal's principle rule

- **Changed:** `pascals_principle`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add pressure with depth rule

- **Changed:** `hydrostatic_pressure`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add pressure rule

- **Changed:** `fluid_pressure`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add density rule

- **Changed:** `mass_density`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Fluid Mechanics and Aerodynamics.

## 2026-12-01: Add Fluid Mechanics and Aerodynamics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Fluid Mechanics and Aerodynamics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add bicycle wheel: total rolling energy result

- **Changed:** `bicycle_wheel_rolling_energy`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add situation: Bicycle wheel, rolling at a steady speed

- **Changed:** `bicycle_wheel_rolling`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add bicycle wheel object

- **Changed:** `bicycle_wheel`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add ball: bounce height without air drag result

- **Changed:** `ball_bounce_height`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add situation: Ball, bouncing on a floor, with air drag ignored

- **Changed:** `ball_bouncing`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add rolling without slipping rule

- **Changed:** `rolling_without_slipping`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add conservation of angular momentum rule

- **Changed:** `angular_momentum_conservation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add angular momentum rule

- **Changed:** `angular_momentum`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add rotational power rule

- **Changed:** `rotational_power`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add rotational kinetic energy rule

- **Changed:** `rotational_kinetic_energy`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add parallel-axis theorem rule

- **Changed:** `parallel_axis_theorem`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add moment of inertia of a solid disk rule

- **Changed:** `disk_moment_of_inertia`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add moment of inertia rule

- **Changed:** `moment_of_inertia`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add torque rule

- **Changed:** `torque`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add speed of a point on a spinning object rule

- **Changed:** `tangential_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add spin with constant angular acceleration rule

- **Changed:** `constant_angular_acceleration`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add angular speed from turns per second rule

- **Changed:** `spin_rate`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add angular acceleration rule

- **Changed:** `angular_acceleration`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add angular velocity rule

- **Changed:** `angular_velocity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add centre of mass of two objects rule

- **Changed:** `center_of_mass`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add coefficient of restitution rule

- **Changed:** `coefficient_of_restitution`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add elastic collision along a line rule

- **Changed:** `elastic_collision`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add collision where objects stick together rule

- **Changed:** `inelastic_collision`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add conservation of momentum for two objects rule

- **Changed:** `momentum_conservation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add impulse–momentum theorem rule

- **Changed:** `impulse_momentum_theorem`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add impulse rule

- **Changed:** `impulse`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add momentum rule

- **Changed:** `linear_momentum`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add power from a moving force rule

- **Changed:** `mechanical_power`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add conservation of mechanical energy rule

- **Changed:** `mechanical_energy_conservation`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add work and potential energy rule

- **Changed:** `conservative_work`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add energy stored in a spring rule

- **Changed:** `spring_potential_energy`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add gravitational energy near the Earth's surface rule

- **Changed:** `gravitational_potential_energy`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add work–energy theorem rule

- **Changed:** `work_energy_theorem`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add kinetic energy rule

- **Changed:** `kinetic_energy`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add work rule

- **Changed:** `work`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add strength of gravity from a sphere rule

- **Changed:** `surface_gravity`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add Newton's law of gravitation rule

- **Changed:** `universal_gravitation`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Classical Mechanics and Rotational Dynamics.

## 2026-12-01: Add Classical Mechanics and Rotational Dynamics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Classical Mechanics and Rotational Dynamics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Add box on a ramp: acceleration while sliding down result

- **Changed:** `box_on_ramp_sliding_acceleration`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add situation: Box on a ramp, sliding down

- **Changed:** `box_on_ramp_sliding_down`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add situation: Box on a ramp, at rest

- **Changed:** `box_on_ramp_at_rest`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add box on a ramp object

- **Changed:** `box_on_ramp`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add ball: maximum height without air drag result

- **Changed:** `ball_maximum_height`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add situation: Ball, thrown, with air drag ignored

- **Changed:** `ball_thrown`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add ball object

- **Changed:** `ball`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add centripetal force rule

- **Changed:** `centripetal_force`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add Hooke's law for a spring rule

- **Changed:** `spring_force`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add angle where sliding starts rule

- **Changed:** `sliding_angle`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add kinetic friction rule

- **Changed:** `kinetic_friction`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add maximum static friction rule

- **Changed:** `static_friction_limit`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add normal force on a slope rule

- **Changed:** `slope_normal_force`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add weight on a slope rule

- **Changed:** `weight_on_slope`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add Newton's first law rule

- **Changed:** `newton_first_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add centripetal acceleration rule

- **Changed:** `centripetal_acceleration`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add projectile range on level ground rule

- **Changed:** `projectile_range`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add projectile motion without air drag rule

- **Changed:** `projectile_motion`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add relative velocity rule

- **Changed:** `relative_velocity`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add velocity and position with constant acceleration rule

- **Changed:** `constant_acceleration_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add position with constant acceleration rule

- **Changed:** `constant_acceleration_position`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add velocity with constant acceleration rule

- **Changed:** `constant_acceleration_velocity`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add instantaneous acceleration rule

- **Changed:** `instantaneous_acceleration`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add average acceleration rule

- **Changed:** `average_acceleration`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add instantaneous velocity rule

- **Changed:** `instantaneous_velocity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add average velocity rule

- **Changed:** `average_velocity`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add displacement rule

- **Changed:** `displacement`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for Kinematics and Dynamics.

## 2026-12-01: Add Kinematics and Dynamics rules to the checklists

- **Changed:** `physics/*/checklist.yaml`
- **What:** Listed the core rules for Kinematics and Dynamics as planned, under their main sectors.
- **Why:** So the list is clear before the rules are added.

## 2026-12-01: Update the README's example

- **Changed:** `README.md`
- **What:** Described the finished motor-with-propeller page.
- **Why:** Its situations and results are now in the library.

## 2026-12-01: Add motor with propeller: guide torque result

- **Changed:** `motor_with_propeller_guide_torque`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add motor with propeller: ideal hover power result

- **Changed:** `motor_with_propeller_hover_power`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add motor with propeller: maximum extra mass result

- **Changed:** `motor_with_propeller_maximum_extra_mass`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add motor with propeller: descent acceleration result

- **Changed:** `motor_with_propeller_descent_acceleration`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add motor with propeller: climb acceleration result

- **Changed:** `motor_with_propeller_climb_acceleration`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add motor with propeller: hover condition result

- **Changed:** `motor_with_propeller_hover_condition`
- **What:** Added this object result, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add situation: Motor with propeller, descending

- **Changed:** `motor_with_propeller_descending`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add situation: Motor with propeller, climbing

- **Changed:** `motor_with_propeller_climbing`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add situation: Motor with propeller, hovering near the ground

- **Changed:** `motor_with_propeller_hovering_near_ground`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add situation: Motor with propeller, hovering away from the ground

- **Changed:** `motor_with_propeller_hovering`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add situation: Motor with propeller, on the ground

- **Changed:** `motor_with_propeller_on_ground`
- **What:** Added what acts on the object in this situation, and the rules that apply.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add motor with propeller object

- **Changed:** `motor_with_propeller`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add propeller object

- **Changed:** `propeller`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add motor object

- **Changed:** `motor`
- **What:** Added its parts, properties, directions and signs, and links to rules.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add DC motor torque rule

- **Changed:** `dc_motor_torque`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add resistive heating rule

- **Changed:** `resistive_heating`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add electrical power rule

- **Changed:** `electrical_power`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add Ohm's law rule

- **Changed:** `ohms_law`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add rotor airflow on the body rule

- **Changed:** `airflow_on_body`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add air drag rule

- **Changed:** `air_drag`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add rotor ground effect (Cheeseman–Bennett) rule

- **Changed:** `ground_effect`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add propeller torque rule

- **Changed:** `propeller_torque`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add propeller thrust rule

- **Changed:** `propeller_thrust`
- **What:** Added this experimental formula, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add propeller disk area rule

- **Changed:** `propeller_disk_area`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add ideal hover power rule

- **Changed:** `ideal_hover_power`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add ideal hover air speed rule

- **Changed:** `hover_air_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add ideal hover thrust rule

- **Changed:** `hover_thrust`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add far wake speed in hover rule

- **Changed:** `far_wake_speed`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add ideal rotor power rule

- **Changed:** `rotor_disk_power`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add rotor energy balance rule

- **Changed:** `rotor_energy_balance`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add rotor momentum balance rule

- **Changed:** `rotor_momentum_balance`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add mass flow rate rule

- **Changed:** `mass_flow_rate`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add Newton's second law for rotation rule

- **Changed:** `rotational_second_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add ground support rule

- **Changed:** `ground_support`
- **What:** Added this derived formula, with an explanation, example, conditions, sources and a Lean proof. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add load factor (g-force) rule

- **Changed:** `load_factor`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add weight rule

- **Changed:** `weight`
- **What:** Added this definition, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add Newton's third law rule

- **Changed:** `newton_third_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Add Newton's second law rule

- **Changed:** `newton_second_law`
- **What:** Added this law, with an explanation, example, conditions, sources and a Lean formula. Both human reviews are pending.
- **Why:** Needed for the motor-with-propeller example.

## 2026-12-01: Update the README status

- **Changed:** `README.md`
- **What:** Pointed readers to the home and sector pages for progress, and explained the difference between human review and Lean status.
- **Why:** So the status stays accurate as rules are added.

## 2026-12-01: Add sector, field and home pages

- **Changed:** `home.md`, `fields/`, `physics/`, `objects/objects.md`, `README.md`
- **What:** Added the home page, 18 sector pages and 30 field pages. Updated the README with the library's status, structure and commands.
- **Why:** So people can browse the library before the rules are added.

## 2026-12-01: Add templates for new entries

- **Changed:** `templates/`
- **What:** Added starting files for rules, results, objects and situations.
- **Why:** So every entry follows the same format.

## 2026-12-01: Add a checklist for each sector

- **Changed:** `physics/*/checklist.yaml`
- **What:** Added 18 checklists. Three contain the 24 rules needed for the first example, the motor with propeller. The other 15 are empty and marked `not_agreed_yet`.
- **Why:** To show what's done and what's missing.

## 2026-12-01: Add shared Obsidian settings

- **Changed:** `.obsidian/app.json`, `.obsidian/graph.json`
- **What:** Set Obsidian to use relative Markdown links. The graph uses a different colour for objects, situations, results, rules, topics, sectors and fields.
- **Why:** So links also work on GitHub and the graph is easy to read.

## 2026-12-01: Keep personal Obsidian files out of Git

- **Changed:** `.gitignore`
- **What:** Git now ignores personal Obsidian files. Only `app.json` and `graph.json` are shared.
- **Why:** So one person's window layout doesn't end up in everyone's copy.

## 2026-12-01: Add proof checks

- **Changed:** `scripts/check_proofs.py`, `scripts/tests/test_check_proofs.py`
- **What:** Added a script that uses Lean to check that each proof proves the right statement, includes `assumptions_possible` and uses only standard axioms.
- **Why:** So an entry can't be called proved unless Lean agrees.

## 2026-12-01: Add the note generator

- **Changed:** `scripts/generate.py`, `scripts/tests/test_generate.py`
- **What:** Added a script that updates each note's tags, facts and links in both directions. Tests check that it never changes handwritten text.
- **Why:** So connections are written once, in YAML, and stay up to date.

## 2026-12-01: Add library checks

- **Changed:** `scripts/check.py`, `scripts/tests/`
- **What:** Added checks for files, ids, units, sources, Lean files, duplicate effects, loops, checklists and links. Tests break a small sample library in many ways to make sure the mistakes are caught.
- **Why:** To find mistakes before they're committed.

## 2026-12-01: Add the library loader

- **Changed:** `scripts/library.py`
- **What:** Added shared code that finds and reads rules, objects, results, checklists and Lean imports.
- **Why:** So every script reads the library in the same way.

## 2026-12-01: Add unit checks for formulas

- **Changed:** `scripts/units.py`, `scripts/tests/`
- **What:** Added a checker that makes sure both sides of a simple formula have the same SI units, with tests for correct, wrong and unsupported formulas.
- **Why:** To catch unit mistakes automatically.

## 2026-12-01: Set up Lean and both books

- **Changed:** `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`, `physics/physics.md`, `objects/objects.md`
- **What:** Set up Lean and Mathlib v4.36.0, and added a short introduction to each book. A temporary test with two formulas and a proof compiled successfully.
- **Why:** So formulas can be written and proved in Lean. Lean's build needs both book folders.

## 2026-12-01: Add approved sources

- **Changed:** `sources.yaml`
- **What:** Listed the websites that entries may cite.
- **Why:** So every formula can be traced to a trusted source.

## 2026-12-01: Add sectors, topics and fields

- **Changed:** `taxonomy.yaml`
- **What:** Listed the 18 sectors and their topics, the 30 everyday fields with their priorities, and the allowed kinds and statuses.
- **Why:** So every entry uses the same names, and checks can catch ones that aren't allowed.

## 2026-12-01: Keep AI agent instructions private

- **Changed:** `.gitignore`
- **What:** Git now ignores the local instruction files for AI agents.
- **Why:** To keep them out of the public repository.

## 2026-12-01: Describe the project in the README

- **Changed:** `README.md`
- **What:** Explained the two rule books, current status, planned features, project files and licences.
- **Why:** So visitors can see what Phybook is and that the library hasn't been built yet.

## 2026-12-01: Add the changelog

- **Changed:** `CHANGELOG.md`
- **What:** Started a changelog, including the two earlier changes below.
- **Why:** So anyone can see what changed and why without reading the Git history.

## 2026-12-01: Add licences and copyright notice

- **Changed:** `LICENSE`, `LICENSE-CONTENT`, `NOTICE`
- **What:** Code uses Apache-2.0, and everything else uses CC BY 4.0. `NOTICE` names Ash310u as the copyright holder.
- **Why:** To make it clear how others can use Phybook and who to credit.

## 2026-12-01: Add .gitignore

- **Changed:** `.gitignore`
- **What:** Git now ignores build output, Python and editor files, and the private plan.
- **Why:** To keep these files out of the public repository.
