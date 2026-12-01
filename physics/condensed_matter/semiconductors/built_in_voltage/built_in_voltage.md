---
tags: [rule, derived]
---

# Built-in voltage of a p–n junction

<!-- BEGIN GENERATED: facts -->
**Derived formula**

```text
V_bi = (k_B * T / q) * log(N_A * N_D / n_i**2)
```

| Symbol | Meaning | Unit |
|---|---|---|
| `V_bi` | built-in voltage | `V` |
| `k_B` | Boltzmann constant | `J/K` |
| `T` | absolute temperature | `K` |
| `q` | size of an electron's charge | `C` |
| `N_A` | acceptor atoms on the p side | `1/m^3` |
| `N_D` | donor atoms on the n side | `1/m^3` |
| `n_i` | undoped carrier concentration | `1/m^3` |

- **Conditions:** `k_B > 0`; `T > 0`; `q > 0`; `N_A > 0`; `N_D > 0`; `n_i > 0`
- **Assumes:** thermal equilibrium with no applied voltage; all dopants are ionised, with much more doping than n_i; doping isn't extremely heavy; same semiconductor and temperature throughout
- **Doesn't apply to:** junctions with a voltage or light applied; very heavy doping
- **Lean:** Proved from its stated assumptions ([Formula.lean](Formula.lean), [Proof.lean](Proof.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

Where p-type and n-type material meet, electrons and holes spread across the boundary. The charged atoms they leave behind create a built-in voltage. Here, `log` means the **natural logarithm** (ln).

Lean uses the link between electrons on the two sides, `n_n = n_p e^(qV_bi/(k_B T))`, where `n_n = N_D` and `n_p = n_i²/N_A`.

## Worked example

At 300 K, `k_B T/q ≈ 0.0259 V`. With both dopings at 10²² per m³ and `n_i = 10¹⁶` per m³, `V_bi = 0.0259 × ln(10¹²) ≈ 0.72 V` (made-up values).

## When it works

Use it when no voltage, light or temperature difference is applied. You can't power something with this voltage. In equilibrium, the voltages where metal contacts meet the semiconductor cancel it around a closed circuit.

## Common mistakes

- Expecting to use it like a battery.
- Mixing concentrations per cm³ and per m³.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Semiconductors](../semiconductors.md)
- **Fields:** [Solid-State Physics](../../../../fields/field_solid_state_physics.md), [Electronics](../../../../fields/field_electronics.md)
- **Related:** [Ideal diode equation](../../../electromagnetism/electronics/diode_equation/diode_equation.md), [Carriers in an n-type semiconductor](../doped_carriers/doped_carriers.md)
- **Situations:** [Silicon solar cell: In sunlight](../../../../objects/solar_cell/situations/solar_cell_in_sunlight.md)
- **Objects:** [Silicon solar cell](../../../../objects/solar_cell/solar_cell.md)

## Sources

- <https://web.mit.edu/6.012/www/SP07-L14.pdf>: Carrier concentrations in p–n junctions
- <https://openstax.org/books/university-physics-volume-3/pages/9-7-semiconductor-devices>: The p–n junction and its internal voltage
<!-- END GENERATED: links -->
