# FIX-PKG-LocallyAnalyticDistributionsPartII~3

Repair round for the 17 findings of `REV-PKG-LocallyAnalyticDistributionsPartII~2` (R01–R17: seven P1, four P2, six P3) and the three gate failures. I checked every finding against the cached sources (FU24, ST02, ST03, AW13, AW14, AB07, KOH07), the pinned Mathlib and Tau Ceti, and the suppliers on main. All 17 are correct, and all 17 are repaired in this package. Files changed: `packages/LocallyAnalyticDistributionsPartII/README.md`, `Suggested.lean`, `sources.toml` and `design/plan.json` (top-level `gaps` only). `metadata.toml` is unchanged.

**Read this first (maintainer):** this roadmap is already on content main, at a later and different revision than this board package (see "For the maintainer").

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R01 (P1) — applied

§4.3: "D_λ ≅ C^la[λ]′_b; Ann(C^la[λ]) = D·ker λ" → "Ann(C^la[ν]) = D·ker(ν∘S); D_λ ≅ C^la[λ∘S]′_b", with the transpose computed as μ(z·f) = (μ∗S(z))(f). New Checks: the G_m torus witness (2 ≠ 0) and S(Δ) = Δ. §4.1 now names the action. §4.5 now gets density of C^la[λ∘S] by inversion. Also changed: §4.6 sketch, Source correction 10, and the Suggested.lean docstring.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R02 (P1) — applied

§2.3: "closure of D(G,K)·D(H,K) … basis in K[H]" → "the closure D_r(G,K)_H of the distributions supported on H (Kohlhaase Definition 1.2.1), a free right U_r(g,K)-module on the b^α with α_i < ℓ_i for i ≤ j and α_i = 0 for i > j, of rank ℓ₁⋯ℓ_j". Compatibility is now defined, and D(H,K) is stated over U_r(h,K). New Check: H = {1} has rank 1, H = G has rank p.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R03 (P1) — applied

§3.8 (b) now has three parts:
- Lie modules are equivalent to finite-dimensional U₀-modules.
- These are exactly the U(𝔤_K)-modules that have a p^a𝔤-stable lattice.
- For simply connected 𝔾 this is all of them (AW13 §6.7, §9.2).

(c) now assumes simple connectedness, and (a) has a general proof sketch. In §3.9, the claim "a lattice exists for every W" now holds only for Chevalley-span lattices. New Check: the PGL₃ example at p = 3.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R04 (P1) — applied

§1.2: "free left and right D(H,K)-module on δ_{g_i}" → "free right module on δ_{g_i} (left-coset representatives) and free left module on δ_{g_i⁻¹}; one common basis when H is normal". The S₃ witness (left span of dimension 4, not 6) is added inline. I checked the other occurrence, §2.4, and it is correct: G^{p^n} is normal.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R05 (P1) — applied

§4.9: "inverse β(Σ r_g ḡ)(h̄) = r_{h⁻¹}" → "β(t)(x) = pr₁(tx)". The sketch now verifies linearity and β∘α = id, and shows that the coordinate formula is right exactly when (h⁻¹)‾h̄ = 1. New Checks: the twisted ℚ[u]/(u²−2) example and the group-ring control. New Source corrections item 11 records the AB07 §5.4 formula without copying it.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R06 (P1) — applied

§4.2: "dχ∘HC∘S = dχ∘HC exactly when the P_z are even" → "for fixed χ, exactly when P_z(dχ+ρ) = P_z(−(dχ+ρ)); for every χ, exactly when every P_z is even (the dχ form a Zariski-dense lattice)". The SL₃ Check gains the trivial character: P_{C₃}(ρ) = 0 = P_{C₃}(−ρ).

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R07 (P1) — applied

§3.3 Check: "S₀ = R ∖ {0}" → "S₀ = ⋃_a p^a(1 + pR); for R = ℤ₃, 1 and 3 lie in S₀ but 2 does not; the localisation is still K, since p ∈ S₀".

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R08 (P2) — applied

The gap:frechet-stein-general contract: "restriction of coadmissibility along a map of Fréchet–Stein algebras" → "for a continuous unital A → B with B coadmissible as a left A-module, coadmissibility over B iff over A (ST03 Lemma 3.8)". It also gives the counterexample A = K, B = K⟨T⟩. The same text is in the plan.json gap entry.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R09 (P2) — applied

§2.1 now cites `Module.Basis.pbwBasis`, `Module.Basis.pbwBasis_eq_prod_pow` and `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv` in place of "span here + independence from LieHighestWeight Layer 3". The same pattern is repaired in §1.1 (bullet, Needs), §2.5 Needs, §3.2 Needs, the Layers 1–3 Dependencies, Scope, the From Tau Ceti contract (the "not a library theorem" sentence is removed) and the LieHighestWeight contract, which now lists Layer 3 for Verma modules only.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R10 (P2) — applied

New headline `exists_surjective_algHom_end_symPower`. For K/ℚ_p finite, p odd and k ∈ ℕ^m, it gives a surjective K-algebra map K ⊗_{ℤ_p} ℤ_p[[G₁^m]] → End_K(⨂_i Sym^{k_i}(K²)) through which each g acts by `PiTensorProduct.map` of `TauCeti.symPowerRep`. Also: a new import `TauCeti.RepresentationTheory.ClassicalGroups.SymmetricPower`; the "not statable" item is removed from the docstring; §5.2, the Layer 5 Needs/Dependencies and the contracts name it.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R11 (P2) — applied

§3.1 Check: "S are units when complete, Q_T(A) = A" → "S = 1 + F_{−1}A consists of units (Zariskian), A_S = A, Q_T(A) = Â, which equals A exactly when the filtration is complete; ℤ_(p) gives ℤ_p ≠ A, and ℤ_p gives A".

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R12 (P3) — applied

§4.11 sketch: "graded ring is a commutative hypersurface" → "a commutative complete intersection by the m symbols. Each symbol is monic up to a unit in its own H_i, so they form a regular sequence. It is a hypersurface only for m = 1, and always Gorenstein of finite Krull dimension, hence Auslander–Gorenstein (AW13 Proposition 2.5(b))".

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R13 (P3) — applied

§3.9: "Ardakov–Wadsley 2013, §9.2, Theorem and its proof, p. 61" → "§9.2, Proposition and its proof, p. 61" (AW13 line 2816). The new §3.8 text cites "§9.2, Corollary" for semisimplicity (AW13 line 2833). No other "§9.2, Theorem" remains.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R14 (P3) — applied

§3.8: the depth parameter m → a, with "p^{a+1}𝔤 = R ⊗ L_G" and "U_n ≅ Û(𝔤)_{n+a,K}, U₀ = Û(p^a𝔤)_K". The headline paragraph "level is m + 1 = 1" → "depth a = 0 and level a + 1 = 1, whatever the number m of factors". The Lean `m` was already only the factor count.

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R15 (P3) — applied

§2.1 Check: "Û(πh)_K is a proper subalgebra of Û(h)_K" → "for h = R·u (and for every nonzero h, built on one basis vector) … proper; for h = 0 both are K".

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R16 (P3) — applied

§3.6 sketch: "agreement with exp(log g) holds on the dense subgroup G" → "a continuous K-linear map is determined by its values on G, since the K-linear span K[G] (not G itself) is dense in K[[G]]". I found no other "dense subgroup".

## REV-PKG-LocallyAnalyticDistributionsPartII~2/R17 (P3) — applied

§4.12: "the R-linear character a : t₀ = ⊕ ℤ_p h_i → R" → "the ℤ_p-linear map t₀ → R, extended R-linearly to the character a : R ⊗_{ℤ_p} t₀ = ⊕ R h_i → R of §4.13". The same pattern in §4.13 is fixed: 𝔤, t and b⁺ are now named as R-lattices, the Lie algebras of the base change to R, as in AW14 §§4.1, 4.5.

## Checks run

- **Elaboration.** `lake env lean` on the absolute path of the package's `Suggested.lean`, run from the content checkout, exits with only `declaration uses 'sorry'` at lines 78 and 97. Both imported Tau Ceti modules already had object files.
- **Binder check.** I put `#check @name` for all four declarations in one scratch file and elaborated it once. Every needed binder is in each elaborated type:
  - `isSemisimpleModule_of_finiteDimensional` keeps `Fact p.Prime`, `p ≠ 2`, both module structures, the scalar tower and `FiniteDimensional`.
  - `exists_surjective_algHom_end_symPower` keeps `Fact p.Prime`, `p ≠ 2`, `k : Fin m → ℕ`, `Field K`, `Algebra ℚ_[p] K`, `FiniteDimensional ℚ_[p] K`, `Algebra ℤ_[p] K` and `IsScalarTower ℤ_[p] ℚ_[p] K`.
  - The two definitions keep `Fact p.Prime`.

  Nothing changed as a result. The file declares no section variables.
- **Library names.** The resolver did not check external Lean names, so I checked every backticked Mathlib name in the README with `#check` (all resolve; the bare `Ext` resolves as `CategoryTheory.Abelian.Ext`). The Tau Ceti names whose modules have no object file I opened at the pin:
  - `Module.Basis.pbwBasis` and `Module.Basis.pbwBasis_eq_prod_pow`: `TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Basis.lean`, lines 96 and 175.
  - `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv`: `PBW/Injective.lean`, line 213.
  - `TauCeti.IsCompactModule.completedGroupAlgebraModule` and `completedSMul_of`: `CompletedGroupAlgebra/Module.lean`, lines 322 and 251.
  - `TauCeti.casimirElement`, `TauCeti.UniversalEnvelopingAlgebra.pbwFiltration` and `span_orderedPBWMonomials_eq_pbwFiltration`, in their files.
- **Dependency check.** The command of the brief prints:

  ```text
  depcheck: 22 roadmaps, 100 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or moved line. All suppliers are on main: PadicLocalLanglandsForGL2Qp, NoncommutativeAndEquivariantIwasawa, LocallyAnalyticDistributions, PadicMeasuresIwasawaAlgebras and LieHighestWeight.
- **Gate.** `gate` on a scratch copy of README, Suggested.lean and metadata reports all counters 0 and OK. An earlier pass flagged `_{…}` outside code spans in five of my new lines; I wrapped those in backticks. `sources check` on the manifest reports 0 problems. `roadmaps resolve` reports no unresolved citations or names.

## Gate failures

- **sources.toml, source 15 (DG70), missing authors.** Added `authors = "Michel Demazure, Pierre Gabriel"` and corrected the malformed title to "Groupes algébriques, Tome I". The key and the `waived` status are unchanged. While there I split FROM03's malformed title, which repeated the author and preprint number, into `title` and `venue`. Other manifest changes: ST03 `cited_for` gains §3.8 and AB07 `cited_for` gains "Source corrections".
- **gap:frechet-stein-general not declared.** Added to the top-level `gaps` of `design/plan.json` (supplier PadicLocalLanglandsForGL2Qp, section 0.1), with a one-sentence `needs`. It matches the README contract, including R08's hypothesis and ST03 Proposition 2.1, which the new §3.8 sketch uses.
- **gap:radius-algebras not declared.** Added the same way, its `needs` matching the README contract. Supplier §0.1 on main proves Fréchet–Stein only for D(H, L) and gives no ordered-coordinate radius algebras, so both gaps are genuine.

## Adversarial pass

| Statement | Instances | Computed values | Result | Change |
|---|---|---|---|---|
| §4.3 Ann(C^la[ν]) = D·ker(ν∘S) | 𝔾 = G_m, G = 1+3ℤ₃, exp(tx) = e^t, f(g) = g | x·f = d/dt(e^{−t}g) = −f, so ν(x) = −1 and ν∘S(x) = 1; (x̃−δ₁)(f) = 1−1 = 0; (x̃+δ₁)(f) = 1+1 = 2 | Twisted form holds, untwisted fails | R01 |
| same | f(g) = g⁻¹ | x·f = +f; (x̃+δ₁)(f) = −1+1 = 0 | Consistent with ν ↔ ν∘S | Check |
| §4.3 transpose | central z: (z·f)(x) = S(z)(h ↦ f(xh)) | ⟨μ, z·f⟩ = (μ∗S(z))(f); image D·S(ker ν) = D·ker(ν∘S) | Formula as stated | sketch |
| §4.5 inversion | torus, f = g | f̌ = g⁻¹ has eigenvalue +1 = ν∘S(x); sup norm preserved | C^la[λ] → C^la[λ∘S] isometric | sketch |
| §4.3 for SL₂ | S(½h²−h+2ef) = ½h²+h+2fe | = Δ (Conventions 6) | λ∘S = λ | none |
| §1.2 transversals | S₃, H = ⟨(12)⟩, reps 1, (23), (123), composed as functions | left cosets {1,(12)}, {(23),(132)}, {(123),(13)}; H(23) = H(123) = {(23),(123)}; inverses 1, (23), (132) give right cosets {1,(12)}, {(23),(123)}, {(132),(13)} | Left span dimension 4 vs 6 | R04 |
| §2.3 supported closure | G = ℤ_p, r₁ = p^{−1/p}; H = {1}, H = G | ℓ = p; ranks 1 and p; D(G)·D({1}) = D(G) has rank p; K[{1}] supports at most rank 1 | Corrected object | R02 |
| §2.1 properness | h = Ru; h = 0 | Σπⁿuⁿ: coefficients πⁿ → 0 in u, all 1 in πu; h = 0 gives K = K | Needs h ≠ 0 | R15 |
| §3.1 T = {1} | A = ℤ_(3); A = ℤ₃ | S = 1+3A ⊆ A^×, A_S = A; completions ℤ₃ ≠ ℤ_(3) and ℤ₃ = ℤ₃ | Q = Â | R11 |
| §3.3 trivial group | R = ℤ₃ | S₀ ∋ 1 (a = 0), 3 (a = 1); 2 has residue 2 ≠ 1 so 2 ∉ S₀; R[1/3] = ℚ₃ | Localisation is still K | R07 |
| §3.6 density | G = {1} | K[G] = K = K[[G]]; the set {1} has augmentation 1, so 0 is not in its closure | Span, not set | R16 |
| §3.8/§3.9 lattice | p = 3, 𝔞 = sl₃(ℤ₃)+ℤ₃q, q = diag(1,1,−2)/3 | [q,E₁₃] = (1/3+2/3)E₁₃ = E₁₃; [q,E₁₂] = 0; det q = −2/27, v₃ = −3; 1−3q = diag(0,0,3) on ℚ₃³ | No stable lattice; W not a Lie module | R03, Check |
| same, the group | (1+3M₃(ℤ₃))/(1+3ℤ₃) | log bijective (v(3) = 1 > 1/2); log = 3M₃/3ℤ₃I ≅ 3𝔞 via X ↦ X−(trX/3)I; g³ scalar ⇒ log g ∈ 3ℤ₃I ⇒ g scalar | Torsion-free, [3𝔞,3𝔞] ⊆ 9𝔞, uniform | none |
| same, image of Lie(PGL₃) | X ∈ gl₃(ℤ₃), tr X = t | X−(t/3)I = (X + t(E₁₁+E₂₂) − tI) + (−t)q | Image is exactly sl₃(ℤ₃)+ℤ₃q | none |
| §3.8 (a) general | finite-dimensional U_n-module V | ST03 Prop. 2.1: action continuous; U(𝔤_K) dense ⇒ submodules U_n-stable; Weyl complement | No simple connectedness needed | sketch |
| §3.8 (b) End = K | simple V, split 𝔤_K | simple over U(𝔤_K), a highest weight module, End = K | Holds generally | none |
| §3.8 depth vs factors | m = 0, 1, 2 copies of G₁ | a = 0, level 1 each time; old text gave m+1 = 1, 2, 3 | Notation separated | R14 |
| §4.2 fixed-χ criterion | SL₃, χ = 1: dχ+ρ = (1,0,−1); χ with dχ = (1,1,−2) | P_{C₃}(ρ) = 1·0·(−1) = 0 = P(−ρ); P(2,1,−3) = −6 vs P(−2,−1,3) = 6 | Agreement at a point ≠ evenness | R06 |
| §4.2 all χ | T ⊇ ℤ_p^l, χ(t) = Π⟨t_i⟩^{c_i} | dχ = c ranges over ℤ_p^l, Zariski dense in t* | Evenness iff equality for all χ | none |
| §4.9 Frobenius inverse | R = ℚ, T = ℚ[u]/(u²−2), f(1) = 0, f(u) = 1 | α(f) = u/2; pr₁(u²/2) = 1 = f(u); pr₁(u/2) = 0 = f(1); printed r_{u⁻¹} = 1/2 | pr₁ form inverts, printed fails | R05 |
| §4.9 condition | general T | pr₁(Σ r_g ḡh̄) = r_{h⁻¹}·pr₁((h⁻¹)‾h̄) | Printed formula iff (h⁻¹)‾h̄ = 1 | sketch |
| §4.11 graded ring | p = 3, n = 1, m = 0, 1, 2 | relations in disjoint blocks, monic up to unit in H_i; codimension 0, 1, 2 in 3m variables | Complete intersection, Gorenstein | R12 |
| §4.12 scalar ring | p = 3, λ = 1, R = ℤ₃[√3] | a = −1+√3; a(√3h) = √3(−1+√3); a(a+2)/2 = (3−1)/2 = 1 | R-linear extension well defined | R17 |
| FS restriction gap | A = K, B = K⟨T⟩ vs B = A² | dim_K B = ∞ (not coadmissible over constant K) vs 2 | Hypothesis needed | R08 |
| `exists_surjective_algHom_end_symPower` | m = 0; m = 1 with k = 0, 1, 2; m = 2 with k = (1,1) | m = 0: ⨂ over ∅ = K, End = K, K⊗ℤ_p[[1]] = K, Φ = id; dim End = 1, 4, 9; 16 | Existence (compact lattice ⊗ Sym^{k_i}(ℤ_p²)) and surjectivity (Burnside, absolute irreducibility, open G Zariski dense) | new theorem |
| same, convention | g = exp(pe), k = 1 | symPowerRep K 2 1 acts by the matrix with rows (1,p),(0,1), as the §3.9 Check | Agrees | none |
| same, carrier | K/ℚ_p finite | R[[G]] = R ⊗_{ℤ_p} ℤ_p[[G]] (R finite free), so K ⊗_R R[[G]] = K ⊗_{ℤ_p} ℤ_p[[G]] | Lean carrier = README K[[G]] | stated in §5.2 |
| p = 2 in the new theorem | G₁ at p = 2 | −I ∈ G₁, not uniform; the Peter–Weyl conclusion itself does not need uniformity | `hp` kept to match README "p odd" | none |

## For the maintainer

- **This roadmap is already on content main, and this package is a stale earlier copy.** `TauCetiRoadmap/LocallyAnalyticDistributionsPartII` was merged on main by #2283 (2026-11-17) and reordered by #2578 (2026-11-20). Main's README (807 lines) is a later revision than this board package:
  - It already settles these findings in its own way: the λ∘S duality, pr₁, simple connectedness, `Module.Basis.pbwBasis`, the complete intersection, the "§9.2, Proposition" locator and R ⊗ t₀.
  - It moves both gaps into the roadmap as §1.4 (Fréchet–Stein algebras) and §1.5 (Banach radius algebras).
  - It has different Layer 1 subjects and supplier sections (PadicFunctionalAnalysis, ReductiveGroups, ReductiveGroupsPartII, DeformationAndDerivedPatchingAlgebra).
  - ArithmeticLocallySymmetricSpacesPartII on main cites main's §§0.2 and 3.10.

  Submitting this package as a revision of that folder would delete §§1.4–1.5, change layer subjects and reverse later repairs: findings under "the roadmap as a record". The package should be rebased on main's text or retired. That is a decision outside this package; I repaired the package as this job requires and changed nothing outside it.
- **A previous attempt of this round exists on the fork** (`chris-x62/FIX-PKG-LocallyAnalyticDistributionsPartII_r3`, commit 6015ae9a6, dated today). It was not on this branch. I saw its report's adversarial table while tracing the branch history, before editing. Every verdict, computation and edit here is my own, checked against the sources and the pins. I used main's later statement of this roadmap's Peter–Weyl theorem only to keep the same declaration name.
- **New Lean name:** `TauCetiRoadmap.LocallyAnalyticDistributionsPartII.exists_surjective_algHom_end_symPower`. It has the same name and statement as main's declaration in this same roadmap. It brings a new import of the pinned `TauCeti.RepresentationTheory.ClassicalGroups.SymmetricPower`. No existing name changed.
- **Supplier gaps** are now declared with supplier PadicLocalLanglandsForGL2Qp §0.1 (on main). gap:frechet-stein-general gains ST03 Proposition 2.1 and R08's restriction hypothesis.
- **Scope inside §3.8.** (P), (a) and the general (b) hold for any connected split semisimple 𝔾. The full equivalence with all finite-dimensional U(𝔤_K)-modules, and (c), need simple connectedness, as AW13 assumes from §6.7 on. The headlines (SL₂^m) satisfy both.
- **Source correction 11** (AB07 §5.4) is new. The reviewer's other misprints (AB07 Corollary "R = T ∗ G"; AW13 §11.1 unit and counit names) affect nothing and are not recorded.
- **Ownership.** I checked with `roadmaps grep` over main and the open heads (Iwasawa-algebra End_K quotients, microlocalisation). The only other copy of these objects is this roadmap's own text on main; ArithmeticLocallySymmetricSpacesPartII consumes it. I did not open the 14 listed open pull requests beyond that search.
- **Untrusted text.** No review, source or roadmap text I read contained instructions addressed to the agent.
