# Review of RealZerosOfRandomPolynomials (pull request #5439 at 1b12fbe)

**Verdict:** accepted

**Summary.** Accepted: no finding. The 95 changed lines were recomputed and are correct: the new
negative control of 1.1, the junk values of Kac's intensity at `t = 0` and `t = ±1`, the citation
of the supplier's §6.3 in 1.2, and the measurable versions of the coefficients in the routes of
5.3 and 5.4. The two small corrections and the format note of the previous review were not taken
up and are written again; none blocks. Two points are left for the human reviewers.

## C01 — The measurability step that 1.2 and 3.2 borrow from 1.1 is one-dimensional

The route of 1.2 still says "proceed as in 1.1, on closed boxes `T ⊆ U` and then on Borel sets"
(line 173), and 3.2 refers to 1.2 for the same step. In 1.1 the passage to Borel sets rests on the
count in an interval being the limit of "the numbers of sign changes of `f` along dyadic grids"
(lines 126–127), which gives the almost everywhere measurability of the count. A system of
`m ≥ 2` equations has no sign changes to count, so an implementer following the text has no
argument for the measurability of `ω ↦ #{t ∈ B : f t ω = 0}` on a box in `ℝ^m`, and the π-λ step
has nothing to start from.

The smallest change is one sentence in the route of 1.2: for `m ≥ 2` the count in a closed box is
almost surely the increasing limit of the number of closed dyadic subcubes that contain a zero;
"the cube `Q` contains a zero" is the event `min_Q ‖f‖ = 0`, measurable because the paths are
continuous, and almost surely no zero lies on a face of the grid, since a compact piece of a
hyperplane has volume `0` and so mean count `0` by the formula on boxes. The statements of 1.2 and
3.2 are not affected.

## C02 — Two locators into Edelman–Kostlan name the wrong section for the page given

In 5.2 (lines 456–457) the sentence on omitted convergence proofs is cited as "Edelman–Kostlan,
§3.2, p. 10". Page 10 is right, but the remark stands in the text after Theorem 3.1, before §3.1;
§3.2 begins on p. 12 (EdelmanKostlan1995 lines 442–443 and 539). Write "the remark after
Theorem 3.1, p. 10". In 1.2 (line 159), "§4.4 and Theorem 7.1, p. 27" reads as if §4.4 were on
p. 27; it is on pp. 17–18 (EdelmanKostlan1995 line 800). Write "§4.4, pp. 17–18, and Theorem 7.1,
p. 27".

## N01 — The last sentence of the prior-formalization paragraph is undated

"No public Lean development found proves Kac's formula, …" (Scope and ownership, lines 592–595)
reports a search at one moment, while the sentences before it are pinned by commit hashes. Would
read timelessly as "At these commits neither repository proves …".

## Previous findings

- none: the previous review, of `c97e4c4`, had no finding (no R item). Its C01, C02 and N01 are not repaired at this head (the passages are unchanged) and are written again above; no repair introduced a new problem.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1, new Check `φ₀(t) = t`, `S = 1` | `t = 0`, `t ≠ 0`, `B = {0}` | `zeroGram = t²·1 − t² = 0`; `zeroIntensity = 0/(π t²) = 0`, and `0/0 = 0` at `t = 0`; count in `{0}` is `1` for every `a₀`; `∫_B = 0 ≠ 1` | Check true; theorem excluded since Gram not positive | none |
| 2.1 `kacIntensity`, symmetry `ρ(1/t) = t² ρ(t)` | `t ≠ 0, ±1`; `t = ±1`; `t = 0` with `n = 0` and `n ≥ 1` | general: both terms pick up `t⁴`; `t = ±1`: `0 = 0`; `t = 0`, `n ≥ 1`: `ρ(1/0) = ρ(0) = 1/π`, right side `0`; `n = 0`: `0 = 0` | true for `t ≠ 0`; fails at `0` for `n ≥ 1`, as now stated | none |
| 2.1 Check `n = 1` at `t = ±1` | literal definition | `1/(1 − 1)² = 0`, `4·1/(1 − 1)² = 0`, `√0/π = 0`; elsewhere `1/(π(1 + t²))` | true | none |
| 1.2 `fubiniStudyPullback`, citation of §6.3 | supplier's `coordDeriv` against the local copy | both `fderiv ℝ g t (EuclideanSpace.single i 1)`; supplier introduces it in §6.3 and its Conventions | matches | none |
| 5.3 route, measurable versions | `a' k = (a k).mk`; event `E`; `F` off `E` | `ae_all_iff` over countable `k` gives `a' = a` a.s.; `E` is `⋂ⱼ {∑ ofReal(abs(a' k) rⱼᵏ) < ⊤}`, measurable by `Measurable.tsum` in `ℝ≥0∞`; `P(E) = 1` from 5.2; `F = 0` off `E`, analytic for every `ω` | sound; gives `C¹` paths for every `ω`, as the supplier asks | none |
| 5.4 route | radii `rⱼ ↑ ∞`, kernel `e^{st}` | `E` as in 5.3; `∂ₛ∂ₜK·K − (∂ₛK)² = (1 + t²)e^{2t²} − t²e^{2t²} = e^{2t²}`; intensity `e^{t²}/(π e^{t²}) = 1/π` | sound | none |
| Summary, second paragraph | against 1.1 and 1.2 | hypotheses listed (`C²` on open `U`, Gram positive; for systems `q(v, v) > 0`, `G` positive definite) equal those of the two statements | agrees | none |

The rows for the untouched statements stand as in the previous review, of `c97e4c4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GaussianFieldsSupremaAndExcursions §5.4 | yes, on main | yes | `n = D = 1`, `K = 0`, `Φ` the identity: the covariance determinant of `(f t, f′ t)` is `zeroGram`, positive on `U`; `C²` gives `E|f′(s) − f′(t)|² ≤ C|s − t|²`; compact intervals in `U` exhaust a Borel `B` |
| 1.2 | GaussianFieldsSupremaAndExcursions §5.4 | yes, on main | yes | `lintegral_encard_levelSet_gaussian`, unchanged use |
| 1.2 | GaussianFieldsSupremaAndExcursions §6.3 | yes, on main | yes | `coordDeriv` is listed among the definitions of §6.3; body identical to the local copy |
| Layer 1 Dependencies | GaussianFieldsSupremaAndExcursions §§5.4, 6.3 | yes | yes | restates the two needs lines |
| 5.3 | GaussianFieldsSupremaAndExcursions §5.4 | yes | yes | `n = D = 1`; the field `χ F` now has `C¹` paths for every `ω` |
| 5.4 | GaussianFieldsSupremaAndExcursions §5.4 | yes | yes | as 5.3 |

- Source locators checked against the text: the changed passages add none; the two of C02 were read again in Edelman–Kostlan (the remark on p. 10, §3.2 on p. 12, §4.4 on p. 17), and §§3.2.1, 3.2.3 and Theorems 3.1, 7.1 were read beside the changed routes.
- Library declarations opened at the pin: `Measurable.tsum` (applies to `ℝ≥0∞`-valued families over a countable index), `MeasureTheory.ae_all_iff` (`Mathlib/MeasureTheory/OuterMeasure/AE.lean`), `AEMeasurable.mk` (`Mathlib/MeasureTheory/Measure/MeasureSpaceDef.lean`); all exist under the names given.
- Cross-roadmap citations resolved: 6 (table above). Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else; the file did not change since `c97e4c4`.
- Nothing changed outside the folder against the base; no layer or statement was added, removed or renumbered.
- The pull request's title and description still describe this head: no statement, declaration or supplier changed, and the description already names `coordDeriv` with the supplier's §6.3.

Overlap check: read GaussianFieldsSupremaAndExcursions, CharacterizationsOfTheNormalLaw, QuadraticFormsAndMultivariateTests, ShotNoiseAndCampbellTheorem, WilksLambdaAndMANOVA, KalmanFiltering, SeriesOfIndependentRandomVariables; nothing shared (the Kac–Rice formulas and `coordDeriv` are GaussianFieldsSupremaAndExcursions' and are cited).

Source independence: changed passages only: 6 passages compared with 1 source (EdelmanKostlan1995), none shared; the measurability arguments of 5.3 and 5.4 and the new Checks have no counterpart there; largest share EdelmanKostlan1995, 21 of 23 locators; contents not compared again (no layer added, removed or reordered).

Research link: the headline targets are Kac's formula and the general density of Edelman–Kostlan (1995), with their asymptotic constant, and the Shub–Smale count as reproved by Azaïs–Wschebor (2005) through the Rice formula, the method used here; rests on the README's references and both texts as read.

## Not verifiable

- The declaration names, files and commits of google-deepmind/formal-papers and formal-papers-2022 in the prior-formalization paragraph: outside the pinned libraries, not opened.
- Adler–Taylor, Corollary 11.2.2, named in the references through the supplier: not opened; the supplier's statement was read instead.

## Source issues

- **Misprint** in EdelmanKostlan1995 at Theorem 7.1, p. 27: the source says `v` is "any differentiable from `ℝ^m` to `ℝ^{n+1}`", with the noun missing; it should be "any differentiable function"; affects nothing.
- **Misprint** in EdelmanKostlan1995 at §3.2.4, p. 14: the example of an infinite root density writes the frequencies as `v_k = k`; it should be `ν_k = k`, the frequencies of the sum; affects nothing.

## For the human reviewers

- Licence: the README (Scope and ownership, prior formalization) names google-deepmind/formal-papers as proving the interval case of 1.1 and says nothing is copied; the Lean file was not compared with that repository.
- Licence: Azaïs–Wschebor was read in the 2004 copy on M. Wschebor's publication page at `cmat.edu.uy`, and the README cites its pages, not those of the journal (Found. Comput. Math. 5, 125–144).
