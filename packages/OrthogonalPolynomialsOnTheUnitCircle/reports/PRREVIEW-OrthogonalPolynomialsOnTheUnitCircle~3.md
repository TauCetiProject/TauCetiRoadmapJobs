# Review of OrthogonalPolynomialsOnTheUnitCircle (pull request #3502 at 6519e83)

**Verdict:** accepted

**Summary.** Accepted on a full re-review: every statement of the README and of `Suggested.lean` was recomputed on examples and none was found false, the conventions (conjugation in the Verblunsky coefficients, the size index of the Toeplitz determinants, the block offsets of the CMV factors, the range `n ≥ m` of the exact strong theorem) agree with the Lean definitions, and the declarations the head now takes from the pinned Tau Ceti exist there with the statements the routes use. There is one small correction (a sentence of *Beyond this roadmap* says no roadmap provides trace-class determinants, and one on main does) and two format notes, none blocking. Four of the five book sources could not be read, which is for the human reviewers to weigh.

## C01 — A roadmap on main plans the determinants that *Beyond this roadmap* says nobody provides

The entry on the general strong Szegő theorem (README line 982) says the proofs "use determinants `det(I + K)` of trace-class perturbations of the identity on the Hardy space, which no library or roadmap provides". A reader planning that theorem would conclude the determinant theory has to be built from nothing. RandomMatrices §8.3, on main, plans it: on the operator-ideal carriers it builds "the trace-class integral-operator and Fredholm-determinant theory: summability, the trace functional, exterior powers, determinant series, continuity in trace norm", and PainleveEquations (its supplier list) consumes that part as a generic operator-theory prefix. The pinned Tau Ceti has no such determinant, so "no library" stands.

The smallest change: say that the determinant itself is planned in RandomMatrices §8.3, and name what is still missing for the strong theorem (for instance that the relevant products of Hankel operators on the Hardy space are trace class for the symbol class, and the determinant identity built on them).

## N01 — The route of 4.4 does not say what reflection does to a zero at the origin

"Reflecting zeros inside the disc" (README line 719) has no meaning for a zero at `0`. The statement is true there (for `p = z`: `w = 1`, `L = 0`, both sides are `1` for every size `n ≥ 1`); the route would be complete with a clause that a factor `z` has modulus one on the circle and is dropped, which lowers the degree.

## N02 — The locator for uniqueness in 2.2 points at the theorem after it

2.2 cites "Simon, Theorem 2.3, §2" for uniqueness (README line 307). Simon's Theorem 2.3 states only that the map to coefficient sequences is onto; that it is one-to-one is the paragraph before the theorem (simon lines 258–264). "Simon, §2, the paragraph before Theorem 2.3" would be exact.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `monicOP_monic_and_orthogonal`, `polyInner_monicOP_le` | two atoms (0.6, 0.4), `n = 1..4`; zero measure | `max_k |⟨zᵏ, Φₙ⟩|` ≤ 1e-16; zero measure gives `Φₙ = Xⁿ`, all inner products `0`; `‖P‖² = ‖Φₙ‖² + ‖P − Φₙ‖²` | holds without nontriviality; Simon (2.10), §2 | none |
| 1.2 `monicOP_succ` | exponential example, `½m + ½δ₁`, complex weight, `n < 14`; two atoms | residual ≤ 2.6e-16 in both forms; two atoms: 1.4e-16 at `n ≤ 2`, 0.282243 at `n = 3` | holds; Simon (2.17), (2.27) at simon lines 208, 270 | none |
| 1.3 `norm_verblunsky_lt_one_and_polyInner` | same three measures; `½m + ½δ₁` in closed form | `|‖Φₙ‖² − ∏(1 − |αⱼ|²)|` ≤ 2.2e-16; `αₙ = 1/(n+2)`: 0.5, 0.3333, 0.25 | holds; Simon Theorem 2.1, simon lines 217–230 | none |
| 1.4 `norm_lt_one_of_isRoot_monicOP` | `Φ₇` of `½m + ½δ₁` and of the exponential example; `n = 0` | largest root modulus 0.967689763901 and 0.248244872837; `Φ₀ = 1` has no root | holds; Simon Theorem 4.1, simon line 443 | none |
| 1.5 `det_toeplitzSection_circleMoment` | sizes 0, 1, 2, 7, three measures | exponential: 1, 1, 0.674617829886915, 0.0747878038684892 both sides; `½m + ½δ₁`: 0.75, 0.0625 | holds; size-`n` index right against Simon (8.1), which is size `n + 1` | none |
| 2.1 `isSchurFunction_measureSchur`, `schurParam_measureSchur` | `δ_ζ`; power series of `measureSchur`, `n < 8`, three measures | `f ≡ conj ζ`; `f(0) = conj c₁ = α₀`; `max |γₙ − αₙ|` = 1.7e-16, 4.2e-17, 1.0e-16 | holds; Simon (2.4)–(2.5), Theorem 3.1 at simon lines 135–139, 356 | none |
| 2.1 `schurParam` over `TauCeti.schurStep` | definition at the pin against NevanlinnaPickInterpolation's | pin: `dslope f 0 z / (1 − conj(f 0) f z)`; roadmap: same quotient for `z ≠ 0`, `deriv f 0/(1 − |f 0|²)` at `0` | same function | none |
| 2.2 `eq_of_verblunsky_eq`, `exists_verblunsky_eq`; moment target | complex weight | `c₁ = conj α₀`; `c₂ − (conj(α₁)(1 − |α₀|²) + conj(α₀)²)` = 0; unconjugated form off by 0.569183100195 | holds; Simon (3.12) with conjugate moments, simon lines 157, 426 | none |
| 2.3 `norm_verblunsky_of_card`, `existsUnique_verblunsky_finite` | two atoms; three atoms; measure on fewer points; `N = 0` | `α₁ = −i`; `|α| = 0.2671, 0.2857, 1`; fewer points force `|α_M| = 1` for `M < N`; `μ = δ_{conj α₀}` | holds; Simon Theorem 2.1 with `n = N + 1` points | none |
| 2.4 `verblunsky_bernsteinSzego`, `tendsto_integral_bernsteinSzego` | exponential example, `n = 2`; `arcMeasure` | mass without the factor `‖Φ₂‖²`: `1/0.645452 = 1.54930`; `Φₙ = zⁿ` gives `arcMeasure` | holds; Simon Proposition 4.2, Theorem 4.3, simon lines 451–482 | none |
| 3.1 `christoffelDarboux`, `christoffel_eq` | `n = 4`, `z = 0.3 + 0.4i`, `ζ = −0.5 + 0.2i`; `ζ = 0.5 + 0.2i` | `|LHS − RHS|` ≤ 6.7e-16; `1/K = 0.920758369923553`, attained by `K/K(ζ)` with the same value | holds; Simon Theorem 2.5, simon line 324 | none |
| 3.2 `paraOP_roots` | complex weight, `n = 3`, `β = e^{1.1i}` | four roots of modulus 1; weights 0.31428, 0.49250, 0.15108, 0.04215; error 3.2e-16 for `|k| ≤ 3`, 0.516819 at `k = 4` | holds; Simon's paragraph on paraorthogonal polynomials, simon lines 646–655 | none |
| 3.3 `cmvMatrix_unitary`, `integral_cmvBasis`, `charpoly_cmvMatrix` | Lean index formulas, `i, k < 6`; sizes 1, 2, 3, 5 | `C₀₀ = conj α₀`, `C₀₁ = conj(α₁)ρ₀`; Gram and representation errors ≤ 2.3e-16; unitarity 2.2e-16; `|det(z₀ − C⁽ⁿ⁾) − Φₙ(z₀)|` ≤ 1.6e-16 | holds; Simon (5.1), (5.6)–(5.8), Theorem 5.3 | none |
| 4.1 `tendsto_verblunskyProd`, `tendsto_verblunskyProd_zero` | exponential example; `½m + ½δ₁`; weight 2 on a half circle; finite support | `∏_{j<30} = 0.6437512260551291`, `1/I₀(1.4) = 0.643751226055129`; `(n+2)/(2(n+1)) → ½`; products 0.0422, 0.00135 at `n = 5, 10`; factor `1 − |α_N|² = 0` | holds; Simon Theorem 8.1, simon line 961 | none |
| 4.2 `polynomial_dense_iff` | `arcMeasure`; `½m + ½δ₁` | `∑|αₙ|² = 0` and `z⁻¹ ⊥` polynomials; `∑ (n+2)⁻² < ∞`, distance `√½ > 0` | holds; Simon Theorem 2.2, simon lines 234–256 | none |
| 4.3 `tendstoLocallyUniformlyOn_reversedPoly`, `tendsto_christoffel` | exponential example, `z = ζ = 0.5 + 0.2i` | `φ₂₉*(z) = 0.8696967246770884 − 0.12255931051559303i = 1/D(z)`; `christoffel` at `n = 28`: 0.9204125998282279, limit 0.9204125998282282 | holds; Simon (8.10), Theorem 8.4, simon lines 1011–1035 | none |
| 4.4 `det_toeplitzSection_mul_exp_of_polynomial` | `p = c`; `p = z − a`, `|a| > 1`; `0.7(z−2)(z−3−i)`; a zero inside; `p = z` | `1 = 1`; size 1: `|a|²/(|a|² − 1)` both sides, size 0: `1`; 2.043422733077906 from size 2, 1.9923 at size 1; 1.2378436674949 from size 3 | holds, `n ≥ m` sharp; Nikolski unread | N01 |
| 4.3 boundary-values route, `TauCeti.HardySpace.exists_eqOn_diskFunction_of_harmonic_majorant` | signature at the pin | holomorphic `F`, harmonic `u` on the disc, `‖F‖² ≤ u` give `x` with `F = x.diskFunction` and `‖x‖² ≤ u 0` | states what the route uses | none |
| 4.1 route, `TauCeti.exists_ultrafilter_tendsto_integral_of_isTightMeasureSet` | signature at the pin | filter `l`, tight `S` of mass `≤ C`, frequently in `S`: ultrafilter `U ≤ l`, finite limit, integrals of bounded continuous functions converge | matches the README's description; mass bound `2 − log P` recomputed | none |
| *Beyond this roadmap*, trace-class determinants | RandomMatrices §8.3 on main; pinned Tau Ceti | §8.3 plans trace functional, exterior powers, determinant series, trace-norm continuity; the pin has no such determinant | "no roadmap" false | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | NevanlinnaPickInterpolation §§2.1, 2.3, 2.4 | on main | yes | §2.1 defines the parameters and proves they form a Schur sequence; §2.3 existence for every Schur sequence; §2.4 the finite-Blaschke criterion |
| 2.2 | NevanlinnaPickInterpolation §§2.3–2.4 | on main | yes | a sequence in the open disc is a Schur sequence; its function is no finite Blaschke product by §2.4 |
| 2.3 | NevanlinnaPickInterpolation §§2.3–2.4 | on main | yes | a sequence stopping at `N` gives a finite Blaschke product of degree `N` |
| 2.3 | PositiveDefiniteSequencesAndToeplitzForms §5.3 | on main | yes | moments `|k| < N` with a section of size `N` not positive definite determine a finite measure; used with size `N + 2` |

- Previous review: it had no finding, small correction or format note, so nothing was owed; the change since its head replaces five copied definitions by the pinned Tau Ceti's and three proved steps by pinned declarations, all checked above.
- Source locators checked against the text: 31, all in Simon (arXiv:math/0502485v1): (2.4)–(2.5), (2.9), (2.10), (2.17), (2.27), (2.30), (3.6)–(3.7), (3.12), (5.1), (5.3), (5.5)–(5.8), (8.1), (8.10), (8.11), Theorems 2.1–2.5, 3.1, 4.1, 4.3, 5.2, 5.3, 8.1, 8.4, 8.5, Propositions 4.2, 5.1, Corollary 8.3, the paraorthogonal paragraph; all agree except N02.
- Library declarations opened at the pin: `TauCeti.schurStep` and `TauCeti.IsSchurFunction` (`TauCeti/Analysis/Complex/Pick/Schur.lean`), `TauCeti.schurUnstep` (`Pick/InverseStep.lean`), `TauCeti.toeplitzSection` (`PositiveDefinite/Toeplitz.lean`), `MeasureTheory.Measure.circleMoment` (`PositiveDefinite/CircleMoment.lean`), `TauCeti.circleDensityMeasure` (`MeasureTheory/Group/Circle.lean`), `TauCeti.hardySubmodule` (`Fourier/Hardy/Basic.lean`, on `AddCircle 1`); all 48 `#check` lines elaborate and their printed types were read.
- Cross-roadmap citations resolved: the four rows above, and the scope mentions RandomMatrices §5.4, DiracScatteringAndNonlinearFourierTransform §§2.4, 6.8, ConformalMappingPartII §§3.1–3.3, SpecialFunctionsOrthogonalPolynomialsGeneral, ToeplitzOperators (in OperatorTheory) on main; StationaryTimeSeriesAndLinearPrediction §§1.2, 2.1 and AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials at their open heads.
- Duplication: no declaration on Verblunsky coefficients, Szegő's theorem, CMV matrices, Christoffel functions or orthogonal polynomials on the circle in the pinned Mathlib or Tau Ceti.
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 26 `sorry` warnings and no error; no `set_option`, no sorry'd data, no `variable` line, so no binder can be lost (the 47 elaborated types were compared with the README statements). One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`): none of the 26 theorems closes. Every headline of the Summary is stated in Lean.
- The pull request's text: the counts (26 theorems, 26 `sorry`, 20 owned definitions and one copy), the eight Tau Ceti imports, the pins and the supplier list agree with the head; no correction.
- Downstream use: Szegő's theorem (Summary; 4.1), 5 clauses: probability measure on `Circle` → Mathlib; weight → `weight` over `arcMeasure` (Tau Ceti `circleDensityMeasure`); Szegő condition → `SzegoCondition`; `αₙ` → `verblunsky` (1.2); the limit → `tendsto_verblunskyProd`, in Lean.
- Downstream use: Verblunsky's theorem (Summary; 2.2–2.3), 4 clauses: nontrivial probability measure → `IsNontrivial`; coefficient map → `verblunsky`; bijection onto the open-disc sequences → `eq_of_verblunsky_eq`, `exists_verblunsky_eq`; finite support → `existsUnique_verblunsky_finite`, all in Lean.
- Downstream use: the exact strong theorem (Summary; 4.4), 4 clauses: polynomial without zeros on the circle → Mathlib; Toeplitz determinant → Tau Ceti `toeplitzSection`, `circleMoment`; Fourier coefficients → `circleFourier`; identity for `n ≥ m` → `det_toeplitzSection_mul_exp_of_polynomial`, in Lean.

Overlap check: read NevanlinnaPickInterpolation, PositiveDefiniteSequencesAndToeplitzForms, DiracScatteringAndNonlinearFourierTransform, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, StationaryTimeSeriesAndLinearPrediction, SpecialFunctionsOrthogonalPolynomialsGeneral; nothing shared (each leaves orthogonal polynomials on the circle and Szegő theory out of scope or assigns them to a roadmap on the circle; Schur functions and Toeplitz sections are owned there and consumed here).

Source independence: 8 passages compared with 1 source (Simon), none shared beyond formulas and phrases of four words; largest share Simon, 57 of 138 named locators; contents compared with Simon: independent (Layer 1 draws on its §§2, 4, 8; Layer 2 on §§2–4; Layer 3 on §§2, 5; Layer 4 on §§2, 8). Golinskii, Khrushchev, Ismail and Nikolski could not be read, so wording and contents were not compared with them.

Research link: Layers 2–4 are the base of the theory surveyed by Simon (2005) that Rakhmanov's theorem, the Szegő mapping, the Killip–Simon and Denisov–Rakhmanov theorems and Toeplitz-determinant asymptotics for the circular unitary ensemble build on; rests on the README's *Beyond this roadmap* and *Downstream consumers* and on Simon §§7–11.

## Not verifiable

- Golinskii 2020 (chapter in the *Encyclopedia of Special Functions*): the sources service found no legal copy; every Golinskii locator (pp. 200–223) is unverified.
- Khrushchev 2008, Ismail 2005 and Nikolski 2020: the publisher's pages are the only copies and are not open; Khrushchev's Theorems 8.2, 8.20–8.21, 8.34–8.37, 8.43 and (8.90)–(8.100), Ismail's Theorems 8.5.1, 8.5.2, 8.5.4 and Nikolski's §§5.6–5.7 with Exercises 5.7.4–5.7.5 are unverified. The route of 4.1 was checked step by step as mathematics, and 4.4 by computation.
- Böttcher–Silbermann 2006, §10.4: not fetched (paywalled); cited only in *Beyond this roadmap*.
- The README's Checks state agreement to 50 digits; they were recomputed here in double precision (about 15 digits) only.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as heading no declaration; it heads the block of `#check` lines that pin the library declarations of the supplier contracts, which is what such lines are for.

## Source issues

- **Misprint** in Simon 2005 (arXiv:math/0502485v1) at the sketch of Theorem 8.1, §8: the source says the mean of `log |Φₙ*|` over the circle equals 1; it should be 0, since `Φₙ*(0) = 1` and `Φₙ*` has no zeros in the disc; affects nothing.
- **Misprint** in Simon 2005 (arXiv:math/0502485v1) at the proof of Theorem 4.3, §4: the source cites Theorem 2.3 for the equality of the earlier coefficients and "Proposition 4.3" for the orthogonality; it should be Theorem 2.4 (Geronimus) and Proposition 4.2; affects nothing.
- **Misprint** in Simon 2005 (arXiv:math/0502485v1) at Theorem 2.5, (2.32), §2: the source writes the summand with index `n` under a sum over `j`; it should be the conjugate of `ϕⱼ(ζ)` times `ϕⱼ(z)`; affects nothing.

## For the human reviewers

- **Not tested.** Golinskii (32 mentions), Khrushchev (29), Nikolski (14) and Ismail (6) could not be read; wording and arrangement were compared with Simon's survey only (57 mentions, the largest share).
- **Scope.** The README keeps a section "Beyond this roadmap" (line 974) listing the general strong Szegő theorem, Rakhmanov's theorem and the Szegő mapping as outside this roadmap; whether such a section belongs in a README is yours to decide.
