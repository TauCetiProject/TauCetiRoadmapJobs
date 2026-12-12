# Review of PowerSpectraAndWienerKhinchin (pull request #3207 at 715d173)

**Verdict:** accepted

**Summary.** Accepted: the changed passages are correct. The Fejér kernel of 2.0 is Tau Ceti's squared-sinc kernel at bandwidth `πT` with the stated mass and tail bound, the second statement of 2.3 follows from Tau Ceti's averaged characteristic-function theorem under `ξ ↦ 2πξ` with the right sign and atom, and every renamed Mathlib declaration exists at the pin. There is one small correction (the boundary with SecondOrderRandomFields, now on main, is stated only from the other side) and one format note, neither blocking; the two facts about the sources remain for the human reviewers.

## C01 — The scope section does not mention SecondOrderRandomFields, which on main states the real one-dimensional case of 1.0, 1.1, 2.2, 3.2 and 3.3

A reader of this roadmap cannot tell that a roadmap on main states overlapping results, or why both are kept. SecondOrderRandomFields (on main) has, for real fields on `ℝ^d` in angular frequency, the spectral measure and the density of an integrable covariance (its 2.1), the spectral representation by an isometry from `L²(F)` (its 2.2) and the equivalence of mean-square differentiability with `∫ ω^{2m} dF < ∞` together with the derivative process (its 2.3). Its Scope and ownership names this roadmap as owner of 1.0, 1.1, 2.2, 3.2 and 3.3 for families in a complex inner product space, and says that at `E = L²(P)`, `d = 1`, `m = 1`, `ω = 2πξ` the two agree and that neither statement contains the other. The README here names MathematicalStatisticsFoundations, ClassicalErgodicTheory, MathematicalBilliards and SamplingAndDiscreteFourierAnalysis under "Already in the library or stated elsewhere" (lines 428–445), and the description's "Builds on" and "Boundaries" paragraphs list the same; neither names SecondOrderRandomFields.

The smallest change is one bullet in that list: SecondOrderRandomFields, 2.1–2.3, owns the statements for real fields on `ℝ^d` in angular frequency (symmetric measure, uniqueness of the isometry, every order `m`); the statements here are for complex Hilbert-space families on `ℝ` in ordinary frequency, and the common case is `E = L²(P)`, `d = 1`, `m = 1`. A matching sentence in the description's "Boundaries" paragraph would keep the two in step.

## N01 — The twisted-average theorem is cited by its bare name although the pinned Tau Ceti has it

In 2.3 (line 237) and in the scope section (line 443) `exists_tendsto_twistedAverage` is given as a name of MathematicalBilliards §12.4.1, while this change gives the sibling theorem of §12.4 its Tau Ceti name. At the pin it is `TauCeti.Semigroups.StronglyContinuousGroup.IsUnitary.exists_tendsto_twistedAverage` (`TauCeti/Analysis/Semigroups/Group/SpectralMeasure/Atoms.lean`), with `‖w‖² = σ.real {2πa}` for `⟪v, U t v⟫ = charFun σ t`, as the README describes; the full name would let a reader find it.

## Previous findings

- none: the previous report (of `37641f9`) had no finding. Its format note N01 (2.0 without a `*Needs:*` line and without a named source for `∫ F_T = 1`) is repaired: 2.0 now cites `TauCeti.HigherPoleTauberian.squaredSinc_mass` and has its `*Needs:*` line (lines 162–169).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.0, `|a(η)|² = T² sinc(πT(η − ξ))²` and `F_T(x) = T sinc(πTx)²` | `x ≠ 0`; `x = 0`; `T = 2`, `x = 7/6`, `−11/6` | `|a|² = sin²(πxT)/(πx)²`; at `0`: `T²`, `F_T(0) = T`; `F_2(7/6) = 27/(98π²)`, `F_2(−11/6) = 27/(242π²)`, half-sum `2295/(11858π²)` as the Check | holds |
| 2.0, identification with `squaredSinc` at `ℓ = πT` | definition at the pin: `ell / π * sinc (ell * v) ^ 2` | `(πT/π) sinc(πTx)² = F_T(x)`; mass `1` needs `ℓ > 0` (README has `T > 0`); tail over `{a ≤ |v|}` at most `2/(π·πT·δ) = 2/(π²Tδ)` for `ℓ ≥ 0`, `a > 0` | agrees with README and contracts |
| 2.1 route against the new tail set `|x| ≥ δ` | split at `|ξ − η| < δ` | complement of the open ball is `{|x| ≥ δ}`, the set of the Tau Ceti bound; bound `ε + 2 sup|g| · 2/(π²Tδ)` unchanged | consistent |
| 2.3, second statement by `tendsto_average_cexp_mul_charFun` | `ρ = μ.map (2π ·)`, `a = 2πν`; tone `μ = ‖z‖² δ_ν` | `charFun ρ t = ∫ exp(2πitξ) dμ = C(t)`; `cexp(−(a t) I) = exp(−2πiνt)`; limit `ρ.real {2πν} = μ{ν}`; tone: average of `‖z‖²` is `‖z‖²` | holds; sign and atom correct |
| Wiener's theorem on the atoms, example | cosine, `ν ≠ 0`; `ν = 0` | `ν ≠ 0`: mean of `cos²` is `½ = ¼ + ¼`; `ν = 0`: `C = 1`, `μ = δ_0`, limit `1 = 1²` | holds, both cases |
| Check of 1.0 (tone, time reversal) | `ν = 0`; `z = 0` | `ν = 0`: `δ_ν = δ_(−ν)`; `z = 0`: both measures `0`; otherwise `‖z‖² δ_ν ≠ ‖z‖² δ_(−ν)` | holds with the added `z ≠ 0` |
| Check of 3.2 (Lorentzian) | `σ ≠ 0`; `σ = 0` | `ξ² · 2ασ²/(α² + 4π²ξ²) → 2ασ²/4π² > 0`, integral `∞`; `σ = 0`: `C = 0`, `X = 0`, differentiable | holds |
| Check of 4.1 (edge mass) | `t = 1/(4W)`, `z ≠ 0` | terms `1/(π(½ − k))`; pairs `k = −j`, `j + 1` cancel, leaving `2/((2N + 1)π) → 0`; `X t = i z ≠ 0` | holds |
| Conventions, `Real.sinc` | definition at the pin | `if x = 0 then 1 else sin x / x` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Sinc.lean`) | agrees |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `37641f9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3, Wiener's theorem on the atoms; Scope | MathematicalBilliards §12.4 | on main, "12.4 Wiener's lemma" | yes: `T⁻¹ ∫₀ᵀ |charFun σ t|² dt → ∑ σ{ξ}²` for a finite Borel measure on `ℝ` | realised at the pin by `TauCeti.tendsto_average_norm_charFun_sq`, which the README names |
| 2.3; Scope | MathematicalBilliards §12.4.1 | on main, "12.4.1 Continuous-time mean ergodic projection" | yes: norm convergence of the twisted averages of a unitary group; cited as the group case only, not used by the route | N01 |

- Changed passages: 149 lines of the README (the `*Needs:*` lines moved before the Checks, 2.0, the route of 2.3, the Wiener paragraph, four Checks, the namespaced names of 4.1, one scope bullet, the two contract lists); `Suggested.lean` unchanged.
- Source locators: none added or changed; the locators in the changed paragraphs (Lindgren, Theorem 4:7, (4.19)–(4.21), p. 94) stand on unchanged lines and were not reopened.
- Library declarations opened at the pin: `TauCeti.HigherPoleTauberian.squaredSinc`, `squaredSinc_mass`, `integral_squaredSinc_tail_le`; `TauCeti.tendsto_average_cexp_mul_charFun`, `TauCeti.tendsto_average_norm_charFun_sq`; `exists_tendsto_twistedAverage`; Mathlib `Real.sinc`, the five `AddCircle.*` names (all inside `namespace AddCircle`), `MeasureTheory.charFun_apply_real`, `MeasureTheory.integral_map`, `MeasureTheory.Measure.map_apply`, `integral_inner`.
- Duplication at the new pins: no periodogram, autocovariance or second-order stationarity for time `ℝ` in the pinned Mathlib or Tau Ceti; no other roadmap, open or on main, states a periodogram.
- Elaboration of `Suggested.lean` at this head, after the pin change: eight `sorry` warnings, nothing else.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`. No change outside the roadmap folder against the base.
- Pull request's title and description read against this head: the description names the squared-sinc kernel, the Wiener file and `TauCeti.tendsto_average_norm_charFun_sq` as the head does; eight theorems and four definitions as stated; no sentence contradicted (C01 is the one omission).

Overlap check: read SecondOrderRandomFields, SamplingAndDiscreteFourierAnalysis, ArithmeticDirichletSeriesPartII (main), ExponentialRieszBasesAndKadec, StationaryTimeSeriesAndLinearPrediction (open). Shared with SecondOrderRandomFields: the case `d = 1`, `E = L²(P)`, `m = 1` of the spectral measure, isometry, density and differentiability criterion; that roadmap owns the real `ℝ^d` forms and names this one as owner of the complex Hilbert-space forms on `ℝ` (C01). The squared-sinc kernel is owned by ArithmeticDirichletSeriesPartII 1.1 and realised in Tau Ceti; cited here, not restated. Nothing shared with the other three.

Source independence: changed passages only; 6 changed passages (2.0, the route of 2.3, the Wiener paragraph, three Checks) add library citations and non-degeneracy conditions in the roadmap's own words and take no wording from a source (no source reopened this round); largest share Lindgren 2006, 12 of 15 locators; contents compared with Lindgren 2006: independent, as found at `fab5baf` (no layer added, removed or reordered).

Research link: the headline targets are the spectral theory of second-order stationary processes as in Lindgren 2006, Ch. 4 (Bochner representation, spectral isometry, filters, sampling) and Hajek 2015, Ch. 8 (power spectral densities of filtered processes); this rests on the sources read, the README names no later research use.

## Not verifiable

- Whether `Suggested.lean` resembles a public formalisation other than the pinned libraries: not searched beyond the open and merged roadmaps.

## Source issues

- none

## For the human reviewers

- Scope: 12 of the 15 locators go to Lindgren 2006, lecture notes on the author's page, not a refereed publication; the other source, Hajek 2015, is a Cambridge University Press textbook read in the author's preproduction copy.
- Scope: the README names no later theory or current research that uses its headline theorems; the subject is the classical spectral theory of stationary processes at graduate-textbook level.
