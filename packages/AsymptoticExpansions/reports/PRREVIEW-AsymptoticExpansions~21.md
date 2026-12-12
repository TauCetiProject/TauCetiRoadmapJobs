# Review of AsymptoticExpansions (pull request #3508 at 0ff61bb)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1018 changed lines since `1635c47`. Changes are needed on one point of ownership: the quadratic-phase expansion and stationary phase at a nondegenerate critical point (6.3–6.5) are already stated and owned by DispersiveHarmonicAnalysis §§10.1–10.2 on `main`, and this README claims to be their only owner without naming that roadmap. The mathematics of the added sections (4.4a, 5.6–5.9, 6.3–6.5) was recomputed and no statement was found false; the file elaborates with `sorry` as the only warning. There are three small corrections and no format note; which of the two roadmaps should own stationary phase is left for the author and the human reviewers.

## R01 (P2) — The quadratic-phase expansion and stationary phase at a nondegenerate critical point (6.3–6.5) have a second owner on `main`, DispersiveHarmonicAnalysis §§10.1–10.2, which this README does not name while calling itself their only owner

An implementer would find the same theorem planned twice, with two Lean statements and two routes, and no sentence saying which one to prove and which one cites the other.

`TauCetiRoadmap/DispersiveHarmonicAnalysis/README.md` on `main` has, since its Layer 10 was added, §10.1 "Quadratic phases" (line 1052): for a self-adjoint invertible `Q` on a finite-dimensional inner product space and a Schwartz amplitude, the expansion with terms `(j!)⁻¹ (i/(2t))^j (Δ_Q^j a)(0)` and prefactor `(2π/t)^{d/2} |det Q|^{−1/2} e^{iπ sgn Q/4}`, with an explicit remainder. That is the first theorem of 6.3 here term for term (`λ^{−j} ((i/2)^j/j!) (quadDiffOp (Q⁻¹))^j u (0)`), on a general space instead of `Fin m → ℝ`. Its §10.2 (line 1093) states the leading term of stationary phase with remainder `O(t^{−d/2−1})`, the existence of the full expansion, and a version uniform in parameters, with `exists_norm_integral_cexp_mul_sub_le` in its `Suggested.lean` (line 270); the case `k = 1` of `norm_stationaryPhase_remainder_le` here implies that statement on `Fin m → ℝ`. Its Scope lists "Fresnel integrals with quadratic phases in several variables; stationary phase at nondegenerate critical points, with its expansion and its uniform version" as owned (lines 1293–1294) and says that AsymptoticExpansions owns §§6.1–6.2 (line 1326). This head contains that text (main is merged into the branch), yet its Scope says that 5.6–5.9 and 6.3–6.5 "are part of the general methods owned here", the table of owned results lists the expansion of 6.3 under "this roadmap is their only owner" (line 2087), and DispersiveHarmonicAnalysis is named nowhere in the README.

What 6.3–6.5 state and §§10.1–10.2 do not: the explicit coefficients `criticalPointCoeff`, the remainder `C S λ^{−m/2−k}` uniform over amplitudes with `2k + m + 1` derivatives, weighted integration by parts, and the full expansion with parameters. The smallest change gives each object one owner and says so in Scope, naming §§10.1–10.2 and how each statement here differs. DispersiveHarmonicAnalysis consumes §6.1 of this roadmap, so 6.3 cannot simply cite §10.1 without the two roadmaps citing each other. Two arrangements are consistent. (a) This pull request narrows: Layer 6 does not state the quadratic phase and leading-term stationary phase, and the statements that go beyond §10 are appended to Layer 10 of DispersiveHarmonicAnalysis as new units, which may cite 5.6 here for `criticalPointCoeff`. (b) Ownership moves down to this roadmap, which is the supplier of the two: 6.3–6.5 stay, Scope says that §§10.1–10.2 are 6.3 and the case `k = 1` of 6.4 on an inner product space, and a revision of DispersiveHarmonicAnalysis makes its Layer 10 cite them; the description then states that order. In either case the 6.3 row leaves the "only owner" table or is cut down to weighted integration by parts.

## C01 — The pinned Tau Ceti has a non-stationary phase bound with a constant linear in the amplitude's derivative bound, which the Scope paragraph passes over

The last sentences of the Scope paragraph on several variables (lines 2150–2154) say that Tau Ceti's bounds in `TauCeti/Analysis/Fourier/NonstationaryPhase/` have constants depending on the amplitude, and that 6.3 and 6.4 therefore consume QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i). That is true of that directory, but a reader concludes that the pin has no bound of the kind needed. It has one: `TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower` in `TauCeti/Analysis/Fourier/StationaryPhase/AwayFromCritical.lean` gives `‖∫ e^{iφ/s} a‖ ≤ C S |s|^N` for every `C^{N+1}` phase with `δ ≤ ‖Dφ‖` on a compact `K` and derivatives bounded by `M` there, and every `C^N` amplitude vanishing off `K` with derivatives bounded by `S`; `C` depends on `K`, `N`, `δ`, `M` only. It asks for a phase that is `C^{N+1}` on the whole space, so 6.4 would extend `φ` from `U` by a cutoff first.

Since this head's purpose is to name the pinned lemmas that cover route steps, name this one beside §1.3(i) in the routes of 6.3 and 6.4 and in "From Tau Ceti", with the extension step, and correct the Scope sentence to say that this bound exists.

## C02 — The Summary and the Scope paragraph on 4.4a attribute to DLMF §1.14(iii) statements that section does not contain

The Summary says "Layer 4 adds two statements of DLMF §1.14(iii)", the first being Lerch's theorem along a progression, and Scope says that 4.4a "takes from DLMF §1.14(iii) Lerch's uniqueness theorem, the convolution theorem, the rules for integrals and for derivatives with jumps (DLMF 1.14.28), and the inversion integral at jumps". At <https://dlmf.nist.gov/1.14> the subsection has the convolution (1.14.30–1.14.31) and the rule with jumps (1.14.28), but its uniqueness statement is for continuous `f`, `g` with equal transforms, its inversion formula (1.14.20) is for continuous `f` with piecewise continuous `f′`, and it has no rule for the transform of `∫₀ᵗ f` (1.14.24 integrates the transform, which divides `f` by `t`). The body of 4.4a already cites the right sources for these (Arendt–Batty–Hieber–Neubrander and Cohen).

A wording that would be right, in Scope: "4.4a takes from DLMF §1.14(iii) the convolution theorem and the rule for derivatives with jumps (DLMF 1.14.28), and adds Lerch's uniqueness theorem, the rule for integrals and the inversion integral at jumps, which that section states only for continuous functions or not at all"; and in the Summary "Layer 4 adds Lerch's uniqueness theorem and the convolution theorem of DLMF §1.14(iii)".

## C03 — The description says that DispersiveHarmonicAnalysis leaves stationary phase in several variables out of its scope, which `main` contradicts

Under "Nearest owners, Part B" the description has the line "DispersiveHarmonicAnalysis leaves stationary phase in several variables out of its scope." On `main` that roadmap's Layer 10 is "stationary phase and curved hypersurfaces", with §10.1 and §10.2 as described in R01. Once R01 is settled, replace the line by the arrangement chosen, for example "DispersiveHarmonicAnalysis §§10.1–10.2 state the quadratic phase and the leading term of stationary phase; …" followed by which roadmap owns what and, under arrangement (b), the order of the two changes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.4a Lerch, `ae_eq_of_integral_exp_mul_eq` | `f = (1−3t)e^{−t}`, `g = 0`; `f = 1_{{1}}`; `b = 0` | `F(2) = 0`, `F(1) = −1/4`; `F = G = 0`, `f(1) ≠ g(1)`; `b = 0` gives one equation only | holds; a.e. and `b > 0` needed, both present | none |
| 4.4a route for Lerch | supplier lemma at the pin: finite measures on `ℝ≥0`, equality at every `n ∈ ℕ` | `∫ e^{−nx} dμ± = ∫ e^{−(σ+nb)t} u±(t) dt` after `x = bt` | route closes | none |
| 4.4a convolution theorem | `f = 1`, `g = t`; `f = e^{t/2}`, `g = cos` at `z = 1.5 + 0.8i`; `e^{−|t|}` without zero extension | `0.0205074504 − 0.2025058944i`; `0.2243353023 − 0.2997345458i` both sides; `3/4` against `1/4` | holds | none |
| 4.4a derivatives with jumps | `f = 1 + t` on `[0,1)`, `0` after, `z = 1.5 + 0.8i`; `e^{−2t}(1+t)` cut at `1`, `z = 0` | `0.4826528042 − 0.1507056426i` both sides, `0.1717402449 + 0.1694219163i` without jump term; `−0.7293294335` | holds; `λ`-terms cancel as `(z+λ)/(z+λ)` | none |
| 4.4a integration rule, half-plane uniqueness | `σ → Re z`, `g = 1`; `σ → σ′ + 1`, `b = 1` | `e^{−t Re z}` integrable iff `Re z > 0`; `σ′ + 1 ≥ σ` keeps integrability | holds | none |
| 4.4a inversion at jumps | zero extension in AnalyticNumberTheoryPartIII §7.3; `f = 1_{[0,1)}` | `e^{−cu} g` integrable for `c ≥ σ`; limits `1/2` at `t = 1` and at `t = 0` | holds | none |
| 5.6 `criticalPointCoeff` against Hörmander's `L_j` | `f = −iζφ`, `ν = j + μ` | `i^{−j} (−i/ζ)^{j+μ} (−iζ)^μ = (−ζ)^{−j} (−1)^μ` | formula agrees | none |
| 5.6 Checks of `criticalPointCoeff` | exact rational arithmetic on Taylor polynomials | quartic, `ζ = −1`: `1, −3/4, 105/32`; Gaussian amplitude, `ζ = i`: `1, −i/2, −3/8`; `m = 2`: `2, −5/2` | all as stated | none |
| 5.6 `hessianMatrix_spec` | `m = 0`; equality with `BilinForm.toMatrix (Pi.basisFun)` by `ext; simp`; pin lemmas of `Morse/Index.lean` | `0 × 0` determinant `1`, nondegenerate; signature `= sigPos − sigNeg` | holds; `simp` alone does not close it | none |
| 5.7 `integral_cexp_neg_half_quadratic` | `m = 0`; `m = 1`, `H = 1`; `H = [[2,1],[1,2]]`, `c = (1, i)` | `1 = 1`; `√(2π) e^{c²/2}`; `cᵀH⁻¹c = −2i/3`, `2π/√3 = 3.6275987` | holds | none |
| 5.7 quadratic model | `m = 1`, `u = e^{−x²/2}` | `(1 + 1/λ)^{−1/2} = 1 − 1/(2λ) + 3/(8λ²)`; `(½)^j u^{(2j)}(0)/j! = 1, −1/2, 3/8` | holds | none |
| 5.8 Morse lemma in integral form | pin chart: `g = g(a) + ½ D²g(a)(ψ, ψ)`; `H = DψᵀHDψ` | `det Dψ(x₀)² = 1`, so `J(0) = 1`; change of variables needs no integrability | holds | none |
| 5.9 expansion and leading term | quartic at `λ = 400`; double well; `x²/2 + |x|³` at `λ = 10⁴`; `m = 0` | `−0.741961` against `−0.741797`; ratio `2.0077`; `−3.82 → −4`; coefficients `A(x₀), 0, 0, …` | holds; separation and smoothness needed, both present | none |
| 6.3 quadratic phase | `m = 2`, `Q = ±1`, `diag(1,−1)`, `u = e^{−|x|²/2}`; against Hörmander's `(2iω)^{−j}⟨A⁻¹D,D⟩^j` | `2π/(1 ∓ iλ)`, `2π/√(1+λ²)`; `j = 1` term `2π/λ²`; `(−1/(2iω))^j = (i/(2ω))^j` | holds; same formula as DispersiveHarmonicAnalysis §10.1 | R01 |
| 6.3 weighted integration by parts | `k = 0`; `k ≥ 1` where `∇f = 0`; `S < 0` | `‖u‖ ≤ S`, bound `C S`; `0^{2k−j} = 0` forces `D^j u = 0`; `S ≥ 0` in the statement | holds | none |
| 6.4 remainder estimate | derivative count; `x₀ ∉ K`; Check `φ = x₁²/2 + x₁⁴/4 − x₂²/2` at `λ = 640` | `2(k + ⌈m/2⌉) ≤ 2k + m + 1`; all coefficients `0`; `1, −3i/4, −265/32`; `−0.012936 − 0.749844i` | holds | R01 |
| 6.5 parametric form | pin's critical section with `n = ∞`; `φ = (1−y)x²/2`; remainder power | section `C^∞`, unique near `(0,0)`; signature `1` only for `y < 1`; `λ^{−k}` beside prefactor `λ^{−m/2}` as in the source's form | holds | none |
| Scope: Tau Ceti's non-stationary bounds | `exists_forall_abs_pow_mul_norm_integral_le` and `exists_norm_integral_oscillation_le_of_fderiv_lower` at the pin | first: `C` after fixing `a`; second: `C S |s|^N`, `C` free of `a` | sentence true of the directory named, incomplete | C01 |
| Scope: comparison with PositivityOfDirichletSeriesWithKernels §8.1(c), §7.1 | `TauCeti.stationaryPhase_leadingTerm`, `TauCeti.laplaceMethod_multivariate` at the pin | `2n + 2` derivatives, Banach-valued; `2k + m + 1 = 2n + 3` at `k = 1`, `m = 2n`; `f : ℕ → E → ℂ`, global majorant | as described | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4a | ArithmeticDirichletSeriesPartII §0.1a | yes, on main | yes | primitive on `[0, ∞)`, two integrabilities, no condition on `Re s` |
| 4.4a | AnalyticNumberTheoryPartIII §7.3 | yes, on main | yes | bounded-variation form and Dini form both stated |
| 6.3 | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i) | yes, on main (label 1.3 inside §1.1) | yes | imaginary phase, `L¹` norms of `N` derivatives |
| 6.4 | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i) | yes, on main | yes | used away from `x₀` |
| Layer 4 Dependencies | ArithmeticDirichletSeriesPartII §0.1a | yes | yes | |
| Layer 4 Dependencies | AnalyticNumberTheoryPartIII §7.3 | yes | yes | |
| Layer 6 Dependencies | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i) | yes | yes | |
| Excluded material | ArithmeticDirichletSeriesPartII §§0.1–0.1a | yes | yes | boundary only |
| Excluded material | AnalyticNumberTheoryPartIII §7.3 | yes | yes | boundary only |
| Excluded material | PositivityOfDirichletSeriesWithKernels (in RiemannHypothesisForDirichletLFunctions) §§7.1, 8.1, 8.2 | yes, on main | yes | boundary only |
| Excluded material | PseudodifferentialOperators §3.1 | yes, on main | yes | oscillatory integrals by regularization |
| Excluded material | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i) | yes | yes | |
| Scope and ownership | ArithmeticDirichletSeriesPartII §§0.1–0.1a | yes | yes | |
| Scope and ownership | AnalyticNumberTheoryPartIII §7.3 | yes | yes | |
| Scope and ownership | BorelSummabilityAndResurgence §4.2 | yes, on main | yes | `rayLaplace_borelConv`; boundary only |
| Scope and ownership | FractionalCalculusAndMittagLeffler §1.3 | yes, at the head of its open pull request | yes | boundary only, nothing consumed; the description says so |
| Scope and ownership | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i) | yes | yes | |
| Scope and ownership | PositivityOfDirichletSeriesWithKernels (in RiemannHypothesisForDirichletLFunctions) §§7.1, 8.1(c) | yes | yes | boundary only |
| Exact supplier contracts | ArithmeticDirichletSeriesPartII §0.1a | yes | yes | |
| Exact supplier contracts | AnalyticNumberTheoryPartIII §7.3 | yes | yes | |
| Exact supplier contracts | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.1, item 1.3 | yes | yes | |

- Previous review (of `67cde3d`): it had no finding. Its one small correction on untouched text (the Laplace integrand "in exactly this shape") is repaired at this head, which now reads "this shape up to `neg_mul` and `smul_eq_mul`".
- Source locators checked against the text: 5, all in DLMF §1.14(iii) (1.14.27, 1.14.28, 1.14.30, 1.14.31 and the uniqueness statement); the sampled targets 4.4a, 5.6 and 5.8 are the three that fall in the change, and their other locators are under "Not verifiable".
- Library declarations opened at the pins: 14 in Tau Ceti (`LaplaceTransform/Basic.lean`, `LaplaceTransform/Dini.lean`, `Probability/Moments/LaplaceDeterminacy/Basic.lean`, `Analysis/Calculus/Morse/{Basic,Index,LocalNormalForm,CriticalPointContinuation}.lean`, `LinearAlgebra/Matrix/Signature.lean`, `Analysis/Asymptotics/LaplaceMethod/Multivariate.lean`, `Analysis/Fourier/NonstationaryPhase/Parametric.lean`, `Analysis/Fourier/StationaryPhase/{AwayFromCritical,LeadingTerm}.lean`); every statement agrees with what the README says of it.
- Cross-roadmap citations resolved: 21 rows above, none missing. The dependency check prints `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Record against the merge base: no heading removed, 11 added; no layer removed, retitled or renumbered; no Lean declaration removed or restated, 12 added. Nothing is changed outside the folder.
- Elaboration: `lake env lean TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 48 `sorry` warnings and nothing else. The elaborated types of the 12 new declarations were compared with their README statements: no binder lost, generality equal. One-tactic probe: `simp` closes neither `hessianMatrix_spec` nor `ae_eq_of_integral_exp_mul_eq`; nothing is padding.
- Pull request text: the title, the counts (9 theorems, 3 definitions, 39 → 48 `sorry`, 3 + 9 imports, 10 + 47 `#check`s) and the pins agree with the head; the one sentence the head and `main` contradict is C03. The two other open pull requests that change this README merge cleanly with this branch.
- Downstream use: Lerch's theorem, 4 clauses: integrability at `σ` → `IntegrableOn` on `Ioi 0` (Mathlib); progression `σ + nb`, `b > 0` → hypothesis `h`, `hb`; a.e. equality on `(0, ∞)` → `volume.restrict (Ioi 0)`; proof input → `TauCeti.Measure.ext_of_forall_integral_exp_neg_natCast_mul_eq`.
- Downstream use: Laplace's method at an interior minimum, 6 clauses: open `U`, interior `x₀` → Mathlib; positive definite Hessian → `hessianMatrix` (5.6), `Matrix.PosDef`; uniform separation → `hsep`; integrability at `λ₀` → `hint`; scale and expansion → `HasAsymptoticExpansion` (1.1); coefficients → `criticalPointCoeff` (5.6).
- Downstream use: stationary-phase remainder, 6 clauses: compact `K ⊆ U` → Mathlib; nondegenerate critical point → `hessianMatrix` (5.6), `det ≠ 0`; no other critical point on `K` → `hiso`; signature → `Matrix.signature` (Tau Ceti); coefficients → `criticalPointCoeff`; non-stationary part → QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i). The quadratic model it rests on has two providers (R01).

Overlap check: read TurningPointsAndUniformAiryExpansions, PositivityOfDirichletSeriesWithKernels, SpecialFunctionsAiry, and, by object, DispersiveHarmonicAnalysis, ArithmeticDirichletSeriesPartII, AnalyticNumberTheoryPartIII and BorelSummabilityAndResurgence; the quadratic-phase expansion and stationary phase at a nondegenerate critical point are shared with DispersiveHarmonicAnalysis §§10.1–10.2, whose text on `main` owns them (R01); Lerch's theorem and the Laplace convolution theorem for functions have no other owner; `HasLaplace` and the derivative rule are ArithmeticDirichletSeriesPartII's, pointwise inversion AnalyticNumberTheoryPartIII's, holomorphic phases on `ℂ^n` and the normalized Laplace limit PositivityOfDirichletSeriesWithKernels'.

Source independence: changed passages only; 5 passages of 4.4a compared with 1 source (DLMF §1.14(iii)), none shared beyond the formulas 1.14.28 and 1.14.30; largest share in the changed passages Hörmander, 18 of 49 source mentions, not readable; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: 5.9 and 6.3–6.5 are the Laplace and stationary-phase theorems of Wong 1989 (Ch. IX) and Hörmander 1983 (Theorems 7.7.1–7.7.6), in the form Zworski 2012 uses in semiclassical analysis; DispersiveHarmonicAnalysis Layer 10 and PositivityOfDirichletSeriesWithKernels §8.1 use neighbouring forms. Rests on the README's references and those roadmaps' text.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I* (Theorems 7.7.1, 7.7.5, 7.7.6, Lemma 7.7.3, (3.4.1)″, Theorem 7.6.1, with pages): paywalled, no legal copy found; the coefficient formula of 5.6 and the derivative count of 6.4 were checked as mathematics.
- Zworski, *Semiclassical Analysis* (Theorems 3.1, 3.13, 3.16): the address tried on the author's page returns no file.
- Wong (Chapter IX, (2.7), Theorem 3, (5.2)–(5.3), Exercise 5), Grigis–Sjöstrand (Proposition 2.3, (2.4)–(2.6)), Arendt–Batty–Hieber–Neubrander (Propositions 1.6.4, 1.7.2, Corollary 1.6.5, Theorem 1.7.3) and Cohen (Theorem 2.1, (2.14)): paywalled books, no legal copy found.
- The paragraph on `lean-DLMF` at commit `621d29d1` under "Prior formalization": the repository was not opened in this review.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported 19 hits on README lines 896–897, 1098–1099 and 1112–1113; all are inside fenced `text` blocks indented under a list item, where `^{…}` and `_{…}` are code.

## Source issues

- none

## For the human reviewers

- Scope: DispersiveHarmonicAnalysis §§10.1–10.2 on `main` and 6.3–6.5 of this pull request plan the same quadratic-phase and stationary-phase theorems; DispersiveHarmonicAnalysis already consumes §6.1 here. Which roadmap owns them (R01, arrangements (a) and (b)) is to be decided.
- Not tested: Hörmander's volume has the largest share of the locators in this pull request's passages (18 of 49 mentions) and could not be read; the wording of 5.6–5.9 and 6.3–6.5 was not compared with it.
