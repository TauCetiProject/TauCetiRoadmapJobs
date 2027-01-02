# Roadmap: growth bounds and rank estimates for depth matrices, part II

**Summary.** The end goal this roadmap serves is the theorem, stated in the source collection given inputs it names, that for every abelian variety over a number field the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points and the leading coefficient there is the predicted one (LeadingTermsOfLFunctionsOfAbelianVarieties). It is reached through GrowthBoundsAndRankEstimatesForDepthMatricesPartIII, which turns the grading of paths by slack into rank estimates for depth matrices, and through RankTestsAndFrameConditionsPartIII, which applies the chain estimate to products of two propagators; both take from this part the uniform bounds for products of infinite matrices of arrows along chains.

The objects live in a preadditive category C whose Hom sets carry topologies. A *matrix* F : X → Y between two families of objects has an arrow F(y, x) : X_x → Y_y for every pair of indices, and the product is (F·G)(z, x) = Σ′_y F(y, x) ≫ G(z, y), the chosen unconditional sum. A *weight system* S marks families of arrows (F_i : X_i → Y_i) as good at a size u, a tag r and a weight w; it is *lawful* when twelve closure laws hold, among them composition along chains of polynomially bounded length and summation of series whose terms lose weight with a degree. A *label* l = (a, b, K) is a delay interval [a, b] with a rate budget K > 0; it penalises an entry from input depth x to output depth y by φ_l(x, y) = −max(x − s_l(y), 0)/K with s_l(y) = max(e^(−a)y, e^(−b)y). On *depth sequences*, families of objects at integer depths with moderately many indices of each absolute depth, a family of matrices has the *depth weight* D_S(u, l, r, w) when every entry F_i(y, x) is S-good at the size |u_i| + ℓ(d_x) + ℓ(d_y) and the weight w_i + φ_(l_i)(d_x, d_y), where ℓ(t) = log(1 + |t|).

Its headline theorems:

- *Penalty along a chain.* If labels l_1, …, l_n (n ≥ 0) and m satisfy a_m ≤ a_1 + ⋯ + a_n, b_1 + ⋯ + b_n ≤ b_m and e^(−(a_1+⋯+a_(k−1)))·K_k ≤ K_m for every k, then φ_(l_1)(x_0, x_1) + ⋯ + φ_(l_n)(x_(n−1), x_n) ≤ φ_m(x_0, x_n) for all real x_0, …, x_n.
- *Excursion bound.* Let the lengths n_i be polynomially bounded in u, let the labels l_(i,k) have a, b and log K polynomially bounded in u(i), and let x_(i,0), …, x_(i,n_i) be reals whose two end values, and a common bound p_i on the penalties −φ_(l_(i,k))(x_(i,k−1), x_(i,k)), are of moderate size in u. Then every x_(i,v) is of moderate size in u(i), uniformly in i and v.
- *Grading by slack.* For chains of depth sequences of polynomially bounded length whose vertex shapes have uniform format, with such labels on the edges, one such label m_i for each chain and end depths of moderate size, the paths between the two ends are graded over u by half the gap between φ_(m_i) of the end depths and the summed penalties of the path; no relation between the m_i and the edge labels is assumed.
- *Chain estimate.* Let S be lawful and let each F_(i,1), …, F_(i,n_i) be a chain of matrices between depth sequences, with n polynomially bounded in u, the starting shapes of format over u, the family of edges in D_S((i, k) ↦ u(i), l, r, w), and m_i a chain bound of (l_(i,k))_k with a, b and log K of m polynomially bounded in u. Then the matrices of sums over arbitrary sets of paths lie in D_S(u, m, Σ_k r_(i,k), Σ_k w_(i,k)), and, when every Hom group is a Hausdorff topological group with composition continuous in each variable, so do the iterated products F_(i,1)·⋯·F_(i,n_i).

GrowthBoundsAndRankEstimatesForDepthMatrices supplies the growth classes (polynomially bounded and moderate families), the bounds over finite fibres and finite covers, and the gradings of families of sets by degrees on which every estimate rests. Mathlib supplies composable arrows for the composite of a chain, unconditional sums for the product, the category of finite matrices over a preadditive category, of which these matrices are the infinite form, and the conjugation of arrows by isomorphisms. Tau Ceti supplies the support function of a segment, which is s_l, and the linear structure on finite matrices.

Below, Layer 0 builds matrices of arrows with the chosen-sum product, the path expansion of an iterated product, coordinate, restriction and mask matrices, change of coefficients, conjugation by diagonal isomorphisms, and families indexed by depths. Layer 1 defines weight systems and derives the consequences of their laws. Layer 2 treats labels, chain bounds, regular families and the excursion bound. Layer 3 defines depth weights, propagators and their rules. Layer 4 grades paths by radius and by slack and proves the estimates for sums over paths, for iterated products and for sums over the paths of a finite graph.

## How to read the build

The sections carry the numbers the family of roadmaps uses for them, with the layer in front: 0.1–0.5, 1.6–1.7, 2.8–2.10, 3.11–3.13 and 4.14–4.17, so that a citation "§17(b)" of this part is 4.17(b) here. The sections 1.20, 3.21 and 4.22 are general forms stated beside the family's sections: series over index sets of any universe, and sums over the paths of a finite graph. Lettered clauses are cited with their section (0.2(e), 3.12(f)). Layer 2 needs nothing from Layers 0 and 1; Layer 3 needs Layers 0–2; Layer 4 needs all of them. The section after the layers compares the definitions with the manuscripts of the collection and states nothing.

## Conventions

- **Growth words.** They are those of GrowthBoundsAndRankEstimatesForDepthMatrices, for index sets of every universe. ℓ(t) = log(1 + |t|) for real t, and t₊ = max(t, 0). An *allowance* is a nonnegative nondecreasing P : ℝ → ℝ with P(t) ≤ (2 + t)ⁿ for t ≥ 0 and some n. For u, f : I → ℝ, f ∈ Pol(u) (f is *polynomially bounded* in u) if |f_i| ≤ P(|u_i|) for all i and one allowance P, and f ∈ Mod(u) (f is *of moderate size* in u) if ℓ(f_i) ≤ P(|u_i|) for all i and one allowance P; both are uniform over I, never eventual. The rules used are: ℓ is even and nondecreasing in |t|, ℓ(s + t) ≤ ℓ(s) + ℓ(t), ℓ(st) ≤ ℓ(s) + ℓ(t) and ℓ(eᵗ) ≤ 1 + |t| (its 1.1(a)); closure of the classes under reindexing, domination, sums, products, max, min, cases, change of parameter and application of exp (its 1.1(b)(i)–(vi)); sums and products over finite fibres and moderate counts of dependent products (its 1.3(a) and (c)); gluing over finite covers (its 1.3(d)). A *grading* of sets J_i over u (its 3.13(a)) is a family of maps deg_i : J_i → ℕ such that every {j ∈ J_i : deg_i(j) ≤ n} is finite and (i, n) ↦ #{j ∈ J_i : deg_i(j) ≤ n} is in Mod((i, n) ↦ |u_i| + ℓ(n)); its parameter at (i, j) is |u_i| + ℓ(deg_i(j)).
- **Families over pairs.** A family *over (i, k) ↦ u(i)* is indexed by pairs (i, k), with the size u(i) depending on i only; Σr and Σw denote i ↦ Σ_k r_(i,k) and i ↦ Σ_k w_(i,k).
- **Topologies on Hom sets.** (T): C is preadditive and every Hom set carries a topology, with no compatibility required. (TP): (T) holds, every Hom(A, B) is a Hausdorff topological additive group, and for all arrows f, h the maps g ↦ f ≫ g and g ↦ g ≫ h are continuous. (TP) says nothing about Mathlib's category `TopCat` of topological spaces. 0.4 uses a third condition, (TI), defined there; (TP) implies it.
- **Sums.** Sums are Mathlib's `HasSum` and `Summable` for the unconditional summation filter. Σ′ is `tsum`: 0 for a family that is not summable, a chosen sum otherwise, and the finite sum for a family of finite support, with no separation axiom needed for the last.
- **Arrows and matrices.** f ≫ g is first f, then g. A matrix F : X → Y has entries F(y, x) : X_x → Y_y, output index first, and F·G is first F, then G.
- **Chains.** A chain of length n ≥ 0 has the vertices 0, …, n, the n + 1 elements of Lean core's `Fin (n + 1)`, and the edges indexed by the n elements of `Fin n`. The first vertex is 0 and the last is n (`Fin.last`). The edge of index i (0 ≤ i < n) runs from the vertex i, its image under `Fin.castSucc`, to the vertex i + 1, its image under `Fin.succ`. The text numbers the edges 1, …, n, the edge k joining k − 1 to k being the edge of index k − 1. For n = 0 there is no edge and the first vertex is the last.
- **Universes.** Index sets of families lie in one universe w fixed with the weight system, except that the two weight systems of the reindexing relation (1.6, 3.11(d)) may have their index sets in different universes. The tags, the sets J_i of law (12) of 1.6 and of 1.7(d) and 3.12(f), and the index sets of depth shapes lie in the lowest universe; 1.20 and 3.21 show that the restriction on the sets J_i loses nothing. In 3.13 the cover may have any finite index set, and the slice index of 3.13(b) lies in the lowest universe.
- **Statuses.** Every section carries a status. *T1*: the route written is a complete derivation from the cited inputs and earlier sections. *T2*: the statement is exact and the route outlines the collection's proof. A *general statement* is proved here from the cited owners at a generality beyond the collection's; an *instance of the cited owner* is a special case of the library declaration named. "Proved in the collection's Lean development" means that the formal library OAI26lib (folder lean/OAI/NumberTheory/BirchSwinnertonDyer at commit 0364b3e) has a closed declaration of the statement; its files and declarations are named at the section in plain type, as the collection's names and not as Lean names of this roadmap. A section that only defines has the status *definitions*.
- **Conventions with a witness.**
  - *Entries.* For finite index sets, a matrix F : X → Y is the morphism f of Mathlib's `CategoryTheory.Mat_` with f x y = F(y, x), and F·G is the composite f ≫ g, whose entry at (x, z) is Σ_y f x y ≫ g y z.
  - *Support function.* For l = (−1, 2, 1), s_l(1) = max(e, e^(−2)) = e and s_l(−1) = max(−e, −e^(−2)) = −e^(−2); so φ_l(5, 1) = −(5 − e) ≈ −2.282 and φ_l(2, 1) = 0.
  - *Order of a product of labels.* (1, 1, 1)·(0, 0, e) = (1, 1, max(1, e^(−1)·e)) = (1, 1, 1), while (0, 0, e)·(1, 1, 1) = (1, 1, max(e, 1)) = (1, 1, e).
  - *Junk values.* In Hom = ℝ, Σ′ of the constant family 1 over ℕ is 0; the natural floor has ⌊−1/2⌋₊ = 0.
  - *Gauge.* F^(p,q)(y, x) = e^(p(x) − q(y))·F(y, x) (0.4): p(x) = 1 and q = 0 multiply the column x by e.
- **Words with other meanings.** A *label* is a triple (a, b, K), not a labelling map. A *propagator* (3.11) is a matrix with a bound, not a Green's function. A *tag* is a value in the monoid R of a weight system. The *format* of a family of shapes (0.5) counts indices by absolute depth.

## Layer 0: Matrices of arrows and families indexed by depths

This layer composes finite chains of arrows, builds matrices of arrows between arbitrary families of objects with the chosen-sum product and its path expansion, and gives the coordinate, restriction, mask and finite-sum matrices, the entrywise change of coefficients along a functor, conjugation by diagonal isomorphisms, and families of objects indexed by integer depths.

### 0.1 Composites of finite chains of arrows

Let C be a category, n ∈ ℕ, X_0, …, X_n objects and f_k : X_(k−1) → X_k arrows (1 ≤ k ≤ n), indexed as in the Conventions. Define their *composite* f_1 ≫ ⋯ ≫ f_n : X_0 → X_n as the arrow from the first to the last object of the functor on {0 < 1 < ⋯ < n} that the f_k define (Mathlib `CategoryTheory.ComposableArrows.mkOfObjOfMapSucc`, then `CategoryTheory.ComposableArrows.hom`); for n = 0 it is the identity of X_0. Cited from Mathlib: the first or the last arrow splits off (`CategoryTheory.ComposableArrows.map'_comp`); a functor P sends the composite to the composite of the P(f_k) (`CategoryTheory.Functor.mapComposableArrows`); and for a second chain g_k : Y_(k−1) → Y_k and arrows t_v : X_v → Y_v with f_k ≫ t_k = t_(k−1) ≫ g_k for every k, (f_1 ≫ ⋯ ≫ f_n) ≫ t_n = t_0 ≫ (g_1 ≫ ⋯ ≫ g_n) (`CategoryTheory.ComposableArrows.naturality'` applied to the morphism `CategoryTheory.ComposableArrows.homMk` builds).

Prove:

- (i) n copies of an endomorphism g of X compose to gⁿ, the power in the monoid `CategoryTheory.End.monoid`;
- (ii) if C has zero morphisms and some f_k is 0, the composite is 0;
- (iii) if C is linear over a commutative semiring R and a_1, …, a_n ∈ R, then (a_1·f_1) ≫ ⋯ ≫ (a_n·f_n) = (a_1⋯a_n)·(f_1 ≫ ⋯ ≫ f_n);
- (iv) *recursion*: the composite is the identity for n = 0 and f_1 ≫ (f_2 ≫ ⋯ ≫ f_n) for n ≥ 1, so the definition of the composite by recursion on the first arrow agrees with the arrow of the functor.

Route (T1). Induction on n, splitting off f_1 by `CategoryTheory.ComposableArrows.map'_comp`; (i) through `List.prod_replicate`; (ii) by `CategoryTheory.Limits.zero_comp` and `CategoryTheory.Limits.comp_zero`; (iii) by `CategoryTheory.Linear.smul_comp`, `CategoryTheory.Linear.comp_smul` and `Fin.prod_univ_succ`.

*Needs:* Mathlib `CategoryTheory.ComposableArrows`, `CategoryTheory.ComposableArrows.hom`, `CategoryTheory.ComposableArrows.map'_comp`, `CategoryTheory.ComposableArrows.naturality'`, `CategoryTheory.ComposableArrows.homMk`, `CategoryTheory.ComposableArrows.mkOfObjOfMapSucc`, `CategoryTheory.Functor.mapComposableArrows`, `List.prod_replicate`, `CategoryTheory.End.monoid`, `CategoryTheory.Limits.zero_comp`, `CategoryTheory.Limits.comp_zero`, `Fin.prod_univ_succ`, `CategoryTheory.Linear.smul_comp`, `CategoryTheory.Linear.comp_smul`; Lean core `Fin.last`, `Fin.castSucc`, `Fin.succ`.

**Checks.**

- For n = 0 the composite is the identity, (ii) is vacuous and (iii) reads 𝟙 = 1·𝟙 with the empty product 1; for n = 1 the composite is f_1 itself, the arrow from 0 to 1 of the functor.
- In the category of ℚ-vector spaces, (2·f) ≫ (3·g) = 6·(f ≫ g) for f, g composable: the scalars multiply, as (iii) says with a_1a_2 = 6.

Status: (i) instance of the cited owner; (ii), (iii) general statements; T1. The agreement (iv) of the recursive definition with the functor's arrow is a deduction. Locator: OAI26lib, BSD/Chain.lean (fstV, lastV, src, tgt, chain, chain_nil, chain_cons, map_chain, chain_naturality, chain_pow, chain_zero, chain_smul).

### 0.2 Summable matrices of arrows and the path expansion

Let C be a category. A *family* X of objects is an index set |X| with an object X_x for each x ∈ |X|.

(a) *Matrices.* A *matrix* F : X → Y is a family of arrows F(y, x) : X_x → Y_y (x ∈ |X|, y ∈ |Y|). The matrices X → Y form the product of the Hom(X_x, Y_y): they carry the product topology when the Hom sets are topologised, entrywise addition and negation when C is preadditive, and entrywise scalars when C is linear. Under (T), a family of matrices has sum G exactly when each entry family has sum the entry of G, and is summable exactly when each entry family is (Mathlib `Pi.hasSum` and `Pi.summable`, applied twice, for any summation filter); the chosen sum of a summable family is taken entrywise when the entry Hom sets are Hausdorff and the filter is nontrivial (`Pi.tsum_apply`). When C has zero morphisms and |X| = |Y|, diag(f) for arrows f_x : X_x → Y_x has f_x on the diagonal and 0 elsewhere, and 1_X = diag(id).

- Matrices with equal entries are equal.
- Each entry map F ↦ F(y, x) is additive and continuous, and diag is additive in f.
- For finite index sets these are the morphisms of Mathlib `CategoryTheory.Mat_` (`CategoryTheory.Mat_.Hom`), with F(y, x) the Mathlib entry at (x, y), and scalars act as in Tau Ceti `CategoryTheory.Mat_.smul_apply`.

(b) *Products under (T).* For F : X → Y, G : Y → Z and H : Z → W:

- a matrix K : X → Z is a *composite* of (F, G) if for all x, z the family y ↦ F(y, x) ≫ G(z, y) has sum K(z, x);
- (F, G) is *summable* if each such family is summable;
- the product of every pair is (F·G)(z, x) = Σ′_y F(y, x) ≫ G(z, y);
- (F, G, H) is a *summable triple* if for all x, w the family (y, z) ↦ F(y, x) ≫ G(z, y) ≫ H(w, z) is summable.

Prove: a zero factor gives the product 0. If F(y, x) ≫ G(z, y) ≠ 0 for finitely many y only, the family is summable and (F·G)(z, x) is the finite sum of these terms; it is one term, or 0, when column x of F or row z of G has at most one nonzero entry. Hence pairs with a diagonal factor are summable, (diag(f)·G)(z, x) = f_x ≫ G(z, x), (F·diag(g))(z, x) = F(z, x) ≫ g_z, and 1_X·F = F = F·1_Y for F : X → Y. Assume now (TP). Negating a factor negates the product, also for pairs that are not summable. On summable pairs the product is additive in each factor and, for C linear over a semiring, commutes with scalars in each factor. For a summable triple let L(w, x) be its sum over the pairs (y, z): L is a composite of (F·G, H) when (F, G) is summable, and of (F, G·H) when (G, H) is summable; so (F·G)·H = L = F·(G·H) when both inner pairs are summable.

(c) *Chains and paths.* For families X_0, …, X_n and matrices F_k : X_(k−1) → X_k (1 ≤ k ≤ n), a *path* from x ∈ |X_0| to y ∈ |X_n| is p = (p_0, …, p_n) with p_v ∈ |X_v|, p_0 = x and p_n = y; its *term* τ_F(p) : (X_0)_x → (X_n)_y is the composite (0.1) of the arrows F_k(p_k, p_(k−1)), the identity for n = 0, where paths exist only for x = y. Under (T), F is *path-summable* if for all x, y the terms of the paths from x to y are summable, and the *iterated product* is ΠF = 1_(X_0) for n = 0 and ΠF = F_1·Π(F_2, …, F_n) for n ≥ 1. Prove that a chain of two (three) matrices is path-summable exactly when the pair (the triple) is summable.

(d) *Path expansion.* Assume (TP). If (F_k, …, F_n) is path-summable for every 1 ≤ k ≤ n, then for all x, y the terms τ_F(p) of the paths from x to y have sum (ΠF)(y, x).

(e) *Coordinates, restrictions, masks and finite sums.* Assume (T). For an object A, ⟨A⟩ is the family with one index and the object A, and for f : A → B, ⟨f⟩ : ⟨A⟩ → ⟨B⟩ has the one entry f. For x ∈ |X|, the column x and the row x of 1_X give ι_x : ⟨X_x⟩ → X and π_x : X → ⟨X_x⟩. For a predicate p on |X|, X|p is X on the indices with p, and entries of 1_X give incl_p : X|p → X, proj_p : X → X|p and mask_p : X → X (1_X in the columns with p, 0 elsewhere). For a finite set M and families X_m (m ∈ M), ⊕X is the family on the pairs (m, x), x ∈ |X_m|, with the objects of the X_m (it has no index when M is empty); entries of its identity give σι_m : X_m → ⊕X and σπ_m : ⊕X → X_m. Each of these matrices has at most one nonzero entry in every row and every column, so, by the finite-support rule of (b) and under (T) only, every product of two or three matrices of which all but at most one are of these kinds is summable; by biadditivity of composition each entry of either bracketing is one term or 0, and the two bracketings agree. Prove, for F : X → Y:

- ι_x·F is the column x of F and F·π_y its row y, and ι_x·F·π_y = ⟨F(y, x)⟩; ι_x·π_x = 1 and ι_x·π_y = 0 for x ≠ y; F = F′ as soon as ι_x·F = ι_x·F′ for every x, or F·π_y = F′·π_y for every y;
- incl_p·proj_p = 1 and proj_p·incl_p = mask_p; σι_m·σπ_m = 1, σι_m·σπ_n = 0 for m ≠ n, and Σ_m σπ_m·σι_m = 1;
- incl_p·F and F·proj_q restrict F to the columns with p and the rows with q, and σι_m·F, F·σπ_m (for F from, respectively to, ⊕X) restrict it to the indices (m, x); proj_p·G and G·incl_q extend G by zero columns and zero rows, and σπ_m·G, G·σι_m (for G from, respectively to, X_m) extend it by zeros at the other indices of ⊕X;
- mask_p·F and F·mask_q keep the columns with p and the rows with q and put 0 elsewhere, so mask_p·F = F (F·mask_q = F) exactly when every nonzero entry of F lies in a column with p (a row with q); mask_p·mask_q = mask_(p ∧ q); mask_p + mask_q = mask_(p ∨ q) when no index satisfies both; and the block of F in the columns with p and the rows with q is zero exactly when mask_p·F·mask_q = 0.

All of (e) holds in any class of matrices that contains these matrices, with the product of (b).

Route (T1). (a)–(c) by finite supports (`hasSum_sum_of_ne_finset_zero`, `tsum_eq_sum`, `hasSum_single`, `tsum_eq_single`), `tsum_neg` and `Summable.tsum_add`; a scalar r acts as precomposition with r·id, continuous under (TP), and passes through sums by `HasSum.map`; chains of two and three by `Equiv.hasSum_iff` along the bijections between paths and intermediate indices. Associativity: for fixed z, continuity of postcomposition with H(w, z) moves the sum over y of the triple's terms to (F·G)(z, x) ≫ H(w, z), and `HasSum.prod_fiberwise`, valid since a topological group is regular (the additive form of `IsTopologicalGroup.regularSpace`), sums over z; symmetrically over y with precomposition by F(y, x); the two values agree by uniqueness of sums in a Hausdorff group. (d) Induction on n: a path is a pair (z, tail), the tail's terms have sum (Π(F_2, …, F_n))(y, z) by induction, precomposition by F_1(z, x) keeps the sum (`HasSum.map`), and `HasSum.sigma` regroups the path-summable family of all terms, so its sum is (F_1·Π(F_2, …, F_n))(y, x). (e) The finite-support rule entrywise.

*Needs:* §0.1; Mathlib `Pi.hasSum`, `Pi.summable`, `Pi.tsum_apply`, `hasSum_sum_of_ne_finset_zero`, `tsum_eq_sum`, `hasSum_single`, `tsum_eq_single`, `tsum_neg`, `Summable.tsum_add`, `HasSum.map`, `Equiv.hasSum_iff`, `HasSum.prod_fiberwise`, `HasSum.sigma`, `IsTopologicalAddGroup.regularSpace`, `CategoryTheory.Mat_.Hom`; Tau Ceti `CategoryTheory.Mat_.smul_apply`.

**Checks.**

- *The junk value.* In the category with one object whose endomorphisms are ℝ (composition is multiplication, the usual topology, so (TP) holds), take X = Y = Z on ℕ and all entries of F and G equal to 1: (F, G) is not summable, no composite exists, and F·G = 0 although every term is 1.
- *Associativity needs summable inner pairs.* In the same category let X have one index ∗ and Y = Z = W be indexed by ℕ, with F(y, ∗) = 1, G(z, y) = 1 for y ≥ z and 0 otherwise, and H(w, z) = 1 for z = w, −1 for z = w − 1, 0 otherwise. Every (F·G)(z, ∗) is a divergent sum, so F·G = 0 and (F·G)·H = 0. Row 0 of G·H is constant 1 and row w ≥ 1 has the single entry −1 at y = w − 1, so F·(G·H) has the entries 0, −1, −1, … . The triple is not summable (for w ≥ 1 it has infinitely many terms +1 and −1), so (b) makes no claim.
- *Finite case.* Let X have one index ∗ and Y the indices 1, 2. A matrix F : X → Y is the column of the two arrows F(1, ∗) and F(2, ∗), and the morphism f of `CategoryTheory.Mat_` that it is has f ∗ 1 = F(1, ∗) and f ∗ 2 = F(2, ∗): the output index of F is the second index of f. For G : Y → X, the row of G(∗, 1) and G(∗, 2), (F·G)(∗, ∗) = F(1, ∗) ≫ G(∗, 1) + F(2, ∗) ≫ G(∗, 2), which is the entry (f ≫ g) ∗ ∗ of the composite in `CategoryTheory.Mat_`.

Status: definitions; general statement; T1. The collection states (a)–(d) for depth sequences, on which the depths play no role, with diag and 1_X for C preadditive, the finite-support rule in its diagonal cases and (d) through the empty chain and a step; (e) is deduced here from (b) for arbitrary families, the finite sums being in the collection for arbitrary matrices. Locator: OAI26lib, BSD/Depth/Mat.lean (Mat, diag, id, hasSum_iff, summable_iff, comp, Pair, HasComp, Triple, zero_comp, comp_zero, diag_comp_apply, comp_diag_apply, id_comp, comp_id, tsum_apply, neg_comp, comp_neg, add_comp, comp_add, smul_comp, comp_smul, Triple.right, Triple.left, Triple.assoc); BSD/Depth/MatChain.lean (MPath, pathTerm, pathTerm_cons, chain, chain_nil, chain_cons, SummablePath, HasPath, PathsOK, HasPath.cons, PathsOK.cons, PathsOK.nil, summablePath_two_iff, summablePath_three_iff); TopCat.lean (IsTopCat); BSD/Depth/Biproduct.lean (inj, proj, inj_proj_self, inj_proj_ne, proj_inj_sum); proved in the collection's Lean development for depth sequences.

### 0.3 Entrywise change of coefficients

For a functor P : C → D and a family X of objects of C put P(X) = (P(X_x))_x; a matrix F : X → Y gives P(F) : P(X) → P(Y) with entries P(F(y, x)).

(a) The identity functor fixes every F, (Q∘P)(F) = Q(P(F)), and F ↦ P(F) is injective when P is faithful. For C, D preadditive and P additive: F ↦ P(F) is additive, P(diag(f)) = diag(P(f)) and P(1_X) = 1_(P(X)) (`CategoryTheory.Functor.map_zero`, `CategoryTheory.Functor.map_id`). For C, D preadditive and linear over a semiring R, and any functor P with P(r·f) = r·P(f) for all r ∈ R and all arrows f: P(r·F) = r·P(F) for every r ∈ R.

(b) Topologise the Hom sets of C and D, and let P be continuous on each Hom set. Then F ↦ P(F) is continuous for the product topologies of 0.2(a), for any P and with no preadditive structure. If moreover C, D are preadditive and P is additive, a family (F_a) with sum G goes to the family (P(F_a)) with sum P(G), and, when the Hom groups of D are Hausdorff, P(Σ′_a F_a) = Σ′_a P(F_a) for every summable (F_a). General statement: for C, D preadditive with topologised Hom sets and P additive and continuous on each Hom set, if K is a composite of (F, G) then P(K) is a composite of (P(F), P(G)); summable pairs and triples go to summable pairs and triples; and, when the Hom groups of D are Hausdorff, P(F·G) = P(F)·P(G) for every summable pair.

Route (T1). (a) Entrywise; faithfulness on each Hom set; the cited functor lemmas for zeros and identities, and the scalar hypothesis entrywise. (b) `Continuous.piMap` twice; P(f ≫ g) = P(f) ≫ P(g) entrywise, `HasSum.map` with 0.2(a); the chosen-sum equalities by `Summable.map_tsum`, on matrices for P(Σ′_a F_a) and on each entry of the product for P(F·G). For additive P and finite index sets, F ↦ P(F) is Mathlib's `CategoryTheory.Functor.mapMat_` entrywise, under the convention of 0.2(a).

*Needs:* §0.2; Mathlib `HasSum.map`, `Summable.map_tsum`, `Continuous.piMap`, `CategoryTheory.Functor.mapMat_`, `CategoryTheory.Functor.map_smul`, `CategoryTheory.Functor.map_zero`, `CategoryTheory.Functor.map_id`.

**Checks.**

- The additive functor from C to the category with one object and one arrow sends every matrix to 0; F ↦ P(F) is then injective only when every Hom set of C has one element, so the faithfulness in (a) cannot be dropped.

Status: (a) except its diagonal and identity rules, and the general statement in (b): general statement; the diagonal and identity rules in (a), and continuity, sums and chosen sums in (b): instances of the cited owners; T1. The collection states these rules for its families indexed by depths, with diagonal matrices over a depth shape, and assumes (TP) on D for the chosen-sum equalities, where Hausdorff Hom groups of D suffice. Locator: OAI26lib, BSD/Depth/Mat/Map.lean (map, map_identity, map_map, map_injective, map_zero, map_add, map_neg, map_sub, map_sum, map_smul, map_diag, map_id, continuous_map, map_tsum, HasComp.map, Pair.map, map_comp, Triple.map); proved in the collection's Lean development for families indexed by depths.

### 0.4 Conjugation by diagonal isomorphisms

Let C be preadditive. Let X, X′ be families on one index set with isomorphisms α_x : X_x → X′_x, and likewise β for Y, Y′, γ for Z, Z′ and δ for W, W′. Condition (TI): C satisfies (T), and composition on either side with the isomorphisms α, β, γ, δ and their inverses is continuous; (TP) implies (TI). For F : X → Y define F^(α,β) : X′ → Y′ by F^(α,β)(y, x) = α_x⁻¹ ≫ F(y, x) ≫ β_y, the value at F(y, x) of Mathlib's `CategoryTheory.Iso.homCongr` for α_x and β_y.

(a) F ↦ F^(α,β) is an additive bijection, a homeomorphism under (TI), with inverse the conjugation by (α⁻¹, β⁻¹); (1_X)^(α,α) = 1_(X′); and for isomorphisms α′ : X′ → X″, β′ : Y′ → Y″, (F^(α,β))^(α′,β′) = F^(α≫α′, β≫β′).

(b) F^(α,β)(y, x) ≫ G^(β,γ)(z, y) = α_x⁻¹ ≫ F(y, x) ≫ G(z, y) ≫ γ_z. Under (TI), K is a composite of (F, G) exactly when K^(α,γ) is a composite of (F^(α,β), G^(β,γ)); likewise for summable pairs, and for summable triples with H^(γ,δ). Under (TI), if the Hom sets from the X′_x to the Z′_z are Hausdorff, (F·G)^(α,γ) = F^(α,β)·G^(β,γ) for all F, G and β.

(c) Let C be linear over a commutative semiring R; the algebraic statements below need no topology. For families of units u_x, v_y of R, the conjugation by α_x = u_x⁻¹·id and β_y = v_y⁻¹·id is F^(u,v)(y, x) = (u_x v_y⁻¹)·F(y, x) (Mathlib `CategoryTheory.Linear.units_smul_comp`); (a) and (b) hold for unit families on X, Y, Z and W; and (a·F)^(u,v) = a·F^(u,v), F^(1,1) = F, (F^(u,v))^(u′,v′) = F^(uu′, vv′) and (F^(u,v))^(u⁻¹,v⁻¹) = F. *Exponential gauge:* for 𝕜 an RCLike field, p : |X| → ℝ, q : |Y| → ℝ, u = exp p and v = exp q, F^(p,q)(y, x) = e^(p(x) − q(y))·F(y, x); F^(0,0) = F, the exponents add under composition of gauges, and (−p, −q) inverts (p, q).

- On each Hom set the conjugation is Mathlib's equivalence `CategoryTheory.Iso.homCongr`, with `CategoryTheory.Iso.homCongr_comp`, `CategoryTheory.Iso.homCongr_refl`, `CategoryTheory.Iso.homCongr_trans` and `CategoryTheory.Iso.homCongr_symm` giving the entry rules of (a) and (b); for C linear it is the linear equivalence `CategoryTheory.Linear.homCongr`.

Route (T1). (a) Entrywise from the cited rules of `CategoryTheory.Iso.homCongr`. (b) Associativity of composition; `HasSum.map` along the continuous additive conjugation, with the converses by the inverse isomorphisms; the chosen sums by the additive form of `Function.LeftInverse.map_tprod`, which needs no summability. (c) (c·id) ≫ f = c·f = f ≫ (c·id) and eᵃeᵇ = e^(a+b).

*Needs:* §0.2; Mathlib `CategoryTheory.Iso.homCongr`, `CategoryTheory.Iso.homCongr_comp`, `CategoryTheory.Iso.homCongr_refl`, `CategoryTheory.Iso.homCongr_trans`, `CategoryTheory.Iso.homCongr_symm`, `CategoryTheory.Linear.homCongr`, `CategoryTheory.Linear.units_smul_comp`, `HasSum.map`, `Function.LeftInverse.map_tprod`, `CategoryTheory.Linear.smul_comp`, `CategoryTheory.Linear.comp_smul`.

**Checks.**

- With u_x = 2 and v_y = 4, F^(u,v)(y, x) = (2·4⁻¹)·F(y, x) = F(y, x)/2; the reversed reading u_x⁻¹v_y would give 2·F(y, x). For the gauge, p(x) = 1 and q(y) = 0 multiply F(y, x) by e.
- Conjugation of 1_X needs the same isomorphisms on both sides: with α = id and β = 2·id on a one-index family in a ℚ-linear category, (1_X)^(α,β) = 2·1, not 1.

Status: general statement; T1. The collection has only the exponential gauge of (c), and for it the algebraic rules of (a) without the homeomorphism and the statements of (b) on depth sequences under (TP), with composites forward only, summable pairs and triples as equivalences, and the product identity for summable pairs. Locator: OAI26lib, BSD/Depth/Mat/Rescale.lean (rescale, rescale_zero, rescale_add, rescale_neg, rescale_smul, rescale_sum, rescale_id, rescale_base, rescale_rescale, rescale_cancel, rescale_comp_pair, HasComp.rescale, Pair.rescale, pair_rescale, Pair.rescale_comp, Triple.rescale, triple_rescale); proved in the collection's Lean development for the exponential gauge.

### 0.5 Depth shapes, depth sequences and formats

(a) A *depth shape* is a set ι with a depth map d : ι → ℤ such that |d| grades ι over a point of size 0: every ball {x : |d(x)| ≤ n} is finite and its count is of moderate size in ℓ(n). The finite balls cover ι, so ι is countable (`Set.Finite.countable`, `Set.countable_iUnion`). The shape is *nonnegative* if d ≥ 0. A *depth sequence* in a type C is a depth shape with an element X_x ∈ C for every index, with no structure on C; for any map f : C → D, the same shape with the f(X_x) is a depth sequence in D, and the coefficient change of 0.3 takes f to be the functor's map on objects. The depth stays signed, since its sign enters the penalties of Layer 2.

(b) A family of shapes (S_a)_(a∈A) has *format* over u : A → ℝ if the absolute depths grade their index sets over u, that is, (a, n) ↦ #{x ∈ S_a : |d(x)| ≤ n} is in Mod((a, n) ↦ |u_a| + ℓ(n)). Let (S_a) have format over u. For every map r : B → A and every w : B → ℝ with u∘r ∈ Pol(w), (S_(r(b)))_b has format over w; r = id gives the change from u to v when u ∈ Pol(v). A constant family S_a = S of one depth shape has format over every u : A → ℝ. *Gluing:* for depth shapes (T_a)_(a∈A), u : A → ℝ and a predicate P on A, if the restrictions of (T_a) to {P} and to {not P} have format over the restrictions of u, then (T_a) has format over u.

(c) Let n : I → ℕ and let S_(i,v) be depth shapes (i ∈ I, 0 ≤ v ≤ n_i). If (S_(i,0))_i has format over u and (S_(i,k)), 1 ≤ k ≤ n_i, has format over (i, k) ↦ u(i), then all the S_(i,v) have format over (i, v) ↦ u(i).

Route (T1). (b) Reindexing and change of size are the grading rules GrowthBoundsAndRankEstimatesForDepthMatrices 3.13(c)(ii), (iii). Constant families: pull back the grading of (a) along A → point, with 0 ∈ Pol(u). Gluing: the gluing over finite covers of GrowthBoundsAndRankEstimatesForDepthMatrices 1.3(d) on A × ℕ with the parameter |u_a| + ℓ(n), split by P(a). (c) Glue by (b) across v = 0, reindexing (S_(i,0)) along (i, 0) ↦ i and, for v ≥ 1, (S_(i,k)) at k = v.

*Needs:* §§0.2 and 0.3; Mathlib `Set.Finite.countable`, `Set.countable_iUnion`; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.3; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

**Checks.**

- ℤ with d(x) = x is a depth shape: the ball of radius n has 2n + 1 elements and ℓ(2n + 1) ≤ log 3 + ℓ(n). ℕ with d = 0 is not: its ball of radius 0 is infinite.
- The shapes S_a = {1, …, a}, all at depth 0 (a ∈ ℕ), have format over u_a = a, since #ball = a and ℓ(a) ≤ |u_a|, but not over u = 0, where the count at radius 0 would have to stay below one constant.

Status: definitions and application, T1. Locator: OAI26lib, BSD/Depth/Shape.lean (Shape, DSeq, Shape.Ball, Shape.Nonneg, Format, Format.moderate, Format.comp, Format.mono, Format.reindex, Format.const, DSeq.map); BSD/Depth/DepthBasic.lean (format_cases_of); BSD/Depth/Chain.lean (Format.vertices); proved in the collection's Lean development.

### Examples

- The ℕ × ℕ matrix of ones over ℝ, whose square is 0 by the junk value, and the triple whose two bracketings differ (0.2 Checks).
- The exponential gauge F^(p,q) and its inverse (0.4(c)).
- ℤ with its identity depth, a depth shape with balls of 2n + 1 elements (0.5 Checks).

### Dependencies

0.1 needs Mathlib's composable arrows. 0.2 needs 0.1 and Mathlib's unconditional sums. 0.3 and 0.4 need 0.2, and 0.4 Mathlib's conjugation of arrows. 0.5 needs 0.2, 0.3, GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, GrowthBoundsAndRankEstimatesForDepthMatrices 1.3 and GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

## Layer 1: Weight systems

This layer defines weight systems, their twelve laws, the linear law and the reindexing relation between two universes, derives the consequences of the laws, and extends the series law to index sets of any universe.

### 1.6 Weight systems and their laws

Let C be a category and R a set of *tags*. A *weight system* S on (C, R) is a predicate F ∈ S(u, r, w), read "F is S-good at (u, r, w)", on the data: an index set I, objects X_i and Y_i of C, a *size* u : I → ℝ, a *tag* r : I → R, a *weight* w : I → ℝ and arrows F_i : X_i → Y_i.

*Laws.* Let R be an additive commutative monoid and a join-semilattice, and let C satisfy (T). S is *lawful* if:

- (1) F ∈ S(u, r, w) and e : J → I give F∘e ∈ S(u∘e, r∘e, w∘e);
- (2) F ∈ S(u, r, w) and u ∈ Pol(u′) give F ∈ S(u′, r, w);
- (3) F ∈ S(u, r, w) and r ≤ r′ pointwise give F ∈ S(u, r′, w);
- (4) F ∈ S(u, r, w), p ∈ Pol(u) and w ≤ w′ + p pointwise give F ∈ S(u, r, w′);
- (5) for a predicate π on I, if F restricted to {π} and to {not π} is good at the restricted (u, r, w), then F ∈ S(u, r, w);
- (6) the zero family is in S(u, r, w);
- (7) the identities (id of X_i)_i are in S(u, 0, 0);
- (8), (9) F, G ∈ S(u, r, w) give F + G ∈ S(u, r, w) and −F ∈ S(u, r, w);
- (10) F ∈ S(u, r, w) and G ∈ S(u, r′, w′) with G_i : Y_i → Z_i give (F_i ≫ G_i)_i ∈ S(u, r + r′, w + w′);
- (11) let n : I → ℕ be in Pol(u), X_(i,v) objects (0 ≤ v ≤ n_i) and F_(i,k) : X_(i,k−1) → X_(i,k) arrows with tags r_(i,k) and weights w_(i,k) (1 ≤ k ≤ n_i); if the family over the pairs (i, k) is good at (u(i), r_(i,k), w_(i,k)), the composites F_(i,1) ≫ ⋯ ≫ F_(i,n_i) (0.1) are in S(u, Σ_k r_(i,k), Σ_k w_(i,k));
- (12) let the sets J_i be graded by deg over u, and F_(i,j) : X_i → Y_i (j ∈ J_i); if the family over the pairs (i, j) is good at (|u(i)| + ℓ(deg_i(j)), r(i), w(i) − deg_i(j)), then each (F_(i,j))_j is summable in Hom(X_i, Y_i) and (Σ′_j F_(i,j))_i ∈ S(u, r, w).

*Linear law.* For a normed field 𝕜 and C 𝕜-linear, S is *𝕜-lawful* if F ∈ S(u, r, w), a : I → 𝕜 and e : I → ℝ with ‖a_i‖ ≤ exp(e_i) give (a_i·F_i)_i ∈ S(u, r, w + e).

*Two universes.* For any C and R and weight systems S, T on (C, R) whose index sets may lie in different universes, S *reindexes to* T if F ∈ S(u, r, w) on I and e : J → I, with J in T's universe, give F∘e ∈ T(u∘e, r∘e, w∘e). A lawful S reindexes to itself, by (1).

Route. By the definitions; the reflexivity of reindexing is law (1).

*Needs:* §0.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

**Checks.**

- *A lawful system.* On the category with one object whose endomorphisms are ℝ, with tags in the one-element monoid, call (F_i) good at (u, r, w) if |F_i| ≤ exp(w_i + P(|u_i|)) for all i and one allowance P. Laws (1)–(11) are closure properties of allowances (for (11), |Π_k F_(i,k)| ≤ exp(Σ_k w_(i,k) + n_i·P(|u_i|)) with n_i ≤ Q(|u_i|)). For (12), #{deg_i = n} ≤ exp(Q(|u_i| + ℓ(n))) gives Σ_j |F_(i,j)| ≤ e^(w_i)·Σ_n exp(A(|u_i| + ℓ(n)) − n) with A = P + Q ≤ (2 + t)ᵏ on t ≥ 0, and (2 + s + t)ᵏ ≤ 2^(k−1)((2 + s)ᵏ + tᵏ) bounds this by e^(w_i)·C₀·exp(2^(k−1)(2 + |u_i|)ᵏ) with C₀ = Σ_n exp(2^(k−1)ℓ(n)ᵏ − n) finite: an allowance in |u_i|. The system is also ℝ-lawful.
- *Not lawful: every family good.* The system in which every family is good fails law (12): over J_i = ℕ graded by the identity, the constant family F_(i,j) = 1 is good but not summable. (For the tame systems of GrowthBoundsAndRankEstimatesForDepthMatrices the system of all families is lawful; the summability in (12) is what separates the two notions.)

Status: definitions. Locator: OAI26lib, BSD/Depth/System.lean (WSys, WSys.Law, WSys.LawLinear); BSD/Depth/Defs.lean (WSys.Reindexes, WSys.Good.rebase, WSys.Reindexes.refl).

### 1.7 Consequences of the laws

Let S be lawful.

(a) If F ∈ S(u, r, w), then w ≤ w′ pointwise gives F ∈ S(u, r, w′), and G ∈ S(u, r, w) gives F − G ∈ S(u, r, w). For any S, transport along equalities of sources and targets preserves goodness.

(b) If X_i = Y_i for all i, the identities X_i → Y_i are in S(u, 0, 0). If for each i either F_i = 0, or X_i = Y_i with F_i that identity and 0 ≤ r_i, 0 ≤ w_i, then F ∈ S(u, r, w).

(c) *Support.* If every i with F_i ≠ 0 is in the image of e : J → I and F∘e ∈ S(u∘e, r∘e, w∘e), then F ∈ S(u, r, w).

(d) *Finite sums.* If the J_i are finite, i ↦ #J_i is in Mod(u), and the family (f_(i,j) : X_i → Y_i) over the pairs (i, j) is good at (u(i), r(i), w(i)), then (Σ_j f_(i,j))_i ∈ S(u, r, w).

(e) If S is 𝕜-lawful, F ∈ S(u, r, w) and a ∈ 𝕜, then a·F ∈ S(u, r, w).

(f) *Small arrows.* Let C satisfy (TP), A and B be objects, f_i : A → B (i ∈ I), w : I → ℝ, and f ∈ S(x, r, w) for a constant size x ∈ ℝ and a constant tag r ∈ R. Then every neighbourhood V of 0 in Hom(A, B) has y ∈ ℝ with f_i ∈ V whenever w_i ≤ y.

Route (T1). (a) Law (4) with p = 0; (8), (9); substitution. (b) (7); then (5) on F_i = 0, with (6) there and (3) and (a) elsewhere. (c) (5) on F_i = 0, with (6) there; on the other indices choose g(i) ∈ J with e(g(i)) = i and apply (1) along g. (d) Law (12) with degree 0, graded by GrowthBoundsAndRankEstimatesForDepthMatrices 3.13(c)(v), with (2) and `tsum_fintype`. (e) The linear law with e_i = ‖a‖, valid as ‖a‖ ≤ 1 + ‖a‖ ≤ exp ‖a‖, gives a·F ∈ S(u, r, w + ‖a‖); then (4) with p = ‖a‖. (f) Otherwise pick i_n with w_(i_n) ≤ −n and f_(i_n) ∉ V; by (1), (2) and (a) the family (j, n) ↦ f_(i_n) over I × ℕ is good at (|x| + ℓ(n), r, −n); with deg(n) = n, the n of degree ≤ m are m + 1 many, of moderate size in |x| + ℓ(m) (GrowthBoundsAndRankEstimatesForDepthMatrices 1.1(b)); law (12) with target weight 0, read at one index, makes (f_(i_n))_n summable, hence tending to 0 (`Summable.tendsto_atTop_zero`), a contradiction.

*Needs:* §1.6; Mathlib `tsum_fintype`, `Summable.tendsto_atTop_zero`; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

**Checks.**

- In the exponential system of the 1.6 Checks, (f) is the statement that |f_i| ≤ exp(w_i + P(|x|)) tends to 0 as w_i → −∞; (d) over J_i = {1, …, N_i} with N_i ≤ exp(Q(|u_i|)) costs the factor N_i, absorbed by the allowance.

Status: T1. Locator: OAI26lib, BSD/Depth/System.lean (WSys.Good.of_le, WSys.Good.sub, WSys.Good.of_eqToHom, WSys.Good.of_partial_id, WSys.Good.smul_const, WSys.Good.sum, WSys.Good.small); BSD/Depth/DepthBasic.lean (WSys.Good.of_support); BSD/Depth/Chain.lean (WSys.Good.transport); proved in the collection's Lean development.

### 1.20 Series over index sets of any universe

Let S be lawful, with index sets in the universe w.

(a) Let the sets J_i (i ∈ I) lie in the universe w and be graded by deg over u, and let F_(i,j) : X_i → Y_i form a family over the pairs (i, j) that is good at (|u(i)| + ℓ(deg_i(j)), r(i), w(i) − deg_i(j)). Then each (F_(i,j))_j is summable and (Σ′_j F_(i,j))_i ∈ S(u, r, w).

(b) 1.7(d) holds for finite sets J_i of the universe w.

Route (T1). (a) A grading has injective codes c_i : J_i → ℕ (GrowthBoundsAndRankEstimatesForDepthMatrices 3.13(b)). Let J′_i ⊆ ℕ be the image of c_i and e_i : J_i → J′_i the bijection. The transported degree deg_i∘e_i⁻¹ grades the J′_i over u (GrowthBoundsAndRankEstimatesForDepthMatrices 3.13(c)(iv) applied to the injections e_i⁻¹). Law (1) along (i, j′) ↦ (i, e_i⁻¹(j′)), a map between index sets of the universe w, makes the transported family good at the transported data. Law (12) for the J′_i gives summability and goodness, and `Equiv.summable_iff` and `Equiv.tsum_eq` carry the summability and the chosen sums back, so the two families of sums are equal. (b) The same route with an enumeration J_i ≃ {0, …, #J_i − 1}.

*Needs:* §1.6; Mathlib `Equiv.summable_iff`, `Equiv.tsum_eq`; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

Status: general statement, new here; T1. The collection states law (12) and 1.7(d) for sets J_i of the lowest universe only.

### Examples

- The exponential system on ℝ is lawful and ℝ-lawful, while the system of all families violates the series law (1.6 Checks).

### Dependencies

1.6 needs 0.1, GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices 3.13. 1.7 needs 1.6, the same two sections and Mathlib's finite sums and limits of summable sequences. 1.20 needs 1.6, GrowthBoundsAndRankEstimatesForDepthMatrices 3.13 and Mathlib's transport of sums along bijections.

## Layer 2: Labels

This layer defines labels with their support functions and penalties, their order, join and product, chain bounds and the chain label, the penalty along a chain, regular families of labels and the excursion bound. It uses no matrices.

### 2.8 Labels, support functions and penalties

(a) A *label* is l = (a, b, K) with real a ≤ b and K > 0: the *delay interval* [a, b] and the *rate budget* K. For real x, y put s_l(y) = max(e^(−a)y, e^(−b)y) and φ_l(x, y) = −(x − s_l(y))₊/K. Prove: s_l(y) = e^(−a)y if y ≥ 0 and e^(−b)y if y ≤ 0; for t ∈ [a, b], e^(−t)y ≤ s_l(y), with equality for some such t; φ_l ≤ 0, and φ_l(x, y) = 0 when x ≤ s_l(y); for p ∈ ℝ, −φ_l(x, y) ≤ p exactly when x − s_l(y) ≤ pK and 0 ≤ p. The *single delay* (a, a, K) has s(y) = e^(−a)y; the *basic label* β = (0, 0, 1) has s_β(y) = y and φ_β(x, y) = −(x − y)₊.

- *Support function.* s_l(y) is the support function at t ↦ ty of the segment [e^(−b), e^(−a)] ⊆ ℝ, the larger of the pairings of its two endpoints with y (Tau Ceti `Set.realSupportFunction_segment`), and the segment is the convex hull of its endpoints, whose support function is that of the pair (Tau Ceti `TauCeti.supportFunction_convexHull`).

(b) *Order and join.* Labels are ordered as the nonempty closed real intervals under inclusion (Mathlib `NonemptyInterval`, whose join takes the smaller left endpoint by `NonemptyInterval.fst_sup`) times the positive reals (`Prod.instSemilatticeSup`): l ≤ m exactly when [a_l, b_l] ⊆ [a_m, b_m] and K_l ≤ K_m, and l ⊔ m = (min(a_l, a_m), max(b_l, b_m), max(K_l, K_m)). If s_l(y) ≤ s_m(y) and K_l ≤ K_m, then φ_l(x, y) ≤ φ_m(x, y); l ≤ m gives s_l ≤ s_m, hence φ_l ≤ φ_m.

(c) *Product.* With l applied first, l·m = (a_l + a_m, b_l + b_m, max(K_l, e^(−a_l)K_m)). *Semidirect products of semigroups* (a general statement): for semigroups A, B and endomorphisms α_a of B (a ∈ A) with α_(ab) = α_a∘α_b, the multiplication (a, u)(b, v) = (ab, u·α_a(v)) on A × B is associative; for groups A, B and a homomorphism α from A to the automorphism group of B it is, with the two components exchanged, the multiplication of Mathlib's `SemidirectProduct`. Labels are the instance with A the intervals [a, b] under addition of endpoints, B the positive reals under max and α_[a,b](K) = e^(−a)K; so the product of labels is associative.

Route (T1). (a) The sign of y; the inequality e^(−t)y ≤ s_l(y) is convexity of c ↦ cy on the segment (`ConvexOn.le_max_of_mem_segment` at c = e^(−t)); the last equivalence by `max_le_iff` and `div_le_iff₀`. (b) The sign of y, with `max_le_max` and `div_le_div₀`. (c) Expand both bracketings of (a, u), (b, v), (c, w): the second components u·α_a(v)·α_(ab)(w) and u·α_a(v·α_b(w)) agree because α_a is an endomorphism and α_(ab) = α_a∘α_b; for labels, α_[a,b] preserves max because e^(−a) > 0, and α_([a,b]+[a′,b′]) = α_[a,b]∘α_[a′,b′] because e^(−(a+a′)) = e^(−a)e^(−a′).

*Needs:* Tau Ceti `Set.realSupportFunction_segment`, `TauCeti.supportFunction_convexHull`; Mathlib `ConvexOn.le_max_of_mem_segment`, `max_le_iff`, `div_le_iff₀`, `max_le_max`, `div_le_div₀`, `NonemptyInterval`, `NonemptyInterval.fst_sup`, `Prod.instSemilatticeSup`, `SemidirectProduct`.

**Checks.**

- For l = (−1, 2, 1), s_l(1) = e and s_l(−1) = −e^(−2). The variant s(y) = e^(−a)y, right for y ≥ 0 only, gives −e at y = −1, which lies below e^(−t)·(−1) = −e^(−2) at t = 2 ∈ [a, b]: it is not the support function.
- The product is not commutative: (1, 1, 1)·(0, 0, e) = (1, 1, 1) and (0, 0, e)·(1, 1, 1) = (1, 1, e).
- The join fills gaps: (0, 1, 1) ⊔ (2, 3, 5) = (0, 3, 5), the hull of [0, 1] and [2, 3].
- φ_β(3, 1) = −2 and φ_β(1, 3) = 0: the basic label penalises a drop from input depth 3 to output depth 1 and not a rise.

Status: definitions; the associativity of semidirect products of semigroups in (c) is a general statement; T1. Locator: OAI26lib, BSD/Depth/Label.lean (Label, Label.s, Label.phi, Label.single, Label.basic, the order and join of labels, Label.le_iff, Label.sup_a, Label.sup_b, Label.sup_K, the product of labels, Label.mul_a, Label.mul_b, Label.mul_K, the semigroup of labels, Label.s_of_nonneg, Label.s_of_nonpos, Label.s_mono, Label.phi_nonpos, Label.phi_eq_zero, Label.phi_le_phi, Label.phi_mono); BSD/Depth/Regular.lean (Label.phi_iff, Label.delay_le, Label.delay_choice); proved in the collection's Lean development, the support-function reading and the semidirect product of semigroups excepted.

### 2.9 Chain bounds and the penalty along a chain

Let l_k = (a_k, b_k, K_k), 1 ≤ k ≤ n, be labels, n ≥ 0, and A_k = a_1 + ⋯ + a_k (A_0 = 0).

(a) A label m is a *chain bound* of (l_k) if a_m ≤ A_n, b_1 + ⋯ + b_n ≤ b_m, and e^(−A_(k−1))·K_k ≤ K_m for every k. The *chain label* of (l_k) is (A_n, b_1 + ⋯ + b_n, max_k e^(−A_(k−1))K_k), with the budget 1 for n = 0; it is a chain bound of (l_k). The product l·m is a chain bound of (l, m), and β is a chain bound of (β, …, β). Remarks, beyond the collection: every label above the chain label is a chain bound; for n ≥ 1 the chain bounds are exactly the labels above the chain label, and for n = 0 they are the labels with a_m ≤ 0 ≤ b_m. In a semidirect product as in 2.8(c), induction on n ≥ 1 gives (a_1, u_1)⋯(a_n, u_n) = (a_1⋯a_n, u_1·α_(a_1)(u_2)⋯α_(a_1⋯a_(n−1))(u_n)); hence, as a further remark, for n ≥ 1 the chain label is the product l_1⋯l_n of 2.8(c), in any bracketing.

(b) *Penalty along a chain.* If m is a chain bound of (l_k), then for all reals x_0, …, x_n, Σ_k φ_(l_k)(x_(k−1), x_k) ≤ φ_m(x_0, x_n). For n = 0 this reads 0 ≤ φ_m(x_0, x_0).

Route (T1). (a) By the definitions; a label above the chain label satisfies the three conditions through the chain label, and for n ≥ 1 the conditions say that m is above it. (b) Choose t_k ∈ [a_k, b_k] with s_(l_k)(x_k) = e^(−t_k)x_k (2.8(a)); put T_v = t_1 + ⋯ + t_v, f(v) = e^(−T_v)x_v and p_k = −φ_(l_k)(x_(k−1), x_k) ≥ 0. By 2.8(a), x_(k−1) − e^(−t_k)x_k ≤ p_kK_k; multiplying by e^(−T_(k−1)) and using T_(k−1) ≥ A_(k−1) and the budget condition, f(k − 1) − f(k) ≤ e^(−T_(k−1))p_kK_k ≤ p_kK_m. Telescoping (the additive forms of `Fin.prod_univ_succ` and `Fin.prod_univ_castSucc`) gives x_0 − e^(−T_n)x_n ≤ (Σ_k p_k)K_m. As a_m ≤ A_n ≤ T_n ≤ b_1 + ⋯ + b_n ≤ b_m, e^(−T_n)x_n ≤ s_m(x_n) by 2.8(a), so x_0 − s_m(x_n) ≤ (Σ_k p_k)K_m with Σ_k p_k ≥ 0, which is −φ_m(x_0, x_n) ≤ Σ_k p_k by 2.8(a).

*Needs:* §2.8; Mathlib `Fin.sum_univ_succ`, `Fin.sum_univ_castSucc`.

**Checks.**

- *The budget factor is needed.* For l_1 = (−1, −1, 1) and l_2 = β the chain label is (−1, −1, max(1, e^1·1)) = (−1, −1, e). At x = (e, 1, 0): φ_(l_1)(e, 1) = −(e − e)₊ = 0 and φ_(l_2)(1, 0) = −1, so the sum is −1, and φ_m(e, 0) = −e/e = −1 for the chain label, with equality. With the budget max_k K_k = 1 in place of max_k e^(−A_(k−1))K_k, φ(e, 0) = −e < −1 and (b) would fail.
- *Basic labels.* For l_1 = l_2 = β the chain label is β and (b) is (x_0 − x_2)₊ ≤ (x_0 − x_1)₊ + (x_1 − x_2)₊; at x = (3, 1, 2) the sum of penalties is −2 ≤ −1 = φ_β(3, 2).
- *The empty chain.* m = (1, 2, 1) is not a chain bound of the empty chain (a_m > 0), and indeed φ_m(1, 1) = −(1 − e^(−1)) < 0; for a chain bound, 0 ∈ [a_m, b_m] gives x ≤ s_m(x) and φ_m(x, x) = 0.
- (1, 1, 1)·(0, 0, e) = (1, 1, 1) is the chain label of ((1, 1, 1), (0, 0, e)), whose budget is max(1, e^(−1)·e) = 1.

Status: definitions; the iterated semidirect product in (a) is a general statement; T1. The remarks of (a) are deductions. Locator: OAI26lib, BSD/Depth/Label.lean (Label.ChainBound, Label.chain, Label.chain_a, Label.chain_b, Label.chainBound_chain); BSD/Depth/Regular.lean (Label.ChainBound.phi); BSD/Depth/Chain.lean (Two.chainBound); proved in the collection's Lean development, the remarks excepted.

### 2.10 Regular families of labels and the excursion bound

(a) A family of labels (l_i)_(i∈I) is *regular* over u if i ↦ a_i, i ↦ b_i and i ↦ log K_i are in Pol(u). Then K and 1/K are in Mod(u), and for x, y ∈ Mod(u) so are i ↦ s_(l_i)(y_i) and i ↦ φ_(l_i)(x_i, y_i). Regularity passes to reindexings (over u∘e), from u to v when u ∈ Pol(v), and to joins and products of two regular families; constant families are regular over every u; and regularity can be checked by cases on a predicate on I.

(b) If n : I → ℕ is in Pol(u) and (l_(i,k)), 1 ≤ k ≤ n_i, is regular over (i, k) ↦ u(i), then the chain labels of the (l_(i,k))_k are regular over u.

(c) *Excursion bound.* Let n ∈ Pol(u), let (l_(i,k)) be regular over (i, k) ↦ u(i), and let x_(i,v) ∈ ℝ (0 ≤ v ≤ n_i) with i ↦ x_(i,0) and i ↦ x_(i,n_i) in Mod(u). If p ∈ Mod(u) and −φ_(l_(i,k))(x_(i,k−1), x_(i,k)) ≤ p_i for all i and k, then (i, v) ↦ x_(i,v) is in Mod((i, v) ↦ u(i)).

Route (T1). (a) The growth rules (GrowthBoundsAndRankEstimatesForDepthMatrices 1.1(b)), with K = exp(log K), |log max(f, g)| ≤ max(|log f|, |log g|) for positive f, g, and log(e^(−a)K′) = −a + log K′. (b) Sums over finite fibres and zero-padded prefixes (GrowthBoundsAndRankEstimatesForDepthMatrices 1.3(a)); the log of the chain budget is −A_(k−1) + log K_k for some k, or 0. (c) Put ε(x) = ℓ(x₊) and the *tax* T = 1 + |a| + |b| + ℓ(pK) of a label l and a bound p. If −φ_l(x, y) ≤ p, take t ∈ [a, b] with s_l(y) = e^(−t)y (2.8(a)); then x ≤ e^(−t)y + pK, and the rules for ℓ give ε(x) ≤ ε(y) + T and ε(−y) ≤ ε(−x) + T. With c_i ≥ 0 bounding the taxes of chain i, v ↦ ε(x_(i,v)) + v·c_i and v ↦ −ε(−x_(i,v)) + v·c_i are nondecreasing; comparing at v and n_i when x_(i,v) ≥ 0, and at 0 and v when x_(i,v) < 0, gives ℓ(x_(i,v)) ≤ ℓ(x_(i,0)) + ℓ(x_(i,n_i)) + n_i·c_i. By (a) and the growth rules the taxes are in Pol, so c_i = Q(|u(i)|) for an allowance Q, and n_i·c_i is in Pol(u).

*Needs:* §§2.8 and 2.9; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.3.

**Checks.**

- *Regularity cannot be dropped in (c).* Take u = 0, n_i = 2, l_(i,1) = l_(i,2) = (0, i, 1) and x_(i,·) = (0, −e^i, 0) with p_i = 1. Then s(−e^i) = max(−e^i, −1) = −1, so the first penalty is (0 + 1)₊ = 1 ≤ 1, and the second is (−e^i − 0)₊ = 0. The end values and p are bounded, yet ℓ(x_(i,1)) = log(1 + e^i) ≥ i is not bounded: the labels fail regularity, b = i not being polynomially bounded in u = 0. With u_i = i they are regular, and ℓ(x_(i,1)) ≤ i + 1 is in Pol(u), as (c) asserts.
- For a constant label and n_i = 0 the conclusion is the hypothesis on x_(i,0) = x_(i,n_i).

Status: definitions; T1. Locator: OAI26lib, BSD/Depth/Label.lean (Regular); BSD/Depth/Regular.lean (Regular.const, Regular.reindex, Regular.mono, Regular.K, Regular.invK, Regular.sup, Regular.mul, Regular.s, Regular.phi, Regular.chain, Label.excursion); BSD/Depth/DepthBasic.lean (Regular.glue); proved in the collection's Lean development.

### Examples

- The label (−1, 2, 1) with s_l(±1) computed, the non-commuting product of (1, 1, 1) and (0, 0, e), and the hull (0, 3, 5) (2.8 Checks).
- The chain ((−1, −1, 1), β) whose chain label needs the budget e (2.9 Checks).
- The excursion (0, −e^i, 0) that regularity excludes (2.10 Checks).

### Dependencies

2.8 needs Tau Ceti's support functions and Mathlib's intervals, convexity and semidirect products. 2.9 needs 2.8 and Mathlib's sums over `Fin`. 2.10 needs 2.8, 2.9, GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices 1.3. No section of this layer needs Layer 0 or Layer 1.

## Layer 3: Depth weights

This layer defines the depth weight of a family of matrices between depth sequences, bounds and propagators, the transfer between weight systems, the rules for depth weights and the gluing over finite covers.

### 3.11 Depth weights, bounds and propagators

Let S be a weight system on (C, R); for i ∈ I let F_i : X_i → Y_i be matrices (0.2) between depth sequences in C (0.5), and let u, w : I → ℝ, r : I → R and l_i labels.

(a) This clause holds for any two families of shapes indexed by I, written X_i and Y_i; from (b) on they are the shapes of the depth sequences. An *entry* is e = (i, x, y) with x ∈ |X_i| and y ∈ |Y_i|, depths d_x and d_y, and *size* u*(e) = |u(i)| + ℓ(d_x) + ℓ(d_y). Then e ↦ u(i) is in Pol(u*), e ↦ d_x and e ↦ d_y are in Mod(u*), and u ∈ Pol(v) gives u* ∈ Pol(v*).

(b) F has the *depth weight* D_S(u, l, r, w), F ∈ D_S(u, l, r, w), if the shapes of the X_i and of the Y_i have format over u, l is regular over u, and the family of entries e ↦ F_i(y, x) is S-good at (u*, r(i), w(i) + φ_(l_i)(d_x, d_y)).

(c) A matrix F : X → Y has *bound* (l, r), F ∈ B_S(l, r), if the one-member family F is in D_S(0, l, r, 0). F is a *propagator* if F ∈ B_S(l, r) for some l and r, and has *delay at least* a ∈ ℝ if l and r can be chosen with F ∈ B_S(l, r) and a ≤ a_l. Every propagator has a delay, a = a_l. Remark (a deduction): neither statement about delays needs (T); the collection makes both only under (T), for arrows between depth sequences whose matrices are propagators.

(d) If S reindexes to T (1.6), F ∈ D_S(u, l, r, w) and e : J → I, then F∘e ∈ D_T(u∘e, l∘e, r∘e, w∘e); so B_S(l, r) ⊆ B_T(l, r).

(e) For S lawful: F ∈ D_S(u, l, r, w) gives F_i ∈ B_S(l_i, r_i) for each i; and F ∈ B_S(l, r) puts the constant family F on any index set I in D_S(u, l, r, 0) for every u.

Route (T1). (a) The growth rules (GrowthBoundsAndRankEstimatesForDepthMatrices 1.1(b)). (d) Reindex the formats (0.5(b)), the regularity (2.10(a)) and the entries along (j, x, y) ↦ (e(j), x, y). (e) S reindexes to itself; apply (d) along point ↦ i, respectively I ↦ point; move the parameter u(i) to 0, respectively 0 to u, by the growth rules, (a) and law (2); for the first, law (4) with p = w(i) removes w(i).

*Needs:* §§0.2, 0.5, 1.6, 2.8 and 2.10; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1.

**Checks.**

- *Propagators of the exponential system.* In the exponential system of the 1.6 Checks, with depth sequences over the one object, F ∈ B_S(β, 0) says |F(y, x)| ≤ exp(−(d_x − d_y)₊ + P(ℓ(d_x) + ℓ(d_y))) for one allowance P. On ℤ with d(x) = x, F(y, x) = e^(−(x−y)₊) is in B_S(β, 0) with P = 0. The matrix of ones is not: at y = 0 and x = m > 0 it would need m ≤ P(ℓ(m)) for all m, false since P(ℓ(m)) ≤ (2 + log(1 + m))ᵏ grows more slowly than m.
- *A delay.* On the nonnegative shape ℕ with d(x) = x, the matrix with entry 1 at y = 2x and 0 elsewhere (depth x goes to depth 2x) is in B_S((log 2, log 2, K), 0) for every K > 0, since φ(x, 2x) = −(x − e^(−log 2)·2x)₊/K = 0; it has delay at least log 2, but not at least log 3: every label l with a_l ≥ log 3 has s_l(2x) ≤ 2x/3, hence φ_l(x, 2x) ≤ −x/(3K_l) for x ≥ 0, and 1 ≤ exp(−x/(3K_l) + P(ℓ(x) + ℓ(2x))) fails for large x.

Status: definitions; T1. Locator: OAI26lib, BSD/Depth/Defs.lean (Entry, Entry.param, Entry.poly, Entry.moderate_x, Entry.moderate_y, Entry.poly_param, DWt, DBound, IsPropagator, Delayed, MatSystem.Hom.exists_delay); BSD/Depth/DepthBasic.lean (DWt.rebase, DWt.toBound, DBound.const, DBound.transfer); proved in the collection's Lean development, the remark of (c) excepted.

### 3.12 Rules for depth weights

Let S be lawful, F ∈ D = D_S(u, l, r, w) with F_i : X_i → Y_i, and write (†) for: the shapes of the X_i and of the Y_i have format over u and l is regular over u.

(a) F∘e ∈ D_S(u∘e, l∘e, r∘e, w∘e) for e : J → I. F stays in a depth weight when u is replaced by v with u ∈ Pol(v), r by r′ ≥ r, w by w′ with w ≤ w′ + p for some p ∈ Pol(u), and l by a regular m with either l ≤ m, or all Y_i nonnegative, a_(m_i) ≤ a_(l_i) and K_(l_i) ≤ K_(m_i). Depth weights glue over I = {P} ⊔ {not P}.

(b) For x_i, y_i with d(x_i), d(y_i) ∈ Mod(u): (F_i(y_i, x_i))_i ∈ S(u, r, w + φ_(l_i)(d(x_i), d(y_i))); and the entries are in S(u*, r, w).

(c) (†) gives 0 ∈ D; D is closed under +, − and negation; F + G ∈ D_S(u, l ⊔ m, r ⊔ r′, w) if G ∈ D_S(u, m, r′, w); and G ∈ D if each G_i(y, x) is F_i(y, x) or 0.

(d) Under (†), if each G_i(y, x) is 0 or an identity of (X_i)_x = (Y_i)_y with d(x) ≤ s_(l_i)(d(y)), then G ∈ D_S(u, l, 0, 0) =: D₀; so (1_(X_i))_i ∈ D₀ when d(x) ≤ s_(l_i)(d(x)) for all x, for example when l = β. For shapes A_i of format over u, l regular over u, d(j) ≤ s_(l_i)(d(j)) for all j, and arrows f_(i,j) : P_(i,j) → Q_(i,j) (j ∈ A_i) forming a family in S(|u(i)| + ℓ(d(j)), r(i), w(i)), the diagonal matrices (diag(f_i))_i are in D.

(e) If S is 𝕜-lawful and a : I → 𝕜: ‖a_i‖ ≤ exp(e_i) for all i gives (a_iF_i)_i ∈ D_S(u, l, r, e + w); and ‖a‖ ∈ Mod(u) gives (a_iF_i)_i ∈ D.

(f) Under (†), let f_(i,j) : X_i → Y_i (j ∈ J_i) and F′ = (f_(i,j))_(i,j). If the J_i are finite, #J_i ∈ Mod(u) and F′ ∈ D_S(u(i), l(i), r(i), w(i)) over the pairs, then (Σ_j f_(i,j))_i ∈ D; D is closed under finite sums. For C with (TP), if deg grades the J_i over u and F′ ∈ D_S(|u(i)| + ℓ(deg_i(j)), l(i), r(i), w(i) − deg_i(j)), then each (f_(i,j))_j is summable and (Σ′_j f_(i,j))_i ∈ D.

(g) B_S(l, r) contains 0 and is closed under +, − and negation, and under scalars when S is 𝕜-lawful; 1_X ∈ B_S(β, 0); B_S(l, r) grows with l and r; and B_S(l, r) + B_S(l′, r′) ⊆ B_S(l ⊔ l′, r ⊔ r′).

Route (T2). Entrywise from the laws (1.6) and 1.7, with the sizes by the growth rules. (a) 2.8(b); for the nonnegative clause, s_l(y) = e^(−a_l)y ≤ e^(−a_m)y = s_m(y) for y ≥ 0. (b) Law (2), and φ ≤ 0 with law (4). (c) Laws (5), (6), (8), (9); for the joined label and tag, 2.10(a), then (a) and closure under +. (d) φ = 0 under the depth inequality (2.8(a)), then 1.7(b) and 1.7(c). (e) Law (4); with e = ℓ(‖a‖), since ‖a‖ ≤ 1 + ‖a‖ = exp(ℓ(‖a‖)), then (a). (f) 1.7(d); induction and (c); 3.11(a), the grading rules, law (12) and 0.2(a). (g) One-member families.

*Needs:* §§0.2, 0.5, 1.6, 1.7, 2.8, 2.10 and 3.11; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

**Checks.**

- *Only the lower delay matters on nonnegative outputs.* For l = (0, 5, 1) and m = (0, 0, 1), s_l(y) = y = s_m(y) for y ≥ 0, so (a) moves a depth weight from l to m on nonnegative output shapes; at y = −1, s_l(−1) = −e^(−5) > −1 = s_m(−1), so φ_l(−1/2, −1) = 0 while φ_m(−1/2, −1) = −1/2, and the clause needs the nonnegativity.
- In the exponential system, 1_X ∈ B_S(β, 0) because its diagonal entries are 1 = exp(φ_β(d, d)).

Status: T2. Locator: OAI26lib, BSD/Depth/DepthBasic.lean (DWt.reindex, DWt.mono, DWt.relax, DWt.of_le_add, DWt.of_le, DWt.weaken, DWt.weaken_nonneg, DWt.glue, DWt.entry, DWt.entries_weak, DWt.zero, DWt.add, DWt.add_sup, DWt.neg, DWt.sub, DWt.mask, DWt.of_partial_id, DWt.id', DWt.id, DWt.diag, DWt.smul, DWt.smul_moderate, DWt.smul_const, DWt.sum, DWt.finset_sum, DWt.series, DBound.weaken, DBound.relax, DBound.zero, DBound.id, DBound.add, DBound.add_sup, DBound.neg, DBound.sub, DBound.smul, DBound.isPropagator); proved in the collection's Lean development.

### 3.13 Finite covers

Let S be lawful.

(a) Let J be a finite set and f_j : K_j → I maps (j ∈ J) whose images cover I. If F∘f_j ∈ D_S(u∘f_j, l∘f_j, r∘f_j, w∘f_j) for every j, then F ∈ D_S(u, l, r, w). For I empty every family is in D_S(u, l, r, w).

(b) Hence: if F∘f ∈ D_S(u∘f, l∘f, r∘f, w∘f) and every value of g : K → I is a value of f, the same holds for g, so depth weights descend along surjections; if I is finite and F_i ∈ B_S(l_i, r_i) for every i, then F ∈ D_S(u, l, r, w) for all u and w; and for a finite set J, a family over I × J is in D_S as soon as each of its slices (F_(i,j))_i is, for the restricted data.

Route (T2). Descent: lift g pointwise through f and reindex by 3.12(a); for surjections g is the identity. Empty I: the formats of both sides and the regularity of l are vacuous and F = 0, so 3.12(c) applies. (a) Induct on the finite subsets of J, proving the estimate along every map into I that the subset covers (for the empty subset the source of the map is empty); glue the part in the new image (by descent) with the rest (by induction) by 3.12(a), and apply the result to the identity of I. Finite I: cover by points, by 3.11(e) and 3.12(a) with p = −w(i). I × J: cover by slices.

*Needs:* §§3.11 and 3.12.

**Checks.**

- For I = {1, 2} with F_1 ∈ B_S(l_1, r_1) and F_2 ∈ B_S(l_2, r_2), (b) gives F ∈ D_S(u, l, r, w) for every u and w: on a finite index set the size and the weight carry no information, because constants are polynomially bounded.

Status: T2. Locator: OAI26lib, BSD/Depth/Chain.lean (DWt.descend, DWt.of_surjective, DWt.of_isEmpty, DWt.of_cover, DWt.of_finite, DWt.of_slices); proved in the collection's Lean development.

### 3.21 Finite-sum rules over index sets of any universe

Let S be lawful with index sets in the universe w. Under (†) of 3.12, the two sum rules of 3.12(f) hold for sets J_i of the universe w: for finite J_i with #J_i ∈ Mod(u), and, for C with (TP), for J_i graded over u.

Route (T1). The route of 3.12(f) with 1.20 in place of law (12) and of 1.7(d), entrywise over the entries (i, x, y).

*Needs:* §§1.20, 3.11 and 3.12.

Status: general statement, new here; T1. The collection states 3.12(f) for sets J_i of the lowest universe only.

### Examples

- The propagators e^(−(x−y)₊) on ℤ and the doubling matrix of delay log 2 in the exponential system (3.11 Checks).
- The identity matrix in B_S(β, 0) (3.12(d), (g)).

### Dependencies

3.11 needs 0.2, 0.5, 1.6, 2.8, 2.10 and GrowthBoundsAndRankEstimatesForDepthMatrices 1.1. 3.12 needs 0.2, 0.5, 1.6, 1.7, 2.8, 2.10, 3.11, GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices 3.13. 3.13 needs 3.11 and 3.12. 3.21 needs 1.20, 3.11 and 3.12.

## Layer 4: Paths and chains

*Setting of 4.14–4.17.* Let u : I → ℝ and n : I → ℕ, and for each i take depth sequences X_(i,v) (0 ≤ v ≤ n_i). In 4.14 only their shapes are used. From 4.15 on take labels l_(i,k) (1 ≤ k ≤ n_i) and one more label m_i for each i; 4.15 needs no matrices. In 4.16 and 4.17 take also matrices F_(i,k) : X_(i,k−1) → X_(i,k) (1 ≤ k ≤ n_i) with tags r_(i,k) and weights w_(i,k). Where endpoint families are specified, x_i ∈ |X_(i,0)| and y_i ∈ |X_(i,n_i)|, P_i is the set of paths (0.2(c)) from x_i to y_i in the chain i, and Φ_i = φ_(m_i)(d(x_i), d(y_i)). The conditions are:

- (N) n ∈ Pol(u);
- (E) i ↦ d(x_i) and i ↦ d(y_i) are in Mod(u);
- (M) m is regular over u;
- (B) m_i is a chain bound of (l_(i,k))_k for every i;
- (X) the shapes of the X_(i,0) have format over u;
- (H) S is lawful and the family F over the pairs (i, k) is in D_S((i, k) ↦ u(i), l_(i,k), r_(i,k), w_(i,k)).

### 4.14 Radius of a path and the grading by radius

(a) For a path p of a chain X_0, …, X_n of depth sequences, the *radius* ρ(p) ∈ ℕ is the largest |d(p_v)| over all vertices 0 ≤ v ≤ n, both ends included. As a finite maximum it is attained, and ρ(p) ≤ r exactly when every p_v lies in the ball B_r(X_v) of radius r (`Finset.sup'_le_iff`). So the paths from x to y of radius at most r inject into Π_v B_r(X_v) and are at most Π_v #B_r(X_v) in number (`Fintype.card_pi`), and the paths from x to y form a countable set, the union over r of the finite sets of paths of radius at most r (`Set.Finite.pi`, `Set.Finite.countable`, `Set.countable_iUnion`).

(b) Let u : I → ℝ, for each i let X_(i,0), …, X_(i,n_i) be a chain of depth sequences with endpoints x_i ∈ |X_(i,0)| and y_i ∈ |X_(i,n_i)|, and let P_i be the set of its paths from x_i to y_i. Assume (N) and that the shapes of all the X_(i,v) have format over (i, v) ↦ u(i). Then, for all such endpoints, the radius is a grading of the sets P_i over u.

Route (T1). (b) By (a) the number of paths in P_i of radius at most r is at most #Π_v B_r(X_(i,v)). Apply the count of dependent products (GrowthBoundsAndRankEstimatesForDepthMatrices 1.3(c)) over the index set I × ℕ with the size |u(i)| + ℓ(r): the number n_i + 1 of factors is polynomially bounded there, and the ball counts are of moderate size over the triples (i, r, v), by the format.

*Needs:* §§0.2 and 0.5; Mathlib `Finset.sup'_le_iff`, `Fintype.card_pi`, `Set.Finite.pi`, `Set.Finite.countable`, `Set.countable_iUnion`; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.3; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

**Checks.**

- For n = 0 and x = y the only path is (x), of radius |d(x)|. The radius counts both ends: on a chain of copies of ℤ with identity depths, every path starting at depth 5 has radius at least 5, whatever its intermediate depths.
- On the chain ℤ, ℤ, ℤ with identity depths from 0 to 0, the paths of radius at most r are the (0, z, 0) with |z| ≤ r: 2r + 1 of them, below #B_r³ = (2r + 1)³.

Status: definitions; T1. Locator: OAI26lib, BSD/Depth/MPath/MPathCount.lean (MPath.radius, MPath.radius_le_iff, MPath.depth_le_radius, MPath.exists_radius_eq, MPath.ballEmb, MPath.grading); proved in the collection's Lean development.

### 4.15 Penalty and slack of a path, and the grading by slack

(a) For p ∈ P_i the *penalty* is π(p) = Σ_k φ_(l_(i,k))(d(p_(k−1)), d(p_k)), which is ≤ 0 because each term is; the *slack grade* is σ(p) = ⌊(Φ_i − π(p))/2⌋₊ ∈ ℕ, the floor being 0 for a negative argument. Under (B), π(p) ≤ Φ_i − 2σ(p). Without (B), every step of p satisfies −φ_(l_(i,k))(d(p_(k−1)), d(p_k)) ≤ 2(σ(p) + 1) − Φ_i.

(b) *Excursion along paths.* Assume (N), (E), (M) and l regular over (i, k) ↦ u(i). On the set of the pairs q = (i, p), p ∈ P_i, take the size u′(q) = |u(i)| + ℓ(σ(p)). Then (q, v) ↦ d(p_v) is in Mod((q, v) ↦ u′(q)), and q ↦ ρ(p) is in Mod(u′).

(c) *Grading by slack.* Under the hypotheses of (b), if the shapes of all the X_(i,v) have format over (i, v) ↦ u(i), then σ is a grading of the sets P_i over u.

Route (T1). (a) Under (B), 2.9(b) for the depths along p gives π(p) ≤ Φ_i, so the argument of the floor is nonnegative and 2σ(p) ≤ Φ_i − π(p) (`Nat.floor_le`). Each −φ is ≥ 0, so each is at most −π(p), and −π(p) < 2(σ(p) + 1) − Φ_i since t < ⌊t⌋₊ + 1 (`Nat.lt_floor_add_one`). (b) Since |u(i)| ≤ u′(q), the hypotheses (N), (E), (M) and the regularity of l, reindexed along the pairs q (for l along the pairs (q, k)), hold for the size u′(q) by the growth rules; and σ(p) is in Mod(u′), because ℓ(σ(p)) ≤ u′(q). Apply 2.10(c) over the index set of the pairs q, to the reals d(p_v) and the bound 2(σ(p) + 1) − Φ_i of (a), which is in Mod(u′) by this, by 2.10(a) for Φ_i and by the growth rules; the end depths are those of x_i and y_i. The radius is one of the |d(p_v)|. (c) 4.14(b), regraded by (b) (GrowthBoundsAndRankEstimatesForDepthMatrices 3.13(c)(i)).

*Needs:* §§2.8, 2.9, 2.10 and 4.14; Mathlib `Nat.floor_le`, `Nat.lt_floor_add_one`; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

**Checks.**

- *Computed grades.* For a chain of length 2 on ℤ with identity depths, all labels β and m = β, from depth 3 to depth 2: Φ = φ_β(3, 2) = −1. The path through 1 has π = −2 − 0 = −2 and σ = ⌊1/2⌋₊ = 0; through 0, π = −3 and σ = 1; through −5, π = −8 and σ = 3, with π = −8 ≤ Φ − 2σ = −7. Paths that dip further have larger slack.
- *Without (B).* For m = (1, 1, 1), not a chain bound of (β, β), Φ = φ_m(3, 2) = −(3 − 2e^(−1)) ≈ −2.264; the path through 3 has π = −1, so (Φ − π)/2 < 0 and σ = 0 by the junk value, and the second step has −φ = 1 ≤ 2·1 + 2.264, as (a) says.

Status: definitions; T1. Locator: OAI26lib, BSD/Depth/Chain.lean (MPath.depth, MPath.penalties, MPath.slackGrade, MPath.penalties_le, MPath.penalties_le_sub, MPath.single_bound, MPath.slackParam, MPath.slackPoly, MPath.moderate_depth, MPath.moderate_radius, MPath.slackGrading); proved in the collection's Lean development.

### 4.16 Path terms and sums over arbitrary sets of paths

For (a)–(c) assume (N), (H), (M) and (B).

(a) *Path terms.* Under (E), the family q = (i, p) ↦ τ_(F_i)(p) over the pairs of 4.15(b) is S-good at (u′, Σr, Σw + Φ_i − 2σ(p)).

(b) *Sums with fixed endpoints.* Under (E) and (X), for arbitrary subsets s_i ⊆ P_i: for every i the terms τ_(F_i)(p), p ∈ s_i, are summable, and (Σ′_(p∈s_i) τ_(F_i)(p))_i ∈ S(u, Σr, Σw + Φ_i).

(c) *Matrices of path sums.* Under (X), for arbitrary sets s_i(y, x) of paths from x to y in the chain i, the matrices G_i : X_(i,0) → X_(i,n_i) with G_i(y, x) = Σ′_(p∈s_i(y,x)) τ_(F_i)(p) satisfy G ∈ D_S(u, m, Σr, Σw). In particular this holds for m_i the chain label of (l_(i,k))_k, for which (M) and (B) hold by 2.9(a) and 2.10(b).

(d) *One chain.* If S is lawful and F_1, …, F_n are propagators for S, then for all x, y the terms of every set of paths from x to y are summable; so the chain and all its tails are path-summable.

Route (T1). (a) Law (11) on the chains of arrows F_(i,k)(p_k, p_(k−1)), of length in Pol(u′); the hypothesis from (H), reindexed along (q, k) ↦ ((i, k), p_(k−1), p_k), at the size given by law (2) and 4.15(b); the weight Σw + π(p) ≤ Σw + Φ_i − 2σ(p) by 4.15(a) and 1.7(a). (b) The vertex formats from (X), (H) and 0.5(c); σ restricted to the s_i is a grading (4.15(c) and GrowthBoundsAndRankEstimatesForDepthMatrices 3.13(c)(iv)); law (12) with (a) and −2σ ≤ −σ. (c) The target format is the vertex format at v = n_i; the entries are (b) over the entries e = (i, x, y) at the size u*, with (E) by 3.11(a). (d) (b) for one chain with u = 0, w = 0 and the chain label, (H) holding by 3.13(b); a tail of F_1, …, F_n is again a chain of propagators, so the same argument applies to it.

*Needs:* §§0.2, 0.5, 1.6, 1.7, 2.9, 2.10, 3.11, 3.12, 3.13 and 4.15; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13.

**Checks.**

- For empty sets s_i the sums are 0, and (b) is law (6); for the one-element sets s_i = {p_i} the sum is the path term, and (b) follows from (a) and −2σ ≤ 0.
- *The chain bound is needed.* For n_i = 0 the path sum over P_i = {(x_i)} is the identity of (X_(i,0))_(x_i), and (c) with s_i(y, x) the set of all paths gives 1_(X_(i,0)) ∈ D_S(u, m, 0, 0). In the exponential system with u = 0 and m = (1, 2, 1), not a chain bound of the empty chain, this fails on ℕ with identity depths: the entry at depth d would need 1 ≤ exp(−(1 − e^(−1))d + P(2ℓ(d))) for all d.

Status: T1. Locator: OAI26lib, BSD/Depth/Chain.lean (DWt.path_grade, DWt.vertices, DWt.subpath_series, DWt.subpaths_bound, DWt.subpaths, IsPropagator.summable_subpaths, IsPropagator.summablePath); proved in the collection's Lean development.

### 4.17 Products along chains of polynomial length

Assume (TP) in (a)–(c), except that the path-summability in (a) needs only (T).

(a) Let S be lawful and F a finite chain of matrices whose edges are propagators for S (3.11(c)). Then F and its tails are path-summable, and (ΠF)(y, x) is the sum of the terms of all paths from x to y; under (H) this holds for each F_i.

(b) *Chain estimate.* Under (N), (X), (H), (M) and (B): (ΠF_i)_i ∈ D_S(u, m, Σr, Σw). Under (N), (X) and (H) alone the same holds with m_i the chain label of (l_(i,k))_k.

(c) *Powers.* Let S be lawful, F_i : X_i → X_i, F ∈ D_S(u, l, r, w) and n ∈ Pol(u). Then (F_i^(n_i))_i ∈ D_S(u, m, n·r, n·w), with F_i^0 = 1 and n·r the n-fold sum of r, for every m regular over u with m_i a chain bound of n_i copies of l_i: for example the chain labels, and m = β when l = β.

(d) *Pairs.* Let S be lawful, F ∈ D_S(u, l, r, w) and G ∈ D_S(u, m, r′, w′) with F_i : X_i → Y_i and G_i : Y_i → Z_i. The chains (F_i, G_i) satisfy (H) over the pairs (i, k), k ∈ {1, 2}, with the labels (l_i, m_i), the tags (r_i, r′_i) and the weights (w_i, w′_i); l_i·m_i is a chain bound of (l_i, m_i) (2.9(a)), regular over u (2.10(a)); and the sums are r + r′ and w + w′. It follows, as a deduction, that under (TP) these data meet the hypotheses of (b), so that (F_i·G_i)_i ∈ D_S(u, l·m, r + r′, w + w′).

Route (T1). (a) The edges of F and of its tails are propagators (under (H) by 3.11(e)); 4.16(d) gives path-summability and 0.2(d) the expansion. (b) 4.16(c) for the sets of all paths; ΠF_i is their sum by (a); for the chain labels, (M) by 2.10(b) and (B) by 2.9(a). (c) (b) for constant chains, with (H) given by F reindexed along (i, k) ↦ i and (X) by the source format of F; the chain labels and β by 2.9 and 2.10. (d) 3.13(b) with the slices F and G; (N) since the length is 2; (X) from F; (M) by 2.10(a); (B) by 2.9(a); and ΠF = F_i·(G_i·1) = F_i·G_i by 0.2(b).

*Needs:* §§0.2, 1.6, 2.9, 2.10, 3.11, 3.12, 3.13 and 4.16.

**Checks.**

- *The empty chain.* For n_i = 0, ΠF_i = 1 and (b) reads 1_(X_(i,0)) ∈ D_S(u, m, 0, 0) for chain bounds m of the empty chain, in agreement with 3.12(d): 0 ∈ [a_m, b_m] gives d ≤ s_m(d).
- *Powers of basic propagators.* The chain label of n copies of β is β for every n (for n ≥ 1 its budget is max_k e^0·1 = 1, and for n = 0 it is 1 by convention), so the powers of F ∈ D_S(u, β, r, w) stay in D_S(u, β, n·r, n·w).
- *Pairs.* For l = (1, 1, 1), m = (0, 0, e) and F, G : X → X with F ∈ B_S(l, r) and G ∈ B_S(m, r′), (d) puts F·G in B_S((1, 1, 1), r + r′), the label l·m of the Conventions' witness, and G·F in B_S((1, 1, e), r′ + r).

Status: T1. The consequence stated at the end of (d) is a deduction. Locator: OAI26lib, BSD/Depth/Chain.lean (IsPropagator.pathsOK, DWt.pathsOK, DWt.chain_bound, DWt.chain, DWt.repeat_bound, DWt.repeat, DWt.repeat_basic, Two.edges, Two.verts, Two.chainBound, Two.arrows, Two.join); BSD/Depth/MatChain.lean (PathsOK.cons, PathsOK.nil); proved in the collection's Lean development, the deduction of (d) excepted.

### 4.22 Sums over the paths of a finite graph

Assume (TP) and let S be lawful. For each i ∈ I let Γ_i be a quiver (Mathlib `Quiver`), with its vertices and arrows forming sets of the universe of the index sets, and with vertices s_i and t_i, whose set P_i of paths from s_i to t_i (Mathlib `Quiver.Path`) is finite; put depth sequences X_(i,v) at its vertices and matrices F_(i,e) : X_(i,v) → X_(i,v′) on its arrows e : v → v′, with labels l_(i,e), tags r_(i,e) and weights w_(i,e). A path γ ∈ P_i of length `Quiver.Path.length` γ is a chain of matrices, and Π_γF_i denotes its iterated product (0.2(c)). Assume:

- i ↦ #P_i is in Mod(u), and the lengths (i, γ) ↦ length(γ) are in Pol((i, γ) ↦ u(i));
- the shapes of the X_(i,s_i) and of the X_(i,t_i) have format over u;
- the family of the F_(i,e) over the pairs (i, e) is in D_S((i, e) ↦ u(i), l, r, w);
- m is regular over u and m_i is a chain bound of the labels along every γ ∈ P_i;
- r*_i ≥ Σ_(e∈γ) r_(i,e) and w*_i ≥ Σ_(e∈γ) w_(i,e) for every γ ∈ P_i.

Then the matrices G_i = Σ_(γ∈P_i) Π_γF_i : X_(i,s_i) → X_(i,t_i) satisfy G ∈ D_S(u, m, r*, w*). The *canonical choices* satisfy these hypotheses: m_i the join over γ ∈ P_i of the chain labels of the labels along γ, and β when P_i is empty; r*_i the join of the tag sums along the γ ∈ P_i, and 0 when P_i is empty; w*_i the largest weight sum along a γ ∈ P_i, and 0 when P_i is empty. For the quiver 0 → 1 → ⋯ → n_i with one arrow between consecutive vertices, P_i has one element and the statement is 4.17(b) with the end format added.

Route (T1). Enumerate each finite P_i by {0, …, #P_i − 1}, so that the pairs (i, γ) form an index set of the universe of I. Over these pairs, the chains along the γ satisfy the hypotheses of 4.17(b) at the size u(i): (N) by the length bound; (X) by 0.5(b) from the format of the X_(i,s_i); (H) by 3.12(a), reindexing the edge family along (i, γ, k) ↦ (i, k-th arrow of γ); (M) by 2.10(a); (B) by hypothesis. So (Π_γF_i)_(i,γ) ∈ D_S(u(i), m_i, Σ_γr, Σ_γw); raise the tags and weights to r*_i and w*_i by 3.12(a), and sum over the finite sets {0, …, #P_i − 1} by 3.12(f), using the formats of the two ends and the regularity of m. Canonical choices: the labels along the γ are regular over the triples (i, γ, k) at the size u(i), so by 2.10(b) the chain labels are regular over the pairs (i, γ), with a, b and log K bounded by one allowance P(|u(i)|), uniformly in γ; the join over the finite set P_i has a = min, b = max and log K = max of these, still bounded by P(|u(i)|), and β is regular; each chain label lies below the join, so the join is a chain bound along every γ by the remark of 2.9(a); for P_i empty, G_i = 0 and any tag and weight serve.

*Needs:* §§0.2, 0.5, 2.9, 2.10, 3.12 and 4.17; Mathlib `Quiver`, `Quiver.Path`, `Quiver.Path.length`.

**Checks.**

- *Acyclic graphs.* On a finite acyclic quiver with at most one arrow between two vertices and N_i vertices, a path from s_i to t_i ≠ s_i is determined by its set of intermediate vertices, so #P_i ≤ 2^(N_i − 2), while for t_i = s_i the empty path is the only one; every length is at most N_i − 1. When N_i ∈ Pol(u) both counting hypotheses hold, since ℓ(2^(N_i)) ≤ (N_i + 1)·log 2.
- *The join is a hull.* For two paths with chain labels (0, 1, 1) and (2, 3, 5), the canonical m_i is (0, 3, 5), the hull of the delay intervals with the larger budget; r*_i is the join of the two tag sums and w*_i the larger weight sum.
- *A cycle on the way.* A quiver with a loop at a vertex on a path from s_i to t_i has infinitely many such paths, and the finiteness hypothesis excludes it; a loop at a vertex from which t_i cannot be reached, or which cannot be reached from s_i, is allowed.

Status: general statement, new here; T1. It is the graph form that OAI26SAC2 states in Lemma 55.3(1) (p. 389) for weights and in the second sentence of Theorem 55.6 (p. 391) for depth labels; the collection's formal library states the estimate for chains only (4.17).

### Examples

- The grades 0, 1 and 3 of three paths from depth 3 to depth 2 (4.15 Checks).
- Powers of a basic propagator, and the two orders of a product of two propagators (4.17 Checks).
- The sum over the paths of a finite acyclic quiver, with the hull label (4.22).

### Dependencies

4.14 needs 0.2, 0.5, GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, GrowthBoundsAndRankEstimatesForDepthMatrices 1.3 and GrowthBoundsAndRankEstimatesForDepthMatrices 3.13. 4.15 needs 2.8, 2.9, 2.10, 4.14, GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices 3.13. 4.16 needs 0.2, 0.5, 1.6, 1.7, 2.9, 2.10, 3.11, 3.12, 3.13, 4.15, GrowthBoundsAndRankEstimatesForDepthMatrices 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices 3.13. 4.17 needs 0.2, 1.6, 2.9, 2.10, 3.11, 3.12, 3.13 and 4.16. 4.22 needs 0.2, 0.5, 2.9, 2.10, 3.12, 4.17 and Mathlib's quivers.

## What the manuscripts state

The collection's manuscripts use the notions of this roadmap in their own setting, with Banach objects at the depths and costs of imposing radii; this section compares and states nothing.

- OAI26SAC2, Definition 55.2 (p. 389): a family of maps has weight at most w when one polynomial bounds the cost of imposing the log radius w + P(u + h) by e^(−h) for h ≥ 1, at a parameter u ≥ 1; the weight is unchanged by adding terms polynomially bounded in u, a nonzero scalar λ shifts it by log|λ|, and reindexing is allowed when a polynomial in the new parameter bounds the old one. Here a weight system is an abstract tagged predicate, and these remarks are laws (4), the linear law, (1) and (2) of 1.6; law (6) replaces the weight −∞, and the size u is any real function, entering through |u|.
- OAI26SAC2, Lemma 55.3 (p. 389): (1) the sum of path composites over a directed acyclic graph of moderate size with polynomially bounded path lengths has weight at most the largest sum of weights along a path; (2) a series whose terms beyond a moderate index M lose a positive power of j/M converges and keeps the weight; (3) a bound for maps of small rank. Here laws (11) (single chains) and (12) (decay linear in a degree, moderate counts) of 1.6 are axioms, 4.22 is the graph form with depth labels, and (3) has no counterpart.
- OAI26SAC2, the convention for entries of §55.2 and Definition 55.5 (p. 390): entries are written output first and estimated at the parameter u + ℓ(i) + ℓ(j); a propagator with delay interval I = [a, b] and rate budget K has entry weights at most −(i − s_I(j))₊/K with s_I(j) the largest e^(−τ)j over τ ∈ I, and |a| + |b| + |log K| polynomially bounded. These are 2.8(a), 2.10(a), 3.11(a) and (b); here the tag is separate and the added weight does not depend on the depths.
- OAI26SAC2, Theorem 55.6 with its proof (p. 391): propagators form an additive category under matrix multiplication, with labels composing by (55.2), which is the product of 2.8(c); over a graph the path labels are joined by the hull of the delay intervals and the largest budget, the join of 2.8(b); depth-independent terms contribute the largest sum along a path; the estimate holds for arbitrary selections of paths and intermediate depths, with unconditional convergence; and entrywise limits commute with fixed finite products. Here 4.16 and 4.17 treat one chain of polynomially bounded length per index, any regular family of chain bounds and arbitrary sets of paths, and 4.22 the graph form with the hull label; the category and the limits are not treated. The manuscript's proof sorts paths by the largest absolute intermediate depth; here the radius includes both ends, balls of arbitrary depth shapes replace intervals, paths are graded by slack (4.15), and the excursion bound 2.10(c) replaces the estimate at large depths.
- OAI26SAC2, Corollary 55.13 (p. 394): the matrix estimates and identities survive closed invariant subspaces, closed subquotients, complexification, and tensoring the ambient coefficient matrices with a fixed tame idempotent of moderate format commuting with the coefficients. 0.3 is formal only: additive functors continuous on Hom groups preserve matrix sums and products under the summability hypotheses of 0.3, and 3.11(d) moves bounds between two weight systems on one category.
- OAI26SAC3, Definition 39.1 and Lemma 39.2 (pp. 273–274): a mixed estimate (a, K) allows, for every polynomial P with nonnegative coefficients, some Q with entry weight −(i₊ − j₊/a)₊/K + Q(i₋) − P(j₋), writing t₋ = (−t)₊; labels compose by (a, K), (b, L) ↦ (ab, max(K, L/a)); and on nonnegative depths the estimate is propagation with delay log a. With a = e^α this is 2.8(c) for single delays and 3.12(a) for nonnegative shapes, where only the lower delay matters; there is no mixed estimate here, and 0.4(c) is the formal change of gauge.
- OAI26SAC3, Theorem 39.3 (p. 274): an additive realization in finite Banach spaces that preserves tame families and bounds realized ranks by a multiple of coefficient ranks is entrywise a functor between the two categories of mixed matrices; slopes [a, b] give the mixed estimate (a, K) for constant K > 0, or for moderate K with polynomially bounded reciprocal, and on the lattice category a propagator with delay interval [log a, log b] and the same budget. 0.3 gives only the compatibility with matrix sums and products under its summability hypotheses, with no rank or weight estimate.

## Downstream consumers

- GrowthBoundsAndRankEstimatesForDepthMatricesPartIII uses the grading by slack (4.15(c)) for its rank estimates, and instances of 0.2(e) for its tail-continuous matrices and rank maps; GrowthBoundsAndRankEstimatesForDepthMatricesPartIV is reached through it.
- RankTestsAndFrameConditionsPartIII uses the chain estimate for products of two propagators (4.17(d)).
- MomentBoundsTimeOperatorsAndPrecisionPartII, MomentBoundsTimeOperatorsAndPrecisionPartIII, MomentBoundsTimeOperatorsAndPrecisionPartIV, GluingCellsAndDecayOfTheTruncatedCharacteristicPartII, CostsOfOperatorsAndHalfSpaceProjectorsPartIII, WeightedTowersAndComparisonOfGrowthLevelsPartIV and ClocksAndRealizationsOfPropagatorsPartII use weight systems, depth weights and the chain estimate.
- The additive category of propagators of OAI26SAC2, Theorem 55.6, is assembled from 0.2, 3.12(g), 4.16(d) and 4.17(b), (d) by the part of the family that states it.
- The end goal, LeadingTermsOfLFunctionsOfAbelianVarieties, is reached through these parts.

## Scope and ownership

This roadmap owns: composites of finite chains of arrows with their rules (0.1); matrices of arrows between arbitrary families of objects in a category with topologised Hom sets, with the chosen-sum product, summable pairs and triples, associativity, paths, path terms and the path expansion, and the coordinate, restriction, mask and finite-sum matrices (0.2); the entrywise change of coefficients along a functor (0.3); conjugation of matrices by diagonal isomorphisms and unit families, with the exponential gauge (0.4); depth shapes, depth sequences and formats (0.5); weight systems, their laws, the linear law and the reindexing relation (1.6), with their consequences (1.7) and the series law over index sets of any universe (1.20); labels, their support functions, penalties, order, join and product, and the associativity of semidirect products of semigroups (2.8); chain bounds, the chain label and the penalty along a chain (2.9); regular families and the excursion bound (2.10); depth weights, bounds, propagators and delays (3.11), their rules (3.12), finite covers (3.13) and the finite-sum rules over index sets of any universe (3.21); the radius and slack of paths and their gradings (4.14, 4.15); path terms and sums over arbitrary sets of paths (4.16); products along chains, powers and pairs (4.17); and sums over the paths of a finite graph (4.22).

Stated by other roadmaps and cited: the growth classes, allowances and their rules, the bounds over finite fibres and covers, and the gradings with their codes and operations (GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, 1.3 and 3.13). The tame systems of GrowthBoundsAndRankEstimatesForDepthMatrices 1.6 mark families of objects and morphisms with no tag and no weight; the weight systems of 1.6 here are a different object, and this roadmap does not use tame systems.

Already in the libraries and cited: composable arrows and their composite, unconditional sums, the category of finite matrices over a preadditive category with the induced functors, the conjugation of arrows by isomorphisms and its linear form, scalar units acting on composites, nonempty intervals, convexity bounds and semidirect products of groups (Mathlib); the linear structure on finite matrices and the support functions of sets, of segments and of convex hulls (Tau Ceti).

Not treated here: the additive category of propagators and the limits of products of OAI26SAC2, Theorem 55.6, of which 0.2, 3.12(g), 4.16(d) and 4.17(b), (d) are the ingredients; rank bounds, projector counts and rank categories, which belong to GrowthBoundsAndRankEstimatesForDepthMatricesPartIII; and the reconstruction of decaying rows, which belongs to GrowthBoundsAndRankEstimatesForDepthMatricesPartIV. The weights of families of morphisms in metric-modular categories of OperatorCostsGaugesAndLogVolume are a candidate model of a weight system; this roadmap does not state that instance.

## Exact supplier contracts

### From Mathlib

- Composable arrows: `CategoryTheory.ComposableArrows`, `CategoryTheory.ComposableArrows.hom`, `CategoryTheory.ComposableArrows.map'_comp`, `CategoryTheory.ComposableArrows.naturality'`, `CategoryTheory.ComposableArrows.homMk`, `CategoryTheory.ComposableArrows.mkOfObjOfMapSucc`, `CategoryTheory.Functor.mapComposableArrows` (CategoryTheory/ComposableArrows/Basic.lean); `CategoryTheory.End.monoid` (CategoryTheory/Endomorphism.lean); `List.prod_replicate` (Algebra/BigOperators/Group/List/Defs.lean); `CategoryTheory.Limits.zero_comp`, `CategoryTheory.Limits.comp_zero` (CategoryTheory/Limits/Shapes/ZeroMorphisms.lean); `Fin.prod_univ_succ`, `Fin.prod_univ_castSucc` and their additive forms `Fin.sum_univ_succ`, `Fin.sum_univ_castSucc` (Algebra/BigOperators/Fin.lean).
- Linear and preadditive categories: `CategoryTheory.Linear.smul_comp`, `CategoryTheory.Linear.comp_smul` (fields of the class), `CategoryTheory.Linear.homCongr`, `CategoryTheory.Linear.units_smul_comp` (CategoryTheory/Linear/Basic.lean); `CategoryTheory.Functor.map_smul` (CategoryTheory/Linear/LinearFunctor.lean); `CategoryTheory.Functor.map_zero` (CategoryTheory/Limits/Preserves/Shapes/Zero.lean); `CategoryTheory.Functor.map_id` (a field, CategoryTheory/Functor/Basic.lean); `CategoryTheory.Iso.homCongr`, `CategoryTheory.Iso.homCongr_comp`, `CategoryTheory.Iso.homCongr_refl`, `CategoryTheory.Iso.homCongr_trans`, `CategoryTheory.Iso.homCongr_symm` (CategoryTheory/HomCongr.lean): α.inv ≫ f ≫ β.hom and its rules.
- Finite matrices: `CategoryTheory.Mat_`, `CategoryTheory.Mat_.Hom`, `CategoryTheory.Functor.mapMat_` (CategoryTheory/Preadditive/Mat.lean): the morphisms of `Mat_` are finite matrices with entry (i, j) from the i-th source object to the j-th target object, composed by Σ_j f i j ≫ g j k.
- Unconditional sums, for a summation filter where the declaration has one: `Pi.hasSum`, `Pi.summable`, `Pi.tsum_apply`, `HasSum.sigma`, `HasSum.prod_fiberwise` (Topology/Algebra/InfiniteSum/Constructions.lean; `HasSum.sigma` needs a regular space); `hasSum_sum_of_ne_finset_zero` (Topology/Algebra/InfiniteSum/Defs.lean); `tsum_eq_sum`, `hasSum_single`, `tsum_eq_single`, `Equiv.hasSum_iff`, `Equiv.summable_iff`, `Equiv.tsum_eq`, `Summable.tsum_add`, `tsum_fintype`, `HasSum.map`, `Summable.map_tsum`, `Function.LeftInverse.map_tprod` and its additive form (Topology/Algebra/InfiniteSum/Basic.lean); `tsum_neg` (Topology/Algebra/InfiniteSum/Group.lean); `Summable.tendsto_atTop_zero` (Topology/Algebra/InfiniteSum/NatInt.lean); `IsTopologicalAddGroup.regularSpace`, the additive form of `IsTopologicalGroup.regularSpace` (Topology/Algebra/Group/Pointwise.lean); `Continuous.piMap` (Topology/Constructions.lean).
- Counting and countability: `Set.Finite.countable`, `Set.countable_iUnion` (Data/Set/Countable.lean); `Set.Finite.pi` (Data/Fintype/Pi.lean); `Fintype.card_pi` (Data/Fintype/BigOperators.lean); `Finset.sup'_le_iff` (Data/Finset/Lattice/Fold.lean); `Nat.floor_le`, `Nat.lt_floor_add_one` (Algebra/Order/Floor/Semiring.lean).
- Order and convexity: `ConvexOn.le_max_of_mem_segment` (Analysis/Convex/Jensen.lean); `max_le_iff` (Order/Defs/LinearOrder.lean); `max_le_max` (Order/MinMax.lean); `div_le_iff₀`, `div_le_div₀` (Algebra/Order/GroupWithZero/Basic.lean); `NonemptyInterval`, `NonemptyInterval.fst_sup` (Order/Interval/Basic.lean), ordered by inclusion; `Prod.instSemilatticeSup` (Order/Lattice.lean); `SemidirectProduct` (GroupTheory/SemidirectProduct.lean), for groups acting by automorphisms only.
- Quivers: `Quiver`, `Quiver.Path`, `Quiver.Path.length` (Combinatorics/Quiver/Basic.lean, Combinatorics/Quiver/Path.lean).
- Lean core: `Fin.last`, `Fin.castSucc`, `Fin.succ` (Init/Data/Fin/Basic.lean).

### From Tau Ceti

- `CategoryTheory.Mat_.smul_apply` and the linear structure on `CategoryTheory.Mat_` (TauCeti/CategoryTheory/Linear/Mat.lean): scalars act entrywise on finite matrices.
- `Set.realSupportFunction_segment` (TauCeti/Analysis/Convex/SupportFunction.lean): on a real inner product space, the real support function of the segment [x, y] at u is max(⟪x, u⟫, ⟪y, u⟫); on ℝ with x = e^(−b) and y = e^(−a) it is s_l.
- `TauCeti.supportFunction_convexHull` (same file): the extended-real support function of a convex hull, for any bilinear pairing, is that of the set.

### From TauCetiRoadmap.GrowthBoundsAndRankEstimatesForDepthMatrices

- 1.1(a): ℓ, allowances, polynomially bounded and moderate families with their top-filter form, and the rules ℓ even and nondecreasing in |t|, ℓ(s + t), ℓ(st) ≤ ℓ(s) + ℓ(t) and ℓ(eᵗ) ≤ 1 + |t|; 1.1(b)(i)–(vi): constants, reindexing, domination, closure under sums, differences, max, min, cases, products and powers, change of parameter, allowances and exp applied to families. Assumed for index types of every universe.
- 1.3(a): sums over finite fibres; 1.3(c): the count of dependent products Π_j K_(i,j) when #K is of moderate size and #J polynomially bounded; 1.3(d): gluing over finite covers.
- 3.13(a): gradings, the degree and its parameter |u_i| + ℓ(deg_i(j)); 3.13(b): injective codes; 3.13(c)(i)–(v): regrading, reindexing, change of parameter, injections and subsets, ℕ graded by the identity and finite sets graded by 0. Assumed for index types of every universe.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints (github.com/openai/math, folder lean/OAI), commit 0364b3e, 2026; files under lean/OAI/NumberTheory/BirchSwinnertonDyer as named at each section. Machine-written, not refereed.
- [OAI26SAC2] OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, 2026, Definition 55.2 and Lemma 55.3 (p. 389), §55.2 and Definition 55.5 (p. 390), Theorem 55.6 (p. 391), Corollary 55.13 (p. 394). Machine-written, not refereed.
- [OAI26SAC3] OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*, 2026, Definition 39.1 (p. 273), Lemma 39.2 and Theorem 39.3 (p. 274). Machine-written, not refereed.
