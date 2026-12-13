# FPFS-FMEA
Fuzzy Parameterized Fuzzy Soft Matrices-Based Failure Mode and Effects Analysis

Citation: B. O. Ceylan, S. Memiş, 2025. Fuzzy parameterized fuzzy soft matrices-based failure mode and effects analysis (FPFS-FMEA) with ship lubricating oil system risk assessment, Ocean Engineering, 342, 123049.
doi: https://doi.org/10.1016/j.oceaneng.2025.123049

FPFS-FMEA ranks failure modes from the occurrence (O), severity (S) and detection (D) scores given by several experts. The scores and the experience of the experts are combined in a fuzzy parameterized fuzzy soft matrix (*fpfs*-matrix), so that the opinion of a more experienced expert has a greater effect on the ranking.

## Files

| File | Content |
|---|---|
| `FPFSFMEA.m` | FPFS-FMEA (Algorithm 1 of the paper) |
| `Demo_LubricatingOilSystem.m` | RPN-FMEA and FPFS-FMEA results of the paper (Tables 4 and 5) |
| `LO_data.mat` | `OSD`: scores of 18 failure modes by 5 experts (18 x 15), `B`: experience of the experts (1 x 5) |
| `OSD_ratings.csv` | The scores in plain text (Table 3 of the paper) |
| `expert_experience.csv` | Ship and academic experience of the experts in years (Table 1 of the paper) |

## Usage

```matlab
% A: m x 3n matrix of the scores, columns O1 S1 D1 ... On Sn Dn
% B: 1 x n experience matrix of the n experts (ones(1,n) for equal weights)
[S,RDM,HRM]=FPFSFMEA(A,B);
% S  : risk scores
% RDM: risk decision matrix (scores divided by the highest score)
% HRM: failure mode(s) with the highest risk
```

Run `Demo_LubricatingOilSystem` for the case study. No toolbox is required.

## Results of the case study

The five highest risks by FPFS-FMEA with fuzzy weights:

| Rank | Code | Failure mode | Risk decision value |
|---|---|---|---|
| 1 | LO-11 | Temperature sensor and transmitter failure | 1.0000 |
| 2 | LO-12 | System valve failure | 0.9989 |
| 3 | LO-14 | Oil mist detector failure | 0.9723 |
| 4 | LO-05 | Cooler, low capacity | 0.9333 |
| 5 | LO-13 | Viscosity, water content or wear values, failure | 0.9233 |

## BibTeX

```bibtex
@article{ceylan2025fuzzy,
  title={Fuzzy parameterized fuzzy soft matrices-based failure mode and effects analysis (FPFS-FMEA) with ship lubricating oil system risk assessment},
  author={Ceylan, Bulut Ozan and Memi{\c{s}}, Samet},
  journal={Ocean Engineering},
  volume={342},
  pages={123049},
  year={2025},
  publisher={Elsevier},
  doi={10.1016/j.oceaneng.2025.123049}
}
```

## License

Code: MIT License (see `LICENSE`). Data files (`LO_data.mat`, `OSD_ratings.csv`, `expert_experience.csv`): CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); please cite the article above when using them.
