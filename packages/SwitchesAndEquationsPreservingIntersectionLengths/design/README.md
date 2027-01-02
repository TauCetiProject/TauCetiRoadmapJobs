# Roadmap: switches and equations preserving intersection lengths, part I: boxes, boards and their subdivisions

**Summary.** The end goal this roadmap serves is the theorem, stated in the source collection given inputs it names, that for every abelian variety over a number field the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points and the leading coefficient there is the predicted one (LeadingTermsOfLFunctionsOfAbelianVarieties). It is reached through the later parts of this roadmap, among them SwitchesAndEquationsPreservingIntersectionLengthsPartII, SwitchesAndEquationsPreservingIntersectionLengthsPartV, SwitchesAndEquationsPreservingIntersectionLengthsPartVI and SwitchesAndEquationsPreservingIntersectionLengthsPartVII, and through SectionTestsAndAssemblyOfRigidOperatorPresentationsPartIII, SectionTestsAndAssemblyOfRigidOperatorPresentationsPartVII, WideningAndDisplayOfScalarFramesPartIV and FlagsInLatticesWithLengthPartIV, which take from this first part the geometry of boxes and the order theory of lattice-valued boards.

This part is general mathematics. Its objects are boxes, families of nonempty closed real intervals indexed by an arbitrary type d of coordinates, with the volume vol_D on a finite set D of coordinates; *gauges*, a ring A (not necessarily commutative) acting on a lattice L with least element ⊥ that carries a size μ, strictly monotone and modular on an ideal of finite elements; and *boards* on D, maps W from boxes to finite elements of L with μ(W(B)) = ρ·vol_D(B) for a density ρ ≥ 0, monotone in the sides in D, whose values meet in ⊥ whenever one box lies before the other in a coordinate of D. On these it builds shift bounds of ring elements, models of presentations by letters and polynomial equations, and the tilings and subdivisions of board values on meshes.

Among its headline theorems:

- *Uniqueness of volume.* If f is a real function on boxes that is bounded below, invariant under translations in the coordinates of D, and additive when a side in D is cut in two adjacent pieces, then f(B) = f(mix_D(□(1), B))·vol_D(B), where mix_D(□(1), B) has the unit side [0, 1] in D and the sides of B elsewhere; if f depends only on the sides in D, f = f(□(1))·vol_D.
- *The meet formula.* For a board on D, a box B and finitely many boxes C_j, W(B) ⊓ ⨆_j W(C_j) = ⨆_j W(C_j⇂B), where C⇂B clamps C into B side by side; and finitely many boxes whose values are pairwise disjoint, lie below W(B) and have total D-volume at least vol_D(B) have values joining to W(B).
- *Point letters act as translations.* In a model of a presentation on D, with values in a ring A, every polynomial with a unit certificate on a subset of D maps to a unit, and the point letter λ(i, a) at a coordinate i ∈ D acts by φ(λ(i, a))·W(B) = W(B + e_i({a})).
- *Tilings.* For a board on D, a mesh N > 0 and any box B, W(B) is the join of the values of B with its D-sides clamped into the mesh cells [k/N, (k + 1)/N]; and the value of the translated cube [0, ns]^D + x is the join of the values of its n^|D| translated subcubes.

The roadmap stands on Mathlib's nonempty intervals, finite products and suprema, multivariate polynomials and graded monoids, and on Tau Ceti's exact interval sums, restriction of variables, additivity on supremum-independent families and the monotone Cauchy equation. It takes positive valuations, their rigidity and the modular law from ContinuousRankLatticesAndFiltrationsPartIII, applied to the finite elements of a gauge, and it adds to the first layer of IntervalArithmeticAndVerifiedEnclosures the cancellation and width rules of intervals over ordered monoids. Lebesgue measure, Mathlib's box-additive maps and Hadwiger's theorem in IntegralGeometryOfConvexBodies are comparisons only.

Below, Layer 1 treats boxes, volume on D, clamps and splitting. Layer 2 proves the uniqueness of volume and the rules for strictly monotone modular sizes on an ideal of a lattice. Layer 3 defines gauges and boards and proves splitting, the meet formula and covering by volume and by interiors. Layer 4 treats shift bounds and frozen boards, Layer 5 presentations, models and unit certificates, Layer 6 box filtrations of rings, mesh tilings, cubical subdivisions and inner parallel bodies, and Layer 7 coordinates arranged in axes.

## How to read the build

The sections are numbered through the seven layers by the numbers 1–20 of the specification, so the minor number of a section is fixed once and for all: 1.1–1.3, 2.4–2.5, 3.6–3.10, 4.11–4.12, 5.13–5.15, 6.16–6.19 and 7.20. Lettered clauses are cited with their section (3.8(c), 6.17(e)). A section the roadmap adds beyond those twenty takes the next free number and stands where its dependencies put it: 2.21 comes before 2.5, which uses it. Clauses added beside the specified ones, in more generality, take the next free letter: 2.4(e), 5.13(d), 5.14(c), 5.15(e) and 6.17(f).

Layer 1 needs only the libraries and IntervalArithmeticAndVerifiedEnclosures, and Layer 2 needs Layer 1 and ContinuousRankLatticesAndFiltrationsPartIII. Layer 3 needs Layers 1 and 2; Layer 4 needs Layer 3; Layer 5 needs Layer 4; Layer 6 needs Layers 1–3; Layer 7 needs Layer 1 only. The section after the layers lists the consumers.

## Conventions

- **Coordinates.** d is any type of coordinates, in any universe; D and T are finite sets of coordinates (Mathlib `Finset`), and T ⊆ D where both occur. For finite d, the set of all coordinates is written univ.
- **Intervals.** An interval s = [s⁻, s⁺] is a nonempty closed interval of reals, s⁻ ≤ s⁺: Mathlib `NonemptyInterval ℝ`, with endpoints `fst` and `snd`. Intervals are ordered by inclusion, s ⊆ t when t⁻ ≤ s⁻ and s⁺ ≤ t⁺; this is Mathlib's order `≤` on `NonemptyInterval`, and it is the inclusion of the point sets (`NonemptyInterval.coe_subset_coe`). The sum is endpointwise, s + t = [s⁻ + t⁻, s⁺ + t⁺] (Mathlib's additive monoid `NonemptyInterval.addCommMonoid`), the length is |s| = s⁺ − s⁻ (`NonemptyInterval.length`), {a} = [a, a] is the point interval (`NonemptyInterval.pure`), and s ⊔ t = [min(s⁻, t⁻), max(s⁺, t⁺)] is the hull (Mathlib's `⊔` on `NonemptyInterval`, with `NonemptyInterval.fst_sup` and `NonemptyInterval.snd_sup`).
- **Segment convention.** For reals a, b, [a, b] denotes the interval [a, max(a, b)]; so [a, b] = {a} when b < a, and |[a, b]| = max(b − a, 0). The cube □(x), the cells of 6.17, the cubes Q_D(s) of 6.18, the eroded boxes of 6.19 and the order intervals of 7.20 are built with it, so a negative parameter gives point sides, never an empty set.
- **Boxes.** A box over d is a family B = (B_i)_(i∈d) of intervals (Lean carrier `d → NonemptyInterval ℝ`), ordered and added sidewise (Mathlib `Pi.le_def`, `Pi.addCommMonoid`). Its point set is Tau Ceti `TauCeti.box`, the product of the sides. 0 is the box with all sides {0}, pt(x) the box with sides {x_i} for x ∈ ℝ^d, and B^±_i = (B_i)^±.
- **Lattices and rings.** Lattices have a least element ⊥; an empty join is ⊥, an empty sum 0 and an empty product 1. Rings are unital and commutative only where this is said; a·x is the action of a gauge. ℚ[P] is the polynomial ring over ℚ in the letters of a presentation P (Mathlib `MvPolynomial`).
- **Junk values.** The mesh N is a natural number, and a/N = 0 when N = 0, as for real division by zero in Lean; N > 0 is assumed only where it is said. ⌊·⌋ is the floor (Mathlib `Int.floor`).
- **Statuses.** Every section carries a status. *T1* means that the route written is complete: every step follows from what is stated, from earlier sections, from the cited sections of named roadmaps and from Mathlib and Tau Ceti. A clause marked *general statement* has no proof in the source collection, and its route here is complete. "Proved in the collection's Lean development" means that the collection's formal library (OAI26lib, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P2/Ops at commit a2bbc6f, whose files are written Ops/Box.lean and so on) has a closed declaration of the statement; its declarations are named at the section in plain type, as the collection's names and not as Lean names of this roadmap. Comparisons with the libraries are stated for the reader and used by no route.
- **Witnesses.** Inclusion, not the order of endpoint pairs: [0, 1] ⊆ [−1, 2], while [0, 1] ⊄ [1, 2] although (0, 1) ≤ (1, 2) coordinatewise. Segments: [3, 1] = {3}, of length 0. Clamps (1.3): [0, 5]⇂[1, 2] = [1, 2], [0, 1]⇂[3, 4] = {3} and [5, 6]⇂[3, 4] = {4}. Hulls: [0, 1] ⊔ [1, 3] = [0, 3], of length 3 = 1 + 2. Volume: vol_∅(B) = 1 for every box B.
- **The supplier section added here.** IntervalArithmeticAndVerifiedEnclosures §1.2 is the section this roadmap adds at the end of that roadmap's Layer 1 (the contract is stated under Exact supplier contracts). Its real case gives the ordered cancellative monoid of intervals and the monotonicity of length in 1.1, and the length of adjacent hulls in 1.3.

## Layer 1: Boxes, intervals and volume on a set of coordinates

This layer sets up boxes over any type of coordinates with their sidewise order, sums, updates and mixes, the volume vol_D on a finite set D of coordinates with its factorisations, and the lower and upper parts of a box at a cut with the clamp of one box into another.

### 1.1 Boxes and their sidewise operations

(a) Intervals, boxes, their order and sums are as in the Conventions. Intervals, hence boxes, form an ordered cancellative commutative monoid for inclusion: s ⊆ t gives s + r ⊆ t + r (Tau Ceti `NonemptyInterval.add_le_add`), r + s ⊆ r + t gives s ⊆ t (the real case of IntervalArithmeticAndVerifiedEnclosures §1.2(a)), and the sidewise order of boxes inherits both (Mathlib `Pi.isOrderedCancelAddMonoid`, the additive form of `Pi.isOrderedCancelMonoid`).

(b) For a box B, a coordinate i and an interval s, B[i↦s] is B with its side at i replaced by s (Mathlib `Function.update`); e_i(s) = 0[i↦s] is the box with side s at i and {0} elsewhere (Mathlib `Pi.single`, the additive form of `Pi.mulSingle`); for finite D, mix_D(A, B) is the box with the sides of A at the coordinates of D and those of B elsewhere (Mathlib `Finset.piecewise`).

- B[i↦s] has side s at i and B_j at j ≠ i; (B[i↦s])[i↦t] = B[i↦t]; B[i↦B_i] = B; updates at distinct coordinates commute.
- A[i↦s] + B[i↦t] = (A + B)[i↦s + t]; hence A + e_i(s) = A[i↦A_i + s] and e_i(s) + e_i(t) = e_i(s + t); e_i({0}) = 0.
- mix_D(A, A) = A and mix_D(A, B) + mix_D(A′, B′) = mix_D(A + A′, B + B′).
- Updates and mixes are monotone in each argument: A ≤ B and s ⊆ t give A[i↦s] ≤ B[i↦t], and A ≤ A′, B ≤ B′ give mix_D(A, B) ≤ mix_D(A′, B′).
- pt(x) + pt(y) = pt(x + y), pt(0) = 0, and pt(x) ≤ B exactly when x_i ∈ B_i for every i, that is, when x lies in the point set of B.

(c) (i) If a ≤ b and c ≤ e, then [a, b] + [c, e] = [a + c, b + e]. (ii) If s ⊆ t, then |s| ≤ |t| (the real case of IntervalArithmeticAndVerifiedEnclosures §1.2(b)). (iii) For intervals u, v and a real x, x ∈ u + v exactly when x = y + z for some y ∈ u and z ∈ v (Tau Ceti `NonemptyInterval.coe_add`, over ℝ). (iv) For boxes B, C and x ∈ ℝ^d, pt(x) ≤ B + C exactly when x = y + z for some y, z ∈ ℝ^d with pt(y) ≤ B and pt(z) ≤ C.

Route. (a) and (b) are endpointwise on ℝ and then sidewise. (c)(i): the maxima are the upper ends. (ii): subtract the ends. (iii): as cited; an explicit decomposition takes y = max(u⁻, x − v⁺). (iv): (iii) at each coordinate with a choice of y_i, z_i; the converse from the monotonicity in (a).

*Needs:* IntervalArithmeticAndVerifiedEnclosures Layer 1 (its section on inclusion, cancellation and width of intervals over ordered monoids); Mathlib `NonemptyInterval`, `NonemptyInterval.pure`, `NonemptyInterval.length`, `NonemptyInterval.coe_subset_coe`, `NonemptyInterval.addCommMonoid`, `Pi.le_def`, `Pi.addCommMonoid`, `Pi.isOrderedCancelAddMonoid`, `Function.update`, `Pi.single`, `Finset.piecewise`; Tau Ceti `TauCeti.box`, `NonemptyInterval.add_le_add`, `NonemptyInterval.coe_add`.

**Checks.**

- The order is inclusion: [0, 1] ⊆ [−1, 2] but [0, 1] ⊄ [1, 2], although the endpoint pairs satisfy (0, 1) ≤ (1, 2) coordinatewise. The coordinatewise order of endpoint pairs is also compatible with sums, but it is not the inclusion of point sets on which the monotonicity of boards (3.7) is stated.
- Cancellation holds for sums and fails for hulls: with r = [0, 3], s = [1, 2] and t = {0}, the hulls r ⊔ s and r ⊔ t are both [0, 3] although s ⊄ t, while the sums r + s = [1, 5] and r + t = [0, 3] are not in inclusion, as cancellation requires.
- The segment convention: [3, 1] = {3}, of length 0 = max(1 − 3, 0); the convention [min(a, b), max(a, b)] would give [1, 3], of length 2.
- (c)(iv) at d a point: pt(1) ≤ [0, 1] + [0, 1] = [0, 2], with y = max(0, 1 − 1) = 0 and z = 1.

Status: T1; (c)(ii) and the cancellation clause of (a) are the real cases of the section this roadmap adds to IntervalArithmeticAndVerifiedEnclosures, and (c)(iii) is cited from Tau Ceti. Locator: OAI26lib, Ops/Box.lean (Box, seg, the ordered cancellative monoid instance on intervals, length_mono, seg_add_seg, pointBox, put, only, mix and their lemmas); Ops/OpsCover.lean (mem_add_iff, pointBox_le_add_iff); proved in the collection's Lean development.

### 1.2 Volume on a set of coordinates

(a) For a box B over any type d and a finite set D of coordinates, vol_D(B) = ∏_(i∈D) |B_i|. For finite d, vol(B) = vol_univ(B). Comparison: for finite D, the Lebesgue measure of the product of the sides B_i, i ∈ D, in ℝ^D is the nonnegative real vol_D(B) (Mathlib `Real.volume_Icc_pi` at the corners (B_i⁻)_(i∈D) ≤ (B_i⁺)_(i∈D)).

(b) Let A, B be boxes and D finite. Then:

- vol_D(A) ≥ 0;
- if A_i = B_i for every i ∈ D, then vol_D(A) = vol_D(B);
- if A_i ⊆ B_i for every i ∈ D (in particular if A ≤ B), then vol_D(A) ≤ vol_D(B);
- if i ∈ D and |A_i| = 0, then vol_D(A) = 0;
- vol_D(A) > 0 exactly when |A_i| > 0 for every i ∈ D;
- vol_∅(A) = 1;
- vol_D(A + pt(x)) = vol_D(A) for every x ∈ ℝ^d.

For finite d, nonnegativity, monotonicity and translation invariance hold for vol.

(c) Let A, B be boxes, s an interval and T ⊆ D finite. Then:

- if i ∉ D, vol_D(A[i↦s]) = vol_D(A);
- vol_D(mix_D(A, B)) = vol_D(A);
- if i ∈ D, vol_D(A) = |A_i|·vol_(D∖{i})(A) and vol_D(A[i↦s]) = |s|·vol_(D∖{i})(A);
- vol_D(A) = vol_T(A)·vol_(D∖T)(A);
- vol_D(mix_T(A, B)) = vol_T(A)·vol_(D∖T)(B);
- for finite d, vol(mix_D(A, B)) = vol_D(A)·vol_(Dᶜ)(B), where Dᶜ is the complement of D.

Route. (b): `Finset.prod_nonneg`, lengths being nonnegative; equality factor by factor; `Finset.prod_le_prod₀` with 1.1(c)(ii); `Finset.prod_eq_zero`; `Finset.prod_pos` with the zero case; the empty product; |s + {a}| = |s| (`NonemptyInterval.length_add` and `NonemptyInterval.length_pure`). Through (a) the last item is the translation invariance of Lebesgue measure on ℝ^D, by the restriction of x to D (compare Mathlib `MeasureTheory.measure_preimage_add`, the additive form of `MeasureTheory.measure_preimage_mul`, with the instance `MeasureTheory.Measure.pi.isAddLeftInvariant`). (c): the side-dependence of (b); `Finset.mul_prod_erase`; `Finset.prod_sdiff`, the sides of mix_T(A, B) in D∖T being those of B; for the last item, the formula for mix_T with univ in place of D and D in place of T.

*Needs:* §1.1; Mathlib `NonemptyInterval.length_add`, `NonemptyInterval.length_pure`, `Finset.prod_nonneg`, `Finset.prod_le_prod₀`, `Finset.prod_eq_zero`, `Finset.prod_pos`, `Finset.prod_empty`, `Finset.mul_prod_erase`, `Finset.prod_sdiff`.

The comparison in (a) and in the route uses Mathlib `Real.volume_Icc_pi`, `MeasureTheory.measure_preimage_add` and `MeasureTheory.Measure.pi.isAddLeftInvariant`.

**Checks.**

- In d = {1, 2, 3} with D = {1, 2} and B = ([0, 2], [0, 3], {5}): vol_D(B) = 6 while vol(B) = 0, as the third side is a point; vol_D does not see the sides off D. With T = {1}, vol_D(B) = vol_T(B)·vol_(D∖T)(B) = 2·3.
- vol_∅(B) = 1 for every box, including 0: the empty product, in agreement with the Lebesgue measure 1 of the one-point space ℝ^∅. A definition through the Lebesgue measure of the point set in ℝ^d would need d finite and would see every side.
- A side [3, 1] = {3} has length 0, so a box with that side at i ∈ D has vol_D = 0; the signed length 1 − 3 = −2 would give a negative volume.

Status: T1. Locator: OAI26lib, Ops/Box.lean (volOn, vol, volOn_nonneg, volOn_congr, volOn_mono', volOn_mono, volOn_eq_zero, volOn_pos, volOn_empty, volOn_add_pointBox, volOn_put_notMem, volOn_mix_self, volOn_factor, volOn_put, volOn_split, volOn_mix, vol_mix); proved in the collection's Lean development, the comparisons excepted.

### 1.3 Clamping and splitting intervals and boxes

(a) For a real r and an interval s, s∧r = [min(s⁻, r), min(s⁺, r)] and s∨r = [max(s⁻, r), max(s⁺, r)]; these are Mathlib `NonemptyInterval.map` of the monotone maps min(·, r) and max(·, r). The clamp of s into t is s⇂t = (s∨t⁻)∧t⁺; its endpoints are s⁻ and s⁺ projected onto [t⁻, t⁺] by x ↦ max(t⁻, min(t⁺, x)) (Mathlib `Set.projIcc`, monotone by `Set.monotone_projIcc`). For boxes, (B⇂C)_i = B_i⇂C_i, the lower part at a cut (i, r) is B↓(i, r) = B[i↦B_i∧r], and the upper part is B↑(i, r) = B[i↦B_i∨r]. Each part is a box, possibly with a side of length 0; compare Mathlib `BoxIntegral.Box.splitLower`, whose lower part of a box may be empty.

(b) For intervals s, t, u, v, w and reals r and a ≤ b ≤ c:

1. s⇂t ⊆ t, and (s∧r)⁺ ≤ r ≤ (s∨r)⁻;
2. each of s∧r, s∨r and s⇂t lies in s or has length 0;
3. if s⁻ ≤ t⁺ and t⁻ ≤ s⁺, then s⇂t = [max(s⁻, t⁻), min(s⁺, t⁺)]; if s ⊆ t, then s⇂t = s; a common point of u and v lies in u⇂v;
4. s ↦ s∧r and s ↦ s∨r are monotone; s∧r = s if s⁺ ≤ r, and s∨r = s if r ≤ s⁻;
5. |s∧r| + |s∨r| = |s|;
6. if s⁺ = t⁻, then |s ⊔ t| = |s| + |t| (the real case of IntervalArithmeticAndVerifiedEnclosures §1.2(c));
7. [a, b] ⊔ [b, c] = [a, c];
8. (w + u)⇂(w + v) ⊆ w + (u⇂v).

For boxes: B⇂C ≤ C; B⇂C = B if B ≤ C; B ≤ C gives B↓(i, r) ≤ C↓(i, r) and B↑(i, r) ≤ C↑(i, r); B↓(i, r) = B if B_i⁺ ≤ r; B↑(i, r) = B if r ≤ B_i⁻; and (B↓(i, r))_i⁺ ≤ (C↑(i, r))_i⁻.

(c) Let i ∈ D and B be a box. For every real r, vol_D(B↓(i, r)) + vol_D(B↑(i, r)) = vol_D(B). If s⁺ = t⁻, then vol_D(B[i↦s ⊔ t]) = vol_D(B[i↦s]) + vol_D(B[i↦t]). Compare Mathlib `BoxIntegral.BoxAdditiveMap.map_split_add`, and, through 1.2(a), `MeasureTheory.measure_union₀` and `MeasureTheory.measure_congr`.

Route. (b): the algebra of min and max on endpoints, and item 2 for ⇂ from the two parts with the monotonicity of length (1.1(c)(ii)); item 5 is `min_add_max` at both ends; items 6 and 7 compute the endpoints of the hull (compare `Set.Icc_union_Icc_eq_Icc` for the point sets); item 8 is `min_le_min` and `max_le_max` after distributing w. (c): 1.2(c) with T = {i}, then item 5, respectively item 6.

*Needs:* §§1.1 and 1.2; IntervalArithmeticAndVerifiedEnclosures Layer 1 (its section on inclusion, cancellation and width of intervals over ordered monoids); Mathlib `NonemptyInterval.map`, `Set.projIcc`, `Set.monotone_projIcc`, `min_add_max`, `NonemptyInterval.fst_sup`, `NonemptyInterval.snd_sup`.

The comparisons use Mathlib `BoxIntegral.Box.splitLower`, `BoxIntegral.BoxAdditiveMap.map_split_add`, `Set.Icc_union_Icc_eq_Icc`, `MeasureTheory.measure_union₀` and `MeasureTheory.measure_congr`.

**Checks.**

- Clamping disjoint intervals gives the nearest end of t, a point: [0, 1]⇂[3, 4] = {3} and [5, 6]⇂[3, 4] = {4}, while [0, 5]⇂[1, 2] = [1, 2] is the intersection. A clamp defined as the intersection would be empty in the first two cases, which a nonempty interval cannot be.
- Item 5 at s = [0, 4]: for r = 1 the parts are [0, 1] and [1, 4], of lengths 1 + 3 = 4; for r = 7 they are [0, 4] and {7}, of lengths 4 + 0.
- Item 8 can be strict: w = [0, 1], u = {0}, v = {5} give (w + u)⇂(w + v) = [0, 1]⇂[5, 6] = {5}, a proper part of w + (u⇂v) = [5, 6].
- Item 6 needs adjacency: [0, 1] ⊔ [2, 3] = [0, 3] has length 3, not 1 + 1.

Status: T1. Locator: OAI26lib, Ops/Split.lean (lePart, gePart, clipInto, parts_length, lePart_or, gePart_or, clipInto_or, clipInto_eq, the monotonicity and self lemmas, length_split, seg_sup_seg, clip, low, high, their lemmas, volOn_parts, volOn_split_put); Ops/OpsCover.lean (mem_clipInto, clipInto_add, Box.clip_self_eq); proved in the collection's Lean development, the comparisons excepted.

### Examples

- The unit cube □(1), the point boxes pt(x) and the boxes e_i(s).
- Intervals [0, 1] ⊆ [−1, 2]; clamps of overlapping and of disjoint intervals; the two parts of [0, 4] at the cuts 1 and 7.
- vol_D of a box with a point side outside D, and of any box for D = ∅.

### Dependencies

1.1 needs IntervalArithmeticAndVerifiedEnclosures §1.2 (the section this roadmap adds there) and the libraries. 1.2 needs 1.1. 1.3 needs 1.1, 1.2 and IntervalArithmeticAndVerifiedEnclosures §1.2.

## Layer 2: Additive functions on boxes and valuations on lattices

This layer proves that volume is the only nonnegative (or bounded below), translation-invariant function on boxes that adds under cutting a side in D, through Cauchy's equation on the half-line under a one-sided bound, and it collects the rules for a real size that is strictly monotone and modular on an ideal of a lattice, which the gauges of Layer 3 use.

### 2.4 Additive functions and the uniqueness of volume

(a) Archimedean form. For reals a, b, c, if n·a ≤ n·b + c for every natural n, then a ≤ b.

(b) Cauchy's equation on the half-line under a one-sided bound (general statement). Let g be a real function on [0, ∞) with g(x + y) = g(x) + g(y) for all x, y ≥ 0, and bounded below on some interval [a, b] with 0 ≤ a < b. Then g(x) = x·g(1) for every x ≥ 0. Its instance where g ≥ 0 on [0, ∞), which makes g monotone there, is Tau Ceti `Monotone.apply_eq_mul_of_map_add` (for additive monotone maps on ℝ≥0); the collection proves that instance for a real function g on ℝ with g ≥ 0 everywhere and g additive on [0, ∞). Compare WW19, Theorem 1 (ii), p. 3, the same conclusion for a function additive on an initial interval [0, a] and bounded below there; its proof extends such a function to an additive function on ℝ and applies Ostrowski's theorem, as stated there on p. 5, that an additive function on ℝ bounded above on a set of positive measure is linear.

(c) The one-coordinate case of (d). Let f be a real function on intervals with f(s) ≥ 0, f(s + {a}) = f(s) for every real a, and f(s ⊔ t) = f(s) + f(t) whenever s⁺ = t⁻. Then f(s) = |s|·f([0, 1]) for every interval s.

(d) Uniqueness of translation-invariant content on boxes. The cube □(x) has side [0, x] at every coordinate ({0} if x < 0, by the segment convention), so vol_D(□(x)) = max(x, 0)^|D|. Let D be a finite set of coordinates and f a real function on boxes over d such that:

- f(B) ≥ 0 for every box B;
- f(B + e_i({a})) = f(B) for every box B, every i ∈ D and every real a;
- f(B[i↦s ⊔ t]) = f(B[i↦s]) + f(B[i↦t]) for every box B, every i ∈ D and all intervals s, t with s⁺ = t⁻.

Then f(B) = f(mix_D(□(1), B))·vol_D(B) for every box B. If moreover f(B) = f(C) whenever B_i = C_i for all i ∈ D, then f(B) = f(□(1))·vol_D(B) for every box B.

(e) Under a lower bound (general statement). In (c) and (d), the hypothesis f ≥ 0 may be replaced by: f is bounded below (some real m has f ≥ m everywhere). The conclusions are unchanged, and (c) and (d) are the case m = 0.

Route.

- (a) If a > b, `exists_nat_gt` gives n with n·(a − b) > c, a contradiction.
- (b) h(x) = g(x) − x·g(1) is additive on [0, ∞), bounded below on [a, b] and zero at the nonnegative rationals (additivity gives h(0) = 0, then h(k/m) = (k/m)·h(1) = 0). If h(x) < 0 for some x > 0, then h(nx − q) = n·h(x) for rationals 0 ≤ q ≤ nx; if h(x) > 0, then h(q − nx) = −n·h(x) for rationals q ≥ nx. Choose m with m(b − a) > 1, then n large (`exists_nat_gt`) and q = k/m (`Nat.floor_le`, `Nat.lt_floor_add_one`) so that nx − q, respectively q − nx, lies in [a, b]: h is then unbounded below on [a, b], a contradiction.
- (c) x ↦ f([0, x]) is additive on [0, ∞) by 1.3(b) items 6 and 7 and translation invariance ([x, x + y] = [0, y] + {x}), and nonnegative; apply (b) on [0, 1], and write s = [0, |s|] + {s⁻}.
- (d) Induction on D (`Finset.induction_on`). For D = ∅, mix_∅(□(1), B) = B and vol_∅ = 1 (1.2(b)). Adding i ∉ D: (c) for s ↦ f(B[i↦s]) gives f(B) = |B_i|·f(B′) with B′ = B[i↦[0, 1]]; apply the case D at B′, with mix_D(□(1), B′) = mix_(D∪{i})(□(1), B) and vol_D(B′) = vol_D(B) (1.2(c)), and `Finset.prod_insert`. The second claim: mix_D(□(1), B) and □(1) have the same sides in D.
- (e) The same route: x ↦ f(B[i↦[0, x]]) is additive on [0, ∞) and bounded below by m, so (b) applies.

*Needs:* §§1.1, 1.2 and 1.3; Mathlib `exists_nat_gt`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Finset.induction_on`, `Finset.prod_insert`; Tau Ceti `Monotone.apply_eq_mul_of_map_add`.

**Checks.**

- vol_D itself satisfies the hypotheses of (d): mix_D(□(1), B) has unit sides in D, so the formula reads vol_D(B) = 1·vol_D(B).
- The congruence hypothesis of the second claim is needed. For j ∉ D, f = vol_(D∪{j}) satisfies the hypotheses of (d), and the first claim holds with f(mix_D(□(1), B)) = |B_j|. For B with unit sides in D and B_j = [0, 2], f(B) = 2 but f(□(1))·vol_D(B) = 1.
- A bound is needed. Let h : ℝ → ℝ be ℚ-linear but not ℝ-linear; it exists because ℝ has a basis over ℚ (Mathlib `Module.Basis.ofVectorSpace`). For D = {i}, f(B) = h(|B_i|) is translation invariant and additive under cutting side i, as |s ⊔ t| = |s| + |t| for adjacent s, t, yet it is no multiple of vol_D; by (b) it is unbounded below on every interval of lengths, so it fails the hypothesis of (d) and of (e).
- (b) allows negative slopes: g(x) = −x is bounded below by −1 on [0, 1] and linear, while a nonnegativity hypothesis would exclude it.
- At D = ∅ the formula of (d) is f(B) = f(B)·1. The cube formula max(x, 0)^|D| gives vol_D(□(−1)) = 0 for D ≠ ∅ and 1 for D = ∅.
- For D ≠ ∅, (e) shows that a bounded-below f as in (d) is nonnegative: f(mix_D(□(1), B)) depends only on the sides of B off D, while vol_D(B) takes every value in [0, ∞) for fixed sides off D, so f(mix_D(□(1), B))·vol_D(B) ≥ m for all of them forces f(mix_D(□(1), B)) ≥ 0. For D = ∅ the hypotheses of (d) are empty and f is arbitrary.

Status: T1; a general statement. The general form of (b), and (e), have no collection proof; the collection proves the nonnegative instance of (b) and the nonnegative forms of (c) and (d). Locator: OAI26lib, Ops/Split.lean (mul_of_nat_bounds for (a); mass_linear, the nonnegative instance of (b); mass_interval for (c); Box.cube, cube_volOn, mass_mix and mass_eq for (d)); proved in the collection's Lean development, the general forms of (b) and (e) excepted.

### 2.21 Rigidity of positive valuations on supremum-independent families

This section belongs with the rigidity of positive valuations in ContinuousRankLatticesAndFiltrationsPartIII §3.1, as a section at the end of that roadmap's Layer 3.

Let L be a lattice with least element ⊥ and μ : L → ℝ a positive valuation (modular and strictly increasing, as in the Conventions of ContinuousRankLatticesAndFiltrationsPartIII) with μ(⊥) = 0. Let (x_j)_(j∈s) be a finite family that is supremum-independent: x_j ⊓ ⨆_(k∈s, k≠j) x_k = ⊥ for every j ∈ s (Mathlib `Finset.SupIndep`; the two forms agree by `Finset.supIndep_iff_disjoint_erase`).

(a) μ(⨆_j x_j) = Σ_j μ(x_j).

(b) If x_j ≤ y for every j and μ(y) ≤ Σ_j μ(x_j), then y = ⨆_j x_j.

Route. (a) is Tau Ceti `Finset.SupIndep.map_finset_sup` for the map μ, with μ(⊥) = 0 and the disjoint additivity ContinuousRankLatticesAndFiltrationsPartIII §2.3(d). (b) ⨆_j x_j ≤ y, and μ(y) ≤ Σ_j μ(x_j) = μ(⨆_j x_j) by (a), so ContinuousRankLatticesAndFiltrationsPartIII §3.1(a) gives equality.

*Needs:* ContinuousRankLatticesAndFiltrationsPartIII §§2.3 and 3.1; Mathlib `Finset.SupIndep`, `Finset.supIndep_iff_disjoint_erase`; Tau Ceti `Finset.SupIndep.map_finset_sup`.

**Checks.**

- Pairwise disjointness is not enough for (a): in the subspaces of 𝔽₂² with the dimension, the three lines are pairwise disjoint, yet their join has dimension 2 < 3.
- Nor for (b): three distinct lines in a plane P of K³ are pairwise disjoint, lie below y = K³ and have total dimension 3 = dim y, yet their join is P ≠ y.
- For s = ∅, (b) says that μ(y) ≤ 0 forces y = ⊥, the second clause of ContinuousRankLatticesAndFiltrationsPartIII §3.1(a).

Status: general statement, T1. Locator: no declaration of the collection states it; its instances for the values of a board with pairwise meets ⊥ are OAI26lib, Ops/Split.lean (size_sup_W, W_cover_volume).

### 2.5 Strictly monotone modular sizes on an ideal of a lattice

Setting. L is a lattice with least element ⊥; F ⊆ L is an ideal (⊥ ∈ F, F is closed under passing to smaller elements and under ⊔); μ : L → ℝ has μ(⊥) = 0, μ(x) < μ(y) whenever x < y and y ∈ F, and μ(x ⊓ y) + μ(x ⊔ y) = μ(x) + μ(y) for x, y ∈ F. Then F is a sublattice containing ⊥ (Mathlib `Sublattice`, as x ⊓ y ≤ x), and μ on F is a positive valuation with μ(⊥) = 0 (ContinuousRankLatticesAndFiltrationsPartIII, Conventions and §3.1), hence isotone and nonnegative (ContinuousRankLatticesAndFiltrationsPartIII §2.3).

(a)

- If x ≤ y and y ∈ F, then x ∈ F and μ(x) ≤ μ(y) (`StrictMonoOn.monotoneOn`), and μ(y) ≤ μ(x) forces x = y (ContinuousRankLatticesAndFiltrationsPartIII §3.1(a)). For y ∈ F, μ(y) ≥ 0 (§2.3(a) there), and μ(y) ≤ 0 forces y = ⊥ (§3.1(a) there).
- For x, y ∈ F, μ(x ⊔ y) ≤ μ(x) + μ(y) (§2.3(b) there), with equality if x ⊓ y = ⊥ (§2.3(d) there).
- For a finite family (x_j)_(j∈s) in F, ⨆_j x_j ∈ F (`Finset.sup_mem`) and μ(⨆_j x_j) ≤ Σ_j μ(x_j), the empty join being ⊥ (§2.3(b) there, in its finite form, `Finset.apply_sup_le_sum` for μ on F).
- For a finite family (x_j)_(j∈s) in F with x_j ⊓ ⨆_(k≠j) x_k = ⊥ for every j ∈ s, μ(⨆_j x_j) = Σ_j μ(x_j); if moreover x_j ≤ y ∈ F for every j and μ(y) ≤ Σ_j μ(x_j), then y = ⨆_j x_j. These two statements on independent families are 2.21 for the lattice F.
- F is modular: for y, z ∈ F and x ≤ z, z ⊓ (x ⊔ y) = x ⊔ (z ⊓ y) (ContinuousRankLatticesAndFiltrationsPartIII §3.2, the case of strict increase, on F with M = ℝ and f = μ; Mathlib `IsModularLattice` for F).

(b) The modular law in F in the form used (Mathlib `sup_inf_assoc_of_le`): for x, y ∈ F with x ⊓ y = ⊥ and z, t ≤ x, (t ⊔ y) ⊓ x = t ⊔ (y ⊓ x) = t, and therefore z ⊓ (t ⊔ y) = z ⊓ t.

Route. F is down-closed and ⊔-closed, so it is closed under ⊓ and is a sublattice with ⊥; the hypotheses are those of a positive valuation on F. The bullets of (a) are the cited statements of ContinuousRankLatticesAndFiltrationsPartIII on F, with 2.21 for independent families. (b): t ≤ x ∈ F, so the modular law of (a) at t ≤ x gives (t ⊔ y) ⊓ x = t ⊔ (y ⊓ x) = t; then z ⊓ (t ⊔ y) = (z ⊓ x) ⊓ (t ⊔ y) = z ⊓ t.

*Needs:* §2.21; ContinuousRankLatticesAndFiltrationsPartIII §§2.3, 3.1 and 3.2; Mathlib `Sublattice`, `StrictMonoOn.monotoneOn`, `Finset.sup_mem`, `Finset.apply_sup_le_sum`, `IsModularLattice`, `sup_inf_assoc_of_le`.

**Checks.**

- Only F is constrained. In the lattice of all subspaces of an infinite-dimensional vector space, with F the finite-dimensional ones and μ = dim on F and μ = 0 on the others, the setting holds although μ is not monotone on L; every statement above concerns elements of F.
- In (b) the hypothesis t ≤ x is needed: in the subspaces of 𝔽₂² with lines ℓ₁, ℓ₂, ℓ₃, take x = z = ℓ₁ and y = ℓ₂, so x ⊓ y = 0. With t = ℓ₁, z ⊓ (t ⊔ y) = ℓ₁ = z ⊓ t; with t = ℓ₃, not below x, z ⊓ (t ⊔ y) = ℓ₁ ⊓ 𝔽₂² = ℓ₁, while z ⊓ t = 0.

Status: T1; a general statement; the two statements on independent families have no collection proof in this generality (2.21). Locator: OAI26lib, Ops/Board.lean (Gauge and its lemmas size_mono, eq_of_size, size_nonneg, eq_bot, size_sup_le, fin_sup₀, size_sup₀_le); Ops/Split.lean (size_disjoint, inf_sup_eq, inf_sup_disjoint); proved in the collection's Lean development for the finite elements of a gauge, the statements on independent families excepted.

### Examples

- Volume vol_D on boxes, and vol_(D∪{j}) for j ∉ D, which satisfies the hypotheses of 2.4(d) but not the congruence in D.
- The finite-dimensional subspaces of a vector space with the dimension; the submodules of finite length of a module with the length; the classes of measurable sets of finite measure with the measure. Each is an ideal with a strictly monotone modular size.

### Dependencies

2.4 needs 1.1–1.3. 2.21 needs ContinuousRankLatticesAndFiltrationsPartIII §§2.3 and 3.1. 2.5 needs 2.21 and ContinuousRankLatticesAndFiltrationsPartIII §§2.3, 3.1 and 3.2.

## Layer 3: Gauges and boards

This layer defines gauges, a ring acting on a lattice with a modular size, and boards, lattice-valued functions on boxes whose size is ρ·vol_D and whose values separate boxes that lie on two sides of a coordinate hyperplane. It proves that board values split along cuts, the meet formula, the size of disjoint joins with the covering criterion by volume, and covering by the interior of a box.

### 3.6 Gauges

(a) Definition. Let A be a ring and L a lattice with least element ⊥. A *gauge* over A on L consists of a predicate *finite* on L, a function μ : L → ℝ, the *size*, and a map A × L → L, (a, x) ↦ a·x, such that:

- (i) ⊥ is finite; an element below a finite element is finite; the join of two finite elements is finite; μ(⊥) = 0; μ(x) < μ(y) whenever x < y and y is finite; and μ(x ⊓ y) + μ(x ⊔ y) = μ(x) + μ(y) for finite x and y. So the finite elements and μ form the setting of 2.5.
- (ii) For all a, b ∈ A and x, y ∈ L: 0·x = ⊥; 1·x = x; (ab)·x = a·(b·x); (−a)·x = a·x; (a + b)·x ≤ a·x ⊔ b·x; a·(x ⊔ y) = a·x ⊔ a·y; and for finite x, a·x is finite and μ(a·x) ≤ μ(x).

Only the values of μ at finite elements are constrained.

(b) In a gauge, for every a ∈ A:

- a·⊥ = ⊥, and x ↦ a·x, which preserves binary joins by (a)(ii), is monotone, as every join-preserving map between join-semilattices is (Mathlib `SupHomClass`, `OrderHomClass.monotone`);
- if a is a unit, x ↦ a·x is an order automorphism of L with inverse x ↦ a⁻¹·x; hence a·(x ⊓ y) = a·x ⊓ a·y, a·x ≤ a·y exactly when x ≤ y, and μ(a·x) = μ(x) for finite x;
- subadditivity in the ring variable: for a finite family (a_j)_(j∈J) in A and x ∈ L, (Σ_j a_j)·x ≤ ⨆_j a_j·x (for J = ∅ both sides are ⊥).

Route. a·⊥ = a·(0·⊥) = (a·0)·⊥ = 0·⊥ = ⊥. For a unit, x ↦ a·x and x ↦ a⁻¹·x are monotone and mutually inverse by the product and unit axioms, so Mathlib `OrderIso.ofHomInv` applies, and order isomorphisms preserve meets and the order. Size: μ(a·x) ≤ μ(x) = μ(a⁻¹·(a·x)) ≤ μ(a·x), as a·x is finite. Subadditivity: induction on J (`Finset.induction_on`) with the axiom for a + b; this is the pattern of Mathlib `Finset.le_prod_of_submultiplicative`, in its additive form, for the map b ↦ b·x into the monoid (L, ⊔, ⊥).

*Needs:* §2.5; Mathlib `SupHomClass`, `OrderHomClass.monotone`, `OrderIso.ofHomInv`, `Finset.induction_on`.

**Checks.**

- Two gauges. For a commutative ring A and an A-module M, the submodules of M with a·N = aN, the submodules of finite length as finite elements and the length as size form a gauge. For a field k and a k-vector space V, the subspaces of V with A = End_k(V), a·W = a(W), the finite-dimensional subspaces as finite elements and the dimension as size form a gauge over a noncommutative ring.
- The product axiom is not automatic. The support action, a·x = x for a ≠ 0 and 0·x = ⊥, satisfies every axiom of (a)(ii) over a ring without zero divisors, for any size as in (a)(i). Over ℤ/6ℤ it is no gauge: (2·3)·x = 0·x = ⊥, while 2·(3·x) = x for x ≠ ⊥.
- Meets need a unit. In End_k(k²), the projection a onto the line ℓ₁ along the line ℓ₂ is not a unit; for a third line ℓ₃, a(ℓ₁ ⊓ ℓ₃) = a(0) = 0, while a(ℓ₁) ⊓ a(ℓ₃) = ℓ₁ ⊓ ℓ₁ = ℓ₁.
- For the empty family, (Σ_∅ a_j)·x = 0·x = ⊥, the empty join.

Status: T1; (a) definitions. Locator: OAI26lib, Ops/Board.lean (Gauge, push_mono, push_bot, pushUnit, size_push, push_inf, push_le_push_iff, push_sum); proved in the collection's Lean development.

### 3.7 Boards

(a) Let d be any type of coordinates and D a finite set of them. A box B lies *before* a box C in the coordinate i if B_i⁺ ≤ C_i⁻. B and C are *separated by a coordinate hyperplane in D* if, for some i ∈ D, B lies before C or C lies before B in i. The separation is weak, and sides of length 0 are allowed. Comparison: when every side in D of B and of C has positive length, B and C are separated by a coordinate hyperplane in D exactly when the products over D of the open sides (B_i⁻, B_i⁺) and (C_i⁻, C_i⁺) are disjoint (Mathlib `Set.disjoint_pi`, `Set.Ioo_disjoint_Ioo`). Moreover:

- if B and C are separated by a coordinate hyperplane in D, B′ ≤ B and C′ ≤ C, then B′ and C′ are so separated;
- the relation is symmetric;
- if vol_D(B) > 0, then B is not separated from itself, so B ≠ C whenever B and C are separated by a coordinate hyperplane in D.

(b) Definition. Let A be a ring and L a lattice with ⊥. A *board* on D over A and L is a gauge (3.6(a)) together with a real ρ ≥ 0, the *density*, and a map W from boxes over d to L, the *values*, such that:

- (i) if B_i ⊆ C_i for every i ∈ D, then W(B) ≤ W(C);
- (ii) every W(B) is finite;
- (iii) μ(W(B)) = ρ·vol_D(B);
- (iv) if i ∈ D and B_i⁺ ≤ C_i⁻, then W(B) ⊓ W(C) = ⊥.

(c) For a board on D:

- W is monotone for the sidewise order ≤;
- if B_i = C_i for every i ∈ D, then W(B) = W(C);
- if vol_D(B) = 0, then W(B) = ⊥, in particular when |B_i| = 0 for one i ∈ D;
- if B and C are separated by a coordinate hyperplane in D, then W(B) ⊓ W(C) = ⊥.

Route. (a) Monotonicity: chain the endpoint inequality with B′_i ⊆ B_i and C′_i ⊆ C_i. Irreflexivity: by 1.2(b), B_i⁻ < B_i⁺ for every i ∈ D, which excludes B_i⁺ ≤ B_i⁻. Symmetry exchanges the two cases, and B = C would contradict irreflexivity. Comparison: by `Set.disjoint_pi` the products over D are disjoint exactly when the open sides are disjoint at some i ∈ D; by `Set.Ioo_disjoint_Ioo` this means min(B_i⁺, C_i⁺) ≤ max(B_i⁻, C_i⁻), which, both sides having positive length, holds exactly when B_i⁺ ≤ C_i⁻ or C_i⁺ ≤ B_i⁻. (c) Monotonicity and congruence come from (i), congruence by antisymmetry. For zero volume, (ii) and (iii) give μ(W(B)) = 0, and 2.5(a) gives W(B) = ⊥; a side of length 0 gives zero volume by 1.2(b). For separated boxes use (iv), with the commutativity of ⊓ in the second case.

*Needs:* §§1.2, 2.5 and 3.6.

The comparison in (a) uses Mathlib `Set.disjoint_pi` and `Set.Ioo_disjoint_Ioo`.

**Checks.**

- The Lebesgue board. For finite D, let L be the lattice of classes of Lebesgue measurable subsets of ℝ^D up to null sets, the classes of finite measure being finite and μ the measure, with the support action of a ring without zero divisors (3.6, Checks). With ρ = 1 and W(B) the class of the product of the sides B_i, i ∈ D, this is a board on D: (iii) is `Real.volume_Icc_pi`, and in (iv) the two products meet in a subset of the hyperplane x_i = B_i⁺, a null set.
- The separation must be weak. The halves [0, 1] and [1, 2] of [0, 2] at i ∈ D are separated, and in the Lebesgue board their values meet in ⊥. With strict separation (B_i⁺ < C_i⁻) axiom (iv) would say nothing about adjacent halves, and the splitting of 3.8(a) would not follow.
- The comparison needs positive lengths: for D = {i}, B_i = {0} and C_i = [−1, 1], the open sides ∅ and (−1, 1) are disjoint, but neither box lies before the other.

Status: T1; (b) definitions; the comparison in (a) has no collection proof. Locator: OAI26lib, Ops/Cubes.lean (Apart, Apart.mono, Apart.symm, Apart.irrefl, Apart.ne, Board.W_apart); Ops/Board.lean (Board, W_mono, W_congr, W_eq_bot_of_volume); Ops/Split.lean (W_eq_bot); proved in the collection's Lean development, the comparison excepted.

### 3.8 Splitting and meeting values of a board

Fix a board on D (3.7(b)) with values W, size μ and density ρ; throughout, i ∈ D.

(a) Let B be a box and s, t intervals with s⁺ = t⁻. Then W(B[i↦s ⊔ t]) = W(B[i↦s]) ⊔ W(B[i↦t]). In particular, for reals l ≤ m ≤ r, W(B[i↦[l, r]]) = W(B[i↦[l, m]]) ⊔ W(B[i↦[m, r]]).

(b) For every box B and every real r: W(B↓(i, r)) ≤ W(B), W(B↑(i, r)) ≤ W(B), and W(B↓(i, r)) ⊔ W(B↑(i, r)) = W(B).

(c) Let u be a finite index set, possibly empty, (C_j)_(j∈u) boxes and B a box; joins over the empty set are ⊥. Then W(B) ⊓ ⨆_(j∈u) W(C_j) = ⨆_(j∈u) W(C_j⇂B). Consequences:

- (c1) for boxes B and C, W(B) ⊓ W(C) = W(C⇂B);
- (c2) W(B) ⊓ ⨆_j W(C_j) = ⨆_j (W(B) ⊓ W(C_j));
- (c3) if W(B) ≤ ⨆_j W(C_j), then W(B) = ⨆_j W(B⇂C_j);
- (c4) if W(B) ⊓ W(C_j) = ⊥ for every j ∈ u, then W(B) ⊓ ⨆_j W(C_j) = ⊥.

Route.

- (a) The join of the two values is at most W(B[i↦s ⊔ t]) by monotonicity. The two halves are separated in i, so their values meet in ⊥ (3.7(b)) and μ adds on them (2.5(a)); with μ = ρ·vol_D and 1.3(c) the sizes of the join and of W(B[i↦s ⊔ t]) agree, and the rigidity of 2.5(a) gives equality. The special case uses [l, m] ⊔ [m, r] = [l, r] (1.3(b)).
- (b) The side i of each part lies in B_i or has length 0 (1.3(b)), so each value is below W(B) by monotonicity or is ⊥ by 3.7(c); the join as in (a), with 1.3(c).
- (c) A discarding step. Let f, g be monotone maps on boxes with W(f(E)) ⊔ W(g(E)) = W(E) and W(f(E)) ⊓ W(g(E)) = ⊥ for every box E, and with f(B) = B. Then W(B) ⊓ ⨆_j W(f(C_j)) = W(B) ⊓ ⨆_j W(C_j). Indeed, take a box E ≥ B with every C_j ≤ E (the sidewise hull of B and the C_j). Put x = W(f(E)), y = W(g(E)), z = W(B) and t = ⨆_j W(f(C_j)); then z ≤ x as B = f(B) ≤ f(E), and t ≤ x as f(C_j) ≤ f(E), so 2.5(b) gives z ⊓ (t ⊔ y) = z ⊓ t. Each W(C_j) = W(f(C_j)) ⊔ W(g(C_j)) is at most t ⊔ y, as g(C_j) ≤ g(E); so W(B) ⊓ ⨆_j W(C_j) ≤ W(B) ⊓ t, and the reverse inequality holds as W(f(C_j)) ≤ W(C_j). The step applies to the pair (·↓(i, r), ·↑(i, r)) when B_i⁺ ≤ r, and to the swapped pair when r ≤ B_i⁻, by (b) and 3.7(b). Induct on T ⊆ D, keeping W(B) ⊓ ⨆_j W(F_T(j)) fixed for F_T(j) = mix_T(C_j⇂B, C_j): F_(T∪{i})(j) = (F_T(j)↑(i, B_i⁻))↓(i, B_i⁺). At T = D, F_D(j) and C_j⇂B have the same sides in D, so the same values (3.7(c)), and W(C_j⇂B) ≤ W(B) as C_j⇂B ≤ B (1.3(b)).
- (c1) is u a singleton. (c2) follows from (c) and (c1). (c3): meet W(B) with its bound, then (c2) and (c1). (c4) follows from (c2).

*Needs:* §§1.1, 1.3, 2.5 and 3.7; Mathlib `Finset.sup_le`, `Finset.induction_on`.

**Checks.**

- For u = ∅, (c) reads W(B) ⊓ ⊥ = ⊥.
- In the Lebesgue board, (c1) is the intersection of products of intervals when B and C overlap in every coordinate of D; when they are disjoint in some i ∈ D, C⇂B has a point side there and both sides are ⊥.
- (c2) is a property of board values, not of the lattice: in the subspaces of k² with three lines, ℓ₁ ⊓ (ℓ₂ ⊔ ℓ₃) = ℓ₁, while (ℓ₁ ⊓ ℓ₂) ⊔ (ℓ₁ ⊓ ℓ₃) = 0.
- (a) at [0, 2] = [0, 1] ⊔ [1, 2] in the Lebesgue board on D = {i}: the classes of [0, 1] and [1, 2] join to the class of [0, 2], and the sizes 1 + 1 = 2 agree.

Status: T1. Locator: OAI26lib, Ops/Split.lean (W_split, W_split_seg, W_low_le, W_high_le, W_low_high, the discarding step discard, W_inf_sup_low, W_inf_sup_high, W_inf_sup, W_inf, W_inf_sup_distrib, W_partition, W_disjoint_sup); proved in the collection's Lean development.

### 3.9 Size of disjoint joins and covering by volume

Fix a board on D (3.7(b)) with values W, density ρ and size μ; ι is any index type, u a finite subset of ι, and (C_j) a family of boxes indexed by ι. The family (W(C_j))_(j∈u) is pairwise disjoint in the sense of Mathlib `Set.PairwiseDisjoint`; by `disjoint_iff`, this says that W(C_j) ⊓ W(C_k) = ⊥ for all distinct j, k ∈ u.

(a) If (W(C_j))_(j∈u) is pairwise disjoint, then μ(⨆_(j∈u) W(C_j)) = ρ·Σ_(j∈u) vol_D(C_j). For u = ∅ both sides are 0: the empty join is ⊥ and μ(⊥) = 0.

(b) Let B be a box. Suppose that (W(C_j))_(j∈u) is pairwise disjoint, that W(C_j) ≤ W(B) for every j ∈ u, and that vol_D(B) ≤ Σ_(j∈u) vol_D(C_j). Then W(B) = ⨆_(j∈u) W(C_j). For u = ∅ this gives W(B) = ⊥ whenever vol_D(B) ≤ 0.

Route. The values W(C_j) are finite (3.7(b)). By 3.8(c4), applied to W(C_j) and the family over u∖{j}, each value meets the join of the others in ⊥, so the family is supremum-independent, and the statements on independent families of 2.5(a) apply. (a) Combine with μ(W(C_j)) = ρ·vol_D(C_j) (3.7(b)). (b) As ρ ≥ 0, μ(W(B)) = ρ·vol_D(B) ≤ Σ_(j∈u) μ(W(C_j)), and W(B) is finite; the criterion of 2.5(a) concludes.

*Needs:* §§2.5, 3.7 and 3.8; Mathlib `Set.PairwiseDisjoint`, `disjoint_iff`.

**Checks.**

- Disjointness is needed in (a): for u = {1, 2} and C_1 = C_2 = B with vol_D(B) > 0 and ρ > 0, the join is W(B), of size ρ·vol_D(B), not 2ρ·vol_D(B).
- The route uses that pairwise disjoint board values are supremum-independent (3.8(c4)); for arbitrary elements of a modular lattice this fails, as for the three lines of 𝔽₂² (2.21, Checks).
- (b) at B = [0, 2], C_1 = [0, 1], C_2 = [1, 2] on D = {i}: the values are disjoint by 3.7(c), lie below W(B), and 2 ≤ 1 + 1, so W(B) = W(C_1) ⊔ W(C_2), as in 3.8(a).

Status: T1. Locator: OAI26lib, Ops/Split.lean (size_sup_W, W_cover_volume); proved in the collection's Lean development.

### 3.10 Covering by the interior of a box

Fix a board on D with values W, a box B, a finite index set s and boxes E_j for j ∈ s. Joins over s are ⊥ when s is empty.

(a) Suppose that for each x ∈ ℝ^d with B_i⁻ < x_i < B_i⁺ for all i ∈ D there is j ∈ s with x_i ∈ E_(j,i) for all i ∈ D. Coordinates off D are unconstrained, both in x and in the conclusion. Then W(B) ≤ ⨆_(j∈s) W(E_j).

(b) Suppose that for each x ∈ ℝ^d with pt(x) ≤ B there is j ∈ s with pt(x) ≤ E_j. Then W(B) ≤ ⨆_(j∈s) W(E_j).

Route. (a) Avoidance step: take y ∈ L with W(B) ≰ y, a coordinate i ∈ D and a real r. By 3.8(b), W(B↓(i, r)) ≰ y or W(B↑(i, r)) ≰ y; call that part C. By 1.3(b) its side i lies in B_i or has length 0, and length 0 is excluded by 3.7(c), so C ≤ B; by 1.3(a), C_i⁺ ≤ r or r ≤ C_i⁻. Iteration: induct over a finite set of cuts (`Finset.induction_on`), skipping the cuts at coordinates off D; at each cut (i, r) with i ∈ D the avoidance step is applied to the box reached after the earlier cuts, whose successor is below it, so the cuts already made stay respected. This gives C ≤ B with W(C) ≰ y and C_i⁺ ≤ r or r ≤ C_i⁻ for every cut (i, r) with i ∈ D. Conclusion: suppose W(B) ≰ y for y the join, and cut at both endpoints of each E_(j,i) with j ∈ s and i ∈ D. Every side of C in D has positive length (3.7(c)), so the midpoint x of C lies in the open sides of C in D, hence in those of B. The hypothesis gives j; from x_i ∈ E_(j,i) and the two cuts at the ends of E_(j,i), C_i ⊆ E_(j,i) for i ∈ D. Then 3.7(b) and `Finset.le_sup_of_le` give W(C) ≤ y, a contradiction. (b) Check the hypothesis of (a): given x with B_i⁻ < x_i < B_i⁺ for all i ∈ D, let x′ equal x on D and B_i⁻ off D; then pt(x′) ≤ B, so the hypothesis of (b) gives j with pt(x′) ≤ E_j, whence x_i ∈ E_(j,i) for i ∈ D.

*Needs:* §§1.3, 3.7 and 3.8; Mathlib `Finset.induction_on`, `Finset.le_sup_of_le`.

**Checks.**

- Only the coordinates of D count in (a). In d = {1, 2} with D = {1}, B = ([0, 1], [0, 1]) and E_1 = ([0, 1], {5}), no point of B lies in E_1, so (b) does not apply, but the hypothesis of (a) holds, and indeed W(B) = W(E_1) by 3.7(c).
- For D = ∅ the hypothesis of (a) asks only that s be nonempty, and the conclusion holds because W is then constant (3.7(c)).
- (a) asks x_i ∈ E_(j,i) for the closed sides: with D = {i}, B_i = [0, 2], E_(1,i) = [0, 1] and E_(2,i) = [1, 2], the interior point 1 lies in no open side (0, 1) or (1, 2), so a form of (a) with open sides of the E_j would not apply to this cover, while (a) gives W(B) ≤ W(E_1) ⊔ W(E_2).

Status: T1. Locator: OAI26lib, Ops/OpsCover.lean (W_avoid_one, W_avoid, W_cover_open, W_cover); proved in the collection's Lean development.

### Examples

- The gauges of submodules of finite length with the length, and of finite-dimensional subspaces under End_k(V) with the dimension.
- The Lebesgue board on finite D, with density ρ and the support action of a ring without zero divisors.
- The splitting of [0, 2] into [0, 1] and [1, 2], and the meet of two overlapping and of two disjoint boxes.

### Dependencies

3.6 needs 2.5. 3.7 needs 1.2, 2.5 and 3.6. 3.8 needs 1.1, 1.3, 2.5 and 3.7. 3.9 needs 2.5, 3.7 and 3.8. 3.10 needs 1.3, 3.7 and 3.8.

## Layer 4: Shift bounds and freezing

This layer measures how far a ring element moves board values, by the shift of a box, with the rules of degrees on a filtration, and it freezes a board on D to a board on a smaller set of coordinates.

### 4.11 Shift bounds

Fix a ring A, a lattice L with ⊥, and a board on a finite set D of coordinates of d, with action a·y, size μ and values W.

(a) Definition. An element a ∈ A *has shift* C, for a box C over d, if a·W(B) ≤ W(B + C) for every box B.

(b) Degree bounds on a filtration (general statement). Let P be an ordered commutative monoid, M a lattice with ⊥, and F : P → M monotone. A monotone map T : M → M *has degree at most* c ∈ P if T(F(p)) ≤ F(p + c) for every p ∈ P. Rules: the identity has degree at most 0, and the constant map ⊥ has degree at most every c; degree at most c and c ≤ c′ give degree at most c′; S of degree at most c and T of degree at most c′ give S∘T of degree at most c + c′; S and S′ of degree at most c and T(y) ≤ S(y) ⊔ S′(y) for every y give T of degree at most c.

Instance: P the boxes (1.1(a)), F = W and T = (y ↦ a·y); a has shift C exactly when T has degree at most C. Hence, for a, a′ ∈ A and boxes B, C: 0 has shift B for every B, and 1 has shift 0 = pt(0); shift B and B ≤ C give shift C; a of shift B and a′ of shift C give aa′ of shift B + C; if a and a′ both have shift B, so do a + a′ and −a.

(c) Let x ∈ ℝ^d. If a is a unit with shift pt(x), then a·W(B) = W(B + pt(x)) for every box B (so a·W(B) = W(B) if x = 0). If u is a unit with shift pt(x), then u⁻¹ has shift pt(−x), and uⁿ has shift pt(n·x) for every n ∈ ℤ.

(d) If a has shift B and has shift C, then a has shift B⇂C.

Route. (b) F and S are monotone, and p + c ≤ p + c′; for S∘T, S(T(F(p))) ≤ S(F(p + c′)) ≤ F(p + c′ + c); for the last rule use `sup_le`. The instance: boxes form an ordered commutative monoid (1.1(a)), W is monotone (3.7(c)) and y ↦ a·y is monotone (3.6(b)); 0·y = ⊥, 1·y = y, (aa′)·y = a·(a′·y), (a + a′)·y ≤ a·y ⊔ a′·y and (−a)·y = a·y (3.6(a)). (c) a·W(B) ≤ W(B + pt(x)), both are finite, and their sizes agree: μ(a·W(B)) = μ(W(B)) (3.6(b)) = ρ·vol_D(B) = ρ·vol_D(B + pt(x)) (1.2(b)) = μ(W(B + pt(x))); the rigidity of 2.5(a) gives equality. Inverse: the first assertion at B + pt(−x) gives u·W(B + pt(−x)) = W(B), and applying u⁻¹ (3.6(a), (b)) gives u⁻¹·W(B) = W(B + pt(−x)). Powers: `Int.induction_on` and `zpow_add`, from the shift 0 of u⁰ = 1, with the product rule of (b) for u in the upward step and for u⁻¹ in the downward step. (d) a·W(E) ≤ W(E + C) ⊓ W(E + B) = W((E + B)⇂(E + C)) by 3.8(c1), and (E + B)⇂(E + C) ≤ E + (B⇂C) by 1.3(b), item 8, applied side by side; conclude by 3.7(c).

*Needs:* §§1.1, 1.2, 1.3, 2.5, 3.6, 3.7 and 3.8; Mathlib `sup_le`, `Int.induction_on`, `zpow_add`.

**Checks.**

- (b) for P = ℕ, M the subsets of ℕ and F(p) = {0, …, p}: the map X ↦ X + 1 has degree at most 1, its square degree at most 2, and the constant map ∅ every degree.
- (d) sharpens two shifts: on one coordinate, the shifts [0, 2] and [1, 3] give the shift [0, 2]⇂[1, 3] = [1, 2].
- (c) at x = 0: a unit with shift 0 fixes every value, a·W(B) = W(B).
- (c) needs a unit: 0 has every shift, in particular pt(x), yet 0·W(B) = ⊥ ≠ W(B + pt(x)) whenever ρ·vol_D(B) > 0.

Status: T1; the definition and rules of (b) for a general filtration F : P → M are a general statement without collection proof. Locator: OAI26lib, Ops/Board.lean (Board.Bounds, bounds_zero, bounds_one, Bounds.mono, Bounds.mul, Bounds.add, Bounds.neg, Bounds.push_point, Bounds.push_eq); Ops/OpsCover.lean (Board.Bounds.clip, Board.Bounds.inv, Board.Bounds.zpow); proved in the collection's Lean development, the general form of (b) excepted.

### 4.12 Freezing coordinates of a board

(a) Let b be a board on D with density ρ and values W, let T ⊆ D and let F be a box. The board *frozen at F on T* is the board on T with the same gauge (finite elements, size μ, action of A), density ρ·vol_(D∖T)(F) and values W′(B) = W(mix_T(B, F)). It satisfies the axioms of 3.7(b):

- ρ·vol_(D∖T)(F) ≥ 0;
- W′ is monotone in the sides in T;
- every W′(B) is finite;
- μ(W′(B)) = ρ·vol_(D∖T)(F)·vol_T(B);
- W′(B) ⊓ W′(C) = ⊥ when B lies before C in a coordinate of T.

(b) Let T ⊆ D and F be a box. If a has shift C for b, and C_i = {0} for every i ∉ T, then a has shift C for the board frozen at F on T.

Route. (a) Nonnegativity: ρ ≥ 0 and vol_(D∖T)(F) ≥ 0 (1.2(b)). Monotonicity: in T the sides of mix_T(B, F) are those of B, and in D∖T they are those of F; apply the monotonicity axiom of b. Finiteness: as for b. Size: the size axiom of b and vol_D(mix_T(B, F)) = vol_T(B)·vol_(D∖T)(F) (1.2(c)). Separation: a coordinate of T lies in D, and mix_T keeps the sides in T, so the separation axiom of b applies. (b) Sidewise, mix_T(B + C, F) = mix_T(B, F) + C, because C is {0} off T; apply the shift of a for b at the box mix_T(B, F).

*Needs:* §§1.1, 1.2, 3.7 and 4.11.

**Checks.**

- T = D: the frozen board has density ρ·vol_∅(F) = ρ and values W(mix_D(B, F)) = W(B) (3.7(c)); it is b.
- T = ∅: the frozen board on ∅ has the constant value W(F) and density ρ·vol_D(F), and μ(W(F)) = ρ·vol_D(F)·vol_∅(B) = ρ·vol_D(F), as the size axiom requires.
- (b) at C = 0: an element with shift 0 for b has shift 0 for every frozen board of b.

Status: T1. Locator: OAI26lib, Ops/Board.lean (Board.freeze, freeze_gauge, freeze_density, freeze_W, Bounds.freeze); proved in the collection's Lean development.

### Examples

- In the Lebesgue board, with the support action: every nonzero element has shift 0, and 0 has every shift.
- Freezing the Lebesgue board on D = {1, 2} at F on T = {1}: the board on {1} with density |F_2| and values the classes of the rectangles B_1 × F_2.

### Dependencies

4.11 needs 1.1, 1.2, 1.3, 2.5, 3.6, 3.7 and 3.8. 4.12 needs 1.1, 1.2, 3.7 and 4.11.

## Layer 5: Presentations, models and unit certificates

This layer presents a commutative family of operators by letters, each with a shift box, and polynomial equations among them; it realises a presentation on a finite set of coordinates by a board and a ring homomorphism, and it proves that polynomials with a unit certificate act by units and that point letters act as translations of board values.

### 5.13 Presentations and restriction to supported letters

(a) Definition. A *presentation* P over d consists of a type of letters ℓ, each with a *shift* σ(ℓ), a box over d, and an index type of equations e, each with a polynomial r_e ∈ ℚ[P] and a finite set U_e of *used letters* containing every variable of r_e (Mathlib `MvPolynomial.vars`); U_e may be larger than the set of variables, after cancellation. Letters and equations need not be finite in number.

(b) For a finite set D of coordinates:

- a letter ℓ is *supported in* D if the support of its shift lies in D, the support being taken with the point interval {0} as zero (Mathlib `Function.support`); by `Function.support_subset_iff'`, this means σ(ℓ)_i = {0} for every i ∉ D;
- an equation e is supported in D if every letter of U_e is supported in D;
- p, q ∈ ℚ[P] are *related on* D if some equation e supported in D has r_e = p − q exactly (no closure under the ideal generated by the equations).

If D ⊆ T, each notion on D implies the same notion on T. For finite d every letter and every equation is supported in univ. If e is supported in D, every variable of r_e is supported in D.

(c) Restriction to the letters supported in D is Tau Ceti `MvPolynomial.restrictVars` over ℚ, with s the set of these letters: the ℚ-algebra endomorphism of ℚ[P] sending each letter supported in D to itself and every other letter to 0. If every variable of p is supported in D, this restriction fixes p (Tau Ceti `MvPolynomial.restrictVars_eq_self_iff`, with Mathlib `MvPolynomial.mem_supported`); in particular it fixes r_e for every equation e supported in D.

(d) Coefficients in a commutative ring (general statement). Let k be a commutative ring. A presentation over d with coefficients in k is defined as in (a) with r_e ∈ k[P]; the notions of (b) and the statements of (b) and (c) hold verbatim, with restriction Tau Ceti `MvPolynomial.restrictVars` over k. The presentations of (a) are those with k = ℚ.

Route. (b): i ∉ T gives i ∉ D; for finite d no coordinate lies outside univ; the variables of r_e lie in U_e. (c): the restriction and the identity are algebra maps agreeing on the constants and on the variables of p, hence on p (Mathlib `MvPolynomial.hom_congr_vars`, the route of the cited Tau Ceti statement); for r_e use (b). (d): no step uses a property of ℚ.

*Needs:* §1.1; Mathlib `MvPolynomial`, `MvPolynomial.vars`, `MvPolynomial.mem_supported`, `MvPolynomial.hom_congr_vars`, `Function.support`, `Function.support_subset_iff'`; Tau Ceti `MvPolynomial.restrictVars`, `MvPolynomial.restrictVars_eq_self_iff`.

**Checks.**

- The used letters matter: the equation r_e = ℓ − ℓ = 0 with U_e = {ℓ} has no variables, yet it is supported in D only when ℓ is.
- Relations are not closed under the ideal: with the single equation r = ℓ − 1, the polynomials ℓ² and 1 are related on no D, although ℓ² − 1 lies in the ideal generated by r.
- Restriction kills unsupported letters: for ℓ₁ supported in D and ℓ₂ not, ℓ₁ℓ₂ + ℓ₁ restricts to ℓ₁.

Status: T1; (a) definitions; (d) a general statement without collection proof. Locator: OAI26lib, Ops/Presentation.lean (Presentation, Poly, Live, EqLive, Relates, live_univ, eqLive_univ, Live.mono, EqLive.mono, Relates.mono, EqLive.vars, mask, mask_X, mask_X_dead, mask_eq_self, mask_rel); proved in the collection's Lean development over ℚ.

### 5.14 Models of a presentation

(a) Definition. Let P be a presentation over d (5.13(a)), D a finite set of coordinates, A a ring and L a lattice with ⊥. A *model* of P on D is a board on D over A and L (3.7(b)) together with a ring homomorphism φ : ℚ[P] → A such that φ(r_e) = 0 for every equation e supported in D, and φ(ℓ) has shift σ(ℓ) for the board (4.11(a)) for every letter ℓ supported in D. Consequences: if p and q are related on D (5.13(b)), then φ(p) = φ(q); and φ(p) and φ(q) commute in A for all p, q ∈ ℚ[P], since ℚ[P] is commutative and a multiplicative homomorphism preserves commutation (Mathlib `Commute.all`, `Commute.map`).

(b) Let T ⊆ D and F be a box. The *frozen model* on T consists of the frozen board of 4.12(a), built from T and F, together with the same φ. It is a model of P on T.

(c) Coefficients in a commutative ring (general statement). For a commutative ring k and a presentation with coefficients in k (5.13(d)), a model on D is a board on D with a ring homomorphism φ : k[P] → A satisfying the same two conditions; (a) and (b) hold verbatim. The models of (a) are those with k = ℚ.

Route. (a) A relation on D supplies an equation e supported in D with r_e = p − q, and φ(p) − φ(q) = φ(p − q) = 0 (`map_sub`). (b) An equation or letter supported in T is supported in D (5.13(b)), so φ kills such an equation, and for such a letter ℓ, φ(ℓ) has shift σ(ℓ) on the board on D; as ℓ is supported in T, σ(ℓ) is {0} off T, and 4.12(b) carries the shift to the frozen board. (c): no step uses a property of ℚ.

*Needs:* §§3.7, 4.11, 4.12 and 5.13; Mathlib `map_sub`, `Commute.all`, `Commute.map`.

**Checks.**

- A ring homomorphism from ℚ[P] to a nonzero ring A makes A a ℚ-algebra: there is none to 𝔽₂ or to ℤ, as 2 is invertible in ℚ. So a model in the sense of (a) needs a ring in which every nonzero integer is invertible, or the zero ring, while (c) with k = ℤ allows every ring.
- A presentation without letters and equations has ℚ[P] = ℚ; then a model on D is any board on D over a ℚ-algebra A, with φ the structure map.

Status: T1; (a) and (b) definitions with their consequences; (c) a general statement without collection proof. Locator: OAI26lib, Ops/Board.lean (Model, Model.eval_eq, Model.commute, Model.freeze, freeze_board, freeze_eval); proved in the collection's Lean development over ℚ.

### 5.15 Unit certificates and point letters

(a) Definition. Let P be a presentation and D a finite set of coordinates. The *unit certificates* on D form the smallest set of polynomials in ℚ[P] with these four properties: 1 is certified; if f is related to g on D (5.13(b)) and g is certified, then f is certified; if f and g are certified, so is fg; if fg is certified, so is f.

(b) Let A be a ring, not necessarily commutative, and L a lattice with ⊥. Let a model of P on D with homomorphism φ be given (5.14(a)), let T ⊆ D, and let p have a unit certificate on T. Then φ(p) is a unit of A.

(c) Definition. A *system of point letters* for P assigns to each coordinate i and each real a a letter λ(i, a) such that σ(λ(i, a)) = e_i({a}) and the polynomial λ(i, a) has a unit certificate on {i}. For i ∈ D, the letter λ(i, a) is supported in D.

(d) Let a system of point letters, a model on D as in (b), a coordinate i ∈ D and a real a be given. Then φ(λ(i, a)) is a unit of A, and φ(λ(i, a))·W(B) = W(B + e_i({a})) for every box B.

(e) Coefficients in a commutative ring (general statement). For a commutative ring k, (a)–(d) hold verbatim for presentations with coefficients in k (5.13(d)) and models with φ : k[P] → A (5.14(c)).

Route. (b) Induction on the certificate. For 1: φ(1) = 1 (`map_one`, `isUnit_one`). For a relation on T: it is a relation on D (5.13(b)), so φ(f) = φ(g) (5.14(a)). For products: `map_mul`, and a product of units is a unit. For a left factor: φ(fg) = φ(f)φ(g) is a unit and φ(f), φ(g) commute (5.14(a)), so φ(f) is a unit (Mathlib `Commute.isUnit_mul_iff`). (c) For a coordinate j ∉ D, j ≠ i, so the side of e_i({a}) at j is {0}. (d) The unit property is (b) with T = {i} ⊆ D. Next, e_i({a}) = pt(x) with x_i = a and x_j = 0 for j ≠ i; the letter is supported in D by (c), so φ(λ(i, a)) has shift pt(x) by 5.14(a), and 4.11(c) concludes. (e): no step uses a property of ℚ.

*Needs:* §§1.1, 4.11, 5.13 and 5.14; Mathlib `map_one`, `map_mul`, `isUnit_one`, `IsUnit.mul`, `Commute.isUnit_mul_iff`.

**Checks.**

- A system of point letters exists for the presentation with letters λ(i, a), shifts e_i({a}), and equations λ(i, a)·λ(i, −a) − 1 with used letters {λ(i, a), λ(i, −a)}: the equation is supported in {i}, so λ(i, a)·λ(i, −a) is related to the certified 1 on {i}, hence certified, and λ(i, a) is certified as a factor.
- The factor rule is what certifies letters. Without it, in the presentation above, every polynomial obtained from 1 by relations and products maps to 1 in the quotient of ℚ[P] by the equations, while λ(i, a) maps to an element different from 1; so no letter would be certified. Without equations, the certified polynomials are exactly the nonzero rationals, as ℚ[P] is a domain.
- The factor step needs commutation. On the sequences k^ℕ, the left shift L and the right shift R satisfy L∘R = 1, but L is not invertible; in (b), φ(f) and φ(g) commute, and then a unit product has unit factors.

Status: T1; (a) and (c) definitions; (e) a general statement without collection proof. Locator: OAI26lib, Ops/Axis.lean (Presentation.UnitCert, UnitCert.eval, Points, Points.live_point, Points.isUnit_point, Points.push_point); proved in the collection's Lean development over ℚ.

### Examples

- The presentation of point letters with the inverse equations λ(i, a)·λ(i, −a) = 1, with its unit certificates.
- A model over ℚ-algebras: any board over a ℚ-algebra A with the presentation without letters.

### Dependencies

5.13 needs 1.1. 5.14 needs 3.7, 4.11, 4.12 and 5.13. 5.15 needs 1.1, 4.11, 5.13 and 5.14.

## Layer 6: Meshes and cubical subdivisions

This layer filters commutative ℚ-algebras by boxes and defines translation systems on a mesh; it tiles board values by mesh cells, with windows of mesh addresses, subdivides translated axis-aligned cubes in the coordinates of D, and erodes boxes to inner parallel bodies with margins.

### 6.16 Box filtrations and translation systems

(a) Definition. Let R be a commutative ring with a ℚ-algebra structure. A *box filtration* on R (boxes over d) is a relation "x has box B", for x ∈ R and B a box, with these properties: 0 has every box; the image of each rational q has box 0; if x and y have box B, so does x + y; if x has box B and y has box C, then xy has box B + C; if x has box B and B ≤ C, then x has box C; if x has box B and has box C, then x has box B⇂C. The sets F_B of elements with box B are then ℚ-submodules, increasing in B, with 1 ∈ F_0 and F_B·F_C ⊆ F_(B+C): a family as in Mathlib `SetLike.GradedMonoid` for the ordered monoid of boxes that is moreover increasing, with the extra condition F_B ∩ F_C ⊆ F_(B⇂C). Consequences: 1 has box 0; if x and y have box B, so do qx (q ∈ ℚ), −x and x − y; if x has box B, xⁿ has box n·B for every n ∈ ℕ (Mathlib `SetLike.pow_mem_graded`); finite sums of elements of F_B lie in F_B (`AddSubmonoid.sum_mem`); and a finite product of elements g_j with boxes D_j has box Σ_j D_j (`SetLike.prod_mem_graded`; the empty product is 1, of box 0).

(b) Fix a box filtration and a natural number N (no positivity assumed). For a ∈ ℤ^d, the *location* of a at mesh N is loc_N(a) = (a_i/N)_i ∈ ℝ^d, which is 0 when N = 0. A *translation system* at mesh N is a map z from ℤ^d to R with z(0) = 1, z(a + b) = z(a)z(b), and z(a) of box pt(loc_N(a)) for every address a. Then z is a homomorphism from ℤ^d to the multiplicative monoid of R, and each z(a) is a unit with inverse z(−a).

Route. (a) 1 is the image of the rational 1. qx is the product of the rational q, of box 0, and x, and 0 + B = B. −x is the case q = −1, and x − y = x + (−y). (b) z(a)z(−a) = z(0) = 1; this is the instance of Mathlib `AddChar.val_isUnit` (and `MonoidHom.toHomUnits`) for the additive character z of the group ℤ^d.

*Needs:* §§1.1 and 1.3; Mathlib `SetLike.GradedMonoid`, `SetLike.pow_mem_graded`, `SetLike.prod_mem_graded`, `AddSubmonoid.sum_mem`, `AddChar`, `AddChar.val_isUnit`, `MonoidHom.toHomUnits`.

**Checks.**

- The support filtration. On the monoid algebra R = ℚ[ℝ^d] (Mathlib `AddMonoidAlgebra`), let x have box B when the support of x lies in the point set of B. This is a box filtration: products have support in the sums of supports, and the point set of B + C is the set of sums (1.1(c)(iv)); the point sets of B and C meet in the point set of B⇂C when they meet, and otherwise only x = 0 has both boxes. The basis elements at loc_N(a) form a translation system at mesh N.
- N = 0: loc_0(a) = 0, so a translation system at mesh 0 has all its values of box 0; in the support filtration the map z(a) = 1 is one.
- The clamp axiom is a real condition: for nonempty d, the relation "x has box B when x is a constant or |B_i| ≥ 1 for every i" on ℚ[ℝ^d] satisfies the other five properties but not this one: a nonconstant x has the boxes with all sides [0, 1] and with all sides [1, 2], whose clamp has point sides.

Status: T1; (a) and (b) definitions with their consequences. Locator: OAI26lib, Ops/Cells.lean (Filtration, Filtration.one, Has.mono, Has.add, Has.mul, Has.smul, Has.neg, Has.sub, Has.pow, Has.clip, Filtration.sum, Filtration.prod, loc, loc_zero, loc_add, loc_neg, Step, Step.zHom, Step.unit, Step.isUnit); proved in the collection's Lean development.

### 6.17 Mesh tiles, windows and the tiling of a board value

N and m are natural numbers, and loc_N is as in 6.16(b); items without N > 0 hold for every N.

(a) ⊡(x) is the box with side [−x, x] at each coordinate ({−x} if x < 0); for x ≥ 0 and finite d its point set is the closed ball of radius x about 0 for the sup metric (Mathlib `Metric.closedBall`, `closedBall_pi`). ⊡_N(m) = ⊡(m/N). An address a ∈ ℤ^d is *m-small* if |a_i| ≤ m for every i, that is, if its sup norm is at most m (for finite d, a ∈ `Metric.closedBall` 0 m). For finite d, Adr_m = {a : a_i ∈ [−m, m] for every i} (Mathlib `Finset.Icc`, `Fintype.piFinset`); a ∈ Adr_m exactly when a is m-small, and [−m, m] ∩ ℤ has 2m + 1 elements.

(b) For x, y ≥ 0: ⊡(x) + ⊡(y) = ⊡(x + y); pt(z) ≤ ⊡(x) exactly when |z_i| ≤ x for every i; ⊡(x) ≤ ⊡(y) if x ≤ y; 0 ≤ ⊡(x) and □(x) ≤ ⊡(x). Also ⊡(0) = 0, ⊡_N(0) = 0, 0 ≤ ⊡_N(m), ⊡_N(m) + ⊡_N(n) = ⊡_N(m + n), and ⊡_N(m) ≤ ⊡_N(n) if m ≤ n. For N > 0, any d and natural n, ⊡_N(nN) = ⊡(n). For finite d, every box B has B ≤ ⊡(n) for some natural n, so B ≤ ⊡_N(nN) if N > 0. For N > 0, pt(loc_N(a)) ≤ ⊡_N(m) exactly when a is m-small. 0 is m-small; if a is m-small and b is n-small, a + b is (m + n)-small; if a is m-small, −a is m-small and a is n-small for n ≥ m.

(c) I_N(k) = [k/N, (k + 1)/N] for k ∈ ℤ, and Tile_N(a) has side I_N(a_i) at i (for N > 0 and finite d, the closure of Mathlib `BoxIntegral.unitPartition.box` N a). The *index* of a real x is ⌊Nx⌋ (Mathlib `Int.floor`), and coordinatewise on ℝ^d (for finite d and N > 0, compare Mathlib `ZSpan.floor` in the basis (e_i/N)). R_N(s) is the set of integers from ⌊Ns⁻⌋ to ⌊Ns⁺⌋; for finite d, R_N(B) = {a : a_i ∈ R_N(B_i) for every i} (Mathlib `Fintype.piFinset`).

(d) For any N: I_N(k)⁺ ≤ I_N(l)⁻ if k < l; Tile_N(a) = pt(loc_N(a)) + Tile_N(0) and Tile_N(a) + pt(loc_N(−a)) = Tile_N(0); Tile_N(0) = □(1/N) ≤ ⊡_N(1); x ↦ ⌊Nx⌋ is monotone; x ∈ s gives ⌊Nx⌋ ∈ R_N(s), and for finite d, pt(x) ≤ B gives (⌊Nx_i⌋)_i ∈ R_N(B); #R_N(s) ≤ N|s| + 2, and #R_N(B) = ∏_i #R_N(B_i).
For N > 0 (Mathlib `Int.gc_coe_floor`, `Int.floor_lt`, `Int.floor_intCast`, through x ↦ Nx): k ≤ ⌊Nx⌋ exactly when k/N ≤ x; ⌊Nx⌋ ≤ k exactly when x < (k + 1)/N; ⌊N(k/N)⌋ = k; x ∈ I_N(⌊Nx⌋) and pt(x) ≤ Tile_N((⌊Nx_i⌋)_i); k ∈ R_N(s) exactly when s⁻ < (k + 1)/N and k/N ≤ s⁺, and then s⇂I_N(k) ⊆ s and I_N(k) ⊆ s + [−1/N, 1/N]; s ⊆ [−m/N, m/N] gives R_N(s) ⊆ [−m, m]; and for finite d, a ∈ R_N(B) gives B⇂Tile_N(a) ≤ B, Tile_N(a) ≤ B + ⊡_N(1), and a m-small if B ≤ ⊡_N(m).

(e) Let d be finite, A a ring, L a lattice with ⊥ and W a board on univ.

- (1) If N > 0, W(B) = ⨆_(a∈R_N(B)) W(B⇂Tile_N(a)) for every box B.
- (2) For any N and a ≠ b, W(Tile_N(a)) ⊓ W(Tile_N(b)) = ⊥.
- (3) If N > 0, W(Tile_N(0) + ⊡_N(m)) ≤ ⨆_(a∈Adr_m) W(Tile_N(a)).

(f) Tiling on a finite set of coordinates of any type (general statement). Let d be any type, D finite, W a board on D, and N a natural number. For a : D → ℤ, let T_a(B) be the box with side B_i⇂I_N(a_i) at i ∈ D and B_i off D, and Tile^D_N(a) the box with side I_N(a_i) at i ∈ D and {0} off D; let R^D_N(B) = {a : D → ℤ : a_i ∈ R_N(B_i) for every i ∈ D} and Adr^D_m = {a : D → ℤ : |a_i| ≤ m for every i ∈ D}, finite sets (Mathlib `Fintype.piFinset` over D). For a box E, let E^D = mix_D(E, 0).

- (1) If N > 0, W(B) = ⨆_(a∈R^D_N(B)) W(T_a(B)) for every box B.
- (2) For any N, if a ≠ b in D → ℤ and the sides in D of B and C are I_N(a_i) and I_N(b_i), then W(B) ⊓ W(C) = ⊥.
- (3) If N > 0, W((Tile_N(0) + ⊡_N(m))^D) ≤ ⨆_(a∈Adr^D_m) W(Tile^D_N(a)).

For finite d and D = univ, (f) is (e): T_a(B) = B⇂Tile_N(a), R^univ_N(B) is R_N(B), Tile^univ_N(a) = Tile_N(a) and Adr^univ_m = Adr_m.

Route. (b) Sums sidewise (1.1(c)(i)); endpoint comparisons; for finite d, a bound by ⊡(n) from the finitely many endpoints (as in Mathlib `Bornology.IsBounded.subset_closedBall`) and `exists_nat_gt`. (d) Endpoint arithmetic, the floor characterisation and monotonicity; the counts by Mathlib `Int.card_Icc_of_le` and `Fintype.card_piFinset`. (e) is (f) at D = univ. (f)(1): the inequality ≥ holds since T_a(B) ≤ B for a ∈ R^D_N(B) by (d), with monotonicity (3.7(c)). For ≤ apply 3.10(b): for x with pt(x) ≤ B, put a_i = ⌊Nx_i⌋ for i ∈ D; then a ∈ R^D_N(B) by (d), and x_i is a common point of B_i and I_N(a_i), so it lies in their clamp (1.3(b), item 3), whence pt(x) ≤ T_a(B). (f)(2): some i ∈ D has a_i ≠ b_i, say a_i < b_i up to symmetry; then I_N(a_i)⁺ ≤ I_N(b_i)⁻ by (d), and 3.7(c) applies. (f)(3): by 3.10(a), as a point x with −m/N < x_i < (m + 1)/N for i ∈ D has a_i = ⌊Nx_i⌋ in [−m, m] and x_i ∈ I_N(a_i) by (d).

*Needs:* §§1.1, 1.3, 2.4, 3.7, 3.10 and 6.16; Mathlib `Metric.closedBall`, `closedBall_pi`, `Finset.Icc`, `Fintype.piFinset`, `Int.floor`, `Int.gc_coe_floor`, `Int.floor_lt`, `Int.floor_intCast`, `Int.card_Icc_of_le`, `Fintype.card_piFinset`, `exists_nat_gt`.

The comparisons use Mathlib `BoxIntegral.unitPartition.box`, `ZSpan.floor` and `Bornology.IsBounded.subset_closedBall`.

**Checks.**

- #R_N(s) ≤ N|s| + 2 is attained up to one: for s = [0, 1] and N = 2, R_2(s) = {0, 1, 2}, of 3 ≤ 4 elements; the index 2 comes from the cell [1, 3/2], which meets s only at 1, and s⇂I_2(2) = {1} has value ⊥ in (e)(1).
- The window Tile_N(0) + ⊡_N(m) has sides [−m/N, (m + 1)/N]; for N = 1 and m = 1 the interior floors are −1, 0 and 1, the 2m + 1 = 3 addresses of [−1, 1].
- The floor, not truncation: x = −1/2 and N = 1 give the index −1 and x ∈ I_1(−1) = [−1, 0], while truncation gives 0 and x ∉ [0, 1].
- At N = 0 every cell is {0} and every tile is 0; (e)(2) holds because all tiles have volume 0 on a nonempty d, and for d = ∅ there is only one address.
- At D = ∅ in (f), R^∅_N(B) has one element, T of it is B, and (f)(1) reads W(B) = W(B).

Status: T1; (f) a general statement without collection proof, whose case D = univ for finite d is (e). Locator: OAI26lib, Ops/Cells.lean (Box.ball, le_ball, point_le_ball, ball_mono, ball_nonneg, cube_le_ball, ball_add, exists_le_ball, window and its lemmas, SmallAddr and its lemmas, slots, addresses, cell, tile, tile_zero, tile_loc, tile_sub_loc, tile_zero_le, index and its lemmas, rangeCells, card_rangeCells, rangeCells_slots, idx, rangeTiles, card_rangeTiles, clip_tile_le, tile_near, smallAddr_of_range, Board.W_tiles, Board.W_tile_sep, Board.W_window); proved in the collection's Lean development, (f) excepted.

### 6.18 Cubical subdivision of a translated axis-aligned cube

(a) For finite D and real s, Q_D(s) = mix_D(□(s), 0) has side [0, s] at i ∈ D ({0} if s < 0) and {0} off D: the cube [0, s]^D extended by zero. For one coordinate and s ≥ 0, its point set is the image of [0, s] under the update of 0 at that coordinate (Mathlib `Set.image_update_Icc`, whose interval is empty for s < 0). For n natural and v : D → {0, …, n − 1}, the corner v·s ∈ ℝ^d is v_i·s at i ∈ D and 0 off D. Q_D(s, x) = Q_D(s) + pt(x). For s ≥ 0, vol_D(Q_D(s)) = vol_D(Q_D(s, x)) = s^|D|, in agreement with `Real.volume_Icc_pi` on [0, s]^D. Q_D(0) = 0, 0 ≤ Q_D(s), Q_D is monotone in s, and for s, t ≥ 0, Q_D(s) + Q_D(t) = Q_D(s + t) and Q_D(s, x) + Q_D(t, y) = Q_D(s + t, x + y).

(b) Let s ≥ 0, n natural and x ∈ ℝ^d. For each v, Q_D(s, v·s + x) ≤ Q_D(ns, x); for v ≠ w, Q_D(s, v·s + x) and Q_D(s, w·s + x) are separated by a coordinate hyperplane in D. Comparison: for s > 0 and n ≥ 1, their sides in D are the closures of the pieces of the equally spaced cutting of Q_D(ns, x) in the coordinates of D (compare Mathlib `BoxIntegral.Prepartition.splitMany`).

(c) For a board on D, n natural, s ≥ 0 and x ∈ ℝ^d, W(Q_D(ns, x)) = ⨆_v W(Q_D(s, v·s + x)) over all v : D → {0, …, n − 1}; at x = 0, W(Q_D(ns)) = ⨆_v W(Q_D(s) + pt(v·s)). For n = 0 and D ≠ ∅ both sides are ⊥.

(d) For reals e > 0 and r > 0 there are a real s with 0 < s ≤ e and a natural n with n·s = r.

Route. (a) Sidewise, with 1.1 and 1.2(b). (b) Multiply by s the bound v_i + 1 ≤ n, respectively v_i + 1 ≤ w_i for some i with v_i < w_i (swap v and w otherwise). (c) 3.9(b): containment from (b) and 3.7(b); disjointness from (b) and 3.7(c); volume (ns)^|D| = n^|D|·s^|D|, the number of maps v being n^|D| (Mathlib `Fintype.card_fun`); x = 0 is an instance. (d) s = r/n with n from `exists_nat_gt` applied to r/e.

*Needs:* §§1.1, 1.2, 2.4, 3.7 and 3.9; Mathlib `Fintype.card_fun`, `exists_nat_gt`.

The comparisons use Mathlib `Set.image_update_Icc`, `BoxIntegral.Prepartition.splitMany` and `Real.volume_Icc_pi`.

**Checks.**

- n = 2, D = {1, 2}, s = 1, x = 0: the four unit squares with corners (0, 0), (1, 0), (0, 1), (1, 1) have values joining to W([0, 2]²), and any two of them are separated, those sharing an edge weakly.
- n = 0 and D ≠ ∅: there is no map D → {0, …, −1}, so the right side is the empty join ⊥, and Q_D(0, x) = pt(x) has vol_D = 0, so the left side is ⊥ too. For D = ∅ there is one map, and both sides are W(pt(x)).
- (d) at e = 1 and r = 3: `exists_nat_gt` gives n = 4, and s = 3/4.

Status: T1. Locator: OAI26lib, Ops/Cubes.lean (patch, patch_at, patch_off, patch_vol, patch_zero, patch_nonneg, patch_mono, patch_add_patch, corner, tile_le, tile_width, Board.cell, cell_vol, cell_add, step_le, separated, W_children, W_tiled); proved in the collection's Lean development, the comparisons excepted.

### 6.19 Inner parallel bodies and inner margins

(a) For finite D, a real η and a box B, the *inner parallel body* (erosion) of B by η on D, B⊖_D η, has side [B_i⁻ + η, B_i⁺ − η] at i ∈ D and side B_i at i ∉ D. Comparison: for η ≥ 0 and sides in D of length at least 2η, its point set is the erosion {x : x + K ⊆ box(B)} of the point set of B by the cube K with side [−η, η] at i ∈ D and {0} off D, since x + K ⊆ box(B) holds side by side exactly when x_i ∈ [B_i⁻ + η, B_i⁺ − η] for i ∈ D and x_i ∈ B_i for i ∉ D; where a side is shorter, the segment convention gives the point {B_i⁻ + η} instead of the empty set. B lies *inside* C with margin η on D if B ≤ C and, for every i ∈ D, C_i⁻ + η ≤ B_i⁻ and B_i⁺ ≤ C_i⁺ − η. Comparison: side by side, this says that box(B) + K′ ⊆ box(C), where K′ has side [−max(η, 0), max(η, 0)] at i ∈ D and {0} off D; by the dilation–erosion adjunction (Mathlib `Set.add_subset_iff_left`, the additive form of `Set.mul_subset_iff_left`) this inclusion says that box(B) lies in the erosion of box(C) by K′.

(b)

- (1) If vol_D(B) > 0, there is δ > 0 such that for 0 < η < δ, B⊖_D η lies inside B with margin η on D.
- (2) For every D and B, vol_D(B⊖_D η) tends to vol_D(B) as η → 0⁺.
- (3) For a box C, a filter on a set X and f : X → ℝ tending to 0 along it, vol_D(C + Q_D(f)) tends to vol_D(C).
- (4) If η ≥ 0, B′ lies inside B with margin η on D, and B and C are separated by a coordinate hyperplane in D, then B′ and C + Q_D(η) are separated by a coordinate hyperplane in D.
- (5) If η > 0, B lies inside C with margin η on D, and B and Q_D(η, z) are not separated by a coordinate hyperplane in D, then C_i⁻ < z_i < C_i⁺ for every i ∈ D.

Route. (1): every side in D has positive length (1.2(b)); for η ≤ |B_i|/2 at all i ∈ D the eroded sides are proper segments and the inequalities follow. (2) and (3): Mathlib `tendsto_finsetProd`, with the factors max(|B_i| − 2η, 0) and |C_i| + max(f, 0). (4): at a separating i the side of C + Q_D(η) is [C_i⁻, C_i⁺ + η], and the margin keeps B′_i on the same side. (5): contrapositive; z_i ≤ C_i⁻ puts [z_i, z_i + η] before B_i, and z_i ≥ C_i⁺ puts B_i before it.

*Needs:* §§1.1, 1.2, 3.7 and 6.18; Mathlib `tendsto_finsetProd`.

The comparisons in (a) use Tau Ceti `TauCeti.box` and Mathlib `Set.add_subset_iff_left`.

**Checks.**

- B_i = [0, 1] with D = {i}: at η = 1/2, B⊖_D η has side {1/2} and lies inside B with margin 1/2; at η = 1 its side is [1, 0] = {1}, which does not lie inside B with margin 1, as 1 ≤ 1 − 1 fails, so (1) needs small η. The set erosion is empty at η = 1.
- (2) at B_i = [0, 1]: vol_D(B⊖_D η) = max(1 − 2η, 0), which tends to 1.
- (5) at D = {i}, C_i = [0, 1], B_i = [1/4, 3/4] (inside C with margin 1/4) and η = 1/4: for z = 1/2 the side [1/2, 3/4] of Q_D(η, z) meets B_i and 0 < 1/2 < 1; for z = 1 the side [1, 5/4] lies after B_i, so the hypothesis of (5) fails, as it must, since 1 is not in (0, 1).

Status: T1; the comparisons in (a) have no collection proof. Locator: OAI26lib, Ops/Cubes.lean (trimBox, Inside, inside_trimBox, tends_trimBox, padded_vol, Inside.apart, Inside.interior); proved in the collection's Lean development, the comparisons excepted.

### Examples

- The support filtration of ℚ[ℝ^d] with its translation systems.
- The tiling of [0, 1] at mesh 2 by the cells [0, 1/2], [1/2, 1] and the point {1}.
- The four subsquares of [0, 2]²; the erosion of [0, 1] by 1/4 to [1/4, 3/4].

### Dependencies

6.16 needs 1.1 and 1.3. 6.17 needs 1.1, 1.3, 2.4 (the cube □(x)), 3.7, 3.10 and 6.16 (the location loc_N). 6.18 needs 1.1, 1.2, 2.4, 3.7 and 3.9. 6.19 needs 1.1, 1.2, 3.7 and 6.18.

## Layer 7: Axes and order intervals

This layer arranges coordinates in axes, I × Option K, with a distinguished coordinate ∗ on each axis, and computes volumes axis by axis.

### 7.20 Axes and order intervals

(a) The coordinates are I × Option K, and (i, ∗) is the distinguished coordinate of the axis i. For finite K and finite S ⊆ I, axes(S) = S × Option K (compare Mathlib `Set.prod_univ`), and axis(i) = axes({i}). So axes is monotone, axes(I) is the set of all coordinates for finite I, and axes(S∖T) = axes(S)∖axes(T) (Mathlib `Set.preimage_mono`, `Set.preimage_sdiff`). For a box C on Option K, the insertion ι_i(C) of C on the axis i has side C_k at (i, k) and {0} at (j, k) for j ≠ i (the additive form of Mathlib `MonoidHom.mulSingle` at i, uncurried). It is additive and monotone, maps 0 to 0, and ι_i(C[k↦s]) = ι_i(C)[(i, k)↦s], so ι_i(e_k(s)) = e_(i,k)(s). Currying (Mathlib `Equiv.curry`, `Function.curry_uncurry`, `Function.uncurry_curry`) identifies boxes on I × Option K with families of boxes on Option K, through the inverse maps B ↦ (i ↦ B(i, ·)), with B(i, ·) = (k ↦ B_(i,k)), and f ↦ f♭, with side f(i)_k at (i, k). Uncurrying is monotone; B ↦ B(i, ·) is additive; ι_i(C)(i, ·) = C and ι_i(C)(j, ·) = 0 for j ≠ i; for finite K, mix_(axes S)(A, B)(i, ·) is A(i, ·) if i ∈ S and B(i, ·) otherwise; and B[(i, k)↦s](i, ·) = B(i, ·)[k↦s] and B[(i, k)↦s](j, ·) = B(j, ·) for j ≠ i (Mathlib `Function.curry_update`, evaluated at i and at j).

(b) For h ∈ ℝ and w : K → ℝ, put u(∗) = h and u(k) = w(k) on Option K, and let c(h, w) be the box with side [0, max(h, 0)] at ∗ and [0, max(w(k), 0)] at k; its point set is the order interval [0, max(u, 0)] of the pointwise order (Mathlib `Set.Icc`). Then c(0, 0) = 0 ≤ c(h, w); h ≤ h′ and w ≤ w′ pointwise give c(h, w) ≤ c(h′, w′) (compare `Set.Icc_subset_Icc`); for h, h′ ≥ 0 and w, w′ ≥ 0, c(h, w) + c(h′, w′) = c(h + h′, w + w′), whose point-set form is Tau Ceti `Set.Icc_add_Icc_of_semilatticeSup` (the additive form of `Set.Icc_mul_Icc_of_semilatticeSup`); for finite K, vol(c(h, w)) = max(h, 0)·∏_k max(w(k), 0); for finite K and S, vol_(axes S)(B) = ∏_(j∈S) vol(B(j, ·)), so vol_(axis i)(B) = vol(B(i, ·)), and for finite I, vol(f♭) = ∏_i vol(f(i)).

Route. |[0, x]| = max(x, 0) (Conventions), then Mathlib `Fintype.prod_option`, `Finset.prod_product` and `Finset.prod_singleton`; the sum rule is 1.1(c)(i) side by side; axes(I) is the set of all coordinates for f♭.

*Needs:* §§1.1 and 1.2; Mathlib `Set.preimage_mono`, `Set.preimage_sdiff`, `MonoidHom.mulSingle`, `Equiv.curry`, `Function.curry_uncurry`, `Function.uncurry_curry`, `Function.curry_update`, `Set.Icc`, `Fintype.prod_option`, `Finset.prod_product`, `Finset.prod_singleton`; Tau Ceti `Set.Icc_add_Icc_of_semilatticeSup`.

**Checks.**

- vol(c(2, (3, −1))) = 2·3·0 = 0: a negative allowance gives a point side, not a negative factor.
- For K = ∅, Option K has the single coordinate ∗ and vol(c(h, ·)) = max(h, 0).
- vol_(axes ∅)(B) = 1, the empty product, in agreement with vol_∅ = 1 (1.2(b)).
- axes({1, 2}∖{2}) = axes({1}) = axes({1, 2})∖axes({2}).

Status: T1. Locator: OAI26lib, Ops/Axis.lean (Coord, axes, axis, mem_axes, mem_axis, axes_univ, axes_mono, axis_subset_axes, axes_sdiff, charge and its lemmas, charge_vol, onAxis and its lemmas, Box.row, Box.rows, row_rows, rows_row, rows_mono, row_mix, row_mix_notMem, row_onAxis, row_onAxis_other, row_add, row_put, row_put_other, volOn_axes, volOn_axis, vol_rows); proved in the collection's Lean development.

### Examples

- Coordinates I × Option K with |I| = 2 and K = {k}: four coordinates, two axes of two coordinates each, and the boxes c(h, w) placed on one axis by ι_i.

### Dependencies

7.20 needs 1.1 and 1.2.

## Downstream consumers

- The later parts of this roadmap, among them SwitchesAndEquationsPreservingIntersectionLengthsPartII, SwitchesAndEquationsPreservingIntersectionLengthsPartV, SwitchesAndEquationsPreservingIntersectionLengthsPartVI and SwitchesAndEquationsPreservingIntersectionLengthsPartVII, cite its sections by number.
- SectionTestsAndAssemblyOfRigidOperatorPresentationsPartIII, SectionTestsAndAssemblyOfRigidOperatorPresentationsPartVII, WideningAndDisplayOfScalarFramesPartIV and FlagsInLatticesWithLengthPartIV, parts of the same programme, use this part; with the later parts of this roadmap, seventeen parts of the programme use it.
- The end goal, LeadingTermsOfLFunctionsOfAbelianVarieties, is reached through these parts.
- General users: finitely additive, translation-invariant content on boxes without measure theory (2.4), and lattice-valued set functions with a modular size (Layer 3).

## Scope and ownership

This roadmap owns: boxes over any type of coordinates with updates, mixes and point boxes, volume on a finite set of coordinates and its factorisations, the lower and upper parts at a cut and the clamp of boxes (Layer 1); Cauchy's equation on the half-line under a one-sided bound, a general statement, and the uniqueness of nonnegative or bounded-below, translation-invariant, split-additive functions on boxes (2.4); the rigidity of positive valuations on supremum-independent families (2.21), a general statement that belongs with ContinuousRankLatticesAndFiltrationsPartIII Layer 3 and is stated here; strictly monotone modular sizes on an ideal of a lattice (2.5); gauges, separation by a coordinate hyperplane, boards, splitting, the meet formula, covering by volume and by interiors (Layer 3); degree bounds on a filtration, a general statement, with shift bounds and frozen boards (Layer 4); presentations, restriction to supported letters, models, frozen models, unit certificates and point letters, over ℚ and over any commutative ring (Layer 5); box filtrations and translation systems, mesh tiles, windows and tilings of board values, on all coordinates of a finite type and on a finite set of coordinates of any type, cubical subdivisions and inner parallel bodies (Layer 6); and axes and order intervals on coordinates I × Option K (Layer 7).

Already in the libraries and cited, not restated: the nonempty intervals with their inclusion order, endpointwise sum, length, hull and point intervals, finite products and suprema, the Archimedean property and floors, modular lattices and the modular law, supremum independence, order isomorphisms from monotone inverse pairs, multivariate polynomials with their variables and supported subalgebras, graded monoids and additive characters (Mathlib); the point set of a box, the set of sums of two intervals and the monotonicity of interval sums for inclusion, the monotone Cauchy equation on ℝ≥0, the additivity of a map on supremum-independent finite joins, restriction of variables with its fixed points, and the sum of two order intervals (Tau Ceti). The nonnegative instance of 2.4(b) is Tau Ceti `Monotone.apply_eq_mul_of_map_add`; 1.1(c)(iii) is Tau Ceti `NonemptyInterval.coe_add`; the compatibility of sums with inclusion in 1.1(a) is Tau Ceti `NonemptyInterval.add_le_add`; the first claim of 5.13(c) is Tau Ceti `MvPolynomial.restrictVars_eq_self_iff`; the point-set form of the sum rule of 7.20(b) is Tau Ceti `Set.Icc_add_Icc_of_semilatticeSup`.

Stated by other roadmaps and cited: isotone and positive valuations, their nonnegativity, subadditivity and disjoint additivity, their rigidity and the modular law they force (ContinuousRankLatticesAndFiltrationsPartIII §§2.3, 3.1 and 3.2), which 2.5 applies to the finite elements of a gauge. This roadmap adds one section to IntervalArithmeticAndVerifiedEnclosures, at the end of its Layer 1: cancellation, monotone length and the length of adjacent hulls for intervals over ordered monoids and groups, whose real cases 1.1 and 1.3 use.

Compared and not used: Lebesgue measure on ℝ^D and its translation invariance, Mathlib's box-additive maps, splittings and unit partitions of `BoxIntegral`, `ZSpan.floor`, and Hadwiger's characterization of continuous or increasing motion-invariant valuations on convex bodies (IntegralGeometryOfConvexBodies §3.3), which concerns convex bodies under rigid motions, where 2.4 concerns boxes, translations in the coordinates of D and cuts of one side. This part does not treat the switches and equations of the roadmap's title, which are the subject of its later parts.

## Exact supplier contracts

### From Mathlib

- Intervals: `NonemptyInterval`, `NonemptyInterval.pure`, `NonemptyInterval.map`, `NonemptyInterval.length`, `NonemptyInterval.length_add`, `NonemptyInterval.length_pure`, `NonemptyInterval.coe_subset_coe`, `NonemptyInterval.addCommMonoid`, `NonemptyInterval.fst_sup`, `NonemptyInterval.snd_sup` (Order/Interval/Basic.lean and Algebra/Order/Interval/Basic.lean); the order on `NonemptyInterval` is inclusion and its `⊔` is the hull. Mathlib has no ordered or cancellative monoid structure for inclusion and no monotonicity of length under inclusion; these come from the section added to IntervalArithmeticAndVerifiedEnclosures below.
- Functions and products: `Function.update`, `Pi.single`, `Pi.mulSingle`, `Finset.piecewise`, `Pi.le_def`, `Pi.addCommMonoid`, `Pi.isOrderedCancelAddMonoid` (Algebra/Order/Pi.lean, the additive form of `Pi.isOrderedCancelMonoid`), `Function.support`, `Function.support_subset_iff'` (Algebra/Notation/Support.lean, the additive form of `Function.mulSupport_subset_iff'`), `Equiv.curry`, `Function.curry_uncurry`, `Function.uncurry_curry`, `Function.curry_update`, `MonoidHom.mulSingle`.
- Finite products, sums and suprema: `Finset.prod_nonneg`, `Finset.prod_le_prod₀`, `Finset.prod_eq_zero`, `Finset.prod_pos`, `Finset.prod_empty`, `Finset.mul_prod_erase`, `Finset.prod_sdiff`, `Finset.prod_insert`, `Finset.prod_product`, `Finset.prod_singleton`, `Fintype.prod_option`, `Fintype.card_fun`, `Fintype.piFinset`, `Fintype.card_piFinset`, `Finset.Icc`, `Finset.induction_on`, `Finset.sup_le`, `Finset.le_sup_of_le`, `Finset.sup_mem`, `Finset.apply_sup_le_sum`, `Finset.le_prod_of_submultiplicative`, `Finset.SupIndep`, `Finset.supIndep_iff_disjoint_erase`, `Set.PairwiseDisjoint`, `disjoint_iff`, `AddSubmonoid.sum_mem`, `tendsto_finsetProd` (Topology/Algebra/Monoid.lean), `min_add_max` (the additive form of `min_mul_max`).
- Order and lattices: `Sublattice`, `IsModularLattice`, `sup_inf_assoc_of_le` (Order/ModularLattice.lean), `StrictMonoOn.monotoneOn`, `SupHomClass`, `OrderHomClass.monotone`, `OrderIso.ofHomInv`, `sup_le`, `Set.projIcc`, `Set.monotone_projIcc`, `Set.Icc`, `Set.Icc_subset_Icc`, `Set.preimage_mono`, `Set.preimage_sdiff`.
- Numbers: `exists_nat_gt`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Int.floor`, `Int.gc_coe_floor`, `Int.floor_lt`, `Int.floor_intCast`, `Int.card_Icc_of_le`, `Int.induction_on`, `zpow_add`, `Module.Basis.ofVectorSpace` (used in a Check only).
- Algebra: `MvPolynomial`, `MvPolynomial.vars`, `MvPolynomial.mem_supported`, `MvPolynomial.hom_congr_vars`, `map_sub`, `map_one`, `map_mul`, `isUnit_one`, `IsUnit.mul`, `Commute.all`, `Commute.map`, `Commute.isUnit_mul_iff`, `SetLike.GradedMonoid`, `SetLike.pow_mem_graded`, `SetLike.prod_mem_graded`, `AddChar`, `AddChar.val_isUnit`, `MonoidHom.toHomUnits`, `AddMonoidAlgebra` (used in a Check only).
- Metric: `Metric.closedBall`, `closedBall_pi`.
- Comparisons only: `Real.volume_Icc_pi`, `MeasureTheory.measure_preimage_add`, `MeasureTheory.Measure.pi.isAddLeftInvariant`, `MeasureTheory.measure_union₀`, `MeasureTheory.measure_congr`, `BoxIntegral.Box.splitLower`, `BoxIntegral.BoxAdditiveMap.map_split_add`, `BoxIntegral.unitPartition.box`, `BoxIntegral.Prepartition.splitMany`, `Bornology.IsBounded.subset_closedBall`, `ZSpan.floor`, `Set.disjoint_pi`, `Set.Ioo_disjoint_Ioo`, `Set.Icc_union_Icc_eq_Icc`, `Set.image_update_Icc`, `Set.prod_univ`, `Set.add_subset_iff_left`, `Set.mul_subset_iff_left`.

### From Tau Ceti

- `TauCeti.box` (TauCeti/Numerics/Interval/Box.lean): the product of the point sets of a family of nonempty intervals.
- `NonemptyInterval.coe_add`, `NonemptyInterval.add_mem_add`, `NonemptyInterval.add_le_add` (TauCeti/Algebra/Order/Interval/Pointwise.lean): the sum of two intervals is the set of sums, over a cancellative ordered additive monoid with differences of comparable elements; sums are monotone for inclusion under monotone addition.
- `Set.Icc_add_Icc_of_semilatticeSup`, the additive form of `Set.Icc_mul_Icc_of_semilatticeSup` (TauCeti/Algebra/Order/Group/Pointwise/Interval.lean): Icc a b + Icc c e = Icc (a + c) (b + e) for a ≤ b and c ≤ e.
- `Finset.SupIndep.map_finset_sup` (TauCeti/Order/Disjoint.lean): a map from a lattice with ⊥ to an additive commutative monoid that sends ⊥ to 0 and disjoint binary joins to sums sends supremum-independent finite joins to sums.
- `Monotone.apply_eq_mul_of_map_add` (TauCeti/Basic/NNReal/MonotoneAdditive.lean): a monotone additive function f : ℝ≥0 → ℝ has f(t) = t·f(1).
- `MvPolynomial.restrictVars`, `MvPolynomial.restrictVars_eq_self_iff` (TauCeti/Algebra/MvPolynomial/Supported.lean): over a commutative semiring, the algebra endomorphism keeping the variables of a set and killing the others, which fixes exactly the polynomials supported in the set.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- Conventions: isotone valuations (modular and increasing) and positive valuations (modular and strictly increasing) on a lattice.
- §2.3(a), (b), (d): an isotone valuation vanishing at ⊥ is nonnegative, subadditive on binary and finite joins, and additive on disjoint pairs (2.5, 2.21).
- §3.1(a): for a positive valuation, a ≤ b and val(b) ≤ val(a) give a = b, and val(a) ≤ 0 gives a = ⊥ when val(⊥) = 0 (2.5, 2.21).
- §3.2: a modular function strictly increasing on an interval [x, z] gives the modular law at x ≤ z, so a lattice with a positive valuation is modular (2.5).

### From TauCetiRoadmap.IntervalArithmeticAndVerifiedEnclosures

- A section the package adds, at the end of Layer 1 (expected §1.2), *Inclusion, cancellation and width of intervals over ordered monoids*:
  - (a) Let α be a commutative additive monoid with a preorder for which addition is monotone and order-cancellative (Mathlib `IsOrderedCancelAddMonoid`). For nonempty closed intervals over α and the inclusion order, r + s ≤ r + t implies s ≤ t. With the monotonicity of sums, Tau Ceti `NonemptyInterval.add_le_add`, this makes `NonemptyInterval α` an ordered cancellative commutative monoid for inclusion (an instance of `IsOrderedCancelAddMonoid`), and every product of copies one as well (Mathlib `Pi.isOrderedCancelAddMonoid`).
  - (b) Let α be an additive commutative group with a partial order for which addition is monotone (Mathlib `IsOrderedAddMonoid`). If s ≤ t for the inclusion order, then |s| ≤ |t| for `NonemptyInterval.length`.
  - (c) Let α be as in (b), with an order that is a lattice; for instance a linearly ordered abelian group. If s⁺ = t⁻, the hull s ⊔ t has length |s| + |t|.
  - Route: (a) is order-cancellation at each endpoint, t⁻ ≤ s⁻ from r⁻ + t⁻ ≤ r⁻ + s⁻ and s⁺ ≤ t⁺ from r⁺ + s⁺ ≤ r⁺ + t⁺; (b) subtracts the endpoint inequalities; (c) the hull has the endpoints s⁻ and t⁺, because s⁻ ≤ s⁺ = t⁻ ≤ t⁺ (Mathlib `NonemptyInterval.fst_sup`, `NonemptyInterval.snd_sup`), and t⁺ − s⁻ = (t⁺ − t⁻) + (s⁺ − s⁻).
  - Checks: over ℝ, [0, 1] + [2, 3] = [2, 4] ⊆ [1, 5] = [0, 1] + [1, 4] gives [2, 3] ⊆ [1, 4]. Cancellation fails without order-cancellation: on {0, 1} with 1 + 1 = 1 and 0 < 1, where addition is monotone, [1, 1] + {0} = {1} ⊆ {1} = [1, 1] + {1}, but {0} ⊄ {1}. The hull [0, 1] ⊔ [1, 3] = [0, 3] has length 3 = 1 + 2, while the non-adjacent [0, 1] ⊔ [2, 3] = [0, 3] has length 3 ≠ 2.
  - Needs: Mathlib `NonemptyInterval`, `NonemptyInterval.length`, `NonemptyInterval.fst_sup`, `NonemptyInterval.snd_sup`, `IsOrderedCancelAddMonoid`, `IsOrderedAddMonoid`, `Pi.isOrderedCancelAddMonoid`; Tau Ceti `NonemptyInterval.add_le_add`.
  - The real case α = ℝ is the one of that roadmap's Conventions; this roadmap uses it in 1.1(a), 1.1(c)(ii) and 1.3(b), item 6.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (github.com/openai/math, folder lean/OAI/NumberTheory), commit a2bbc6f, 2026; files under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P2/Ops (Box.lean, Split.lean, OpsCover.lean, Board.lean, Cubes.lean, Presentation.lean, Axis.lean, Cells.lean), named by declaration at each section. Machine-written, not refereed.
- [WW19] V. J. Wright and S. Weigert, *Gleason-type theorems from Cauchy's functional equation*, Found. Phys. 49 (2019), 594; arXiv:1905.12751v2, whose numbering and page numbers are cited: Theorem 1 (ii), p. 3, and its proof, pp. 3–5, quoting the theorem of Ostrowski (Jahresber. Dtsch. Math.-Ver. 38 (1929), 54) and Kestelman on additive functions bounded on a set of positive measure.
