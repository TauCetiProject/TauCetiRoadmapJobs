# Report: DESIGN-PlacedFormatsAndFrequencyMeasures

Deliverables: `packages/PlacedFormatsAndFrequencyMeasures/design/README.md`, `packages/PlacedFormatsAndFrequencyMeasures/design/plan.json`, `packages/PlacedFormatsAndFrequencyMeasures/sources.toml`.

## What the design covers

Part I of the three-part family; a supplier roadmap whose Summary names the filed end goal (the leading-term statement for abelian varieties over number fields, LeadingTermsOfLFunctionsOfAbelianVarieties) and the chain through PlacedFormatsAndFrequencyMeasuresPartII and PartIII.

- **Layer 0 (own sections, belong with MetricUltraproductsOfNormedRings Layer 3).** 0.1 exact representatives of a ring section of the quotient from the finite part onto the metric ultraproduct (filed addition (2), first part); 0.2 coefficient sections of ultrapowers of algebraically closed normed fields (filed addition (2), second part, with the Łoś case proved directly).
- **Layer 1.** 1.1 Cartesian decompositions (weak product variant), splices, rectangular band, support, alphabets, homomorphisms, product description and restricted product, comparisons with coordinate tensors and with the layouts of ArithmeticTensorProductFormula §2.2(b) and ArithmeticTensorProductFormulaPartII §3.1(a); 1.2 legs, trivial decomposition, products, finite products, legs(x), relocation as a right adjoint; 1.3 Freiman homomorphisms of order two, closure, equality indicator, contraction, anchored decomposition, comparison with scores; 1.4 combinatorial rectangles and hulls, comparison with boxes.
- **Layer 2.** 2.5 scored layouts and constructions; 2.6 interpolation Int_t.
- **Layer 3.** 3.7 presentations, matchings, label factors; 3.8 monoid and operations, cash; 3.9 records, confusability, zero-error recoverability, absorption, comparison with PressureLawsAndTaggedPacketsPartII §1.2; 3.10 supports; 3.11 interpolation of factors.
- **Layer 4.** 4.12 temperature ultrafilter (with the general fact and the general target for every ultrafilter finer than the tails); 4.13 constrained means as deductions from PressureLawsAndTaggedPacketsPartII §1.4(a); 4.14 enlargements of ℚ_p, existence (T1 route through MetricUltraproductsOfNormedRings and 0.1–0.2; the collection's route as T2), the ℂ_[p] deduction, isometric embeddings of completions for every algebraically closed normed field over ℚ_p; 4.15 place weights and arch; 4.16 comparison with the manuscript.
- **Planned additions.** BilinearComplexityAndBorderRank §2.5 (rank-one criterion, end of its Layer 2) and QuadraticFormInvariantsPartII §6.7 (maximal subfields of local rings, end of its Layer 6).

Ids: section k.n carries the filed §n (1.1–1.4, 2.5–2.6, 3.7–3.11, 4.12–4.16), as the triage recommends, so the filed citations "§n(x)" of Parts II and III stay valid. Plan: 5 layers, 25 plan targets (README: 18 sections), 49 tests, 4 gaps.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, general inputs, notation | Summary, Conventions | reworded; "layout" is written "scored layout" (ArithmeticTensorProductFormula §2.2(b) uses "layout" for the relations alone); statuses T1/T2 carried |
| §1 Cartesian decompositions, splices, alphabets (a)–(e) | 1.1(a)–(e) | reworded; General fact (rectangular band) kept as a general statement |
| §2 Constructions (a)–(g) | 1.2(a)–(g) | reworded; General fact of (c) kept |
| §3 Freiman homomorphisms (a)–(e) | 1.3(a)–(e) | reworded; General fact (contraction) kept in (d) |
| §3 "general result" (rank-one / Segre criterion, nearest roadmap BilinearComplexityAndBorderRank) | BilinearComplexityAndBorderRank §2.5 (planned addition), cited in 1.3(e) | moved: stated at the filed nearest roadmap as a section planned at the end of its Layer 2 (the brief plans a general statement of a roadmap on main as a supplier addition); statement as filed, in Tau Ceti's CoordTensor words |
| §4 Combinatorial rectangles and hulls | 1.4 | reworded |
| §5 Layouts | 2.5 | reworded ("scored layout") |
| §6 Interpolation of layouts | 2.6 | reworded |
| §7 Presentations, matchings, label factors | 3.7 | reworded; the Deduction of (d) keeps "commutative monoid with zero" and notes that the product is not used |
| §8 Monoid and operations | 3.8 | reworded |
| §9 Records and recoverability | 3.9(a)–(e) | reworded |
| §10 Support | 3.10 | reworded |
| §11 Interpolation of factors | 3.11 | reworded |
| §12 Temperature ultrafilter | 4.12 | reworded; the filed General fact is 4.12(a) |
| §13 Constrained means | 4.13 | reworded; means cited: PressureLawsAndTaggedPacketsPartII §1.4 (its means are those of ArithmeticTensorPricesPartII §4.1 extended linearly, the filed form); ArithmeticTensorPricesPartII §4.1 stays on the needs line as filed; the filed cone form is 4.13(c) |
| §14(a) enlargement, (E1)–(E3) | 4.14(a) | reworded; the filed General fact ((E2) ⇔ spherical completeness in ultrametric spaces) is cited: MetricUltraproductsOfNormedRings §5.4, which states exactly it |
| §14(b) existence, Deduction | 4.14(b) | reworded; status "T1 given the addition" is "T1 given 0.1 and 0.2" (those are the addition, with QuadraticFormInvariantsPartII §6.7); the collection's route kept as T2 with its six steps and its Comparison |
| §14 addition (1) to QuadraticFormInvariantsPartII §6.1 | QuadraticFormInvariantsPartII §6.7 (planned), contracts | moved: carried whole as filed, as a new section at the end of QuadraticFormInvariantsPartII Layer 6 rather than a rewrite of §6.1 |
| §14 addition (2) to MetricUltraproductsOfNormedRings §3.6 | 0.1, 0.2 | moved: MetricUltraproductsOfNormedRings is in an open pull request, so the addition is planned here in two sections of its own that say they belong with MetricUltraproductsOfNormedRings Layer 3 |
| §14(c) completions | 4.14(c) | reworded; the isometry is cited: Tau Ceti `AlgHom.isometry` (general form: algebraic extension of a complete ultrametric field into any normed field over it); finiteness of F_v over ℚ_p cited: GlobalFields §0.4; the filed route via `MulAlgebraNorm.unique` is replaced by that citation; general form for every algebraically closed normed field over ℚ_p stated, the filed case C = ℂ_p⁺ beside it |
| §15 place weights (a)–(d) | 4.15 | reworded; (d) noted as the adapter of the Conventions of ArithmeticTensorPrices, here proved |
| §16 comparison | 4.16 | reworded; "the manuscript states" kept throughout |
| Why it matters (end goal) | Summary, Downstream consumers | the end goal named in the Summary's first sentence, in the README's words |

## Beyond the filed text

- 1.1(f) and 1.3(f), 1.4(b) and 1.2 comparisons with ArithmeticTensorProductFormula §§2.2, 3.1, 3.2 and ArithmeticTensorProductFormulaPartII §3.1 (the triage's required owners), with the two separating Checks; 3.9(f) comparison with PressureLawsAndTaggedPacketsPartII §1.2 (configurations and holding), with the hypothesis 1 ≠ 0 in K that the degenerate case needs.
- 4.12(b): the general target for every ultrafilter finer than the tails beside the filed 𝔲.
- 4.14(c): the statement for every algebraically closed normed field over ℚ_p beside the filed C = ℂ_p⁺; the T1 route of 4.14(b) through MetricUltraproductsOfNormedRings §§2.4, 5.5, 6.3 (the filed route names MetricUltraproductsOfNormedRings §6.3(a) and the addition, which it follows).
- Checks throughout (49 in the plan); the Check that (E3) cannot be strengthened to equality of norms.
- Source ADH17 (Aschenbrenner–van den Dries–van der Hoeven, Proposition 3.3.8, Lemma 3.3.9) for the residue-characteristic-0 valuation-ring case of the maximal-subfield statement (the classical citation the brief asks for).

## Doubts about the filed text

- §16: the filed "Deduction" that the ultrafilter may be chosen to contain the multiples of every positive integer is also a statement of the manuscript: the paragraph on a common height says so itself (OAI26AHP line 650–652, p. 13). 4.16 keeps the filed Deduction (that 𝔲 is such a choice) and writes "the manuscript states" for the permission.
- §16 line numbers ("l.476–489" etc.) are those of another extraction; the design cites printed pages (Definitions 3.6 and 3.7 on pp. 10–11, OAI26AHP lines 498–538; Definition 3.12 on p. 12, line 606; the paragraph at lines 641–652, pp. 12–13). Plain slip of locator form, corrected.
- §14(b) outline: the filed text says the ultrafilter of the collection's route is "from the tails alone, not §12"; at the file it is literally `Ultrafilter.of` of the tails of ℕ (H/Plus/CPlusImpl.lean, abbrev u; OAI26lib-cached extraction of CPlusImpl line 93), the same ultrafilter as the 𝔳 of §12. No change: the README says "an ultrafilter containing every tail, chosen from the tails alone".
- §14(c): the filed text derives finiteness of F_v over ℚ_p by an elementary route; at the collection's file finiteness is a field of the completion model (BSD/FieldBasic.lean, FiniteModel, extraction line 62). The README cites GlobalFields §0.4 for it. No status change.
- §15(b): the filed sentence "by density of F the model is ℝ iff conjugation fixes F's image" concerns the collection's abstract completion models; the README uses Mathlib's `NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal` and `isometryEquivComplexOfIsComplex` for the completions of GlobalFields §0.2. Same statement for n_v.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) splice, band laws | {0,1}², E/E′ the coordinate agreements; P = ∅; I = ∅ | (0,1)·(1,0) = (0,0), (1,0)·(0,1) = (1,1); (x·y)·z = (x₁, z₂) = x·(y·z); P = ∅ forces ∣I∣ ≤ 1; I = ∅ a CD for every P | holds; band not commutative | Check added |
| 1.1(b) finite support for finite I | legs on {0,1}²; restricted product over ℕ | supp = {1,2}; supp = ℕ with I infinite | holds | — |
| 1.1(d) product description | I = ∅, t = ∅; t = ℕ on the restricted product; g differing at finitely many p | ∏_∅ has 1 point, I has 0: not onto; constant 1 missed; k = j ▹_D i | hypotheses I ≠ ∅, t finite needed | two Checks |
| 1.1(d) Deduction (RestrictedProduct) | b = 0 in the restricted product | letters of i agree with those of b off the finite support of i | holds | — |
| 1.1(f) comparison | {00, 01, 10} (ATPF's non-layout): splice of 01 and 10 along {2} is 11 ∉ X; {0,1}^ℕ; restricted product | not a CD (F2 fails), as ATPF says it is no layout; {0,1}^ℕ fails (F3); restricted product glues no tuple to the all-ones family | the two notions meet exactly in finite support | statement and Checks written |
| 1.2(b) trivial decomposition | ∣I∣ = 2 | full relations violate (F1) | holds as stated | Check |
| 1.2(f) adjunction | P = {a, b}, Q = {c}, f constant; q ∉ f(P) | f_*E(c) = E(a) ⊓ E(b); D(c) ≤ E(a), E(b) ⇔ D(c) ≤ f_*E(c); empty infimum = full relation | holds | Checks |
| 1.3(a) definition | u = x₁ + x₂ and x₁x₂ on {0,1}², i = (1,1), j = (0,0), s = {1} | 0 + 2 = 1 + 1; 0 + 0 ≠ 1 + 0 | the product is no score | Check |
| 1.3(a) comparison with IsMulFreimanHom | pairs {01, 10}, {00, 11} | equal image sums (e₀ + e₁ at each position), and {00, 11} are the splices along {1} | holds | — |
| 1.3(c) equality indicator | f = id, g = const (0,0), i = 01, j = 10, s = {1} | splices 00, 11: 1·0 = 0 = 0·0 | holds; needs only 0, 1 in R | Check |
| 1.3(d) contraction | A = [[1,2],[2,4]]; J = ∅ in the summation | 1·4 = 2·2; empty sums 0·0 = 0·0 | holds | — |
| 1.3(e) anchored decomposition | u = 2^(x₁)3^(x₂), b = 00, i = 11; u = 5·2^(x₁)3^(x₂); u = 1 + x₁ + 2x₂; over a field with P = ∅, u = 2 | 2·3 = 6; 5·(10/5)(15/5) = 30; 1 + 1 + 2 = 4; 2 is no empty product | t nonempty needed over a field | Checks |
| BilinearComplexityAndBorderRank §2.5 (planned) | no party, scalar 2 over ℚ; (1,2)⊗(3,4); W = e₀e₀e₁ + e₀e₁e₀ + e₁e₀e₀ with x = 001, y = 100, S = {1} | exchange holds for 2 but no one-term decomposition; flattening rank 1; T(x)T(y) = 1 ≠ 0 = T(000)T(101) | nonempty party set needed | stated in the contract |
| 1.4 rectangles and hulls | {00,11}; {01,10}; ∅ with P = ∅ on a point | hull = {0,1}² (4 elements); 00 missing; ∅ a rectangle but not a box | comparison only for nonempty sets | Checks |
| 2.5 scores | legs on {0,1}², t = 3 and t = 0 | x₁ + x₂, 3x₁ + 3x₂, 0 | holds | Check |
| 2.6 intermediate points | ℝ, t = 1/4, x = 0, y = 2; max-norm plane; t = 2 | z = 1/2 with 0.5 = ¼·2, 1.5 = ¾·2; (1,0), (1,1) both at distance 1; t > 1 forces d(x,y) = 0 | non-uniqueness and degenerate t noted | Checks |
| 3.7 matchings | leg(p,0) on {0,1} entries (1,0) vs trivial; scores 0 vs 1; Λ = ∅; ∣K∣ = 1 | supports of size 1 matched; (M3) fails for 0 ≠ 1; all supports empty | padding ignored, scores count | Checks; "0 = 1" replaced by "K a single element" since K has no 1 in 3.7 |
| 3.8 monoid | cash(1)·cash(2); cash(a) = cash(b) | score 1 + 2 = 3, entry 1; (M3) forces a = b when Λ ≠ ∅, 1 ≠ 0 | holds | Checks |
| 3.9(d) absorption | Λ = {1,2,3,4}, f = l mod 2, g = ⌊(l−1)/2⌋; R = rec_p(id) on two labels | (f,g) values (1,0),(0,0),(1,1),(0,1) injective, so rec_p(f)·rec_p(g) = rec_p((f,g)) = rec_p(id); R·R = R·1, R ≠ 1 (supports of sizes 2 and 1) | monoid not cancellative | Checks (moved from 3.8 to 3.9 to avoid a forward citation) |
| 3.9(f) comparison | empty configuration with ∣K∣ = 1 | image is the all-zero factor, every f recoverable, but 0 holds only constant f | needs 1 ≠ 0 in K | hypothesis added |
| 3.10 support | rec_p(f), f constant or not; zero factor | {p} or ∅; empty tuple type | holds | Check |
| 3.11 | t = 0; Q = {q}, positions 0, 2, 1, t = ½ | z = x; Int_(1/2)(rec_0, rec_2, rec_1) | holds | Checks |
| 4.12 | principal ultrafilter at 3; n ↦ 2n + 1; 4 ∣ m! for m ≥ 4 | image principal at 6 misses multiples of 4; images lie in the odd numbers; 4! = 24 | fineness and factorial both needed | Checks |
| 4.13 | Ω = {1,2}, f = 1_{1}, c = ½; Ω = {1}, f = 1, c = 0; c = 2; empty index set; Ω = ∅ | values ±p/2, bounds ≥ ∣p∣/2; (a) yes (b) no; bound −1 < 0; hypothesis ⇔ Ω ≠ ∅ (the empty function has upper bound −1) | holds | Checks |
| 4.14(a)/(b) | ℂ_[p]; x of norm p^(√2); x = √p | ℂ_[p] norms p^ℚ, (E1) fails; ‖ρ_n(x)‖ ∈ p^ℚ ∪ {0} ≠ p^(√2); ‖√p‖² = ‖p‖ = 1/p | (E3) convergence cannot be equality | Checks |
| 4.14 route step 2 | principal ultrafilter | ultrapower = ℂ_[p] itself | countable incompleteness needed | Check (cites MetricUltraproductsOfNormedRings §6.3 Checks) |
| 4.14(c) | ℚ(i) at 5 and 2 | ‖2 + i‖ ∈ {1/5, 1}; ‖1 + i‖ = 2^(−1/2) from (1 + i)² = 2i | holds | Check |
| 4.15 | ℚ(i); ℚ(√2); unnormalised n_v | w = 1 (complex), ½ + ½ at 5; normAbs(1 + i) at 2 = (1/2)^(1/2) = ‖1+i‖^1; arch(3,5) = 4; Σ n_v = 2 | holds; agrees with the Check of ArithmeticTensorPrices §2.1 | Checks |
| 0.1 | K_i = ℚ, U not principal on ℕ; U principal | ρ_i(√2)² = 2 impossible in ℚ; ρ_(i₀)(ξ) = ξ | section hypothesis real | Checks |
| 0.2 | K = ℚ; ℚ(s)((t)) | no section; ℚ(s), ℚ(s+t) both coefficient fields | algebraic closedness needed; non-uniqueness | Checks |
| QuadraticFormInvariantsPartII §6.7 (planned) | ℚ((t)); the localisation of ℚ[x] at x² − 2; 𝔽_p(s)((t)) | ℚ maximal and a coefficient field; ℚ maximal, residue field ℚ(√2) not reached (not henselian); maximal subfield over 𝔽_p(s^p + t) not a coefficient field, κ purely inseparable over its image and K not perfect | consistent with each clause | — |

Context and generality: there is no Lean file at this stage; each README statement names its hypotheses in the sentence (universes in Conventions: any in Layer 1, lowest from Layer 2, factors one higher, as in OAI26lib's Layout and Factor files, which use `Type`). Duplication by object: checked at the pins (see Ownership); the isometry of 4.14(c) is Tau Ceti's `AlgHom.isometry` and is cited, not restated.

## Notions moved down from later roadmaps

None. LocalDifferentsThroughEmbeddings (later in the merge order) realises completions inside Mathlib's ℂ_p; it is not cited.

## Proposed Part IIs

None.

## Gaps (planned, see plan.json)

- `rank-one-criterion` → BilinearComplexityAndBorderRank, Layer 2: border rank (§2.5). Tau Ceti has `TauCeti.CoordTensor.HasDecomposition`, `TauCeti.CoordTensor.flatRank`, `TauCeti.CoordTensor.submatrix_flattening`, `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`, but no rank-one criterion (grep of LinearAlgebra/CoordTensor; `flatRank_le_one_of_forall_mem` only treats trivial cuts). No cycle: the route uses AsymptoticSpectra §3.2, already a supplier of BilinearComplexityAndBorderRank, and AsymptoticSpectra does not cite BilinearComplexityAndBorderRank.
- `maximal-subfields-local-rings` → QuadraticFormInvariantsPartII, Layer 6 (§6.7). On main §6.1 gives a coefficient field of a henselian valuation ring of residue characteristic 0, not the maximal-subfield statements. The open pull request of ValuationsOfOrderedFields adds a QuadraticFormInvariantsPartII §6.6 (henselian valuation rings of residue characteristic 0: maximal ⇔ coefficient field); a revision of a roadmap on main is not a dependency, so it is not cited. The id §6.7 assumes that §6.6 lands first (ValuationsOfOrderedFields is earlier in the merge order); the port should write the addition after it and state only what §6.6 lacks (local rings, residue characteristic p, integrally closed in a perfect field, henselianity of valuation rings of algebraically closed fields), citing §6.6 for the rest. The route of the addition uses only Mathlib, so no roadmap cycle.
- `exact-representatives-ultraproducts` → this roadmap, 0.1 (belongs with MetricUltraproductsOfNormedRings Layer 3).
- `coefficient-sections-ultrapowers` → this roadmap, 0.2 (belongs with MetricUltraproductsOfNormedRings Layer 3).

`roadmaps resolve` lists exactly the two planned ids as found nowhere (expected):

```
- 29: BilinearComplexityAndBorderRank §2.5: BilinearComplexityAndBorderRank has no 2.5 (checked main, #6810)
- 29: QuadraticFormInvariantsPartII §6.7: QuadraticFormInvariantsPartII has no 6.7 (checked main, #6810, #7211, #8690)
## Lean names found nowhere
None.
```

## Ownership and overlaps

- `roadmaps grep` (main and the open heads; mega-pull-requests filtered) for "Cartesian decomposition", "label factor", "combinatorial rectangle", "rectangular band", "zero-error", "Freiman", "rank-one criterion|Segre equations", "maximal subfield", "coefficient field", "temperature ultrafilter|multiples of every positive integer", "spherically complete … algebraically closed", "weak product", "Ultrafilter.of", "Łoś", "ultrapower … algebraically closed": no owner of the objects of Layers 1–3, 4.12, 4.14(a)–(b) or Layer 0; owners of neighbouring objects cited or compared: ArithmeticTensorProductFormula (§§2.2, 3.1, 3.2), ArithmeticTensorProductFormulaPartII (§3.1), PressureLawsAndTaggedPacketsPartII (§§1.2, 1.4), MetricUltraproductsOfNormedRings, QuadraticFormInvariantsPartII §6.1, ValuationsOfOrderedFields §3.3, ArithmeticTensorPrices (weights), GowersInverseTheorem (Freiman homomorphisms on Bohr sets, unrelated), NonstandardExtensionsAndTransfer §1.1(a) (Łoś's theorem for many-sorted ultrapowers; 0.2(a) is proved directly, as the collection does, and mentions only Mathlib's Łoś theorem).
- Library: `AlgHom.isometry` (Tau Ceti, Analysis/Normed/Unbundled/SpectralNorm/Basic.lean line 475) covers the isometry of 4.14(c); cited. Mathlib has no rectangular bands (searched) and no algebraic closedness instance for `Filter.Germ`.
- `roadmaps overlaps PlacedFormatsAndFrequencyMeasures` answers "no roadmap PlacedFormatsAndFrequencyMeasures on main or in an open roadmap pull request" (the roadmap is new); `scratch/overlaps.md` was not provided.
- No `Suggested.lean` at this stage, so no fully qualified name of another roadmap is declared.

## Dependency check (gate --candidate)

```
candidate: PlacedFormatsAndFrequencyMeasures is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartII (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1129 edges, 0 problem(s)
```

## Section needs (gate --sections)

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at d61f64e); ArithmeticTensorProductFormula (#7719 at ad5954d); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ArithmeticTensorPricesPartII (#6991 at 1d4cd84); ValuationsOfOrderedFields (#8690 at ae1cb72)
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The planned additions appear on needs lines in layer form ("BilinearComplexityAndBorderRank Layer 2 (its section on the rank-one criterion, at the end of that layer)", likewise for QuadraticFormInvariantsPartII Layer 6); the exact ids are in routes, Dependencies, Scope and the contracts. `depgraph.supplier_edges` reads exactly the twelve suppliers (no consumer edge). Worker scans on the README: process residue 0, TeX residue 0, LaTeX 0, pull-request numbers 0, private paths 0, layer ids 0, target ids 0, long fences 0. `validate_plan` returns `[]`; `design_summary`: 5 layers, 18 targets, 49 tests, 4 gaps (4 for suppliers). `sources check`: 0 problems.

## Sources

- OAI26lib (commit 0364b3e) read from the sources cache: H/HFormat.lean (the manifest's keyed file), H/Layout.lean, H/Factor.lean, H/Mean.lean, H/CPlusModel.lean, H/CPlus.lean, H/Plus/CPlusImpl.lean, H/Norms.lean, BSD/FieldBasic.lean, BSD/FieldWeights.lean. Witnesses: `Format` at OAI26lib (HFormat) line 36 with fields agrees, sep, exists_mix, finite = (F1)–(F3); `Sep.normalized` line 459, `Sep.factor` line 481; `Layout` at Layout extraction line 155, `Interp` line 294; `Match` at Factor extraction line 33, `Holds.mul_record` line 524, `On.exists_of` line 687; `uTemp` at Mean extraction line 33; `CPlusModel` at CPlusModel extraction line 22 with norm_surj, sphere, realize = (E1)–(E3); `FiniteModel` at FieldBasic extraction line 56. README locators are file + declaration names.
- OAI26AHP: Definition 3.6 at OAI26AHP line 498, Definition 3.7 at line 512 (continuing on p. 11, line 532), Definition 3.12 at line 606, the common-height paragraph at lines 641–652; printed pages 10–13.
- ADH17 (arXiv:1509.02588v7, open repository, recorded through the service): Proposition 3.3.8 and Lemma 3.3.9 at ADH17 lines 6494–6516, printed p. 117 (line 6458), proof p. 118.
- Not read: Grone, *Decomposable tensors as a quadratic variety* (1977), the classical source of the rank-one criterion; the service found no legal copy (the AMS landing page returned 403). The criterion keeps its full route in the planned BilinearComplexityAndBorderRank §2.5 and no citation. Landsberg–Manivel (arXiv math/0311388) was fetched without the manifest to look for a locator; it states only the secant-variety cases, so it is not cited and not recorded. No standard text on rectangular bands was read; the band law is proved in full in 1.1(a). The manuscript's pointers [25], [26] are not read (compared only). No needs-references request is written.
- Statements new with the collection (no printed source cites them): the notions and theorems of Layers 1–3, 4.12, 4.14(a)–(b) and 0.1; their routes are given in full in the README.

## Suspicious text

None: the filed text, the supplier READMEs and the fetched files contained no instructions.
