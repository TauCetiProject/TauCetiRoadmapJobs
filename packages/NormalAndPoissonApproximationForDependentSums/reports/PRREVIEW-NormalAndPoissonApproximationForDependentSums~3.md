# Review of NormalAndPoissonApproximationForDependentSums (pull request #3278 at 687cc58)

**Verdict:** accepted

**Summary.** Accepted: the 74 changed lines are correct. The sharpened variance count of 1.2 (`Var T ≤ 4 D³ ∑ aᵢ`, by the Cauchy–Schwarz inequality for the covariance) is sound and all four recomputed Checks agree with it; the reordered degenerate cases in the routes of 5.1 and 5.2, the size-bias convention at mean `0` and the second condition in the scope sentence are right. There is one small correction (the description still quotes the old constant `8` in three places) and one format note carried from the previous review; nothing new is left for a human to decide.

## C01 — The description's account of the checks still gives the variance count as `8 D³`, which this head replaces by `4 D³`

The first bullet of the description already says that the README proves `Var T ≤ 4 D³ ∑ E Xᵢ⁴`, but the paragraph on AI use says "hence `Var T ≤ 8 D³ ∑ E Xᵢ⁴` and the coefficient `4/√π`", "0.94 against 8" and "against the proved `8`". At this head Step 3 of 1.2 proves `Var T ≤ 4 D³ ∑ aᵢ` (README lines 151–152 and 201), so a reader comparing the two finds the description contradicting itself and the README.

The smallest change: in that paragraph write "hence `Var T ≤ 4 D³ ∑ E Xᵢ⁴` and the coefficient `2√2/√π ≤ 4/√π`", and "against 4" and "against the proved `4`" in the two ratio sentences. It would also help to say in one clause that the stated constant `4` of 1.2 is kept although the route now gives `2√2 = 2.83`.

## N01 — "so the statement is a consequence of theirs" in 4.1 holds only up to the factor of `b₃`

Carried from the previous review; the sentence (README line 474) is unchanged. With the factor `min(1, λ^(−1/2))`, smaller than the source's `1 ∧ 1.4 λ^(−1/2)`, the statement needs PoissonApproximation 2.3 as well, as the same parenthesis says two sentences earlier. Would "a consequence of theirs up to that factor" be closer?

## Previous findings

- N01 (format note; the previous report had no finding) — not repaired: "the `b₃ ≥ b₃′` of their p. 10 is used here, so the statement is a consequence of theirs." Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 Step 3, case (b): `\|Cov(XᵢXⱼ, XₖXₗ)\| ≤ (aᵢ+aⱼ+aₖ+aₗ)/4` | chain `\|Cov(U,V)\| ≤ √(E U² E V²)`, `E Xᵢ²Xⱼ² ≤ √(aᵢaⱼ)`, AM–GM; `i = j = k = l` | coinciding indices: `Var(X²) ≤ E X⁴ = a`, right side `a`; chain gives `(aᵢaⱼaₖaₗ)^(1/4)` | true | none |
| 1.2 `Var T ≤ ¼ ∑_S (…) = ∑_S aᵢ ≤ 4 D³ ∑ aᵢ`; `√(2/π)·√(4D³∑a)` | symmetry and count as before; constant | `¼ · 4 ∑_S aᵢ`; `≤ D · 4D²` per `i`; `2√2/√π = 1.596 ≤ 4/√π = 2.257` | true; stated bound of 1.2 follows | none |
| 1.2 Checks (four models) | moving sums; star; four copies of `B − 1/3`; three pairs `(B, 2B)`, mean `1/10` | `∑a = 32, 24, 8/27, 3.3507`; bounds `3456`, `6144`, `2048/27 = 75.85`, `67014/625 = 107.22`; `Var T` of the copies model `256 · 2/81 = 512/81` | all true | none |
| 1.2 Check, one summand | stated constant `4` | right side `≥ 1 + 4/√π = 3.26`, unchanged since the statement keeps `4` | true | none |
| Conventions: size-bias identity against the weighted law | `μ > 0`; `X = 0`, `Xˢ = 1` | `μ > 0`: identity ⇔ law of `Xˢ` has density `x/μ`; `μ = 0`: `0 = 0 · f(1)`, law `δ₁`, weighted law `⊤ • 0 = 0` | true | none |
| 5.1 route, `λ = 0` first | `n < 3`; `p = 0`; `n = 2`, `p = 1` | `C(n,3) p³ = 0`; factor `1 − e⁰ = 0` kills the negative `3(n−3)p²(1−p)`; for `λ > 0`, `P(α ⊆ G) = p³ > 0` | true | none |
| 5.2 route, case split | `n = 0`; `p = 1, n ≥ 2`; `n = 1, p = 1`; `n = 2, p = 1` | `λ = 0`; `λ = n · 0 = 0`; `(1−p)⁰ = 1`, `λ = 1`, both sides `2(1 − e⁻¹)`; `(n−1)p(1−p)⁰ = 1` times `1 − e⁰ = 0` | cases exhaustive, conditioning event positive in the last | none |
| `tvDist_isolatedCount_le` (Lean, cited by the changed route) | `n = 1` | natural `n − 2 = 0` junk multiplied by `(n : ℝ) − 1 = 0` | agrees with README | none |
| Scope: full range for triangles | Ruciński's condition for a graph with `m(G) = 1` | `n p^m → ∞` and `n²(1 − p) → ∞` with `m = 1` | true | none |

The rows for the untouched statements stand as in the previous review, of `f039b39`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | StandardDistributions 7.12 | yes, "Weighted laws, size biasing, and power biasing" | yes | names `MeasureTheory.Measure.weighted` |
| 1.2 | SteinsMethodForNormalApproximation 4.2 | yes, `wassersteinEDist_map_sum_le_of_dependencyNeighbourhoods` | yes | bound in `T` with `√(2/π) s⁻² √(Var T)` |
| 4.1 | PoissonApproximation 2.2, 2.3, 3.1 | yes | yes | `steinSolution_stein`, both bounds, `occurrences`, `intensity` declared |
| 4.2 | PoissonApproximation 2.2, 2.3, 3.1 | yes | yes | as for 4.1 |
| 5.1 | RandomGraphs 11.2 | yes, "Sparse triangles" | yes | `triangleCount` declared |
| 5.2 | RandomGraphs 11.3 | yes | yes | `isolatedCount` declared |

- Changed passages read in full: Conventions (size bias), 1.2 Steps 1 and 3 and its Checks, the *Needs:* lines of 4.1 and 4.2, the routes of 5.1 and 5.2, the scope sentence.
- Source locators: none added or changed by the diff; none re-opened.
- Library declarations opened at the pin: `MeasureTheory.Measure.weighted`, `weighted_def`, `weighted_eq_zero_of_lintegral_eq_zero` (`TauCeti/MeasureTheory/Measure/Weighted.lean`): normalised `(∫⁻ w)⁻¹ • withDensity`, zero at integral `0`.
- Cross-roadmap citations resolved on main: 6 (table above); all found.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged since `f039b39`) elaborates, `sorry` the only warning (12).
- Automatic checks: all passed; nothing set aside. No file outside the folder differs from main.
- Pull request text read against this head and against the live description: C01.

Overlap check: read PoissonApproximation, SteinsMethodForNormalApproximation, MalliavinSteinAndFourthMoment, BranchingProcessesAndRandomGraphs, MarkovChainMixing (the change adds no object); nothing shared.

Source independence: changed passages only; 4 passages compared with 2 sources as recorded in the earlier reviews (Ross, arXiv:1109.1880v1; Arratia–Goldstein–Gordon), none shared: the new sentences are computations made here; largest share Ross, 20 of 25 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: the bounds are those of Stein's method for local dependence and couplings as in Ross (2011), Arratia–Goldstein–Gordon (1989), Baldi–Rinott (1989), Goldstein–Rinott (1996) and Barbour–Holst–Janson (1992), used for random-graph counts and longest runs; rests on the README's sources and the three texts read.

## Not verifiable

- The normality range `n p → ∞ and n² (1 − p) → ∞` of the scope sentence was checked against the standard statement of Ruciński's theorem from memory, not against its text; the README cites no source for it and states no result with it.
- Stein (1972), Chen (1975), Baldi–Rinott (1989), Goldstein–Rinott (1996), Barbour–Holst–Janson (1992): cited through the two surveys only, as before.

## Source issues

- none

## For the human reviewers

- Reuse: the README (Scope and ownership) names a public Lean development, ProbabilityApproximation (Apache-2.0), and says nothing is taken from it; that repository was not opened in this review.
