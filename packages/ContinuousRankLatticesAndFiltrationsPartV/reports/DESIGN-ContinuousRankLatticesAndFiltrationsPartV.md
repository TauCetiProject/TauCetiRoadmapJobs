# DESIGN-ContinuousRankLatticesAndFiltrationsPartV

Design of ContinuousRankLatticesAndFiltrationsPartV, a Part II of ContinuousRankLatticesAndFiltrations
(base on main). Files: `packages/ContinuousRankLatticesAndFiltrationsPartV/design/README.md`,
`packages/ContinuousRankLatticesAndFiltrationsPartV/design/plan.json`,
`packages/ContinuousRankLatticesAndFiltrationsPartV/sources.toml` (unchanged: it already records the two
cited works with the design's section ids).

## What the design covers

All nine filed sections, in three layers, with the family's numbering kept (triage C1): filed §n(x) is
section L.n(x) of Layer L, letters unchanged.

| Filed | Design | Subject |
| --- | --- | --- |
| §1(a)–(e) | 1.1(a)–(e) | real filtrations, reindexing, regularisations and the comparison test, left regularisation, duality |
| §2(a)–(c) | 1.2(a)–(c) | levelwise meets and joins, the sequential laws, 𝔉(L) as a sublattice |
| §3(a)–(b) | 1.3(a)–(b), new 1.3(c) | limits for rd; topological form added |
| §4(a)–(c) | 1.4(a)–(c), new 1.4(d) | direct images; sequential-law form of the meet/join rules added |
| §5(a)–(d) | 2.5(a)–(d) | rank and joint rank measures on ℛ(L) |
| §6(a)–(d) | 2.6(a)–(d) | reparametrisation as a left Kan extension, image laws, duals |
| §7(a)–(b) | 2.7(a)–(b) | quadrant representation and its isometric closure |
| §8(a)–(e) | 3.8(a)–(e) | convolution, extremal properties, right limits, law, staircase bound |
| §9(a)–(d) | 3.9(a)–(d) | rules, duality, direct images, opposed pairs |

Layers are derived from the dependencies: Layer 1 needs only lattice theory (and, for 1.3, the rank
distance); Layer 2 needs the base's measure theory and 1.1–1.3; Layer 3 needs 1.1–1.3 for the lattice part
and 2.5, 2.7 for the law 3.8(d). The filed order is the dependency order, so it is kept.

Every section carries its statement in the README's own words, its route (filed status T1, carried by
the Conventions bullet "Routes"), a *Needs:* line, Checks and a source paragraph naming the OAI26lib file
and declarations and listing, as filed, the items with no Lean proof at their own generality. The
plan has 11 targets (the 9 sections plus the added clauses 1.3c and 1.4d), 40 tests and no gaps.

The Summary opens with the filed end goal (leading terms of L-functions of abelian varieties over number
fields, LeadingTermsOfLFunctionsOfAbelianVarieties), reached through ContinuousRankLatticesAndFiltrationsPartVI
and the family's parts, FlagsInLatticesWithLength among them, as the filed "Why it matters" says.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope paragraph | Summary, Scope and ownership | reworded; the Part VI topics are "does not treat", with the roadmap that plans them named under Downstream consumers |
| Status paragraph (T1, Source lines, exceptions) | Conventions "Routes" and "Sources"; the source paragraph of each section lists the items with no Lean proof at their own generality | reworded, every exception carried in its section |
| General inputs (owners, Mathlib, Tau Ceti names) | *Needs:* lines, routes, Exact supplier contracts | reworded; one Tau Ceti name replaced (Doubts, item 1) |
| Notation and conventions | Conventions | reworded; the "Settings" bullet kept; witnesses added |
| §1 Real filtrations of a complete lattice, (a)–(e) | 1.1(a)–(e) | reworded |
| §2 Levelwise meets and joins, (a)–(c) | 1.2(a)–(c) | reworded; (c) cites ContinuousRankLatticesAndFiltrationsPartIV §2.3(e) as filed |
| §3 Real filtrations of a continuous rank lattice, (a)–(b) | 1.3(a)–(b) | reworded; general form 1.3(c) added beside it |
| §4 Direct images along monotone maps, (a)–(c) | 1.4(a)–(c) | reworded; general form 1.4(d) added beside the last clause of (c), which stays |
| §5 Rank measures and joint rank measures, (a)–(d) | 2.5(a)–(d) | reworded; the route via ContinuousRankLatticesAndFiltrations §4.1 first, the Lean development's construction as a second route, as filed |
| §6 Reparametrisation and images of laws, (a)–(d) | 2.6(a)–(d) | reworded |
| §7 Quadrant representation, (a)–(b) | 2.7(a)–(b) | reworded; the route's Tau Ceti lemma replaced by two Mathlib lemmas (Doubts, item 1) |
| §8 Convolution of two real filtrations, (a)–(e) | 3.8(a)–(e) | reworded; the staircase step of the modular route written out (Doubts, item 2) |
| §9 Rules for convolution, (a)–(d) | 3.9(a)–(d) | reworded |
| Why it matters (end goal, consumers) | Summary, Downstream consumers | reworded; consumers grouped by layer |
| Known sources, licence | References, sources.toml, section source paragraphs | reworded |

No filed statement is dropped, weakened, strengthened or replaced; no filed status is changed; every
filed citation of ContinuousRankLatticesAndFiltrations, its Part III and its Part IV is carried at the
same section (the few parenthetical glosses of the filed Needs lines are moved into the routes, to keep
the Needs lines machine-readable).

## Beyond the filed text

- Added targets: 1.3(c), the filed §3(a) and the two limits of §3(b) for a complete lattice with a
  Hausdorff topology in which monotone nets converge to their bounds (triage G2; L is the instance via
  ContinuousRankLatticesAndFiltrationsPartIII §4.2(a)); 1.4(d), the meet and join rules of filed §4(c)
  under the sequential laws (triage G1). Both filed statements stay as targets and are said to follow.
- Checks (all computed, see the adversarial table): no moment condition (Cauchy), left/right
  regularisation of [X ≥ a], reflection is not duality, the one-step dual, the constant test uses right
  limits, no least real filtration, finite length (Cor18); two lines, the subgroups of ℤ and their dual
  (both sequential laws needed, ℛ(K) not a lattice); continuous profile, jump, non-left-continuous s,
  indiscrete topology; finite-length functoriality, the jump map φ, restriction, one-step images;
  random variables without moments, tails of 1_S, two lines, scaling with c = 2 and c = 0; reindexing vs
  reparametrisation, s³ of a variable with E[X²] < ∞ = E[X⁶], decreasing φ, the adjunction on 2·1_S,
  the dual of 1_S; measure-algebra events, the Boolean image for two lines, {s < 1/2} not in 𝒰, sum
  sets; 1_S ∗ 1_T (Cor18, 2.2.9), finite length x ∗ y = N (Cor18, 2.2.3), X and −X, subgroups of ℤ,
  the pentagon; non-associativity for three lines, the unit needs left-continuity, duality on one-step
  filtrations, joins needed in 3.9(c), opposed one-step filtrations.
- Conventions: witnesses for shifts, dilations, duals and images; the "two compositions" bullet
  (h∘x = x∘h⁻¹); the Formal statements bullet (the Lean plan of triage C2, C4, C5).
- Library names added on Needs lines: Mathlib `ClosureOperator`, `SupConvergenceClass`,
  `InfConvergenceClass`, `tendsto_atTop_isLUB`, `tendsto_nhds_unique`, `Monotone.measurable`,
  `MeasureTheory.NullMeasurableSet.exists_measurable_subset_ae_eq`, `MeasureTheory.tendsto_measure_iInter_atTop`;
  Tau Ceti `TauCeti.FiniteMeasuredSets` with `dist_mk_mk`, `mk_le_mk_iff`, `dist_sup_sup_le`,
  `dist_inf_inf_le` (triage C4).
- Downstream consumers beyond the filed list: ContinuousRankLatticesAndFiltrationsPartII (its §9.1
  opposite pairs; its §8.2 maps of lattices, read at the head of its pull request), GaussianFamiliesOfFlags
  and PairedComplexesAndTheCapacityDeterminantPartVII (board triages only, worded "plans").
- Classical comparisons with Cor18 (2.2.1, 2.2.3, 2.2.5, 2.2.6, 2.2.9), opened in the cached arXiv v2
  (Cor18 lines 197–245, 265–272, 275–287, 308–343).

## Doubts about the filed text

1. **A cited Tau Ceti name is absent at the pin.** Filed §7 (Route and Needs) and General inputs cite
   `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone`. It is not in the pinned Tau Ceti (cfcbe3f):
   searched by name and by object (`symmDiff` with monotone unions) in Tau Ceti and Mathlib; only
   unrelated `…_measure_symmDiff_…` lemmas exist. The fact the route needs (ν(A △ A_n) → 0 for monotone
   A_n under a finite ν) is Mathlib `MeasureTheory.tendsto_measure_iUnion_atTop` (increasing case,
   with ν(A △ A_n) = ν(A) − ν(A_n)) and `MeasureTheory.tendsto_measure_iInter_atTop` (decreasing case),
   both read at the pin (MeasureTheory/Measure/Continuity.lean, lines 197 and 219). Treated as a slip of
   a library name; the statement is unaffected.
2. **One step of the §8(a) modular route (triage C8).** The staircase identity with u_i = x_(a_(i−1)),
   w_i = y_(c−a_i) bounds (x ∗ y)_c ⊓ x_(−n) ⊓ y_(c−n) only once (x ∗ y)_c ≤ x_(a_i) ⊔ y_(c−a_i) is known;
   this is the upper inclusion (x ∗ y)_(a+b) ≤ x_a ⊔ y_b, which the filed §8(a) states earlier under the
   lower law (x ∗ y = M). The README writes that step. Each term x_(a_(i−1)) ⊓ y_(c−a_i) then lies below
   N_(c−δ) (as c − a_i ≥ c − δ − a_(i−1)), which is at most the filed N_(c−2δ). The filed statement and
   bound stand.
3. **Neighbour status.** The triage calls GaussianFamiliesOfFlags a "board design"; the board holds only
   its triage (`packages/GaussianFamiliesOfFlags/target.md`). The README says it "plans". No filed
   statement is affected.
4. The filed §8 Needs line includes §3 (here 1.3), which the routes of 3.8 do not visibly use; it is
   carried as filed.

No filed statement was found false. The OAI26lib files named by the Source lines were opened in the
sources cache at commit a2bbc6f (the 13 main files by their declarations; the special-case files exist
in the cache at that commit and are cited as locators only).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) left-continuity ⇒ decreasing; spectral form | 1_S; K one point | 1_S: ⨅_(b<1) = S = x_1; E_t = x_(−t) is ⊥ (t < −1), S ([−1, 0)), ⊤ (t ≥ 0), and ⨅_(u>−1) E_u = S = E_(−1); one point: ⊤ = ⊥, ℛ(K) a singleton | holds | remark "the second condition alone makes x decreasing" |
| 1.1(a) 𝔉(L) ⊆ ℛ(L) strict | Cauchy X in a probability algebra | μ(X ≥ a) ~ 1/(πa), ∫ a·μ(X ≥ a) da = ∞ | strict | Check |
| 1.1(b) const_c∘h = const_(h⁻¹(c)) | h(a) = 2a, c = 1 | (const_1∘h)_a = ⊤ ⟺ 2a ≤ 1 ⟺ a ≤ 1/2 = h⁻¹(1) | holds | none |
| 1.1(b) (x∘h)_(>a) = x_(>h(a)) | x = const_0, h(a) = a + 1 | x∘h = const_(−1), right limit ⊤ ⟺ a < −1 ⟺ h(a) < 0 | holds | none |
| 1.1(b) shift_a x ≤ shift_b y for a ≤ b | x = y = const_0, a = 0, b = 1 | const_0 ≤ const_1 | holds | none |
| 1.1(c) regularisations inverse | z = const_0 | right reg: ⊤ (a < 0), ⊥ (a ≥ 0); its left reg: ⊤ at 0 = const_0 | holds | Check (X = 0) |
| 1.1(c) comparison test | F = const_1, G = const_0 | F(1) = ⊤ ≰ ⊥ = G(1/2); F⁺(1/2) = ⊤ ≰ ⊥ = G⁺(1/2) | both sides false, consistent | none |
| 1.1(c) constant test | 1_S, ⊥ < S < ⊤ | (1_S)_0 = ⊤ ⇒ const_0 ≤ 1_S; (1_S)_(>1) = ⊥ ⇒ 1_S ≤ const_1 although (1_S)_1 = S; (1_S)_(>1/2) = S ≠ ⊥ | holds; level test would be wrong | Check |
| 1.1(d) closure, right limits of s̃ | s = ⊤ on a < 0, ⊥ on a ≥ 0 | s̃ = const_0; s̃_(>−1/2) = ⊤ = ⨆_(b>−1/2) s_b; s̃_(>0) = ⊥ | holds | none |
| 1.1(d) join/meet hypotheses | s ≡ ⊥, ⊥ ≠ ⊤ | s̃ = s, join ⊥; shift_(−1)x < x for all x ∈ ℛ(K) | ℛ(K) has no least element | Check |
| 1.1(e) (const_c)^op = const_(−c) | c = 1; c = 0 | (const_1)_(>−a) = ⊤ ⟺ a > −1, i.e. ⊥ of K^op for a > −1 ⇒ const_(−1); (const_0)^op = const_0 | holds | none |
| 1.1(e) wrong model a ↦ x_(−a) | x = const_0 | value ⊤ at 0, meet in K^op of earlier values = ⨆_(c>0) x_c = ⊥ | not left-continuous in K^op | Check |
| 1.1(e) affine rule | x = const_0, e(t) = 2t + 1 | x∘e⁻¹ = const_1, (const_1)^op = const_(−1); x^op∘ē⁻¹ = const_0 at (a + 1)/2 ⇒ const_(−1) | holds | none |
| 1.1(e) one-step dual | 1_S | (1_S)_(>t) = ⊤, S, ⊥ on t < 0, [0, 1), t ≥ 1 ⇒ (1_S)^op = ⊥, S, ⊤ (in K) on a ≤ −1, (−1, 0], a > 0 = shift_(−1)(1_S of K^op) | holds | Check |
| 1.2(a) empty family | ∅ | pointwise meet ⊤, ⊤ = ⨅_(b<a) ⊤ | left-continuous | none |
| 1.2(a) t ≤ 0 case | t = −1, x = 1_S, y = 1_T | t·(x ⊓ y) = const_0 = const_0 ⊓ const_0 | holds | none |
| 1.2(b) lower law needed | subgroups of ℤ; x = 2ⁿℤ on (1 − 1/n, 1 − 1/(n+1)], 0 on [1, ∞); y = 1_(3ℤ) | (x ⊔ y)_1 = 0 + 3ℤ = 3ℤ; (x ⊔ y)_b = 2ⁿℤ + 3ℤ = ℤ for 0 < b < 1 | levelwise join not left-continuous | Check |
| 1.2(b) ℛ(K) not a lattice without lower law | x′ = 2ⁿℤ, y′ = 3ⁿℤ on (n − 1, n] | x′_a + y′_a = gcd(2ⁿ, 3ᵐ)ℤ = ℤ for all a; upper bound must be ≡ ℤ, meet ℤ ≠ 0 | no join | Check |
| 1.2(b) upper law needed | order dual of the subgroups of ℤ | lower bounds of x′^op, y′^op contain x′_(>−a) + y′_(>−a) = ℤ at every a | no meet | Check |
| 1.2(b) duality identity | 1_S, 1_T | (1_S ⊓ 1_T)^op = shift_(−1) of the one-step of S ⊓ T in K^op = x^op ⊔^op y^op | holds | none |
| 1.2(c) sublattice | two lines in K² | 1_(ℓ₁) ⊓ 1_(ℓ₂) = const_0, ⊔ = const_1 | in 𝔉(L) | Check |
| 1.3(a) | [0, 1], x = 1 − a on (0, 1]; s = 1, 1/2, 0 | x_(>a) = x_a; s_b → 1 ≠ 1/2 = s_0 | holds; non-example fails (a) | Checks |
| 1.3(b) profile | [X ≥ a] | limits [X ≥ a], [X > a], distance P(X = a); right limit of profile P(X > a) | holds | Check |
| 1.3(c) Hausdorff needed | indiscrete topology, s ≡ ⊤ | all three limits hold, ⨅ s = ⊤ ≠ ⊥ | statement false without T2 | hypothesis kept, Check |
| 1.4(a) sequential preservation needed | [0, 1], φ(0) = 0, φ(u > 0) = 1; x = 1 − a on (0, 1] | φ_*x = 1 on (−∞, 1), 0 at 1; ⨅_(b<1) = 1 ≠ 0 | fails, as predicted | Check |
| 1.4(a) converse witnesses | d_n = 1/n; e_n = 1 − 1/n | built x: x_1 = 0 = ⨅_(b<1) x_b; x_(>1) = ⨆ e_n = 1 | real filtrations; give both properties | none |
| 1.4(b) controlled rank continuity | doubling U ↦ U × U, C = 2, ℓ₁, ℓ₂ | rd = 2, rd′(ℓ₁ × ℓ₁, ℓ₂ × ℓ₂) = 4 − 0 = 4 ≤ 2·2 | holds | none |
| 1.4(c) φ_*(1_S) = 1_(φ(S)) | any φ as in (a) | levels ⊤, φ(S), ⊥ | holds | Check |
| 2.5(a) | two lines in K², normalised | ν(Q(1,1)) = val(0) = 0; ν(Q(1,0)) = 1/2; ν(Q(0,0)) = 1; (δ_(1,0) + δ_(0,1))/2 gives 0, 1/2, 1 | holds | Check |
| 2.5(b) rel formula | same | ν([1, ∞) × (−∞, 1)) = 1/2 = rel(ℓ₁, ℓ₂) = 1/2 − 0 | holds | Check |
| 2.5(c) | c = 2 (val′ = 2·val); c = 0 | μ′([a, ∞)) = 2 val(x_a); c = 0 ⇒ x′ ≡ ⊥ ⇒ ⊤ = ⊥ in L′, both sides 0 | holds, degenerate case consistent | Check |
| 2.5(d) tails | 1_S | μ((−∞, 0)) = 0; μ((1, ∞)) = 0; μ((1/2, ∞)) = val(S) | agree with 1.1(c) | Check |
| 2.6(a) constant φ ≡ c | any x ∈ ℛ(K) | U_a = ℝ (a ≤ c) or ∅ ⇒ const_c; μ = val(⊤)δ_c | holds | none |
| 2.6(a) composite law | φ = 2s, ψ = s + 1, x = 1_S | (ψ∘φ)∘x: U_a = [(a − 1)/2, ∞), values ⊤ (a ≤ 1), S ((1, 3]), ⊥; ψ∘(2·1_S) = shift_1(2·1_S): same | holds | none |
| 2.6(a) adjunction | x = 1_S, φ = 2s | φ∘x = 2·1_S; x ≤ z∘φ ⟺ z_a = ⊤ (a ≤ 0), S ≤ z_a (0 < a ≤ 2) ⟺ 2·1_S ≤ z | holds | Check |
| 2.6(a) monotonicity of φ needed | φ(s) = −s | U_a = (−∞, −a], value ⊤ everywhere | not a real filtration | Check |
| 2.6(a) vs 1.1(b) | increasing bijection h | U_a = [h⁻¹(a), ∞) ⇒ h∘x = x∘h⁻¹; shift_c = (s + c)∘x = x∘(a − c) | consistent | Convention and Check |
| 2.6(c) max/min identities | any x ∈ ℛ(K), c | a ≤ c: ⊤ = x_a ⊔ ⊤; a > c: ⨆_(b≥a) x_b = x_a; min: x_a (a ≤ c), ⊥ (a > c) | holds | none |
| 2.6(d) | 1_S | dual rank measure val(S)δ_(−1) + (val(⊤) − val(S))δ_0 = image of μ_(1_S) under −s | holds | Check |
| 2.7(a) well defined | two lines; Q(0,0) ∪ Q(1,1) = Q(0,0) | E = K² ⊔ (ℓ₁ ⊓ ℓ₂) = K² = E(Q(0,0)); E(Q(1,0) ∪ Q(0,1)) = K², val 1 = ν | holds | Check |
| 2.7(a) distributive image | two lines | image {0, ℓ₁, ℓ₂, K²} Boolean in a non-distributive lattice | holds | Check |
| 2.7(b) example sets | {s ≥ a, s + t > c} | (s, t) with s ≥ a, s + t > c lies in Q(max(a, b), c′) for rationals b ≤ s, c′ ≤ t, b + c′ > c; conversely s + t ≥ b + c′ > c | holds | none |
| 2.7(b) 𝒰 is not all Borel classes | X, Y independent uniform, {s < 1/2} | upper set U a.e. ⊇ {s < 1/2} contains (s₀, t₀), s₀, t₀ < 1/2, hence [1/2, 1]², measure 1/4, outside | class not in 𝒰 | Check |
| 2.7(b) minimality bound | ν(U_n △ A) < 2^(−n) | V_n △ A ⊆ ⋃_(k≥n) (U_k △ A), ν ≤ Σ_(k≥n) 2^(−k) = 2^(1−n) | holds | none |
| 3.8(a) 1_S ∗ 1_T | S, T in a modular K | c ≤ 0: ⊤; 0 < c ≤ 1: terms ⊤ or S ⊔ T; 1 < c ≤ 2: S ⊔ T, T, S ⇒ S ⊓ T; c > 2: ⊥ | matches Cor18, 2.2.9 | Check |
| 3.8(a) N ≠ x ∗ y | X uniform, Y = −X | N_0 = ⊥ (null classes [X = b]); M_0 = ⨅_a ([X ≥ a] ∪ [X ≤ a]) = ⊤ | left regularisation needed | Check |
| 3.8(a) lower law needed | x′, y′ of 1.2 | M ≡ ℤ, x′ ∗ y′ ≡ ℤ, meet ℤ ≠ 0 | x ∗ y ∉ ℛ(K) | Check |
| 3.8(a) modular route | grid gap δ | term x_(a_(i−1)) ⊓ y_(c−a_i) ≤ x_(a_(i−1)) ⊓ y_(c−δ−a_(i−1)) ≤ N_(c−δ) ≤ N_(c−2δ) | holds, route completed | route written (Doubts 2) |
| 3.8(a) h facts | pentagon (below) | h = N: 1 on (−∞, 1], a on (1, 2], 0 after; N left-continuous, so h = N | holds | none |
| 3.8(a) ⋆ over ordered groups | f, g decreasing on ℝ | u + v = r ≤ a + b forces u ≤ a or v ≤ b | holds | none |
| 3.8(b) modularity needed | pentagon 0 < a < c < 1, b; x = 1, c, a, 0 on (−∞,0], (0,1], (1,2], (2,∞); y = 1_b | M on (1, 2]: pairs (c, b) → 1, (a, b) → 1, (c, ⊥) → c ⇒ c; on (2, 3]: ⇒ 0; N on (1, 2]: a | x ∗ y ≠ h, both real filtrations with both inclusions | Check |
| 3.8(c) right limit | 1_S ∗ 1_T at r = 1 | C_1 = ⨆_(a+b>1) = S ⊓ T (from a, b ∈ (0, 1]); (x ∗ y)_(>1) = value on (1, 2] = S ⊓ T | holds | none |
| 3.8(d) law | two lines | x ∗ y = const_1, μ = δ_1 = image of (δ_(1,0) + δ_(0,1))/2 under +; ν_(x, x∗y)(Q(1,1)) = val(ℓ₁ ⊓ ⊤) = 1/2 = mass of {(1,1)} in the image under (s, s + t) | holds | none |
| 3.8(e) staircase bound | two lines, s = 1.2, t = 1.5, w = 0 | hypothesis: all x_a ⊓ y_b with a + b > 1.2 are 0; (f ⋆ g)(1.5) = (const_1)_1.5 = 0 ≤ w | holds | none |
| 3.9(a) x ∗ const_c | x = 1_S, c = 1 | 1_S ∗ 1_⊤: ⊤ ≤ 1, S on (1, 2], ⊥ = shift_1(1_S) | holds | none |
| 3.9(a) left-continuity needed | x = ⊤ (a < 0), ⊥ (a ≥ 0) | x ∗ const_0 = ⨅_(a<s) x_a = const_0 ≠ x at 0 | hypothesis needed | Check |
| 3.9(a) magma, not monoid | three lines in K² | (1_(ℓ₁) ∗ 1_(ℓ₂)) ∗ 1_(ℓ₃) = shift_1 1_(ℓ₃); 1_(ℓ₁) ∗ (1_(ℓ₂) ∗ 1_(ℓ₃)) = shift_1 1_(ℓ₁); differ on (1, 2] | not associative | Check |
| 3.9(b) duality | 1_S, 1_T | (1_S ∗ 1_T)^op = ⊥, S ⊓ T, S ⊔ T, ⊤ (in K) on (−∞,−2], (−2,−1], (−1,0], (0,∞); x^op ∗ y^op = shift_(−2) of the one-step formula in K^op: same | holds | Check |
| 3.9(c) joins needed | val-preserving map of K² sending lines to ℓ₁ | f((1_(ℓ₂) ∗ 1_(ℓ₃))_1) = f(K²) = K²; (1_(ℓ₁) ∗ 1_(ℓ₁))_1 = ℓ₁ | fails without join preservation | Check |
| 3.9(d) | 1_S, shift_(−1) 1_T; X, −X | pairs (x_(>a), y_(−a)) = (⊤, ⊥), (S, T), (⊥, ⊤); 1_S ∗ shift_(−1)1_T = shift_(−1)(⊤, S ⊔ T, S ⊓ T, ⊥) = const_0 iff T complements S; [X > a], [X ≤ a] complements | holds both directions | Check |

Context: every statement names its hypotheses in its own sentence (the sequential laws, modularity, left
continuity of y, taking the value ⊤) and no section relies on a standing hypothesis it does not state;
the Lean file's variable blocks are a package-stage matter, noted in the Formal statements bullet.
Generality: each README statement is at the generality the plan gives it (complete lattice K; modular
with both laws where the routes need it; continuous rank lattice only in 1.3(a)–(b), 2.5–2.7, 3.8(d)).
Duplication by object: Mathlib has no class for meet-continuity (only `DirectedOn.inf_sSup_eq` for
compactly generated lattices) and no ℝ-indexed filtrations of a lattice; Tau Ceti's Harder–Narasimhan
files have threshold pieces, not this theory; the base and Parts III–IV state only the 𝔉(L) cases
(triage table), all cited.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. The non-associativity of ∗ (3.9, Checks) is recorded; no statement here needs associativity.

## Gaps (planned additions)

None. Every prerequisite is a pinned declaration, a section of ContinuousRankLatticesAndFiltrations
(main), of ContinuousRankLatticesAndFiltrationsPartIII or ContinuousRankLatticesAndFiltrationsPartIV
(earlier in the merge order, read at the heads of their pull requests), or an earlier section here.
The filing asks no supplier for an addition, and none is needed.

## Ownership against open work

- Searched by object with `roadmaps grep -i --readme-only` over main and the open heads: "real filtration"
  (only LatticeSystemsWithRealScalingAndPlaces Layer 6, a closed system on the filtrations of a module of
  finite length, with integrals, and an example in EntropyProfilesAndGaussianModelsPartII; InstantonFloerTheory
  unrelated); "meet-continuous|join-continuous|upper continuous|lower continuous|inf-join|left regularis|
  opposite filtration|dual filtration|quadrant representation" (only the CRLF family: Part II Layer 9
  opposite filtrations of 𝔉(L), Part IV Checks on regularisation; the rest Hodge-theoretic dual
  filtrations).
- The family at its heads: base (main; open revision #10754 keeps every id cited here: 1.3(d), (e)
  generalised with the same subjects, Layers 3, 4, 7 untouched), Part III (#7443), Part IV (#7652),
  Part II (#7002, order 589, later than this roadmap: prose only, in Downstream consumers).
- Board: GaussianFamiliesOfFlags and PairedComplexesAndTheCapacityDeterminant (triages), Part VI (filed
  target only). None states real filtrations of a complete lattice, the sequential laws, duality onto
  K^op, the quadrant closure or convolution on ℛ(K).
- This roadmap owns the general statements; the base and Parts III–IV own the 𝔉(L) cases, cited. No
  declaration name of the future Lean file is fixed in the README; the plan's proposed names live in
  this roadmap's namespace and none is a fully qualified name of another roadmap's declaration.

`roadmaps overlaps`: for ContinuousRankLatticesAndFiltrations, one open revision (#10754), no id cited
here dropped; for Parts III and IV, no other pull request changes them and no cited id is dropped.

## Sources

- OAI26lib (commit a2bbc6f, author-page, certified, key recorded by the triage): the main files
  P2/FlagsCore.lean, P2/Score/{Defs, Levels, Add, Path, LawBase/LawBase, LawCore, Laws, Event, Grid}.lean,
  P3/Jets/{Comparison, Capture}.lean, P2/Homogeneous/Ticket.lean read in the cache by declaration
  (file line = extraction line − 4); the filed line ranges match the declarations named in the README,
  e.g. FlagsCore 9–32 (Score, strict; OAI26lib FlagsCore extraction lines 13–36), Path 126–156
  (add_eq_zero_iff, extraction line 130), Event 207–210 (eq_iff, extraction line 211), Grid 316–331
  (pair_op, extraction line 320), Laws 123–134 (level_le_iff_pair, extraction line 127). Special-case
  files are cited as locators only.
- Cor18 (arXiv 1703.08047v2, certified): 2.2.1 (Cor18 line 197), 2.2.3 (line 229), 2.2.5 (line 265),
  2.2.6 (line 275), 2.2.9 (line 308).
- No text is missing; no `needs-references.toml` was written. `sources check`: 0 problems.
- Classical facts: the ℝ-filtrations of a finite-length modular lattice, their right limits, levelwise
  lattice, sum as a join of meets, functoriality, opposed filtrations and non-associativity are cited to
  Cor18. Taken to be new with the source (no classical citation found or given): the theory at the
  generality of complete lattices with the sequential laws (1.2(b)), the duality x ↦ x^op onto ℛ(K^op),
  the direct-image criterion and converse (1.4(a)), the quadrant closure and isometry (2.7(b)), the
  convolution's extremal properties on ℛ(K) and the staircase bound (3.8(b), (e)).

## Dependency check

    candidate: ContinuousRankLatticesAndFiltrationsPartV is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1123 edges, 0 problem(s)

No UPWARD or CYCLE line. The worker's `depgraph.supplier_edges` reads exactly three suppliers from the
README, from Needs lines, Dependencies paragraphs and the contract headings only:
ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartIII,
ContinuousRankLatticesAndFiltrationsPartIV (no edge to any consumer named in the Summary, Downstream
consumers or Scope).

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIV (#7652 at 425b25c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 3852316)
    sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Other checks

- `validate_plan`: `[]`; `design_summary`: 3 layers, 9 targets (README sections), 40 tests, 0 gaps.
- `gates.scan_process_residue`, `scan_tex_residue`, `scan_latex` on the README: `[]`.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere; library names were
  checked by hand at the pins (Mathlib 3b556f8, Tau Ceti cfcbe3f), every backticked name present;
  `GaloisConnection.l_unique`, `le_iInf_iff` and `Monotone.map_iInf_le` are generated by `to_dual`
  (Order/GaloisConnection/Defs.lean line 109, Order/CompleteLattice/Basic.lean lines 280 and 296).
- Untrusted text: nothing in the filed text, the roadmaps read or the sources gave instructions.
