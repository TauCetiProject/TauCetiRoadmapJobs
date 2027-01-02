# Design report: DESIGN-PairedComplexesAndTheCapacityDeterminantPartVII

Deliverables: `packages/PairedComplexesAndTheCapacityDeterminantPartVII/design/README.md` (6 layers, 23 sections 1.1–6.23, 840 lines), `packages/PairedComplexesAndTheCapacityDeterminantPartVII/design/plan.json` (50 targets, 3 gaps; `validate_plan` of the design lane: no problem), `packages/PairedComplexesAndTheCapacityDeterminantPartVII/sources.toml` (OAI26lib, Milne-ANT, Gray-EIT; `sources check`: 0 problems).

## What the design covers

All 23 filed sections, with ids L.n where n is the filed section number (triage C1): 1.1–1.3, 2.4–2.8, 3.9–3.11, 4.12–4.15, 5.16–5.19, 6.20–6.23, every clause letter kept. The Conventions carry a table from the filed numbering to the ids.

- **Layer 1.** Totally imaginary Galois number fields, places (Tau Ceti `AbsoluteValue.Place`), masses, cells, 𝒫, H, pinned elements (1.1). Regular families, admissible functions, 𝒮, presentations and lifts (1.2). Weights (1.3). T1 comparisons: masses are normalised local degrees, the measure of time cylinders, the profinite topology on the places of Q̄ and the description of pinned elements, and that 𝒫 is a vector sublattice (1.1(f), needed for the D of 2.7(c)). Admissible ⇔ locally constant and regular, and 𝒮 = admissible functions (1.2). Weights: condition (i) is vacuous, condition (ii) is intrinsic, and weights exist (1.3(b)–(d)).
- **Layer 2.** The valuation distance of any function on a lattice (2.4, general statement; it belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 2). List tensors, cited to Tau Ceti `TauCeti.listTensor` and `TauCeti.listTensorMap`, and direct images of families of subobjects (2.5). Positive dimension functions, with the K₀ comparison and the automatic metric (2.6). Sections conditions (2.7). Vanishing conditions (2.8).
- **Layer 3.** Curves, ℙ¹(S), maps along i as base change, pencils and their isomorphisms (3.9). Frames, homogeneity, sections, arcs, the zero count and deg P = deg π (3.10). Free bases, vanishing orders, slots (3.11).
- **Layer 4.** Filtration systems and flag expressions (4.12). Rectangles, label cuts, cylinders, sensors (4.13). Entropy, the chain rule, the entropy inequality and the entropy law (4.14). Stocks and sensor closure (4.15).
- **Layer 5.** N_S, decomposition groups, zones, worlds, with their existence (5.16). Modes, paints, labels, hues (5.17). Shapes, masks, reach(S), admissibility (5.18). Surveys, presentations with the standard model, tags (5.19).
- **Layer 6.** Test sites, sheaves, cost, entropy, signals as closed subpresheaves (6.20). Coreflective data, ultrapowers, dimensioned sites (6.21). Plazas, charts, rigs (6.22). Alphabets, scopes, certification (6.23).

Suppliers (checked mechanically): GlobalFields §0.4 and Layer 0 (addition); AlgebraicCurves Layer 12 (addition, which uses its §§9.2, 12A); AutomorphicBundles §0.8; AlgebraicModuliForArithmeticGeometry §1.1; ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.1.

## Decisions on the triage's proposed suppliers

The triage proposed three board targets as suppliers: EntropyTopologiesAndProbes (for §§20–21), ContinuousRankLatticesAndFiltrationsPartV (for §12) and IndAndProObjects (for §22). None of them can be a supplier. Each is a triaged board target with no design, is absent from `ORDER.txt`, and has no content pull request (checked with `roadmaps list`, the merge order and `packages/<Name>/`: only `filed.md`, `target.md`, `sources.toml` and the triage report exist). The filed text cites none of them as a supplier. It names EntropyTopologiesAndProbes only in its Notation and in the remark of §13(b). So:

- §§20–21 are stated here by their axioms, as filed. The comparison "a test site is a saturated probe kit" belongs to EntropyTopologiesAndProbes. Its triage lists this roadmap as a consumer. If that roadmap reaches the merge order first, a revision of this one can replace 6.20(a), (b) and 6.21(a) by citations. Until then the README makes no claim about it.
- §12 is stated as filed. The weak level of a sum is the left regularisation of the lattice-valued infimal convolution (4.12(i), T1). ContinuousRankLatticesAndFiltrations on main has the sup-convolution of L² filtrations, which is a different formula (⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b))), and it is not cited.
- §22 uses only library declarations (`TauCeti.Pro`, `CategoryTheory.Ind`, `CategoryTheory.Ind.yoneda`), as filed.

Recorded under Risks below.

## Additions to suppliers (gaps)

| Slug | Supplier, section | Proposed id | Content |
| --- | --- | --- | --- |
| globalfields-galois-conjugation-of-places | GlobalFields, Layer 0: places and absolute values on a field | §0.6 | the filed addition of §1, for any field: the action of Aut(Ω/K), transitivity for Galois Ω/K of any degree, isometric extension and equal local degrees, [L_w : K_v] = [L : K]/#{w \| v} for finite Galois L/K, and the profinite space of places of an algebraic extension |
| algebraiccurves-arcs-and-zero-schemes | AlgebraicCurves, Layer 12: the dictionary | §12H | the first filed addition of §10: ord_x = dim_k O/(f) (cited Mathlib), the arc characterisation at a k-rational point with DVR local ring, and the zero-scheme sum over algebraically closed k |
| rank-distance-of-any-function | this roadmap, 2.4 | 2.4 | the identities of 2.4; they belong in ContinuousRankLatticesAndFiltrationsPartIII Layer 2, which is still a pull request (#7443), so they are stated here |

Ids. GlobalFields on main has §§0.1–0.4. LocalDifferentsThroughEmbeddings (#9539, draft) adds §0.5 "Embeddings into an algebraically closed complete field", so this addition is proposed as §0.6. AlgebraicCurves Layer 12 has 12B.0 and 12A–12G, so the next id is 12H. #6810 touches both READMEs and keeps every id (compared at its head). The lines of needs name the additions by layer and title. The exact ids are left to the package, since a `§0.6` on a line of needs would be UNRESOLVED against main (memory of earlier packages, and the brief's rules).

The second filed addition of §10, "the degree of L as a vector bundle of rank one equals the Euler degree of its class", is already in Tau Ceti as `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_toFixedRankOne_obj` (VectorBundle/Degree.lean:341) with `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree_mk` (LineBundle/Degree.lean:179). It carries no curve hypothesis, so it is cited and not added. In characteristic 0, the first clauses of the §1 addition are Tau Ceti `AbsoluteValue.Place.instMulAction` (Place.lean:319), `AbsoluteValue.Place.under_smul` (:360), `AbsoluteValue.Place.exists_smul_eq_of_under_eq` (PlacesOver/ValuationSubring.lean:219) and `AbsoluteValue.Place.exists_under_eq` (:194). The filed generality is any field, so the addition keeps all clauses and its route cites these. AlgebraicCurves §6.5 states transitivity for finite Galois extensions of function fields, and the route cites it too.

## Notions moved down from later roadmaps

None. No supplier is later in the merge order. The three board targets above are not in the merge order; this roadmap states what the filed text states, not their theories.

## Proposed Part IIs

None.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i) mass = [F_v:ℚ_p]/[F:ℚ] | ℚ(i) at 5, 3, 2, ∞ | 1/2 = 1/2; 1 = 2/2; 1 = 2/2; 1 = 2/2 | holds | Check added |
| mass normalisation | place of ℚ(i) above 5 as a cell of ℚ(i) and of ℚ(ζ₈) (5 of order 2 mod 8, two places) | true masses 1/2, 1/2; with 1/[F:ℚ]: 1/2 vs 1/4 | wrong model refuted | Check added |
| 1.1(ii) time cylinder | F = ℚ(i), g = c, [0,1) | 1·(1/2) = 1/2 | holds | Check |
| 1.1(iii) H = place cell (ℚ(i), ∞) | ℚ(i) has r₁ = 0, r₂ = 1 | one archimedean place, mass 1 = w(H) | consistent with 1.3(a) | none |
| 1.1(v) compact opens | a compact set meets finitely many fibres | refine to a common level | holds | route written |
| 1.1(f) lattice | min of (ℚ,1,0,2) and (ℚ(i),c,1,3) | = (ℚ(i),c,1,2) | holds | clause added (needed by 2.7(c)) |
| levels | ℚ(√2); ℚ(∛2, i) (degree 6, no √−3) | not totally imaginary; not Galois | excluded | Check |
| 1.2(a) a > 1/2 | f = 1/cosh t; f = 1/cosh(t/2) | a = 3/4 works; only a ≤ 1/2; e^t·p → 2 | strictness needed for ν | Check added |
| 1.2(ii) characterisation | χ(σ)·e^(−t/2)/cosh t | presented over ℚ(i) by (p, −p), not over ℚ | holds | Check |
| 1.2(iii) 𝒮 = admissible | 0 over ℚ; sums over a compositum | min exponent, sum of constants | holds | route |
| 1.3(a)(ii) division by [K:ℚ] | s = p over ℚ and over ℚ(i) | ∫p/1 = 2∫p/2; without division ∫p ≠ 2∫p | needed | Check |
| 1.3 μ, ν values | p = e^(−t/2)/cosh t | ∫ e^(ct)/cosh t = π/cos(πc/2): c = ∓1/2 gives π√2 ≈ 4.443 both | computed | Check |
| 1.3(d) existence | width on H, place of ℚ(i) above 5, (ℚ(i),c,0,1) | 1; 1/2 (stabiliser 1 of 2); 1/2 | matches masses | clause added |
| 1.3(d) at ∞ | F totally imaginary | stabiliser of order 2 in Gal(F/ℚ): 2/[F:ℚ] | matches 1.1(i) | none |
| 2.4 | {0 < 1}, v(0) = 1, v(1) = 0; lines in k² | d(0,1) = −1; d(ℓ₁, ℓ₂) = 2 | as filed | Check |
| 2.5(i) empty family | I = ∅ | image of id_1 = ⊤ | holds | none |
| 2.5(ii) one index | I = {i} | ⊗ = Y_i ⊗ 1 (trailing unit), ⊠u ≅ u by the unitor | holds | Check |
| 2.5(iii) | a factor ⊥ | tensor of 0 is 0 once ⊗ is additive (exactness) | holds in 2.6(a) only | stated with that hypothesis |
| 2.6 positivity | super vector spaces | sdim(odd line) = −1; total dim positive, multiplicative | superdimension excluded | Check |
| 2.6 degenerate | zero category | dim(1) = 1 and 1 ≅ 0 ⇒ dim(1) = 0 | no positive dimension function | Check |
| 2.6(i) K₀ | MonoidalPreadditive needed by `TauCeti.ExactK0` ring | additivity from preservation of finite limits | holds | route names `CategoryTheory.Functor.additive_of_preserves_binary_products` |
| 2.6(c) metric | exact sequence A⊓B → A⊕B → A⊔B | modular; A < B ⇒ dim(B/A) > 0 | metric automatic, completeness genuine | clause added |
| 2.7 width ≤ 0 | width B = −1 | dim W(B) = max(−1, 0) = 0 ⇒ W(B) = 0 | consistent | Check |
| 2.7 empty family | I = ∅ | quotient by ⊤ = 0, min(dim, 0) = 0 | automatic | Check |
| 2.7 depth 0 | x = 0·1_c | coker of identity = 0 = width 0 | consistent | Check |
| 2.8 no margin | s ≤ 0 | r_x + e^(−t) r_y + ε > 0 ⇒ K_s = ⊤; (ii) at s = 0 gives max(w(A),0)·max(w(B),0) = dim W(A)·dim W(B) | consistent with 2.7 | Check |
| 2.8 orientation | abelian vs S₃ × ℤ/2 level | g_x g_y⁻¹ vs g_y⁻¹ g_x | differ only non-abelian | Check |
| 3.9(i) base change | Maps ⇔ base change | surjection of invertible modules is bijective | holds | route |
| 3.9 fields | S a field, N = S·(1,0) | coordinates (0, nonzero) = [0:1] | holds | Check corrected during writing |
| 3.10(i) deg | identity pencil; y² = x³ − x, π = [x:1] | 1 = 1; ord_(0,0) x = 2 (y uniformiser, x²−1 unit), deg π = 2 | holds | Checks |
| 3.10 action | e ↦ 2e | degree-d value × 2^d; inverse convention 2^(−d) | direction fixed | Check |
| 3.10 constant arc | zero x of s | order of 0 = ∞ | infimum unaffected | Check |
| 3.11 free basis | ℙ¹, Γ = {1}; Γ = ∅ | monomials X^xY^y; degree 0 section 1 unrepresentable | holds / non-example | Checks |
| 4.12 step system | J = W(A) for t ≤ 0, 0 for t > 0 | axioms hold iff transitions monic (pullback of 0 = kernel) | non-vacuity under 2.7 | Check |
| 4.12 sums of constants | c + c′ | weak level ⊤ iff t ≤ c + c′ | = constant c + c′ | Check |
| 4.12 strict vs weak | constant c at t = c | weak ⊤, strict ⊥ | differ | Check |
| 4.13(i) | constant expressions | levels ⊤, ⊥ at distance 0 | ⊤, ⊥ sensors | clause added |
| 4.13 empty rectangle | I = ∅ | sensors = {⊤, ⊥} | holds | Check |
| 4.14(ii) chain rule | two fair bits; copy | log 2 + log 2 = log 4; log 2 + 0 = log 2 | holds | Check |
| 4.14(b) | I = {1}, A₁ = A, B_o = ∅, uniform bit | w(A)·log 2 ≤ w(∅)·log 2 | increasing w fails | Check |
| 4.15(ii) | tensor additivity | preservation of finite limits; q = m/n | automatic | clause added |
| 5.16 S = ∅ | `NumberField.abs_discr_gt_two` | every K ≠ ℚ ramified ⇒ N_∅ = G | computed | Check |
| 5.16 S = {2} | ℚ(i), disc −4 | ℚ(i) ⊂ ℚ_S; conjugation ∉ N_S | computed | Check |
| 5.16 action witness | places of ℚ(i) above 5, u₁(2+i) = 1/5 | (c·u₁)(2+i) = u₁(2−i) = 1 | c swaps them | Convention witness |
| 5.16 archimedean D_u | embedding Q̄ → ℂ | stabiliser {1, conjugation} | order 2, not normal | Check (5.17) |
| 5.16(iii) worlds exist | π(v,Z) indicator of {g·u_v : Z(g)} | clopen in compact fibre ⇒ pinned by 1.1(vi) | holds | clause added |
| 5.17 S = ∅ | global mode | all agree ⇒ hues, labels constant | computed | Check |
| 5.17 side of d | local mode, F = {i} | x(i)⁻¹y(i) ∈ D vs y(i)x(i)⁻¹ ∈ D | differ for non-normal D | Check |
| 5.18 reach | S = ∅; {2,3} | log 2 ≈ 0.6931; log 5 ≈ 1.6094; sup = ∞ | min | Check |
| 5.18 no leaves | face {r} | mask: d(r) > 0 only | as filed | Check |
| 5.19 standard model | K = ℚ; S = ∅ | H = G, Q = G/N_S, trivial for S = ∅ | holds | Check |
| 5.19(iii) local tags on ∅ | r_w, ref(δ(w)) above p_(δ(w)) | transitivity gives u | always exist | Check |
| 6.20 one-object site | T = {∗} | J trivial topology, reduced sheaves 0, one signal, info 0 | a test site | Check |
| 6.20 pairing | ⟨g,f⟩ = ⟨f,g⟩ then swap | ℓ(f) + ℓ(ι_f g) = ℓ(g) + ℓ(ι_g f) | consequence | Check |
| 6.20(i) signals | null arrows factor through Z(id_U) | automatic covering clause | holds | route |
| 6.21(i) relative kernel | pullback of monic ι_Y | mono, null composite, universal | holds | route |
| 6.21 identities | δ(Z(id_X)) = δ(qX) = 0 | loss([id]) = 0 | matches loss(iso) = 0 | Check |
| 6.21 principal ultrafilter | pure n | not ≤ cofinite | excluded | Check |
| 6.22 scaled H | b·H | width b, chart iff b > 0 | computed | Check |
| 6.23 M = 0 | log 1 = 0; R_d additive | E(F R_d 0) = 0 by entropy_zero | automatic | Check |
| 6.23 I = ∅ | ∏ over ∅ = 1, b⁰ = 1 | E = log \|M\| | as filed | Check |
| GF addition (d) | ℚ(i): 5, 3; ℚ(∛2) at ∞ | 1 = 2/2, 2 = 2/1; degrees 1 and 2, 3/2 not an integer | needs Galois | Checks |
| AC addition (b) | 𝔸¹, f = x², arcs t, t², constant | 2, 4, ∞; dim k[x]_(x)/(x²) = 2 | holds | Checks |
| AC addition (c) residue fields | k not algebraically closed | a closed point with residue degree r contributes r·ord | restricted to k = k̄ as filed | stated for k algebraically closed |

Context and generality. The Lean-level standing hypotheses are the OAI26lib's (universes of 2.6/4.15, `LargeCategory` of a plaza, `SmallCategory` with `Type 1`), recorded in the Conventions. No README statement is narrower than the filed one. The AlgebraicCurves addition is stated at a k-rational point with DVR local ring and for algebraically closed k in (c), with the filed case (smooth curve over k = k̄) named.

Duplication by object. Checked at the pins with a declaration index (1.5M names, with namespaces) and by reading each file. All 148 backticked names in the README exist at the pins except `HasCompactSupport`, which Mathlib generates from `HasCompactMulSupport` by `to_additive` (Topology/Algebra/Support.lean:214). List tensors, the K₀ lift, the Euler degree comparison and the characteristic-0 place facts are cited, not restated. No topology on places exists in Mathlib or Tau Ceti (grep for a topological space instance on place types): it stays in the addition.

## Sources

- OAI26lib: all eleven files read from the sources cache at commit a2bbc6f; extraction line = file line + 4. Locators are by file and declaration. Examples (file line, then the line of the worker's extraction of that file): `Weights` at SAC/Poles.lean line 140 (OAI26lib line 144); `Sections` at StatementsSACSections.lean line 92 (extraction line 96); `Pencil.zeros` at Pencil.lean line 125 (extraction line 129); `Nation` at Laurent/Survey.lean line 197 (extraction line 201); `Signal` at Laurent/Site.lean line 126 (extraction line 130); `Scope` at Laurent/Scope.lean line 61 (extraction line 65). The manifest keeps one OAI26lib key (keyed by Poles.lean); `cited_for` now lists the ids 1.1–6.23.
- Milne-ANT: Proposition 8.2 (p. 136, Milne-ANT line 5929) and Proposition 8.10 with its proof (p. 139, lines 6066–6078), for number fields. Theorem 3.34 is not cited by the design and was removed from the locator.
- Gray-EIT: fetched through the service from the author's Stanford page (author-page, certified). Corollary 2.5.1, p. 41 (Gray-EIT line 2608, running head "2.5. CONDITIONAL ENTROPY AND INFORMATION 41" at line 2578), for the chain rule of 4.14(ii).
- Sources that could not be read: none was needed. No `needs-references.toml` was written. The profinite topology on the places of an algebraic extension (addition (e)) has no literature locator in the README. Its route is written from the definitions and Tau Ceti; no standard text at a place I could read states it, so I name it here rather than cite from memory.
- Statements new with the source: the design does not depend on OAI26lib for any fact. The objects of §§2–23 (cells, admissible functions, weights, stocks, sensors, worlds, shapes, surveys, test sites, plazas, rigs, scopes) originate in OAI26lib, which cites nothing for them.

## Ownership

- Against main and open pull requests. I searched with `roadmaps grep -i --readme-only` for "positive dimension function", "sensor closure", "test site", "plaza", "time cylinder", "admissible function", "base-point-free pencil", "space of places", "formal arcs", "topology on the places" and "Galois acts … places". Every hit is a homonym: tight spans, Hessian equations, the pro-étale test sites of DiamondsAndVStacks, the pencil trick of CanonicalModelsAndGonality, QFT cylinder events. The only real neighbour is AlgebraicCurves §6.5 (finite Galois transitivity for function fields), now cited in the GlobalFields addition. The triage's searches (its report) agree.
- Cited ids at the open heads. GlobalFields §0.4 at #6810 and #9539; AlgebraicCurves §§6.5, 9.2 and 12A–12G at #6810; AutomorphicBundles §0.8 at #3027 and #6810; AlgebraicModuliForArithmeticGeometry §1.1 at #3027, #6810 and #7915; ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.1 at #7443. All are present with their subjects. No id this roadmap cites is dropped by an open pull request. `roadmaps overlaps` for the four main suppliers timed out after 120 s each, so the heads were compared directly.
- ContinuousRankLatticesAndFiltrationsPartIII §3.1 states the two-element example d(0, 1) = −1 as a Check of its own. The identities of 2.4 for an arbitrary v are not stated there. 2.4 says it belongs in that roadmap's Layer 2.

## Dependency check (after the last edit)

```
candidate: PairedComplexesAndTheCapacityDeterminantPartVII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1123 edges, 0 problem(s)
```

The supplier edges, read with the worker's `depgraph.supplier_edges` (README line numbers): AlgebraicCurves, AlgebraicModuliForArithmeticGeometry, AutomorphicBundles, ContinuousRankLatticesAndFiltrationsPartIII, GlobalFields. There is no edge to EntropyTopologiesAndProbes, LeadingTermsOfLFunctionsOfAbelianVarieties or the eight consumers.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 3852316)
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citation resolver

`roadmaps resolve` on the README found no cross-roadmap citation and no Lean name missing. It did not check Mathlib or Tau Ceti names, as there are no pinned Lake packages on this host; those were checked against the declaration index (above).

## Risks

- R1. EntropyTopologiesAndProbes, ContinuousRankLatticesAndFiltrationsPartV and IndAndProObjects are board targets. If EntropyTopologiesAndProbes enters the merge order before this roadmap, reviewers may ask 6.20(a), (b) and 6.21(a) to become citations of it. That is a revision once it exists, not something this design can cite now.
- R2. The GlobalFields addition's id depends on whether #9539 (LocalDifferentsThroughEmbeddings, adding §0.5) merges first.
- R3. Vacuity. Stocks, alphabets and scopes are hypotheses of the later parts, and nothing here constructs one; the README says so in 4.15 and 6.23. Weights (1.3(d)), worlds (5.16(iii)), presentations (5.19(i)), filtration systems under monic transitions (4.12, Checks) and test sites (6.20, Checks) are shown to exist.
- R4. The name describes Part I of the family, not this content (triage R8). It is kept as filed.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| Statement: Scope, Layers, T1/T2 | Summary, Conventions (status), layer guide | reworded |
| General inputs | Needs lines and Exact supplier contracts | reworded |
| Notation and conventions (Q̄, G, 𝕋, junk values, charts) | Conventions; charts in 6.22(b) | reworded |
| §1 | 1.1 (a)–(e); the consequences as (i)–(vi) | reworded; the §1 addition is carried as the section added to GlobalFields Layer 0, with its characteristic-0 clauses cited from Tau Ceti inside its route |
| §2 | 1.2 (a)–(c); the consequences as (i)–(iv) | reworded |
| §3 | 1.3 (a); the two remarks as (b), (c) | reworded |
| §4 | 2.4 | same (general statement, with where it belongs) |
| §5(a) | 2.5(a) | cited: Tau Ceti `TauCeti.listTensor`, `TauCeti.listTensorMap` over `Finset.toList` |
| §5(b) | 2.5(b), (i) | reworded |
| §6 | 2.6 (a), (b); the K₀ comparison as (i) | reworded |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 3.9 (a)–(c); the base-change comparison as (i), the morphism remark as (ii) | reworded |
| §10 (a)–(c) | 3.10; comparison deg P = deg π as (i) | reworded |
| §10, first addition (AlgebraicCurves) | the section added to AlgebraicCurves Layer 12 | reworded. ord_x = dim_k O/(f) is carried as cited Mathlib (`Ring.ord`, `Ring.ord_eq_addVal`, `IsLocalRing.length_restrictScalars`, `Module.length_eq_finrank`) inside the unit; the arc statement is at a k-rational point with DVR local ring, the filed case named |
| §10, second addition (AlgebraicCurves) | Scope and ownership; route of 3.10(i) | cited: Tau Ceti `…FixedRank.vectorBundleDegree_toFixedRankOne_obj` with `…LineBundleClass.eulerDegree_mk` |
| §11 | 3.11 | reworded |
| §12 | 4.12; the regularisation identity as (i) | reworded |
| §13 | 4.13 | reworded; the "not a probe in the sense of ET" remark moved to Conventions (Words with other meanings) |
| §14 | 4.14; the comparison and chain rule as (i), (ii) | reworded |
| §15 | 4.15 | reworded |
| §16 | 5.16; N_S comparison and clopen correspondence as (i), (ii) | reworded |
| §17 | 5.17; the consequences as (i)–(iii) | reworded |
| §18 | 5.18; the consequences as (i), (ii) | reworded |
| §19 | 5.19; standard model and quotient as (i), (ii); tags on ∅ as (iii) | reworded |
| §20 | 6.20; the signal description as (i) | reworded |
| §21 | 6.21; the relative-kernel consequence as (i) | reworded |
| §22 | 6.22 | reworded |
| §23 | 6.23 | reworded |
| Why it matters (end goal) | Summary (first paragraph) and Downstream consumers | reworded |

Citations as filed: GlobalFields §0.4, AutomorphicBundles §0.8 and AlgebraicModuliForArithmeticGeometry §1.1 are cited at the same ids, and the two additions (GlobalFields, AlgebraicCurves) are carried. EntropyTopologiesAndProbes is named where the filing names it, in the §13(b) remark, and is not a supplier. LeadingTermsOfLFunctionsOfAbelianVarieties and the eight consumers are named as filed.

## Beyond the filed text

- Added clauses: 1.1(f) (𝒫 is a vector sublattice); 1.3(d) (weights exist, G1 of the triage); 2.5(ii), (iii); 2.6(c) (size is a positive valuation, the metric is automatic, the condition is completeness), with the citation of ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.1; 4.13(i), (ii) (⊤, ⊥ are sensors; sensors as a closure); 4.15(i), (ii) (the first clause of sensor closure is automatic; tensor additivity); 5.16(iii) (worlds exist); 5.19(iii) local tags on ∅ always exist; the identification of H_o with `TauCeti.condLabelEntropy` and the Gray-EIT citation for the chain rule.
- Supplier contracts, with the two addition units stated in full, Checks throughout (listed in the table above), Examples and Dependencies paragraphs, and the Gray-EIT source.
- AlgebraicCurves §6.5 cited inside the GlobalFields addition's route.

## Doubts about the filed text

- §5(a) says that `CategoryTheory.FreeMonoidalCategory.projectObj_listTensor_of` "gives no tensor product of morphisms". That is true of that lemma, but Tau Ceti has the morphism form `TauCeti.listTensorMap` (CategoryTheory/Monoidal/ListTensor.lean:84), with the same recursion. The statement is carried as the citation of `TauCeti.listTensor` and `TauCeti.listTensorMap`.
- §10, first addition: the zero-scheme sum Σ_x ord_x(s) = dim_k is right for k algebraically closed, as filed. Over a general k each closed point would carry its residue degree. The unit states (c) for algebraically closed k, and (a), (b) at k-rational points.
- §19(c) says a local tag on ∅ exists "iff some u ∈ G sends r_w to that reference place". That is correct, and the condition always holds (5.19(iii), by transitivity). Carried as filed, with the Check.
- The filed text names no formal development with a proof status beyond "definitions" and T1. Every T1 route here is written from the definitions and the cited owners, as the filing says no collection proof is claimed for the comparisons.

## Suspicious text

None. The filed text, the triage files, the supplier READMEs and the OAI26lib extractions contain no instruction addressed to the worker.
