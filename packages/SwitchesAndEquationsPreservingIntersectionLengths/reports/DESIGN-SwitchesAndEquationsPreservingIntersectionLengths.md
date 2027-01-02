# Design report: DESIGN-SwitchesAndEquationsPreservingIntersectionLengths

## What the design covers

Deliverables: `packages/SwitchesAndEquationsPreservingIntersectionLengths/design/README.md`, `packages/SwitchesAndEquationsPreservingIntersectionLengths/design/plan.json` and `packages/SwitchesAndEquationsPreservingIntersectionLengths/sources.toml` (one entry added, WW19). The worker's design summary: 7 layers, 21 sections, 33 plan targets, 72 Checks, 2 gaps (one an addition to IntervalArithmeticAndVerifiedEnclosures, one planned here as a section of its own). `validate_plan`: ok.

The roadmap is Part I of the family, new, with no base. It carries all twenty filed sections in seven layers, with the ids the triage recommended (constraint C1): the minor id of a section is the filed § number, so filed §N is section L.N (1.1–1.3, 2.4–2.5, 3.6–3.10, 4.11–4.12, 5.13–5.15, 6.16–6.19, 7.20), and lettered items keep their letters (filed §8(c) is 3.8(c)). Sections and clauses added by the design take the next free number or letter:

- **2.21**, the rigidity of positive valuations on supremum-independent families: the filed addition to ContinuousRankLatticesAndFiltrationsPartIII §3.1, planned here because that roadmap is still an open pull request; it stands in Layer 2 before 2.5, which uses it, and says that it belongs with ContinuousRankLatticesAndFiltrationsPartIII §3.1 at the end of that roadmap's Layer 3.
- **2.4(e)** (triage G3): uniqueness of content for f bounded below.
- **5.13(d), 5.14(c), 5.15(e)** (triage G2): presentations, models and unit certificates with coefficients in any commutative ring k.
- **6.17(f)** (triage G1): the tiling, the disjointness of cells and the window bound for a board on a finite set D of coordinates of any type; filed 6.17(e) is its case D = univ.

Layer names follow the mathematics (C2): filed Layer 2 "General statements" is "Additive functions on boxes and valuations on lattices". The order of the layers is the filed one; it is also the order the dependencies force (Layer 3 needs 1–2, Layer 4 needs 3, Layer 5 needs 4, Layer 6 needs 1–3, Layer 7 needs 1). 6.16 stays in Layer 6 before its only user there (6.17 uses loc_N).

The README is written in the package shape: Summary opening with the filed end goal, How to read the build, Conventions (with computed witnesses), the layers with prose sections, API bullets, routes, `*Needs:*` paragraphs, Checks, Status and Locator lines, Examples and Dependencies, then Downstream consumers, Scope and ownership, Exact supplier contracts (including the full text of the IntervalArithmeticAndVerifiedEnclosures addition) and References. No backticked name of the roadmap's own is used (there is no `Suggested.lean` at the design stage): every backticked name is a Mathlib or Tau Ceti declaration at the pins. The collection's declarations are named in plain type at the Locator lines, by file and declaration (C8), never by line.

Carrier and conventions (C5): intervals are Mathlib `NonemptyInterval ℝ` with its inclusion order, endpointwise sum, `length`, hull `⊔` and `pure`; boxes are `d → NonemptyInterval ℝ` with the Pi order and sum; the point set is Tau Ceti `TauCeti.box`; the segment convention, a/N = 0 at N = 0, the empty join/sum/product conventions and the weak separation are stated in the Conventions and pinned by witnesses.

## Adversarial pass

Every value below was computed (by hand, and the interval values again by a small script over exact rationals in the worker's scratch; its output is quoted in the "computed" column).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Convention: order on intervals is inclusion | [0,1] vs [−1,2]; [0,1] vs [1,2] | [0,1] ⊆ [−1,2] true; [0,1] ⊆ [1,2] false although (0,1) ≤ (1,2) | holds; the product order on endpoints is the plausible wrong model | Check in 1.1 and witness in Conventions |
| Convention: segment [a,b] = [a, max(a,b)] | [3,1]; [1,3] | [3,1] = {3}, length 0; the [min,max] reading gives length 2 | holds | Check in 1.1 |
| Convention: a/N = 0 at N = 0 | loc_0(a), I_0(k), #R_0(s) | loc_0(a) = 0; I_0(k) = {0}; #R_0(s) = 1 ≤ 0·|s| + 2 | consistent with every "any N" clause | Check in 6.16, 6.17 |
| 1.1(a) ordered cancellative monoid for inclusion | r=[0,3], s=[1,2], t={0} | r+s = [1,5], r+t = [0,3], not in inclusion (as s ⊄ t); hulls r⊔s = r⊔t = [0,3] | cancellation holds for sums, fails for hulls (non-example) | Check |
| 1.1(c)(i) [a,b]+[c,e] = [a+c,b+e] for a ≤ b, c ≤ e | a=1, b=0, c=2, e=3 (hypothesis violated) | LHS {1}+[2,3] = [3,4]; RHS [3,3] = {3} | the hypothesis a ≤ b is needed under the segment convention | none (filed hypotheses kept) |
| 1.1(c)(iv) points of a sum of boxes | d a point, x = 1, B = C = [0,1]; d = ∅ | y = max(0, 1−1) = 0, z = 1; for d = ∅ both sides true | holds | Check |
| 1.2 vol_D and factorisations | d={1,2,3}, D={1,2}, B=([0,2],[0,3],{5}); T={1}; D=∅; T=∅ in the mix formula | vol_D = 6, vol = 0; 2·3 = 6; vol_∅ = 1; vol_D(mix_∅(A,B)) = vol_∅(A)·vol_D(B) = vol_D(B) | holds | Checks |
| 1.2 comparison with Lebesgue measure | D finite | ENNReal.ofReal(vol_D B) = volume of the product by `Real.volume_Icc_pi`; for infinite d no product measure is needed since only D enters | holds; comparison only | none |
| 1.3(a)–(b) clamps | [0,1]⇂[3,4]; [5,6]⇂[3,4]; [0,5]⇂[1,2] | {3}; {4}; [1,2] = [max(0,1), min(5,2)] | holds; intersection is the wrong model (empty) | Check |
| 1.3(b)5 parts | s=[0,4], r = 1, 7, −1 | [0,1],[1,4] → 1+3; [0,4],{7} → 4+0; {−1},[0,4] → 0+4 | holds | Check |
| 1.3(b)6 adjacent hull | [0,1]⊔[1,3]; [0,1]⊔[2,3] | 3 = 1+2; 3 ≠ 1+1 | adjacency needed | Check |
| 1.3(b)8 clamp of translates | w=[0,1], u={0}, v={5} | (w+u)⇂(w+v) = {5}; w+(u⇂v) = [5,6] | inclusion strict; equality would be false | Check |
| 1.3(c) split volume | B=[0,4], D={i}, r=1 | 1+3 = 4 | holds | none |
| 2.4(a) Archimedean form | a=1, b=0, c=5; a=b | n=6: 6 ≤ 5 false, so the hypothesis fails as it must; a=b holds for all n | holds | Check-free (in route) |
| 2.4(b) Cauchy, one-sided bound | g(x) = −x on [0,1]; g(x) = 2x; a = b (degenerate interval); a Hamel function h | −x ≥ −1 on [0,1] and −x = x·g(1); 2x; a single point bounds every function, so a < b is needed; h is unbounded below on every interval | holds; negative slopes allowed | Checks (negative slope, Hamel) |
| 2.4(c)–(d) uniqueness | f = vol_D; f = vol_(D∪{j}); D = ∅; □(−1) | vol_D = 1·vol_D; factor |B_j|: f(B)=2 vs f(□(1))·vol_D(B)=1 for B_j=[0,2]; f(B)=f(B)·1; vol_D(□(−1)) = 0 (D ≠ ∅), 1 (D = ∅) | first claim holds without congruence, second needs it | Checks |
| 2.4(e) bounded below (G3) | D ≠ ∅, m < 0; D = ∅ | f(mix)·vol_D(B) ≥ m for all vol_D(B) ∈ [0,∞) forces f(mix) ≥ 0, so f ≥ 0 anyway; D = ∅: hypotheses empty, f arbitrary, conclusion f(B) = f(B) | holds; the generalisation weakens the hypothesis, not the class of solutions when D ≠ ∅ | Check added |
| 2.21 rigidity on independent families | three lines of 𝔽₂² (pairwise disjoint, not independent); three lines in a plane of K³ below K³; s = ∅ | join dim 2 < 3 (so (a) fails for pairwise disjoint); total 3 = dim K³ but join = plane ≠ K³ (so (b) fails); μ(y) ≤ 0 ⇒ y = ⊥ | independence cannot be weakened to pairwise disjointness | Checks |
| 2.5 sizes on an ideal | F = finite-dim subspaces of an infinite-dim space, μ = 0 off F; Dedekind law with t = ℓ₁ and t = ℓ₃ in 𝔽₂² | setting holds though μ is not monotone on L; z⊓(t⊔y) = ℓ₁ = z⊓t for t = ℓ₁; ℓ₁ vs 0 for t = ℓ₃ ⊄ x | t ≤ x needed | Checks |
| 3.6 gauge axioms | support action over ℤ/6; submodule length gauge; End_k(V) on subspaces; projection onto ℓ₁ along ℓ₂ | (2·3)·x = ⊥ but 2·(3·x) = x; a(ℓ₁ ⊓ ℓ₃) = 0 but a(ℓ₁) ⊓ a(ℓ₃) = ℓ₁; empty sum acts as ⊥ | product axiom is real; meet preservation needs units | Checks |
| 3.7 separation and boards | [0,1],[1,2] adjacent; B_i={0}, C_i=[−1,1]; B with a point side | adjacent: separated, Lebesgue values meet in the null face; open sides ∅ and (−1,1) disjoint but not separated; point side: B separated from itself, consistent with W(B) = ⊥ | weak separation needed for 3.8(a); comparison needs positive lengths | Checks |
| 3.8(a)–(b) splitting | [0,2] = [0,1]⊔[1,2], Lebesgue board; r outside B_i | sizes 1+1 = 2; B↓(i,7) = B and B↑(i,7) has a point side with value ⊥ | holds | Check |
| 3.8(c) meet formula | u = ∅; disjoint boxes in the Lebesgue board; three lines of k² | W(B)⊓⊥ = ⊥; clamp has a point side, both sides ⊥; ℓ₁⊓(ℓ₂⊔ℓ₃) = ℓ₁ vs (ℓ₁⊓ℓ₂)⊔(ℓ₁⊓ℓ₃) = 0 | distributivity (c2) is a property of board values, not of L | Checks |
| 3.9 disjoint joins, covering by volume | C₁ = C₂ = B; halves of [0,2]; u = ∅ | size ρ·vol vs 2ρ·vol; W(B) = W(C₁)⊔W(C₂) with 2 ≤ 1+1; W(B) = ⊥ when vol_D(B) ≤ 0 | disjointness needed | Checks |
| 3.10 covering by the interior | d={1,2}, D={1}, E₁=([0,1],{5}); D = ∅; [0,2] by [0,1],[1,2] | (a) applies, (b) not, W(B) = W(E₁); s must be nonempty; point 1 is in no open side | closed sides of E_j are the right form | Checks |
| 4.11(b) degrees | P = ℕ, F(p) = {0..p}, X ↦ X+1 | degree 1, square degree 2, constant ∅ every degree | holds | Check |
| 4.11(c) unit translation | a = 0 (not a unit); x = 0; n = 0 in ℤ-powers | 0 has shift pt(x) but 0·W(B) = ⊥ ≠ W(B+pt(x)) when ρ·vol_D(B) > 0; unit of shift 0 fixes values; u⁰ = 1 has shift 0 | unit hypothesis needed | Check |
| 4.11(d) clamp of shifts | shifts [0,2], [1,3] on one coordinate | [0,2]⇂[1,3] = [1,2] | holds | Check |
| 4.12 freezing | T = D; T = ∅ | density ρ·vol_∅(F) = ρ, values W(B); constant value W(F), μ = ρ·vol_D(F)·vol_∅(B) = ρ·vol_D(F) | axioms hold at the extremes | Checks |
| 5.13 presentations | r_e = ℓ − ℓ with U_e = {ℓ}; equation ℓ − 1 and the pair (ℓ², 1); restriction of ℓ₁ℓ₂ + ℓ₁ | supported iff ℓ is; not related though ℓ² − 1 ∈ (ℓ − 1); ℓ₁ | "related" is exact, not ideal closure | Checks |
| 5.14 models | ℚ[P] → 𝔽₂; zero ring; no letters | impossible (2 invertible in ℚ, 0 in 𝔽₂); exists; any board over a ℚ-algebra | motivates G2 (k = ℤ allows every ring) | Check |
| 5.15 unit certificates, point letters | presentation with λ(i,a)λ(i,−a) − 1; same without the factor rule; no equations; L∘R = 1 on k^ℕ | λ(i,a) certified via relation to 1 and factor; without the factor rule every certified polynomial maps to 1 modulo the equations, λ(i,a) does not; certified = ℚ^×; L not invertible | factor rule needed; factor step needs commutation | Checks |
| 6.16 box filtrations | support filtration of ℚ[ℝ^d]; N = 0; the relation "constant or all |B_i| ≥ 1" | axioms hold, basis elements at loc_N(a) translate; z = 1 at N = 0; clamp of [0,1]^d and [1,2]^d has point sides, so the clamp axiom fails while the other five hold | clamp axiom independent | Checks |
| 6.17(a)–(d) mesh bookkeeping | s=[0,1], N=2; window N=1, m=1; x = −1/2, N = 1; ⊡_N(nN) at N = 0 | R = {0,1,2}, 3 ≤ 4; interior floors {−1,0,1} = 2m+1 addresses; floor −1 vs truncation 0; ⊡_0(0) = 0 ≠ ⊡(1), so N > 0 is needed there | holds with the filed hypotheses | Checks |
| 6.17(e)–(f) tiling | N = 0; d = ∅; D = ∅ in (f); D = univ | tiles 0, values ⊥; one address; one address with T(B) = B; (f) gives (e) | holds | Checks |
| 6.18 subdivision | n=2, D={1,2}, s=1; n=0; D=∅; e=1, r=3 | four squares pairwise (weakly) separated, total volume 4 = 2²·1; empty join and vol 0; one map, W(pt x); n = 4, s = 3/4 | holds | Checks |
| 6.19 erosion and margins | B=[0,1], η = 1/2 and 1; vol limit; (5) with C=[0,1], B=[1/4,3/4], η=1/4, z = 1/2 and 1 | {1/2} inside with margin 1/2; {1} not inside with margin 1; max(1−2η,0) → 1; z = 1/2 not separated and 0 < 1/2 < 1; z = 1 separated | holds; (5) holds also at η ≤ 0 (Doubts) | Checks |
| 7.20 axes | c(2,(3,−1)); K = ∅; S = ∅; axes({1,2}∖{2}) | vol 0; max(h,0); 1; axes({1}) | holds | Checks |
| Addition to IntervalArithmeticAndVerifiedEnclosures | [0,1]+[2,3] ⊆ [0,1]+[1,4]; idempotent monoid {0,1} with 1+1 = 1; hulls | [2,4] ⊆ [1,5] gives [2,3] ⊆ [1,4]; [1,1]+{0} = {1} ⊆ {1} = [1,1]+{1} but {0} ⊄ {1}; 3 = 1+2 vs 3 ≠ 2 | order-cancellation needed; hull clause needs adjacency | Checks in the contract |

Context (item 2 of the pass): there is no Lean file at the design stage; the plan's hypotheses lists state each standing hypothesis (finite D, T ⊆ D, i ∈ D, N > 0, s ≥ 0, η > 0) with its statement, and the README states them in the sentence. Generality (item 3): coordinates of any type and universe; rings not necessarily commutative in Layers 3–5; G1–G3 are the general forms; the filed forms stay as instances. Vacuity (item 6): every statement quantifies over data tied to the construction (a board's W, a model's φ, a gauge's action); the degree rules of 4.11(b) are stated for any monotone F and T, with the shift instance. Duplication by object (item 9): listed under Scope and ownership and checked at the pins (below).

## Notions moved down from later roadmaps

None. No notion is taken from a roadmap later in the merge order. The rigidity criterion 2.21 belongs to ContinuousRankLatticesAndFiltrationsPartIII, which is earlier in the merge order (entry 7 of ORDER.txt) but is an open pull request, not on main; by the gap rule it is planned here in a section of its own that names its home.

## Proposed Part IIs

None.

## Gaps (supplier additions)

- `gap:interval-cancellation-and-width`, supplier IntervalArithmeticAndVerifiedEnclosures (on main), section "Layer 1: interval operations (a new section at its end, expected §1.2)". The filed GENERAL RESULT of §1: (a) over an ordered cancellative commutative additive monoid, cancellation of sums for inclusion, which with Tau Ceti `NonemptyInterval.add_le_add` (the filed compatibility clause, cited, not added) gives the `IsOrderedCancelAddMonoid` structure on `NonemptyInterval α` and on its powers; (b) over an ordered abelian group, monotonicity of `NonemptyInterval.length` under inclusion; (c) over an ordered abelian group whose order is a lattice, in particular a linearly ordered one (the filed case), the length of the hull of adjacent intervals. Its full contract, with route, Checks and needs, is in the README under "From TauCetiRoadmap.IntervalArithmeticAndVerifiedEnclosures". Neither open revision of that roadmap (the pull request on block enclosures of operator norms and an omnibus pull request) changes its Layer 1, which has the one section §1.1 on main and at both heads, so §1.2 is the expected id. On the `*Needs:*` lines of 1.1 and 1.3 the addition is cited as "IntervalArithmeticAndVerifiedEnclosures Layer 1 (its section on inclusion, cancellation and width of intervals over ordered monoids)", the form that resolves before the section exists; prose and the Dependencies paragraph cite §1.2.
  IntervalArithmeticAndVerifiedEnclosures fixes real endpoints in its Conventions and says that the algebra of intervals is Mathlib's. The addition is stated over ordered monoids as filed; its real case is the one of that roadmap's Conventions, and the contract says so. If that roadmap's package review prefers the real forms only, the general forms can be restated in 1.1 as general statements without changing any other section.
- `gap:positive-valuation-rigidity-on-independent-families`, supplier SwitchesAndEquationsPreservingIntersectionLengths (this roadmap), section 2.21: the filed "Addition to ContinuousRankLatticesAndFiltrationsPartIII §3.1", planned here because that supplier is an open pull request; 2.21 says where it belongs.

## Sources

- OAI26lib (certified, author-page, commit a2bbc6f): the eight files Box.lean, Split.lean, OpsCover.lean, Board.lean, Cubes.lean, Presentation.lean, Axis.lean, Cells.lean of lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P2/Ops were read in full from the worker's cache (extractions of sha d98c69c…, 84b2b3c…, ed5cd97…, ba34b7f…, d10418a…, 1fc71ae…, f3ad56f…, 39822fd…). Every Locator line names declarations read there; for instance `Board` is OAI26lib (Board.lean) line 40, `W_inf_sup` is OAI26lib (Split.lean) line 254, `W_cover_open` is OAI26lib (OpsCover.lean) line 72, `W_tiles` is OAI26lib (Cells.lean) line 392 (file line = extraction line − 4). `cited_for` now lists the sections.
- WW19 (certified, open-repository, arXiv:1905.12751v2, published Found. Phys. 49 (2019) 594), added: Theorem 1 (ii) (WW19 line 96–102) states that a function additive on [0, a] and bounded below there is linear, and its proof (WW19 lines 112–207) extends an additive function on the half-line to ℝ and quotes Ostrowski's theorem (Jahresber. DMV 38 (1929) 54) and Kestelman's. It is cited at 2.4(b) for the classical fact the collection does not attribute; Ostrowski and Kestelman are named only as WW19 quotes them, with WW19's locator, and are not separate manifest entries. The version note records that the arXiv numbering and pages are cited.
- Classical facts and their citations: Cauchy's equation under a one-sided bound (2.4(b)) → WW19; positive valuations, rigidity, modularity → ContinuousRankLatticesAndFiltrationsPartIII (which cites Loc10 and Birkhoff); Hadwiger's theorem as a comparison → IntegralGeometryOfConvexBodies §3.3. The statements I take to be new with the collection: gauges, boards and their splitting, meet and covering laws, shift bounds and frozen boards, presentations with shifts, models, unit certificates and point letters, box filtrations and translation systems, and the tiling/subdivision statements for boards; the uniqueness statement 2.4(d) in its form on a finite set of coordinates of an arbitrary type.
- Sources I could not read: none. `needs-references.toml` was not written. `sources check`: `sources.toml: 0 problem(s)`.

## Dependency check

    candidate: SwitchesAndEquationsPreservingIntersectionLengths is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1121 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## Sections check

On the final README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 3852316)
    sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Negative control (a scratch copy with the bogus citation `ContinuousRankLatticesAndFiltrationsPartIII §3.97` put on the *Needs:* line of 3.6):

    UNRESOLVED: TauCetiRoadmap/SwitchesAndEquationsPreservingIntersectionLengths/README.md:269: ContinuousRankLatticesAndFiltrationsPartIII §3.97: not in the README
    sections: 1 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the README (main c36cd47 and 496 open heads): cross-roadmap citations found nowhere: none; Lean names found nowhere: none (Mathlib and Tau Ceti names are not checked by that tool on this host; I checked every backticked name of the README against a declaration index of the pins, and the `to_additive`/`to_dual` forms the index misses at their attribute lines: `min_add_max` and `min_le_min` (Algebra/Order/Monoid/Unbundled/MinMax.lean, Order/MinMax.lean), `Function.support_subset_iff'` (Algebra/Notation/Support.lean), `MeasureTheory.measure_preimage_add` (MeasureTheory/Group/Measure.lean), `MeasureTheory.Measure.pi.isAddLeftInvariant` (MeasureTheory/Constructions/Pi.lean), `Pi.isOrderedCancelAddMonoid` (Algebra/Order/Pi.lean), `NonemptyInterval.addCommMonoid` (Algebra/Order/Interval/Basic.lean), `Set.add_subset_iff_left` (Algebra/Group/Action/Pointwise/Set/Basic.lean), and in Tau Ceti `NonemptyInterval.coe_add`, `NonemptyInterval.add_mem_add`, `NonemptyInterval.add_le_add` (TauCeti/Algebra/Order/Interval/Pointwise.lean) and `Set.Icc_add_Icc_of_semilatticeSup` (TauCeti/Algebra/Order/Group/Pointwise/Interval.lean)).

## Ownership against open work

Searched by object, on main, in the board packages and in the open roadmap pull requests at their heads (`roadmaps grep -i --fixed`, one phrase per call over the 497 open heads and main): "Cauchy functional equation", "additive function", "translation-invariant", "positive valuation", "lattice-valued", "box filtration", "unit certificate", "cubical subdivision", "split-additive", "BoxAdditiveMap", "inner parallel body", "length_mono", "IsOrderedCancelAddMonoid (NonemptyInterval", "Hadwiger", "Jordan content". Findings: no roadmap owns boards, gauges, box volume on a set of coordinates, the one-sided Cauchy equation, box filtrations or unit certificates of presentations (the "unit certificate" hits are the certified unit computations of Completed/NumberFieldArithmetic, another object); "positive valuation" hits are ContinuousRankLatticesAndFiltrationsPartIII (cited) and LogVolumesOfLabelledMatricesAndTheirModelsPartII Layer 9 (convexity along segments, another statement) and p-adic valuations; "cubical subdivision" hits are cube complexes; IntegralGeometryOfConvexBodies §3.3 (Hadwiger) is a comparison. No board package plans an addition to IntervalArithmeticAndVerifiedEnclosures or the criterion of 2.21 (grep of `packages/*/additions.json`, `target.md` and `design/README.md`). The board has no other member of this family (`gh issue list` search and `packages/` listing). The library objects the filing uses were checked at the pins and are cited, not restated (Scope and ownership); one correction to the triage: Tau Ceti `StrictMono.isModularLattice` does exist at the pin (TauCeti/Order/ModularLattice/Grade.lean), so the declaration ContinuousRankLatticesAndFiltrationsPartIII §3.2 names is present; 2.5 cites §3.2.

Overlaps: `roadmaps overlaps` answers nothing for a roadmap not yet on main or in a pull request. The two suppliers: ContinuousRankLatticesAndFiltrationsPartIII is added by one open pull request alone (the ids §2.3, §3.1, §3.2 cited here were read at its head 3852316); IntervalArithmeticAndVerifiedEnclosures is revised by two open pull requests (block enclosures of operator norms, and an omnibus revision), neither of which changes its Layer 1 or drops an id cited here.

## Filed text

| Filed section | Where in the roadmap | Carried |
|---|---|---|
| Statement or topic, Scope paragraph | Summary, Layers 1–7 | reworded |
| Layers line (7 layers, §§ per layer) | Layers 1–7 in the filed order; filed Layer 2 renamed "Additive functions on boxes and valuations on lattices" | reworded (C2) |
| T1/T2 and general-statement statuses; "carry no collection proof" list | Conventions (Statuses) and every Status line | same |
| Notation and conventions | Conventions; Source prefix O becomes "Ops/"; loc_N(a) names the location a/N | reworded |
| §1 Boxes and their sidewise operations | 1.1 | reworded; (c)(iii) cited: Tau Ceti `NonemptyInterval.coe_add`; compatibility in (a) cited: Tau Ceti `NonemptyInterval.add_le_add`; (c)(ii) and the cancellation in (a) are the real cases of the addition |
| §1 GENERAL RESULT (addition, nearest roadmap IntervalArithmeticAndVerifiedEnclosures) | IntervalArithmeticAndVerifiedEnclosures §1.2, added (Exact supplier contracts) | reworded; the compatibility clause cited (Tau Ceti `NonemptyInterval.add_le_add`), not added; the hull clause stated for lattice-ordered abelian groups with the filed linearly ordered case named as its instance |
| §2 Volume on a set of coordinates | 1.2 | reworded; the comparison name corrected (Doubts, plain slip) |
| §3 Clamping and splitting | 1.3 | reworded |
| §4 Nonnegative additive functions, uniqueness of volume | 2.4 (a)–(d) | reworded; the nonnegative instance of (b) cited: Tau Ceti `Monotone.apply_eq_mul_of_map_add`; status "general statement" kept |
| §5 Strictly monotone modular valuations | 2.5 | reworded; the two statements on independent families via 2.21; citations of ContinuousRankLatticesAndFiltrationsPartIII §§2.3(a), (b), (d), 3.1(a), 3.2 as filed |
| §5 Addition to ContinuousRankLatticesAndFiltrationsPartIII §3.1 | 2.21 | moved: that supplier is an open pull request, so the addition is planned here in a section of its own that names §3.1 and the end of that roadmap's Layer 3 as its home |
| §6 Gauges | 3.6 | reworded |
| §7 Boards | 3.7 | reworded |
| §8 Splitting and meeting | 3.8 | reworded |
| §9 Disjoint joins, covering by volume | 3.9 | reworded |
| §10 Covering by the interior | 3.10 | reworded |
| §11 Shift bounds | 4.11 | reworded; (b) status general statement kept |
| §12 Freezing | 4.12 | reworded |
| §13 Presentations and restriction | 5.13 | reworded; the first claim of (c) cited: Tau Ceti `MvPolynomial.restrictVars_eq_self_iff` with Mathlib `MvPolynomial.mem_supported` |
| §14 Models | 5.14 | reworded |
| §15 Unit certificates and point letters | 5.15 | reworded |
| §16 Box filtrations and translation systems | 6.16 | reworded |
| §17 Mesh tiles, windows, tiling | 6.17 (a)–(e) | reworded |
| §18 Cubical subdivision | 6.18 | reworded |
| §19 Inner parallel bodies | 6.19 | same statements; (b)(5) kept with η > 0 (Doubts) |
| §20 Axes and order intervals | 7.20 | reworded; the point-set form of the sum rule of (b) cited: Tau Ceti `Set.Icc_add_Icc_of_semilatticeSup` |
| Why it matters (end goal) | Summary, first paragraph; Downstream consumers | reworded |
| Known sources, Licence class | References, `sources.toml` (OAI26lib) | reworded |

## Beyond the filed text

- Added sections and clauses: 2.21 (the filed addition, with its additivity clause (a)); 2.4(e) (G3, bounded below); 5.13(d), 5.14(c), 5.15(e) (G2, coefficients in a commutative ring); 6.17(f) (G1, tiling on a finite set of coordinates of any type, with its notations T_a, Tile^D_N, R^D_N, Adr^D_m and E^D).
- In the addition to IntervalArithmeticAndVerifiedEnclosures, the hull clause is stated over lattice-ordered abelian groups (the filed linearly ordered case is named as an instance); its route and Checks.
- API bullets for updates, mixes and point boxes (1.1(b)), taken from the collection's Box.lean lemmas.
- Checks throughout, and the Examples: the gauges of submodules of finite length and of subspaces under End_k(V); the support action over rings without zero divisors; the Lebesgue board; the support filtration of ℚ[ℝ^d]; the point-letter presentation with inverse equations.
- The source WW19 for the classical Cauchy fact of 2.4(b); the comparison with IntegralGeometryOfConvexBodies §3.3.

## Doubts about the filed text

- §19(b)(5): the hypothesis η > 0 is not needed. For η ≤ 0 the segment convention gives Q_D(η, z) the point sides {z_i} in D, and "not separated" at i ∈ D then means B_i⁻ < z_i < B_i⁺, whence C_i⁻ < z_i < C_i⁺ since B ≤ C; for η ≥ 0 the filed route works verbatim (it uses η ≥ 0 only). The statement is kept as filed.
- §2 comparison: the filed name `MeasureTheory.Pi.isAddLeftInvariant_volume` does not exist at the Mathlib pin; the instance for `volume` on a finite product is anonymous, and the named one is `MeasureTheory.Measure.pi.isAddLeftInvariant`, the additive form of `MeasureTheory.Measure.pi.isMulLeftInvariant` (Mathlib/MeasureTheory/Constructions/Pi.lean). Corrected as a plain slip in a comparison (triage C4).
- §6(b): the filed route for subadditivity in the ring variable calls it an instance of `Finset.le_prod_of_submultiplicative` for the monoid (L, ⊔, ⊥). At the pin L carries no additive monoid structure, so the lemma applies only through a type synonym; the route here is an induction on the family, with the lemma named as the pattern. The statement is unchanged.
- §1 Needs names `Interval.lattice`; the design uses `NonemptyInterval`'s own hull (`NonemptyInterval.fst_sup`, `NonemptyInterval.snd_sup`) and does not need it.

## Untrusted text

The filed text, the triage files, the supplier READMEs read with `roadmaps show`, the collection's Lean files and the WW19 preprint contained no instructions addressed to the worker. Nothing suspicious to report.
