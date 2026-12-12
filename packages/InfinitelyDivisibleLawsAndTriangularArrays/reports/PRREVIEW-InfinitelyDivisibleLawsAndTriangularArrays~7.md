# Review of InfinitelyDivisibleLawsAndTriangularArrays (pull request #3509 at 062e739)

**Verdict:** accepted

**Summary.** An incremental re-review of the 134 lines changed since `195fd2f`. Accepted: the one small correction of the previous review (the mass-function API) is repaired and the repair is correct, and the other changed passages of §6.4 (the continuity route with vanishing tilted masses, the re-indexed atom Check, the new negative control, the two sentences naming pinned Tau Ceti files) were recomputed or opened at the pin with no finding. There is no small correction and one format note. Left to the human reviewers, as before: Korevaar's book and Klenke could not be read, and the Lean statements were not compared with the cited prior formalization.

## N01 — The docstring of `massFunction` says every statement below carries the integrability hypothesis

In `Suggested.lean` (docstring of `massFunction`, line 493) "every statement below carries that integrability hypothesis" also covers the power-series theorem, which has no measure and no such hypothesis. "Every statement below about `U`" would be exact.

## Previous findings

- none to account for: the previous review, of `195fd2f`, raised no finding (no R01).
- C01 (small correction) — repaired: "if the kernel `p ↦ e^{-tp}` is `μ`-integrable for some `t > 0`, then `μ [0, x] ≤ e^{tx} ∫ e^{-tp} dμ` is finite for every `x` … and `U` is nondecreasing and right-continuous".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Mass-function API (6.4, prose) | `x < 0`; `x ≥ 0`, kernel integrable at `t`; `t = 1/x` | `x<0`: `0 ≤ e^{tx}∫`; `x≥0`: `e^{-tp} ≥ e^{-tx}` on `[0,x]`; `t=1/x` gives factor `e`; right-continuity from `μ[0,x+1] < ∞` | true | none |
| Negative control, integrability (6 Checks) | `δ₀ + ∞·Leb` on `(1,∞)` | `∫e^{-tp}dμ = ∞` for all `t>0`; `μ[0,1] = 1`; `μ[0,y] = ∞`, `y>1`; `U 1 = 1`, `U y = 0`; right limit at `1` is `0 ≠ 1` | true | none |
| `massFunction` docstring | same measure | junk `0` for infinite mass, as stated; power-series theorem has no measure | true up to wording | N01 |
| Continuity route (`tendsto_massFunction_of_tendsto_laplaceTransform`) | `μ 0 = 0`, `μ k = δ₀`; `F a = 0`; sandwich | `m 0 = 0`, `m k = 1 = F a`; `F a = 0`: `μ k[0,v] ≤ e^{av} m k → 0`; limit points in `[e^{-av}ν[0,v], e^{av}ν[0,v]]`, `a ↓ 0` | route sound; normalisation only for `k ≥ k₀` | none |
| Atom Checks, re-indexed | `μ k = δ_{1+1/(k+1)}`, `k = 0, 1, 5`; `v = 1`, `v = 2` | atoms `2, 1.5, 1.1667`; `v=1`: masses `0` vs `δ₁[0,1] = 1`; `v=2`: `1` for all `k ≥ 0` (atom `≤ 2`), limit `1` | true; `k = 0` no longer divides by zero | none |
| Scope sentence on the pinned logarithmic Tauberian file | `TauCeti.tendsto_sub_one_mul_tsum_rpow_iff_tendsto_sum_div_log` | hypotheses `0 ≤ μ j`, `Antitone μ`, summable `μ^s` for `s > 1`; residue at `1` iff logarithmic means | as described | none |
| Prior-formalization sentence | `TauCeti.exists_polynomial_ge_indicator`, `exists_polynomial_le_indicator` | both in `TauCeti/Analysis/Polynomial/OneSidedApproximation.lean`, namespace `TauCeti` | as described | none |
| §7.2 conversion to `stableMeasure` (text merged from main, not this change) | `α ≠ 1`; `α = 1`; `α = 2`; `s = 0`; `α = 1/2`, `β₁₅ = ±1` | `imt + Ψ(st) = ibt − s^α|t|^α(1 − iβ₁₅ sgn t tan)`: `c = s^α`, `β = −β₁₅`; `α=1`: `c = s`, `β = β₁₅`, `b = m − (2/π)β₁₅ s log s`; `α=2`: `N(m, 2s²)`, `b = m`; Lévy law on `(m−s, ∞)` | agrees with the pin | none |

The rows for the untouched statements stand as in the previous review, of `195fd2f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, *Not owned here* (sentence added) | NoncommutativeGeometry N4 | yes, on main | yes: the logarithmic bridge for `L^(1,∞)` | a boundary, not a supplier; no changed section has a new `*Needs:*` citation of another roadmap |

- Source locators checked against the text: 0 new; the change adds no locator and touches none of the seeded sample's sections.
- Library declarations opened at the pin: 9 (`stableMeasure`, `Stable/Basic.lean`; `stableCharacteristicExponent`, `stableS1Location`, `stableCharacteristicExponent_add_location_eq_s1_of_ne_one`, `Stable/Exponent.lean`; `stableMeasure_one_half_one`, `stableMeasure_one_half_neg_one`, `Stable/Levy.lean`; `levyMeasure`, `ae_lt_levyMeasure`, `Levy/Basic.lean`; the logarithmic Tauberian equivalence and the two one-sided approximation theorems).
- Cross-roadmap citations resolved: 2 (NoncommutativeGeometry N4; StandardDistributions Layer 15, §15.1, which states `stableMeasure α β s m` in Nolan's `S₀` convention).
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against main the pull request changes only this folder's `README.md` and `Suggested.lean`.
- Record: 8 layers at the merge base and at the head, none removed, retitled or added.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 55 `sorry` warnings, the output of the supplier `#check`s, no error. The change alters one docstring and no signature, so the elaborated types of §6.4 stand as compared in the previous review.
- Pull request text: agrees with the head (pins Mathlib `9a422c5` and Tau Ceti `f98bd9c` as in the manifest; 18 new Layer 6 Checks; the mass-function API "when the kernel is integrable at some `t > 0`"; the one-sided approximation named at the pin). The other open pull request that touches this folder merges cleanly with this one.

Overlap check: read StableLocalLimitTheorems, LevyProcesses, SkorokhodSpace, SeriesOfIndependentRandomVariables, MartingaleCentralLimitTheorem (each consumes this roadmap's Layers 1–7 by section; none states a Tauberian theorem, a mass function or a continuity theorem for Laplace transforms); nothing shared.

Source independence: changed passages only: 6 passages compared with 0 sources, since the change adds no locator and its text is computation and library names; none shared; largest share Klenke, 37 of about 145 source mentions, not read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §6.4 is Karamata's Tauberian theorem as in Korevaar 2004 (Ch. IV) and the Hardy–Littlewood–Karamata theorem of Flajolet–Sedgewick 2009 (Theorem VI.13); it serves renewal theory with infinite mean (Resnick 2007, §7.3) and the stable-domain theory of Layer 7. Rests on the README's sources and its renewal example; Flajolet–Sedgewick read.

## Not verifiable

- Every locator into Korevaar, *Tauberian Theory* (Springer, paywalled), and Resnick, (7.56) p. 245 and (7.65) p. 246 (Springer, paywalled): untouched by this change, as in the previous review.
- The description of the Lean project CKMA at commit f2c08ab in "Prior formalization".

## Source issues

- none

## For the human reviewers

- Not tested: Korevaar 2004 carries 15 of the roughly 20 locators of §6.4 and could not be read; the wording of §6.4 was compared with Flajolet–Sedgewick only.
- Not tested: Klenke, the source with the largest share overall, remains unread, as in the earlier reviews.
- Licence: the README says CKMA (commit f2c08ab, `CKMA.karamata_tauberian`) proves the headline for `c = 1` on another carrier; `tendsto_laplaceTransform_div_iff` was not compared with that file.
