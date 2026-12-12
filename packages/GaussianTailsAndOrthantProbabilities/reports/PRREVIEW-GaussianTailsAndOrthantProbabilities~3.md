# Review of GaussianTailsAndOrthantProbabilities (pull request #3194 at a43f286)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 74 README lines changed since a3f79b9; `Suggested.lean` and the pins are unchanged. The repaired step in the route of 2.6 (the strict-maximum events cover the complement of the ties, and can be larger) is correct, the hypothesis `|ρ| < 1` now stands beside Owen's formula in the Summary, the new and shortened *Needs* lines and the two Dependencies paragraphs agree with the routes, and the paragraph on formal-mathfin describes that repository's file accurately. Two small corrections (both carried over, not taken up on this head) and five format notes remain, none blocking. Three points are left for the human reviewers.

## C01 — "Section 5" of Gasull–Utzet is item 5 of Subsection 3.4 in the version on arXiv

The Chernoff-type Example of Layer 1 (README line 156) and the References entry (line 514) cite "Gasull and Utzet, Section 5" for the bound `1 − Φ(x) < e^(−x²/2)/2` and its optimality. In arXiv:1307.3433v1, the copy readable from an open repository, the paper has three sections and an appendix, and the Chernoff-type bounds are the fifth numbered item of Subsection 3.4. A reader who looks for a Section 5 finds none. Carried over; the two passages are unchanged.

Would you cite "Subsection 3.4, item 5" and give arXiv:1307.3433 as the preprint, or confirm the numbering of the copy you read?

## C02 — The scope paragraph leaves Slepian's lemma without its owner, which is on main

"Not treated here: Slepian's inequality for Gaussian vectors in general dimension" (README line 435) says the statement lies outside this roadmap but not where it is. GaussianComparisonInequalities, on main, states it as §2.1, and the parenthesis "in dimension two with equal thresholds it gives the non-strict monotonicity in `ρ`" is that statement at `n = 2`. Naming "GaussianComparisonInequalities §2.1" there would complete it; the interpolation formula two bullets above is that roadmap's §1.1. Carried over; the passage is unchanged.

## N01 — The new *Needs* line of 1.0 omits the limit `Φ(x) → 1`

The comparison lemma uses `R e^(−x²/2) = √(2π) Q → 0` as `x → ∞` (README line 81). The *Needs* line added at line 65 lists the density, its positivity, `cdf` and the derivative of `Φ`, but not Mathlib's `ProbabilityTheory.tendsto_cdf_atTop` (`Mathlib/Probability/CDF.lean`), which gives that limit. It could be named there.

## N02 — "so the union has probability `1`" in the route of 2.6 has two unions before it

In the repaired sentence (README lines 374–377) "the union" follows both "their union" (of the `n + 1` events) and "the union of the ties". The first is meant; "so the union of the events has probability `1`" would remove the doubt.

## N03 — Tau Ceti already has the derivative of `−log(1 − cdf)` used in the route of 1.2

The log-concavity step of 1.2 (README line 139) differentiates `log Q` by hand. The pinned Tau Ceti has `TauCeti.Probability.hasDerivAt_neg_log_one_sub_cdf` (`TauCeti/Probability/Hazard.lean`); it could be named on the *Needs* line of 1.2, which this head edits without adding it. Carried over.

## N04 — The Layer 2 section comment in the Lean file drops "and trivariate"

`Suggested.lean` line 48 reads "Layer 2: bivariate normal probabilities"; the README's layer title is "bivariate and trivariate normal probabilities". Carried over.

## N05 — The Dümbgen equation numbers are those of v3 only

The README pins arXiv:1012.2063v3, where (2), (3) and (9) are as cited; the arXiv now serves a v4 with other numbers. A half-sentence "numbering of v3" in the References entry would prevent a mismatch. Carried over.

## Previous findings

- none — the previous review, of a3f79b9, had no finding (no R01). Its small corrections C01 and C02 and its format notes N01–N03 are not taken up on this head and are written again above as C01, C02, N03, N04, N05.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary sentence and 2.1: Owen on `k = 0`, now with `\|ρ\| < 1` | `(h, ρ) = (0, ½), (1.3, −0.7), (−0.4, 0.9)`; `ρ = 1` at `h = 0, 1, −1` | quadrature / formula: `0.3333333 / 0.3333333`; `0.40818333 / 0.40818333`; `0.32656745 / 0.32656745`. `ρ = 1`: left `0.5, 0.5, 0.1587`, right `0.25, 0.4207, 0.0793` | holds; hypothesis needed and now stated in the Summary | none |
| 2.6 route: union of strict-maximum events ⊇ complement of ties | all triples over `{0,1}` and `{0,1,2}`; `(1, 0, 0)`; simulation `n = 1, 2, 3, 5`; `L Lᵀ` at `n = 3` | `{0,1,2}³`: 15 points with a strict maximum, 6 without tie, 0 without tie and without strict maximum, 0 with two strict maxima; `(1,0,0)`: strict maximum and tie `Z₁ = Z₂`. Simulation `0.4999, 0.3347, 0.2509, 0.1673` against `½, ⅓, ¼, ⅙`; `L Lᵀ = E` | holds | none (N02 wording) |
| 2.3 endpoints, with the new *Needs* (`multivariateGaussian_zero_one`, coordinate law) | `(h, k) = (0.5, 1.2), (−1, 0), (0.3, −0.3)` at `ρ = ±0.99999`; `L Lᵀ` for `!![1,0;±1,0]` | `0.6914625 / Φ(0.5) = 0.6914625`; `0.5763928 / Φ(h)+Φ(k)−1 = 0.5763928`; `0.1586553 / Φ(−1) = 0.1586553`, `0 / 0`; `0.3820886 / 0.3820886`, `0.00068 → 0`; `L Lᵀ = !![1,±1;±1,1]` | holds | none |
| 2.0 representation under its new *Needs* line | `multivariateGaussian_one_eq_map_pi` and `map_affine_multivariateGaussian` read at the pin | first: identity covariance is the image of `Measure.pi (gaussianReal (m i) 1)`; second: rectangular `L`, `S` positive semidefinite, covariance `L S Lᵀ`; `!![1,0;ρ,s]·ᵀ = !![1,ρ;ρ,1]` since `ρ² + s² = 1` | holds | none |
| 1.0 comparison lemma under its new *Needs* line | limit at `∞` | `R e^(−x²/2) = √(2π)(1 − Φ)`; at `x = 0`: `1.2533 · 1 = 2.5066 · 0.5`; limit `0` needs `Φ → 1` (`tendsto_cdf_atTop`) | holds | N01 |
| Scope: formal-mathfin paragraph | the repository's file read at its public address | on `ℝ × ℝ` with a Cholesky map `(z₁, z₂) ↦ (r z₂ + √(1−r²) z₁, z₂)`; values `Φ(a)Φ(b)`, `Φ(min(a,b))`, `(Φ(b) − Φ(−a))⁺ = max(Φ(a)+Φ(b)−1, 0)`; namespace `MathFin`; Apache-2.0 header | paragraph true | none |

The rows for the untouched statements (1.1, 1.2, 2.2, 2.4, 2.5, the Examples and the scope sentences) stand as in the previous review, of a3f79b9.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | SteinsMethodForNormalApproximation §2.1 | yes, on main | yes: its *Needs* consume `millsRatio_bounds` | no changed *Needs* line cites another roadmap |
| Scope and ownership | MathematicalStatisticsNonparametric §4.2 | yes, on main | yes: the Check with `τ = (2/π) arcsin ρ = 1/3` | |
| Scope and ownership | StandardDistributions §8.2 | yes, on main | yes: `Real.owensT` and its facts | |

- Changed passages checked: 14 hunks of the README (Summary, the *Needs* lines of 1.0, 1.1, 1.2, 2.0–2.6, both Dependencies paragraphs, the route of 2.6, the formal-mathfin paragraph). Each *Needs* line was compared with its route: every `§` reference and library name it lists is used, and the two Dependencies paragraphs agree with the *Needs* lines (2.6 uses no other section).
- Library declarations opened at the pins for the changed lines: 14, all present with the stated hypotheses (Tau Ceti `hasDerivAt_cdf_gaussianReal` with `v ≠ 0`, `one_sub_cdf_gaussianReal_lt_gaussianPDFReal_div`, `cdf_gaussianReal_zero_one_neg`, `map_affine_multivariateGaussian`, `multivariateGaussian_one_eq_map_pi`, `continuous_multivariateGaussian`, `IsGaussian.map_neg_eq_self`, `gaussianReal_zero_Ioi_zero`, `measureReal_stdGaussian_inner_neg_and_inner_nonneg`, the skew-normal integral; Mathlib `gaussianPDFReal_pos`, `multivariateGaussian_zero_one`, `measurePreserving_eval_multivariateGaussian` with `S` positive semidefinite, `integral_id_multivariateGaussian`).
- Source locators: the diff changes none; the seeded sample falls on no changed locator. C01 and N05 repeat the two locator remarks of the previous review.
- Duplication and overlap: the pinned Tau Ceti still has no bivariate distribution function or Plackett statement.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the base.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (8 warnings). The file and the pins are unchanged since a3f79b9, so the signature comparison and the one-tactic probe of the previous review stand.
- Automatic checks: all passed. The pull request's title and description agree with this head: 8 theorems, 5 definitions, both imports, and "the README credits it under Scope" is now true of formal-mathfin.

Overlap check: read GaussianComparisonInequalities (main and its open revision; owns Slepian's lemma and the interpolation formula, see C02), CopulasAndDependenceBounds (open; general Fréchet–Hoeffding bounds), StandardDistributions and SteinsMethodForNormalApproximation (main); nothing shared.

Source independence: changed passages only; 4 passages compared with 1 text (the formal-mathfin file: no shared wording, and no declaration of `Suggested.lean` agrees with it in name, binders or carrier); largest share Meyer (arXiv:0912.2816v1), 6 of 14 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layer 1 extends to the whole line the Mills-ratio results surveyed by Dümbgen (2010) and Gasull–Utzet (2014); Layer 2's orthant values are the base points of the expansions of Koch–Lapidoth (2010) and the normal-copula facts of Meyer (2009). Rests on the README's sources, read in the previous review.

## Not verifiable

- Gasull–Utzet at the README's preprint address and in the published article: not read; arXiv:1307.3433v1 was read in the previous review, so the section numbering of those two copies is unconfirmed (C01).
- Sheppard (1900), Stieltjes (1889), Plackett (1954), Owen (1956), David (1953), Birnbaum, Komatu, Sampford, Shenton: not read; named only as the secondary sources attribute them, without locators.
- formal-mathfin at the commit the description names (d8e323a9): the file was read at the repository's default branch, not at that commit.

## Source issues

- none

## For the human reviewers

- **Scope.** The six theorems of Layer 2 are classical (1889–1956); the README gives no locator into a primary or textbook source for them, only into two arXiv texts (Meyer 2009; Koch–Lapidoth 2010) and its own proofs.
- **Licence.** The README's address for the Gasull–Utzet preprint (References, line 513) is a university repository, `ddd.uab.cat`; the same paper is arXiv:1307.3433.
- **Licence.** The README (line 443) names formal-mathfin (Apache-2.0) as prior formalization of the endpoint values of 2.3. Its statements are on `ℝ × ℝ` with other names and argument order; `Suggested.lean` reuses none.
