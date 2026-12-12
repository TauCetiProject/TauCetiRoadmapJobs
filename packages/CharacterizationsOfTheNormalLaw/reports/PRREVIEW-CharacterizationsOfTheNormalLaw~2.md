# Review of CharacterizationsOfTheNormalLaw (pull request #3197 at 935aad6)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 46 README lines changed since `e2bebaf`; the rewritten extension step of Marcinkiewicz's theorem (2.4, step 0), the `p = 0` case of 2.1, the new Beta check of 5.2 and the reworded Mathlib contracts were each recomputed or opened at the pins and are correct. One small correction and one format note are carried over from the previous review, neither blocking. The point left for the human reviewers is unchanged: twelve of the thirteen locators are into a single book.

## C01 — The forward direction of the Herschel–Maxwell theorem (3.2) needs only rotations, as in the source, but is stated under invariance by the full orthogonal group

Carried over; the statement and route of 3.2 are as they were. A reader comparing 3.2 with its source finds a weaker forward implication: Bryc, Thm 0.0.1 (p. 1) assumes invariance under rotations of the plane only, while 3.2 (README line 272, `map_linearIsometryEquiv_comp_eq_iff`) assumes invariance under every linear isometry, and the route (line 277) uses a transposition, which is a reflection. Rotations suffice: the rotation by `π/2` in the plane of the first two coordinates gives `X₁ ∼ −X₂` and `X₂ ∼ X₁`, so the two coordinates are symmetric and identically distributed; the rotation by `π/4` gives `(X₁ − X₂)/√2 ∼ X₁`, and `−X₂ ∼ X₂` is independent of `X₁`, so `(X₁ + X₂)/√2 ∼ X₁` and 3.1 applies; a rotation in the plane of coordinates `1, i` carries the law to the other coordinates. The iff as stated is true. The smallest change would be one sentence after the statement saying that the forward direction uses only rotations (and how), or, if preferred, the forward hypothesis restricted to isometries of determinant one.

## N01 — Page range of Cramér's paper

Carried over. The references (README line 552) give Cramér, Math. Z. 41 (1936) 405–414 "through Bryc's bibliography"; Bryc's entry [29] (Bryc1995 line 5650) prints 405–411. Either give the range as that bibliography prints it, or check it against the journal and drop "through Bryc" for that entry.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — not repaired: "invariant under every linear isometry of `EuclideanSpace ℝ (Fin n)`" and "the transposition of coordinates `1, 2` is an isometry" stand (lines 272–277); carried as C01, not blocking.
- C02 — repaired: `IndepFun.hasGaussianLaw_sub_of_sub` and `Matrix.det_vandermonde` no longer occur in the README; `iteratedDeriv_mgf`, dropped from the `*Needs:*` of 2.4, is still used by 5.2 and stays in the contracts correctly.
- N01 — not repaired: "H. Cramér, Math. Z. 41 (1936) 405–414" (line 552); carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.1 tail recursion, route with the new case `p = 0` | `p = 0`; `p = 1/2`; `p` large; Lean binder `p : ℝ≥0∞`, `p ≠ ∞` | `MemLp id 0 μ` closes from `memLp_zero_iff_aestronglyMeasurable` and measurability of `id` (elaborated); layer cake needs `0 < p` (its hypothesis `p_pos`); `p < β = log(1/q)/log C` for `q < C^(−p)` | true; the two cases cover every `p ≠ ∞` |
| 2.4 Marcinkiewicz, step 0 rewritten | `Q` constant `2πik`; `Q = iβt − γt²`; hypothesis of 2.3 as elaborated | 2.3 at radius `ε`: `E exp(a|X|) < ∞`, `a < ε`; strip `|Im z| < ε` is `Re(iz) ∈ (−ε, ε) ⊂ interior integrableExpSet`; identity theorem on the strip gives `charFun μ t = exp Q(t)` on `ℝ`; 2.3 then holds for every `R`; `Q = 2πik`: `φ = 1` | true; no circularity, 2.3 does not use 2.4 |
| 2.4 `*Needs:*` after removing `iteratedDeriv_mgf` | every declaration named in steps 0–3 | step 0 uses 2.3, `analyticOnNhd_complexMGF`, identity theorem; step 3 `charFun_gaussianReal`, `Measure.ext_of_charFun`; all on the line | complete |
| 5.2 Check, Beta values | `Beta(p, q)` general; `Beta(2, 3)`; `Beta(1, 1)` | `d/c² − 1 = q/(p(p+q+1))`, `1 − d/c = q/(p+q+1)`, `κ = 1/p`; `Beta(2,3)`: `c = 2/5`, `d = 6/30 = 1/5`, `d/c² = 5/4`, `d/c = 1/2`, `κ = 1/2`, `a = 2`; uniform: `c = 1/2`, `d = 1/3`, `κ = 1` | true; agrees with the example `Gamma(2,1)`, `Gamma(3,1)` |
| 1.1 wording "order at most two", "degree at most two" | point mass `δ_c`; `N(0, 1)` | mgf `exp(cz)` has order 1, `g` of degree 1; `exp(z²/2)` order 2, `g` of degree 2 | true (the former "order two" failed for a point mass) |
| Layer 5 Dependencies | `*Needs:*` of 5.1 and 5.2 | 5.1: 2.1 and Mathlib only; 5.2: Mathlib mgf lemmas and three Tau Ceti gamma declarations, no layer | agrees |
| Mathlib contracts reworded | `contDiff_charFun`, `contDiff_charFun'`, `iteratedDeriv_charFun`, layer cake | `{n : ℕ} (hint : MemLp id n μ)`; `{n : ℕ∞} (hint : ∀ k : ℕ, MemLp id k μ)`; `{n : ℕ} (hint : MemLp id n μ)`; `(p_pos : 0 < p)` | as the README now says |

The rows for the untouched statements stand as in the previous review, of `e2bebaf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Examples (after the changed Check of 5.2) | StandardDistributions §4.3 | yes, on main: "4.3 Gamma–Beta factorization" | yes | example only, not on a `*Needs:*` line |
| Scope and ownership | MathematicalStatisticsFoundations §5.2 | yes, on main: "5.2 Gaussian samples" | yes | converse of 5.1, cited not used |

- Source locators checked against the text: 2 in the changed passages (Bryc1995 line 463, Cor 1.3.3, moments of every order `p`, unchanged; Bryc1995 line 5650 for N01); no locator was added or changed.
- Library declarations opened at the pins: 8 (`memLp_zero_iff_aestronglyMeasurable` in `MeasureTheory/Function/LpSeminorm/Basic.lean`; `lintegral_rpow_eq_lintegral_meas_le_mul` in `Analysis/SpecialFunctions/Pow/Integral.lean`; `contDiff_charFun`, `contDiff_charFun'`, `iteratedDeriv_charFun`, `taylor_charFun_two` in `MeasureTheory/Measure/CharacteristicFunction/TaylorExpansion.lean`; `analyticOnNhd_complexMGF`; `iteratedDeriv_mgf`), five of them also elaborated with `#check` in a probe.
- Cross-roadmap citations resolved on main: 2 (table above).
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CharacterizationsOfTheNormalLaw/Suggested.lean` at the new pins: eleven `sorry` warnings, nothing else; the file is unchanged since `e2bebaf` and the elaborated types of 2.1, 2.3 and 2.4 were read against the changed routes. The automatic checks all passed.
- Pull request text read against this head: no sentence contradicted (statements, suppliers and `Suggested.lean` are unchanged; the description's account of the routes of 1.1 and 2.4 still holds); nothing outside the folder differs from main.
- Downstream use and padding: not redone (incremental re-review; no statement changed).

Overlap check: read LocalLimitTheorems, KalmanFiltering, SeriesOfIndependentRandomVariables (scope sections, on main) and the open RealZerosOfRandomPolynomials, IdentifiabilityOfFiniteMixtures, QuadraticFormsAndMultivariateTests (scope sections at their heads); all READMEs, open and on main, searched for the eleven theorems by name; nothing shared (the Kac and Craig criteria of QuadraticFormsAndMultivariateTests concern quadratic forms of Gaussian vectors, and the Pitman–Koopman–Darmois theorem of MathematicalStatisticsFoundations is a different result).

Source independence: changed passages only; 4 passages compared with 1 source (the routes of 2.1 and of 2.4 step 0, the Check of 5.2, against Bryc1995 Cor 1.3.3 and the proof of Thm 2.5.3), none shared; largest share Bryc1995, 12 of 13 locators; contents not compared again (no layer added, removed or reordered; independent as of the previous review).

Research link: Lukacs' theorem (5.2) is the scalar case of the Wishart and cone characterizations of Olkin–Rubin 1962, Casalis–Letac 1996 and Bobecka–Wesołowski 2002 (GerMisiewiczWesolowski2012 §1); Darmois–Skitovich and Bernstein have group and Banach-space forms (Bryc1995 §§5.2–5.3). Rests on the sources read, not on the README.

## Not verifiable

- The original papers of Cramér, Marcinkiewicz, Pólya, Kac, Bernstein, Darmois, Skitovich and Lukacs: not read; the README cites them without locators, through the two sources.

## Source issues

- **Misprint** in Bryc1995 at the proof of Theorem 2.5.3, printed page 30: the source says the even polynomial equals minus gamma squared times `t`, and the product of characteristic functions is the exponential of that; it should be minus gamma squared times `t²` in both places; affects nothing.

## For the human reviewers

- **Scope / sources.** Twelve of the thirteen locators are into one book (Bryc, Springer LNS 100, read in the author's revised 2008 version from the author's page); the original papers are cited without locators.
- **Research link.** The README itself names no later theory that uses these theorems; the link above rests on the two sources.
