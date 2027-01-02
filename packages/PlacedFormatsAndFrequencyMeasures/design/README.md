# Roadmap: placed formats and frequency measures

**Summary.** The programme this roadmap serves ends in a theorem reached from named inputs: for every abelian variety over a number field, the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points, and the leading coefficient is the predicted one (LeadingTermsOfLFunctionsOfAbelianVarieties). It serves that theorem through PlacedFormatsAndFrequencyMeasuresPartII and PlacedFormatsAndFrequencyMeasuresPartIII, which are planned to build placement geometry, frequency laws and prices of placed arrays on it, and through the pressure and price roadmaps of its family; it proves none of these results. It is the first of three parts, and it builds the combinatorial carriers of arrays whose coordinates sit at positions, together with the local data at the places of a number field with which their prices are compared.

A *Cartesian decomposition* of a set I of tuples over a set P of positions is a family of equivalence relations, agreement at each position, such that tuples agreeing at every position are equal, the coordinates of two tuples can be spliced along any set of positions, and two tuples disagree at finitely many positions. A *scored layout* adds a real score that is an additive Freiman homomorphism of order two. A *label factor* is a scored layout carrying one array of entries for each label, taken up to isomorphism on the support of the entries; records of functions of the labels are the basic label factors. The local data are an ultrafilter on the positive integers, means satisfying linear constraints, a complete algebraically closed extension of ℚ_p whose norms fill [0, ∞), and the weights of places.

The headline theorems:

- *Product description.* Fixing one tuple b, a Cartesian decomposition identifies its tuples with the restricted product of its alphabets around the letters of b; if it has a tuple and is supported on a finite set t of positions, with the full product of its alphabets at the positions of t.
- *Anchored decomposition.* A Freiman homomorphism of order two u into a commutative monoid with u(b) = 1 is, at every tuple i, the product of its values at the tuples that agree with i at one position where i differs from b and with b elsewhere. Over a field, for finitely many tuples supported on a finite nonempty t, the Freiman homomorphisms of order two are exactly the products of functions of single coordinates, that is, the arrays of tensor rank at most one.
- *Absorption.* Label factors with entries in a commutative monoid with zero form a commutative monoid; the record of a function f of the labels at a position p divides a label factor A exactly when f is zero-error recoverable at p from A, and then A times that record is A.
- *Enlargements.* For every prime p there is a complete, algebraically closed, ultrametric normed ℚ_p-algebra in which every real r ≥ 0 is a norm, every centre-nested sequence of closed balls has a common point, and every element is approximated, along an ultrafilter and preserving sums and products eventually, by algebraic numbers. Every completion of a number field at a place above p embeds isometrically into it, as into every algebraically closed normed field over ℚ_p.

ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartII state layouts, views, scores and boxes on finite supports; Cartesian decompositions extend them to restricted products, and the comparisons are stated in Layer 1. PressureLawsAndTaggedPacketsPartII gives the means and their tests from which the constrained means follow, MetricUltraproductsOfNormedRings the ultrapowers from which the enlargement is built, and ArithmeticTensorPrices the weights of places.

Layer 0 below states two general facts on ultrapowers of normed fields that the enlargement uses. Layer 1 treats Cartesian decompositions, their constructions, Freiman homomorphisms of order two and combinatorial rectangles. Layer 2 adds scores and interpolation along intermediate points of a pseudometric. Layer 3 builds label factors, their monoid and operations, records and zero-error recoverability, supports and interpolation. Layer 4 gives the local data: the temperature ultrafilter, constrained means, enlargements of ℚ_p with the embeddings of completions, the weights of places, and the comparison with the manuscript.

## Conventions

- **Sources and status.** OAI26lib is the formal library of the collection, read as text at commit 0364b3e of its repository; H stands for its folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H and BSD for lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, and its locators are file paths followed by declaration names in plain type. OAI26AHP is the manuscript, cited by printed numbers and compared only in 4.16. Both are machine-written and unrefereed. Every section carries a status. *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited sections and earlier sections. *T2*: the statement is exact and the route is an outline naming the steps of the collection's proof in order. An item marked *General fact* is general mathematics stated in full generality and then applied; a *Deduction* is drawn here from stated results; a *Comparison* relates an object to another roadmap's or to the manuscript and is not used by any route.
- **Numbering.** The later parts of the family cite this roadmap as §1–§16 with clause letters. Section k.n carries the filed number n and keeps its clause letters, so "§n(x)" there is clause (x) of the section with minor id n here. Layer 0 has no filed number; its sections belong with MetricUltraproductsOfNormedRings Layer 3 and are stated here.
- **Types and universes.** P, Q are types of positions, I, J types of tuples, Λ, Γ, Δ types of labels; a type may be empty or infinite unless a statement says otherwise. Layer 1 allows any universes. From Layer 2 on, positions, tuples, labels, coefficients and the index types of finite products lie in the lowest universe, as in the collection's Layout and Factor files; presentations and label factors lie one universe higher. The targets of functions defined by descent and of zero-error recoverable functions may be arbitrary sorts, and 3.11(b) allows finite subsets of any index type.
- **Splices.** For a Cartesian decomposition F and s ⊆ P, i ▹_s j is the tuple agreeing with i at the positions of s and with j elsewhere, and i ▹_p j is the splice along the one position p. Witness: on {0, 1}² with the first coordinate at position 1 and the second at position 2, (0, 1) ▹_1 (1, 0) = (0, 0) and (1, 0) ▹_1 (0, 1) = (1, 1).
- **Scored layouts.** The family's filed texts call a Cartesian decomposition with a score a *layout*. This README says *scored layout*, because ArithmeticTensorProductFormula §2.2(b) calls the family of relations alone a layout; dec(L) is the Cartesian decomposition of a scored layout L and σ_L its score.
- **Vocabulary shared with ArithmeticTensorProductFormula.** A leg leg(p, I) is its atom atom_p(I), relocation f_* is its push-forward, a homomorphism of Cartesian decompositions is a local map of ArithmeticTensorProductFormulaPartII §3.1(a), and a nonempty combinatorial rectangle is a box of ArithmeticTensorProductFormula §3.2. Each identification is stated where the notion is defined.
- **Coefficients.** K is a type with a zero element in 3.7 and a commutative monoid with zero from 3.8 on (in the uses a field). [x = y] is 1 if x = y and 0 otherwise.
- **Ultrafilters.** For an ultrafilter 𝔲, "𝔲-most" means on a set of 𝔲. 𝔳 is the ultrafilter on ℕ that Mathlib's `Ultrafilter.of` chooses above the filter of tails, and 𝔲 its image under the factorial (4.12).
- **Weights of places.** In 4.15, n_v is the unnormalised local degree [F_v : ℚ_p] or [F_v : ℝ] and w_v = n_v/[F : ℚ]. ArithmeticTensorPrices and the manuscript write n_v for the weight w_v; the letters here follow the filed numbering.
- **Planned sections of other roadmaps.** The rank-one criterion and the maximal subfields of local rings are sections this roadmap plans for BilinearComplexityAndBorderRank Layer 2 and QuadraticFormInvariantsPartII Layer 6, cited as BilinearComplexityAndBorderRank §2.5 and QuadraticFormInvariantsPartII §6.7; a needs line names them by layer.

## Layer 0: Coefficient sections of ultrapowers

This layer states two facts about metric ultraproducts of normed fields that the construction of an enlargement in 4.14 uses. Both belong with MetricUltraproductsOfNormedRings Layer 3 (ultraproducts), after MetricUltraproductsOfNormedRings §3.6, and are stated here as sections of their own.

### 0.1 Exact representatives

Let (K_i)_(i∈I) be normed fields, U an ultrafilter on I, A the finite part of their algebraic ultraproduct and q : A → L the quotient map onto the metric ultraproduct L = ∏_U K_i, a ring homomorphism with kernel the infinitesimal part (MetricUltraproductsOfNormedRings §3.6). Let s : L → A be a ring homomorphism with q ∘ s = id, and choose for each ξ ∈ L a family (ρ_i(ξ))_(i∈I), ρ_i(ξ) ∈ K_i, representing s(ξ). Prove:

- (a) For all ξ, η ∈ L: ρ_i(ξ + η) = ρ_i(ξ) + ρ_i(η) and ρ_i(ξ·η) = ρ_i(ξ)·ρ_i(η) for U-most i, and ρ_i(1) = 1 for U-most i.
- (b) For every ξ ∈ L, ‖ρ_i(ξ)‖ → ‖ξ‖ along U.
- (c) If all K_i are one field K and s sends the class in L of each constant family to its class in A, the families may be chosen so that ρ_i(ξ) = a for every i whenever ξ is the class of the constant family a.

Route. (a) Two families representing the same element of the algebraic ultraproduct agree for U-most i, and s is additive and multiplicative with s(1) = 1. (b) A representative of s(ξ) is bounded for U-most i, because s(ξ) lies in the finite part, and the class of such a family in L has norm lim_U ‖ρ_i(ξ)‖ (MetricUltraproductsOfNormedRings §§1.3 and 3.1); that class is q(s(ξ)) = ξ. (c) Choose the constant family as the representative at the classes of constants; any choice satisfies (a) and (b).

OAI26lib proves the case of one algebraically closed field K, I = ℕ and an ultrafilter containing every tail, inside the construction of its enlargement, in H/Plus/CPlusImpl.lean (Lift, Lift.rep, Lift.e, Lift.norm_emb, Lift.td).

*Needs:* MetricUltraproductsOfNormedRings §§1.3, 3.1 and 3.6; Mathlib `Filter.Germ`, `Filter.Tendsto`.

*Status:* T1.

**Checks.**

- *A section need not exist.* For K_i = ℚ with the absolute value and U an ultrafilter on ℕ that is not principal, L is isometric to ℝ (MetricUltraproductsOfNormedRings §3.7, Checks, used by this Check only). A ring homomorphism s with q ∘ s = id would give s(√2)² = s(2) = 2, so the representatives would satisfy ρ_i(√2)² = 2 for U-most i, which no rational number does. So the hypothesis of a section is a real condition, and 0.2 gives one only for algebraically closed K.
- *Degenerate.* For a principal ultrafilter at i₀, the finite part is all of the algebraic ultraproduct, L = K_(i₀), q is evaluation at i₀ and every family representing s(ξ) has ρ_(i₀)(ξ) = ξ.

### 0.2 Coefficient sections of ultrapowers of algebraically closed fields

Let K be an algebraically closed normed field, U an ultrafilter on a set I, K^U the algebraic ultrapower (Mathlib `Filter.Germ` along U, a field by `Filter.Germ.instField`), A ⊆ K^U its finite part and q : A → L = ∏_U K the quotient onto the metric ultrapower. Prove:

- (a) K^U is algebraically closed.
- (b) A is a valuation ring of K^U containing the classes of the constant families, with residue field L through q (MetricUltraproductsOfNormedRings §3.6).
- (c) Every maximal subfield S of A containing the constants maps isomorphically onto L under q, and such an S exists. So s = (q restricted to S)⁻¹ is a ring homomorphism L → A with q ∘ s = id sending the class in L of each constant family to its class in A, as 0.1(c) asks.

Route. (a) Let g be a monic polynomial of degree d ≥ 1 over K^U; lift its coefficients to families, so that at every index the coordinate polynomial is monic of degree d over K; choose a root z_i of it at each index (K is algebraically closed); the class of (z_i) is a root of g, because the operations of K^U are computed at the indices. Mathlib's `IsAlgClosed.of_exists_root` concludes; this is a case of Łoś's theorem (Mathlib `FirstOrder.Language.Ultraproduct.sentence_realize`). (b) is MetricUltraproductsOfNormedRings §3.6 for normed fields. (c) A is a valuation ring of the algebraically closed field K^U and contains a field, the constants; by QuadraticFormInvariantsPartII §6.7 it is henselian, every subfield of A lies in a maximal one (Zorn's lemma, Mathlib `zorn_le_nonempty₀`), and every maximal subfield is algebraically closed and maps isomorphically onto the residue field. The constants lie in S, so s sends their classes to themselves.

OAI26lib proves (a)–(c) for K algebraically closed and the ultrafilter `Ultrafilter.of` of the tails of ℕ, in H/Plus/CPlusImpl.lean (section_field, algClosed, O, o_iff, residue_zero, lift). In residue characteristic 0 the maximal subfields of a henselian valuation ring are the coefficient fields by Aschenbrenner–van den Dries–van der Hoeven, Proposition 3.3.8 with Lemma 3.3.9 (ADH17, p. 117).

*Needs:* MetricUltraproductsOfNormedRings §3.6; QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of local rings, at the end of that layer); Mathlib `Filter.Germ`, `Filter.Germ.instField`, `IsAlgClosed.of_exists_root`, `zorn_le_nonempty₀`, `ValuationSubring`.

*Status:* T1.

**Checks.**

- *Algebraic closedness is needed.* For K = ℚ with the absolute value the first Check of 0.1 shows that no section of q exists at all, although A is still a valuation ring with residue field ℝ along an ultrafilter on ℕ that is not principal.
- *Sections are not unique.* The coefficient fields of a henselian valuation ring of residue characteristic 0 need not be unique (QuadraticFormInvariantsPartII §6.1, Checks, used by this Check only: ℚ(s) and ℚ(s + t) in ℚ(s)((t))); 0.2 asks only that the chosen one contain the constants.

### Examples

Ultrapowers of the algebraic closure of ℚ inside Mathlib's `PadicAlgCl`; the ultrapower of ℚ, which has no coefficient section.

### Dependencies

0.1 uses MetricUltraproductsOfNormedRings §§1.3, 3.1 and 3.6, and MetricUltraproductsOfNormedRings §3.7 for a Check. 0.2 uses MetricUltraproductsOfNormedRings §3.6 and QuadraticFormInvariantsPartII §6.7, and QuadraticFormInvariantsPartII §6.1 for a Check.

## Layer 1: Cartesian decompositions

### 1.1 Cartesian decompositions, splices and alphabets

Let P be a type of positions and I a type of tuples.

- (a) *Definition.* A Cartesian decomposition (weak product variant) F over P on I is a family of equivalence relations ∼_p on I, p ∈ P, agreement at p, such that (F1) tuples agreeing at every p are equal; (F2) for every s ⊆ P and i, j ∈ I some k ∈ I agrees with i at every p ∈ s and with j at every p ∉ s; (F3) any two tuples disagree at finitely many positions. I may be empty, and F is determined by its relations. By (F1) the k of (F2) is unique: it is the splice i ▹_s j. *General fact (rectangular bands).* Let E and E′ be equivalence relations on a set such that every class of E meets every class of E′ in exactly one point, and let x·y be the point of [x]_E ∩ [y]_(E′). Then the product is associative, x·x = x, and (x·y)·(z·w) = x·w. Agreement on s and agreement off s are such a pair, with product (i, j) ↦ i ▹_s j; so i ▹_s i = i and (i ▹_s j) ▹_s (j ▹_s i) = i.
- (b) *Support.* F is on t ⊆ P if all tuples agree at every p ∉ t. The support supp F is the set of positions at which some two tuples disagree; F is on t exactly when supp F ⊆ t, and supp F is finite when I is finite.
- (c) *Alphabets and homomorphisms.* The alphabet at p is A_p = I/∼_p, and the letter map c_p : I → A_p is surjective with kernel ∼_p. A function on I, to any type, is local at p if it is constant on the classes of ∼_p, that is, if it factors through c_p; its value at i ▹_s j is then its value at i when p ∈ s and at j otherwise. The alphabets are finite when I is, and nonempty when I is. For G over P on J with alphabets B_p, a homomorphism F → G is a homomorphism of relational structures with one binary relation for each position (Mathlib `FirstOrder.Language.Hom`): a map f : I → J with f(i) ∼_p f(j) whenever i ∼_p j, equivalently a map inducing maps A_p → B_p compatible with the letter maps. Then f(i ▹_s j) = f(i) ▹_s f(j).
- (d) *Product description.* If F is on t, the map i ↦ (c_p(i))_(p∈t) is injective, and it is a bijection onto ∏_(p∈t) A_p if moreover I is nonempty and t is finite. For every F: if g ∈ ∏_(p∈P) A_p and some tuple i has c_p(i) = g_p for all but finitely many p, then g_p = c_p(k) for every p, for exactly one tuple k. *Deduction.* For a fixed b ∈ I, the map i ↦ (c_p(i))_p is a bijection of I onto Mathlib's `RestrictedProduct` of the A_p for the cofinite filter and the subsets {c_p(b)}.
- (e) *Comparison with coordinate tensors.* For finite nonempty I and a finite t supporting F, numbering the letters of each A_p with p ∈ t turns, by (d), the functions from I to any type K into coordinate tensors (Tau Ceti `TauCeti.CoordTensor`) with parties the positions of t and dimensions the sizes of the A_p. Over a field this is the grouped tensor of SpectralPointsOfPlacedTensors §1.3 of the placed tensor with one leg at each position of t (SpectralPointsOfPlacedTensors §1.1).
- (f) *Comparison with layouts.* On a finite type I, the Cartesian decompositions over P are exactly the layouts of I on P of ArithmeticTensorProductFormula §2.2(b), families of equivalence relations that separate and glue. On any type I, a family of equivalence relations with finite support is a Cartesian decomposition exactly when it is a layout of ArithmeticTensorProductFormulaPartII §3.1(a), which glues every family of classes; and no family with infinite support is both: a layout with infinite support violates (F3), and a Cartesian decomposition with infinite support fails to glue. So a Cartesian decomposition is the restricted-product analogue of such a layout, and the two notions meet exactly in finite support.

Route. (a) Uniqueness of the splice is (F1) with transitivity. For the band laws, x·(y·z) and (x·y)·z both lie in [x]_E ∩ [z]_(E′), x lies in [x]_E ∩ [x]_(E′), and (x·y)·(z·w) lies in [x]_E ∩ [w]_(E′). (b) supp F is the union over pairs of tuples of their finite sets of disagreement (F3). (c) The splice agrees with f(i) on s and with f(j) off s, and (F1) in G gives f(i ▹_s j) = f(i) ▹_s f(j). (d) Injectivity: two tuples with the same letters on t also agree off t, F being on t, so (F1) applies. Surjectivity onto ∏_(p∈t) A_p: for I nonempty, every finite u ⊆ P and letters g_p ∈ A_p (p ∈ u), some tuple serves u, by induction on u: if j serves u, q ∉ u and c_q(h) = g_q, then h ▹_q j serves u ∪ {q}. For the statement on every F, let D be the finite set of positions where c_p(i) ≠ g_p, take j serving D, and put k = j ▹_D i; uniqueness is (F1). The Deduction: (F3) for i and b puts (c_p(i))_p in the restricted product, (F1) gives injectivity, and the statement on every F, applied with b as the given tuple, gives surjectivity. (e) Compose the bijection of (d) with the numberings. (f) A layout of ArithmeticTensorProductFormula §2.2(b) or ArithmeticTensorProductFormulaPartII §3.1(a) separates, which is (F1); gluing the family equal to the class of i on s and of j off s is (F2); and a layout with finite support satisfies (F3). Conversely a Cartesian decomposition with finite support t and I nonempty glues every family by (d), the relations off t being full, and a finite I has finite support by (b). If the support is infinite and b is a tuple, choose at each position p of the support a tuple y_p not agreeing with b at p; a tuple glueing these classes would disagree with b at infinitely many positions.

OAI26lib: H/HFormat.lean (Format, mix, mix_in, mix_out, eq_mix, mix_self, mix_mix, On, support, on_iff, finite_support, Class, coord, coord_eq, coord_surjective, Local, Morph, Morph.mix, On.inject, surject, On.equiv); H/Layout.lean (surject_all).

*Needs:* Mathlib `Quotient.eq`, `Quotient.mk_surjective`, `Quotient.map`, `FirstOrder.Language.Hom`, `RestrictedProduct`; Tau Ceti `TauCeti.CoordTensor`; and, for the comparisons (e) and (f) only, SpectralPointsOfPlacedTensors §§1.1 and 1.3, ArithmeticTensorProductFormula §2.2 and ArithmeticTensorProductFormulaPartII §3.1.

*Status:* definitions; T1. The General fact of (a) is a general statement.

**Checks.**

- *The band is not commutative.* On {0, 1}² with E agreement of first coordinates and E′ agreement of second coordinates, x·y = (x₁, y₂); so (0, 1)·(1, 0) = (0, 0) while (1, 0)·(0, 1) = (1, 1), and (x·y)·(z·w) = (x₁, w₂) = x·w.
- *(F3) separates the weak from the full product.* {0, 1}^ℕ with coordinate n seen at n satisfies (F1) and (F2) but not (F3): the constant sequences 0 and 1 disagree everywhere. It is a layout of ArithmeticTensorProductFormulaPartII §3.1(a). The sequences in {0, 1}^ℕ with finitely many 1s, with the same relations, form a Cartesian decomposition with support ℕ, and it is not such a layout: the family choosing the letter 1 at every position is glued by no tuple.
- *No positions.* Over P = ∅, (F1) forces I to have at most one element, and then the only family of relations is empty; its support is empty and the product description of (d) over t = ∅ is the bijection of a one-point I with the one-point empty product. For I = ∅ that bijection fails, which is why (d) asks I nonempty.
- *Finiteness of t is needed in (d).* For the restricted product above and t = ℕ, the letter map to ∏_(n∈ℕ) {0, 1} misses the constant sequence 1.

### 1.2 Constructions of Cartesian decompositions

- (a) *One leg.* For p ∈ P and a type I, leg(p, I) is the Cartesian decomposition on I with i ∼_q j when q ≠ p or i = j. It is on every t ∋ p, and its alphabet at p is I. It is atom_p(I) of ArithmeticTensorProductFormula §2.2(b).
- (b) *Trivial decomposition.* The family in which every ∼_p is the full relation is a Cartesian decomposition exactly when I has at most one element, and it is then the only one on I.
- (c) *Products.* For F on I and G on J over P, F × G on I × J is the direct product (Mathlib `Setoid.prod`): (i, j) ∼_p (i′, j′) when i ∼_p i′ and j ∼_p j′. *General fact (products of relational structures).* Since ∼_p holds in F × G exactly when it holds in each coordinate, the projections are homomorphisms and a map into F × G is a homomorphism exactly when both components are. Splices are computed componentwise, and F × G is on t when F and G are. This is the product of ArithmeticTensorProductFormula §2.2(b).
- (d) *Finite products.* For a finite type A and F_a on ι_a, the product ∏_a F_a on ∏_a ι_a is the direct product (Mathlib `piSetoid`): x ∼_p y when x_a ∼_p y_a for all a; (c) holds componentwise.
- (e) *Legs.* For a finite type A and x : A → P, legs(x) = ∏_a leg(x_a, ι_a), so y ∼_p y′ exactly when y_a = y′_a for every a with x_a = p; it is on t when x(A) ⊆ t. For nonempty ι_a, restriction to {a : x_a = p} is onto (Mathlib `Subtype.surjective_restrict`) with kernel ∼_p, so ∏_(a : x_a = p) ι_a is the alphabet at p (Mathlib `Setoid.quotientKerEquivOfSurjective`); for finite nonempty ι_a this is the grouping of 1.1(e) along x, by SpectralPointsOfPlacedTensors §§1.1 and 1.3.
- (f) *Relocation.* For a complete lattice L and f : P → Q, the map sending E : P → L to f_*E, with f_*E(q) = inf E(f⁻¹(q)), is right adjoint to precomposition: D ∘ f ≤ E exactly when D ≤ f_*E, for all D : Q → L and E : P → L. This is the right Kan extension along f for the discrete categories P, Q and the thin category L (Mathlib `CategoryTheory.Functor.ranAdjunction`). So id_* = id and (g ∘ f)_* = g_* ∘ f_* (Mathlib `GaloisConnection.compose`; a right adjoint between partial orders is unique), and f_* preserves infima (Mathlib `GaloisConnection.u_iInf`). For F on I, with L the equivalence relations on I (Mathlib `Setoid.completeLattice`), f_*F has i ∼_q j exactly when i ∼_p j for all p ∈ f⁻¹(q); it is a Cartesian decomposition, the full relation at each q outside the image of f, and its splice along s ⊆ Q is the splice of F along f⁻¹(s). Moreover id_*F = F and g_*f_*F = (g ∘ f)_*F; f_* commutes with × and ∏_a; f_*leg(p, I) = leg(f(p), I) and f_*legs(x) = legs(f ∘ x); F on t and f(t) ⊆ s give f_*F on s. Every homomorphism F → G is a homomorphism f_*F → f_*G, and a function local at p for F is local at f(p) for f_*F. On families of finite support f_* is the push-forward of ArithmeticTensorProductFormula §3.1(a), and on layouts the transport of ArithmeticTensorProductFormulaPartII §3.1(a).
- (g) *Homomorphisms.* Identities, composites, constant maps, pairs of homomorphisms into G × G′, and every map f : I → J local at p, as a homomorphism F → leg(p, J), are homomorphisms.

Route. (F1): for legs take q = p; for products and finite products componentwise; for f_*F take q = f(p). (F2): for a leg the splice is i or j according as p ∈ s; componentwise for products; for f_*F the splice of F along f⁻¹(s). (F3): a leg disagrees at most at p; finite unions for products; for f_*F the image under f of the finite set of disagreement of F. (f) Both sides of the adjunction say D(f(p)) ≤ E(p) for every p. The remaining identities compare the relations position by position.

OAI26lib: H/HFormat.lean (leg, leg_on, tiny, prod, morph_fst, morph_snd, prod_mix, On.prod, pi, pi_mix, pi_on, legs, legs_on, map, map_mix, map_id, map_map, map_prod, map_leg, map_pi, map_legs, On.map, Morph.map, Local.map); H/Layout.lean (morph_id, Morph.comp, morph_const, Morph.prod, Local.morph_leg).

*Needs:* 1.1; Mathlib `Setoid.prod`, `piSetoid`, `Subtype.surjective_restrict`, `Setoid.quotientKerEquivOfSurjective`, `CategoryTheory.Functor.ranAdjunction`, `GaloisConnection.compose`, `GaloisConnection.u_iInf`, `Setoid.completeLattice`; and, for (e) and the comparisons only, SpectralPointsOfPlacedTensors §§1.1 and 1.3, ArithmeticTensorProductFormula §§2.2 and 3.1 and ArithmeticTensorProductFormulaPartII §3.1.

*Status:* definitions; T1. The General fact of (c) is a general statement.

**Checks.**

- *Merging positions.* For the product of two legs {0, 1} at positions a and b, and f sending a and b to c, f_* gives leg(c, {0, 1}²): the position c sees both letters, and its alphabet has four letters.
- *Unused positions see nothing.* For f : P → Q not onto and q outside its image, f_*E(q) is the infimum of the empty family, the full relation.
- *Degenerate products.* For A = ∅, ∏_a F_a is the trivial decomposition on the one-point type of empty families, the only one there by (b). On a two-element I the trivial family is not a Cartesian decomposition, while leg(p, I) is.

### 1.3 Freiman homomorphisms of order two

Let F be a Cartesian decomposition over P on I.

- (a) *Definition.* For a commutative monoid R, a function u : I → R is a Freiman homomorphism of order two for F if u(i ▹_s j)·u(j ▹_s i) = u(i)·u(j) for all s ⊆ P and i, j ∈ I. In additive notation, u(i ▹_s j) + u(j ▹_s i) = u(i) + u(j); this is the same notion for the multiplicative monoid of R (Mathlib `Additive`, `Multiplicative`), and (b) and (e) hold in both notations. *Comparison.* The map i ↦ (e_(c_p(i)))_(p∈P), into the product over P of the free commutative monoids on the A_p (finitely supported functions A_p → ℕ), is injective by (F1), and two pairs {i, j}, {k, l} have equal image sums exactly when {k, l} = {i ▹_s j, j ▹_s i} for some s. So u is a Freiman homomorphism of order two for F exactly when the function it induces on the image, read multiplicatively, satisfies Mathlib's `IsMulFreimanHom` with n = 2 into all of R.
- (b) *Closure.* Constants, functions local at one position, and pointwise products of two or of finitely many Freiman homomorphisms of order two are Freiman homomorphisms of order two. For a homomorphism f : F → G and such a u for G, u ∘ f is one for F; so if u is one for F and v one for G, u ∘ pr₁ and v ∘ pr₂ are ones for F × G. One for F is one for f_*F, for every map f of positions.
- (c) *Equality indicator.* For a commutative monoid R with zero and homomorphisms f, g : F → G, the function i ↦ [f(i) = g(i)] is a Freiman homomorphism of order two.
- (d) *Contraction.* *General fact.* Over a commutative semiring, if A on finite X × Y satisfies A(x, y)·A(x′, y′) = A(x, y′)·A(x′, y) for all x, x′ ∈ X and y, y′ ∈ Y, then so does (x̃, ỹ) ↦ Σ_(x,y) α(x̃, x)·A(x, y)·β(y, ỹ), for any α and β. *Summation over a factor.* For a commutative semiring R, a Cartesian decomposition G on a finite J and a Freiman homomorphism of order two u : I × J → R for F × G, the function i ↦ Σ_(j∈J) u(i, j) is one for F.
- (e) *Anchored decomposition.* Let u be a Freiman homomorphism of order two into a commutative monoid with u(b) = 1, let s ⊆ P be finite and let i agree with b off s. Then u(i) = ∏_(p∈s) u(i ▹_p b), and each factor i ↦ u(i ▹_p b) is local at p. In a commutative group with zero with u(b) ≠ 0, u(i) = u(b)·∏_(p∈s) (u(b)⁻¹·u(i ▹_p b)); in an abelian group, u(i) = u(b) + Σ_(p∈s) (u(i ▹_p b) − u(b)). By (F3) such an s exists for all i and b. Hence, with (b): for F on a finite set t of positions and I nonempty, the additive Freiman homomorphisms of order two into an abelian group are the constants plus sums over p ∈ t of functions local at p. For a field R, finite nonempty I and F on a finite nonempty t, u is a Freiman homomorphism of order two exactly when it is a product over p ∈ t of functions local at p, exactly when its coordinate tensor (1.1(e)) has a decomposition with one term (Tau Ceti `TauCeti.CoordTensor.HasDecomposition` with one term), and, by the rank-one criterion BilinearComplexityAndBorderRank §2.5, exactly when every flattening of that coordinate tensor has rank at most one (Tau Ceti `TauCeti.CoordTensor.flatRank`).
- (f) *Comparison with scores.* For F with finite support and I nonempty, the additive Freiman homomorphisms of order two into ℝ are exactly the scores of ArithmeticTensorProductFormula §3.2, the functions c + Σ_(p∈u) s_p with u finite and each s_p constant on the classes of ∼_p: by (e) in one direction and (b) in the other.

Route. (a) Equal image sums mean equal multisets of letters at each p; put s = {p : c_p(k) = c_p(i) and c_p(l) = c_p(j)} and apply (F1). (b) A function local at p takes at i ▹_s j the value at i or at j (1.1(c)); compose with 1.1(c) for homomorphisms; the splices of f_*F are splices of F (1.2(f)). (c) By 1.1(c) both sides are products of values 0 and 1, and by the band law of 1.1(a) f(i) = g(i) and f(j) = g(j) follow from f = g at both splices. (d) Expand the product of two contracted entries, use the exchange identity and swap the summation variables y and y′. Over J, the involution (a, a′) ↦ (a ▹_s a′, a′ ▹_s a) of J × J and 1.2(c) give the summation. (e) Induction on s from (F1): for p ∉ s, the definition at ({p}, i, b) splits off the factor at p. The other forms follow for the functions u(b)⁻¹·u and u − u(b). Over a field either u = 0, a product with a zero factor, or u is anchored at some b with u(b) ≠ 0, the constant u(b) being absorbed in one factor because t is nonempty; the converse is (b). A product of functions local at the positions of t is exactly a coordinate tensor with one term; the rank-one criterion is BilinearComplexityAndBorderRank §2.5.

OAI26lib: H/HFormat.lean (Sep, ASep, Sep.mul, Local.sep, Sep.const, Sep.comp, Sep.map, Sep.prod, Sep.fst, Sep.snd, Sep.delta, Sep.sum_right, local_shot, Sep.normalized, Sep.factor, ASep.factor).

*Needs:* 1.1, 1.2; Mathlib `IsMulFreimanHom`, `Additive`, `Multiplicative`, `Finsupp`; Tau Ceti `TauCeti.CoordTensor.HasDecomposition`, `TauCeti.CoordTensor.flatRank`; BilinearComplexityAndBorderRank Layer 2 (its section on the rank-one criterion, at the end of that layer); and, for the comparison (f) only, ArithmeticTensorProductFormula §3.2.

*Status:* definitions; T1. The General fact of (d) is a general statement.

**Checks.**

- *Splice identity.* On {0, 1}² with coordinates at positions 1 and 2, u = x₁ + x₂ satisfies u((0, 1) ▹_1 (1, 0)) + u((1, 0) ▹_1 (0, 1)) = 0 + 2 = 1 + 1 = u(0, 1) + u(1, 0). The product x₁·x₂ fails at i = (1, 1), j = (0, 0), s = {1}: the left side is 0 + 0 and the right side 1 + 0.
- *Anchored decomposition.* For u(x) = 2^(x₁)·3^(x₂) on {0, 1}², b = (0, 0) and i = (1, 1): u(i ▹_1 b)·u(i ▹_2 b) = u(1, 0)·u(0, 1) = 2·3 = 6 = u(i).
- *t nonempty is needed over a field.* Over P = ∅ on a one-point I, the constant 2 is a Freiman homomorphism of order two but not a product over the empty set of positions, which is 1.
- *Equality indicator.* For f the identity of the product decomposition on {0, 1}² and g the constant map to (0, 0), [f(i) = g(i)] is the indicator of {(0, 0)}, a combinatorial rectangle (1.4).

### 1.4 Combinatorial rectangles and rectangular hulls

Let F be a Cartesian decomposition over P on I.

- (a) A subset S ⊆ I is a combinatorial rectangle if i ▹_t j ∈ S for all t ⊆ P and i, j ∈ S. I and the singletons are combinatorial rectangles, and so are the intersection of two, and the preimage and the image of one under a homomorphism. For a map f of positions, a combinatorial rectangle for F is one for f_*F. The indicator of a combinatorial rectangle, with values 1 and 0 in a commutative monoid with zero, is a Freiman homomorphism of order two. The restriction F|S of F to a combinatorial rectangle S is the Cartesian decomposition on S with the relations of F, and the inclusion S → I is a homomorphism.
- (b) The rectangular hull of S ⊆ I is ∅ if S = ∅, and otherwise the set of tuples i such that for every p some j ∈ S agrees with i at p, that is, the tuples with letter in c_p(S) at every p. Then S ⊆ hull(S), hull(S) is a combinatorial rectangle contained in every combinatorial rectangle containing S, and hull(S) is finite when S is. *Comparison.* By minimality a nonempty combinatorial rectangle S is the set of i ∈ I with letter in c_p(S) at every p, so the nonempty combinatorial rectangles are exactly the nonempty boxes of ArithmeticTensorProductFormula §3.2. For the product decomposition on ∏_(p∈P) X_p over a finite P, each coordinate at its position, a nonempty combinatorial rectangle is the box `Set.pi` of its projections, and the hull of a nonempty T is the least such box containing T (Mathlib `Set.subset_pi_eval_image`, `Set.eval_image_pi_subset`).

Route. (a) For a homomorphism f, f(i ▹_t j) = f(i) ▹_t f(j) (1.1(c)); for f_*F the splice along a set u of new positions is the splice of F along f⁻¹(u) (1.2(f)); the indicator by the band law of 1.1(a), as in 1.3(c). (b) i ▹_t j agrees at each p with i or with j, so the hull is a rectangle. Minimality: for a rectangle T ⊇ S and i ∈ hull(S), 1.1(d) applied in F|T gives b ∈ T with b ∼_p i for every p, so i = b by (F1). Finiteness: with t the finite set where elements of S disagree and w_i(p) ∈ S agreeing with i at p, the map i ↦ (w_i(p))_(p∈t) ∈ S^t is injective on hull(S).

OAI26lib: H/Layout.lean (Rect, rect_univ, rect_singleton, Rect.inter, Rect.preimage, Rect.image, Rect.map, Rect.sep, sub, morph_sub, hull, subset_hull, rect_hull, Rect.hull_subset, finite_hull).

*Needs:* 1.1, 1.2, 1.3; Mathlib `Set.pi`, `Set.subset_pi_eval_image`, `Set.eval_image_pi_subset`; and, for the comparison only, ArithmeticTensorProductFormula §3.2.

*Status:* definitions; T1.

**Checks.**

- *Hull of a diagonal.* In {0, 1}² with coordinates at positions 1 and 2, hull({(0, 0), (1, 1)}) = {0, 1}², while {(0, 1), (1, 0)} is not a combinatorial rectangle: its splice (0, 1) ▹_1 (1, 0) = (0, 0) is missing.
- *The empty set.* ∅ is a combinatorial rectangle with hull ∅. Over P = ∅ on a one-point I it is not a box of ArithmeticTensorProductFormula §3.2, whose condition then forces the point into every box; this is why the comparison is stated for nonempty sets.

### Examples

Legs and their products; the product decomposition on {0, 1}²; the restricted product of copies of {0, 1} over ℕ; relocations merging positions; the scores x₁ + x₂ and the non-score x₁·x₂; the hull of a diagonal.

### Dependencies

1.1 uses Mathlib's quotients, relational structures and `RestrictedProduct`, Tau Ceti `TauCeti.CoordTensor`, and, for its comparisons, SpectralPointsOfPlacedTensors §§1.1 and 1.3, ArithmeticTensorProductFormula §2.2 and ArithmeticTensorProductFormulaPartII §3.1. 1.2 uses 1.1, Mathlib's setoids and Galois connections, and SpectralPointsOfPlacedTensors §§1.1 and 1.3, ArithmeticTensorProductFormula §§2.2 and 3.1 and ArithmeticTensorProductFormulaPartII §3.1. 1.3 uses 1.1, 1.2, Mathlib `IsMulFreimanHom`, Tau Ceti `TauCeti.CoordTensor.HasDecomposition` and `TauCeti.CoordTensor.flatRank`, BilinearComplexityAndBorderRank §2.5 and ArithmeticTensorProductFormula §3.2. 1.4 uses 1.1–1.3, Mathlib `Set.pi` and ArithmeticTensorProductFormula §3.2.

## Layer 2: Scored layouts and their interpolation

### 2.5 Scored layouts

A scored layout L over P on I is a Cartesian decomposition dec(L) over P on I together with a score σ_L : I → ℝ that is an additive Freiman homomorphism of order two for it. By 1.3(e), on a finite support the score is a constant plus functions of single coordinates. For scored layouts L on I and M on J the constructions are these:

- the constant scored layout F[c] of a Cartesian decomposition F, with score c (c = 0 when it is not named), and the trivial scored layout of score c on a type with at most one element;
- the leg leg(p, w), with Cartesian decomposition leg(p, I) and score w : I → ℝ;
- the product L × M, with dec(L) × dec(M) and score (i, j) ↦ σ_L(i) + σ_M(j);
- the relocation f_*L along f : P → Q, with f_*dec(L) and score σ_L;
- the scaling t·L for t ∈ ℝ, with score t·σ_L, and the shift L + c, with score σ_L + c;
- the pullback of L along a homomorphism f from a Cartesian decomposition G on J to dec(L): the scored layout with G and score σ_L ∘ f; in particular the restriction L|S to a combinatorial rectangle S;
- for a finite type A, ∏_a L_a with ∏_a dec(L_a) and score x ↦ Σ_a σ_(L_a)(x_a), and legs(p, w) = ∏_a leg(p_a, w_a) for p : A → P and w_a : ι_a → ℝ.

These scores are additive Freiman homomorphisms of order two. Moreover id_*L = L, g_*(f_*L) = (g ∘ f)_*L, f_*(L × M) = f_*L × f_*M, f_*leg(p, w) = leg(f(p), w) and f_*∏_a L_a = ∏_a f_*L_a.

Route. For the scaling multiply the additive identity by t; for the other scores use 1.3(b). On an empty I the score is the empty function. The identities hold for the decompositions by 1.2(f), and the scores are equal.

OAI26lib: H/Layout.lean (Layout, Format.layout, tiny, leg, prod, map, scale, shift, pull, sub, pi, legs, map_id, map_map, map_prod, map_leg, map_pi).

*Needs:* 1.1–1.4.

*Status:* definitions; T1.

**Checks.**

- *Scores of legs.* On {0, 1}² as the product of leg(1, w₁) and leg(2, w₂) with w₁(x) = w₂(x) = x, the score is x₁ + x₂; scaling by 3 gives 3x₁ + 3x₂, and relocating both positions to one position c keeps the score and gives the leg at c with alphabet {0, 1}².
- *Not every function is a score.* x₁·x₂ on the same decomposition is no score (1.3, Checks).

### 2.6 Interpolation of scored layouts

Let d : P × P → ℝ and t ∈ ℝ (in the uses 0 ≤ t ≤ 1).

- (a) *Definitions.* z is a t-intermediate point of (x, y) if d(x, z) = t·d(x, y) and d(y, z) = (1 − t)·d(x, y). R_t(P) ⊆ P³ is the set of (x, y, z) with z a t-intermediate point of (x, y), and x, y, z also denote its three projections. From here d is a pseudometric; then x is a t-intermediate point of (x, x). For scored layouts L, M, N over P on one type I, Int_t(L, M, N) (N interpolates L and M at t) means: (i) some Cartesian decomposition H over R_t(P) on I has dec(L) = x_*H, dec(M) = y_*H and dec(N) = z_*H, with σ_L, σ_M and σ_N additive Freiman homomorphisms of order two for H; and (ii) σ_N = (1 − t)·σ_L + t·σ_M.
- (b) Let L, M, N be scored layouts over a type Q on I with one common Cartesian decomposition and σ_N = (1 − t)·σ_L + t·σ_M, and let x, y, z : Q → P with z(q) a t-intermediate point of (x(q), y(q)) for every q ∈ Q. Then Int_t(x_*L, y_*M, z_*N).
- (c) Int_t(L, L, L) for every scored layout L. If z is a t-intermediate point of (x, y) and c = (1 − t)·a + t·b for a, b, c : I → ℝ, then Int_t(leg(x, a), leg(y, b), leg(z, c)).
- (d) Int_t(L, M, N) and Int_t(L′, M′, N′) give Int_t(L × L′, M × M′, N × N′). If Int_t(L_a, M_a, N_a) for all a in a finite type A, then Int_t(∏_a L_a, ∏_a M_a, ∏_a N_a).

Route. (b) Take H = f_*dec(L) for f = (x, y, z) : Q → R_t(P), and use 1.2(f) and 1.3(b). (c) (b) with Q = P and the identities; for legs, (b) with a one-point Q and 2.5. (d) H × H′ and ∏_a H_a, with 1.2(f) and 1.3(b); (ii) is linear.

OAI26lib: H/Layout.lean (Step, Step.refl, Ride, Interp, interp_map, Interp.refl, Interp.leg, Interp.prod, Interp.pi).

*Needs:* 1.2, 1.3, 2.5.

*Status:* definitions; T1.

**Checks.**

- *Euclidean points.* In ℝⁿ with the Euclidean distance and 0 ≤ t ≤ 1, (1 − t)x + t·y is a t-intermediate point of (x, y); for x = 0, y = 2 on ℝ and t = 1/4 it is 1/2, with d(0, 1/2) = 1/4·2 and d(2, 1/2) = 3/4·2.
- *Intermediate points need not be unique.* In ℝ² with the distance of the maximum norm, (1, 0) and (1, 1) are both 1/2-intermediate points of ((0, 0), (2, 0)).
- *Parameters outside [0, 1].* For t > 1, d(y, z) = (1 − t)·d(x, y) ≥ 0 forces d(x, y) = 0, so R_t(P) consists of triples at mutual distance 0.
- *Interpolated scores.* By (c), Int_(1/2)(leg(x, a), leg(y, b), leg(z, (a + b)/2)) for the midpoint z of x and y in ℝ.

### Examples

Legs at the endpoints and midpoint of a segment; products of interpolating triples; relocation of one scored layout along three maps to a segment.

### Dependencies

2.5 uses 1.1–1.4. 2.6 uses 1.2, 1.3 and 2.5.

## Layer 3: Label factors

### 3.7 Presentations, matchings and label factors

Let K be a type with a zero element.

- (a) A presentation over (P, K, Λ) is a triple (I, L, a): a type I, a scored layout L over P on I, and entries a : Λ × I → K, one array on dec(L) for each label. Its support is the set of tuples i with a(l, i) ≠ 0 for some l.
- (b) A matching (I, L, a) → (J, M, b) is a relation r ⊆ I × J such that (M1) each tuple of either support is related to one of the other; (M2) r(i, j) and r(i′, j′) give, for every p, i ∼_p i′ exactly when j ∼_p j′; (M3) r(i, j) gives σ_L(i) = σ_M(j); (M4) r(i, j) gives a(l, i) = b(l, j) for every l. *Deduction.* r is the graph of a partial isomorphism (Mathlib `FirstOrder.Language.PartialEquiv`), with domain and range containing the supports, for the language with one binary relation for each position and one unary relation for each value of the score and of each array.
- (c) Having a matching is an equivalence relation on presentations; a label factor over (P, K, Λ) is a class [L, a], and [L, a] = [M, b] exactly when a matching exists. Invariant functions descend to label factors, and each class has a chosen representative (Lean's `Quotient.lift`, Mathlib `Quotient.out`, `Quotient.out_eq`). Equal scored layouts with pointwise equal entries give equal classes. Using only the zero of K, a matching survives precomposing both arrays in the labels, relocating both scored layouts, scaling both scores, and mapping both arrays by one map preserving zero.
- (d) A bijection e : I → J with i ∼_p j exactly when e(i) ∼_p e(j), σ_L = σ_M ∘ e and a(l, i) = b(l, e(i)) gives [L, a] = [M, b]. *Deduction.* For K a commutative monoid with zero (its product is not used, so the statement holds for every K with a zero), a combinatorial rectangle S of dec(L) containing the support gives [L|S, a|S] = [L, a]; for instance the rectangular hull of the support. *Deduction.* All presentations with all entries 0 give one label factor.

Route. (b) (M2) at i = i′ gives j ∼_p j′ for every p, so j = j′ by (F1); symmetrically in the other factor. (c) The identity, the converse and the composite of matchings are matchings, the composite keeping supports by (M4); the operations keep the same relation. (d) The graph of e, and the graph of the inclusion S → I, are matchings; the empty relation matches two all-zero presentations.

OAI26lib: H/Factor.lean (Match, Match.refl, Match.symm, Match.trans, Match.pull, Match.mapCoeff, Match.map, Match.scale, RawFactor, Factor, of, of_eq, of_congr, of_equiv, induction, lift, repr, of_repr, of_sub).

*Needs:* 1.1, 1.4, 2.5; Mathlib `FirstOrder.Language.PartialEquiv`, `Quotient.out`, `Quotient.out_eq`.

*Status:* definitions; T1.

**Checks.**

- *Padding is ignored.* The leg leg(p, 0) on {0, 1} with entries a(l, 0) = 1 and a(l, 1) = 0 for every label gives the same label factor as the trivial scored layout of score 0 on a one-point type with entry 1: the supports are single tuples, matched with equal score and entries. A plausible wrong quotient, by isomorphisms of the whole tuple types, would separate them (two tuples against one).
- *Scores count.* If Λ is nonempty and 1 ≠ 0 in K, the trivial scored layouts of scores 0 and 1 on a one-point type with entry 1 give different label factors: a matching would relate their single support tuples and (M3) fails. A quotient forgetting (M3) would identify them.
- *Degenerate.* For Λ empty, or for K with a single element, every support is empty and all label factors over (P, K, Λ) are equal.

### 3.8 The monoid of label factors and its operations

From here K is a commutative monoid with zero.

- (a) Let 1 be the class of the trivial scored layout of score 0 on a one-point type with all entries 1, and [L, a]·[M, b] = [L × M, (l, (i, j)) ↦ a(l, i)·b(l, j)]. The product is well defined, and the label factors over (P, K, Λ) form a commutative monoid. For a finite type A, ∏_(u∈A) [L_u, a_u] = [∏_u L_u, (l, x) ↦ ∏_u a_u(l, x_u)].
- (b) Each of the following operations is well defined and a monoid homomorphism: the label pullback f^* along f : Γ → Λ, [L, a] ↦ [L, (l, i) ↦ a(f(l), i)], from (P, K, Λ) to (P, K, Γ); the relocation g_* along g : P → Q, [L, a] ↦ [g_*L, a]; the scaling sc_t for t ∈ ℝ, [L, a] ↦ [t·L, a]; and the change of coefficients h_* along a homomorphism h : K → R of commutative monoids with zero, [L, a] ↦ [L, h ∘ a]. Moreover id^* = id and e^* ∘ f^* = (f ∘ e)^* for e : Δ → Γ; id_* = id and k_* ∘ g_* = (k ∘ g)_* for k : Q → Q′; sc_1 = id and sc_x ∘ sc_y = sc_(x·y); and operations of different kinds commute.
- (c) *Scalar prices.* For c ∈ ℝ, cash(c) is the class of the trivial scored layout of score c on a one-point type with entry 1. Then cash(0) = 1 and cash(a + b) = cash(a)·cash(b); f^*, g_* and h_* send cash(c) to cash(c); sc_t cash(c) = cash(t·c); and [L, a]·cash(c) = [L + c, a].

Route. Well defined: products of matchings are matchings componentwise, a nonzero product has nonzero factors, and h(0) = 0. The monoid laws, the finite product (by induction on the size of A, splitting ∏_u I_u as I_x × ∏_(u≠x) I_u) and (c) follow from 3.7(d) applied to the swap, to dropping a one-point factor and to reassociation. Multiplicativity of the operations follows from 2.5 and from h being multiplicative; the other laws are checked on representatives, with h(1) = 1.

OAI26lib: H/Factor.lean (Match.prod, one_def, of_mul, prod_of, pull, map, scale, mapCoeff, pull_of, map_of, scale_of, mapCoeff_of, pull_id, map_id, scale_one, pull_pull, map_map, scale_scale, pull_map, pull_scale, scale_map, mapCoeff_pull, mapCoeff_map, mapCoeff_scale, cash, cash_zero, cash_add, pull_cash, map_cash, scale_cash, mapCoeff_cash, of_mul_cash).

*Needs:* 2.5, 3.7.

*Status:* definitions; T1.

**Checks.**

- *Scalar prices multiply.* cash(1)·cash(2) is the class of the trivial scored layout on a product of two one-point types with score 1 + 2 and entry 1·1, which is cash(3).
- *cash is injective when it can be.* For Λ nonempty and 1 ≠ 0 in K, cash(a) = cash(b) forces a = b, by the second Check of 3.7.

### 3.9 Records and zero-error recoverability

- (a) *Records.* For p ∈ P, a type I and f : Λ → I, the record of f at p is rec_p(f) = [leg(p, 0), (l, i) ↦ [f(l) = i]], the leg on I of score 0. For a map g : Γ → Λ of labels, g^*rec_p(f) = rec_p(f ∘ g); for a map g : P → Q of positions, g_*rec_p(f) = rec_(g(p))(f); and sc_t rec_p(f) = rec_p(f) and h_*rec_p(f) = rec_p(f).
- (b) *Confusability and recovery.* Labels l and m are confusable at p for A = [L, a] if some tuples i, j have a(l, i) ≠ 0, a(m, j) ≠ 0 and i ∼_p j; equivalently (l, m) lies in the composite (Mathlib `Relation.Comp`) of R with its converse, where R links l to each letter c_p(i) with a(l, i) ≠ 0. This does not depend on the presentation. For f : Λ → D, D any sort (a small type when its record is formed), f is zero-error recoverable at p from A if f(l) = f(m) whenever l and m are confusable at p. Then, on the pairs (l, i) with a(l, i) ≠ 0, the value f(l) factors through the letter c_p(i) (Mathlib `Function.FactorsThrough`): the p-coordinate of a support tuple fixes f on the labels with a nonzero entry there.
- (c) f is zero-error recoverable at p from rec_p(f). If f is so from A, then also from A·B for every B, hence from every multiple of A, and from sc_t A and h_*A; moreover f ∘ g is so from g^*A at p, and f from g_*A at g(p).
- (d) *Absorption.* If g : Λ → I is zero-error recoverable at p from A, then A·rec_p(g) = A. Hence rec_p(f) divides A exactly when f is zero-error recoverable at p from A.
- (e) rec_p(f) = 1 if f is constant. If f : Λ → I and g : Λ → J satisfy f(l) = f(m) exactly when g(l) = g(m), for all l, m, then rec_p(f) = rec_p(g).
- (f) *Comparison with configurations.* Let 1 ≠ 0 in K. Sending a record of PressureLawsAndTaggedPacketsPartII §1.2 at a site p with relation E on the labels to rec_p of the quotient map of E, and sums of configurations to products, is a homomorphism of commutative monoids from the configurations without sensors to the label factors whose positions are the sites. A configuration x holds f at p in the sense of PressureLawsAndTaggedPacketsPartII §1.2 exactly when f is zero-error recoverable at p from the image of x: in the image, two labels are confusable at p exactly when every record of x sited at p relates them.

Route. (b) Matchings carry the witnesses both ways by (M1) and (M4). (c) The entries of a record vanish except at i = f(l), whose letter at p is i itself; a nonzero entry of A·B has a nonzero A-factor, and equal letters at p of pairs give equal letters of their A-components; g maps labels confusable for g^*A to labels confusable for A; sc_t keeps entries and letters, and h(x) ≠ 0 gives x ≠ 0; equal letters of g_*A at g(p) are equal letters of A at p. (d) The support tuples of A·rec_p(g) are the pairs (j, g(l)) with a(l, j) ≠ 0. By recoverability (j, g(l)) ↦ j is a bijection onto the support of A that keeps entries and keeps and reflects equal letters at every position, so a matching, (M3) holding because the record has score 0; the converse is (c). (e) A constant f is recoverable from 1; apply (d). Functions with the same identified pairs are each recoverable from the record of the other by (c), so (d) and commutativity give rec_p(f) = rec_p(f)·rec_p(g) = rec_p(g). (f) The product of records is computed by 3.8(a); at p the legs sited elsewhere agree everywhere.

OAI26lib: H/Factor.lean (record, record_def, pull_record, map_record, scale_record, mapCoeff_record, Blur, Holds, blur_of, holds_of, holds_record, Holds.mul, Holds.dvd, Holds.pull, Holds.map, Holds.scale, Holds.mapCoeff, Holds.mul_record, record_dvd_iff, record_const, record_congr).

*Needs:* 3.7, 3.8; Mathlib `Relation.Comp`, `Function.FactorsThrough`; and, for the comparison (f) only, PressureLawsAndTaggedPacketsPartII §1.2.

*Status:* definitions; T1.

**Checks.**

- *Recovery is local to the position.* For the identity f of Λ, rec_p(f) makes two labels confusable at p only when they are equal, so every function of the labels is recoverable at p from it; at a position q ≠ p all labels are confusable, so only the constant functions are recoverable at q, as in the Checks of PressureLawsAndTaggedPacketsPartII §1.2.
- *Records at one position multiply to the record of the pair.* For Λ = {1, 2, 3, 4}, f(l) = l mod 2 and g(l) = ⌊(l − 1)/2⌋, rec_p(f)·rec_p(g) = rec_p((f, g)), because the product of two legs at p is the leg at p on the product type (1.2(c)) and the entries multiply to [(f, g)(l) = (i, j)]; and rec_p((f, g)) = rec_p(id) by (e), since (f, g) is injective.
- *The monoid is not cancellative.* For Λ = {l, m}, 1 ≠ 0 in K and R = rec_p(id), R·R = R = R·1 by (d), but R ≠ 1: a matching between the two-tuple support of R and the one-tuple support of 1 would be a bijection of supports by 3.7(b).
- *The record has score 0.* A record built on leg(p, w) with w ≠ 0 would not be fixed by sc_t; with score 0, sc_t rec_p(f) = rec_p(f) for every t.

### 3.10 The support of a factor

- (a) For A = [L, a], supp A is the set of positions at which some two tuples of the support of a do not agree; it does not depend on the presentation. A is on s ⊆ P if supp A ⊆ s. If dec(L) is on s, then [L, a] is on s.
- (b) If A is on s, then A = [L, a] for a scored layout L with dec(L) on s; for the label factor with all entries 0 (3.7(d)) the L constructed has an empty type of tuples.
- (c) 1 and cash(c) are on every set, and rec_p(f) is on every s ∋ p. If A and B are on s, so is A·B. If A is on s, so are f^*A, sc_t A and h_*A; if moreover g(s) ⊆ u for g : P → Q, then g_*A is on u.
- (d) If A is on s and f, g : P → Q agree on s, then f_*A = g_*A.

Route. (a) Transport both nonzero witnesses in either direction by (M1) and (M4); disagreement is kept by (M2). If dec(L) is on s and p ∉ s, any two tuples of L agree at p, so p ∉ supp [L, a]. (b) Crop a presentation to the rectangular hull S of its support (3.7(d), 1.4(b)). For p ∉ s and i, j ∈ S there are i₀, j₀ in the support with i ∼_p i₀ and j ∼_p j₀, and i₀ ∼_p j₀ because p ∉ s ⊇ supp A; hence i ∼_p j. (c) By (b), the last claim of (a) and 1.2(c), (f). (d) By (b): f_*dec(L) and g_*dec(L) have the same relations, since the positions outside s impose no condition and f = g on s.

OAI26lib: H/Factor.lean (support, On, on_support, On.mono, on_of, On.of, of_sub, On.exists_of, on_cash, on_one, on_record, On.mul, On.pull, On.mapCoeff, On.scale, On.map, On.map_eq).

*Needs:* 1.2, 1.4, 3.7, 3.8, 3.9.

*Status:* definitions; T1.

**Checks.**

- *Support of a record.* supp rec_p(f) is {p} when f takes at least two values and ∅ when f is constant, in agreement with rec_p(f) = 1 for constant f (3.9(e)).
- *Relocation sees only the support.* For p ≠ p′ and maps f, g agreeing at p, f_*rec_p(h) = rec_(f(p))(h) = g_*rec_p(h), as (d) says for s = {p}.

### 3.11 Interpolation of factors

Let P carry a pseudometric and t ∈ ℝ.

- (a) For label factors A, B, C over (P, K, Λ), Int_t(A, B, C) means that there are a type I, scored layouts L, M, N over P on I with Int_t(L, M, N) (2.6) and entries a with A = [L, a], B = [M, a] and C = [N, a].
- (b) Int_t(A, A, A). If Int_t(A, B, C) and Int_t(A′, B′, C′), then Int_t(A·A′, B·B′, C·C′), and likewise for products over a finite subset of any index type; also Int_t(f^*A, f^*B, f^*C) and Int_t(h_*A, h_*B, h_*C).
- (c) If z = (1 − t)·x + t·y for reals x, y, z, then Int_t(cash(x), cash(y), cash(z)). If z is a t-intermediate point of (x, y) in P, then Int_t(rec_x(f), rec_y(f), rec_z(f)).
- (d) *Moving a factor.* Let S be a label factor over (Q, K, Λ), let f, g, v : Q → P be such that v(q) is a t-intermediate point of (f(q), g(q)) for every q ∈ Q, and let x, y be reals and z = (1 − t)·x + t·y. Then Int_t(sc_x f_*S, sc_y g_*S, sc_z v_*S); for x = y = z = 1 this is Int_t(f_*S, g_*S, v_*S).

Route. On presentations: (b) by 2.6(c), (d), the finite product by induction; (c) by the trivial Cartesian decomposition over R_t(P) on a one-point type, and by 2.6(c) with a = b = c = 0; (d) by 2.6(b) for the scored layouts x·L, y·L and z·L of a presentation [L, a] of S, whose scores satisfy z·σ_L = (1 − t)·x·σ_L + t·y·σ_L.

OAI26lib: H/Factor.lean (Interp, Interp.of, Interp.refl, Interp.mul, Interp.product, Interp.pull, Interp.mapCoeff, Interp.cash, Interp.map_scale, Interp.map, Interp.record).

*Needs:* 2.6, 3.8, 3.9.

*Status:* definitions; T1.

**Checks.**

- *Endpoints.* At t = 0 in a metric space the 0-intermediate point of (x, y) is x, and (c) reads Int_0(cash(x), cash(y), cash(x)) and Int_0(rec_x(f), rec_y(f), rec_x(f)).
- *Moving a record.* With Q = {q}, S = rec_q(f), f(q) = 0, g(q) = 2, v(q) = 1 in ℝ, t = 1/2 and x = y = z = 1, (d) gives Int_(1/2)(rec_0(f), rec_2(f), rec_1(f)), which is (c).

### Examples

The records of a separating family of functions at finitely many points and their product (4.16); cash(c) and its powers; cropping a presentation to the hull of its support.

### Dependencies

3.7 uses 1.1, 1.4, 2.5 and Mathlib's quotients and partial isomorphisms. 3.8 uses 2.5 and 3.7. 3.9 uses 3.7, 3.8, Mathlib `Relation.Comp` and `Function.FactorsThrough`, and PressureLawsAndTaggedPacketsPartII §1.2 for its comparison. 3.10 uses 1.2, 1.4 and 3.7–3.9. 3.11 uses 2.6, 3.8 and 3.9.

## Layer 4: Local data

### 4.12 The temperature ultrafilter

The collection calls a positive integer t an inverse temperature.

- (a) *General fact (images of ultrafilters along maps tending to the tails).* Let A and B be preorders, f : A → B a map tending to the tails of B along the tails of A (Mathlib `Filter.Tendsto` for the filters `Filter.atTop`), and 𝔴 an ultrafilter on A finer than the tails of A. Then the image ultrafilter (Mathlib `Ultrafilter.map`) contains every tail {b′ : b′ ≥ b} of B (Mathlib `Filter.Tendsto.mono_left`, `Ultrafilter.coe_map`).
- (b) *Definition.* The temperature ultrafilter 𝔲 is the image of 𝔳 = `Ultrafilter.of` of the tails of ℕ (Mathlib `Ultrafilter.of`, `Ultrafilter.of_le`) under n ↦ n!, an ultrafilter on the positive integers. More generally, for every ultrafilter 𝔴 on ℕ finer than the tails, the image of 𝔴 under n ↦ n! has the properties (c) and (d); 𝔲 is the case 𝔴 = 𝔳.
- (c) Every integer n ≥ 1 divides t for 𝔲-most t.
- (d) For every N, t ≥ N for 𝔲-most t; t → ∞ along 𝔲 in ℕ and in ℝ; and 𝔲 is not principal.

Route. For the positive integers ordered by divisibility the tails are the sets of multiples, and the multiples of n contain m! for every m ≥ n (Mathlib `Nat.dvd_factorial`), so n ↦ n! tends to the tails for divisibility along the tails of ℕ; (a) gives (c). For (d), the set {t ≥ N} contains the multiples of N + 1, a set of 𝔲 by (c); for the limit in ℝ compose with the cast ℕ → ℝ (Mathlib `tendsto_natCast_atTop_atTop`). No positive integer t lies in every set of multiples (2t does not divide t), so 𝔲 is not principal.

OAI26lib: H/Mean.lean (Temp, uTemp, uTemp_dvd, uTemp_nat, uTemp_real).

*Needs:* Mathlib `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.map`, `Ultrafilter.coe_map`, `Filter.Tendsto`, `Filter.Tendsto.mono_left`, `Filter.atTop`, `Nat.dvd_factorial`, `tendsto_natCast_atTop_atTop`.

*Status:* definition; T1. The General fact of (a) is a general statement.

**Checks.**

- *Fineness is needed.* The principal ultrafilter at 3 has image the principal ultrafilter at 3! = 6, which contains the multiples of 1, 2, 3 and 6 but not the multiples of 4.
- *The factorial is needed.* n ↦ 2n + 1 tends to infinity for the usual order, but the image of any ultrafilter on ℕ contains the odd numbers and so not the multiples of 2: it does not tend to the tails for divisibility.
- 4 divides t for 𝔲-most t, since 4 divides m! for every m ≥ 4.

### 4.13 Constrained means

A mean on a set Ω is a mean of PressureLawsAndTaggedPacketsPartII §1.4: a linear map from all real functions on Ω to ℝ with value 1 at the constant 1 that is monotone between bounded functions. Its restriction to the bounded functions is a mean of ArithmeticTensorPricesPartII §4.1, and every such functional extends linearly to all functions (Mathlib `LinearMap.exists_extend`); two means with the same restriction agree on bounded functions, and only bounded inputs are meaningful. On a discrete space the restrictions are the nonnegative finitely additive contents of mass one on all subsets (Tau Ceti `PositiveLinearMap.addContentEquiv`, `PositiveLinearMap.addContentEquiv_symm_apply_one`), push-forward along p : Ω → Ω′, h ↦ m(h ∘ p), corresponds to pushing contents forward (Tau Ceti `PositiveLinearMap.addContentEquiv_symm_mapNonneg`), and |m(f)| ≤ sup |f| for bounded f (Tau Ceti `PositiveLinearMap.abs_apply_le_mul_norm` at the unit 1). Means are monotone and lie between constant bounds, evaluation at a point is a mean, and Ω is nonempty when it has a mean (PressureLawsAndTaggedPacketsPartII §1.4).

Let f_i : Ω → ℝ be bounded and c_i real, over any index set. A combination is a finite sum g = Σ_k p_k·(f_(i_k) − c_(i_k)) with real p_k, repetitions and the empty sum allowed.

- (a) If every real upper bound of every combination with all p_k ≥ 0 is nonnegative, then some mean m has m(f_i) ≥ c_i for all i.
- (b) If every real upper bound of every combination is nonnegative, then some mean m has m(f_i) = c_i for all i.
- (c) *Cone form.* Let C be a set of real functions on Ω, possibly unbounded, containing 0 and closed under addition and under multiplication by nonnegative reals, such that every real upper bound of every member is nonnegative. Then some mean m has m(h) ≥ 0 for every bounded h dominating a member of C.

Route. (c) The functions dominating a member of C contain 0, are closed under addition, and every upper bound of such a function bounds a member of C, so it is nonnegative; PressureLawsAndTaggedPacketsPartII §1.4(a) gives a mean nonnegative on their bounded members. (a) The nonnegative combinations form such a C, and f_i − c_i dominates itself, so m(f_i) − c_i ≥ 0. (b) Apply (a) to the family (r·f_i, r·c_i) over all real r and take r = ±1. The empty combination shows in each case that Ω is nonempty. Conversely, either conclusion (with p_k ≥ 0 for (a)) gives 0 ≤ m(g) ≤ x for each upper bound x of a combination g. The collection proves (c) directly by M. Riesz extension (Mathlib `riesz_extension`) of c ↦ c on the cone of bounded dominators, followed by a linear extension; ArithmeticTensorPricesPartII §4.1 is the minimax lemma behind PressureLawsAndTaggedPacketsPartII §1.4(a).

OAI26lib: H/Mean.lean (Dom, bounded, Mean, Mean.mono, Mean.const, Mean.le, Mean.ge, Mean.abs_le_of, Mean.nonempty, Mean.map, Mean.eval, cone_extend, exists_ge, exists_eq).

*Needs:* PressureLawsAndTaggedPacketsPartII §1.4; ArithmeticTensorPricesPartII §4.1; Mathlib `LinearMap.exists_extend`, `riesz_extension`; Tau Ceti `PositiveLinearMap.addContentEquiv`, `PositiveLinearMap.addContentEquiv_symm_apply_one`, `PositiveLinearMap.addContentEquiv_symm_mapNonneg`, `PositiveLinearMap.abs_apply_le_mul_norm`.

*Status:* deductions; T1.

**Checks.**

- *Two points.* On Ω = {1, 2} with f the indicator of {1} and c = 1/2, the combinations p·(f − 1/2) take the values p/2 and −p/2, whose upper bounds are at least |p|/2 ≥ 0; (b) gives a mean with m(f) = 1/2, for instance the average of the two point masses.
- *(a) does not give (b).* On Ω = {1} with f = 1 and c = 0, every nonnegative combination p·f has only nonnegative upper bounds, so (a) gives m(f) ≥ 0, indeed m(f) = 1; the combination −f has the upper bound −1 < 0, and no mean has m(f) = 0.
- *Infeasible constraints.* On Ω = {1, 2} with f the indicator of {1} and c = 2, the combination f − 2 has the upper bound −1 < 0, and indeed m(f) ≤ sup f = 1 < 2 for every mean.
- *No constraints.* With the empty index set, both hypotheses say that Ω is nonempty, and then every mean qualifies.

### 4.14 The enlarged p-adic field

Let p be a prime.

- (a) *Definition.* An enlargement of ℚ_p is a field K⁺ with a norm making it a complete, nontrivially normed, ultrametric, algebraically closed normed ℚ_p-algebra such that (E1) every real r ≥ 0 is the norm of an element; (E2) K⁺ is centre-nested complete (MetricUltraproductsOfNormedRings §5.4, with nonnegative radii): every sequence of closed balls each containing the centres of the later ones has a common point; (E3) there are an ultrafilter 𝔴 on ℕ and maps ρ_n : K⁺ → K⁺, n ∈ ℕ, with values algebraic over ℚ, such that ρ_n(x) = x for all n when x is algebraic over ℚ; for all x, y, ρ_n(x + y) = ρ_n(x) + ρ_n(y) and ρ_n(x·y) = ρ_n(x)·ρ_n(y) for 𝔴-most n; and ‖ρ_n(x)‖ → ‖x‖ along 𝔴 for every x. In an ultrametric space (E2) is equivalent to spherical completeness (MetricUltraproductsOfNormedRings §5.4; Tau Ceti `TauCeti.SphericallyCompleteSpace`, `TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max`).
- (b) *Existence.* For every prime p there is an enlargement of ℚ_p. The collection fixes one by choice, written ℂ_p⁺ here; the parts of the family that use it call it C_p, the completed algebraic closure of ℚ_p, although by (E1) its norms fill [0, ∞). *Deduction.* Let K⁺ be any enlargement. The nonzero norms of elements of K⁺ algebraic over ℚ_p are the rational powers of p; these elements form an algebraic closure of ℚ_p, on which the norm of K⁺ is the unique multiplicative norm extending that of ℚ_p (Mathlib `MulAlgebraNorm.unique`); and Mathlib's `PadicComplex` ℂ_[p] embeds isometrically, as a ℚ_p-algebra, into K⁺, onto the closure of those elements, a proper closed subfield by (E1).
- (c) *Completions.* Let F be a number field and v a finite place of F above p, with completion F_v (GlobalFields §0.2), containing F densely and normed so that its norm extends that of ℚ_p. Then F_v is finite over ℚ_p (GlobalFields §0.4), and the norm on F has the valuation ring of v as closed unit ball (GlobalFields §0.2). For every algebraically closed normed field C that is a normed ℚ_p-algebra, in particular every enlargement and Mathlib's ℂ_[p], there is a ℚ_p-algebra homomorphism β_v : F_v → C (Mathlib `IsAlgClosed.lift`), and every such homomorphism satisfies ‖β_v(x)‖ = ‖x‖ (Tau Ceti `AlgHom.isometry`). The collection fixes one for each v with C = ℂ_p⁺; it is an isometry, and its restriction ι_v : F → ℂ_p⁺ is a field embedding with ‖ι_v(x)‖ = ‖x‖_v, the norm of F_v.

Route of (b), T1 given 0.1 and 0.2.

1. Let E be the algebraic closure of ℚ in Mathlib's `PadicAlgCl` p, with the restricted norm, which extends the p-adic norm (Mathlib `PadicAlgCl.norm_extends`). E is algebraically closed (Mathlib `algebraicClosure.isAlgClosure`), ultrametric, algebraic over ℚ, and nontrivially normed: ‖1/p‖ = p > 1 (Mathlib `Padic.norm_p_lt_one`).
2. Let L be the metric ultrapower of E along 𝔳 (4.12). 𝔳 contains every tail, whose intersection is empty, so it is countably incomplete. By MetricUltraproductsOfNormedRings §6.3(a), L is a spherically complete, algebraically closed valued field with value group ℝ_(>0), which with 0 = ‖0‖ is (E1); by MetricUltraproductsOfNormedRings §5.5(a) it is centre-nested complete, which is (E2), and complete (Tau Ceti `TauCeti.SphericallyCompleteSpace.completeSpace`).
3. The diagonal map E → L is an isometric field embedding (MetricUltraproductsOfNormedRings §2.4). Its restriction to ℚ is isometric for the p-adic norm and extends to a ring homomorphism ℚ_p → L (Mathlib `Padic.denseRange_ratCast`, `IsDenseInducing.extendRingHom`), norm-preserving by density; so L is a normed ℚ_p-algebra.
4. (E3) with 𝔴 = 𝔳: 0.2 gives a ring homomorphism s from L to the finite part of the algebraic ultrapower of E, inverse to the quotient on a subfield containing the constants, and 0.1 gives families ρ_n(ξ) ∈ E, constant at constants, additive and multiplicative for 𝔳-most n and with ‖ρ_n(ξ)‖ → ‖ξ‖. Put ρ_n(ξ) in L through the diagonal; its values are algebraic over ℚ because E is. An element of L algebraic over ℚ is algebraic over the image of E, which is algebraically closed, so it lies in that image, where the families are constant.

For the Deduction: a nonzero x algebraic over ℚ_p has ‖x‖^d = ‖c₀‖ for the constant coefficient c₀ of its minimal polynomial of degree d (Tau Ceti `NormedAlgebra.norm_pow_natDegree_minpoly_eq_norm_coeff_zero`), a power of p; every rational power of p is attained by roots of p. The algebraic closure of ℚ_p in K⁺ is an algebraic closure of ℚ_p because K⁺ is algebraically closed; a ℚ_p-isomorphism from `PadicAlgCl` p onto it is isometric (Tau Ceti `AlgHom.isometry`) and extends to the completion ℂ_[p] because K⁺ is complete; completing an ultrametric field adds no nonzero norms, so the image is a closed subfield whose nonzero norms are the rational powers of p, and it is proper by (E1).

Route of (c), T1. F_v is finite over ℚ_p by GlobalFields §0.4, hence algebraic, and Mathlib's `IsAlgClosed.lift` gives β_v. Tau Ceti's `AlgHom.isometry` (ℚ_p complete and ultrametric, F_v algebraic over ℚ_p, C a normed field over ℚ_p) makes every such β_v an isometry; restrict to F for ι_v. On F the norm of F_v is an absolute value of the place v, c^(ord_v x) for x ≠ 0 with a constant 0 < c < 1, so ‖x‖ ≤ 1 exactly when x lies in the valuation ring of v.

The collection's own route to (b), T2, in H/Plus/CPlusImpl.lean, uses an ultrafilter containing every tail, chosen from the tails alone, and runs in six steps. Steps 2 and 3, and (E2) and completeness in step 4, use only that E is an algebraically closed normed field; the ultrametric inequality of step 4 is the only use of the ultrametric property before step 6; (E1) uses besides algebraic closedness only an element of norm greater than 1; step 5 holds for every complete normed field of characteristic 0 whose norm on ℚ is the p-adic one; step 6 uses the choice of E.

1. *Coefficient fields* (section_field). For a valuation subring O of an algebraically closed field M and a subfield B ⊆ O, a subfield S ⊇ B maximal among the subfields in O (Mathlib `zorn_le_nonempty₀`) reduces injectively, is algebraically closed (elements of M algebraic over S are integral over O, hence in O because valuation rings are integrally closed), and meets every residue class: if x ∈ O and x − y is a unit for every y ∈ S, then S(x) ⊆ O, so x ∈ S.
2. *Germs* (algClosed, O, bounded.limit, o_iff). The algebraic ultrapower U of E (Mathlib `Filter.Germ.instField`) is algebraically closed, proved directly by choosing roots coordinatewise; the germs bounded on a member of the ultrafilter form a valuation ring O containing the constants; their norms converge along the ultrafilter, with a positive limit exactly for the units.
3. *The field* (Lift, lift, Lift.norm_emb, Lift.td). Step 1 for U, O and the constants gives S; ‖x‖ = lim ‖f_n‖ for a family f representing x is an absolute value on S extending the norm of E, and every family in E bounded on a member of the ultrafilter is realised by some x ∈ S up to a family tending to 0.
4. *Metric properties* (Lift.ultra, Lift.sphere, Lift.complete, Lift.surj). Ultrametric by passing to limits; (E2) by a diagonal choice of representatives of the centres realised by step 3; completeness from (E2); (E1) from integer powers of roots of an element of norm greater than 1.
5. *ℚ_p-structure* (graph_alg). The closure of the graph of ℚ in ℚ_p × S has isometric first projection with complete dense image; composing its inverse with the second projection gives ℚ_p → S.
6. *Assembly* (model). ρ_n(x) is the n-th term of a chosen representative of x, chosen constant when x is algebraic over ℚ, viewed in S as a constant.

*Comparison.* The ring O of step 2 is the finite part of the algebraic ultrapower of E and its residue field is the metric ultrapower L (MetricUltraproductsOfNormedRings §§3.1 and 3.6); S is a coefficient field of O containing the constants and maps isometrically onto L. Henselian valuation rings of residue characteristic 0 have relatively algebraically closed coefficient fields (QuadraticFormInvariantsPartII §6.1; AxKochenErshov Layer 4 for henselian local rings), and in a henselian convex subring of an ordered field every maximal subfield is one (ValuationsOfOrderedFields §3.3). Step 1 is QuadraticFormInvariantsPartII §6.7 for a valuation ring of an algebraically closed field.

OAI26lib: H/CPlusModel.lean (CPlusModel, norm_eq_of_algHom); H/CPlus.lean (cplus_exists, CPlus.model, CPlus, CPlus.exists_norm_eq, CPlus.sphere, CPlus.base, CPlus.norm_base, CPlus.isometry_base, CPlus.embed, CPlus.norm_embed); H/Plus/CPlusImpl.lean (as above); BSD/FieldBasic.lean (FiniteModel, Places, FPlace.Completion, FPlace.dense, FPlace.norm_le_one_iff).

*Needs:* 0.1, 0.2, 4.12; MetricUltraproductsOfNormedRings §§2.4, 5.4, 5.5 and 6.3; GlobalFields §§0.2 and 0.4; Mathlib `PadicAlgCl`, `PadicAlgCl.norm_extends`, `algebraicClosure.isAlgClosure`, `Padic.norm_p_lt_one`, `Padic.denseRange_ratCast`, `IsDenseInducing.extendRingHom`, `IsAlgClosed.lift`, `PadicComplex`; Mathlib `MulAlgebraNorm.unique`; Tau Ceti `TauCeti.SphericallyCompleteSpace`, `TauCeti.SphericallyCompleteSpace.completeSpace`, `TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max`, `AlgHom.isometry`, `NormedAlgebra.norm_pow_natDegree_minpoly_eq_norm_coeff_zero`; and, for the comparison only, MetricUltraproductsOfNormedRings §§3.1 and 3.6, QuadraticFormInvariantsPartII §6.1, AxKochenErshov Layer 4 and ValuationsOfOrderedFields §3.3.

*Status:* (a) definition; (b) T1 given 0.1 and 0.2, and T2 for the collection's own route; (c) T1.

**Checks.**

- *ℂ_[p] is not an enlargement.* Its nonzero norms are the rational powers of p, by the argument of the Deduction of (b) (algebraic elements have such norms, and completing an ultrametric field adds no nonzero norms), so p^(√2) is not a norm and (E1) fails; along a principal ultrafilter its metric ultrapower is ℂ_[p] itself, so countable incompleteness is needed in step 2 (MetricUltraproductsOfNormedRings §6.3, Checks, used by this Check only).
- *Completions at 5 and at 2.* For F = ℚ(i) and p = 5 there are two places above 5, each with F_v = ℚ_5, and ‖ι_v(2 + i)‖ is 1/5 at the place whose prime contains 2 + i and 1 at the other. For p = 2, F_v = ℚ_2(i) is ramified and ‖ι_v(1 + i)‖ = 2^(−1/2).
- *Norms converge, they are not attained.* By (E1) some x has ‖x‖ = p^(√2). Every ρ_n(x) is algebraic over ℚ, so its norm is 0 or a rational power of p by the Deduction of (b), and ‖ρ_n(x)‖ ≠ ‖x‖ for every n: the last clause of (E3) cannot be strengthened to equality, while at an algebraic x the family is constant and ‖ρ_n(x)‖ = ‖x‖ for every n.

### 4.15 Place weights

Let F be a number field, with its places and the degree-normalised absolute values of the pinned Tau Ceti (`TauCeti.GlobalNumberFields.normAbs`), and for every place v the completion F_v normed as in 4.14(c) at finite places and by the modulus at infinite places, complex ones included.

- (a) n_v is the local degree [F_v : ℚ_p] at a finite place above p and [F_v : ℝ] at an infinite place, and w_v = n_v/[F : ℚ] is the normalised local degree of v; it is positive. This w_v is the weight n_v of ArithmeticTensorPrices §2.1.
- (b) Σ_(v|∞) w_v = 1.
- (c) For f from the infinite places to ℝ, arch(f) = Σ_(v|∞) w_v·f(v) is the w-weighted mean of f (Mathlib `Finset.centerMass` with the weights w_v); it is linear, monotone and continuous, and it fixes the constants.
- (d) *Deduction.* For x ∈ F and every place v, ‖x‖_v^(w_v) = `TauCeti.GlobalNumberFields.normAbs` v x; this is the adapter of the Conventions of ArithmeticTensorPrices, here proved for the norms of the completions.

Route. (a) Dimensions of nonzero spaces are positive. (b) At an infinite place n_v is the multiplicity `NumberField.InfinitePlace.mult` (1 for a real place, 2 for a complex one), because F_v is ℝ for a real place and ℂ for a complex one (Mathlib `NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal`, `NumberField.InfinitePlace.Completion.isometryEquivComplexOfIsComplex`); divide Mathlib's `NumberField.InfinitePlace.sum_mult_eq` by [F : ℚ]. (c) A weighted sum of continuous projections; the constants by (b). (d) At an infinite place this is `TauCeti.GlobalNumberFields.normAbs_inr`. At a finite place v above p, the maximal ideal of the unit ball of 4.14(c) is the prime of v (Tau Ceti `RingHom.mem_padicPrime_iff`), and by Tau Ceti `RingHom.norm_pow_localDegree` the n-th power of the norm on F, n the local degree of Tau Ceti `NumberField.FinitePlace.localDegree`, is the adic absolute value of that prime. Tau Ceti `IsDedekindDomain.HeightOneSpectrum.finrank_adicCompletion` gives [F_v : ℚ_p] = ef, the ramification index times the inertia degree, which is that local degree; then take [F : ℚ]-th roots (Tau Ceti `TauCeti.GlobalNumberFields.normAbs_inl`).

OAI26lib: H/Norms.lean (wf, wi, arch, wf_pos, wi_pos, arch_eq, arch_mono, sum_wi, arch_const, arch_continuous); BSD/FieldWeights.lean (FPlace.localDegree_pos, IPlace.localDegree_pos, IPlace.localDegree_eq_one_iff, IPlace.localDegree_eq_two_iff, IPlace.localDegree_eq_mult); BSD/FieldBasic.lean (FPlace.localDegree, IPlace.localDegree).

*Needs:* 4.14; GlobalFields §0.2; ArithmeticTensorPrices §2.1; Mathlib `Finset.centerMass`, `NumberField.InfinitePlace.mult`, `NumberField.InfinitePlace.sum_mult_eq`, `NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal`, `NumberField.InfinitePlace.Completion.isometryEquivComplexOfIsComplex`; Tau Ceti `TauCeti.GlobalNumberFields.normAbs`, `TauCeti.GlobalNumberFields.normAbs_inl`, `TauCeti.GlobalNumberFields.normAbs_inr`, `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree`, `NumberField.FinitePlace.localDegree`, `IsDedekindDomain.HeightOneSpectrum.finrank_adicCompletion`.

*Status:* definitions and deductions; T1.

**Checks.**

- *ℚ(i).* The complex place has n_v = 2 and w_v = 1, so (b) holds with one term. Above 2 there is one place with n_v = 2 and w_v = 1; above 5 two places with w_v = 1/2 each, summing to 1. At the place above 2, ‖1 + i‖_v^(w_v) = 2^(−1/2), and `TauCeti.GlobalNumberFields.normAbs` of 1 + i there is the square root of its adic absolute value 1/2, the same number; this is the Check of ArithmeticTensorPrices §2.1 in these letters.
- *ℚ(√2).* Two real places with w_v = 1/2 each; arch of the function with values 3 and 5 is 4.
- *Unnormalised degrees.* The n_v over the infinite places sum to [F : ℚ], not to 1: for ℚ(i) the single complex place has n_v = 2.

### 4.16 Comparison with the manuscript

This section states nothing; it places the objects above against the manuscript OAI26AHP.

- *Definition 3.6 (p. 10).* The manuscript states that letters range over a finite nonempty alphabet, that functions of the letters are recorded at finitely many points and together distinguish the letters, and that the associated tensor is the sum over the letters of the tensor products of the basis vectors of the recorded values. Here the product over the points x of the records rec_x(r_x) (3.8(a), 3.9(a)) has, for each label, the entries of that tensor product on legs(x) (1.2(e)). The differences: the labels are not summed, they may be of any type, and they need not be separated.
- *Definition 3.7 (pp. 10–11).* The manuscript states that the number field is embedded in ℂ_p once for each place above p, that at each place and each integer t ≥ 1 a positive linear average of mass one is fixed, and that the pressures are one ultrafilter limit as t → ∞. Here the embeddings are the ι_v into ℂ_p⁺ (4.14(c)), the averages are means (4.13), and the ultrafilter is 𝔲 (4.12). Definition 3.7 has no enlargement of ℂ_p and no divisibility condition on the ultrafilter.
- *The paragraph on a common height after Definition 3.12 (pp. 12–13).* The manuscript states that one ultrafilter on the positive integers that is not principal is used for all successive limits, and that it may be required to contain the multiples of each positive integer. *Deduction.* The ultrafilter 𝔲 of 4.12 is such a choice (4.12(c), (d)).
- *Definition 3.12 (p. 12).* The manuscript states n_v = [K_v : ℚ_p]/d with d = [K : ℚ], the w_v of 4.15, and averages over the d embeddings of K into ℂ the logarithm of the largest absolute value of a reading (0 for the zero reading). *Deduction.* That logarithm depends only on the infinite place w induced by the embedding, and w is induced by mult(w) embeddings (Mathlib `NumberField.InfinitePlace.card_filter_mk_eq`); grouping the embeddings by place gives the average arch of 4.15(c).

*Needs:* 3.8, 3.9, 4.12, 4.13, 4.14, 4.15; Mathlib `NumberField.InfinitePlace.card_filter_mk_eq`.

*Status:* comparison; no statement.

### Examples

The temperature ultrafilter 𝔲 and the divisibility of its members; means on two points; the enlargement built as an ultrapower of the algebraic numbers in `PadicAlgCl`; the places of ℚ(i) and ℚ(√2) with their weights.

### Dependencies

4.12 uses Mathlib's ultrafilters and `Nat.dvd_factorial`. 4.13 uses PressureLawsAndTaggedPacketsPartII §1.4, ArithmeticTensorPricesPartII §4.1 and the Tau Ceti correspondence between positive functionals and contents. 4.14 uses 0.1, 0.2, 4.12, MetricUltraproductsOfNormedRings §§2.4, 5.4, 5.5 and 6.3, GlobalFields §§0.2 and 0.4 and Tau Ceti `AlgHom.isometry`, and MetricUltraproductsOfNormedRings §§3.1 and 3.6, QuadraticFormInvariantsPartII §6.1, AxKochenErshov Layer 4 and ValuationsOfOrderedFields §3.3 for its comparison. 4.15 uses 4.14, GlobalFields §0.2, ArithmeticTensorPrices §2.1 and the Tau Ceti places of number fields. 4.16 uses 3.8, 3.9 and 4.12–4.15.

## Downstream consumers

- **PlacedFormatsAndFrequencyMeasuresPartII** is planned to build placement geometry, frequency laws, cells and projections, algebras of open intervals of the positive half-line, contractive algebra homomorphisms on bounded functions and interpolation of reels on relocation (1.2(f)), Freiman homomorphisms (1.3(b), (e)), scored layouts and their interpolation (2.5, 2.6(a)), label factors with their operations, scalar prices, records, supports and interpolation (3.7–3.11) and the inverse temperatures of 4.12(d).
- **PlacedFormatsAndFrequencyMeasuresPartIII** is planned to compute frequency densities and prices of positive parts of affine functionals, prove convergence and determination off zero, and define polynomial taps and masks, using 1.1–1.3, 2.5, 2.6, 3.7–3.9 (in particular cash and confusability, 3.8(c) and 3.9(b)) and 4.12.
- **SpectralGatesAndWittVectorTests** is planned to use Part II; its planned Part II is named by the family as a consumer of this roadmap.
- The family names further parts planned to use this one, in particular the means, the enlargement and the weights of 4.13–4.15: DisplacementLawsAndPencilPricesPartII, DisplacementLawsAndPencilPricesPartIV, EmitterLatticesAndGaussianSaturation, LocalKernelsAndApproximationBoundsPartIV, ModularTensorPricesAndHeightBounds, ModularTensorPricesAndHeightBoundsPartIII, PlacedArraysAndPencilProbesPartII, PressureOfPlacedArraysPartII–PartV, RankTestsAndFrameConditionsPartIII, RowCostsAndPressure, SimultaneousApproximationModelPartII and PartIV, SpectralGatesAndWittVectorTestsPartII, TensorApproximationAndSignedCircuits, TensorCompressionAndRepackingPartII, TensorPricesConvexityAndCapacity and its Parts II and III, TwistGeometryAndCountingDataPartIII, SignalsAndDigitEstimatesAtFinitePlacesPartV and RegistersAndSimultaneousApproximationDataPartIV.

## Scope and ownership

This roadmap owns:

- Cartesian decompositions in the weak product variant over any type of positions, with splices, supports, alphabets, homomorphisms, the product description, legs, products, relocation as a right adjoint, Freiman homomorphisms of order two with the anchored decomposition, and combinatorial rectangles with their hulls (Layer 1);
- scored layouts, their constructions and their interpolation along intermediate points of a pseudometric (Layer 2);
- label factors: presentations up to matchings, their commutative monoid, label pullback, relocation, scaling, change of coefficients, scalar prices, records, confusability and zero-error recoverability with absorption, supports and interpolation (Layer 3);
- the temperature ultrafilter, the constrained means as deductions, enlargements of ℚ_p with their existence and the embeddings of completions, the weights of places with the weighted mean arch of real functions on the infinite places, and the comparison with the manuscript (Layer 4).

It states and applies these general facts: the rectangular band of two complementary equivalence relations (1.1(a)), the product of relational structures with one binary relation per position (1.2(c)), the contraction of arrays satisfying the exchange identity (1.3(d)) and images of ultrafilters along maps tending to the tails (4.12(a)). The exact representatives of metric ultraproducts (0.1) and the coefficient sections of ultrapowers of algebraically closed normed fields (0.2) belong with MetricUltraproductsOfNormedRings Layer 3 and are stated here. The rank-one criterion for tensors belongs with BilinearComplexityAndBorderRank Layer 2 and is planned there as BilinearComplexityAndBorderRank §2.5; the maximal subfields of local rings belong with QuadraticFormInvariantsPartII Layer 6 and are planned there as QuadraticFormInvariantsPartII §6.7.

It leaves to named roadmaps, by section:

- layouts of finite sets, views with their push-forwards and atoms, scores and boxes on finite supports: ArithmeticTensorProductFormula §§2.2, 3.1 and 3.2; layouts of any set in the full product variant, their transport and local maps: ArithmeticTensorProductFormulaPartII §3.1. The comparisons 1.1(f), 1.2(a), (c), (f), 1.3(f) and 1.4(b) say how the notions meet.
- placed tensors and grouping: SpectralPointsOfPlacedTensors §§1.1 and 1.3;
- configurations of records and holding: PressureLawsAndTaggedPacketsPartII §1.2, compared in 3.9(f);
- means, their images and the test theorem: PressureLawsAndTaggedPacketsPartII §1.4; the minimax lemma for means: ArithmeticTensorPricesPartII §4.1;
- metric ultraproducts, their finite parts, spherical completeness, algebraic closedness and value groups, and the equivalence of centre-nested completeness with spherical completeness in ultrametric spaces: MetricUltraproductsOfNormedRings §§1.3, 2.4, 3.1, 3.6, 5.4, 5.5 and 6.3;
- coefficient fields of henselian valuation rings: QuadraticFormInvariantsPartII §6.1;
- completions of global fields and finiteness of local degrees: GlobalFields §§0.2 and 0.4;
- the weights n_v of places and the adapter to the degree-normalised absolute values: ArithmeticTensorPrices §2.1 and its Conventions.

Already in the library: the isometry of algebra homomorphisms from algebraic extensions of a complete ultrametric field (Tau Ceti `AlgHom.isometry`), which is the general form of the isometry in 4.14(c); the correspondence of positive functionals with contents (Tau Ceti `PositiveLinearMap.addContentEquiv`); coordinate tensors, decompositions and flattening ranks (Tau Ceti `TauCeti.CoordTensor`); Freiman homomorphisms on subsets of commutative monoids (Mathlib `IsMulFreimanHom`); restricted products (Mathlib `RestrictedProduct`).

## Exact supplier contracts

### From Mathlib

- `Quotient.eq`, `Quotient.mk_surjective`, `Quotient.map`, `Quotient.out`, `Quotient.out_eq` (Data/Quot), Lean's `Quotient.lift`; `piSetoid` (Data/Quot); `Setoid.prod`, `Setoid.completeLattice`, `Setoid.quotientKerEquivOfSurjective` (Order/Setoid/Basic); `Subtype.surjective_restrict` (Data/Subtype): quotients, letter maps and products of relations (1.1, 1.2, 3.7).
- `CategoryTheory.Functor.ranAdjunction`, `GaloisConnection.compose`, `GaloisConnection.u_iInf`: relocation as a right adjoint (1.2(f)).
- `FirstOrder.Language.Hom`, `FirstOrder.Language.PartialEquiv`: homomorphisms and partial isomorphisms of relational structures (1.1(c), 3.7(b)).
- `IsMulFreimanHom`, `Additive`, `Multiplicative`, `Finsupp`: the comparison 1.3(a).
- `RestrictedProduct` (Topology/Algebra/RestrictedProduct/Basic): the Deduction of 1.1(d).
- `Set.pi`, `Set.subset_pi_eval_image`, `Set.eval_image_pi_subset`: boxes (1.4(b)).
- `Relation.Comp`, `Function.FactorsThrough`: confusability and recovery (3.9(b)).
- `Filter.Tendsto`, `Filter.Tendsto.mono_left`, `Filter.atTop`, `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.map`, `Ultrafilter.coe_map`, `Nat.dvd_factorial`, `tendsto_natCast_atTop_atTop`: the temperature ultrafilter (4.12).
- `LinearMap.exists_extend`, `riesz_extension`: means and their extensions (4.13).
- `Filter.Germ`, `Filter.Germ.instField`, `IsAlgClosed.of_exists_root`, `zorn_le_nonempty₀`, `ValuationSubring`, `FirstOrder.Language.Ultraproduct.sentence_realize`: algebraic ultrapowers (0.2).
- `PadicAlgCl`, `PadicAlgCl.norm_extends`, `PadicComplex`, `algebraicClosure.isAlgClosure`, `Padic.norm_p_lt_one`, `Padic.denseRange_ratCast`, `IsDenseInducing.extendRingHom`, `IsAlgClosed.lift`, `MulAlgebraNorm.unique`: the enlargement and the embeddings of completions (4.14).
- `Finset.centerMass`, `NumberField.InfinitePlace.mult`, `NumberField.InfinitePlace.sum_mult_eq`, `NumberField.InfinitePlace.card_filter_mk_eq`, `NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal`, `NumberField.InfinitePlace.Completion.isometryEquivComplexOfIsComplex`: weights at infinite places (4.15, 4.16).

### From Tau Ceti

- `TauCeti.CoordTensor`, `TauCeti.CoordTensor.HasDecomposition` (LinearAlgebra/CoordTensor/Basic) and `TauCeti.CoordTensor.flatRank` (LinearAlgebra/CoordTensor/Flattening/Basic): coordinate tensors of functions on finite Cartesian decompositions (1.1(e), 1.3(e)).
- `PositiveLinearMap.addContentEquiv`, `PositiveLinearMap.addContentEquiv_symm_apply_one`, `PositiveLinearMap.addContentEquiv_symm_mapNonneg` (Topology/ContinuousMap/Bounded/AddContent) and `PositiveLinearMap.abs_apply_le_mul_norm` (Analysis/Normed/Order/PositiveLinearMap): means as contents and their norm bound (4.13).
- `TauCeti.SphericallyCompleteSpace`, `TauCeti.SphericallyCompleteSpace.completeSpace`, `TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max` (Topology/MetricSpace/SphericallyComplete): spherical completeness, completeness, and common points of balls with d(c_i, c_j) ≤ max(r_i, r_j) in ultrametric spaces (4.14).
- `AlgHom.isometry` and `NormedAlgebra.norm_pow_natDegree_minpoly_eq_norm_coeff_zero` (Analysis/Normed/Unbundled/SpectralNorm/Basic): a ℚ_p-algebra homomorphism from an algebraic normed extension of ℚ_p to a normed field over ℚ_p preserves norms, and the norm of an algebraic element is read from its minimal polynomial (4.14).
- `TauCeti.GlobalNumberFields.normAbs`, `TauCeti.GlobalNumberFields.normAbs_inl`, `TauCeti.GlobalNumberFields.normAbs_inr` (NumberTheory/NumberField/Global/Places/Basic); `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.norm_pow_localDegree` (NumberTheory/NumberField/FinitePlace/Padic/Embedding); `NumberField.FinitePlace.localDegree` (NumberTheory/NumberField/PlacesOver/Ramification); `IsDedekindDomain.HeightOneSpectrum.finrank_adicCompletion` (RingTheory/DedekindDomain/AdicValuation/LocalDegree): degree-normalised absolute values and local degrees (4.15).

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- §1.1 grouping along maps of party types and §1.3 placed tensors and their grouped tensors: the comparisons 1.1(e) and 1.2(e).

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §2.2(b) layouts of a finite set (separation and gluing), products and atoms; §3.1(a) views and their push-forward; §3.2 scores and boxes. Used only in the comparisons 1.1(f), 1.2, 1.3(f) and 1.4(b).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §3.1(a) layouts of any set (separation and gluing of every family of classes), transport and local maps; used only in the comparisons 1.1(f) and 1.2(f).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.2 configurations of records, record(p, f) and holding; used only in the comparison 3.9(f).
- §1.4 means on a set (linear, normalised, monotone between bounded functions), their images, their API, and statement (a): a set of real functions containing 0, closed under addition, with only nonnegative upper bounds for its members, admits a mean nonnegative on its bounded members (4.13).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §4.1 the minimax lemma for means on bounded functions (4.13).

### From TauCetiRoadmap.MetricUltraproductsOfNormedRings

- §1.3 representatives and classes of families bounded on a member of the filter; §2.4 the diagonal as an isometric homomorphism; §3.1 limits along an ultrafilter and ‖[x]‖ = lim_U ‖x_i‖; §3.6 the finite part of the algebraic ultraproduct, its infinitesimal ideal, the isomorphism of the quotient with the metric ultraproduct, and for normed fields the valuation subring with residue field the metric ultraproduct; §3.7 the ultrapower of ℚ (a Check of 0.1); §5.4 centre-nested completeness and its equivalence with spherical completeness in ultrametric spaces; §5.5(a) centre-nested completeness of reduced products along countably incomplete filters; §6.3(a) ultraproducts of nontrivially valued algebraically closed fields along countably incomplete ultrafilters are spherically complete, algebraically closed, with value group ℝ_(>0) (0.1, 0.2, 4.14).

### From TauCetiRoadmap.QuadraticFormInvariantsPartII

- §6.1 coefficient fields of henselian valuation rings of residue characteristic 0 and their relative algebraic closedness (compared in 4.14; a Check of 0.2).
- §6.7 *Maximal subfields of local rings*, a section this roadmap plans at the end of QuadraticFormInvariantsPartII Layer 6 (0.2). Statement: let A be a commutative local ring containing a field, with residue field κ. Every subfield of A lies in a subfield S maximal among the subfields of A, and κ is algebraic over the image of S, purely inseparable over it if A is henselian. If A is a subring of a field M and integrally closed in M, then S is relatively algebraically closed in M, and perfect if M is. Hence S maps isomorphically onto κ, a coefficient field of A, if A is henselian and κ has characteristic 0, or if A is henselian and integrally closed in a perfect field. In particular a valuation ring of an algebraically closed field containing a field is henselian, and each of its maximal subfields is algebraically closed and a coefficient field. Route: Zorn's lemma; the nonzero elements of S are units, so S embeds in κ; if the residue of x ∈ A is transcendental over the image of S, then S(x) ⊆ A; if A is henselian, a simple residual root of the lift of an irreducible separable polynomial over the image of S lifts to a root y ∈ A, and S[y] is a field inside A; an element of M algebraic over S is integral over A, so it lies in A and S[z] is a field inside A; a valuation ring of an algebraically closed field is henselian because monic polynomials split with roots in the ring and at most one root has a given residue at a simple residual root. The valuation-ring case in residue characteristic 0 is Aschenbrenner–van den Dries–van der Hoeven, Proposition 3.3.8 with Lemma 3.3.9 (ADH17, p. 117).

### From TauCetiRoadmap.BilinearComplexityAndBorderRank

- §2.5 *The rank-one criterion*, a section this roadmap plans at the end of BilinearComplexityAndBorderRank Layer 2 (1.3(e)). Statement: over a field, for a tensor t with a nonempty finite set of parties (`TauCeti.CoordTensor`), the following are equivalent: t has a decomposition with one term (`TauCeti.CoordTensor.HasDecomposition` with one term: t is zero or a product of one vector for each party); every flattening of t, across every set S of parties, has rank at most one (`TauCeti.CoordTensor.flatRank`); and t(x)·t(y) = t(x ▹_S y)·t(y ▹_S x) for every set S of parties and all index tuples x, y, where x ▹_S y takes the indices of x at the parties of S and those of y elsewhere. Route: the flattening across S of a product of vectors is an outer product; by Tau Ceti `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` at p = 1, rank at most one across S means that the 2 × 2 minors vanish, which is the exchange identity for S (the minors on rows x, y and columns x, y are those of Tau Ceti `TauCeti.CoordTensor.submatrix_flattening`); and a nonzero t satisfying the exchange identity for every S is, anchored at an index b with t(b) ≠ 0, the product t(b)·∏_p (t(b)⁻¹·t(x ▹_p b)) of functions of single indices. With no party the criterion fails: the scalar 2 over ℚ satisfies the exchange identity but has no decomposition with one term.

### From TauCetiRoadmap.GlobalFields

- §0.2 the completion F_v of a number field at a place, its dense embedding, the extension of a representative absolute value, and the valuation ring of a nonarchimedean completion (4.14, 4.15); §0.4 the finiteness of the completions above a locally compact place (4.14(c)).

### From TauCetiRoadmap.ArithmeticTensorPrices

- §2.1 and its Conventions: the weights n_v = [K_v : ℚ_p]/[K : ℚ] with Σ_(v|p) n_v = 1 and the adapter n_v·log₂|x|_v = log₂ `TauCeti.GlobalNumberFields.normAbs` v x (compared in 4.15).

### From TauCetiRoadmap.AxKochenErshov

- Layer 4: a henselian local ring with residue field of characteristic 0 contains a subfield mapping isomorphically onto the residue field (compared in 4.14).

### From TauCetiRoadmap.ValuationsOfOrderedFields

- §3.3: in a henselian convex subring of an ordered field every maximal subfield is a field of representatives (compared in 4.14).

## References

- OAI26lib: OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 0364b3e (Apache License 2.0); with H = lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H and BSD = lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, the files H/HFormat.lean, H/Layout.lean, H/Factor.lean, H/Mean.lean, H/CPlusModel.lean, H/CPlus.lean, H/Plus/CPlusImpl.lean, H/Norms.lean, BSD/FieldBasic.lean and BSD/FieldWeights.lean.
- OAI26AHP: OpenAI, *Artin holomorphy and positive interpolation*, OpenAI Math Release preprint, December 25, 2026 edition, repository openai/math, commit 0364b3e: Definitions 3.6, 3.7 and 3.12 and the paragraph on a common height after Definition 3.12 (pp. 10–13).
- ADH17: M. Aschenbrenner, L. van den Dries and J. van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries*, Annals of Mathematics Studies 195, Princeton University Press, 2017; Proposition 3.3.8 and Lemma 3.3.9, p. 117 (page numbers of arXiv:1509.02588v7).
