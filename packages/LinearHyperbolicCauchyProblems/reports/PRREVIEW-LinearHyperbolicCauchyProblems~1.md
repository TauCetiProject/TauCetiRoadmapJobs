# Review of LinearHyperbolicCauchyProblems (pull request #5487 at b1997e7)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the degenerate case of §11.2 (`a ≥ 0` Hölder, Gevrey index `s < 1 + α/2`) is attributed to Colombini, De Giorgi and Spagnolo (1979), whose Hölder theorems all assume coercivity; the statement is true, and it is Theorem 1 of Colombini, Jannelli and Spagnolo (1983). Every other statement, Check and Lean signature that I could compute or elaborate held up, and all supplier sections exist and state what is used. There are four small corrections and one format note, none blocking, and two questions for the author. Most of the cited books and several articles could not be read legally, so their chapter-level citations are unverified; that and the untested arrangement against the most-cited book are left to the human reviewers.

## R01 (P2) — The degenerate case of §11.2 is not in Colombini–De Giorgi–Spagnolo (1979); that paper proves the Hölder–Gevrey theorem only under coercivity

A reader who opens the cited paper for the bound `e^{C|ξ|^{1/(1+α/2)}}` and the index `s < 1 + α/2` will not find them, and an implementer following the citation has no source for the first of the two headline statements of Layer 11. In §11.2 (line 1302) both bullets stand under "Prove (Colombini, De Giorgi and Spagnolo 1979)", the section is titled after those three authors, and the Lean statement is named `cdgs_degenerate` with the docstring "Colombini–De Giorgi–Spagnolo, degenerate case".

I read the 1979 paper. Its Hölder results are Theorem 2 (ii) (p. 521: one space variable, `a` Hölder of exponent `α`, `0 < α < 1`, `1 ≤ s < 1/(1 − α)`) and Theorems 3 (b) and 4 (pp. 530–531 and after), all under the coercivity hypothesis `Σ a_{ij}ξ_iξ_j ≥ λ₀|ξ|²`, `λ₀ > 0`. Its §8 (Theorem 11) replaces coercivity by non-negativity only for analytic functions and analytic functionals, and the introduction says so (CDGS79 lines 155–158, 1064–1072). The degenerate Hölder statement is Theorem 1 of F. Colombini, E. Jannelli and S. Spagnolo, Well-posedness in the Gevrey classes of the Cauchy problem for a non-strictly hyperbolic equation with coefficients depending on time, *Ann. Scuola Norm. Sup. Pisa Cl. Sci.* (4) 10 (1983), 291–312, p. 297: coefficients in `C^{k,α}([0, T])` with `Σ a_{ij}ξ_iξ_j ≥ 0`, well-posedness in the Gevrey class of order `s` for `1 ≤ s < 1 + (k + α)/2`; the README's case is `k = 0`. The mathematics of the README is right: I recomputed the energy inequality `E′ ≤ C(ε^{α/2}|ξ| + ε^{−1})E` and the balance `ε = |ξ|^{−1/(1+α/2)}`.

The smallest change: cite Colombini–Jannelli–Spagnolo (1983), Theorem 1, for the degenerate bullet and for the positive semidefinite half of the third bullet; keep the 1979 paper for the strictly hyperbolic bullet (Theorem 2 (ii), Theorems 3–4) and for the first Check (analytic well-posedness for `a ≥ 0`, its §8); add the 1983 paper to the References and to the list of main sources; and correct the docstring of `cdgs_degenerate` (the name may stay or become one that does not name the 1979 authors, as you prefer). The pull request description's Layer 11 line and its sentence on `cdgs_degenerate` attribute the degenerate case the same way and need the same change.

## C01 — Sources are cited by chapter or by article only, and the description says the text was not checked against them

A reader cannot find a statement from "Hörmander II, Chapter 12" or "Benzoni-Gavage and Serre, Chapter 2" without reading the chapter, and R01 is the kind of error a theorem number would have exposed. Where I could read the source the locators are: Colombini–De Giorgi–Spagnolo, Theorem 2 (ii), p. 521, and Theorems 3–4 for §11.2's strictly hyperbolic case; Chazarain, Definition 2.9 and Theorem 2.10, p. 182 (the decomposition `P = Σ B_j Q^j` with `B_j` of order `m − r` and its equivalence with the Levi condition) for §10.1, Proposition 4.4, p. 199 (constant coefficients) for its second bullet, and Theorem 1.2, p. 176, with Theorem 3.1, p. 191, for §10.2. Giving the theorem or section number at each "Prove (…)" would settle the rest; the sentence "They are cited by chapter or article" in the overview would then go.

## C02 — §6.1 presents the `L²` lemma of CompressibleEulerEquations §4.4 as the only existing form of Friedrichs' lemma, but the pinned Tau Ceti already has it on `Hˢ` at every real order for Schwartz coefficients

An implementer of the second bullet of §6.1 would start from `L²` and miss the library statement that is its special case. At the pin, `TauCeti/Analysis/Sobolev/BesselPotential/Friedrichs.lean` proves that for a scalar Schwartz function `φ` and the mollifier `J_ε = θ(εD)`, the commutator `[M_φ, J_ε]` maps `Hˢ` to `H^{s+1}` uniformly for `|ε| ≤ 1` (`TemperedDistribution.exists_besselPotential_smulLeftCLM_fourierMultiplierCLM_sub_eq_and_norm_le`), with the version for `φ∂^m`, and that `J_ε` is bounded on `Hˢ` and converges strongly (`TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto`). The README's bullet is more general (`C_b^∞` matrix coefficients), so it stays; name these declarations in §6.1 and in the Tau Ceti contracts as the Schwartz-coefficient case.

## C03 — "Not `C^∞` well-posed" is concluded from Petrowsky's condition in §5.2 and in the Check of §10.1, but §4.2 defines `C^∞` well-posedness for a scalar operator and §4.3's equivalence is about `Hˢ` bounds

In §5.2 (line 706) the conclusion is drawn for a first-order system, for which no `C^∞` well-posedness is defined; in the first Check of §10.1 (line 1219) it is drawn for the scalar operator `∂ₜ² + a∂ₓ` from a condition stated for systems `∂ₜu = P(D_x)u`. Both conclusions are true: for the system the exponential solutions `e^{i⟨x, ξ⟩}e^{tμ}v` with `Re μ = ρ^{1−1/r}` violate any estimate of §4.2's kind, and for the scalar model §4.2 applies directly, since §3.1's Check shows that it is not hyperbolic. Would you either say in §5.2 that statement (c) of §4.3 fails, or extend §4.2's definition to systems in one sentence, and in §10.1 refer to §4.2 with §3.1's Check.

## C04 — Two Lean statements carry a hypothesis that the others imply

`IsHyperbolicWrt.norm_eval_ge` assumes `hP : IsHyperbolicWrt P θ` beside `hτ₀`: if `P_m(θ) = 0` the left side is `0`, and otherwise `hτ₀` gives `hP`, so the inequality holds without it. `cauchyKovalevskaya_unique` assumes `hu₀ : AnalyticAt ℝ u₀ x₀`, which follows from `hu` and `hu₀'` when `ε > 0`, and the conclusion is empty when `ε ≤ 0`. Either drop them or keep them as documentation; nothing else changes.

## N01 — Two Checks use sections that their `*Needs:*` lines and the layer's Dependencies do not list

The Check of §11.1 uses the model of §10.1, and the first Check of §11.3 uses §7.1; Layer 11's Dependencies name Mathlib only. Marking them "used by the Check only" would do.

## Questions for the author

- **§10.3.** Does Flaschka–Strang (1971) prove the necessity of the Levi condition at the generality stated (variable coefficients, any constant multiplicity, any number of space variables)? Chazarain (1974), p. 175, says that necessary conditions had then been proved in particular cases (one space variable, multiplicity at most two, constant coefficients), credits Flaschka and Strang with the formulation, and leaves necessity to later work. I could not read Flaschka–Strang (paywalled), so I do not know which of the two descriptions is right.
- **§10.2.** Chazarain's Theorem 3.1 (p. 191) is unique solvability in `C^∞` for an operator on a manifold, and Theorem 1.2 (p. 176) gives the parametrix with the loss `r − 1`. Is the global statement in `Hˢ(ℝⁿ)` with `C_b^∞` coefficients, by block diagonalization, the roadmap's own route, like those the description lists for §5.3, §6.3 and §12.4? If so the section could say so. I did not check Chazarain's Propositions 3.5–3.7 line by line.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 linear theorem | `X_s` = bounded holomorphic on `|z| < s`, `A = d/dz` | iterate bound `(Ck|t|/(s₀−s))^k/k! ≤ (Ce|t|/(s₀−s))^k`; `a = 1/(Ce)`; exact solution lives on `|t| < s₀ − s ⊇ (s₀−s)/e` | holds | none |
| 1.1 counterexample | `F = ū + 1` on `ℂ` | `∫₀ᵗ conj(τ)dτ` along the segment `= |t|²/2`; `u = t + |t|²/2 + …`, not holomorphic | holds | none |
| 1.2 (sample) | `u = z^p`, `s′ = s(1 − 1/p)` | ratio `p s′^{p−1}(s − s′)/s^p = (1 − 1/p)^{p−1} → e^{−1}` | holds | none |
| 1.3 `cauchyKovalevskaya`, `_unique` | `A = u`, `u₀ = x`; `ε ≤ 0`; `n = 0`, `N = 0` | `∂ₜ(x/(1−t)) = x/(1−t)² = u∂ₓu`; empty ball: trivially true; `n = 0`: an analytic ODE | holds | C04 |
| 1.4 (sample) uniform domain | `∂ₜ − ∂ₓ`, data `1/(x − 1 − 2η)`, `K = [−1,1]²` | data bounded on the `η`-neighbourhood (`|x − 1 − 2η| ≥ η`); solution singular at `(2η, 1) ∈ K` for `η ≤ 1/2` | holds | none |
| 1.5 `not_exists_analyticAt_heat` | data `1/(1−x)`, `e^x` | `∂ₜ^k u(0,0) = (2k)!`; `(2k)!/k! ≥ k!`, radius `0`; `e^x`: `Σ t^k/k!` converges | holds | none |
| 2.1 (sample) | `P = ∂ₜ + ∂ₓ`, `ψ = t`; cutoff argument | `v = −∫_λ^t q(r, x − t + r)dr` solves `−(∂ₜ+∂ₓ)v = q`, `v(λ) = 0`; `∫u ᵗP(χw) = ∫_{ψ<λ}uq` since `χ = 1` near `supp u ∩ {ψ<λ}` | holds | none |
| 2.2 (sample) `holmgren` | lens for `ψ = x_k + |x′|²`; `φ = x − t`; `m = 0`; `dim E = 0` | lens empty iff `λ < −η²/4`; radius `≤ 2η + 2√λ`; `p₁(∇φ) = −1 + 1 = 0`; `m = 0`: `a₀(x₀)(1) ≠ 0` forces `u = 0`; `dim 0`, `m ≥ 1`: `hnc` false | holds | none |
| 2.3 sweeping lemma | wave equation, `ψ = t − λ((1−ε)² − |x|²)/2` | closedness and openness of `Λ` rechecked; `∇ψ = (1, λx)`, `1 − λ²|x|² > 0`; `(1−|x|²)/2 ≤ 1 − |x|` | holds | none |
| 3.1 `IsHyperbolicWrt`, `norm_eval_ge`, `exists_isHyperbolic` | wave, heat, backward heat, Schrödinger, `∂ₜ² + ∂ₓ`; `P = 0`; `m = 0` | `|iτ − z_k| ≥ −τ − τ₀` for roots with `Im z_k ≥ −τ₀`; heat `P_m(θ) = 0`; `(ξ₀+iτ)² = iξ₁` gives `−τ = (|ξ₁|/2)^{1/2}`; `P = 0` not hyperbolic; `m = 0`: `p = 1` | holds | C04 |
| 3.1 cone vs library | `gardingCone p θ = {x : p(x + tθ) ≠ 0, t ≥ 0}` | for hyperbolic `p` this is the component of `θ` in `{p ≠ 0}` (all roots negative) | agrees | none |
| 3.2–3.4 | `∂ₜ − 1`; `(∂ₜ − ∂ₓ)(∂ₜ − 2∂ₓ)` | `P = iξ₀ − 1`, zero only at `τ = −1`, `E = H(t)e^t`; `Γ = {ξ₀ > max(ξ₁, 2ξ₁)}`, `Γ* = {−2t ≤ x ≤ −t}`, data on `[x+t, x+2t]` | holds | none |
| 3.3 `existsUnique_forward` | `d = 0`; `θ = 0` | `P = c ≠ 0`, `u = f/c` unique in both | holds | none |
| 4.1 `seidenberg_growth` | `√(t²+1) − t` | `= 1/(√(t²+1)+t) ∼ 1/(2t)`: `A = 1/2`, `q = −1` | holds | none |
| 4.2 `isHyperbolicWrt_of_log_bound` | `∂ₜ² + ∂ₓ`; `m = 0`; necessity argument | `μ(r) ∼ −(r/2)^{1/2}` violates the log bound; exponential solution gives `e^{−T Im ζ₀} ≤ C(1+|ξ′|)^N` | holds | none |
| 4.3 Petrowsky, Hadamard | Jordan-block system; `u_k` | eigenvalues `±(iξ)^{1/2}`, real part `(|ξ|/2)^{1/2}`; `∂ₜ²u_k = k²u_k = −∂ₓ²u_k`; `‖R‖ ≤ 2‖P‖` | holds | C03 |
| 5.1 `uniformBound_iff_exists_symmetrizer` | `A¹ = [[0,1],[0,0]]`; `n = 0`; `N = 0` | `e^{iξA¹} = [[1, iξ],[0,1]]`; averages lie in `[K^{−2}, K²]`; `(⇐)` gives `‖e^{iA}‖ ≤ (C/c)^{1/2}`; `n = 0`: both sides true | holds | none |
| 5.2 | `B = [[1,0],[0,0]]`; chain perturbation | `M² = M`, `e^{tM} = [[e^t, iξ(e^t−1)],[0,1]]`; char. polynomial `(μ − iλ)^r − ε`; bound `K²e^{K²‖B‖t}` via `‖H^{1/2}BH^{−1/2}‖ ≤ K²‖B‖` | holds | C03 |
| 5.3 Brenner | acoustics system | `(A¹A²)₂₃ = 1`, `(A²A¹)₂₃ = 0`; `Σ m_kμ_kμ_k″ = Σ_{k≠k′}‖Π_kAΠ_{k′}‖²_HS` by symmetrizing; `Lᵖ` norm `R^{k(1/p−1/2)}` | holds | none |
| 5.4 (sample) Rauch | linearized isentropic Euler in `(cρ/ρ̄, v)` | `∂ₜr + c div v = 0`, `∂ₜv + c∇r = 0`: `c` times the acoustics matrices | consistent; source unread | none |
| 6.1 | `n = 1`, `s = 1` | `(1/i)∂_ξ⟨ξ⟩ a′ = −iξ⟨ξ⟩^{−1}a′`; `|εξ|^k|∂^kφ̂(εξ)|` bounded | holds | C02 |
| 6.2, 6.4 `energy_estimate`, `exists_solution_besselPotentialSpace` | transport; `δ₀e`; `T = 0`; `T < 0` | `d/dt‖u‖² = ∫a′|u|²`; `δ ∈ H^{−1}` (`−1 < −1/2`), `u = δ_{λt}e`; `T = 0`: `C ≥ 1`; `T < 0`: vacuous | holds | none |
| Symbol convention | Tau Ceti quantization | `Op(a)u = ∫e^{2πi⟨x,ζ⟩}a(x, 2πζ)û(ζ)dζ`: symbol of `∂ⱼ` is `iξⱼ`; `besselPotential` is `⟨ξ/2π⟩^s` | agrees with Conventions and `IsSymbol` | none |
| 6.3 | adjoint | `S Aʲ = Aʲ*S ⟹ S^{−1}Aʲ* = AʲS^{−1}`, Hermitian | holds | none |
| 7.1–7.3 (sample 7.3) | wave; `∂ₜ² − a(x)²∂ₓ²` | roots `b ± (b² + q)^{1/2}`; reduced `Aʲ` symmetric; `U_k − ∂ₖU_{n+1}` constant in `t`; speed = largest root, `c₀ = sup a` | holds | none |
| 8.1 `garding_inequality` | `a = c⟨ξ⟩^m`; `a = c + b + iβ` | equality `c‖Λ^{m/2}u‖²`; `Re⟨au,u⟩ = ⟨(c+b)u,u⟩`; `H⁰` inner product is the `L²` one at the pin | holds | none |
| 8.2 (sample) | `p = |ξ|[[0, φ/⟨x⟩],[0, 1/⟨x⟩]]`, `φ = sin(t⟨x⟩^{1/2})` | `π₁ = [[0,φ],[0,1]]` idempotent; `rM₀` Hermitian forces `r₁₂ = −r₁₁φ`; `|∂ₜ(r₁₁φ)| ≥ c′⟨x⟩^{1/2}` at `φ = 0`; resolvent bound `3(c|ξ|)^{−1}Σ‖π_k‖` | holds | none |
| 8.3 (sample) | differential system | `rp` Hermitian gives `Op(r)Op(ip) + Op(ip)*Op(r)` of order `0`; `p = −ΣξⱼAʲ` | holds; sources unread | none |
| 9.1–9.3 (sample 9.3) | `D_t² − |D_x|²`; sweeping surfaces | companion of `τ² − 1`: eigenvalues `±1`; `|∇ρ| = r/(ε²+r²)^{1/2} < 1`; `λ = 0` surface lies in `t < 0` | holds | none |
| 10.1 (sample) | `D_t^r`; `−D_t² + iaD_x`; `(D_t − a(t)D_x)²`; `D_t³ + D_xD_t` | `B₀ = iaD_x` of order `1 > 0`; first-order part `ia′ξ`; `τ² = −ξ` nonreal; definition equals Chazarain Def. 2.9 | holds | C01, C03 |
| 10.2 | `P = D_t^r` | `u = Σ(it)^ju_j/j!`, worst term `u_{r−1} ∈ Hˢ`: loss `r − 1` | holds | question |
| 11.2 (sample) `cdgs_degenerate`, `cdgs_strict` | `ε = |ξ|^{−1/(1+α/2)}`; `ε = |ξ|^{−1}`; `α = 1`; `ξ = 0`; `T ≤ 0` | both terms `|ξ|^{1/(1+α/2)}`; `a_εξ² ≥ |ξ|^{2/(1+α/2)} ≥ 1`; strict: `|ξ|^{1−α}`; Lipschitz: `E′ ≤ (‖a′‖/λ)E` | true; degenerate case not in the cited paper | R01 |
| 11.3 `colombini_spagnolo` | `a = 0` after the accumulation point | `(v, w) ↦ (v + (1−ρ)w, w)` has bounded inverse, so growth up to `ρ` gives growth up to `1`; CJS83 Thm 2 has such `a` | consistent; source unread | none |
| 12.1 (sample) | time-dependent norms; `X = ℝ` | telescoping gives `e^{ωΣσ}e^{c t_k}e^{c(t_k−t₁)}e^{c t₁} ≤ e^{2cT}e^{ωΣσ}`; scalar: `(1, sup a)` | holds | none |
| 12.2 `kato_evolutionFamily` | `T < 0`; clamped extension; `w < 0` | `k = 0` forces `M ≥ ‖1‖`, `U = 1` works; `clamp t − clamp s ≤ t − s`, so rate `max w 0`; list product order matches `S_{t_k}⋯S_{t₁}` | holds | none |
| 12.3 Duhamel | proof recomputed | `d/dr U(t,r)u(r) = U(t,r)f(r)` on `[s,t)` from the backward derivative, growth bound and strong continuity; `IsMildSolutionOn` unfolds to the formula | holds | none |
| 12.4 (sample) | `‖u‖_t = ⟨S(t)Λ^su, Λ^su⟩^{1/2}` | `S` Lipschitz in `t` gives `‖x‖_t ≤ e^{c|t−r|}‖x‖_r`; frozen-coefficient energy gives `e^{ωσ}` | holds; sources unread | none |
| 13.1 (sample) | `N = 1`, `A¹ = a` | `𝒫L₁ = 0`; `𝒫Aʲπ = ∂_{ξⱼ}λ 𝒫A⁰π` from differentiating `(A − λA⁰)π = 0`; exact solution `e^{iφ₀(x−at)/ε}h(x−at)` | holds; sources unread | none |
| 13.2 (sample), 13.4 | `λ = |ξ|`, `φ₀ = x₁ − κ|x′|²/2` | `∂x′/∂y′ = 1 − κt` at `y′ = 0`; Jacobian `(1 − κt)^{n−1}`; `e(t) = e(0)(1−κt)^{−(n−1)}` | holds | none |

Supplier citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §6.3, §13.1 | SymmetricHyperbolicSystems §1.2 | yes | yes | `LinearSystem`, symmetric hyperbolicity, classical solutions |
| §6.5 | SymmetricHyperbolicSystems §1.2, §2.2, §7.3 | yes | yes | speed as a quadratic-form bound; §7.3 needs `n ≥ 1`, as here |
| §13.3 | SymmetricHyperbolicSystems §2.3, §7.3 | yes | yes | energy estimate for solutions of bounded support |
| §13.4 | SymmetricHyperbolicSystems §2.1 | yes | yes | `K = ∂ₜA⁰ + Σ∂ⱼAʲ − B − Bᵀ` as written |
| §6.1, §8.1, §8.2 | PseudodifferentialOperators §2.1 | yes | yes | `Symbol.IsUniform` |
| §6.1, §8.1, §8.3, §9.1, §10.1 | PseudodifferentialOperators §4.1 | yes | yes | composition and adjoint expansions with remainders |
| §6.1, §8.1, §8.3 | PseudodifferentialOperators §5.1 | yes | yes | `Hˢ → H^{s−m}` for uniform symbols at every real `s` |
| §6.1 | ComplexKahlerGeometry §5.4 (through PseudodifferentialOperators §5.1) | yes | yes | global multiplication by smooth bounded-derivative matrices |
| §6.1 | CompressibleEulerEquations §4.4 | yes | yes | `L²` Friedrichs lemma for bounded Lipschitz `a` at `Λ = 0` |
| §5.1 | FiniteDifferenceStabilityAndMethodOfLines §3.4 | yes | yes | `𝒦(T) ≤ sup‖e^{tT}‖ ≤ eN𝒦(T)` |
| §5.3 | DispersiveHarmonicAnalysis §10.2 | yes | yes | uniform version with parameters |
| §13.2 | HamiltonJacobiAndConservationLaws §2.1 | yes | yes | Hamilton's equations for `∂ₜu + H(x, ∇u) = 0`, structure theorem |
| Layer 12 preamble, §12.2, §12.3 | ExponentialIntegrators §1.1 | yes | yes | `IsEvolutionFamily`, `HasGrowthBound`, `IsMildSolutionOn` |
| Scope (comparison only) | CompressibleEulerEquations Layer 5; ComplexKahlerGeometry §5.7; DispersiveHarmonicAnalysis §3.2; HamiltonJacobiAndConservationLaws §4.7; BorelSummabilityAndResurgence §1.1; Hyperfunctions Layer 3a | yes | n/a | headings exist with the subjects named |

- Source locators checked against the text: §11.2 (CDGS79 Theorem 2, Theorems 3–4, §8; CJS83 Theorem 1, p. 297), §10.1–§10.2 (Chazarain74 Definition 2.9, Theorems 1.2, 2.10, 3.1, Proposition 4.4). 5 of the 15 sampled targets cite no source; 8 cite only texts I could not read.
- Library declarations opened at the pins: 29 (17 Mathlib, 12 Tau Ceti), all present; the quantization convention read in `TauCeti/Analysis/Pseudodifferential/Quantization.lean`, the `Hˢ` inner product in `Mathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean`, `IsHyperbolic` and `gardingCone` in `TauCeti/Analysis/MvPolynomial/Hyperbolic.lean`.
- Cross-roadmap citations resolved on main: 13 supplier sections and 6 comparison sections, all found.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no change outside the folder.
- Elaboration of `Suggested.lean`: exit 0, 18 `sorry` warnings and no other. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy of the file: none of the 18 theorems closes. Three definitions omit a finite-dimensionality binder they do not use; no statement loses a hypothesis.
- Duplication: no roadmap on main or open states Cauchy–Kovalevskaya, Holmgren, hyperbolicity of `P(D)` with respect to a direction, Kreiss' theorem for systems, Levi conditions, Gevrey classes, Kato's theorem or geometric optics; the pinned Tau Ceti has none of the 18 statements (one partial overlap, C02).
- Downstream use: the `Hˢ` Cauchy problem for symmetrizable systems (Downstream consumers, quasilinear problems), 6 clauses: system → `SymmetrizableSystem`; coefficients and symmetrizer → `IsSymmetrizable`; `Hˢ` → Mathlib `BesselPotentialSpace`; operator → Tau Ceti quantization with `IsSymbol`; solution → `IsSolution`; estimate, existence, uniqueness → §6.2, §6.4.
- Downstream use: Duhamel's formula and uniqueness for evolution families (Downstream consumers, parabolic families), 5 clauses: family and growth bound → Tau Ceti `IsEvolutionFamily`, `HasGrowthBound`; generators → Mathlib `LinearPMap`; backward derivative → hypothesis of §12.3; mild solution → Tau Ceti `IsMildSolutionOn`; conclusion → §12.3, stated in Lean.
- Downstream use: Kato's theorem (§12.2), 5 clauses: semigroups and generators → Tau Ceti; stability → inline hypothesis (§12.1); `Y ⊆ X` → hypotheses `ι`; continuity of `A(t)` → hypothesis; evolution family → Tau Ceti; stated in Lean.

Overlap check: read SemilinearWaveEquations, SymmetricHyperbolicSystems, FiniteVolumeSchemesAndHyperbolicSystems, CompressibleEulerEquations and GeometricWaveEquations as they are on main; nothing shared (SymmetricHyperbolicSystems places the `Hˢ` theory, strictly hyperbolic systems, Cauchy–Kowalevski and Holmgren outside itself).

Source independence: 8 passages compared with 3 sources (CDGS79, Chazarain74, CJS83), none shared; largest share Benzoni-Gavage–Serre, 10 of about 72 citations; its text and table of contents could not be read, so contents were compared with no source; the 13 layers draw on 25 sources and no one source is cited in more than four layers.

Research link: Layers 10–11 state Chazarain (1974), Colombini–De Giorgi–Spagnolo (1979), Colombini–Jannelli–Spagnolo (1983) and Colombini–Spagnolo (1982) on weakly hyperbolic Cauchy problems, which later work on Levi conditions and irregular coefficients starts from; Layer 12 is Kato (1970, 1973), the linear input of quasilinear hyperbolic theory. Rests on the three papers read and the README's consumers section.

## Not verifiable

- John (Chapter 3), Folland, Hörmander I and II, Taylor II, Benzoni-Gavage–Serre, Pazy, Evans: books behind a paywall; §§1.3, 2.1–2.4, 3.1–3.4, 4.1–4.3, 5.1–5.2, 6.1–6.4, 7.1–7.2, 8.1–8.3, 9.1–9.3, 12.1–12.4 not compared with them.
- Rauch (2012): the copy on the author's page was not found at the address tried; §§6.2–6.4, 7.1–7.2, 13.1–13.4 not compared.
- Rauch (1986), Nirenberg (1972), Nishida (1977), Kato (1973), Mizohata (1961), Lax (1957): Project Euclid gave no PDF to the sources service (for Rauch 1986 it returned a block page, which the service recorded as a text; it is not one).
- Brenner (1966): the journal's host is in no licence class of the service. Friedrichs (1944): the publisher refused the request.
- Gårding (1951), Kreiss (1962), Colombini–Spagnolo (1982), Flaschka–Strang (1971): paywalled publishers; cited by article only.
- Kato (1970) and Leray (1953): no legal copy known to me; not fetched.

## Source issues

- none

## For the human reviewers

- **Not tested.** Benzoni-Gavage–Serre has the largest share of the citations (10 of about 72, Layers 5, 6 and 8); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- **Scope of checking.** The description states that the text was not checked against the sources and that the routes of §5.3, §6.3 and §12.4 follow no cited source; of 25 sources I could read two, plus the 1983 paper of R01.
- **Source status.** Leray (1953) is a set of lecture notes of the Institute for Advanced Study, cited for §§9.1–9.3 beside Taylor II and Hörmander II; I found no published or open copy.
