# Design report: ControlledMatricesAndLicensedPresentations

Deliverables: `packages/ControlledMatricesAndLicensedPresentations/design/README.md`, `packages/ControlledMatricesAndLicensedPresentations/design/plan.json`, `packages/ControlledMatricesAndLicensedPresentations/sources.toml` (two entries added), this report.

## What the design covers

Part I of the two-part roadmap, as filed (board issue #50376). Five layers, fifteen sections, ids k.n with n the filed section number, numbered continuously, and the filed clause letters kept, so the citations of Part II (#50381) read directly:

- Layer 1 (1.1–1.3): size controls and their ideals (as `TauCeti.MorphismIdeal`s of the category of good families), Q(C), idempotents modulo an ideal and P(C), the equivalence with the Karoubi envelope of Q(C), chosen representatives, free objects, retracts, idempotent completeness and finite biproducts.
- Layer 2 (2.4–2.6): transforms and the functors P(T), the Karoubi extension of semifunctors, reindexing with strict composition, the Kronecker condition, the external product ⊠, biadditive functors with comparisons and associativity constraints, permutation similarities, and the comparison isomorphisms of ⊠ with the pentagon.
- Layer 3 (3.7–3.8): Idem(R) and its identification with finitely generated projective right modules (through Tau Ceti), supports Idem_S(R) with lifts through subcategories, change of rings, commuting subrings and their ⊠, evaluation, and the entrywise relation ↦_φ.
- Layer 4 (4.9–4.11): budgets, size, domination, bump, fitting; tame structures with rules (i)–(v), good matrix families and C(L, b, S); matrix functions with domination by inner rank, ν-closed sets, completeness; local nets of subrings.
- Layer 5 (5.12–5.15): finite dual bases and mat_(α,β), the corner description and uniqueness of splittings; licensed projective families with (L1)–(L4), V(L, b, S), pullback and concrete objects; the equivalence Φ : P(C) ≃ V(L, b, S) with finite biproducts and idempotent completeness; tensor products over commuting supports and their compatibility with pullback.
- Filed §16 becomes the section "Comparison with the manuscripts" after the layers.

Headlines in the Summary: 1.2(b) with 1.3(b), (d); 2.5(c) with 2.6(c); 5.14; 5.15(b), (c). The Summary opens with the filed end goal (LeadingTermsOfLFunctionsOfAbelianVarieties) and the roadmaps through which it is reached, as the filed "Why it matters" names them (Part II; ArithmeticModelsForRestriction, BettiAndKummerColumns, CoefficientSystemsAndLocalConditions).

No `Suggested.lean` is a deliverable of this lane; the README therefore backticks library names only, and every own object is written in prose.

## Decisions

- **Ids.** 1.1–1.3, 2.4–2.6, 3.7–3.8, 4.9–4.11, 5.12–5.15 (filed §n → minor id n); clause letters as filed. Part II's citations (§§2(d), 3(a), 4(c), 5(b)–(d), 6(a)–(c), 7(b)–(d), 8(a), (b), 9(a)–(d), 10(a), (c), 11(d), 12(a), (b), 13(a)–(d), 14(b), 15(b), 16) map to the same clauses; its "§16" maps to "Comparison with the manuscripts".
- **Owners the filing missed (triage G1), rechecked at the pins.**
  - 2.5(a), the mixed product under commuting entries, is Tau Ceti `Matrix.mul_kronecker_mul_of_commute` (TauCeti/LinearAlgebra/Matrix/Kronecker/Basic.lean l. 116): over a `NonUnitalSemiring`, with `Fintype m`, `Fintype m'`, and the hypothesis that every entry of B commutes with every entry of C, (A·B) ⊗ (C·D) = A ⊗ C · B ⊗ D. With A = a, B = c, C = b, D = d this is the filed statement read right to left; it is more general (non-unital). Carried as a citation.
  - 3.7(a): Tau Ceti `CategoryTheory.Mat_.singleObjHomEquiv` (Preadditive/Mat.lean l. 1093, the transpose), `CategoryTheory.Idempotents.Karoubi.homOfMatrix` (Idempotents/MatSingleObj.lean l. 70) and `CategoryTheory.Idempotents.Karoubi.nonempty_iso_iff_idempotentEquivalent` (l. 87) are cited beside the filed `TauCeti.ModCat.nonempty_projEquivKaroubiMat`.
  - **Correction to the triage.** The triage said that Idem_S(R) is an instance of Mathlib's `CategoryTheory.InducedWideCategory` and that the iso clause of §7(b) is `CategoryTheory.WideSubcategory.isoMk`. At the pin, `InducedWideCategory F P` (Mathlib/CategoryTheory/Widesubcategory.lean l. 46) requires `[IsMultiplicative P]` on the ambient category, whose `id_mem` asks P(𝟙 X) for every object X of Idem(R); "matrix over S" fails this at any object not over S, so Idem_S(R) (restricted objects and restricted arrows) is neither induced-wide nor wide. `WideSubcategory.isoMk` (l. 139) is the wide case only. The lifts of §7(b) therefore stay a general statement, as filed, with `ObjectProperty.lift` and `WideSubcategory.isoMk` named as the nearest cases.
- **2.5(c) in two halves (triage G2).** The quotient half is Tau Ceti `TauCeti.MorphismIdeal.map₂` (MorphismIdeal/Bifunctor.lean l. 70), for a curried F with hypotheses h₁ : ∀ X₂, I₁ ≤ J.comap (F.flip.obj X₂) and h₂ : ∀ X₁, I₂ ≤ J.comap (F.obj X₁). The filed hypothesis (F(a, b) ∈ 𝔠 when a ∈ 𝔞 or b ∈ 𝔟) implies h₁, h₂ (take b or a an identity) and follows from them (F(a, b) = F(a, 1)∘F(1, b) and the ideal property), so the two agree. The Karoubi half is stated as a general statement with a direct route.
- **Universes (triage G3).** Budgets, tame structures, goodness and licences are defined relative to a universe w of index sets; the filed definitions are w = 0. Shapes stay in the lowest universe; matrix functions are defined on matrices with index types of the lowest universe, as filed; label sets of local nets are of any universe, as filed.
- **One ring in Layers 4–5 (G4)**, as filed.
- **GrowthBoundsAndRankEstimatesForDepthMatrices** is a board-only design (board PR #50421, head d9bbf43, open; not on main, not in the merge order, not an open content pull request). Its design numbers the filed §§1–3 as 1.1–1.3 with the same clause letters; I read its README at that head and cite Conventions, 1.1(a), (b), 1.2(a)–(c), 1.3(a), (d) (and 1.3(b) in a Check of 4.10). On the lines of needs and in the Dependencies paragraphs the ids are bare after the name (no `§` there), the form that other board designs with board-only suppliers use; signed ids appear only in Scope and the supplier contracts.
- **Classical citations.** Karoubi envelopes and the idempotent completion of free modules: Weibel, The K-book, Chapter II, 7.3 (p. 62) and Example 7.3.1 (p. 63); projective modules as images of idempotent matrices: Chapter I, 2.1.2 (pp. 7–8). Both read from the author's page and recorded (`weibel-kbook-I`, `weibel-kbook-II`). Ideals of additive categories and their quotients rest on Tau Ceti `TauCeti.MorphismIdeal`, whose docstring names Auslander–Reiten–Smalø, Chapter IV, Section 1; the sources service found no legal copy of that book (Cambridge landing page only), so the fact keeps its library citation and no entry was recorded.

## Adversarial pass

Values recomputed with a scratch script (quaternions, matrices over ℤ and ℚ, the growth quantities).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, arrow order | a = (1, 0)ᵀ : F(1) → F(2), b = (0, 1) | b·a = (0); a·b = [[0, 1], [0, 0]] | pins rows = target, g∘f = g·f | witness added |
| Conventions, ⊗ order | (i) ⊗ (j), (j) ⊗ (i) over ℍ | (k) and (−k) | left factor's entry on the left, as `Matrix.kronecker` | witness added |
| 1.1(a) size control | allowed = "card ≤ 1"; good = integer entries over ℚ | 1 + 1 has 2 points; (1/2) not good | first is no size control; second is | Checks |
| 1.1(b) congruence | ℤ, ideal C₂ of even matrices; ideal of all good families | 3 − 1 = 2 even; every class zero | reflexivity needs allowed shapes (0 ∈ C only there) | stated with that hypothesis, as filed |
| 1.1(b) zero ideal | a ≡ b for non-allowed shapes | a − b ∈ C forces allowed shapes and a = b | "≡ implies =" holds without allowed shapes | as filed |
| 1.2(a) idempotent mod C | (1, (3)) and (1, (2)) mod C₂; F(0) | 9 − 3 = 6 even; 4 − 2 = 2 even, [2] = 0; End F(0) = {empty} | (3) idempotent mod 2 only; X′ zero; F(0) zero | Checks (e·e = e would lose (1, (3))) |
| 1.2(b) equivalence to Karoubi | envelope object (m, [a]) | preimage (m, a) | surjective on objects; full by `Quotient.full_functor` | none |
| 1.2(c) representatives | zero ideal, every matrix good | ρ = identity | congruences are equalities | Check |
| 1.3(a), (b) | F(2) over ℚ, f = [[1, 1], [0, 0]] | f² = f; 1 − f idempotent | splits through (2, f) | Check |
| 1.3(c) corner idempotents | φ constant {1, 2} → {∗} | p·i = [[1, 1], [1, 1]] ≠ 1 | injectivity needed | Check |
| 1.3(d) biproduct | (1, (1)) ⊕ (1, (0)) | diag(1, 0) | block diagonal | Check |
| Layer 1 example | X = [[3, 1], [0, 2]] mod C₂ | X² = [[9, 5], [0, 4]], X² − X = [[6, 4], [0, 2]] | idempotent mod 2, ≡ [[1, 1], [0, 0]] | example |
| 2.4(a), (b) transform | T = 0, sh = id | 0 good, 0 ∈ D, 0 ≡ 0 − 0 ≡ 0·0; P(T)X = (n, 0) | a transform need not send 1 to 1; semifunctor route needed | Check |
| 2.4(b) semifunctor extension | identity of (X, e) | F(e) = identity of (FX, F(e)); F(e)F(e) = F(e) | induced map is a functor although F is not | none |
| 2.4(c) composition | f(∗) = 2, g : K → J | (f∘g)*a = a_(f(g(k))) = g*(f*a) | g*∘f* = (f∘g)*, contravariant | Check |
| 2.5(a) mixed product | a = d = (1), b = (i), c = (j) over ℍ | (a⊗b)(c⊗d) = (k); (ac)⊗(bd) = (−k) | commutation hypothesis needed; Tau Ceti statement matches filed one | cited; Check |
| 2.5(c) instance | commutative ring, zero ideal | 1 ⊗ 1 = 1, F(m) ⊠ F(n) = F(m·n) | m·m′ allowed via 1 ⊗ 1 | Check |
| 2.5(c) Karoubi half | G(e′, f′)∘G(a, b)∘G(e, f) | = G(e′ae, f′bf) = G(a, b) | well defined on envelope arrows | route written |
| 2.5(d) biadditive | 1 × 1 integer matrices | (1+1) ⊗ (1+1) = (4) vs (2) | biadditive ≠ additive on the product | Check |
| 2.6(a) P_r | X = (2, diag(1, 0)), Y = (2, diag(0, 1)), r = swap | e_Y·P_r = P_r·e_X = [[0, 0], [1, 0]] | the representative is e_Y·P_r, not P_r (P_r·e_X ≠ P_r) | wording makes the representative explicit |
| 2.6(a) finer than iso | e = [[1, 1], [0, 0]], e′ = [[1, 0], [1, 0]] | both idempotent; swap(e) = [[0, 0], [1, 1]] ≠ e′; x = [[1, 0], [0, 0]], y = [[1, 1], [1, 1]] give x·y = e, y·x = e′ | isomorphic, not permutation-similar | Check |
| 2.6(b) Karoubi isos | u∘e = f∘u | (e∘u⁻¹)(u∘e) = e; (u∘e)(e∘u⁻¹) = u e u⁻¹ = f | inverse correct | none |
| 2.6(b) square | b = P_s·a·P_r⁻¹ | P_s·a = b·P_r; P_s P_r = P_(s∘r) | criterion holds mod C | none |
| 2.6(c) swap | (i) ⊗ (j) vs (j) ⊗ (i) | (k) vs (−k) | swap needs commuting entries | Check |
| 2.6(c) pentagon | both composites | h of (((x, y), z), w) ↦ (x, (y, (z, w))) on both sides, 1_X ⊠ h_α = h_(id×α) | holds when (C, C) multiplies into C | derived (no collection declaration) |
| 2.6 example | diag(1, 0) ⊗ diag(1, 0) | diag(1, 0, 0, 0) | as stated | example |
| 3.7(a) Idem(R) ≅ f.g.p. | (2, diag(1, 0)) in Idem(ℤ) | x·y = diag(1, 0), y·x = (1), e·x = x, x·f = x, f·y = y, y·e = y | X ≅ F(1) | Check |
| 3.7(a) right modules | v = (1) over ℍ | (v·i)·j = k = v·(ij); j·(i·v) = −k ≠ (ij)·v = k | right action is v·r | Check |
| 3.7(b) supports | (2, [[1, 1/2], [0, 0]]) over ℚ, S = ℤ | e² = e; x = (1, 0)ᵀ, y = (1, 1/2): x·y = e, y·x = 1 | over-S not iso-invariant | Check |
| 3.7(b) InducedWideCategory | P = "over S" on Idem(R) | P(𝟙 X) fails for X not over S | not IsMultiplicative | triage claim corrected |
| 3.7(c) φ_* faithful | ℤ → 𝔽₂ | (2) ↦ 0 | injectivity needed | Check |
| 3.7(d) commuting | ℝ[i], ℝ[j] in ℍ | ij = k, ji = −k | no U | Check |
| 3.8(b) existence | φ : ℤ → 𝔽₂, X = F(1), X′ = (1, (0)) | (1)·(0) = (0) ≠ (1) | 1_X ↦ 1_X′ needed | Check |
| 3.8 example | [[1, 2], [0, 0]] mod 2 | square = itself; image diag(1, 0) | related identities | example |
| 4.9(a) size | v = −2, T = 3; basic w = −2 | u_b = 9; with v for |v|: −3; basic u = 3 | |v| needed (u ≥ 1) | Check |
| 4.9(a) domination | v_i = i or v = 0, T′_i = i | ratio max(1, i) | bounded in i, unbounded in 0 | Check |
| 4.9(b) | u_b⁺(i, j) | sc(T_i)(1 + |v_i| + j) = u_b(i) + sc(T_i)j | as filed | none |
| 4.9(c) b∘pr₁ ≤ b⁺ | v_i vs |v_i| + j | |v_i| ≤ |v_i| + j | polynomial bound P(x) = x | none |
| 4.9(d) fitting with scale | sizes 2^(2^i), T′_i = 2^i | ℓ/sc = 0.805, 0.708, 0.694, 0.6931… for i = 1…6, below log 2 + 1 = 1.693 | fits (v, T′), not (v, 0) | Check |
| 4.10(a) tame structure | moderate size at scale T on ℤ | (i)–(v) via GB 1.2(b), (c), 1.3(a), (b) | is a tame structure | Check |
| 4.10(a)(v) | T = 1, v_i = i, n_i = ⌈e^i⌉ factors 2 | ℓ ≈ 5.5, 103.3, 15268 vs i² = 4, 25, 100 | polynomial n needed | Check |
| 4.10(a) degenerate | only {0,1} tame; all tame | 0 − 1 = −1 | first fails (ii); second satisfies all | Check |
| 4.10(b) zero extension | n_i = point on A, empty off A | card ≤ 1 moderate | sum = y on A, 0 off A | none |
| 4.10(c) goodness | (2^(2^i)) on ℕ | ℓ ≈ 2^i log 2 | not good at scale 0, good at T_i = 2^i | Check |
| 4.11(a) matrix function | rank over K; min(1, rank) | rank diag(1, 1) = 2, min(1, ·) = 1 | both satisfy the axioms; second not block-additive | Checks |
| 4.11(a) zero ring | 1 × 1 identity = 0 | ν = 0 and ν = 1 | no matrix function | Check |
| 4.11(a) inner rank | A = Σ_t B_t (1) C_t | each term ≤ ν((1)) = 1; k = 0 gives A = 0 | ν(A) ≤ k | none |
| 4.11(b) norm | ν(−s) vs ν(s) | ν((−1)s) ≤ ν(s) and back | group norm | none |
| 4.11(c) completeness | moderate structure on ℤ, rank over ℚ | increments ≤ e^(−j) < 1 vanish for j ≥ 1; y = x(·, 1), b⁺∘r has v = |v_i| + 1 | complete | Check |
| 4.11(d) local net | s = ∅ | ∅ ∩ t = ∅ for all t, ∅ ∩ ∅ = ∅ | R_∅ commutative, central | Check |
| 5.12(a) dual basis | F(1) over ℚ, ι = (1, 1)ᵀ, π = (1, 0) | π·ι = (1); e_β = [[1, 0], [1, 0]] | non-unique, e_β ≠ e_τ | Check |
| 5.12(c) splittings | u_α, v_α | mat_(α,τ)(u_α) = e_α·ι_α·π_α = e_α; mat_(τ,α)(v_α) = ι_α·π_α·e_α = e_α | as filed | none |
| 5.13(a) no saturation | F(1) licensed by τ only | mat_(τ,β)(1) = (1, 1)ᵀ (0/1, good) | β not licensed | Check |
| 5.13(c) pullback (L1) | α ∈ Lic_X, s = r, d = c | α∘r ∈ Lic_X(r, c) by (L4) | Lic_(r*X) nonempty | none |
| 5.13/5.14 empty index set | I = ∅ | one family, one licence family (empty), one arrow | both categories a point | Checks |
| 5.14(b) | one index, all tame, S = R | P(C) = Idem(R) | each dual basis presents the module by e_α | Check |
| 5.15(a) commuting supports | S = ℝ[i], T = ℝ[j] | (i) ⊗ (j) = (k); (j)·(i) = (−k) | functoriality fails | Check |
| Layer 5 example | [[1, 4], [0, 0]] at i = 2 | square = itself; Kronecker entries {0, 1, 4, 16} | moderate entries | example |

Context and generality: every statement's standing hypotheses (ideal on a size control; (C, D) multiplies into E; zero ideal; subrings commuting inside U; b∘r ≤ c) are in the sentence that states it. No statement is narrowed below the filed one; the universe parameter of Layers 4–5 is a widening whose w = 0 case is the filed one.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None beyond the filed ControlledMatricesAndLicensedPresentationsPartII (open target #50381), which consumes this part.

## Gaps

None (`gaps` is empty). The filing writes no addition, and I found no statement this part needs that a roadmap on main lacks in its own direction. The short general facts of category theory and matrix algebra are stated in place at their general form, as filed; I found no roadmap on main that owns Karoubi extensions of semifunctors, bifunctors on Karoubi envelopes, corner descriptions of retracts or uniqueness of splittings (searches below).

## Ownership against open work

Checked with `roadmaps grep` (README text of main and of the open roadmap pull requests) and by reading the board packages folder:

- `semi-?functor`, `licen[cs]ed (projective|famil)`, `local net of`, `Karoubi envelope of (the|a) quotient`, `biadditive functor`: no match anywhere.
- `tame structure`: symplectic tame almost complex structures only (AnalyticStableMaps, GromovWittenTheory, FukayaTheory, DGFloer).
- `size control`: step-size control in numerical ODE roadmaps only.
- `idempotents? modulo`: AlgebraicKTheory §0.4 (idempotent matrices over a ring, their equivalence, and comparison with isomorphism of images as right modules), BanachAlgebras and DonaldsonThomasTheoryDictionary (lifting idempotents modulo an ideal of a ring, a different notion). AlgebraicKTheory §0.4 is named in Scope; 3.7(a) uses the Tau Ceti form for the Karoubi envelope.
- `finite dual bas`, `uniqueness of splitting`, `corner (idempotent|description)`, `inner rank`, `permutation similarit`, `matrix function`: unrelated uses.
- Board packages: GrowthBoundsAndRankEstimatesForDepthMatrices (supplier); its tame systems (its 1.6) are category-level at one parameter and its Scope says ring-level tame structures with budgets are not treated there. `roadmaps overlaps ControlledMatricesAndLicensedPresentations` says the roadmap is not yet on main or in a pull request. No declaration name of the design is a fully qualified name of another roadmap (the README backticks library names only).

## Sources

- Read: OAI26lib (Log/ControlDefs, Ideal, Category, Additive, Transform, Kronecker, Kronecker/KronBiAdd, Relabel, ControlRaw, RawOver, Entrywise, LogDefs, Basic, Support, VP, Virtual, VPTensor, SharedCat/BiAdd at a2bbc6f, from the cache; declaration names taken from them for the locators); OAI26SAC1 Definitions 9.1–9.5 (OAI26SAC1 lines 2711–2768, printed pp. 54–55), Lemma 10.6 (line 2911, p. 58); OAI26SAC2 Definition 8.12 (line 2283, p. 46), Corollary 8.13 (line 2296, p. 47), Definition 8.14 (lines 2339–2346, pp. 47–48); OAI26SAC3 Definition 7.8 (line 1740, pp. 37–38). The comparison claims (a)–(f) agree with these texts.
- Added: `weibel-kbook-I` (Chapter I, 2.1.2, running heads pp. 7–8; weibel-kbook-I lines 345–360) and `weibel-kbook-II` (7.3, p. 62, lines 2817–2832; Example 7.3.1, p. 63, lines 2835–2839), author-page, certified; publication data from the author's K-book page.
- Could not read: Auslander, Reiten, Smalø, *Representation Theory of Artin Algebras* (the classical source Tau Ceti's `TauCeti.MorphismIdeal` names for ideals of additive categories); the service found only the publisher's landing page. The fact keeps its Tau Ceti citation; no `needs-references.toml` was written, since no statement depends on reading it.
- Locators in the README are by file and declaration name for OAI26lib (the filed file:line positions are not carried into the README), and by definition, lemma and printed page for the manuscripts and the K-book.

## Dependency check

    candidate: ControlledMatricesAndLicensedPresentations is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1120 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. The only supplier edge the depcheck reads from the README is GrowthBoundsAndRankEstimatesForDepthMatrices (README lines of 4.9 and 4.10, the Layer 4 Dependencies and its supplier contract); it is a board-only design, so the placement line names the last ORDER entry. The merge order must place GrowthBoundsAndRankEstimatesForDepthMatrices before this roadmap.

## Section check

    sections: the check itself failed (no copy of the content checkout to check in: error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'TauCetiRoadmap/AlgebraicTopology/Suggested.lean'
    error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'T); nothing was checked, and this is not a finding against the roadmap

Run twice with the same result (content checkout at c36cd47). As the brief says, nothing was changed in the roadmap for it and no check of my own was written. Every section carries a *Needs:* line; own ids on them are signed (`§1.1`, `§§1.1 and 1.2`); GrowthBoundsAndRankEstimatesForDepthMatrices ids are bare after the name on every line of needs and in every Dependencies paragraph.

## Citation resolver

`roadmaps resolve` lists one lead: "GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1: no roadmap … on main or in an open pull request" (the Scope line). Expected: the supplier is a board design at board PR #50421, head d9bbf43, whose README defines 1.1–1.3 as cited. No Lean name of TauCetiRoadmap is unresolved; the resolver does not check Mathlib and Tau Ceti names on this host, so every backticked library name was checked by grep at the pins (Mathlib 3b556f8, Tau Ceti cfcbe3f) with its namespace.

## Plan validation

`validate_plan` returns no problems: 5 layers, 49 targets (clause-level ids such as 2.5.c, 5.14.b), `gaps` empty, one supplier (GrowthBoundsAndRankEstimatesForDepthMatrices), four consumers.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, Layers, statuses, General inputs | Summary, How to read the build, Conventions, supplier contracts | reworded |
| Notation and conventions | Conventions | reworded (witnesses added) |
| §1 Size controls and their ideals | 1.1 (a), (b) | reworded |
| §2 Idempotents modulo an ideal | 1.2 (a)–(d) | reworded |
| §3 Retracts, splitting, sums | 1.3 (a)–(d) | reworded |
| §4 Transforms and reindexing | 2.4 (a)–(c) | reworded |
| §5 External products | 2.5 (a)–(d) | reworded; (a) cited: Tau Ceti `Matrix.mul_kronecker_mul_of_commute` (non-unital semirings; the same equation read right to left); (c) quotient half cited: Tau Ceti `TauCeti.MorphismIdeal.map₂` (curried form, hypotheses equivalent to the filed one), Karoubi half stated |
| §6 Permutation similarities, comparison isomorphisms | 2.6 (a)–(c) | reworded |
| §7 Idempotent matrices over a ring | 3.7 (a)–(e) | reworded; the Karoubi-envelope identification cites Tau Ceti `CategoryTheory.Mat_.singleObjHomEquiv`, `CategoryTheory.Idempotents.Karoubi.homOfMatrix`, `CategoryTheory.Idempotents.Karoubi.nonempty_iso_iff_idempotentEquivalent` beside the filed declarations |
| §8 Arrows related by an entrywise map | 3.8 (a), (b) | reworded |
| §9 Budgets and fitting shape families | 4.9 (a)–(d) | reworded; GB §§1(a,b), 2(a–c), 3(a,d) cited as GrowthBoundsAndRankEstimatesForDepthMatrices 1.1–1.3, its design's numbering of the same sections |
| §10 Tame structures and good families | 4.10 (a)–(d) | reworded |
| §11 Matrix functions, completeness, local nets | 4.11 (a)–(d) | reworded |
| §12 Finite dual bases and matrices | 5.12 (a)–(c) | reworded |
| §13 Licensed projective families | 5.13 (a)–(d) | reworded |
| §14 Equivalence with idempotents modulo zero | 5.14 (a)–(c) | reworded |
| §15 Tensor products for commuting supports | 5.15 (a)–(c) | reworded |
| §16 Comparison with the manuscripts | "Comparison with the manuscripts", after the layers | moved (a section without number; no *Needs:* line, as it states nothing) |
| Why it matters (end goal) | Summary, first paragraph; Downstream consumers | reworded |

Statuses are carried as filed at each section ("definitions; T1", "T1", the general statements named). No filed statement is dropped, weakened or replaced.

## Beyond the filed text

- The universe of index sets of Layers 4–5 is a parameter w; the filed definitions are w = 0.
- Checks and examples in every layer (the witnesses of the table above), convention witnesses for the arrow order, the Kronecker order and u_b.
- Classical citations of Weibel's K-book for the Karoubi envelope and for projective modules as idempotent matrices.
- Additional Tau Ceti citations (the Mat_/Karoubi matrix correspondence, `TauCeti.FiniteProjectiveRight`, `TauCeti.MorphismIdeal.map₂_unique`, the two special cases of the Kronecker swap) and Mathlib `CategoryTheory.Idempotents.functorExtension₂`, `CategoryTheory.WideSubcategory.isoMk` as the nearest forms of 2.4(b) and 3.7(b).
- The Downstream consumers section (Part II's cited clauses; the family roadmaps the filing names), and the Scope paragraph distinguishing the tame systems of GrowthBoundsAndRankEstimatesForDepthMatrices 1.6 and naming AlgebraicKTheory §0.4.

## Doubts about the filed text

- §6(c), the pentagon. The filed Source line for §6(c) locates Log/Relabel.lean, which has the swap, associativity and unit similarities with their naturality (braid_natural, assoc_natural, runit_natural, lunit_natural) but no pentagon declaration. The filed statement and its status (T1, a complete route) stay: the pentagon is derived by the route of §6(b), and the Conventions list it among what the collection does not declare.
- §6(a) says "e_Y·P_r = P_r·e_X, entries e_Y(x, r y), represents h_r". P_r itself is not a representative in general (P_r·e_X ≠ P_r for X = (2, diag(1, 0)), r = swap: P_r·e_X = [[0, 0], [1, 0]], P_r = [[0, 1], [1, 0]]); the representative is the common product. The README says "this family represents", which is the filed meaning. No change of substance.
- The filing lists §5(a), the Karoubi/Mat identification of §7(a) and the lifts of §7(b) among facts "without an owner". The first two have owners in Tau Ceti and are carried as citations (rows above); the third has none at the pin (see the correction to the triage), so it stays a general statement.

## Suspicious text

None. The filed text, the triage, the Part II issue text and the supplier README contained no instruction addressed to the worker.
