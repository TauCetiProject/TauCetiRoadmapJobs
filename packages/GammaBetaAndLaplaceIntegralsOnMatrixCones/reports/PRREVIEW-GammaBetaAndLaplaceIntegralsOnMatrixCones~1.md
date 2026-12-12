# Review of GammaBetaAndLaplaceIntegralsOnMatrixCones (pull request #5488 at d16b10f)

**Verdict:** needs changes

**Summary.** Changes are needed, for two false sentences in proof routes; every stated theorem, constant and Check that I recomputed is correct. The route for the holomorphy of the tube logarithm (4.1) rests on a function that is not holomorphic, and the route of 3.5 gives the action of right multiplication on the Gram matrix with the factors transposed. There are four small corrections and one format note, none blocking. Three points are left for the human reviewers: the stated prior formalizations, the unread main source, and the companion roadmaps that do not exist yet.

## R01 (P2) — The route for the holomorphy of `tubeLogDet` in 4.1 claims that a non-holomorphic function is holomorphic in `Z`

An implementer who follows the route is asked to prove something false, and the target `analyticOnNhd_tubeLogDet` is left without a working route. The route of 4.1 (lines 574–577) says: "The sum over the roots of the characteristic polynomial is a symmetric function of the `τ`, holomorphic in `Z` where the roots stay in the half-plane". The `τ` are the eigenvalues of `S⁻¹T`, and `S`, `T` are the real and imaginary parts of `Z`, so the coefficients of that characteristic polynomial are not holomorphic in `Z`, and neither is the sum. At `m = 1` the sum is `log(1 + it/s) = Log z − log(Re z)`, whose `∂/∂z̄` is `−1/(2 Re z) ≠ 0`. In general the sum is `tubeLogDet Z − log Δ(S)`, and `log Δ(S)` is real and not constant. The statement itself is true.

The smallest repair keeps the Cauchy-integral argument and applies it to `Z` itself. For `Z = S + iT` in the tube and a unit eigenvector `v` with eigenvalue `μ`, `Re μ = vᴴ S v > 0`, so the roots of `det(ζ − Z)`, whose coefficients are polynomials in `Z`, stay in the right half-plane, and `F(Z) = Σ_μ Log μ` is holomorphic on the tube with `exp F = det Z`. The same integral with the coefficients of the characteristic polynomial of `S⁻¹T`, which are continuous in `(S, T)`, shows that `tubeLogDet` is continuous. Two continuous logarithms of `det Z` on the convex tube that agree at `Z = I` (both are `0`) are equal, so `tubeLogDet = F`. At `m = 1` this reads `log s + Log(1 + it/s) = Log(s + it)`, the first Check of 4.1.

## R02 (P2) — In the route of 3.5, right multiplication `A ↦ A C` acts on `X = Aᴴ A` by `Cᴴ X C`, not by `C X Cᴴ`

The route of 3.5 (line 525) says "Right multiplication `A ↦ A C` acts on `X` by `C X Cᴴ`". Since `(A C)ᴴ (A C) = Cᴴ (Aᴴ A) C`, the action is `X ↦ Cᴴ X C`. At `X = I` and `C = [[1, 1], [0, 1]]` over `ℝ` the two differ: `Cᴴ X C = [[1, 1], [1, 2]]` and `C X Cᴴ = [[2, 1], [1, 1]]`. The argument is unaffected, because 2.2 applies to the congruence by `Cᴴ` with the same Jacobian `|det C|^(2h)`. Write "acts on `X` by `Cᴴ X C`, the congruence of 2.2 by `Cᴴ`".

## C01 — The sentence on `coneGammaVec` in Conventions can be read as saying that the cone gamma function is entire

Conventions (lines 82–83) says the product is "meromorphic in each `sⱼ` and entire as a function never needs continuation". The function has poles at `sⱼ = θ(j − 1) − k`, `k = 0, 1, …` (at `m = 1` it is `Γ`), and the Check of 3.1 on `coneGamma_add_one` at `a = 0` depends on that. The intended meaning seems to be: "defined as this product, hence meromorphic in each `sⱼ`, so no analytic continuation of the integral is needed".

## C02 — The companion roadmaps that Scope and ownership gives Riesz distributions to do not exist yet

Scope and ownership (lines 774–776) and "Beyond this roadmap" (lines 878–879) say that Riesz distributions, Gindikin's positivity theorem and the fractional integrals "belong to the companion roadmap on Riesz distributions", and "Downstream consumers" names five companion roadmaps as users. None of them is on main, in an open pull request or among the board's packages (I searched all three for Riesz distributions on cones, zonal polynomials, and hypergeometric and Bessel functions of matrix argument). A reader looking for the owner finds nothing. Say that these subjects are outside this roadmap and planned, and that the five consumers are planned roadmaps.

## C03 — The determinant law of 1.1 is a statement about every Euclidean Jordan algebra, and nothing later in this roadmap uses it

No `*Needs:*` line of Layers 2 to 4 lists 1.1: the Jacobians of Layer 2 come from Tau Ceti's determinant lemmas for congruence, and "How to read the build" names 1.1 only as the conceptual source of the exponent `h`. The statement is in the generality of EuclideanJordanAlgebras, which is on main and does not state it (its §§2.4, 3.1 and 6.1–6.2 give every input, and neither open revision of that roadmap adds it). A reader of that roadmap will not look for it here. Would you either add it to EuclideanJordanAlgebras in this pull request, as a new section at the end of its Layer 6 (it needs §6.2), and cite it from here, or keep it and add one sentence to 1.1 saying that it belongs with that roadmap's Layer 6? The second keeps `Suggested.lean` as it is.

## C04 — Two of the statements counted as headlines are short consequences of Mathlib lemmas

`charpoly_sqrtConj_swap` is three rewrites with `Matrix.charpoly_mul_comm` and `CFC.sqrt_mul_sqrt_self`, and `coneGamma_add_one` is `Complex.Gamma_add_one` under a product; both are proved in the file, so they ask an implementer for nothing. Conventions calls the five proved statements "API of the owned definitions", which fits the other four but not `charpoly_sqrtConj_swap`, which concerns no definition of this roadmap. The description counts both among the 31 headlines. Would you mark these two as sanity checks, in Conventions and in the description's count?

## N01 — Scope and ownership refers to a pull request by its title

Lines 768–771 cite "The pull request *Add Dunkl–Laplace injectivity and inversion interfaces*", which a reader cannot resolve once it is merged or closed. The description already names it; in the README, cite JackIntegralTransforms §2.3 once it is on main, or keep only the sentence that 4.1 and 4.2 are the matrix statements.

## Questions for the author

- 1.1 cites Faraut–Korányi, Proposition III.4.2 (i), for both `det(P(x) y) = det(x)² det(y)` and `Det P(x) = (det x)^(2n/r)`. Are these the two separate items (i) and (ii) of that proposition? I could not read the book, so I could not check which item is which.
- The Gindikin locators give pages 22 and 24–25 of the English translation. In the Russian original the same results are on pages 25 and 27–28, which fits a shift of three pages; can you confirm the English pages from the translation itself?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 determinant law, `det_quadratic_frame` | `ℝ`; real `2 × 2`; complex `2 × 2`; zero ring | `x²y`; `43.75 = 5²·1.75`; `37.5 = 5²·1.5`; rank 0, empty products `1 = 1` | holds | none |
| 1.1 `det_linearMap_quadratic` | real `2 × 2` `X = diag(2,3)`; complex `diag(2,1)`; route's root-of-unity step | `216² = 6⁶`; `16 = 2⁴`; `f^(2n) = g^(2n)` over `ℝ` forces `f = ±g`, sign `+` at `x = e` | holds | none (C03 on placement) |
| 1.2 `charpoly_sqrtConj_swap` | `m = 1`; `X = diag(1,0)`, `Y` all ones | `T − xy`; both `T² − T`; `XY ≠ YX` | holds, proved in file | C04 |
| 1.3 decomposition and generalized powers | `[[4,2],[2,3]]`; `[[2,i],[−i,2]]`; `s = (0.8, −0.5)` lower and upper `T` | `4^(s₁−s₂) 8^(s₂) = 4^(s₁) 2^(s₂)`; `T Tᴴ = X`; differences `0`, `0.9282` (ℝ), `0`, `0.6719` (ℂ) | holds | none |
| 2.1 coordinate measure | `m = 1, 2`, both fields | factor `2^(−(n−m)/2)`: `1`, `2^(−1/2)`, `1/2`; `log 4 = 2 log 2` | holds, proved in file | none |
| 2.2 congruence, inversion, invariance | `m = 1`; real and complex `2 × 2` Checks | `|−2|³ = 8`, `5⁻³ = 0.008`; `|2 + 1.5i|⁴ = 39.0625`, `5⁻⁴ = 0.0016`; `Δ⁻² dX ↦ Δ⁻¹ dY` control | holds | none |
| 2.3 triangular coordinates (touched by 3.1) | `m = 1`; real `m = 2` by hand | `dx = 2t dt`; `∂(x₁₁,x₂₁,x₂₂)/∂T = 4 t₁₁² t₂₂`; Lean exponent `1 + d(m−1−i)` zero-based agrees | holds | none |
| 2.4 spectral constant | `m = 1, 2, 3`; `exp(−tr X⁴)` at `m = 2`; general real `m`; RandomMatrices §5.2 at `n = 2` | `1, π, 19.739` (ℝ), `1, π, 15.503` (ℂ); `3.44777` both sides (ℝ), `3.48943` (ℂ); `π^((m²+m)/4)/∏Γ(j/2)` both; `2/π`, `1/(2√π)` | holds | none |
| 2.5 logarithmic coordinates | `u = (0.9, −0.4)`, `(1.1, 0.3, −0.8)`; exponent count | `1.3934951`, `1.9418285`, `2.0888189`, `4.3631645` on both sides; `θ(m−1) + 1 − h = 0` | holds | none |
| 3.1 gamma integral and convergence | exponent of `tᵢᵢ`; `m = 2` values; `m = 0` | `2(sᵢ − θ(i−1)) − 1`; `1.834811`, `1.685387`, `4.712389` (ℝ); `3.916881`, `2.550605`, `6.283185` (ℂ); `1` | holds | C01 on wording |
| 3.2 beta integral, both forms | scalar and vector `m = 2`; scaled at `[[2,1/2],[1/2,1]]`; derivation | `0.0035259467`, `0.0082461406`, `0.017629136`, `0.2136363`; `Δ_(p+q−2h)(X) Δ(X)^h = Δ_(p+q−h)(X)` | holds | none |
| 3.3 substitution and second kind | `m = 1`; control `e^(−t)`; exponent bookkeeping | `dt = (1−u)⁻² du`; `1` against `0.5963`; `Δ(T)^(a−h) Δ(I+T)^(−(a−h)−(b−h)−2h)` | holds | none |
| 3.4 Dirichlet integral | `m = 1`, `k = 2`; `m = 2`; `k = 0` | `0.0210904`; `7.30351·10⁻⁶`; `1 = 1` with one-point simplex | holds | none |
| 3.5 polar coordinates | `m = l = 1`; `m = 1, l = 2`; moments; `m = 0`; Tau Ceti Gram density at `l = m`, `ℂ` | `x^(−1/2)/2` twice; `π Γ(t+1)` both; `0.51802 … 3.2212` as stated; `g = g`; `π^(m(m+1)/2)/∏(i−1)!` both | statement holds | R02 on the route |
| 4.1 tube logarithm, holomorphy, uniqueness | `m = 1`; two `2 × 2` Checks; `arctan` control; `∂/∂z̄` of the route's sum | `Log(s+it)`; `15.25 − 3i`, `−1.75 + 14i` by hand; `3.948 > π`; `−1/(2 Re z) ≠ 0` | statements hold | R01 on the route |
| 4.2 inversion constant | `m = 1`; Gaussian at `m = 2`; general derivation | `1/(2π)`; `(2π)^m π^(n−m) · 2^(n−m)/(2π)^n = 1`; frequencies `ξ = (t_diag, 2 t_off)`, `dξ = 2^(n−m) dT` | holds | none |
| 4.3 powers under the transform | `m = 1`; substitution `X = L Y Lᴴ`; real points of the strip | `Γ(a) z^(−a)`; `tr(S X) = tr Y`, `Δ_s(L Lᴴ) = Δ_s(S⁻¹)`; `Δ(S)^(−a)` both | holds | none |
| 4.4 convolution | `m = 1`; powers `Δ^(a−h)/Γ_m(a)` | `x` against `∞` in the control; `Δ(Z)^(−a) Δ(Z)^(−b) = Δ(Z)^(−a−b)` | holds | none |
| Lean signatures against the README | all 32 theorems; `theta ℝ`, `theta ℂ`; `laplace_detPow` at `ℂ`, `integral_vectorPower` at `ℝ` | `1/2`, `1` by `simp`; both instantiate with instances found; `↑m − 1` is real subtraction | agree | none |

- Downstream use: gamma integral of the cone (3.1; Summary and Downstream consumers), 6 clauses: carrier `Herm 𝕜 m` → Conventions and Tau Ceti's self-adjoint matrix scope; cone → `posCone`; measure `d_*X` → 2.1, 2.2; `Δ_s` → Conventions, 1.3; region `Re sⱼ > θ(j−1)` → `integrable_vectorPower_iff`; value → `coneGammaVec`.
- Downstream use: Laplace transform of `Δ^(a−h)` on the tube (4.3), 7 clauses: carrier, cone, `dX` → as above; tube point → `tubePoint`; power on the tube → `tubeLogDet`, 4.1; `Re a > θ(m−1)` → 3.1; constant → `coneGamma`. Test statements at `𝕜 = ℂ` and `𝕜 = ℝ` elaborated with no extra hypothesis.
- Downstream use: uniqueness of the transform (4.1), 4 clauses: `Damped` at every real point → Conventions; agreement on the cone → `laplace` at `tubePoint S 0`; conclusion almost everywhere for `dX` on the cone → 2.1; Fourier uniqueness → Mathlib `MeasureTheory.Measure.ext_of_charFun`.
- Source locators checked against the text: 4 of 52 (Gindikin, Theorems 2.1 and 2.2, (2.30), (2.35), in the Russian original; Gindikin lines 1007, 1076, 1115, 1131). The other 48 could not be read.
- Library declarations opened at the pins: `TauCeti.exists_lintegral_selfAdjoint_spectral` (`MeasureTheory/Measure/SelfAdjointMatrix/SpectralIntegration.lean`), `MeasureTheory.lintegral_comp_selfAdjointConjugate` (`MeasureTheory/Measure/HermitianMatrix/Jacobian.lean`), `Matrix.det_selfAdjointConjugate` (`LinearAlgebra/Matrix/Hermitian/Congruence.lean`), `TauCeti.exists_lintegral_hermitianGram_eq` (`MeasureTheory/Measure/HermitianMatrix/GramDensity.lean`), the real-only `LinearAlgebra/Matrix/Cholesky/` files, Mathlib `MvPolynomial.funext_set`, `IsFormallyReal`, `MeasureTheory.Integrable.fourierInv_fourier_eq`. Tau Ceti has no complex Cholesky, Hermitian inversion Jacobian, spectral constant or cone Laplace transform.
- The seven definitions copied from EuclideanJordanAlgebras agree with that roadmap's `Suggested.lean` on main token for token.
- Automatic checks: all passed. The five declarations listed as having lost `[MeasurableSpace 𝕜] [BorelSpace 𝕜]` do not use a measure. Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` gives 27 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 27 sorried theorems: none closes.
- Numeric Checks of 1.3, 2.4, 2.5, 3.1–3.5 recomputed independently; all agree to the digits printed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | StandardDistributions Layer 6 | yes | yes | measures, Cholesky, gamma, inversion |
| Summary | RandomMatrices Layer 5 | yes | yes | spectral change of variables |
| Summary | EuclideanJordanAlgebras | yes | yes | frames, rank, quadratic representation |
| Summary | JackIntegralTransforms | yes | yes | eigenvalue forms, not consumed |
| 1.1 | EuclideanJordanAlgebras §§1.2, 2.1, 2.3 | yes | yes | definitions; every frame has `rank J` members |
| 1.1 | EuclideanJordanAlgebras §2.4 | yes | yes | `det` a polynomial, product of eigenvalues |
| 1.1 | EuclideanJordanAlgebras §3.1 | yes | yes | fundamental formula; `P(exp(u/2)) = exp(L_u)` |
| 1.1 | EuclideanJordanAlgebras §6.1 | yes | yes | simple decomposition; `det` decomposes |
| 1.1 | EuclideanJordanAlgebras §6.2 | yes | yes | `Tr L_c = dim J / rank J` |
| 1.3 | StandardDistributions §6.2 | yes | yes | real Cholesky existence and uniqueness |
| 2.1 | StandardDistributions §6.1 | yes | yes | carrier and `symmetricLebesgue` |
| 2.1 | RandomMatrices §5.1 | yes | yes | Hermitian product measure and trace-form volume |
| 2.2 | StandardDistributions §§6.1, 6.6 | yes | yes | congruence; inversion Jacobian `|det A|^(−(p+1))` |
| 2.3 | StandardDistributions §6.2 | yes | yes | `2^p ∏ L_ii^(p − i)`, zero-based |
| 2.4 | RandomMatrices §5.2 | yes | yes | constants agree at `n = 2`, `β = 1, 2` |
| 2.4 | SpecialFunctionsGamma §10.3 | yes | yes | Mehta's integral for `Re c > −1/n` |
| 3.1 | StandardDistributions §6.3 | yes | yes | real scalar gamma integral |
| 3.5 | StandardDistributions §6.4 | yes | yes | Gaussian Gram law, natural degree |
| 4.3 | StandardDistributions §6.3 | yes | yes | scaled form with `exp(−tr(S⁻¹A)/2)` |
| Scope and ownership | StandardDistributions §§6.1–6.6 | yes | yes | deferrals |
| Scope and ownership | RandomMatrices §§5.1, 5.2 | yes | yes | deferrals |
| Scope and ownership | SpecialFunctionsGamma §10.3 | yes | yes | deferral |
| Scope and ownership | JackIntegralTransforms §§1.2a, 2.1a, 2.2 | yes | yes | §2.3 exists only in an open revision (N01) |
| Scope and ownership | OperatorMonotoneFunctionsAndMatrixMeans Layer 7 | yes | yes | not used |

Overlap check: read EuclideanJordanAlgebras (main and its two open revisions), FractionalCalculusAndMittagLeffler; nothing shared. The determinant law is stated only here (C03); the fractional calculus of that open roadmap is on the half-line.

Source independence: 5 passages compared with 1 source (Gindikin, Russian original), none shared; largest share Faraut–Korányi, 10 of 52 locators; contents not compared: neither its text nor its table of contents could be read. By the locators alone, its Chapters III, VI and VII are spread over Layers 1 to 4.

Research link: The gamma, beta and Laplace integrals of Layers 3 and 4 are those of Gindikin (1964) and Faraut–Korányi (1994) on homogeneous and symmetric cones and of Herz (1955) for Bessel functions of matrix argument; README sources and Gindikin, Theorems 2.1 and 2.2.

## Not verifiable

- Faraut–Korányi, all 10 locators: no legal copy; the book is not in the sources cache.
- Muirhead (7 locators), Gupta–Nagar (9), Chikuse (3), Terras (6): paywalled books; no legal copy found.
- Herz 1955 (7 locators): the DOI resolves to JSTOR, which the sources service does not fetch.
- Mathai–Provost–Haubold (7 locators): the book is open access, but the sources service treats its Springer DOI and PDF link as paywalled and did not fetch it.
- Gindikin, English page numbers 22 and 24–25: only the Russian original could be read; theorem and equation numbers agree.
- Ownership against open pull requests was checked through the open-roadmap search and the overlap list, not by reading every open folder.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md` ("Prior formalization", lines 881–907) says lean-SFMAT and lean-DLMF (Apache 2.0, under the pull request author's account) prove several targets; I did not compare `Suggested.lean` with those repositories.
- **Not tested.** Faraut–Korányi has the largest share of locators (10 of 52); its text and table of contents could not be read, so wording and arrangement were not checked against it.
- **Scope.** The five companion roadmaps named under "Downstream consumers" exist nowhere yet (main, open pull requests, board packages); the sources are refereed books and articles.
