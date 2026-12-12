# Review of CopulasAndDependenceBounds (pull request #3200 at 96895e9)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 136 lines changed since `d0b28da`: the new definition of a copula (a probability measure with uniform margins) is consistent with every statement and route that uses it, the rewritten limit step of 3.2 is correct, the new paragraph on the formal-mathfin library agrees with that library at the commit it names, and `Suggested.lean` elaborates at the new pins with `sorry` as its only warning. The previous report had no finding. One small correction is carried over (the signature of `frechetHoeffding_attained`) and there are three format notes, none blocking. Two points remain for the human reviewers: the relation to formal-mathfin, now credited in the README, and the scope.

## C01 — The countermonotone half of `frechetHoeffding_attained` is still quantified over an index type and a family of laws it never mentions

Unchanged since the previous review. The theorem (`Suggested.lean`, lines 66–75) bundles the comonotone law on `ι → ℝ` for a nonempty `ι` and a family `μ` with the countermonotone law on `Fin 2 → ℝ` for `μ₁, μ₂`. An implementer who wants only the second conjunct must supply a nonempty finite type and a family of probability measures that play no part in it. The smallest change would be two theorems, one per law, each with its own binders; the README target of 1.1 can stay one paragraph naming both.

## N01 — 3.2 gives no source

Carried over: the independence criterion of 3.2 is still the one target with no locator or attribution. A clause naming the classical attribution (Lehmann, 1966) without a locator, or saying that no readable source states it, would show that the omission is deliberate.

## N02 — Two locators in the References are attached to no claim

Carried over: Oertel, Prop 2.16, p. 12 and Thm 2.18, p. 13 are listed in the References and cited by no layer. Prop 2.16 is the uniform-margins step of 2.1 and could be cited there.

## N03 — One line of the module docstring is longer than 100 characters

Line 16 of `Suggested.lean`, changed in this revision, has 109 characters; breaking it after "`C.real (Set.Iic u)`." restores the limit.

## Previous findings

- none: the previous report (of `d0b28da`) had no finding. Its other remarks:
- C01 — not repaired: `frechetHoeffding_attained [Nonempty ι] (μ : ι → Measure ℝ) … (μ₁ μ₂ : Measure ℝ)` is unchanged; written again above as C01.
- C02 — repaired: the route of 3.2 now argues by contradiction on the square `(x, x + δ) × (y, y + δ)`, with `F(x') G(y') ≤ F(x + δ) G(y + δ) < H(x, y) ≤ H(x', y')`; no sequence of points is chosen.
- N01 — not repaired: 3.2 still has no attribution; written again as N01.
- N02 — not repaired: the two Oertel locators are still unattached; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `IsCopula` (probability measure and uniform margins) | `d = 0`: zero measure, `2·δ`, `δ`; `d = 1`: uniform on `[0, 1]`; `d ≥ 1` with margins only | `d = 0`: masses `0`, `2`, `1`, only `δ` passes; `d ≥ 1`: `C univ = volume (Icc 0 1) = 1`, proved in a scratch file | redundancy and `d = 0` claims true | none |
| Conventions: `IsCopulaOf` | `d = 0`, `C = ν = δ`; `d = 1` | `1 = 1`; `F(x) = C(Iic F(x)) = F(x)` | consistent | none |
| 1.1 `frechetHoeffding_attained` | `m = 0`, `m = 1`; `F₁ + F₂ < 1` | level sets have length `m` and `max(F₁ + F₂ − 1, 0)`; statement does not mention `IsCopula` | true | C01 (signature only) |
| 1.2 `exists_isCopula_eq_frechetLower_iff` | `d = 0, 1, 2, 3` under the new definition | `d = 0`: `W = max(0 + 1, 0) = 1 = δ(univ)`; `d = 3`: three events of mass `1/2`, pairwise null, union `3/2 > 1` | true, both directions | none |
| 1.3 `exists_isCopula_real_Iic_eq_frechetLower` | `d = 0`; `d = 2`, `u = (1/2, 1/2)` | `d = 0`: Dirac, `1 = 1`; `d = 2`: arcs `(0, 1/2)`, `(1/2, 1)`, union length `1`, `C(u) = 0 = W(u)` | true | none |
| 2.1 `exists_isCopulaOf` | `d = 0`; atom at `q` | `d = 0`: law of the empty vector under `ν ⊗ λ` is `δ`, mass `1`; atom: `F(q−) + (t − F(q−)) = t` | true; `C` is an image of a probability measure | none |
| 2.2 `isCopulaOf_map_quantile` | `d = 0`, `C = δ`; old instance `C = 0` | `ν = δ`, `1 = 1`; `C = 0` is no longer a copula, so `ν` is always a probability measure | true | none |
| 2.3 `isCopulaOf_iff_eq_map_cdf` | `d = 0`: `C = δ`, `C = 2·δ`; Dirac at `(0, 0)` | `δ`: both sides hold; `2·δ`: both fail (`1 ≠ 2`, `2·δ ≠ δ`); Dirac: comonotone `1/2` against independence `1/4` | true; continuity needed | none |
| 2.4 `IsCopulaOf.map_monotone` | `d = 1`, `ν = δ₀`, `T ≡ c` | image law `δ_c`: `1{y ≥ c}` on the left, `C(Iic 1{y ≥ c}) = 0` or `1` on the right | true | none |
| 3.1 Check on `XY` | `X = Y`, `E X² = ∞` | `∬ (min(F, F) − FF) = E(X − E X)² = ∞` in `[0, ∞]`; Mathlib `variance = (evariance).toReal = 0` there | Check true as reworded | none |
| 3.2 route | `X = Y` Bernoulli(1/2) at `(0, 0)`; general step | `H = 1/2 > 1/4 = FG`; `δ = 1/2`: `F(1/2) G(1/2) = 1/4 < 1/2 ≤ H` on `(0, 1/2)²`, measure `1/4 > 0`, matching covariance `1/4 ≠ 0` | route correct | none |

The rows of the previous review for statements this revision does not touch (1.1 bounds, 2.5, 3.1 identity, the Scope claim on the quadrant bound) stand as in the previous review, of `d0b28da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary; Downstream consumers | MathematicalStatisticsAsymptotic §6.4 | yes, on main (Layer 6, heading "6.4 L-statistics and the trimmed mean") | yes: its route invokes Hoeffding's covariance identity for a variance | this roadmap is the supplier of the identity, not a consumer |
| Downstream consumers | MathematicalStatisticsNonparametric (Kendall and Spearman statistics) | yes, on main (`kendallTau`, `spearmanRho` items) | yes: sample versions only | comparison, nothing consumed |
| Conventions; Scope and ownership | OptimalTransport §3.7 | yes, on main (Layer 3, heading "3.7 The quantile coupling on the line") | yes: the quantile coupling, realised as `MeasureTheory.Measure.quantileCoupling` at the pin | cited for comparison, not used by a route |

- Changed passages checked: the Conventions paragraph on copulas, the routes of 2.2 and 3.2, the Check of 3.1, the reworded locator clause of 1.3, the eight moved or rewritten `*Needs:*` lines, the "Prior formalization" paragraph, and the definition and two docstrings changed in `Suggested.lean`.
- External library claims checked at formal-mathfin commit `0c39b1efd`: the nine files of `MathFin/Probability/Dependence/` read; all eight `MathFin.` names of the README exist with the statements described (`IsCopula` a structure with `isProbabilityMeasure` and margins on `Ioo 0 1`; existence with `Measure.pi` of uniforms; `StrictMono` invariance; `MemLp · 2` for Hoeffding); no `sorry` in any of the nine; none states attainment for arbitrary margins, pointwise sharpness, a chain characterisation or the quadrant-dependence criterion.
- Library declarations opened at the new pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): all 19 Mathlib names and all 13 Tau Ceti names of the `*Needs:*` lines and supplier contracts exist under the files given, among them `ProbabilityTheory.IndepFun.congr` (`Mathlib/Probability/Independence/Basic.lean`), `ProbabilityTheory.variance` (`Mathlib/Probability/Moments/Variance.lean`), `MeasureTheory.Measure.leftLim_cdf` (`TauCeti/Probability/Cdf.lean`), `MeasureTheory.Measure.cdf_map_eq_volume_restrict` (`TauCeti/Probability/Quantile.lean`).
- Cross-roadmap citations resolved on main: 3 (table above).
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and nothing else; the worker's automatic checks all passed.
- One-tactic probe on the six theorems whose statements change with `IsCopula` (1.2, 1.3, 2.1, 2.2, 2.3, 2.4): `simp` over the unfolded definitions closes none.
- Signature pass: the elaborated types were compared with the README statements; as before the only binder lost is `[Fintype ι]` on `IsCopula`, `IsCopulaOf` and `comonotoneLaw`, whose bodies do not use it. No file outside the folder is changed against the base.

Overlap check: read GaussianTailsAndOrthantProbabilities, ChernoffBoundsForBoundedSums, FriedmanAndBlockedRankTests, StochasticOrders, RiskMeasures, PACBayesBounds; nothing shared (positive quadrant dependence appears in GaussianTailsAndOrthantProbabilities only as an example of its own 2.3; comonotone sums are named in RiskMeasures and StochasticOrders without a statement about copulas).

Source independence: changed passages only; 5 passages (the Conventions paragraph, the routes of 2.2 and 3.2, the Check of 3.1, the "Prior formalization" paragraph) compared with 3 sources and with the docstrings of formal-mathfin's `Copula.lean`, `Sklar.lean` and `HoeffdingCovariance.lean`, none shared; largest share Embrechts–Lindskog–McNeil, 10 of 20 locators in the layers; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: Layers 1–2 are the theorems of Fréchet (1957) and Sklar (1959) as stated in Embrechts–Lindskog–McNeil (2003) §2; Layer 3 is Hoeffding's (1940) identity as used in Embrechts–McNeil–Straumann (1998) Thm 3–4 and in MathematicalStatisticsAsymptotic §6.4 (van der Vaart, Ex 22.11). Rests on the README's sources, read in the previous review.

## Not verifiable

- Lehmann (1966), the classical source for 3.2: not read; the README gives no locator into it.
- The README's "Not there" list for formal-mathfin was checked against the nine files of `MathFin/Probability/Dependence/` at the named commit only, not against the rest of that library.
- The source locators were not read again: the revision changes none of them (the clause of 1.3 after its locator is reworded, the locator is the same).

## Source issues

- none

## For the human reviewers

- Licence/reuse: formal-mathfin (Apache-2.0, commit `0c39b1efd`), `MathFin/Probability/Dependence/HoeffdingCovariance.lean`, `covariance_eq_integral_cdf` has the same integrand expression as `hoeffding_covariance` here (hypotheses and names differ); `IsCopula` there is also "probability measure and uniform margins". The README's Scope section now credits it.
- Scope: the three sources read are two ETH preprints (one published in an Elsevier handbook, 2003) and an arXiv paper; the primary sources (Sklar 1959, Hoeffding 1940, Fréchet 1957, Lehmann 1966) were read neither by the author nor by me.
