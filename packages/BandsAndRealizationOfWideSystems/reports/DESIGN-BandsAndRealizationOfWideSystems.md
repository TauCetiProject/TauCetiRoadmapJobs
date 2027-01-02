# Design report: DESIGN-BandsAndRealizationOfWideSystems

Deliverables: `packages/BandsAndRealizationOfWideSystems/design/README.md`, `packages/BandsAndRealizationOfWideSystems/design/plan.json` (49 targets in 5 layers, one gap entry), `packages/BandsAndRealizationOfWideSystems/sources.toml` (the two entries of the triage, `cited_for` and the OAI26lib locator updated to the design's section ids).

## What the design covers

BandsAndRealizationOfWideSystems is Part I of the seven-part roadmap the filing names. It is a supplier roadmap: its Summary opens with the end goal the filed "Why it matters" gives (the leading term of the L-function of an abelian variety over a number field, LeadingTermsOfLFunctionsOfAbelianVarieties, stated from named inputs) and the chain to it (Parts II–VII and further roadmaps of the family). It then states, over an arbitrary preadditive category C and an arbitrary set of places V:

- **Layer 1, tolls and fees (1.1–1.2).** Coinitial–cofinal order endomorphisms of a lattice (general statement), conjugation by an order anti-isomorphism (general statement, with the reflection f° as instance), translations of an ordered abelian group (shifts), restricted products of lattice-ordered monoids and their coordinatewise actions (general statements, with fees and payment as instances), shift fees of poles.
- **Layer 2, bands and wide systems (2.3–2.6, 2.14).** Diagrams with zero reversed intervals, bands (exact interval diagrams), the five-clause form, the comparison with exact interval diagrams over a linear order (the GeneralAlgebraicKTheory addition) and recovery by extension by zero; wide data, single-coordinate increases, wide systems, split wide systems, raising and lowering, short restrictions, detection by a single long band; the induction principle on single-coordinate increases (general statement), headlines (1) monic increases, (2) the increase as common kernel, (3) joint detection, epimorphic restrictions, updates at negated depths, payment at an update, and headline (4). New section 2.14: the same theory for poles in any linearly ordered abelian group (the triage's general statement (G)), with the ℝ sections as the case Γ = ℝ.
- **Layer 3, frames (3.7, 3.13).** Frames, headline (5) (framed ⇒ band / split; split ⇒ framed), the splitting identities, the splitting lemma in the form used (with Tau Ceti's splittingOfSection), suffix retractions and prefix sections; 3.7(e) frames over Γ. 3.13 is the filed §13, kept as an index with its clause letters.
- **Layer 4, sizes and tameness (4.8–4.10).** H_h and ht_h, the weighted Hamming plus ℓ¹ metric (general statement), headline (6) (triangle inequality), small families, back-payment, tests and tameness, headline (7) (back-payment from a witness), closure, fees to tolls, headline (8) (local criterion), and the new clause 4.10(f) (infima; the tame families form a submonoid and a sublattice).
- **Layer 5, dilations (5.11).** Dilations, dilation tolls and fees, rescaling of tolls and fees.
- **Worked examples.** A monomial wide system on the projective line with V ⊆ {0, ∞}: with real poles it is a split wide system for c⁺ = #V − 2, c⁻ = −1/2; with integral poles for c⁺ = c⁻ = −1. Verified by brute force (below).

Ids follow the filed numbering (triage note): filed §k is L.k with L its layer (1.1–1.2, 2.3–2.6, 3.7, 4.8–4.10, 5.11), with the clause letters and headline numbers (1)–(8) kept; the Conventions carry the numbering table. Filed §12 (a comparison, no statement) is the section *Comparison with the manuscript* after the supplier contracts (the layout check `layout.follows_layout` accepts the README's order). Filed §13 is 3.13.

## Adversarial-pass table

Every value below was computed (by hand or by the scratch scripts `calc/p1.py` and `calc/p1int.py` of this job, pure Python over exact fractions).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1(a) tolls closed under ·, ⊔, ⊓ | f = ⌊·⌋, g = σ_(1/2); L with ⊤ (L = [0, 1]); one-point L | ⌊·⌋ image ℤ coinitial and cofinal; (⌊·⌋ ⊔ σ_(1/2))(x) ≤ y at x = min(witnesses); for L = [0,1] cofinal image must contain 1 | holds | Check: floor is a toll, not injective/surjective (no group); arctan bounded image, not a toll |
| 1.1(b) reflection laws | f = ⌊·⌋, f = σ_1, product, sup | ⌊·⌋°(1/2) = 1 = ⌈1/2⌉, ⌊1/2⌋ = 0; σ_1°(0) = −1; (f·g)°(x) = −f(g(−x)) = f°(g°(x)); (f ⊔ g)°(x) = min(−f(−x), −g(−x)); f°° = f | holds | Checks added (ceiling; wrong variant x ↦ f(−x) antitone: 0 at 0, −1 at 1/2) |
| 1.1(b) as arrowCongr then dualIso⁻¹ | signatures at the pin: arrowCongr f g sends p ↦ g∘p∘f⁻¹; dualIso : (α →o β) ≃o (αᵒᵈ →o βᵒᵈ)ᵒᵈ | composite passes through the dual order, so order-reversing | holds | none |
| 1.1(c) shifts | G = ℝ, s = 1, t = 2; G trivial | σ_3 = σ_1·σ_2 at x = 0: 3; σ_1 ≤ σ_2 and not σ_2 ≤ σ_1 | holds | none |
| 1.2(a) restricted product closed under ⊔, ⊓ | V = ∅; V infinite with σ_1 at every place | V = ∅: only the empty fee; constant σ_1: σ_1(0) = 1 ≠ 0 at infinitely many places | holds; non-example | Check: constant σ_1 is not a fee (payment of 0 would be the constant 1) |
| 1.2(b) payment laws | f = σ_(δ_v(1)+δ_w(−2)), b = δ_w(3) | pay = δ_v(1) + δ_w(1) = b + a | holds | Check added |
| 1.2(c) σ_a ≤ σ_b iff a ≤ b | a = δ_v(1), b = δ_v(2); V = ∅ | 1 ≤ 2 pointwise shift; V = ∅ both sides true | holds | none |
| 2.3(a) zero on l ≤ k | band from F^s = t^⌈s⌉K[[t]]; summand Z at one [k0, l0), l0 < k0 | k = l = m forces B[k,k) = 0 (pair (1,1), composite 1 = 0); Z at reversed interval keeps functor laws and all pairs | zero on l < k is independent of exactness | Check added |
| 2.3(b) five-clause form ⇔ KCP | i : ℚ → 0, p : 0 → 0 | four clauses hold, i not monic, not a kernel | equivalence needs the monic clause | Check added |
| 2.3(b) indexing A(i,j) = B[−j,−i) | i ≤ j ≤ k = 0 ≤ 1 ≤ 2 | A(0,1) = B[−1,0) → A(0,2) = B[−2,0) → A(1,2) = B[−2,−1): the pair of (b) at −2 ≤ −1 ≤ 0 | holds | none |
| 2.3(b) recovery by extension by zero | automorphism −1 of the objects | "unique natural isomorphism" false (−1 gives another); unique among those equal to the identity on k ≤ l | corrected wording | README says "up to the natural isomorphism that is the identity on the intervals with k ≤ l" |
| 2.3(c) monic/epic transitions | filtration band; Γ = ℤ² product order | F^k/F^l ↪ F^k′/F^l; over ℤ², k0 = (1,0), l0 = (0,1) incomparable: added Z, transition to [(0,0), l0) zero, not monic | holds over linear orders; fails without linearity | Check in 2.14 |
| 2.3 Checks dims | F^s = t^⌈s⌉K[[t]] | dim B[0,1/2) = 1, B[1/2,1) = 0, B[−1/2,3/2) = 2 | matches #(ℤ ∩ [k,l)) | Check added |
| 2.4(a) monotonicity of deg | a = δ_v(1), b = δ_v(1) + δ_w(1/2) | deg 1 ≤ 3/2 | holds (Finsupp.degree_mono needs CanonicallyOrderedAdd, not ℝ; sum_le_sum_index used) | contract notes it |
| 2.4(b) single-coordinate increase | a = δ_v(1), b = δ_v(3) at v; b′ = δ_v(3) + δ_w(1) | b = a[v ↦ 3] ✓; b′ not (differs at w) | holds | none |
| 2.4(c) composite zero via (f) | ρ_v[a; −b(v), −a(v)), l = −a(v) ≤ −a(v) | target-of-restriction factor B_v[−a(v), −a(v)) = 0 | holds | none |
| 2.4(c) V = ∅ | E(0) = K | all conditions empty | any E(0) | Check |
| 2.4(c) c⁺ ≤ c⁻ | P¹, V = {∞}, c⁺ = −1, c⁻ = −1/2 | E(a) = polynomials of degree ≤ ⌊a⌋ = 0 for a ∈ [−1, −1/2] | consistent with forced E(a) = 0 | Check added |
| 2.4(c) dead data | replace E(a), deg a < c⁺ | no law or rule mentions them | holds | Check added |
| 2.4(d) zero data split | all objects 0 | Splitting.ofIsZero; zero retraction | holds | none |
| 2.4(e) raising | c⁺ = 0, a = δ_v(1) + δ_w(−3) | raised to δ_v(3) + δ_w(−3), degree 0 | holds | Check added |
| 2.4(e) two places needed for b(v) = a(v) | V = {v} | deg b = b(v) = a(v) may be < c⁺ | hypothesis needed | 2.6 Check |
| 2.4(f) short restrictions | P¹, k = −5, l = −1, −a(v) = 0 | B[−5,−1) ≠ 0 but sections have order ≥ 0 ≥ ⌈l⌉, image 0 | holds | none |
| 2.4(g) detection by one band | P¹ {0,∞}, lower at ∞ | l = max(1/2 + a(0), −a(∞)); ⌊y − 1/2⌋ < ⌈y⌉ kills every monomial | holds | none |
| 2.5(a) induction | Q = ℝ, a = 0, b = δ_v(1) + δ_w(2), S = {v, w} | c = b[w ↦ 0] = δ_v(1) ≥ a, b = c[w ↦ 2] | holds | none |
| 2.5(b) (1) | P¹ | inclusions of monomial spans | holds | none |
| 2.5(d) (2) | P¹ {0,∞}, all a ≤ b in ((1/2)ℤ ∩ [−3,3])² with deg a ≥ 0 | 1820 pairs: common kernel = E(a) in every case; a = 0, b = δ_∞(2): dims 1, 3, 2 | holds; a = b gives y = x | Checks added |
| 2.5(e) (3) | P¹, all (a, b) with deg a ≤ −1/2, deg b ≥ c⁺ (7098 pairs for V = {0,∞}); unordered a = δ_0(−1) + δ_∞(1/4), b = 0; V = ∅ | no nonzero monomial killed; place 0 alone detects; V = ∅: E(0) nonzero survives | holds; V ≠ ∅ needed | Checks added |
| 2.5(f) epi restrictions | P¹, 1638 triples (a, v, l) for V = {0,∞} | all surjective | holds | none |
| 2.6(b) payment at update | f = σ_(δ_v(1)), a = 0, b = δ_v(1), k = 2, k′ = 1 | f_v°(2) = 1; pay = δ_v(−1) ≤ δ_v(−1) | holds | Check added |
| 2.6(c)–(d) (4) existence | P¹ {0,∞}, v = ∞, k = 5, l = 7; V = {v} | b = δ_0(7), a = δ_0(7) + δ_∞(−5), deg 2, image ⟨t⁵, t⁶⟩; one place: need k ≤ −c⁺ | holds; two places needed | Checks added |
| 2.14 (G) over Γ | Γ = ℤ, P¹ {∞} and {0,∞}, grid [−5,5] | increase 702 tests, detection 550 tests, 0 failures with c⁺ = c⁻ = −1; dim E(a) = max(deg a + 1, 0) | holds | Check added |
| worked example thresholds | real poles V = {∞}, {0}, {0,∞}; quarter-integer grid [−3,3] | increase 153/153/5850 tests, detection 184/184/4600 tests, 0 failures; failures just below c⁺: 4, 4, 60 | c⁺ = #V − 2, c⁻ = −1/2 | a first draft's sharpness example (δ_0(1/4) + δ_∞(−1/2)) turned out exact (dims 0,3,3); replaced by δ_0(−1/4) + δ_∞(−1/4) (dims 0,2,3, not exact) |
| 3.7(5) | zero data; P¹ monomial frames | complementary partial identities split | holds | none |
| 3.7(b) identities | ℚ² example with a genuine splitting | i r + s p = 1 | holds | none |
| 3.7(c) correction | i x = (x,0), p(x,y) = y, r(x,y) = x, s y = (y,y) | i r + s p: (0,1) ↦ (1,1); r s(1) = 1; g(x,y) = x − y: i g + s p = 1, g i = 1, g s = 0 | (r, s) is no splitting, (g, s) is | Check added |
| 3.7(d) zero cases | l < k | source zero, retraction 0 | holds | none |
| 4.8(a) identity ht = Σ φ_v | h(v) = 2, h(w) = −3, a = δ_v(1/2) + δ_w(−1) | H({v,w}) = 7; ht = 17/2 = φ_v(1/2) + φ_w(1) = (1/2 + 3) + (1 + 4) | holds | Check added |
| 4.8(a) metric | w_v = 0 | d(a,b) = ℓ¹ distance, still a metric; d = 0 ⇒ a = b | holds | none |
| 4.8(b) | h = 0: δ_v(1), δ_v(2) | ht 2 and 3 (not homogeneous) | holds | Check added |
| 4.8(6) | h = 0, δ_v(1) + δ_w(1); φ extended by 0 on negatives, x = 2, y = −1 | 4 = 2 + 2 (sharp); φ(1) = 2 ≤ φ(2) + φ(−1) = 3 | holds | Check added |
| 4.9 small | u = 0; u_i = i with δ_v(2^i), δ_v(exp(exp(i))) | u = 0: bounded; log(2 + |h(v)| + 2^i) linear in i; log(1 + e^(e^i)) ≥ e^i | small / small / not small | Checks added |
| 4.10(a) back-payment | f = σ_(1/2), y = −1 | n = 2, f(−2) = −3/2 ≤ −1 < −1/2 = f(−1); far(1) = 2, f°(2) = 3/2 ≥ 1 | holds | Check added |
| 4.10(a) |back| ≤ |x| + 1 | f = σ_(1/2), y = −1, witness x = −3/2 | |−2| ≤ 5/2 | holds | none |
| 4.10(b)–(c) tame | constant sinh at u_i = i; constant x³ | x_i = 2^i moderate, log(1 + sinh(2^i)) ≥ 2^i − 1 unbounded by allowances; log(1 + |x|³) ≤ 3 log(1 + |x|) | sinh not tame, x³ tame | Checks added |
| 4.10(d) closure | σ_(2^i) at u_i = i | 2^i moderate in i; not polynomially bounded | tame; polynomial-bound variant would exclude | Check added |
| 4.10(8) support hypothesis | f_i = σ_(a_i), #supp a_i = ⌈exp(exp(i))⌉, h = 0 | every toll σ_0 or σ_1 (tame); pay(0) = a_i not small | hypothesis needed | Check added |
| 4.10(f) infima | witness back_(f_i)(y_i) | (f ⊓ g)(back_f(y)) ≤ f(back_f(y)) ≤ y | holds | new clause |
| 5.11(a) | s = 1/2, a = δ_v(1) + δ_w(−3) | deg = −1 = (1/2)(−2) | holds | Check added |
| 5.11(c) rescaling order | t = σ_1, d = 2, e = 3 | t^(2,3)(1) = 1; reversed convention 9/2; reflection at 1: 1/3 = t°(2)/3 | holds | Check added |
| 5.11(c) (σ_x)^(d,d) | x = 1, d = 2, y = 5 | (2·5 + 1)/2 = 11/2 = 5 + 1/2 | holds | Check added |
| GAKT §5.15 addition | P = {0 < 1}; P = {0 < 1 < 2} in vector spaces | repeated-index pairs 0 → X → X, X → X → 0 automatically KCP; dim additivity | holds | Checks in the unit |

Context (item 2 of the pass): every statement that needs V ≠ ∅, two places, deg bounds or order hypotheses carries it in its own clause; Layers 2–3 fix "C preadditive" in the layer preamble; Layer 4 fixes h, I, u in its preamble and the universe in the Conventions. Vacuity (item 6): the headlines all mention the wide system's objects; no hypothesis contains its conclusion. Duplication (item 9): the pinned Tau Ceti has kernel–cokernel pairs (cited), the split conflation class (cited for 3.13(c)), Pardon's `TauCeti.IntervalDiagram` (a different object, subinterval maps, no exactness; cited as a non-example) and no monotone-map monoid, restricted-product lattice, interval-indexed S-diagram or growth class; Mathlib has none of the roadmap's objects (greps for `IsCofinal (Set.range`, `IsCoinitial (Set.range`, `Waldhausen`, `SConstruction`, `IntervalDiagram`, `BandData` at the pins).

## Notions moved down from later roadmaps

None. No notion is taken from a roadmap later in the merge order.

## Proposed Part IIs

None beyond the six later parts the filing itself names (BandsAndRealizationOfWideSystemsPartII–PartVII).

## Gaps and supplier additions

- **`exact-interval-diagrams-linear-order` → GeneralAlgebraicKTheory §5.15** (end of its Layer 5, after 5.14). The filed text itself names this as an addition to GeneralAlgebraicKTheory (filed §3, Needs). GeneralAlgebraicKTheory is active on main; `additions.accepted_ids` on its Layer 5 returns `['5.15']`; `roadmaps grep 'GeneralAlgebraicKTheory §5\.1[5-9]'` has no match on main or in any open pull request; the two open pull requests that carry GeneralAlgebraicKTheory (#2772, #6810) keep Layer 5 at 5.1–5.14 with §5.2 unchanged; no board plan adds to GeneralAlgebraicKTheory. The full unit (statement, API, route, Checks, Needs) is in the README under *Exact supplier contracts* and in `plan.json` `gaps[0].detail`. Needs lines cite it in the layer form "GeneralAlgebraicKTheory Layer 5 (its section on exact interval diagrams over a linearly ordered set)"; prose and contracts cite `GeneralAlgebraicKTheory §5.15`.
- **GrowthBoundsAndRankEstimatesForDepthMatrices** is a triaged board target only (verdict design, triage commit eafdb1cc5 of the board): not on main, not in an open pull request, not in the merge order. The filed text cites it for the growth classes ((G1)–(G4): its filed §1(a), §1(b)(i)–(v), §3(a)), and citations are carried as filed. On Needs and Dependencies lines it is cited in the bare form `GrowthBoundsAndRankEstimatesForDepthMatrices 1.1` and `GrowthBoundsAndRankEstimatesForDepthMatrices 1.3`, in the L.k reading its triage implies (Layer 1 holds its §§1–6); the Conventions explain the reading. A probe with the signed form gave 4 `UNRESOLVED … no roadmap has that name`; the bare form gives 0 findings. The depcheck cannot see this supplier in either form, so **the intake must place this roadmap after GrowthBoundsAndRankEstimatesForDepthMatrices** once that roadmap's design is accepted, and the citations should be re-checked (and signed) against its design's ids. No statement of it is restated here except the one-line reading of "moderate in u" in the Conventions.

## Ownership and overlap

- `roadmaps overlaps BandsAndRealizationOfWideSystems`: "No roadmap BandsAndRealizationOfWideSystems on main or in an open roadmap pull request" (a new roadmap; no second copy, no dropped ids).
- Object searches with `roadmaps grep -i --readme-only` over main and all 489 open roadmap pull requests at their heads (covering the 162 of the job's list): "wide system", "single-coordinate increase", "wide data", "weighted Hamming": no match. "interval diagram": only ImplicitAtlases §0.11 (Pardon's diagrams, realised by Tau Ceti `TauCeti.IntervalDiagram`: maps to subintervals, no exactness; a different object, named in Scope). "toll": the PressureLawsAndTaggedPackets family (checked PartXII: a real constant `toll = C + 10`), Tollefson in knot-theory roadmaps; different objects. "coinitial": Forcing, PerfectoidSpaces, RefinedTraceMethods (Mathlib's notion for density/cofinality). "kernel-cokernel pair": GrothendieckEulerForms §0.1 and GeneralAlgebraicKTheory, both citing the same Tau Ceti declaration. "S-construction": the K-theory roadmaps (GeneralAlgebraicKTheory §5.2, StableHomotopyKTheory §6.1, …), all over [n] for Waldhausen categories, none over a linear order P with kernel–cokernel pairs. "generalized inverse": matrix generalized inverses.
- So this roadmap owns its objects; the one general notion with a better home (exact interval diagrams over a linear order) goes to GeneralAlgebraicKTheory as filed.

## Sources

- Both sources were read from the worker's cache: OAI26SAC3 (paper.pdf, §40 at OAI26SAC3 line 13475 on printed p. 276; Definition 40.1 at lines 13500–13514 on p. 277; the remarks at lines 13515–13530) and OAI26lib (the eight files WideBasic, Wide/Fee, Wide/TreeWireFill, Wide/Inc, Wide/Frame, Wide/Height, Wide/FeeTame, Wide/Dilation, all at commit 0364b3e, read in full; Bound/Basic.lean read for `Poly` and `Moderate`, whose argument order — `Poly u f`: f bounded in u — matches the filed u∘r ≼ w in tameness). The eight files contain no `sorry`, `admit`, `axiom` or `native_decide`; the library was not built.
- The filed line numbers "l.12927–12974" of S3 come from a different extraction; the README cites §40, Definition 40.1 and printed pp. 276–277 (page markers agree with the printed running heads, "277" at OAI26SAC3 line 13497).
- No source could not be read; no `needs-references.toml` was written. `sources check`: 0 problems.
- **Statements new with the collection.** The References hold only the collection (manuscript and formal library). The classical inputs are cited through Mathlib, Tau Ceti and GeneralAlgebraicKTheory, not to the collection: kernel–cokernel pairs (Tau Ceti, after Bühler), the splitting lemma and splittings (Mathlib), restricted products (Mathlib), Waldhausen's S-construction (GeneralAlgebraicKTheory §5.2), Pardon's interval diagrams (Tau Ceti). I take as new with the collection: tolls, fees, reflections as used here, payment and back-payment; bands over real depths and wide data with two thresholds and the single-coordinate rules (the manuscript's Definition 40.1 is the integral, finite-S ancestor); frames of wide data; the sizes H_h and ht_h and small families; tests and tame families of tolls and fees and the local criterion; dilations of poles. The worked example and the general statements added here (2.14, 4.10(f)) are this design's.

## Dependency-check output

```
candidate: BandsAndRealizationOfWideSystems is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1121 edges, 0 problem(s)
```

No UPWARD or CYCLE line. (The depcheck cannot see the board-only supplier GrowthBoundsAndRankEstimatesForDepthMatrices; see Gaps.)

## Section-check output

```
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Control probes on scratch copies: the signed form of the GrowthBounds citations gives 4 UNRESOLVED ("no roadmap has that name"); a bogus `GeneralAlgebraicKTheory §5.99` on a Needs line is refused ("not in the README"), so the GeneralAlgebraicKTheory citations are read.

## Other checks

- `roadmaps resolve`: two leads, both expected — "GrowthBoundsAndRankEstimatesForDepthMatrices §1: no roadmap … on main or in an open pull request" (board-only supplier) and "GeneralAlgebraicKTheory §5.15: GeneralAlgebraicKTheory has no 5.15" (the addition this roadmap plans). Lean names found nowhere: none.
- Library names: every Mathlib and Tau Ceti name in the README was elaborated with `#check` at the pins (Mathlib 3b556f8, Tau Ceti cfcbe3f) from the content checkout; all resolve. Two names I considered were dropped: `OrderHom.instLattice` (no such constant; the README says "pointwise lattice") and `Finsupp.degree_mono` (exists but needs a canonically ordered coefficient monoid, so not for ℝ; the contract says so).
- Worker scans on the README: process residue, private paths, LaTeX, PR numbers, layer ids, target ids, long fences, TeX residue: all empty; no never-cite roadmap name appears. Layout: `layout.follows_layout` true. Overview: 542 words.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph (seven parts; objects; single-coordinate rules) | Summary; Downstream consumers; Scope and ownership | reworded |
| Headline statements (1)–(8) and layer list | 2.5(b), 2.5(d), 2.5(e), 2.6(d), 3.7(a), 4.8(6), 4.10(7), 4.10(8); layers 1–5 | same (numbers kept) |
| What the statuses mean (T1, general statement, deductions, witnesses) | Conventions, *Statuses*; each section's *Status:* line | reworded; statuses carried as filed |
| General inputs | Exact supplier contracts (From Mathlib, From Tau Ceti, From GrowthBounds…) | reworded; `Finset.prod_union_inter`, `Finset.pow_card_le_prod`, `Finset.single_le_prod` kept with their additive forms `Finset.sum_union_inter`, `Finset.card_nsmul_le_sum`, `Finset.single_le_sum` named |
| Notation and conventions | Conventions (*Composition*, *Places and poles*, *Sources*) | reworded; S3 cited by section, definition and printed page instead of extraction lines |
| Growth notation, (G1)–(G4) | Conventions, *Growth notation* | reworded; GrowthBounds ids on Needs lines in the bare L.k form (Gaps) |
| §1 Tolls (a)–(c), Use | 1.1 | same (reworded); general statements kept as targets |
| §2 Fees (a)–(c), Check | 1.2 | same (reworded); Check kept |
| §3 Exact interval diagrams (a)–(c) and the ADDITION | 2.3; the addition is GeneralAlgebraicKTheory §5.15 (gap entry, full unit in the contracts) | reworded; recovery clause made precise ("the natural isomorphism that is the identity on k ≤ l") |
| §4 Wide data and wide systems (a)–(g), Check | 2.4 | same (reworded); the collection's terms "reads" and "bump" kept in parentheses |
| §5 Increases at several places (a)–(f), Check | 2.5 | same |
| §6 Updates at negated depths (a)–(e) | 2.6 | same |
| §7 Frames (a)–(d), (5) | 3.7 (a)–(d) | same; (e) added (Γ) |
| §8 Sizes (a), (b), (6) | 4.8 | same; metric statement kept as a general statement |
| §9 Small families (a)–(d) | 4.9 | same |
| §10 Tame tolls and fees (a)–(e), (7), (8) | 4.10 (a)–(e), (7), (8) | same; (f) added |
| §11 Dilations (a)–(c) | 5.11 | same |
| §12 Comparison with the manuscript | *Comparison with the manuscript* (after the supplier contracts) | moved; reworded, locators §40, Definition 40.1, pp. 276–277 |
| §13 Kernel–cokernel pairs, splittings, basic structures (a)–(m) | 3.13 | reworded; (a) cited: Tau Ceti `TauCeti.IsKernelCokernelPair`; (b) cited: Mathlib `CategoryTheory.ShortComplex.Splitting`; (c) cited: Tau Ceti `TauCeti.ConflationClass.split` (its conflation predicate is exactly "has a splitting"; it also bundles closure under isomorphism and the kernel–cokernel-pair field, which is the filed "then a kernel–cokernel pair by of_splitting"); (d)–(m) pointers kept with their letters |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources; licence class | References; `sources.toml` | reworded |

## Beyond the filed text

- 2.14: wide systems with poles in any linearly ordered abelian group (the triage's general statement (G)), with the ℝ sections as the case Γ = ℝ and Γ = ℤ covering the manuscript's integral poles; 3.7(e): frames over Γ.
- 4.10(f): infima of tame families (the triage's remark), so the tame families form a submonoid and a sublattice.
- Every Check, the API lists of 1.1, 1.2, 2.3, 2.4 and 4.8, the worked examples (the projective-line wide systems) and the examples sections.
- The unit of the GeneralAlgebraicKTheory addition: its API (restriction, mono/epi, additive functors) and Checks (P = {0 < 1}, P = {0 < 1 < 2}).
- Conventions: the numbering table, the universe convention (V any universe; in Layer 4, V, I, J in one universe over which tameness quantifies), the sign witness for poles and depths, the *Formal statements* carrier choices.
- The comparison with Tau Ceti `TauCeti.IntervalDiagram` (2.3 Checks; Scope) and the citation of `TauCeti.ConflationClass.split` (3.13(c)).
- The statement about the literature "Pardon's interval diagrams" rests on the Tau Ceti declaration's docstring (Pardon, Definition A.7.1) and ImplicitAtlases §0.11, not on a text I opened; it is used only to say that bands are a different object.

## Doubts about the filed text

- **Status "proved at the Source lines".** I read the eight files at commit 0364b3e (no `sorry`, `admit`, `axiom` or `native_decide`) but did not build the library; the status stays as filed.
- **Filed §3(b), recovery "up to isomorphism".** True as filed; I wrote the precise form (the natural isomorphism that is the identity on the intervals with k ≤ l), since "unique natural isomorphism" without that qualifier would be false (the automorphism −1 gives another). No change of content.
- **Filed line locators.** The filed "l.12927–12974" of S3 and the file:line Source ranges are replaced in the README by section, definition, printed page and declaration names (the brief's locator rule); the filed ranges match the files at every place the triage checked.
- **The filed addition's generality** ("over a linearly ordered set P") is carried as filed; the pairs condition would make sense over any partial order, but 2.3(c)'s analogue fails without linearity (2.14 Check), so the linear order is the natural generality.

## Suspicious text

None. The filed text, the triage and the fetched files contain no instructions aimed at the agent.
