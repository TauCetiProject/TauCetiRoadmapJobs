# Repair of LocallyAnalyticDistributionsPartII (package, round 3)

Findings settled: the seventeen findings R01–R17 of REV-PKG-LocallyAnalyticDistributionsPartII~2. The review lists no small corrections or format notes. Every finding was checked against the cached legal sources, the pinned Mathlib and Tau Ceti, and the supplier roadmaps on main. All seventeen hold, and all seventeen are applied. Files edited: `packages/LocallyAnalyticDistributionsPartII/README.md`, `Suggested.lean`, `sources.toml`, and the top-level `gaps` list of `design/plan.json`.

## R01 (P1) — applied

§4.3: D(G, K)_λ ≅ C^la[λ]′_b → D(G, K)_λ ≅ C^la[λ ∘ S]′_b, i.e. Ann(C^la[ν]) = D·ker(ν ∘ S). The proof computes the transpose through the inversion (ι = S on U(g_K)) and adds the torus witness (2 ≠ 0). Propagated to §4.5 (density of both eigenspaces), §4.6, Source corrections item 10 (Fu, Theorem 5.2) and the `Suggested.lean` docstring.

## R02 (P1) — applied

§2.3: "closure of D(G, K)·D(H, K)" → the closure D_r(G, K)_H of the distributions supported in H (Kohlhaase, Definition 1.2.1, Lemma 1.2.10), equal to the closure of D(H, K)·U(g_K). It is free over U_r(g, K) on the b^α supported on H's coordinates, of rank ℓ₁⋯ℓ_j. Controls: H = {1} has rank 1, the product rank p.

## R03 (P1) — applied

§3.8 notes that Ardakov–Wadsley assume 𝔾 simply connected (§6.7, p. 45). (P) and (a) stay general, with a density argument for (a). (b) becomes an equivalence with the modules that admit a p^a𝔤-stable lattice, unrestricted when 𝔾 is simply connected; (c) requires simple connectivity. PGL₃ counterexample added (§3.8, §3.9 Check); §3.9's existence bullet now assumes a Chevalley lattice.

## R04 (P1) — applied

§1.2: the left-coset representatives g_i give the right D(H, K)-basis and their inverses give the left basis. The S₃ example is added (dimension 4 < 6 for the left span, 6 for the inverses). The common basis for normal H is kept.

## R05 (P1) — applied

§4.9: inverse β(Σ r_g ḡ)(h̄) = r_{h⁻¹} → β(t)(x) = pr₁(tx), with right T-linearity and both compositions justified, and the ℚ[u]/(u² − 2) witness (1 against 1/2). New Source corrections item 11 records the error in Ardakov–Brown §5.4, p. 17 (AB07 line 626 of the worker's extraction). The Ext theorem is unchanged.

## R06 (P1) — applied

§4.2: "exactly when the P_z are even" → for a fixed χ, P_z(dχ + ρ) = P_z(−(dχ + ρ)) for every generator; evenness is equivalent to equality for all χ, the dχ forming a Zariski-dense ℤ_p-lattice. Controls: the trivial characters of G_m and SL₃ (0 = 0 with P odd) and the SL₃ character (−6 ≠ 6).

## R07 (P1) — applied

§3.3 Check: "S₀ = R ∖ {0}" becomes S₀ = ⋃_a p^a(1 + pR). For R = ℤ₃, 1 and 3 lie in S₀ but 2 does not. The set is proper because p is odd (−1 ∉ S₀). The localisation is still K.

## R08 (P2) — applied

The README contract for gap:frechet-stein-general and its new plan.json `gaps` entry now state Lemma 3.8 with its hypothesis: A → B continuous and unital, B coadmissible as a left A-module (ST03 lines 474–477). The README adds the control A = K, B = K⟨T⟩, against B = K². The gap stays with PadicLocalLanglandsForGL2Qp §0.1.

## R09 (P2) — applied

§2.1: the PBW bullet now cites `Module.Basis.pbwBasis`, `Module.Basis.pbwBasis_eq_prod_pow` and `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv`; the duplicated independence argument and the "not a library theorem" sentence are deleted. The same citation is repaired in §§1.1, 2.5, 3.2, the Needs and Dependencies lines, the scope and the supplier contracts (see the maintainer notes).

## R10 (P2) — applied

`Suggested.lean` now states `exists_surjective_algHom_end_symPower`: the review's probe in product form (m factors, k ∈ ℕ^m), using `TauCeti.symPowerRep`, `PiTensorProduct.map` and `TauCeti.completedGroupAlgebra.of`. The docstring moves Peter–Weyl from "not statable" to "stated"; §5.2 names the statement with its proof route, and the Summary lists it as a headline.

## R11 (P2) — applied

§3.1 Check: for T = {1}, S = 1 + F_{−1}A consists of units, so A_S = A and Q_T(A) = Â. This equals A exactly when A is complete. ℤ_(p) (Q = ℤ_p ≠ A) is added beside ℤ_p (Q = A).

## R12 (P3) — applied

§4.11: "commutative hypersurface" becomes the complete intersection 𝔽_p[ε^±][F_i, H_i, E_i]/(q_i^{p^n})_i. Its relations, one per block of variables and each monic in H_i, form a regular sequence, so the codimension is m: a hypersurface only for m = 1. Being a complete intersection, it is Gorenstein. No other occurrence of "hypersurface" remains.

## R13 (P3) — applied

§3.9: "§9.2, Theorem and its proof, p. 61" becomes "§9.2, Proposition and its proof, p. 61" (AW13 line 2816). The §9.2 Corollary is cited where semisimplicity is used (§3.8). No other "§9.2, Theorem" remains.

## R14 (P3) — applied

§3.8: the congruence depth is renamed a (p^{a+1}𝔤 = R ⊗ L_G, U_n ≅ Û(𝔤)_{n+a,K}). The headline sentence now reads "the congruence depth is a = 0 and the level a + 1 = 1, whatever the number m of factors". The Lean m was already the factor count.

## R15 (P3) — applied

§2.1 Check: the strict inclusion is now stated for h ≠ 0 with a basis vector u (for instance h = R·u). h = 0 is kept as the equality control, Û(π·0)_K = K.

## R16 (P3) — applied

§3.6 proof sketch: "dense subgroup G" becomes the K-linear span K[G], which is dense, together with the augmentation argument that G itself is not dense. The other density claims (§§1.1, 1.3, 3.9) already concern spans.

## R17 (P3) — applied

§4.12: the map is ℤ_p-linear on t₀ and extended R-linearly to R ⊗_{ℤ_p} t₀ = ⊕ R h_i, the domain §4.13 uses. The p = 3, λ = 1 witness is added: a(√3h) = √3(−1 + √3), and ℤ₃h is not an R-module.

## Gate failures

- **sources.toml: source 15 (DG70): missing authors.** Added `authors = "Michel Demazure, Pierre Gabriel"`. The run-together title becomes "Groupes algébriques, Tome I". Key, status (`waived`) and locator are unchanged. AB07's `cited_for` gains "Source corrections". `sources check`: 0 problems.
- **gap:frechet-stein-general and gap:radius-algebras not declared.** Added both to the top-level `gaps` of `design/plan.json`, each with `slug`, `supplier` = PadicLocalLanglandsForGL2Qp, `section` = 0.1 and a one-sentence `needs`; the first carries R08's hypothesis. Both slugs already have their "What PadicLocalLanglandsForGL2Qp must provide (gap:…)" lines under Exact supplier contracts. Nothing else in plan.json changed (the diff touches only `gaps`). PadicLocalLanglandsForGL2Qp §0.1 on main still states the Fréchet–Stein theory for D(H, L) only, so both gaps are genuine.

## Checks run

- **Elaboration.** `lake env lean` on the package `Suggested.lean` from the content checkout: exit 0. The only diagnostics are `declaration uses 'sorry'` at lines 78 and 98. The imports are Mathlib and two built Tau Ceti modules (`…CompletedGroupAlgebra.Basic`, `…ClassicalGroups.SymmetricPower`), so no targeted build was needed.
- **Binder check.** `#check @` of all four declarations in one scratch copy. Each elaborated type matches its README statement and no binder is lost:
  - `firstCongruenceSL2` and `firstCongruenceProduct` keep `Fact p.Prime`.
  - `isSemisimpleModule_of_finiteDimensional` keeps `p ≠ 2`, the module, the ℚ_p-module, the scalar tower and finite dimension.
  - `exists_surjective_algHom_end_symPower` keeps `p ≠ 2`, `Field K`, `Algebra ℚ_[p] K`, `FiniteDimensional ℚ_[p] K`, `Algebra ℤ_[p] K` and the tower.
- **Dependency check** (the brief's command), output:

  ~~~text
  depcheck: 22 roadmaps, 100 edges, 0 problem(s)
  ~~~

  No UPWARD, CYCLE or moved line.
- **Citations.** `roadmaps resolve` on the README found no unresolved citation or local name. It does not check library names, so I checked every new Tau Ceti and Mathlib name at the pins:
  - `#check` for `TauCeti.finrank_eq_of_hasPrimitiveVectorWith`, `TauCeti.symPowerRep`, `PiTensorProduct.map` and `Matrix.SpecialLinearGroup.toGL`.
  - Source-level namespace checks for `Module.Basis.pbwBasis`, `Module.Basis.pbwBasis_eq_prod_pow`, `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.IsCompactModule.completedSMul_of`. Their object files are not built on this host, and building modules that `Suggested.lean` does not import is outside the permitted commands.
  - `TauCeti.exists_isCompl_of_isKilling` lies outside the `IsAlgClosed` section: it needs only a characteristic-zero field, `IsKilling` and finite dimension.
- **Package gate.** The `gate <worktree> <Name>` command expects the content-repository layout and reports the board folder as missing files, so it cannot run here. Its two failing rules were checked directly: sources check 0 problems, and both README gap slugs are declared with `needs`, `supplier` and `section`.
- **Ownership.** I searched main and the open pull requests (`roadmaps grep`) for the new Lean headline. The only other Peter–Weyl owner is CompactGroups/CompactGroupsPartII (complex L² theory on compact groups), a different object. §5.2 was already this roadmap's own target.

## Adversarial pass (statements added or changed)

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §1.2 bases | S₃, H = ⟨(12)⟩, reps 1, (23), (123) | left cosets {e,(12)}, {(23),(132)}, {(123),(13)}; H(23) = H(123) = {(23),(123)}; left span dim 4; inverses 1, (23), (132) give right cosets H, {(23),(123)}, {(132),(13)}, span 6 | corrected statement holds |
| §2.1 PBW (native) | h = 0; h = Ru; sl₂(ℤ₃) | 1 monomial; u^n; h^a e^b f^c, filtered degree ≤ 1 has 1 + 3 = 4 | matches `pbwBasis` |
| §2.1 strict inclusion | h = Ru; h = 0 | Σπⁿuⁿ: coefficients πⁿ → 0 in Û(h)_K, 1 in Û(πh)_K; h = 0: K = K | needs h ≠ 0 |
| §2.3 supported closure | G = ℤ_p, r = p^{−1/p}, H = {1}, H = G | ℓ = p (sup at n = p: 1 > p^{−1/p}); ranks 1 and p; product closure rank p for H = {1} | objects differ; formula holds |
| §3.1 Check | ℤ_(3), ℤ₃ | S = 1 + 3A, units in both; Q = ℤ₃ in both; ℤ_(3) ≠ ℤ₃ | completeness needed |
| §3.3 Check | R = ℤ₃; p = 2 control | 1, 3 ∈ S₀; 2, −1 ∉ S₀; R = ℤ₂: every unit ≡ 1, S₀ = ℤ₂ ∖ {0} | "proper" needs p odd (Layer 3 assumes it) |
| §3.6 density | G = {1} | closure of G = {1}, augmentation 1; span = K dense | span, not set |
| §3.8 (a) general | 𝔾 = PGL₃, p = 3 | f.d. U_n-module V′: image of U_n in End(V′) is the closure of the image of U(𝔤_K), which equals that image (finite-dimensional); Weyl gives complements | holds without simple connectivity |
| §3.8 (b) | PGL₃, a = 0 | 𝔞 = sl₃(ℤ₃) + ℤ₃q; [q,E₁₃] = E₁₃, [q,E₂₃] = E₂₃, [q,E₁₂] = 0; det q = −2/27, v₃ = −3; 1 − 3q acts by diag(0,0,3); 3𝔞 ⊆ sl₃(ℤ₃) stabilises ℤ₃³ | unrestricted equivalence fails; corrected form holds |
| §3.8 headline depth | m = 0, 1, 2 | a = 0, level 1 each time | no collision |
| §3.9 lattice existence | sl₂(R)^m; 𝔞 | Sym^k(R²) stable; no 𝔞-stable lattice in ℚ₃³ | Chevalley hypothesis needed |
| §4.2 fixed χ | G_m trivial; SL₃ trivial; SL₃ dχ = (1,1,−2) | P_x(0) = 0 = −P_x(0); P_{C₃}(1,0,−1) = 0 = P_{C₃}(−1,0,1); P(2,1,−3) = −6, P(−2,−1,3) = 6 | criterion at a point is not evenness |
| §4.3 duality | torus 1 + 3ℤ₃, f(g) = g; SL₂^m; finite G | x·f = −f; (x̃+δ₁)(f) = 2, (x̃−δ₁)(f) = 0; S(Δ) = Δ, so λ∘S = λ; g = 0: D_λ = K[G], dual of all functions | antipode required; type A₁ unchanged |
| §4.5 inversion | torus, f = g | f∘inv = g⁻¹ has x-eigenvalue +1 = ν(Sx) | inversion carries [ν] to [ν∘S] |
| §4.9 Frobenius inverse | ℚ[u]/(u²−2); ℚ[C₂] | α(f) = u/2; pr₁(u/2·u) = 1, pr₁(u/2) = 0; coordinate formula gives 1/2; trivial cocycle: both give f(σ) | pr₁ formula is the inverse |
| §4.11 graded ring | m = 0, 1, 2; p = 3, n = 1 | codimension 0, 1, 2; q_i³ has H_i-degree 6, leading coefficient 2^{−3} = 2^{−1} in 𝔽₃ | complete intersection, Gorenstein |
| §4.12 character | p = 3, λ = 1, R = ℤ₃[√3] | a = −1+√3; a(a+2)/2 = (3−1)/2 = 1; a(√3h) = 3 − √3 | R-linear on ⊕Rh_i only |
| §5.2 headline | m = 0; k = 0; m = 1, k = 1, 2 | K → End_K(K) = K; augmentation; dim End = 4, 9 = (k+1)² | statement sound |
| gap:frechet-stein-general | A = K, B = K⟨T⟩; B = K² | B coadmissible over B, infinite-dimensional over K; K² finite over both | hypothesis needed |

## For the maintainer

- **The board copy is stale against main.** The content repository's main already carries this roadmap (TauCetiRoadmap/LocallyAnalyticDistributionsPartII, merged from the port and revised since). Main's text already contains most of the repairs above, plus later changes. The two supplier gaps are replaced there by targets §1.4 (Fréchet–Stein algebras) and §1.5 (radius algebras). There is also a big-cell construction in §4.4, and LieHighestWeight §9.2 and ReductiveGroups suppliers. As instructed, this round repairs only the board package, sentence by sentence. If the package is ever re-submitted as a revision of main, it must start from main's text, or it would drop main's §1.4 and §1.5.
- **Names.** The new Lean declaration has the same fully qualified name as main's copy of this same roadmap, `TauCetiRoadmap.LocallyAnalyticDistributionsPartII.exists_surjective_algHom_end_symPower`. It is the same roadmap, not a clash with another roadmap. No name that other roadmaps cite changed.
- **LieHighestWeight citations.** On main, LieHighestWeight's former Layers 0 (sl₂ representations), 3-PBW and 5 (complete reducibility) are Tau Ceti declarations. Its scope says consumers cite the declaration, and its table of former layer numbers maps them. This README now cites `Module.Basis.pbwBasis`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.finrank_eq_of_hasPrimitiveVectorWith` directly. It keeps LieHighestWeight Layer 3 (Verma modules) and Layer 7 (centre, Harish-Chandra), whose subjects are unchanged.
- **Sources.** No new source and no `needs-references.toml` request. All locators added are in cached texts:
  - Kohlhaase §1.2, pp. 5–8;
  - Ardakov–Wadsley 2013 §6.7, p. 45, and §9.2, p. 61;
  - Ardakov–Brown §5.4, p. 17;
  - Fu, Theorem 5.2, p. 16;
  - Schneider–Teitelbaum 2002, proof of Lemma 3.1, p. 13.
- **No suspicious instructions** were found in the review or in the fetched texts.
