# Roadmap: minimal cost lifts, part II: leakage, descent, moves and drops of precision on views

**Summary.** The results this roadmap ultimately serves are arithmetic and are stated given named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing). They are reached through MinimalCostLifts, whose lifts of least cost give two-way relations between flags; the visibility defined through those lifts builds the witness flags that the assembly shared by both formal proofs takes. This second part completes the calculus of points of views in which those lifts are read.

Throughout, g ≤ G are scales of the collection's hyperreals, with residue fields R_g and R_G, and C is a length category at G. A *view* of C at g is an object of C, its carrier, with a unit u(V) > 0 in R_G keeping the dimension of the carrier moderate at g. Its points are the flags on the carrier that fit g, identified when their L¹ distance divided by the unit is tiny at g; they form an object of the arena of views, with a lattice, a sum, an action of R_g truncated at 0 and a pairing into R_g.

The headline theorems:

- *Leakage between points.* For views V, W of C at g and a map f between their carriers, the leakage along f of flags representing p and q, read at the larger of the two units, does not depend on the flags. This leak_f(p, q) ∈ R_g is legal, nonnegative, subadditive in f, equal to owe(p, q, 0) for the identity of one view, and satisfies leak_(k∘f)(p, r) ≤ leak_f(p, q) + leak_k(q, r) when the middle unit is at most the larger outer one.
- *Moves and automorphisms.* An isomorphism between the carriers of two views with the same unit induces an isomorphism of arena objects, legal in the views and the isomorphism, keeping rich families rich; the automorphism group of the carrier of a view acts on its points.
- *Drops along a ring homomorphism.* Let ρ : O → L be a ring homomorphism from a convex subring of an ordered field K with square roots to another such field. A map between pair-law cones over K and L that carries pairings, constants, sums, meets, joins and scalars along ρ, on elements with a box in O, carries traces, distances, owe, tail and the L¹ distance along ρ, and identifies two such elements exactly when ρ kills their distance. For g ≤ h ≤ G, passing from the refinement of a view at h to the view at g is such a map, onto and compatible with leakage, moves and the action.

MinimalCostLifts supplies the readings in a view and the flags that represent points; HyperfiniteLengthCategoriesPartVI supplies pair-law cones, arenas and the arena of views; HyperfiniteLengthCategoriesPartIV supplies flags, cut maps, moves and leakage of flags, and charts; HyperfiniteLengthCategoriesPartV supplies rich families; RestrictionToSynchronizedIntervals supplies isomorphisms of arena objects.

## How to read the build

Below, Layer 0 states drops between pair-law cones along a ring homomorphism of a convex subring, with tracking and fitting, for any two ordered fields with square roots. Layer 1 develops the calculus of points of views: leakage between points (1.1); descent of cut maps, cut isometries, moves and the action of automorphisms (1.2); drops of precision between arenas, the instance of Layer 0 at the residue map (1.3); and the refinement of a view at a finer scale with its drop (1.4).

## Conventions

- **Numbering.** The roadmaps that use this one cite its sections by the short references §1–§4, with their clause letters and the items (1)–(6) of §1(b). Section k of that numbering is section 1.k here, and every clause letter and item is kept: §1(b)(4) is 1.1(b)(4) and §4(c) is 1.4(c). Section 0.5, the general form of 1.3, has no short reference.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §1 | 1.1 | leakage between points of views |
  | §2 | 1.2 | descent of cut maps, cut isometries, moves and the action of automorphisms |
  | §3 | 1.3 | drops of precision |
  | §4 | 1.4 | the refinement of a view and its drop |
  | — | 0.5 | tracking, fitting and drops along a ring homomorphism of a convex subring |

- **The suppliers' ids.** HyperfiniteLengthCategories and its Parts II–VI are cited at the ids of their layers: the section that the family cites as §n of a part is the section with minor id n there, so that §12 of the fourth part is HyperfiniteLengthCategoriesPartIV §4.12 and §9(a) of the sixth part is HyperfiniteLengthCategoriesPartVI §3.9(a). The same holds for RestrictionToSynchronizedIntervals (its §2(c) is §1.2(c)) and for MinimalCostLifts (its §1 is §1.1 there).
- **Standing data.** g ≤ G are scales (HyperfiniteLengthCategoriesPartII §1.2); in 1.3 and 1.4, h is a third scale. C and D are length categories at G (HyperfiniteLengthCategoriesPartIII §2.4). A *view* of C at g is an object of the arena of views of C at g (HyperfiniteLengthCategoriesPartVI §3.9), that is a chart of C at g (HyperfiniteLengthCategoriesPartIV §4.12(b)): an object carrier(V) of C with a unit u(V) ∈ R_G, u(V) > 0, such that val(dim carrier(V)/u(V)) is g-moderate. V, W and U are views of C at g unless a section says otherwise. For x ∈ R_G, rel_V x = x/u(V); x is *V-small* (*V-tiny*) if val rel_V x is g-moderate (g-tiny); read_V x = res_g(val rel_V x) for V-small x. Pt(V) is the set of points of V (HyperfiniteLengthCategoriesPartIV §4.13), and project_V X ∈ Pt(V) is the point of a flag X on carrier(V) fitting g (HyperfiniteLengthCategoriesPartVI §3.9). "x reads a in V", for x ∈ R_G and a ∈ R_g, and "the flag X represents p ∈ Pt(V)" are those of MinimalCostLifts §1.1(a)–(b): x is V-small with read_V x = a, respectively X fits g and project_V X = p.
- **The action is truncated.** In every arena, a•x = 0 for a ≤ 0: norm(a•x) = max(a, 0)·norm x (HyperfiniteLengthCategoriesPartVI §2.6(a)), and a point of norm 0 is 0 (HyperfiniteLengthCategoriesPartVI §2.5(a)). In a pair-law cone this is the representation of a•x by max(a, 0)·f (HyperfiniteLengthCategoriesPartVI §0.17(ii)). So R_g does not act linearly on Pt(V), and scaling rules carry the factor max(a, 0).
- **Legality.** "Legal" is the notion of HyperfiniteLengthCategories §4.9. "Legal in (V, W, f, p)" means legal as a function of all the listed arguments jointly, views and maps included. Over a testable index type, a family built from legal families by legal operations is legal (HyperfiniteLengthCategories §4.11); routes do not repeat this.
- **Junk values.** drop(x) = 0 for a point x of a refinement that does not fit g (1.4(c)). Division in an ordered field is total, with x/0 = 0, and √x = 0 for x ≤ 0. A drop (1.3(b), 0.5) is constrained only at points that fit.
- **Words with other meanings.** Each meaning below has its own name.
  - *Tracks* (1.3(a), an element of R_h tracking one of R_g) is not the tracks between arena objects of MinimalCostLifts §3.3.
  - *Descends* (1.2(a), cut maps between views) is not the wire maps that descend of HyperfiniteLengthCategoriesPartIII §3.10.
  - A point *fits* g (1.3(a)) if it has a box of g-moderate value; a flag fits g (HyperfiniteLengthCategoriesPartIV §4.12) if it has a g-moderate box. 1.4(a) relates the two through representation.
  - *move(φ)* on points (1.2(c)) is induced by the move of flags along φ (HyperfiniteLengthCategoriesPartIV §1.4(e)); *act* (1.2(d)) is induced by the action of the automorphism group on flags there.
  - *Leakage* names three objects: D(x, y) = dim x − dim(x ⊓ y) of subobjects (HyperfiniteLengthCategoriesPartIII §3.9(c)), leak_f of flags (HyperfiniteLengthCategoriesPartIV §2.7) and leak_f of points (1.1).
  - *refine(V)* (1.4) is not the refinement of rewards of HyperfiniteLengthCategoriesPartV §2.8.
  - A *drop* (1.3(b)) is one of a class of maps, and *drop* (1.4(c)) is one member of that class.
  - The *joint view* J(V, W) (1.1) is neither a joint law (HyperfiniteLengthCategoriesPartVI §0.17) nor the joint frame of two flags (HyperfiniteLengthCategoriesPartIV §3.9).
- **Sources and statuses.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Its locators are files under lean/OAI/NumberTheory/RankCircuits, abbreviated RC (RC/Flags/ViewLeak.lean and so on), followed by declaration names in plain type relative to the namespace OAI.NumberTheory.RankCircuits; they are the library's names, not Lean names of this roadmap. It is machine-written and unrefereed, consulted as text, and nothing is built from it. Every lettered statement of 1.1–1.4 has a declaration with a closed proof term at its locator, in files without `sorry`, `admit` or `native_decide`, and is proved in the collection's Lean development, except the tracking laws of 1.3(a) (0 and 1, sums to square roots), which the library uses inside its proofs; the objects of 1.1–1.4 are the collection's own. Section 0.5, those tracking laws, the functoriality of descent and composites of cut isometries (1.2), the composites of drops (1.3), the refinement of a joint view (1.4) and the Checks are written here. Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, every inequality written out. *T2*: the statement is exact and the route names the library's steps in order. A status "T1 given" a cited section is T1 relative to that section at the status it has where it stands.
- **Formal statements.** The companion Lean file states 0.5 against the pinned Mathlib: tracking along a ring homomorphism of a convex subring, fitting and drops, with the clauses of 0.5(a) and (c). It restates the joint law and the pair-law cone of HyperfiniteLengthCategoriesPartVI §0.17 as plain structures over a linearly ordered field, the square-root map given as data with its two laws; HyperfiniteLengthCategoriesPartVI owns them, and neither pinned library has them. The sections of Layer 1 are about views, flags, readings, legality and rich families, defined by HyperfiniteLengthCategories and its Parts II–VI and by MinimalCostLifts, which neither pinned library has; the module docstring names their headlines (1.1(a)–(b), 1.2(c)–(d) and 1.4(c)) as not statable at the pins.

## Layer 0: Drops between pair-law cones along a ring homomorphism

The calculus of drops of precision (1.3) uses, at each object, only the laws of a pair-law cone and those of a ring homomorphism from a convex subring of one ordered field with square roots to another. This layer states it at that generality; 1.3 reads it at the residue map from R_h to R_g.

### 0.5 Tracking, fitting and drops along a ring homomorphism

**Setting.** K and L are linearly ordered fields (Mathlib `Field`, `LinearOrder`, `IsStrictOrderedRing`) with square-root maps, √x ≥ 0 and (√x)² = max(x, 0) (HyperfiniteLengthCategoriesPartVI §0.17). O is a convex subring of K (Mathlib `Subring`): every x ∈ K with a ≤ x ≤ b for some a, b ∈ O lies in O (NonstandardExtensionsAndTransfer §0.13). ρ : O → L is a ring homomorphism (Mathlib `RingHom`). P is a pair-law cone over K and Q a pair-law cone over L (HyperfiniteLengthCategoriesPartVI §0.17), with weights m(P), m(Q) and the derived operations 0, tr, box, shift, clip, seg, d, norm, owe, tail and d₁ defined there.

**Definitions.**

- a ∈ K *ρ-tracks* b ∈ L if a ∈ O and ρ(a) = b.
- x ∈ P *fits* O if it has a box in O: c(−a) ≤ x ≤ c(a) for some a ∈ O.
- A *ρ-drop* from P to Q is a map δ : P → Q such that, for all x, y ∈ P fitting O and all a ∈ K, b ∈ L with a ρ-tracking b: π(x, y) ρ-tracks π(δx, δy); δ(c(a)) = c(b); δ(x + y) = δx + δy; δ(x ⊔ y) = δx ⊔ δy; δ(x ⊓ y) = δx ⊓ δy; and δ(a•x) = b•δx. Nothing is asked of δ at the elements that do not fit O.

**Statement.**

- (a) *Tracking.* ρ is monotone. Every a ∈ O ρ-tracks ρ(a), and a ρ-tracks at most one element of L. 0 and 1 ρ-track 0 and 1. If a ρ-tracks b and a′ ρ-tracks b′, then a + a′, a − a′, a·a′, max(a, a′), min(a, a′), |a| and √a ρ-track b + b′, b − b′, b·b′, max(b, b′), min(b, b′), |b| and √b.
- (b) *Fitting.* An element x fitting O has a box a ∈ O with a ≥ 0, and it fits every convex subring of K containing O. For a ∈ O and every x ∈ P, c(a) and clip(x, a) fit O. Two elements x, y fitting O have a common box a ≥ 0 in O, and then x + y, x ⊔ y, x ⊓ y and seg(x, y, t) for every t ∈ K, and t•x and shift(x, t) for every t ∈ O, fit O. An element with a box fits K.
- (c) *Drops.* Let δ be a ρ-drop, x, y ∈ P fit O and a ∈ K ρ-track b ∈ L. Then δ(0) = 0; δ(shift(x, a)) = shift(δx, b); δ(clip(x, a)) = clip(δx, b); δ(seg(x, y, a)) = seg(δx, δy, b); tr x, d(x, y), norm x, owe(x, y, a), tail(x, y, a) and d₁(x, y) ρ-track tr δx, d(δx, δy), norm δx, owe(δx, δy, b), tail(δx, δy, b) and d₁(δx, δy); m(P) ρ-tracks m(Q); δx ≤ δy if and only if ρ(owe(x, y, 0)) = 0; δx = δy if and only if ρ(d(x, y)) = 0; x ≤ y gives δx ≤ δy; and if x has box a, then δx has box b.

API:

- The identity of P is a ρ-drop for O = K and ρ the identity of K.
- *Composites.* Let O′ be a convex subring of L, σ : O′ → M a ring homomorphism into a third such field, R a pair-law cone over M, δ a ρ-drop from P to Q and ε a σ-drop from Q to R. Then O″ = {a ∈ O : ρ(a) ∈ O′} is a convex subring of K, and ε∘δ is a (σ∘ρ)-drop from P to R for the restriction of σ∘ρ to O″.
- Tracking is the graph of ρ on O; fitting depends only on O, not on ρ.

Route (T1), in this order.

- (a) Let s ∈ O with s ≥ 0. If √s > 1 then √s < (√s)² = s, so 0 ≤ √s ≤ max(1, s); as 0 and max(1, s) lie in O, √s ∈ O by convexity, and s = (√s)² is a square in O. With the order of K, O is an ordered ring (Mathlib `Subring.toIsStrictOrderedRing`) whose nonnegative elements are squares, so ρ is monotone by Mathlib `ringHom_monotone` (a ring homomorphism from such an ordered ring into a linearly ordered ring is monotone). Sums, differences, products, 0 and 1: ρ is a ring homomorphism. A monotone map between linear orders commutes with max and min, and |a| = max(a, −a). For √a: √a = 0 for a ≤ 0, and otherwise 0 ≤ √a ≤ max(1, a), so √a ∈ O; ρ(√a) ≥ 0 by monotonicity and ρ(√a)² = ρ(max(a, 0)) = max(b, 0); as √b is the only element of L that is ≥ 0 with square max(b, 0) (two nonnegative elements with equal squares are equal), ρ(√a) = √b. Uniqueness of the tracked element: ρ is a function.
- (b) Box a and a ≤ a′ give box a′; boxes a, a′ of x, y give box a + a′ of x + y, box max(t, 0)·a of t•x and box a of seg(x, y, t) when both have box a (HyperfiniteLengthCategoriesPartVI §0.18(e)); max(a, 0), max(a, a′), a + a′, max(t, 0)·a and |t| lie in O, a subring with |t| ∈ {t, −t}. A common box a of x and y bounds x ⊔ y and x ⊓ y: c(−a) ≤ x ≤ x ⊔ y ≤ c(a), and dually. shift(x, t) = x + c(t). By the joint calculus (HyperfiniteLengthCategoriesPartVI §0.17(b)), c(a) is represented by the constant a and clip(x, a) by min(max(f, −a), a), whose absolute values are at most |a| (for a < 0 the second is the constant a), so both have box |a|. A larger convex subring contains the same box, and K contains every box.
- (c) From the definitions of HyperfiniteLengthCategoriesPartVI §0.17, every operand fitting O by (b): 0 = c(0) with 0 ρ-tracking 0; shift(x, a) = x + c(a); clip(x, a) = (x ⊔ c(−a)) ⊓ c(a), with −a ρ-tracking −b; seg(x, y, a) = (1 − τ)•x + τ•y with τ = min(max(a, 0), 1), which ρ-tracks min(max(b, 0), 1) by (a), and 1 − τ likewise; tr x = π(x, c(1)), and m = tr c(1) (HyperfiniteLengthCategoriesPartVI §0.18(c)); d(x, y) = √(π(x, x) + π(y, y) − 2π(x, y)) with (a); norm x = d(x, 0); owe(x, y, a) = tr(shift(x, a) ⊔ y) − tr y; tail(x, y, a) = d(shift(x, a) ⊔ y, y); d₁(x, y) = owe(x, y, 0) + owe(y, x, 0). δx ≤ δy holds if and only if owe(δx, δy, 0) = 0, and δx = δy if and only if d(δx, δy) = 0 (HyperfiniteLengthCategoriesPartVI §0.18(a), (d)), and these are the images under ρ of owe(x, y, 0) and d(x, y). If x ≤ y, then x ⊔ y = y and δy = δx ⊔ δy. Boxes: c(−a) ≤ x ≤ c(a) and monotonicity give c(−b) ≤ δx ≤ c(b).
- API. The identity: every element of K 1-tracks itself. Composites: O″ is a subring, and a ≤ x ≤ b with a, b ∈ O″ gives x ∈ O and ρ(a) ≤ ρ(x) ≤ ρ(b) by (a), so ρ(x) ∈ O′. If x has a box a ∈ O″, δx has the box ρ(a) ∈ O′ by (c), so δx fits O′; then each law of ε∘δ is the law of δ followed by the law of ε at δx, δy, which fit O′.

*Needs:* HyperfiniteLengthCategoriesPartVI 0.17; HyperfiniteLengthCategoriesPartVI 0.18; NonstandardExtensionsAndTransfer §0.13; Mathlib `Subring`, `Subring.toIsStrictOrderedRing`, `RingHom`, `ringHom_monotone`, `Monotone`, `LinearOrder`, `Field`, `IsStrictOrderedRing`, `Lattice`.

Locators: written here. The library proves the instance 1.3 by the same steps (OAI26lib RC/Flags/Drop.lean: Tracks, Pt.Fits, Drop and its lemmas Drop.zero, shift, clip, seg, tr, mass, d, norm, owe, tail, owe_zero, d₁, le_iff, eq_iff, mono, box), with tracking read through the residue map. Comparisons: HyperfiniteLengthCategoriesPartII §2.6(d) states the residue map at a convex ring of a real closed field, a ring homomorphism of the kind ρ is; NonstandardExtensionsAndTransfer §0.13(c) states that the residue map of a convex subring onto its ordered residue field is monotone.

*Status:* T1.

**Checks.**

- *The standard part.* Let K be a linearly ordered field with a square-root map and an element ε > 0 below every 1/n, n ≥ 1 (for instance R_G for a scale G above the least one, with ε = res_G(1/v(G)): v(G) is moderate and not tiny at G, so ε = 1/res_G(v(G)) (HyperfiniteLengthCategoriesPartII §2.6(b)), and res_G(v(G)) exceeds every n, as the Check of HyperfiniteLengthCategoriesPartII §2.6 that R_G is archimedean only at ⊥ computes), O its elements bounded by a natural number (Mathlib `ArchimedeanClass.FiniteElement`), L = ℝ and ρ the standard part (Mathlib `ArchimedeanClass.stdPart`, additive and multiplicative on O by `ArchimedeanClass.stdPart_add` and `ArchimedeanClass.stdPart_mul`). On the one-point weighted models P = K and Q = ℝ (weight 1, HyperfiniteLengthCategoriesPartVI §0.17, Checks), δ = ρ on O and δ = 0 elsewhere is a ρ-drop: ρ(xy) = ρ(x)ρ(y), ρ(max(x, y)) = max(ρx, ρy) and ρ(max(a, 0)·x) = max(ρa, 0)·ρx for finite x, y, a. For x = 1 + ε and y = 1: owe(x, y, 0) = max(x − y, 0) = ε, d(x, y) = d₁(x, y) = tail(x, y, 0) = ε and tr x = 1 + ε, with images 0, 0, 0, 0 and 1, which are owe, d, d₁, tail and tr of δx = δy = 1.
- *The order criterion is not the order.* In the same model, x = 1 + ε ≰ 1 = y, yet δx ≤ δy, as (c) says through ρ(owe(x, y, 0)) = ρ(ε) = 0. A criterion "δx ≤ δy if and only if x ≤ y" fails here.
- *Equal fields: drops are embeddings.* For K = L, O = K and ρ the identity, and pair-law cones in which every element has a box, the ρ-drops are exactly the embeddings of RestrictionToSynchronizedIntervals §0.19(b) (used by this Check only): by (c) a drop keeps d, is monotone and fixes the constants; conversely an embedding commutes with +, the action, ⊔ and ⊓ and keeps π (that section).
- *The pairing law excludes a rescaled weight.* The identity map from the one-point weighted model of weight 1 to that of weight 2 over the same field commutes with constants, sums, meets, joins and the action, but π(1, 1) = 1 while π(δ1, δ1) = 2, and d(0, 1) = 1 while d(δ0, δ1) = √2. It is no drop for ρ the identity.
- *Square roots make ρ monotone.* The conjugation a + b√2 ↦ a − b√2 of ℚ(√2), read in ℝ, is a ring homomorphism that is not monotone: √2 > 0 goes to −√2. ℚ(√2) has no square-root map (3 is not a square in it), so (a) does not apply to it; its route uses the square roots of K.

### Examples

The standard part of a non-archimedean field on the one-point weighted models; the identity of a pair-law cone; the drops of precision between arenas (1.3), among them the drop of a refinement (1.4).

### Dependencies

0.5 uses HyperfiniteLengthCategoriesPartVI 0.17, HyperfiniteLengthCategoriesPartVI 0.18 and NonstandardExtensionsAndTransfer §0.13, with Mathlib `Subring`, `Subring.toIsStrictOrderedRing`, `RingHom`, `ringHom_monotone`, `Monotone`, `LinearOrder`, `Field`, `IsStrictOrderedRing` and `Lattice`.

## Layer 1: Further calculus of points of views

Throughout, g ≤ G are scales, C and D length categories at G, and V, W, U views of C at g (Conventions). Points of views are read through representing flags (MinimalCostLifts §1.1): every point is represented by a flag fitting g; two flags represent one point exactly when their L¹ distance is V-tiny; and the lattice operations, sums, constants, scalings, shifts, clips and segments of representing flags represent those of the points.

### 1.1 Leakage between points of views

Let f, f′ : carrier(V) → carrier(W) and k : carrier(W) → carrier(U) be maps of C (HyperfiniteLengthCategoriesPartIII §3.12), and id the identity map of carrier(V). The *joint view* J(V, W) is the view of C at g with the carrier of V and the unit max(u(V), u(W)). For flags X on carrier(V) and Y on carrier(W), leak_f(X, Y) ∈ R_G is the integral of D(f(X_t), Y_t) (HyperfiniteLengthCategoriesPartIV §2.7).

*Definition.* For p ∈ Pt(V) and q ∈ Pt(W), leak_f(p, q) ∈ R_g is the element that leak_f(X, Y) reads in J(V, W) for every flag X representing p and every flag Y representing q. By (a) it exists and is unique.

**Statement.**

- (a) For flags X on carrier(V) and Y on carrier(W) fitting g, leak_f(X, Y) is small for J(V, W). For p ∈ Pt(V) and q ∈ Pt(W), exactly one element of R_g is read in J(V, W) by leak_f(X, Y) for all flags X, Y representing p, q: it is leak_f(p, q). When u(V) = u(W), leak_f(X, Y) also reads leak_f(p, q) in V. leak_f(p, q) is legal in (V, W, p, f, q).
- (b) For p, p′ ∈ Pt(V), q, q′ ∈ Pt(W), r ∈ Pt(U) and a ∈ R_g:
  - (1) leak_f(p, q) ≥ 0, and leak_f(p, q) ≤ owe(p, p′, 0) + leak_f(p′, q′) + owe(q′, q, 0); so p ≤ p′ and q′ ≤ q give leak_f(p, q) ≤ leak_f(p′, q′);
  - (2) for W = V, leak_id(p, p′) = owe(p, p′, 0);
  - (3) leak_0(p, q) = 0; leak_(−f)(p, q) = leak_f(p, q); leak_(f+f′)(p, q) ≤ leak_f(p, q) + leak_f′(p, q);
  - (4) if u(W) ≤ max(u(V), u(U)), in particular if u(V) = u(W), then leak_(k∘f)(p, r) ≤ leak_f(p, q) + leak_k(q, r);
  - (5) leak_f(p ⊓ p′, q ⊓ q′) + leak_f(p ⊔ p′, q ⊔ q′) ≤ leak_f(p, q) + leak_f(p′, q′), and leak_f(p + p′, q + q′) ≤ leak_f(p, q) + leak_f(p′, q′);
  - (6) leak_f(c(a), c(a)) = 0 = leak_f(0, 0); leak_f(shift(p, a), shift(q, a)) = leak_f(p, q); leak_f(clip(p, a), clip(q, a)) ≤ leak_f(p, q); leak_f(a•p, a•q) = max(a, 0)·leak_f(p, q); and for 0 ≤ a ≤ 1, leak_f(seg(p, p′, a), seg(q, q′, a)) ≤ (1 − a)·leak_f(p, q) + a·leak_f(p′, q′).

API:

- J(V, W) is a view of C at g, legal in (V, W); its carrier is carrier(V) and its unit max(u(V), u(W)); J(V, W) = V when u(W) ≤ u(V), in particular J(V, V) = V.
- *Projections.* For flags X on carrier(V) and Y on carrier(W) fitting g, leak_f(project_V X, project_W Y) = read_J(V,W) leak_f(X, Y).

Route (T1).

- (a) leak_f(X, Y) = d₁(Y, feed(X, f, Y)) (HyperfiniteLengthCategoriesPartIV §3.11(d)). The flag feed(X, f, Y), with cuts f(X_t) ⊔ Y_t, fits g with X and Y (HyperfiniteLengthCategoriesPartIV §4.12(a)), so the value is W-small (HyperfiniteLengthCategoriesPartIV §4.12(c)), hence small for J(V, W), whose unit is at least u(W). *Independence.* By the triangle rule for flags (HyperfiniteLengthCategoriesPartIV §2.7(c)), leak_f(X, Y) ≤ over(X, X′) + leak_f(X′, Y′) + over(Y′, Y). For flags X, X′ representing p and Y, Y′ representing q, over(X, X′) is V-tiny and over(Y′, Y) is W-tiny (MinimalCostLifts §1.1(b)), hence both are tiny for J(V, W); the readings, additive and monotone on small elements (MinimalCostLifts §1.1(a)), give one inequality, and exchanging the pairs the other. *Existence:* every point is represented (MinimalCostLifts §1.1(b)). When u(V) = u(W), J(V, W) = V. *Legality:* over a testable index a legal family of points is represented by a legal family of flags (MinimalCostLifts §1.1(c)), on which leak_f, J and the reading are legal (HyperfiniteLengthCategoriesPartIV §§2.7(f) and 4.12(d)).
- (b) The rules of leak_f for flags (HyperfiniteLengthCategoriesPartIV §§2.7(c) and 3.11(d)) at representing flags, read by MinimalCostLifts §1.1(a)–(b): readings are additive and monotone; over(X, X′) reads owe(p, p′, 0) in V, so, being ≥ 0, it reads at most owe(p, p′, 0) in J(V, W), whose unit is larger, and likewise over(Y′, Y) in W (MinimalCostLifts §1.1(a)); the operations on representing flags represent the operations on points, constants, shifts, clips, scalings and segments at t = val a included (MinimalCostLifts §1.1(b)); and owe(p, p′, 0) = 0 when p ≤ p′ (HyperfiniteLengthCategoriesPartVI §2.5(d)). For (2), leak_id = over (HyperfiniteLengthCategoriesPartIV §2.7(c)) and J(V, V) = V. For the scaling of (6), leak_f(scale(X, t), scale(Y, t)) = max(res_G t, 0)·leak_f(X, Y) with t = val a (HyperfiniteLengthCategoriesPartIV §3.11(d)), and a product z·x with val z − val e g-tiny reads e times the reading of x (MinimalCostLifts §1.1(a)), here with z = max(res_G val a, 0) and e = max(a, 0). For (4), all three terms are read in J(V, U); under the hypothesis its unit max(u(V), u(U)) is at least those of J(V, W) and J(W, U), so the two nonnegative terms on the right read at most leak_f(p, q) and leak_k(q, r) there, and leak_(k∘f)(X, Z) ≤ leak_f(X, Y) + leak_k(Y, Z) for flags (HyperfiniteLengthCategoriesPartIV §2.7(c)).

*Needs:* MinimalCostLifts 1.1; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.11; HyperfiniteLengthCategoriesPartIV 4.12; HyperfiniteLengthCategoriesPartVI 1.2; HyperfiniteLengthCategoriesPartVI 2.5; HyperfiniteLengthCategoriesPartVI 3.9.

Locators: OAI26lib RC/Flags/ViewLeak.lean (jointUnit, legal_jointUnit, small_leak, Pt.leak, Projects.leak, Projects.leak_left, leak_project, Pt.legal_leak, leak_nonneg, leak_triangle, leak_mono, leak_id, leak_zero, leak_neg, leak_add, leak_comp_le, leak_comp, leak_sort, leak_add_add, leak_const, leak_zero_zero, leak_shift, leak_clip, leak_smul, leak_seg). The library defines leak_f(p, q) through representing flags taken by choice; the definition above is by the property that (a) shows determines it. The leakage between points is the collection's own.

*Status:* T1.

**Checks.**

- *The joint unit is needed.* Let g < G, let ℓ be an object of C of dimension 1, V = (ℓ, unit res_G v(G)) and W = (ℓ, unit 1), both charts at g, as val(1/v(G)) is g-tiny; V has weight read_V(1) = 0 and a single point p. The flags X = 0 and X′ = const_1 both represent p, since over(const_1, 0) = dim ℓ = 1 and over(0, const_1) = 0 are V-tiny (HyperfiniteLengthCategoriesPartIV §3.11(b)). For q = 0 ∈ Pt(W) and f the identity map of ℓ, leak_f(X, 0) = over(0, 0) = 0 and leak_f(X′, 0) = over(const_1, 0) = 1. Read in W they give 0 and 1: a reading at the unit of W depends on the representative. Read in J(V, W), of unit res_G v(G), both give 0 = leak_f(p, q).
- *The unit hypothesis of (4) is needed.* With g < G and ℓ as above, let V = U = (ℓ, unit 1) and W = (ℓ, unit res_G v(G)), so that u(W) > max(u(V), u(U)); W has a single point q. For p = project_V const_1, r = 0 ∈ Pt(U) and f = k the identity of ℓ: leak_(k∘f)(p, r) = owe(p, 0, 0) = read_V(over(const_1, 0)) = 1 by (2), as J(V, U) = V; but leak_f(p, q) and leak_k(q, r) are read at the unit res_G v(G), where every leak of flags fitting g, at most a g-moderate multiple of dim ℓ (HyperfiniteLengthCategoriesPartIV §2.7(d)), reads 0. So 1 ≤ 0 + 0 fails.
- *The scaling factor is max(a, 0).* In a view V with unit 1 of an object with a subobject x of dimension 1, p = project_V 1_x has leak_id(p, 0) = owe(p, 0, 0) = read(over(1_x, 0)) = read(dim x) = 1 by (2). Then (−1)•p = 0 and leak_id((−1)•p, (−1)•0) = leak_id(0, 0) = 0 = max(−1, 0)·1, while a factor |a| would give 1.

### 1.2 Descent of cut maps, moves and the action of automorphisms

Let V be a view of C and W a view of D, both at g. A *cut map* f : carrier(V) → carrier(W) is a monotone legal map of subobject lattices with f(⊥) = ⊥ and f(⊤) = ⊤, acting on flags cutwise (HyperfiniteLengthCategoriesPartIV §1.3(a)).

*Definitions.*

- f *descends* (from V to W) if over(f X, f Y) is W-tiny whenever X, Y are flags on carrier(V) fitting g with over(X, Y) V-tiny.
- For a descending f, f_* : Pt(V) → Pt(W) sends p to the point of W that f X represents for every flag X representing p; (a) says that this point exists and is unique.
- f is a *cut isometry* if read_W D(f x, f y) = read_V D(x, y) for all subobjects x, y of carrier(V); both readings are defined by (b).
- For views V, W of C at g with u(V) = u(W) and an isomorphism φ : carrier(V) ≅ carrier(W) of C (HyperfiniteLengthCategoriesPartIII §3.13), whose images give a cut map x ↦ φ(x), *move(φ)* = φ_* : Pt(V) → Pt(W).
- For a ∈ Aut(carrier V), *act(a)* = move(a) : Pt(V) → Pt(V).

**Statement.**

- (a) If f descends, f_* is well defined: f X represents f_*(p) for every flag X representing p. f_*(p) is legal in (V, W, f, p), and f_* is monotone, with f_*(c(a)) = c(a), f_*(0) = 0, f_*(shift(p, a)) = shift(f_* p, a) and f_*(a•p) = a•f_*(p) for all a ∈ R_g.
- (b) For subobjects x, y of carrier(V), D(x, y) is V-small. If f is a cut isometry, then read_W over(f X, f Y) = read_V over(X, Y) for flags X, Y on carrier(V) fitting g; f descends; owe(f_* p, f_* q, a) = owe(p, q, a) for all p, q ∈ Pt(V) and a ∈ R_g; and f_* is an embedding (RestrictionToSynchronizedIntervals §1.2(b)).
- (c) Let V, W, U be views of C at g with u(V) = u(W), and φ : carrier(V) ≅ carrier(W) an isomorphism of C. Its cut map is a cut isometry, and move(φ) : V ≅ W is an isomorphism of arena objects (RestrictionToSynchronizedIntervals §1.2(c)) with inverse move(φ⁻¹), legal in (V, W, φ). φ X represents move(φ)p when X represents p; move(id) = id; and move(φ′∘φ) = move(φ′)∘move(φ) for an isomorphism φ′ : carrier(W) ≅ carrier(U) with u(W) = u(U). For p ∈ Pt(V), q ∈ Pt(U) and q′ ∈ Pt(W): leak_f(move(φ)p, q) = leak_(f∘φ)(p, q) for a map f : carrier(W) → carrier(U); leak_f(q, move(φ)p) = leak_(φ⁻¹∘f)(q, p) for a map f : carrier(U) → carrier(W); and leak_φ(p, q′) = owe(move(φ)p, q′, 0). For an internal type I of the probes' level, views v_i, w_i of C at g and isomorphisms φ_i : carrier(v_i) ≅ carrier(w_i) whose cut maps descend, with w and φ petit: if x_i ∈ Pt(v_i) is rich, then i ↦ (φ_i)_*(x_i) is rich.
- (d) For a ∈ Aut(carrier V), act(a) is an automorphism of V, and a ↦ act(a) is an action of the group Aut(carrier V) on Pt(V) (Mathlib `MulAction`): act(1) = id and act(ab) = act(a)∘act(b). a X represents act(a)p when X represents p; (V, a, p) ↦ act(a)p is legal; and for an internal type I of the probes' level, views v_i of C at g, a petit family a_i ∈ Aut(carrier v_i) and a rich family x_i ∈ Pt(v_i), i ↦ act(a_i)x_i is rich.

API:

- *Functoriality of descent.* The identity cut map descends from V to V, with id_* the identity. If f descends from V to W and f′ from W to a view U′ at g of a third length category at G, then f′∘f descends from V to U′ and (f′∘f)_* = f′_*∘f_*. Composites of cut isometries are cut isometries.
- act(a⁻¹) = act(a)⁻¹, and act(a) is legal in (V, a).

Route (T1).

- (a) Two flags representing p have V-tiny over both ways (MinimalCostLifts §1.1(b)); so their images, which fit g (HyperfiniteLengthCategoriesPartIV §4.12(a)), have W-tiny over both ways and represent one point. Monotone: p ≤ q gives over(X, Y) V-tiny for representing flags (MinimalCostLifts §1.1(b)), hence over(f X, f Y) W-tiny. Constants, shift and scale: f fixes const_t and commutes with shift and scale of flags, which act on cuts by reindexing and by ⊤ and ⊥ (HyperfiniteLengthCategoriesPartIV §§1.3(a) and 1.4(d)); then MinimalCostLifts §1.1(b) at t = val a. Legality: over a testable index a legal family of points is represented by a legal family of flags (MinimalCostLifts §1.1(c)), and the action of cut maps (HyperfiniteLengthCategoriesPartIV §1.3(d)) and projection (HyperfiniteLengthCategoriesPartVI §3.9(a)) are legal. Functoriality: (f′∘f)X = f′(f X) represents both points.
- (b) 0 ≤ D(x, y) ≤ dim x ≤ dim carrier(V) (HyperfiniteLengthCategoriesPartIII §3.9(c)), and dim carrier(V) is V-small (HyperfiniteLengthCategoriesPartIV §4.12(b)); so D(x, y) is V-small. over(X, Y) is the layer integral of D(X_t, Y_t) (HyperfiniteLengthCategoriesPartIV §2.7). With a common g-moderate box b ≥ 0 of X and Y (HyperfiniteLengthCategoriesPartIV §4.12(a)), t ↦ rel_W D(f X_t, f Y_t) and t ↦ rel_V D(X_t, Y_t) both vanish at the levels outside (−b, b], where the two cuts are both ⊤ or both ⊥ and f keeps ⊤ and ⊥; at a level inside, which is g-moderate, their values differ by a g-tiny element, by the hypothesis read through MinimalCostLifts §1.1(a). So the values of rel_W over(f X, f Y) and rel_V over(X, Y) differ by a g-tiny element (HyperfiniteLengthCategoriesPartIV §2.5(f) at s = res_G v(g), with HyperfiniteLengthCategoriesPartII §§1.1 and 2.6), and the two readings are equal. f descends, since over(X, Y) is V-tiny exactly when it reads 0. owe: at a = 0, owe(f_* p, f_* q, 0) and owe(p, q, 0) are the readings of over(f X, f Y) and over(X, Y) (MinimalCostLifts §1.1(b)); in general owe(p, q, a) = owe(shift(p, a), q, 0) (HyperfiniteLengthCategoriesPartVI §2.5(d)) and (a). d is kept by HyperfiniteLengthCategoriesPartVI §2.7(f) applied both ways, the owe of the two pairs agreeing at every threshold; with monotonicity and the constants of (a), f_* is an embedding. Composites of cut isometries: read_U′ D(f′f x, f′f y) = read_W D(f x, f y) = read_V D(x, y).
- (c) dim and D are kept by isomorphisms (HyperfiniteLengthCategoriesPartIII §3.13(c)) and the units agree, so the cut map of φ is a cut isometry and (b) applies. φ⁻¹(φ X) = X, and moves of flags respect identities and composites (HyperfiniteLengthCategoriesPartIV §1.4(e)), which gives the inverse, move(id) and move(φ′∘φ) on representing flags. For flags, leak_f(φ X, Y) = leak_(f∘φ)(X, Y), leak_f(Y, φ X) = leak_(φ⁻¹∘f)(Y, X) and leak_φ(X, Y) = over(φ X, Y) (HyperfiniteLengthCategoriesPartIV §2.7(e)); the first two are read in joint views with equal units, as u(V) = u(W), and in the third J(V, W) has the unit of W, where over(φ X, Y) reads owe(move(φ)p, q′, 0) (MinimalCostLifts §1.1(b)). *Rich families.* v is petit, as x is rich (axiom (R), HyperfiniteLengthCategoriesPartVI §1.1). If C has wealth (HyperfiniteLengthCategoriesPartV §3.14): x_i = project(X_i) for a rich family of flags X (HyperfiniteLengthCategoriesPartVI §3.9(a)), and (φ_i)_*(x_i) = project(φ_i X_i) by (a); the graphs of the petit family φ, subobjects of the products of the carriers (HyperfiniteLengthCategoriesPartIII §§3.11 and 3.12(a)), are rich (HyperfiniteLengthCategoriesPartV §4.15(b)), so the images under the φ_i of rich families of subobjects are rich (HyperfiniteLengthCategoriesPartV §4.15(c)), the φ_i X_i are rich flags (HyperfiniteLengthCategoriesPartV §4.16(b), w being petit), and rich flags over the petit views w project to rich points (HyperfiniteLengthCategoriesPartVI §3.9(a)). If C has no wealth: x is petit (HyperfiniteLengthCategoriesPartVI §3.9(a)), so i ↦ (φ_i)_*(x_i), a legal function of the petit families v, w, φ and x, is petit (HyperfiniteLengthCategoriesPartV §3.11(a)), and petit points of petit views are rich (axiom (R)). At constant families, which are petit (HyperfiniteLengthCategoriesPartV §3.11(a)), this gives that move(φ) and its inverse send rich families to rich families (HyperfiniteLengthCategoriesPartV §3.12(c)); legality in (V, W, φ) is the criterion of RestrictionToSynchronizedIntervals §1.2(c), a legal family over a probe being petit (HyperfiniteLengthCategoriesPartV §3.11(a)).
- (d) (c) with W = V and φ = a: move(1) = id and move(ab) = move(a)∘move(b) are the laws of a group action, and act(a⁻¹) = act(a)⁻¹ follows. The rich clause is (c) with w = v and φ = a, v being petit as x is rich.

*Needs:* MinimalCostLifts 1.1; 1.1; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.11; HyperfiniteLengthCategoriesPartIII 3.12; HyperfiniteLengthCategoriesPartIII 3.13; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 4.12; HyperfiniteLengthCategoriesPartV 3.11; HyperfiniteLengthCategoriesPartV 3.12; HyperfiniteLengthCategoriesPartV 3.14; HyperfiniteLengthCategoriesPartV 4.15; HyperfiniteLengthCategoriesPartV 4.16; HyperfiniteLengthCategoriesPartV 4.17; HyperfiniteLengthCategoriesPartVI 1.1; HyperfiniteLengthCategoriesPartVI 1.2; HyperfiniteLengthCategoriesPartVI 2.5; HyperfiniteLengthCategoriesPartVI 2.7; HyperfiniteLengthCategoriesPartVI 3.9; RestrictionToSynchronizedIntervals §1.2; Mathlib `MulAction`, `Monotone`.

Locators: OAI26lib RC/Flags/Descend.lean (Descends, Descends.map, Projects.map, map_project, legal_map, mono, const, zero, shift, scale, small_sub_leak, CutIsometry, CutIsometry.over, descends, owe_zero, owe, embeds); RC/Flags/ViewMove.lean (move_isometry, rich_desc_move, move, legal_move, Projects.move, move_project, move_refl, move_symm, move_trans, leak_move, leak_move_right, leak_eq_owe, act, legal_act, act_one, act_mul, act_inv, Projects.act, the MulAction instance, smul_act, legal_smul_act, rich_smul_act); RC/Rich/Move.lean (rich_move, rich_smul, rich_sub_smul: under wealth, moves of rich flags along isomorphisms with rich graphs over petit targets are rich, the steps of the rich route of (c) and (d)). The library defines f_* through a representing flag taken by choice; the definition above is by the property that (a) shows determines it. Descent, cut isometries, moves of views and act are the collection's own. HyperfiniteLengthCategoriesPartVI §2.7(f), which keeps d, compares hinge functionals at every threshold, as the increasing convex order of StochasticOrders §4.1 compares stop-loss transforms of probability laws; its form for measures on ℝ, on a window and on a half-line, is the section HyperfiniteLengthCategoriesPartVI adds to StochasticOrders Layer 4, and §2.7(f) is its counterpart for joint laws, not an instance.

*Status:* T1; the rich clauses of (c) and (d), and through them the clauses that move(φ) and act(a) send rich families to rich families, as isomorphisms of arena objects must, and are legal in (V, W, φ) and (V, a): T1 given HyperfiniteLengthCategoriesPartV §§4.15(c), 4.16(b) and 4.17(a)–(b), which are T2 where they stand.

**Checks.**

- *Descent depends on the units.* With g < G, ℓ of dimension 1, V = (ℓ, unit res_G v(G)) and W = (ℓ, unit 1) as in the first Check of 1.1, the identity cut map does not descend from V to W: over(const_1, 0) = 1 is V-tiny but not W-tiny, as read_W 1 = 1. It descends from W to V, since a W-tiny x ≥ 0 has 0 ≤ rel_V x ≤ rel_W x.
- *Descent without isometry.* Let E be an object of C of dimension 2 with distinct subobjects x, y of dimension 1, and π : E → F a surjective map onto an object F of dimension 1 with ker π different from x and y, so that π(x) = π(y) = ⊤ (as the first projection K² → K does to two lines other than the second axis). Take V = (E, unit 1) and W = (F, unit 1), views at g. The image cut map of π descends, since D(π x′, π y′) ≤ D(x′, y′) for all subobjects x′, y′ (HyperfiniteLengthCategoriesPartIII §3.12(d)) gives over(π X, π Y) ≤ over(X, Y). It is not a cut isometry: D(π x, π y) = D(⊤, ⊤) = 0, while D(x, y) = 1 reads 1. And π_* is not an embedding: π(1_x) = π(1_y) = 1_⊤ = const_1, so π_* sends project 1_x and project 1_y to c(1), while d₁(1_x, 1_y) = 2 reads 2.
- *The action is a left action.* Let carrier(V) have dimension 2, with three subobjects ℓ₁, ℓ₂, ℓ₃ of dimension 1, pairwise meets ⊥, and automorphisms a, b with a exchanging ℓ₁, ℓ₂ and fixing ℓ₃ and b exchanging ℓ₂, ℓ₃ and fixing ℓ₁, as GL₂(𝔽₂) acts on the three lines of 𝔽₂² (HyperfiniteLengthCategoriesPartIII §3.13, Checks); let u(V) = 1. As a moves 1_ℓ to 1_(a ℓ), act(ab)(project 1_ℓ₁) = project 1_(a(b(ℓ₁))) = project 1_ℓ₂, while a right action would give project 1_(b(a(ℓ₁))) = project 1_ℓ₃; the two points differ, as d₁(1_ℓ₂, 1_ℓ₃) = 2 reads 2.
- *Leakage along an automorphism.* In the same view, with p = project 1_ℓ₁: leak_a(p, project 1_ℓ₂) reads the integral of D(a ℓ₁, ℓ₂) = D(ℓ₂, ℓ₂) = 0 over (0, 1], and leak_a(p, p) reads D(ℓ₂, ℓ₁) = 1; these are owe(project 1_ℓ₂, project 1_ℓ₂, 0) = 0 and owe(project 1_ℓ₂, project 1_ℓ₁, 0) = read(over(1_ℓ₂, 1_ℓ₁)) = 1, as (c) says.

### 1.3 Drops of precision

Let A be an arena at a scale h and B an arena at g (HyperfiniteLengthCategoriesPartVI §1.1); V is an object of A and W an object of B.

**Statement.**

- (a) *Tracking and fitting.* a ∈ R_h *tracks* b ∈ R_g if val a − val b is g-tiny; then b = res_g(val a) and val a is g-moderate, and every a with val a g-moderate tracks res_g(val a). 0 and 1 track 0 and 1, and if a tracks b and a′ tracks b′, then a + a′, a − a′, a·a′, max(a, a′), min(a, a′), |a| and √a track b + b′, b − b′, b·b′, max(b, b′), min(b, b′), |b| and √b. A point x ∈ Pt(V) *fits* g if it has a box a with val a g-moderate; then it has such a box with a ≥ 0, and it fits every g′ ≥ g. Every point fits h. c(a) and clip(x, a) fit g when val a is g-moderate (x any point). If x and y fit g, they have a common box a ≥ 0 with val a g-moderate, and x + y, x ⊔ y, x ⊓ y, seg(x, y, t) for any t ∈ R_h, and a•x, shift(x, a) for val a g-moderate, fit g.
- (b) *Drops.* A *drop* from V to W is a map δ : Pt(V) → Pt(W), with g ≤ h, legal as a function of the points fitting g, such that for x, y fitting g and a tracking b: π(x, y) tracks π(δx, δy); δ(c(a)) = c(b); δ(x + y) = δx + δy; δ(x ⊔ y) = δx ⊔ δy; δ(x ⊓ y) = δx ⊓ δy; δ(a•x) = b•δx. Nothing is asked of δ at points not fitting g. Drops carry the law of δ on the points fitting g (HyperfiniteLengthCategories §4.9(c)); every drop is legal.
- (c) For a drop δ, x, y fitting g and a tracking b: δ(0) = 0; δ(shift(x, a)) = shift(δx, b); δ(clip(x, a)) = clip(δx, b); δ(seg(x, y, a)) = seg(δx, δy, b); tr x, d(x, y), norm x, owe(x, y, a), tail(x, y, a) and d₁(x, y) track tr δx, d(δx, δy), norm δx, owe(δx, δy, b), tail(δx, δy, b) and d₁(δx, δy); m(V) tracks m(W); δx ≤ δy if and only if val owe(x, y, 0) is g-tiny; δx = δy if and only if val d(x, y) is g-tiny; x ≤ y gives δx ≤ δy; and if x has box a, δx has box b.

API:

- *Composites.* For a third arena at a scale k ≤ g, a drop from V to W followed by a drop from W to an object of it is a drop, by the composites of 0.5.

Route (T1). This section is 0.5 for K = R_h, L = R_g, O = {a ∈ R_h : val a g-moderate}, ρ(a) = res_g(val a), P = Pt(V) and Q = Pt(W).

- *The instance.* R_h and R_g are linearly ordered fields with square-root maps (HyperfiniteLengthCategoriesPartII §2.6(a), (c)), and Pt(V), Pt(W) are pair-law cones over them (HyperfiniteLengthCategoriesPartVI §1.1). val is an ordered ring embedding with moderate values (HyperfiniteLengthCategoriesPartII §2.6(a)), and the g-moderate elements of ℝˢ contain 0 and 1 and are closed under sums, differences, products and smaller absolute values (HyperfiniteLengthCategoriesPartII §1.2(d)); so O is a convex subring of R_h. res_g is a ring homomorphism on the g-moderate elements (HyperfiniteLengthCategoriesPartII §2.6(b)), so ρ is one on O.
- *Tracking.* If a tracks b, val b is g-moderate, so val a = val b + (val a − val b) is g-moderate, and res_g(val a) = res_g(val b) = b (HyperfiniteLengthCategoriesPartII §2.6(b)); conversely, for val a g-moderate, val a − val(res_g val a) is g-tiny (HyperfiniteLengthCategoriesPartII §2.6(b)). So a tracks b exactly when a ρ-tracks b, and for z ∈ O, ρ(z) = 0 exactly when val z is g-tiny. A point fits g exactly when it fits O, and a drop is a ρ-drop that is legal on the points fitting g, with g ≤ h.
- (a) is 0.5(a)–(b), with: a g-moderate element is g′-moderate for g′ ≥ g (HyperfiniteLengthCategoriesPartII §1.2(d)); every point has a box b ∈ R_h (HyperfiniteLengthCategoriesPartVI §1.2(a)), and val b is h-moderate. (c) is 0.5(c). In the arena, the facts of HyperfiniteLengthCategoriesPartVI §0.18 that 0.5 uses are those of HyperfiniteLengthCategoriesPartVI §2.5(c)–(e) and §1.2(b), and the tracking laws of 0.5(a) are the laws of the residue map (HyperfiniteLengthCategoriesPartII §2.6(b)–(c)).
- *Legality.* A drop's law is the law of the function x ↦ δx on the points fitting g, pulled back into the space of such functions (HyperfiniteLengthCategories §4.9(c)), and every drop is legal by its defining property.
- *Composites.* For a drop from V to W and a drop from W to an object of an arena at k ≤ g, 0.5 gives a drop for O″ = {a ∈ R_h : val a g-moderate and val(res_g val a) k-moderate}, which is {a : val a k-moderate}, with σ∘ρ(a) = res_k(val a): a g-tiny element is k-tiny (HyperfiniteLengthCategoriesPartII §1.2(d)). A point fitting k has an image fitting k by the box clause of (c), and the composite of the two legal maps is legal.

*Needs:* 0.5; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartVI 1.1; HyperfiniteLengthCategoriesPartVI 1.2; HyperfiniteLengthCategoriesPartVI 2.5.

Locators: OAI26lib RC/Flags/Drop.lean (Tracks, Tracks.eq, Tracks.mod, tracks, Pt.Fits, box.fits, Fits.up, Fits.bound, fits_const, fits_zero, fits_clip, fits_same, Fits.both, Fits.add, Fits.smul, Fits.shift, Fits.seg, Fits.sup, Fits.inf, the structure Drop with its law and AllLegal instance, Drop.zero, shift, clip, seg, tr, mass, d, norm, owe, tail, owe_zero, d₁, le_iff, eq_iff, mono, box). The library applies the tracking laws of (a) inside these proofs through the residue laws; the drops of precision are the collection's own.

*Status:* T1.

**Checks.**

- *A nonzero element that tracks 0.* Let g < h and a = res_h(1/v(h)). Then a ≠ 0 in R_h, as 1/v(h) is h-moderate and not h-tiny, while val a differs from 1/v(h) by an h-tiny, hence g-tiny, element and 1/v(h) is g-tiny; so a tracks 0. Every drop δ therefore has δ(c(a)) = c(0) = 0 = δ(0). This agrees with (c): d(c(a), 0) = a·√m(V), and val m(V) is g-moderate since m(V) tracks m(W), so val d(c(a), 0) is g-tiny.
- *The order criterion is not the order.* With a as above, c(a) ≰ 0 when m(V) ≠ 0 (owe(c(a), 0, 0) = a·m(V) > 0), yet δ(c(a)) ≤ δ(0), as (c) says: val owe(c(a), 0, 0) = val(a·m(V)) is g-tiny.
- *At one scale, tracking is equality.* At g = h, a tracks b exactly when a = b (two elements of R_g whose values differ by a g-tiny element are equal, HyperfiniteLengthCategoriesPartII §2.6(a)), and a drop from V to W at one scale keeps π, the constants, sums, meets, joins and scalars on all points.

### 1.4 Refinement of a view and its drop

Let g ≤ h ≤ G and V be a view of C at g.

*Definitions.*

- refine(V) is the view of C at h with the carrier and the unit of V; it is legal in V.
- drop : Pt(refine V) → Pt(V) sends a point x fitting g (1.3(a)) to the point of V that every flag fitting g and representing x in refine(V) represents in V, and every other x to 0; (c) says that for x fitting g such flags exist and represent one point of V.

**Statement.**

- (a) If x ∈ R_G reads a in refine(V) and b in V (MinimalCostLifts §1.1(a)), then a tracks b. A refine(V)-tiny x is V-tiny. If X represents x in refine(V) (MinimalCostLifts §1.1(b)) and X fits g, then x fits g.
- (b) Let A be an arena at h and g any scale. For a testable I, a legal family of objects V_i of A and a legal family of points z_i ∈ Pt(V_i) fitting g, there is a legal b : I → ℝˢ with every b_i ≥ 0 and g-moderate and every val d₁(z_i, clip(z_i, res_h b_i)) g-tiny.
- (c) For x fitting g, a flag fitting g that represents x in refine(V) exists, and every such flag represents drop(x) in V. drop is a drop from refine(V) to V (1.3), legal in V. drop(project_(refine V) X) = project_V X for every flag X fitting g, and every p ∈ Pt(V) is drop(z) for some z fitting g.
- (d) Let W be a second view of C at g and x ∈ Pt(refine V), z ∈ Pt(refine W) fit g. For a map f : carrier(V) → carrier(W), leak_f(x, z) tracks leak_f(drop x, drop z). For an isomorphism φ : carrier(V) ≅ carrier(W) with u(V) = u(W), drop(move(φ)x) = move(φ)(drop x); for a ∈ Aut(carrier V), drop(act(a)x) = act(a)(drop x).

API:

- The carrier and the unit of refine(V) are those of V, and refine(V) = V when h = g.
- refine(J(V, W)) = J(refine V, refine W) for a second view W at g.

Route (T1).

- (a) The unit, hence rel, is the same, and an h-tiny element is g-tiny, as g ≤ h (HyperfiniteLengthCategoriesPartII §1.2(d)): val a − val b = (val rel x − val b) − (val rel x − val a). A g-moderate box t of X gives the box res_h t of x (MinimalCostLifts §1.1(b)), and val(res_h t) differs from t by an h-tiny element, so it is g-moderate.
- (b) *If h ≤ g:* the z_i have a common box b ≥ 0 in R_h, as I is testable (HyperfiniteLengthCategoriesPartVI §1.2(a)); take b_i = val b, which is h-moderate, hence g-moderate (HyperfiniteLengthCategoriesPartII §1.2(d)), and clip(z_i, b) = z_i (HyperfiniteLengthCategoriesPartVI §2.5(e)), so d₁(z_i, z_i) = 0. *If g < h:* let cap be the cap mesh of h on the testable mesh M (HyperfiniteLengthCategoriesPartII §3.9(e)), and price_i(t) = β + res_h(v(h))·d₁(z_i, clip(z_i, β)) with β = res_h cap(t), legal in (i, t) (HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartVI §1.2). A legal family t_i minimises price_i over M (HyperfiniteLengthCategoriesPartII §3.8(e), (f)). z_i has a box b₀ ≥ 0 with val b₀ g-moderate (1.3(a)); as g < h, b₀ ≤ res_h v(h), so b₀ = res_h cap(t₀) for some t₀, where clip(z_i, b₀) = z_i and the price is b₀. At t_i both terms are ≥ 0 with sum at most b₀: so cap(t_i) is g-moderate, and val d₁(z_i, clip(z_i, res_h cap(t_i))) is at most val b₀/v(h) up to an h-tiny error, hence g-tiny, since 1/v(h) is g-tiny for g < h. Take b_i = cap(t_i).
- (c) *Existence:* a box a ≥ 0 of x with val a g-moderate (1.3(a)) and MinimalCostLifts §1.1(c) at t = val a give a representing flag with box val a, which fits g. *Independence:* two such flags have refine(V)-tiny d₁ (MinimalCostLifts §1.1(b)), V-tiny by (a), and so represent one point of V. *Drop laws:* flags fitting g that represent the operands in refine(V) represent them in V, the operations on flags, which keep fitting g (HyperfiniteLengthCategoriesPartIV §4.12(a)), represent those on points in both views (MinimalCostLifts §1.1(b)), and readings track by (a); const(val a) represents c(a) in refine(V), and c(b) in V when a tracks b. *Legality,* jointly in the view and the point, over a testable I: for a legal family of views v_i at g and a legal family of points z_i ∈ Pt(refine v_i) fitting g, with b as in (b) and legal flags X_i representing z_i in refine(v_i) (MinimalCostLifts §1.1(c)), clip(X_i, b_i) fits g (HyperfiniteLengthCategoriesPartIV §4.12(a)) and represents clip(z_i, res_h b_i) in refine(v_i) (MinimalCostLifts §1.1(b)); its d₁ to a flag fitting g that represents z_i reads a g-tiny value, so both represent drop(z_i) in v_i (MinimalCostLifts §1.1(b)); thus drop(z_i) = project_(v_i) clip(X_i, b_i), a legal family. *Onto:* p = project_V X for a flag X fitting g (HyperfiniteLengthCategoriesPartVI §3.9(a)), and z = project_(refine V) X fits g by (a).
- (d) The joint view of the refinements is the refinement of the joint view; (a) for the two readings of leak_f(X, Z), with X, Z flags fitting g representing x, z in the refinements and drop x, drop z in V, W (c), and 1.1(a). φ X fits g and represents both moved points (1.2(c)); act is the case W = V, φ = a.

*Needs:* MinimalCostLifts 1.1; 1.1; 1.2; 1.3; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 3.9; HyperfiniteLengthCategoriesPartIV 4.12; HyperfiniteLengthCategoriesPartVI 1.1; HyperfiniteLengthCategoriesPartVI 1.2; HyperfiniteLengthCategoriesPartVI 2.5; HyperfiniteLengthCategoriesPartVI 3.9.

Locators: OAI26lib RC/Flags/Refine.lean (refine, legal_refine, carrier_refine, unit_refine, tracks_refine, Tiny.of_refine, fits_refine, Pt.fit_clips, drop, legal_drop, drops, drop_rep, drop_project, drop_onto, drop_leak, drop_move, drop_act). The library defines drop through a representing flag taken by choice; the definition above is by the property that (c) shows determines it, with the junk value 0 off the points fitting g. In the case h ≤ g of (b) the library takes the common box over a testable index of HyperfiniteLengthCategoriesPartVI §1.2(a); RestrictionToSynchronizedIntervals §1.1(c) gives the same common box over every internal index type of the probes' level. Refinement and its drop are the collection's own.

*Status:* T1.

**Checks.**

- *Refining at the same scale.* For h = g, refine(V) = V, every point fits g, and drop is the identity: a flag fitting g that represents x in V represents x.
- *The drop identifies.* For g < h and a = res_h(1/v(h)) (1.3, Checks), drop(c(a)) = c(0) = 0 although c(a) ≠ 0 in refine(V) whenever m(refine V) ≠ 0: the readings at h see what the readings at g do not.
- *Nothing is asked off the fitting points.* Let g < h, let V have weight 1 (the probability view of an object of positive dimension, HyperfiniteLengthCategoriesPartVI §3.9(d)) and b = res_h v(h) ∈ R_h. c(b) does not fit g: refine(V) has weight 1 too, so a box a of c(b) has a ≥ b, and val b is not g-moderate. So drop(c(b)) = 0, while drop(c(1)) = c(1). Thus c(1) ≤ c(b) but drop(c(1)) = c(1) ≰ 0 = drop(c(b)) (owe(c(1), 0, 0) = 1): monotonicity holds only on the points fitting g, as 1.3(c) states it.
- *Tiny at h and at g.* For g < h, x = u(V)·res_G(1/v(h)) has rel x = res_G(1/v(h)), whose value is h-moderate and not h-tiny but is g-tiny: x reads res_h(1/v(h)) ≠ 0 in refine(V) and 0 in V, and res_h(1/v(h)) tracks 0, as (a) says.

### Examples

The joint view of two views with different units, and the representative-dependence of a reading at the smaller unit (1.1, Checks). Moves along automorphisms of a plane permuting three lines, and the left action they give (1.2, Checks). The drop of a refinement, which identifies the constants c(a) and 0 for a = res_h(1/v(h)) and is the identity at h = g (1.3 and 1.4, Checks).

### Dependencies

1.1 uses MinimalCostLifts 1.1, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIV 2.7, HyperfiniteLengthCategoriesPartIV 3.11, HyperfiniteLengthCategoriesPartIV 4.12, HyperfiniteLengthCategoriesPartVI 1.2, HyperfiniteLengthCategoriesPartVI 2.5 and HyperfiniteLengthCategoriesPartVI 3.9. 1.2 uses 1.1, MinimalCostLifts 1.1, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.11, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIV 1.3, HyperfiniteLengthCategoriesPartIV 1.4, HyperfiniteLengthCategoriesPartIV 2.5, HyperfiniteLengthCategoriesPartIV 2.7, HyperfiniteLengthCategoriesPartIV 4.12, HyperfiniteLengthCategoriesPartV 3.11, HyperfiniteLengthCategoriesPartV 3.12, HyperfiniteLengthCategoriesPartV 3.14, HyperfiniteLengthCategoriesPartV 4.15, HyperfiniteLengthCategoriesPartV 4.16, HyperfiniteLengthCategoriesPartV 4.17, HyperfiniteLengthCategoriesPartVI 1.1, HyperfiniteLengthCategoriesPartVI 1.2, HyperfiniteLengthCategoriesPartVI 2.5, HyperfiniteLengthCategoriesPartVI 2.7, HyperfiniteLengthCategoriesPartVI 3.9 and RestrictionToSynchronizedIntervals §1.2, with Mathlib `MulAction` and `Monotone`; its rich clauses use the HyperfiniteLengthCategoriesPartV sections. 1.3 uses 0.5, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartVI 1.1, HyperfiniteLengthCategoriesPartVI 1.2 and HyperfiniteLengthCategoriesPartVI 2.5. 1.4 uses 1.1, 1.2, 1.3, MinimalCostLifts 1.1, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 3.8, HyperfiniteLengthCategoriesPartII 3.9, HyperfiniteLengthCategoriesPartIV 4.12, HyperfiniteLengthCategoriesPartVI 1.1, HyperfiniteLengthCategoriesPartVI 1.2, HyperfiniteLengthCategoriesPartVI 2.5 and HyperfiniteLengthCategoriesPartVI 3.9.

## Downstream consumers

These cite this roadmap by its short references (Conventions) or by its ids.

- *SimultaneousTranslatedFlagsPartV* uses leakage between points with its subadditivity and composition at equal units (1.1(a), 1.1(b)(3), 1.1(b)(4)), the action of automorphisms on the views of a slot (1.2, 1.2(c), 1.2(d)), and points fitting a scale with their common boxes and the tracking of d under a drop (1.3, 1.3(a), 1.3(c)).
- *SimultaneousTranslatedFlagsPartVI* uses the drop of a refined view with its compatibility with leakage and the action (1.2(d), 1.3(a), 1.3(c), 1.4, 1.4(c), 1.4(d)).
- *SimultaneousVerticalRestrictionPartII* uses drops and the drop from the refinement of the view of a slot (1.3(b), 1.4, 1.4(c)).
- *PresentationsOfRampStatesPartII* uses the action (1.2(d)), tracking, fitting and drops (1.3(a)–(c)) and refinement with its drop (1.4(a)–(d)), to read envelopes at a coarser precision.
- Through these, the two results of the Summary: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.

## Scope and ownership

This roadmap owns:

- tracking along a ring homomorphism of a convex subring, fitting a convex subring and drops between pair-law cones over two ordered fields with square roots, with their calculus and composites (0.5);
- the joint view of two views and the leakage between points of views along maps of the length category, with its existence, uniqueness, legality and rules (1.1);
- descent of cut maps between views of two length categories and the induced maps of points, cut isometries, moves of views along isomorphisms of carriers with equal units, their leakage identities and richness, and the action of the automorphism group of the carrier on the points (1.2);
- tracking between residue fields, points fitting a scale, drops of precision between arenas and their calculus (1.3);
- the refinement of a view at a finer scale, the clipping lemma on any arena, the drop of a refinement and its compatibility with leakage, moves and the action (1.4).

It cites and does not restate:

- readings of elements of R_G in a view, representing flags with their laws and the legal lifting of points to flags (MinimalCostLifts §1.1);
- internal types, testable types and probes, laws, legality and its closure rules (HyperfiniteLengthCategories §§3.8, 4.9 and 4.11);
- growth relations, scales, moderate and tiny elements, R_g with val, res and square roots, legal residue families, legal extrema and the cap mesh (HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8 and 3.9);
- length categories, subobjects, dim and D, relations, maps, graphs, isomorphisms and automorphism groups (HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 and 3.11–3.13);
- flags, cut maps and their action, shift, scale, clip and seg of flags, moves of flags, layer integrals with the levelwise comparison, over, leak_f of flags with its rules, feed, fitting, charts, reading and the points of a chart (HyperfiniteLengthCategoriesPartIV §§1.3, 1.4, 2.5, 2.7, 3.11, 4.12 and 4.13);
- petit and rich families, rich spaces, wealth, rich subobjects and images, rich flags and rich chart points (HyperfiniteLengthCategoriesPartV §§3.11, 3.12, 3.14 and 4.15–4.17);
- pair-law cones with their joint calculus and identities, arenas with the axioms (B) and (R), the derived operations and boxes, the order through owe, the comparison of hinge functionals, the arena of views and projection (HyperfiniteLengthCategoriesPartVI §§0.17, 0.18, 1.1, 1.2, 2.5–2.7 and 3.9);
- common boxes over every internal index type of the probes' level, embeddings and isomorphisms of arena objects with their automorphism groups (RestrictionToSynchronizedIntervals §§1.1 and 1.2);
- convex subrings of an ordered field (NonstandardExtensionsAndTransfer §0.13).

Boundaries:

- The readings and representing flags of MinimalCostLifts §1.1 are this roadmap's only input from MinimalCostLifts.
- The lifts of least cost, the envelopes, tracks, tubes and bars are MinimalCostLifts's, and this roadmap does not treat them.
- The stop-loss comparison of measures on ℝ on a window and a half-line is the section HyperfiniteLengthCategoriesPartVI adds to StochasticOrders Layer 4; StochasticOrders §4.1 is compared in 1.2, not applied.

## Exact supplier contracts

### From Mathlib

- `Field` (Mathlib/Algebra/Field/Defs.lean), `LinearOrder` (Mathlib/Order/Defs/LinearOrder.lean) and `IsStrictOrderedRing` (Mathlib/Algebra/Order/Ring/Defs.lean): the linearly ordered fields of 0.5. `Lattice` (Mathlib/Order/Defs/Lattice.lean): the order structure of a pair-law cone. `Subring` (Mathlib/Algebra/Ring/Subring/Defs.lean): O in 0.5; `Subring.toIsStrictOrderedRing` (Mathlib/Algebra/Ring/Subring/Order.lean): O with the order of K is a strict ordered ring. `RingHom` (Mathlib/Algebra/Ring/Hom/Defs.lean): ρ in 0.5. `ringHom_monotone` (Mathlib/Algebra/Order/Archimedean/Real/Hom.lean: a ring homomorphism from an ordered ring in which every nonnegative element is a square into a linearly ordered ring is monotone): the monotonicity of ρ in 0.5(a). `Monotone` (Mathlib/Order/Monotone/Defs.lean): 0.5(a) and 1.2(a).
- `MulAction` (Mathlib/Algebra/Group/Action/Defs.lean: an action of a monoid with 1•x = x and (ab)•x = a•(b•x)), for the action of 1.2(d).
- Compared in the Checks of 0.5: `ArchimedeanClass.FiniteElement` (Mathlib/Algebra/Order/Ring/StandardPart.lean: the valuation subring of the elements bounded by a natural number), `ArchimedeanClass.stdPart` (the same file: the standard part, 0 on infinite elements), `ArchimedeanClass.stdPart_add` and `ArchimedeanClass.stdPart_mul` (additivity and multiplicativity on finite elements).

### From TauCetiRoadmap.MinimalCostLifts

- §1.1(a): for a view V at g, x ∈ R_G *reads* a ∈ R_g in V if x is V-small with read_V x = a, equivalently val rel_V x − val a is g-tiny; readings are additive, subtractive and monotone; x reads 0 exactly when x is V-tiny; z·x reads e·a when x reads a and val z − val e is g-tiny; at equal units a reading in V is a reading in W; and a nonnegative x reading a in V reads in a view W with u(V) ≤ u(W) some c ≤ a.
- §1.1(b): a flag X *represents* p ∈ Pt(V) if X fits g and project_V X = p. Every point is represented and a flag represents at most one point; for X, Y representing p, q: p ≤ q exactly when over(X, Y) is V-tiny, p = q exactly when d₁(X, Y) is V-tiny; the pairing, d₁, over (as owe(·, ·, 0)) and tr of X, Y read those of p, q; X + Y, X ⊓ Y, X ⊔ Y represent p + q, p ⊓ q, p ⊔ q; for t ∈ ℝˢ and a ∈ R_g with t − val a g-tiny, const(t), scale(X, t), shift(X, t), clip(X, t) and seg(X, Y, t) represent c(a), a•p, shift(p, a), clip(p, a) and seg(p, q, a); and a box t of X gives the box a of p.
- §1.1(c): over a testable index a legal family of points of legal views is represented by a legal family of flags, and a point with box a is represented by a flag with box t for every t ≥ 0 with t − val a g-tiny.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §3.8: testable types and probes, each testable type an internal retract of a probe; §4.9: spaces, laws, plots, legality and the pulled-back and function laws (§4.9(c)); §4.11: the closure rules of legality.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1: the growth relations ≼_g, ≤ₐ_g, =ₐ_g; §1.2: scales, v(g), the order of scales, g-moderate and g-tiny elements with their closure laws, moderate at g giving moderate at every g′ ≥ g and tiny at g′ giving tiny at every g ≤ g′ (§1.2(d)).
- §2.6: R_g with val, an injective ordered ring map with moderate values (§2.6(a)); res_g, with x =ₐ_g val(res_g x) for g-moderate x, res_g(val z) = z and res_g a ring homomorphism on g-moderate elements (§2.6(b)); square roots (§2.6(c)). §2.7: legality on R_g.
- §3.8(e)–(f): extrema and legal minimisers of legal families over testable types; §3.9(e): the cap mesh, every element of [0, res v(h)] being res cap(t) for some t of the mesh.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §2.4: length categories at G; §3.9(c): dim and D(x, y) = dim x − dim(x ⊓ y), with 0 ≤ D(x, y) ≤ dim x ≤ dim of the object; §3.11: relations and graphs; §3.12: maps, sums, negatives, composites, images and the graph of a map (§3.12(a)), D(f x, f y) ≤ D(x, y) by §3.12(d); §3.13(c): isomorphisms keep dim and D, and the automorphisms of an object form a group.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

- §1.3(a), (d): cut maps, their legal action on flags fixing const_t and 0; §1.4(d)–(e): shift and scale as rescorings commuting with cut maps, and moves of flags along isomorphisms with identities, composites and inverses.
- §2.5(f): the levelwise comparison of layer integrals; §2.7: over and leak_f of flags, with (c) their rules (the triangle rule, leak_id = over, sign, sums, composition, sorting), (d) the bound by a multiple of the rank, (e) leakage under moves and (f) legality; §3.11(b), (d): over of constants, feed with leak_f(X, Y) = d₁(Y, feed(X, f, Y)), and the rules of leak_f under shifting, scaling, segments, sums and clipping of both flags.
- §4.12: fitting a scale, kept by cut maps, the lattice operations, sums, shifts, scalings, clips and feed, common boxes (§4.12(a)), charts with rel and read (§4.12(b)), chart-small pairings, d₁, over and tr (§4.12(c)) and legality (§4.12(d)); §4.13: the points of a chart.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

- §3.11(a): petit families; §3.12: rich spaces, rich families and maps sending rich to rich; §3.14: wealth; §4.15(b)–(c): richness of petit families of subobjects of petit objects and of images under maps with rich graphs; §4.16(b): images of rich flags under cut maps that send rich to rich, over petit targets; §4.17(a)–(b): rich chart points. Their routes are outlines of the collection's steps (T2 where they stand).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- §0.17: pair-law cones over a linearly ordered field with square roots, the derived operations and the joint calculus (§0.17(b)); §0.18: identities and order, in particular (a) d = 0 exactly at equality, (c) tr c(a) = a·m, (d) owe(X, Y, 0) = 0 exactly when X ≤ Y, (e) boxes.
- §1.1: arenas, with the axioms (B) and (R); §1.2: derived operations, every point having a box and common boxes over testable index types (§1.2(a)), and the joint calculus (§1.2(b)); §2.5: identities, order and boxes in an arena; §2.6(a): norm(a•x) = max(a, 0)·norm x; §2.7(f): d(X, Y) ≤ d(Z, W) when the owe of (X, Y) and (Y, X) are at most those of (Z, W) at every threshold t ≤ 0, for points of objects of two arenas at g.
- §3.9: the arena of views, projection, legal and onto, with legal and rich lifting of families (§3.9(a)), the reading of order, d₁, owe and the pairing (§3.9(b)) and of the operations (§3.9(c)), and the fine and probability views (§3.9(d)).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervals

- §1.1(c): a common box of legal families of points over every internal index type of the probes' level (compared in 1.4(b)).
- §1.2(b): embeddings of arena objects (distance-preserving, monotone, fixing constants) and their consequences; §1.2(c): isomorphisms of arena objects (inverse maps, an embedding, both legal and both sending rich families to rich families), their law and legality criterion, and the automorphism group acting on the points. §0.19(b), embeddings of pair-law cones, is used by a Check of 0.5 only.

### From TauCetiRoadmap.NonstandardExtensionsAndTransfer

- §0.13: convex subrings of an ordered field (a subring containing every element between two of its elements), for the setting of 0.5; its clause (c), the monotone residue map onto the ordered residue field, is compared there.

### Compared only

- StochasticOrders §4.1 (the increasing convex order through stop-loss transforms), in the Locators of 1.2.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory/RankCircuits, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files RC/Flags/ViewLeak.lean, RC/Flags/Descend.lean, RC/Flags/ViewMove.lean, RC/Flags/Drop.lean, RC/Flags/Refine.lean and RC/Rich/Move.lean and their declarations.
