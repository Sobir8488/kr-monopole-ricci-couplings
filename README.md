# Code and data: Ricci couplings and the solid angle of self-gravitating Kalb–Ramond monopoles

Sobir Turaev, Sarvar Aliyev, Davronbek Mirzaqulov, Qudratillo Yuldoshev, Asilbek Jurakobilov

Version 1.0.0

This deposit contains the programs, interval certificates and numerical data behind the article *Ricci couplings and the solid angle of self-gravitating Kalb–Ramond monopoles: computer-assisted existence, light deflection and radial stability*. Section, equation, table and figure numbers below refer to that article.

## Contents

The article studies static, spherically symmetric magnetic monopoles of a rank-two antisymmetric (Kalb–Ramond) field whose two-form couples to the Ricci tensor (strength ξ₂) and to the Ricci scalar (strength χ). The deposit supports the following results.

| Result | Status | Where |
|---|---|---|
| Reduction of the covariant action to the radial system (Prop. 1) | exact, symbolic | `symbolic/` |
| Closed-form far field and solid angle (Prop. 2, Eq. (10)) | exact, symbolic | `farfield/`, `symbolic/` |
| Closed-form exterior jet (Lemma 2) | exact, symbolic | `jet/` |
| Branch χ ∈ [0, 1] at ξ₂ = 1, U = 1/20 (Theorem 1) and its geometry (Theorem 4) | computer-assisted proof | `archives/`, `exterior_recheck/`, `geometry/`, `data/` |
| Location of the minimum of the centre amplitude (Eq. (25)) | computer-assisted proof | `archives/`, `data/` |
| Six solutions at isolated parameter values (Theorems 2 and 5) | computer-assisted proof | `points/` |
| Branch ξ₂ ∈ [0, 3] at χ = 0, U = 1/20 (Theorem 3) | computer-assisted proof | `xi2_branch/` |
| Second variation and the minimum (Appendix C) | computer-assisted bounds | `second_variation/`, `archives/` |
| Weak-field law (Eq. (29)) | symbolic and numerical | `weakfield/` |
| Light deflection (Eq. (42)) | exact for the far-field metric; numerical check | `stability/` |
| Radial stability (Eqs. (45)–(46), Table VII) | exact reduction; numerical spectra | `stability/` |
| Continuation in U and ξ₂, far-field fits, light-ring census (Sec. IX) | numerical | `numerics/` |
| Figures 1–11 | drawn from the deposited data | `figures/`, `stability/` |

## Requirements

- Python 3.10 or later with `sympy`, `numpy`, `scipy` and `matplotlib` (`requirements.txt` lists the versions used for the reference runs: Python 3.13, NumPy 2.5.3, SciPy 1.18.1, SymPy 1.14.0, Matplotlib 3.11.2, mpmath 1.3.0).
- A C++17 compiler with IEEE binary64 arithmetic (reference: g++ 13.3 on Linux x86-64). The interval programs are compiled with `-fno-fast-math` and without fused multiply–add, and round every operation outward.
- `unzip` and a POSIX shell for `prepare_archives.sh`.

The exact checks in `archives/`, `exterior_recheck/`, `geometry/` and `second_variation/` use only the Python standard library (`fractions` and integer dyadic interval arithmetic).

## Quick check (about 3 minutes)

```bash
python3 -m pip install -r requirements.txt
./run_quick_checks.sh
```

The script checks the SHA-256 of all files of the deposit and of the original archives, unpacks the archives, and runs the checks that need no long computation: the Appendix C bounds, the interior geometry of the χ branch, the summary of the ξ₂ branch, and the symbolic rebuild of the inputs of the point certificates. The rebuilt outputs agree byte for byte with the stored ones. The reference output is in `logs/quick_checks.log`.

## Full replication

Run from the top folder, in this order. Times are for a two-core Linux machine.

```bash
./prepare_archives.sh                                    # unpack archives/ into archives/extracted
python3 archives/verify_archives.py                     # 12 archives, 410 manifest entries
(cd symbolic && ./run_all.sh)                           # 30-60 min; writes pickles and ../numerics/rhs_gen.py
(cd jet && cp ../symbolic/system.pkl . && ./run_all.sh)
(cd exterior_recheck && python3 GREEN_K6FREE.py root out_green && python3 RESIDUAL_K6FREE.py root out_res && python3 GREEN_K6FREE_GEOM.py root out_geom)
(cd geometry && python3 interior_geom.py)
(cd second_variation && python3 -I check_second_variation.py)
(cd numerics && python3 nodes_xcheck.py 0 129 && python3 uscan.py && python3 uscan_obs.py)
(cd farfield && cp ../symbolic/L4.pkl . && python3 xi2_system.py && python3 xi2_far.py && python3 slow_mode_sym.py && python3 slow_exp_num.py)
(cd weakfield && cp ../farfield/xi2_system.pkl ../numerics/shoot.py ../numerics/rhs_gen.py . && python3 weakfield_sym.py && python3 weakfield_num.py && python3 smallU.py)
(cd numerics && mkdir -p data && cp ../farfield/rhs_xi2.py ../farfield/xi2_far.pkl . && python3 rootcount.py && python3 run_bvp_scans.py && python3 run_tailfit.py)
(cd points && python3 -I regress_inputs.py && python3 -I replay_points.py)               # 4 min + 25 min; needs g++
(cd points && python3 -I -c "import atlas2; atlas2.run('P1', verbose=True)")           # 1 min; overwrites P1/CERT2_R10.json etc. (run in a copy to compare)
(cd points && python3 -I -c "import atlas2; atlas2.run('C1', verbose=True)")           # 20 min
(cd xi2_branch && python3 -I run_branch.py bitident && python3 -I run_branch.py family && python3 -I run_branch.py summary && python3 -I run_branch.py slabs)   # 'slabs 0 1 ... 31' replays all 32 (80 min)
(cd stability && python3 -I deriv.py && python3 -I pert.py && python3 -I master_num.py)  # 2 min
(cd stability && python3 -I run_stability.py checks && python3 -I run_stability.py points && python3 -I run_stability.py lensing)   # 4 min
(cd stability && python3 -I run_stability.py scan && python3 -I make_figure06.py)        # 10 min
(cd figures && mkdir -p out && python3 make_figures.py && python3 make_figures_05_07_08_09.py && python3 make_figure03.py)
```

The logs of the reference runs are in `logs/`.

## Layout

| Folder | Content | Article |
|---|---|---|
| `archives/` | The twelve original archives of the interval computations for the χ branch and Appendix C, unchanged, with an index (`README.md`, `ARCHIVES.json`) and an integrity check (`verify_archives.py`). | Lemmas 1 and 3, Theorems 1 and 4, Eq. (25), App. C |
| `symbolic/` | Reduction of the covariant action on the static ansatz: the identity L_f = L₄ + (ψ r² N′/A)′, the Noether identity, consistency of a vanishing electric part, the lapse constraint, centre coefficients, asymptotic constants q, d, p₁, the minimal-model far field and action limits. Checks that the regular-centre chart (`data/REGULAR_FIELD.json`) and the exterior normal form (`data/ID_TWO_BLOCK_NORMAL_FORM.csv`, `data/ID_FROZEN_SOURCE.json`) coincide exactly with the derived equations, and that the covariant equations reduce to the Euler–Lagrange equations. | Prop. 1, Sec. III, App. A, App. B |
| `jet/` | Closed-form exterior jet p₁…p₄, f₁…f₃ as rational functions of χ; exact vanishing of the normal-form residual through t³; 2880 containment checks against an independent interval reconstruction; enclosures on the 64 exterior boxes. | Lemma 2, App. B |
| `exterior_recheck/` | Recomputation of all jet-dependent exterior bounds (9216 local, 1152 matrix and 384 source entries; 64 base-defect checks) from the closed-form jet in 2⁻¹⁴⁴ dyadic interval arithmetic, and comparison with the archived certificates. `GREEN_K6FREE_GEOM.py` also bounds F and the lapse exponent ℓ for r ≥ 60. | Lemma 3, Theorem 4 |
| `geometry/` | Exact rational interval bounds on F and ℓ over all interior state tubes of the 128 slabs. | Theorem 4 |
| `second_variation/` | Exact check of the Appendix C statements: hulls of Table VIII, curvature at stationary points, status of the 36 subboxes, exterior Hessian, adjoint transport. Data are byte copies of archived files (`data/PROVENANCE.csv`). | App. C, Table VIII, Figs. 10–11 |
| `farfield/` | General-ξ₂ radial system (identical to the certified system at ξ₂ = 1); closed-form q, d and π₁ for all (ξ₂, χ, U); exact slow-mode exponent c = 1 + d and slow-mode ratio; numerical Jacobian check of c. | Prop. 2, Eq. (10), Sec. III B |
| `weakfield/` | Expansion of the reduced equations in U about the flat-space monopole; zeroth-order slope; O(U²) coefficient A(χ, ξ₂) on a 5×5 grid and its exact quadratic fit; small-U shooting check. | Sec. VI, Eq. (29), Fig. 5 |
| `numerics/` | Independent floating-point shooting (DOP853, rtol 10⁻¹³): 129 node values against the certified enclosures; 400-point shooting scan for the root count; boundary-value solutions (`bvp_far.py`) for the far field over U and ξ₂ and for the light-ring census; continuation in U. | Sec. IV, Sec. IX |
| `points/` | Certificates at isolated points. Symbolic generator of all inputs for rational (U, ξ₂, χ) (`gen.py`, `build_point.py`); interval interior transport affine in b₀ (`interior.cpp`, `interior_driver.py`); exterior fixed point in exact dyadic arithmetic with spacing 2⁻⁶⁴⁰ and weight (r/R_m)^p (`ext_cert.py`); matching (`match.py`); uniqueness from a lower bound on the difference quotient of the matching function (`uniq.py`); bounds on F and ℓ over the half-line (`geom.py`); light-ring count (`lr.py`); driver `point_cert.py`; parameters `atlas.py`. Change of chart at large radius (`two_stage.py`, parameters in `atlas2.py`). Records for P1 = (3/10, 1, 0), Z2 = (3/10, 2, 0), X3 = (3/10, 3, 0), C1 = (3/10, 1, 1), P2 = (1/20, 0, 0), L8 = (4/5, 1, 0) and the branch point A = (1/20, 1, 0): `point.json`, `CERT*.json`, `GEOMETRY*.json`, `LIGHTRING_R4.json` (L8), `COREWELL_R24.json` (C1), interior tubes and tangents. `regress_inputs.py` rebuilds every input and compares it with the stored chart and closed-form jet; `replay_points.py` recomputes the certificates. | Sec. IV D, Theorems 2 and 5, Tables III–IV, Eqs. (19)–(21), (48) |
| `xi2_branch/` | Branch in the Ricci-tensor coupling at U = 1/20, χ = 0, ξ₂ ∈ [0, 3]. `fam.py` builds the exact family input with ξ₂ symbolic (`FAM/family.json`); `interior_lam.cpp` and `fam_driver.py`: interval transport with two affine symbols (b₀ and ξ₂); `fam_cert.py`: matching, exterior fixed point with slab-enclosed coefficients, slope bound and geometry per slab; `fam_run.py`, `fam_summary.py`: 32 slabs, joins, Table V and the slow amplitude α* per slab; `fam_bvp.py`: boundary-value predictors for the moving brackets (not rigorous). Records in `FAM/slab00`…`slab31/`, `FAM/BRANCH_SUMMARY.json`, `FAM/ALPHA_STAR.json`, `FAM/BVP_NODES.json`; `bitident_A/` is the reference for the reduction to one symbol. Runner: `run_branch.py`. | Sec. IV E, Theorem 3, Table V, Eqs. (22)–(23), Fig. 3 |
| `stability/` | Light deflection and radial stability. `deriv.py`: reduction for the time-dependent metric with shift S; `pert.py`: linearisation about the static background; `master_num.py`: elimination of the metric perturbations, giving the master equation; `stabnum.py`: coefficients, Hamiltonian-constraint check, static zero-mode test, finite-volume spectrum and Prüfer shooting; `scan_pr.py`: scan over U, χ and ξ₂ (54 solutions); `lensing.py`: far-field deflection, ξ₂* and null geodesics on boundary-value solutions; `make_figure06.py`: Fig. 6. Reference results: `POINTS_REFERENCE.json`, `PRUFER_POINTS.json`, `SPECTRA_POINTS.json`, `SPECTRA_SCAN.json`, `SPECTRA_SCAN_PRUFER.json`, `LENSING_CHECK.json`. Runner: `run_stability.py`. | Sec. VIII, Eqs. (42)–(46), Table VII, Fig. 6 |
| `figures/` | Scripts that draw the figures from the deposited data (see the table below). | Figs. 1–11 |
| `data/` | Exact tables from the χ-branch certificates (node intervals, witness, minimum localization, selected branches, regular-field and normal-form coefficients, three interior tubes). Origin of each file: `data/PROVENANCE.csv`. | Theorem 1, Eq. (25) |
| `logs/` | Output of the reference runs. | — |

### Figures

| Article | Script | Output |
|---|---|---|
| Figs. 1, 2, 4, 10, 11 | `figures/make_figures.py` | `figures/out/figure01_chi_branch.pdf`, `figure02_interior_enclosures.pdf`, `figure04_matching.pdf`, `figure10_stationary_points.pdf`, `figure11_subbox_status.pdf` |
| Fig. 3 | `figures/make_figure03.py` | `figures/out/figure03_xi2_branch.pdf` |
| Figs. 5, 7, 8, 9 | `figures/make_figures_05_07_08_09.py` | `figures/out/figure05_weak_field.pdf`, `figure07_u_continuation.pdf`, `figure08_xi2_dependence.pdf`, `figure09_light_rings.pdf` |
| Fig. 6 | `stability/make_figure06.py` | `stability/figure06_stability_lensing.pdf` |

## Expected results

- `archives/verify_archives.py`: every archive hash and all 410 manifest entries `ok`, `failures: 0`.
- `symbolic/`: each intended identity prints `True` or residual `0`. Some scripts test alternative scalings or sign conventions alongside, and those print `False` by design (see the header of `logs/symbolic_run.log`). The asymptotic solve returns q = (2k+1)/(2k+2) and d = 1/k with k = χ + 1/(2U²); the minimal model returns q_min = 1/(1+2U²) and d_min = 2U².
- `jet/`: `M13C containment checks: 2880 failures: 0`; residual coefficients `[True, True, True, True]` for both fields.
- `exterior_recheck/`: 128/128 PASS; G 9216/9216, M 1152/1152, sources 384/384; contraction ≤ 0.90008 (base) and ≤ 0.80911 (two-amplitude). Residual: 64/64 PASS, 192/192 entries dominated. Exterior bounds 0.8767 < F < 1.1176 and ℓ ≤ 0.0758.
- `geometry/`: interior 0.99599 < F < 1 and ℓ ≤ 0.004746.
- `second_variation/`: every line `True`, then `ALL APPENDIX C CHECKS PASS`; the hulls of Table VIII; maximal Peano–Baker norm q = 0.567074.
- `numerics/`: 129/129 node values inside their certified enclosures; the outcome of shooting switches once in each root-count scan; boundary-value far-field fits and light-ring census as listed in `numerics/BVP_SUMMARY.txt`.
- `farfield/`: q = (1+2χU²+ξ₂U²)/(1+2χU²+2U²), d = 2U²/(1+2χU²); `slow_mode_sym.py` prints c = (1+2χU²+2U²)/(1+2χU²), `c - (1+d) = [0]` and β/a = −1/(2U(1+2χU²)).
- `weakfield/`: c = 1.0120854642371…; coefficients of A(χ, ξ₂) 0.801892, −1.287323, −0.028354, 4.219250, 0.822302, −0.292057 with maximal fit residual about 2×10⁻¹³.
- `points/`: `regress_inputs.py` prints `identical to stored point.json: True` for all six one-stage points, zero differences for the chart at χ = 0, `True` for the seven jet coefficients, `True` for chart, jet and the absent slow–slow term at χ = ½ and 1, then `ALL INPUT REGRESSIONS PASS`. `replay_points.py` prints existence and uniqueness `True` for every point (and `light ring True` for L8) with no differing field, then `REPLAY PASS`. Brackets (Tables III–IV): P1 [0.095175708, 0.095195709]; Z2 (q = 1) [0.0880404099, 0.0880416100]; X3 (q = 127/118) [0.07985634914, 0.07985644915]; P2 [0.00253528529, 0.00253531930]; L8 [0.919402632, 0.919412633] with exactly one stable light ring at r ∈ (1.4331, 1.4397); b₀*(ξ₂=0) − b₀*(ξ₂=1) ∈ [2.0065, 2.0738]×10⁻⁶ at U = 1/20, χ = 0.
- `points/` (two stages): P1 existence and uniqueness `True`, min F ≥ 0.90149, max ℓ ≤ 0.2048. C1: J = [0.12770514, 0.12770518], exterior θ = 0.6505, M(left) ∈ [−0.1080, −0.0757], M(right) ∈ [0.0828, 0.1152], slope ≥ 3.548×10⁵, boxes `True` (need 0.01942 ≤ α_max 0.02471), 0.88789 ≤ F ≤ 1, max ℓ ≤ 0.1797; core well: F < q = 127/136 on all 15 931 chart tubes with 453/256 ≤ x ≤ 64 and all 1 662 second-stage steps with 8 ≤ r ≤ 14.4922, smallest upper bound of F 0.89819 at r ≈ 3.26.
- `xi2_branch/`: `bitident` prints `bit-identical` for left, right and whole and `BITIDENT PASS`; `family` prints `True`; `summary` prints all slabs ok, 31 exact joins, max M(left) −0.1264, min M(right) 0.0998, slope ≥ 3.059×10⁶, θ ≤ 0.5466, U_α,0 ≤ 0.0048, 0.99420 ≤ F ≤ 1.00317, ℓ ≤ 0.00598, α* ∈ [5.73, 7.61]×10⁻⁴ positive on all slabs; `slabs` prints `differing fields: none` per slab and `SLAB REPLAY PASS`. b₀*(0) − b₀*(3) ∈ [1.6946, 1.7146]×10⁻⁵.
- `stability/`: `deriv.py` and `pert.py` print `background E_N = 0: True` (also E_A, E_P); `master_num.py` prints `True` for the vanishing of the n coefficient in E_A, E_P, E_N and for `a0 depends on q0, q1 only`. `checks` prints zero relative coefficients of p‴, p⁗ and p⁽⁵⁾, ω² only in the W p term (≤ 3×10⁻¹⁵) and Hamiltonian-constraint residuals ≤ 10⁻¹³. `points` prints, for the eight points of Table VII, ω₀² (Prüfer) 0.017403, 0.016767, 0.017414, 0.017404, 0.756403, 0.750777, 0.742621, 0.344246, the finite-volume value within 0.3 %, `negative modes 0`, and static residuals of 2–9×10⁻⁹ (finite-difference noise; the last digit can differ between machines). `lensing` prints relative differences 3×10⁻⁴–4.2×10⁻³ between the far-field law and the extrapolated null-geodesic deflection in all seven cases and ξ₂* = 6.0504, 6.0501, 8.3879, 7.9296. `scan` writes `SCAN_REPLAY.json`: no negative mode in any of the 54 solutions and ω₀²/U² ≥ 3.5 (3.524 in the reference run), within 10⁻⁹ of `SPECTRA_SCAN_PRUFER.json`.

## Notes

**Interval arithmetic.** The binary64 interior programs round every operation outward; their inputs are rounded outward by the drivers, and bracket ends are exact binary64 numbers. All exterior, matching, uniqueness and geometry arithmetic is exact rational or dyadic.

**Matching radii and steps.** P1 R_m = 10, Z2 12, X3 16, L8 4, P2 and A 60, C1 24. The jet defect at R_m decays like e^{−μR_m} and the slow amplitude like R_m^{−c}, while the interior enclosure widens with R_m; the step cap (`atlas.py`) is refined where needed (Δx ≤ 1/16 for Z2 and X3; 2⁻¹² for L8). At L8, c = 2.28 > 2 and the exterior weight exponent is p = 3.

**Change of chart (C1).** At (3/10, 1, 1) the exterior fixed point closes only for R_m ≳ 20, while a denominator of the centre-adapted chart changes sign near r ≈ 11 at the reachable interior widths. `two_stage.py` therefore switches at r_s = 8 to the exterior variables (z, v, y) and integrates in r with the rational field z′ = v, v′ = p₂ − 2U, y′ = f₁; the affine forms and the tangent are mapped exactly. The step caps Δx ≤ 2⁻⁸ (chart) and Δr ≤ 2⁻⁸ (second stage) are needed because the second stage amplifies the first-stage remainder by about e^{μ(R_m − r_s)}. The boundary-value amplitude of C1 with inner boundary r₀ = 10⁻³ is 0.12770512, outside J; with r₀ = 3×10⁻⁴ and 10⁻⁴ it is 0.127705156 and 0.127705159, inside J. The shift is the O(r₀²) error of the leading-order centre data.

**ξ₂ branch.** On a slab [m − r, m + r] every interior quantity is c + d ε_b + g ε_λ + e with ξ₂ = m + r ε_λ; `interior_lam.cpp` reduces bit for bit to `interior.cpp` when g = 0 (`run_branch.py bitident`). The family data are exact: q = 200/201 + ξ₂/402, c = 201/200, h = 10, μ² = 201/[25(ξ₂+400)], jet polynomials in ξ₂ of degree ≤ 11. In the matching map q, 1/μ and the jet are expanded to first order in ε_λ with a rigorous bound on the second-order remainder; in the exterior every coefficient of the modal remainders is enclosed over the slab by its exact centred Taylor expansion. The moving brackets are J_k(ξ₂) = p_k(ξ₂) ± 5×10⁻⁸, with p_k the linear interpolant of the boundary-value amplitudes at the slab ends; adjacent brackets coincide at every node. `points/POINTS_SUMMARY.json` collects the numbers of Table III, the independent boundary-value amplitudes and the weak-field comparison.

**Stability.** The reduction is exact and symbolic; the spectra are floating-point. Prüfer shooting (zero count of the regular solution at ω = 0, then bisection in ω²) is the reference; the finite-volume eigenvalues are a cross-check and lose accuracy at small U because of the small cells near the centre. ω is measured in the proper time of the centre (N(0) = 1). Dirichlet conditions are imposed at r = 10⁻³ and r_max = min(0.9R, 40/μ + 40); enlarging r_max by half changes the Prüfer values by at most 5×10⁻⁹. The pickles `L_td.pkl`, `EL_td.pkl`, `lins.pkl` and `master_expr.pkl` are regenerated by the first stability command and are not included, because they depend on the SymPy version.

**Non-rigorous numerics.** `numerics/run_bvp_scans.py` is the reference for every far-field value and light-ring count in Sec. IX. Each case is a boundary-value problem (`scipy.integrate.solve_bvp`, tolerance 10⁻⁹) on [10⁻³, R], R = max(400, 60/U), with the growing mode suppressed at R by a Robin condition. Plain shooting (`shoot_xi2.py`, `tailfit.py`) is limited by the growing mode: in double precision the trial solutions leave the true solution at a few times 1/μ, which for χ > 0 is before the slow tail has decayed. Its tail fits are kept only as a diagnostic; the ℓ(r) profiles of Fig. 9(b) come from it and are used only well inside the departure radius. `numerics/data/TAILFIT.json` predates the diagnostic fields `q_loc_*` and `mu` of `tailfit.py`; rerunning `run_tailfit.py` adds them and leaves the profiles unchanged. `lr_scan.py` (first crossing only) is superseded by the light-ring census in `run_bvp_scans.py`, which records every crossing of ℓ = 1 and its stability.

## Integrity

`SHA256SUMS` lists every file of the deposit (`sha256sum -c SHA256SUMS`). The archives in `archives/` are reproduced unchanged; `archives/verify_archives.py` checks their hashes and the hashes of the 410 files listed in their own manifests. Files in `data/` and `second_variation/data/` that are copies of archived files are listed with their origin and SHA-256 in the `PROVENANCE.csv` of each folder.

## Licence

Code (all `.py`, `.cpp`, `.hpp` and `.sh` files): MIT licence, see `LICENSE`. Data, certificates, logs and documentation: Creative Commons Attribution 4.0 International, see `LICENSE-DATA`.

## Citation

Please cite the article and this deposit; `CITATION.cff` gives the metadata.
