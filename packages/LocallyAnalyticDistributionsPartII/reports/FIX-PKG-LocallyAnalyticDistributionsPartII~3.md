# Repair report: LocallyAnalyticDistributionsPartII, round 3

This round resolves the findings of REV-PKG-LocallyAnalyticDistributionsPartII~2 (R01–R17). It also clears the four gate failures: DG70 had no authors, the two supplier gaps, and `additions.json` was missing. All seventeen findings were checked against the cited sources and are correct, so none is disputed. Each finding is repaired where it occurs, and the same construction is repaired wherever else it appears; those other places are named in each section.

## R01 (P1) — applied

§4.3: `D(G, K)_λ ≅ C^la(G, K)[λ]′_b` → `D(G, K)_λ ≅ C^la(G, K)[λ ∘ S]′_b`, equivalently Ann(C^la[ν]) = D·ker(ν ∘ S). Added S² = 1 on Z(g), the SL₂^m case and the torus witness; the proof sketch now uses ρ and ι = S. Same repair: §4.5 (density via inversion), §4.6 proof sketch, Suggested.lean docstring.


## R02 (P1) — applied

§2.3: "the closure of D(G, K)·D(H, K) … basis in K[H]" → the closure D_r(G, K)_H of the distributions supported in H. It is free on the b^α with α_i < ℓ_i (i ≤ j) and α_i = 0 (i > j), of rank ℓ₁⋯ℓ_j, and equals the closure of D(H, K)·U(g_K). Cites Kohlhaase 1.2.1 and 1.2.10.


## R03 (P1) — applied

§3.8: m → a. (a) is kept for every connected split semisimple 𝔾, via a deeper level with p^{n+a}𝔤 ⊆ 𝔤_sc. (b) is now an equivalence with the modules having a p^a𝔤-stable lattice, which is all of them when 𝔾 is simply connected. (c) assumes simply connected. PGL₃ witness added. §3.9: lattice existence needs a Chevalley lattice; PGL₃ Check.


## R04 (P1) — applied

§1.2: "free left and right D(H, K)-module on δ_{g₁}, …, δ_{g_l}" → representatives of the left cosets gH give a right basis, ⊕ δ_{g_i} ∗ D(H, K), and their inverses give a left basis. Added the S₃ example: the left span has dimension 4, the inverse representatives give 6. For normal H, one set of representatives works on both sides.


## R05 (P1) — applied

§4.9: inverse β(Σ r_g ḡ)(h̄) = r_{h⁻¹} → β(t)(x) = pr₁(tx). Its R-linearity, right T-equivariance and β∘α = id were added, along with the coordinate formula r_{h⁻¹}τ(h⁻¹, h). A Check on T = ℚ[u]/(u² − 2) gives 1, not 1/2. Source corrections gains item 11 (Ardakov–Brown, §5.4, proof of the Lemma, p. 17). AB07's `cited_for` gains "Source corrections".

## R06 (P1) — applied

§4.2, third bullet: "exactly when the W-invariants P_z are even" → for fixed χ, the condition is P_z(dχ + ρ) = P_z(−(dχ + ρ)). Evenness is equivalent to it holding for all χ, since the dχ contain a Zariski-dense lattice. Witnesses: trivial characters of G_m and SL₃ give 0 = 0; the SL₃ character still gives −6 ≠ 6.


## R07 (P1) — applied

§3.3, Check: "S₀ = R ∖ {0}" → S₀ = ⋃_a p^a(1 + pR), the elements whose unit part has residue 1. For R = ℤ₃, 1 and 3 lie in S₀ but 2 does not. The localisation is still K, because 1 + pR consists of units.

## R08 (P2) — applied

The restriction statement now sits in the new §1.4 (last bullet). It requires a continuous unital A → B with B coadmissible as a left A-module (Schneider–Teitelbaum 2003, Lemma 3.8, p. 12). The README's gap paragraph is gone. design/plan.json has no gap entry: its `gaps` list is `[]` and stays so, and this round may not edit its other fields.

## R09 (P2) — applied

Cites the native `Module.Basis.pbwBasis`, `Module.Basis.pbwBasis_eq_prod_pow` and `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv`, replacing the spanning theorem plus "LieHighestWeight Layer 3". Changed in §§1.1, 2.1, 2.5 and 3.2, the Layer 1–3 Dependencies, the Scope and the Tau Ceti contract. Deleted the "not a library theorem" sentence; the LieHighestWeight contract keeps Layers 3 (Verma) and 7.


## R10 (P2) — applied

Suggested.lean now states `exists_surjective_algHom_end_symPower`, the product form on `⨂[K] i, Sym[K]^(k i) (Fin 2 → K)` via `TauCeti.symPowerRep`, `PiTensorProduct.map` and `Matrix.SpecialLinearGroup.toGL`. It adds an import of `TauCeti.RepresentationTheory.ClassicalGroups.SymmetricPower.Basic`. The "not statable" bullet was removed. README §5.2 gains a headline paragraph, its Needs line and the Mathlib/Tau Ceti contracts were updated, and Layer 5 Dependencies was updated.

## R11 (P2) — applied

§3.1, Check: "Q_T(A) = A" → for T = {1}, S = 1 + F_{−1}A consists of units, because the Zariskian condition puts F_{−1}A in the Jacobson radical. So A_S = A and Q_T(A) = Â, which equals A exactly when A is complete. Witnesses: ℤ_(3) gives ℤ₃, and ℤ₃ gives itself.

## R12 (P3) — applied

§4.11, proof sketch: "commutative hypersurface" → "commutative complete intersection, a hypersurface when m = 1". The symbols of p²Δ_i − p²λ_i lie in disjoint blocks of variables, so they form a regular sequence, and the ring is therefore Gorenstein (Ardakov–Wadsley 2013, Proposition 2.5(b)).

## R13 (P3) — applied

§3.9: "§9.2, Theorem and its proof, p. 61" → "§9.2, Proposition and its proof, p. 61". The new §3.8 text cites the same Proposition and its Corollary.

## R14 (P3) — applied

§3.8: congruence depth m → a throughout: p^{a+1}𝔤 = R ⊗ L_G, the kernel modulo p^{a+1}, and U_n ≅ Û(𝔤)_{n+a,K}. Headline: "the congruence level is m + 1 = 1" → "the congruence depth is a = 0 and the level a + 1 = 1, whatever the number m of factors".

## R15 (P3) — applied

§2.1, last Check: the strict inclusion Û(πh)_K ⊊ Û(h)_K is now stated for h = R·u of rank one. Added: "For h = 0 the two coincide, both being K".

## R16 (P3) — applied

§3.6, proof sketch: "agreement … holds on the dense subgroup G" → the maps agree on G, hence on its K-linear span K[G], which is dense, and so everywhere by continuity. G itself is not dense: the augmentation sends every g to 1. A search found no other set-versus-span density claim.

## R17 (P3) — applied

§4.12: "the R-linear character a : t₀ = ⊕ ℤ_p h_i → R" → a character that is ℤ_p-linear on t₀ and extended R-linearly to R ⊗ t₀ = ⊕ R h_i. Check added: at p = 3 and λ₁ = 1, a₁ = −1 + √3 gives a₁(a₁ + 2)/2 = 1, and √3·h₁ ∉ ℤ₃h₁.

## Gate failures

- **sources.toml, DG70 missing authors.** Added `authors = "Michel Demazure, Pierre Gabriel"`. The title "Michel Demazure Pierre Gabriel Groupes Algebriques 1970" became "Groupes algébriques". The key, year, locator and waived status are unchanged. ST03 `cited_for`: the two `gap:` tokens are replaced by §0.1, §1.4 and §1.5. All 15 entries now carry authors; checked by parsing the TOML.
- **README, `gap:radius-algebras`.** Stated in this roadmap as the new §1.5, "The Banach radius algebras D_r(H, K) in ordered coordinates". It sits at the end of Layer 1, before its Examples, and keeps main's id and subject (see Ownership). The (HYP) statement for uniform groups became a proved bullet of §0.1. Every citation now points to §1.5 or §0.1: Conventions item 4, the Layer 2 intro, §§2.2, 2.3, 2.4, 3.5, 4.6, 4.7 and 4.8, the Worked examples, the NoncommutativeAndEquivariantIwasawa §0.7 contract, and the Layer 0, 2, 3 and 4 Dependencies.
- **README, `gap:frechet-stein-general`.** Stated as the new §1.4, "Fréchet–Stein algebras and coadmissible modules", including R08's hypothesis. Citations in §§2.5, 4.1, 4.3 and 4.6 and the Layer 2 and 4 Dependencies now point to §1.4. Both "What PadicLocalLanglandsForGL2Qp must provide" paragraphs were replaced by one sentence naming §§1.4 and 1.5.
- **additions.json missing.** Created as `{"additions": []}`. The package adds nothing to any supplier, and plan.json `gaps` is `[]`, so no record is owed.
- A search of README.md and Suggested.lean for `gap:`, "must provide" and "to be provided" finds nothing.

## Outcomes of the checks

- **Lean elaboration**, run from the content directory: `lake env lean <abs>/packages/LocallyAnalyticDistributionsPartII/Suggested.lean`. Output: two warnings, `79:8: declaration uses 'sorry'` and `99:8: declaration uses 'sorry'`. No errors. The new import's object file existed, so nothing was built.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 64 roadmaps, 230 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Sections check** (`gate --sections …`): `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`.
- **Citation resolver** (`roadmaps resolve README.md`): "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None." The tool did not check library names on this host. To cover them, a scratch file `#check`ed every backticked Mathlib and Tau Ceti name of the README against the pinned packages, 49 names in all, with no error. Two names live in modules with no object file at the pins, and source grep confirmed both instead:
  - `TauCeti.BalancedExtension` and `TauCeti.BalancedExtension.map`, in `TauCeti/LinearAlgebra/TensorProduct/Balanced/Extension.lean`;
  - `TauCeti.IsCompactModule.completedGroupAlgebraModule` and `TauCeti.IsCompactModule.completedSMul_of`, in `.../CompletedGroupAlgebra/Module.lean`.
- **The full package gate** was not run here, because it needs a content worktree. The worker runs it after this round.

## `#check @name` binder audit

The four declarations were `#check @`ed in one scratch file: a copy of Suggested.lean with the four commands appended. Elaborated types:

- `firstCongruenceSL2 : (p : ℕ) → [Fact (Nat.Prime p)] → Subgroup (Matrix.SpecialLinearGroup (Fin 2) ℤ_[p])`. Matches §0.2.
- `firstCongruenceProduct : (p : ℕ) → [Fact (Nat.Prime p)] → (m : ℕ) → Subgroup (Fin m → Matrix.SpecialLinearGroup (Fin 2) ℤ_[p])`. Matches §0.2.
- `isSemisimpleModule_of_finiteDimensional`: all of `p`, `[Fact p.Prime]`, `p ≠ 2`, `m`, `M`, `[AddCommGroup M]`, the module structure over `ℚ_[p] ⊗[ℤ_[p]] completedGroupAlgebra ℤ_[p] G`, `[Module ℚ_[p] M]`, `[IsScalarTower …]` and `[FiniteDimensional ℚ_[p] M]` are present. Matches the §3.8 headline; unchanged.
- `exists_surjective_algHom_end_symPower`: all of `p`, `[Fact p.Prime]`, `p ≠ 2`, `m`, `k : Fin m → ℕ`, `K : Type`, `[Field K]`, `[Algebra ℚ_[p] K]`, `[FiniteDimensional ℚ_[p] K]`, `[Algebra ℤ_[p] K]` and `[IsScalarTower ℤ_[p] ℚ_[p] K]` are present. The conclusion is ∃ Φ, (Φ (1 ⊗ₜ of g) = `PiTensorProduct.map` (i ↦ `symPowerRep K 2 (k i)` (`toGL` (`map (algebraMap ℤ_[p] K)` (g i))))) ∧ Surjective Φ. This matches the §5.2 headline paragraph.

No binder was lost. The file has no section `variable`s.

## Adversarial pass (changed and added statements)

| statement | instance | computed value | verdict |
|---|---|---|---|
| §0.1 saturation of ω_U, p odd | ℤ₃, ω = 1 + v₃, x = 9 | ω(9) = 3 > 3/2; 9 = 3·3 with ω(3) = 2 = 3 − 1 | holds |
| §0.1 (HYP) | p = 3; p = 5 | 1 + 1 = 2 > 3/2; 2 > 5/4 | holds |
| §0.1 degenerate case | G = {1} | no x ≠ 1; both conditions vacuous | holds |
| §0.1 Check, wrong valuation | ℤ_p, ω = 2 + v_p | ω(1) = 2 > p/(p−1), but 1 ∉ pℤ_p | not saturated, as stated |
| §1.2 left/right bases | S₃, H = ⟨(12)⟩, left representatives 1, (23), (123) | H(23) = H(123) = {(23), (123)}; left span has dimension 4 | old text fails |
| §1.2 inverse representatives | 1, (23), (132) | right cosets H, {(23), (123)}, {(132), (13)}; dimension 6 | new text holds |
| §1.2 degenerate cases | H = G; H = {1} | l = 1 with basis δ₁; the group basis of K[G] | holds |
| §1.4 Check, A = K | constant q_n | coadmissible = finite-dimensional; c₀ excluded | holds |
| §1.4 Check, flatness | A = K[ε]/(ε²), A₁ = K | K ⊗_A (Aε → A) is K → K, 1⊗ε ↦ 0 | K not flat; the sequence is not Fréchet–Stein |
| §1.4 Check, vanishing stage | ℚ_p(√p), a = √p | q₁(T/a) = p^{−1}/p^{−1/2} = p^{−1/2} < 1, so M₁ = 0; M_n = K for n ≥ 2 | consistent transitions |
| §1.4 Lemma 3.8 hypothesis | A = ℚ_p, B = ℚ_p⟨T⟩; B = A² | B is infinite-dimensional, so not coadmissible over A (excluded); A² is finite (allowed) | hypothesis needed and sufficient here |
| §1.5 degenerate case | H = {1} | d = 0; D_r = K | holds |
| §1.5 Check, H = ℤ_p | r = p^{−1/p} | ‖T^p/p‖_r = p·p^{−1} = 1; ‖T‖_r = p^{−1/p} | holds |
| §1.5 null versus bounded | d_{pj} = p^{−j} | \|d_{pj}\| r^{pj} = p^j·p^{−j} = 1 for every j | in D_{<r}, not in D_r |
| §1.5 no p-valuation | −I ∈ SL₂(ℤ₃) | (−I)³ = −I would force ω(−I) = ω(−I) + 1 | contradiction, as stated |
| §1.5 two-sided proof | inversion ι | ι(b^α) is an ordered monomial of weight τ_α in the basis (h_d⁻¹, …, h₁⁻¹); ω(h⁻¹) = ω(h) | isometry by basis independence |
| §2.1 Check, h = R·u | Σ πⁿuⁿ | coefficients πⁿ → 0 in the basis uⁿ, but all 1 in the basis (πu)ⁿ | strict inclusion |
| §2.1 Check, h = 0 | | Û(0)_K = Û(π·0)_K = K | equality, as stated |
| §2.3 supported distributions | H = {1} | j = 0; basis {1}; rank 1; the closure is U_r | holds |
| §2.3 supported distributions | H = G = ℤ_p, r = p^{−1/p} | \|1/n\| rⁿ: 1 at n = p, p^{−1/p} at n = 1, p^{2−p} < 1 at n = p²; ℓ = p | rank p, as in §2.2 |
| §2.3 the old product | any H | δ₁ ∈ D(H), so D(G)·D(H) = D(G) | the old object was wrong |
| §3.1 Check, T = {1} | ℤ_(3) with its 3-adic filtration | 1 + 3ℤ_(3) consists of units; Q = Â = ℤ₃ ≠ ℤ_(3) | new statement holds |
| §3.3 Check, G = {1} | R = ℤ₃ | 1, 3 ∈ S₀; 2 ∉ 1 + 3ℤ₃, so 2 ∉ S₀; R_{S₀} = ℚ₃ | holds |
| §3.6 density | G = {1} | closure of G is {1}; K[G] = K = K[[G]] | span statement holds |
| §3.8 PGL₃ witness | p = 3, q = diag(1, 1, −2)/3 | [q, E₁₃] = E₁₃, [q, E₁₂] = 0; det q = −2/27 with v₃ = −3; 1 − 3q = diag(0, 0, 3) | no stable lattice, no extension |
| §3.8 headline | SL₂^m with m = 0, 1, 2 | a = 0, level 1 in every case; for m = 0 the algebra is ℚ_p | holds |
| §3.8 (a) deeper level | PGL₃ | c = 1; 3𝔞 ⊆ sl₃(ℤ₃) stabilises ℤ₃³ | argument applies |
| §4.2 fixed χ versus evenness | G_m, trivial χ | P_x(0) = 0 = P_x(−0) although P_x is odd | the old claim fails |
| §4.2 fixed χ | SL₃ trivial; SL₃ with dχ = (1, 1, −2) | P(ρ) = 1·0·(−1) = 0 = P(−ρ); P(2, 1, −3) = −6 ≠ 6 | holds |
| §4.2 sl₂ | P_Δ | HC(Δ)(μ − 1) = ½(μ−1)² + (μ−1) = ½μ² − ½, which is even | holds |
| §4.3 antipode | G = 1 + 3ℤ₃, f(g) = g | x·f = −f; (x̃ + δ₁)(f) = 2; (x̃ − δ₁)(f) = 0 | the new form holds |
| §4.3 degenerate case | G finite | g = 0, Z = K, S = id; D_λ = D | holds |
| §4.5 inversion | F = f ∘ inv, f ∈ C^la[ν] | z·F = ((Sz)·f) ∘ inv = ν(Sz)F | F ∈ C^la[ν ∘ S] |
| §4.9 inverse | T = ℚ[u]/(u² − 2), f(1) = 0, f(u) = 1 | α(f) = u/2; β(u/2)(u) = pr₁(1) = 1; β(u/2)(1) = 0 | inverse holds; the old formula gives 1/2 |
| §4.9 degenerate case | H = {1} | T = R; β(t)(x) = tx; α(f) = f(1) | mutually inverse |
| §4.11 complete intersection | m = 0, 1, 2 | codimension 0, 1, 2 | holds |
| §4.12 lattice | p = 3, λ = 1 | a = −1 + √3; a(a + 2)/2 = (√3 − 1)(√3 + 1)/2 = 1 | holds |
| §4.12 integral weight | λ = 4, p = 3 | √9 = 3, a = 2; 2·4/2 = 4 = ½·2·4 | holds |
| §5.2 Lean headline | m = 0; k = 0, 1, 2 with m = 1 | K ≅ End_K(K); dim End = 1, 4, 9 = (k + 1)² | holds |
| §1.1 PBW injectivity | g = 0 | U = K → D(G, K) is the scalars | holds |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | NoncommutativeAndEquivariantIwasawa §0.1 | yes | yes | uniform groups and the lower p-series |
| §0.1 | NoncommutativeAndEquivariantIwasawa §0.7 | yes | yes | ω_U with c₀ = 1 for odd p, the definition of saturation, uniqueness of roots |
| §0.1 | NoncommutativeAndEquivariantIwasawa §0.13a | yes | yes | item 1: Log H of a p-saturated H |
| §0.1 | NoncommutativeAndEquivariantIwasawa §§0.2, 0.6 | yes | yes | analytic structure; ordered coordinates |
| §1.1 | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | D(G, K), convolution, Diracs, pushforward, biduality |
| §1.1 | NoncommutativeAndEquivariantIwasawa §§0.2, 0.6 | yes | yes | |
| §1.1 | LocallyAnalyticDistributions §§0.2, 0.3 | yes | yes | Hahn–Banach is in §0.2; charts are §0.3 |
| §1.2 | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | open-subgroup comparison |
| §1.2 | NoncommutativeAndEquivariantIwasawa §0.3 | yes | yes | crossed products of Iwasawa algebras |
| §1.4 | LocallyAnalyticDistributions §0.0 | yes | yes | limits and strict maps |
| §1.4 | LocallyAnalyticDistributions §0.2 | yes | yes | open mapping, strict countable limits |
| §1.5 | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | D(H, L) is Fréchet–Stein with noetherian radius algebras and flat transitions |
| §1.5 | NoncommutativeAndEquivariantIwasawa §§0.5, 0.6, 0.7 | yes | yes | Zariskian lifting; coordinates; p-valuations and ordered bases |
| §1.5 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | partly | ordered series for uniform U; the case of a general p-valued H is part of the §1.5 target (ST03 §4, pp. 15–17) |
| §1.5 | PadicFunctionalAnalysis §4.4 | yes | yes | one-variable Amice theorem; §1.5 states the case of d variables |
| §2.1 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | |
| §2.3 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | |
| §2.4 | NoncommutativeAndEquivariantIwasawa §0.6 | yes | yes | |
| §2.5 | LocallyAnalyticDistributions §§0.2, 0.3 | yes | yes | |
| §3.1 | NoncommutativeAndEquivariantIwasawa §0.5 | yes | yes | |
| §3.2 | NoncommutativeAndEquivariantIwasawa §§0.5, 0.7, 0.8 | yes | yes | Schneider Theorem 28.3 in §0.8 |
| §3.8 | NoncommutativeAndEquivariantIwasawa §0.3 | yes | yes | |
| §4.1 | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | D(G, K) as a Fréchet–Stein algebra |
| §4.1 | LocallyAnalyticDistributions §0.2 | yes | yes | |
| §4.1 | LieHighestWeight Layer 7 | yes | yes | the centre of U(L) and HC |
| §4.2 | LieHighestWeight Layer 7 | yes | yes | |
| §4.3 | LocallyAnalyticDistributions §§0.2, 0.3 | yes | yes | |
| §4.3 | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | strong dual |
| §4.5 | PadicMeasuresIwasawaAlgebras Layer 0 and §1.7 | yes | yes | |
| §4.5 | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | ℚ_p[[G]] → D(G, ℚ_p) |
| §4.9 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes | Ext |
| §4.13 | LieHighestWeight Layers 3 and 7 | yes | yes | Layer 3 is Verma modules; Layer 7 the centre and HC |
| §5.2 | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | Schikhof duality |
| §5.2 | PadicMeasuresIwasawaAlgebras §1.7 | yes | yes | |

## Ownership

This roadmap owns §1.4 (the coadmissible-module theory of an arbitrary Fréchet–Stein algebra) and §1.5 (the radius algebras in ordered coordinates):

- PadicLocalLanglandsForGL2Qp §0.1 on main states the Fréchet–Stein property and coadmissibility for D(H, L) only, with no ordered-coordinate radius algebras. So writing these as an addition to that roadmap would be wrong.
- On main, this roadmap's own later version already states them as §§1.4–1.5, under the same ids and subjects.
- Roadmaps on main already cite them from here: RelativeFarguesFontainePartII (§1.4), LocallyAnalyticRepresentationsOfLocalGroups (§§1.4, 1.5) and PadicLocalLanglandsForGL2QpPartII (§1.5).

Ownership against open roadmap pull requests was checked with `roadmaps grep` over the open heads and with `scratch/overlaps.md`. No open roadmap states either theory; the only open match is a copy of RelativeFarguesFontainePartII's citation of §1.4. No declaration of Suggested.lean takes the name of another roadmap's declaration.

## Notes for the maintainer

- **A later version of this roadmap is already on main.** The board package is an older, divergent text of `TauCetiRoadmap/LocallyAnalyticDistributionsPartII`, which main already has (807 lines, more revised). The overlap tool reported no second copy, but main's folder confirms it. This round repaired the package as asked and kept main's ids for the new sections (§1.4, §1.5) so that the citations above stay valid. Whether to port these repairs as a revision of main's text or close the package is the author's decision.
- **LieHighestWeight has changed on main.** Its Layer 0 no longer states the sl₂ classification, and its Layer 5 no longer states Weyl's theorem. The package's citations of "LieHighestWeight Layer 0/5", and of Layer 3 for PBW, now name the native Tau Ceti declarations instead: `TauCeti.exists_isIrreducible_hasPrimitiveVectorWith`, `TauCeti.finrank_eq_of_hasPrimitiveVectorWith`, `TauCeti.lieModuleEquivOfHasPrimitiveVectorWith`, `TauCeti.exists_isCompl_of_isKilling` and `Module.Basis.pbwBasis`. Affected: §§1.1, 2.1, 2.5, 3.2, 3.8, 3.9, 3.10 and 5.2, plus the dependency paragraphs.
- **New Source corrections item 11.** Ardakov–Brown's inverse formula in §5.4 omits the twisting cocycle. Their Lemma is unaffected.
- **New name.** Suggested.lean gains `exists_surjective_algHom_end_symPower`, the same name and statement as on main. No name that other roadmaps cite was changed or removed.
- **Additions.** No supplier additions; `additions.json` is `{"additions": []}`. metadata.toml and design/plan.json are unchanged.
