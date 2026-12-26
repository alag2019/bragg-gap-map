# Gap map and electro-optic tuning of Bragg stacks

Map the stop bands of a two-layer stack versus layer thickness and find how an electric field shifts them.

![Output of the example](example.png)

## Background

The stop bands of a two-layer crystal depend on the index contrast and the filling. If one layer is electro-optic, like lithium niobate, a voltage changes its index by the Pockels effect and moves the band edges, which makes a tunable filter.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

The example draws the gap map of a GaAs-like / lithium-niobate stack and the relative width change with field.

## Files

| File | Content |
|---|---|
| `bragg_gaps.m` | Band gaps of a two-layer periodic stack at normal incidence. |
| `example.png` | figure made by the example |
| `pockels_index.m` | Index of an electro-optic crystal: n0 - n0^3*r*E/2 (r m/V, E V/m). |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
g = bragg_gaps(n1,n2,fill,fmax,ngap)
  BRAGG_GAPS  Band gaps of a two-layer periodic stack at normal incidence.
     n1 index of the layer of width fill*a, n2 index of the rest
     g rows: [order m, lower edge, upper edge, width/midgap], frequencies a/lambda
     Edges are the roots of the exact Bloch relation cos(K*a) = +-1.

n = pockels_index(n0,r,E)
  POCKELS_INDEX  Index of an electro-optic crystal: n0 - n0^3*r*E/2 (r m/V, E V/m).
```

## Checks

Textbook quarter-wave gap; closing of even gaps; fine scan of the Bloch relation; no gap without contrast; Pockels formula.

## Limits

Normal incidence, infinite stack, no loss or electrostatic field calculation. The largest fields in the example exceed what real crystals withstand; they show the trend.

## Origin

- Author: G. Alagappan
- Original codes: 2004-10-11
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2004-10-11; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- G. Alagappan, X. W. Sun, P. Shum, M. B. Yu, and M. T. Doan, "One-Dimensional Anisotropic Photonic Crystal with Tunable Band Gap", J. Opt. Soc. Am. B 23, 159 (2006). https://doi.org/10.1364/JOSAB.23.000159

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
