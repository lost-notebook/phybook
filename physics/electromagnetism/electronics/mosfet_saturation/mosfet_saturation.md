---
tags: [rule, experimental]
---

# MOSFET current in saturation

<!-- BEGIN GENERATED: facts -->
**Experimental formula**

```text
i_D = K * (v_GS - V_T)**2 / 2
```

| Symbol | Meaning | Unit |
|---|---|---|
| `i_D` | current from drain to source | `A` |
| `K` | measured transistor constant | `A/V^2` |
| `v_GS` | voltage from gate to source | `V` |
| `V_T` | measured threshold voltage | `V` |

- **Conditions:** `K > 0`; `v_GS >= V_T`
- **Assumes:** n-channel MOSFET that is normally off; in saturation: v_GS ≥ V_T and v_DS ≥ v_GS − V_T; K and V_T match the transistor and its temperature; simple model, where v_DS doesn't change the current
- **Doesn't apply to:** a MOSFET used as a fully-on switch; cutoff, where v_GS is below V_T; very small modern transistors
- **Lean:** Stated, not proved ([Formula.lean](Formula.lean))
- **Units:** checked automatically
- **Human review:** physics pending, Lean meaning pending
<!-- END GENERATED: facts -->

## What it means

A MOSFET is a transistor whose **gate voltage controls its current**. In saturation, it acts like a source of nearly steady current. Here, `v_DS` is the voltage from drain to source.

MOSFET saturation isn't the same as saturation in another type of transistor, called a BJT.

## Worked example

A MOSFET has `K = 0.0020 A/V²` and `V_T = 1.0 V`. With `v_GS = 3.0 V` and `v_DS = 5.0 V`, it's in saturation because `5.0 ≥ 2.0`. Its current is `0.0020 × 2.0² / 2 = 0.0040 A` (made-up values).

## When it works

Check **both** voltage conditions first. When a MOSFET is used as a fully-on switch, it usually isn't in saturation, so this doesn't apply. Very small modern transistors need more detailed models.

## Common mistakes

- Using it without checking `v_DS`.
- Using it for a fully-on switch.
- Using a `K` from a source that doesn't include the ½ in its formula.

<!-- BEGIN GENERATED: links -->
## Connections

- **Topic:** [Electronics](../electronics.md)
- **Fields:** [Electronics](../../../../fields/field_electronics.md)

## Sources

- <https://ocw.mit.edu/courses/6-002-circuits-and-electronics-spring-2007/5d9288b54aceb1737d8f831d3c66739b_6002_l9.pdf>: The saturation region of a MOSFET and the conditions for using this model
<!-- END GENERATED: links -->
