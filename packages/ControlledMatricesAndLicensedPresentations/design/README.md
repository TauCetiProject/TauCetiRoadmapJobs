# Roadmap: controlled matrices and licensed presentations

**Summary.** The end goal this roadmap serves is the theorem, stated in the source collection given inputs it names, that for every abelian variety over a number field the order of vanishing of its L-function at s = 1 equals the rank of its group of rational points and the leading coefficient there is the predicted one (LeadingTermsOfLFunctionsOfAbelianVarieties). It is reached through ControlledMatricesAndLicensedPresentationsPartII and, among the roadmaps of the same family, ArithmeticModelsForRestriction, BettiAndKummerColumns and CoefficientSystemsAndLocalConditions, which build their projective modules from the licensed families constructed here.

This first part is general algebra on idempotent matrices over rings that need not be commutative. A *size control* on a family of rings (R_i)_(i∈I) singles out allowed families of finite shapes and good families of matrices, closed under differences and products; an *ideal* on it is a two-sided ideal of the category of good families, and an *idempotent modulo* an ideal C is a good square family e with e·e − e in C. These form a category P(C) whose arrows are matrix families modulo C. Over one ring, a *tame structure* designates, for each *budget* on an index set, families of elements as tame, closed under ring operations, reindexing, moderate sums and polynomially long products; a *licensed projective family* is a family of idempotent matrices over support subrings S_i with licensed finite dual bases whose changes of basis are tame.

The headline theorems:

- *Idempotents modulo an ideal.* For every ideal C on a size control, P(C) is equivalent to the Karoubi envelope of the quotient category of good families modulo C; it is idempotent complete and has finite biproducts, the block diagonal sum being a biproduct.
- *External products.* Let C, D, E be ideals on size controls over one family of rings such that Kronecker products of C-good and D-good families are E-good, lie in E when one factor lies in C or in D, and are formed from commuting entries. Then the Kronecker product is a functor P(C) × P(D) → P(E), additive in each variable. The swap, associativity and unit comparisons are natural isomorphisms given by permutations of indices, and when the condition holds with C = D = E the associativity isomorphisms satisfy the pentagon identity.
- *Licensed families are idempotents modulo zero.* For a tame structure L on a ring R, a budget b on I and subrings S_i of R, the category of licensed projective families is equivalent to P(C) for the zero ideal C of the size control whose good families are those good for b with entries in the S_i. So it is idempotent complete and has finite biproducts.
- *Tensor products over commuting supports.* If S_i and T_i commute elementwise inside a subring U_i for every i, Kronecker products of licensed dual bases make the tensor product a functor from licensed families supported in S and in T to those supported in U. It is additive in each variable and commutes on the nose with pullback along maps of index sets.

It rests on Tau Ceti's ideals of preadditive categories, Mathlib's Karoubi envelopes, and Tau Ceti's identification of finitely generated projective modules with the Karoubi envelope of matrices. GrowthBoundsAndRankEstimatesForDepthMatrices gives the growth classes and scaled bounds in which budgets are measured. ControlledMatricesAndLicensedPresentationsPartII continues this part with changes of coefficients, spanning sets, relaxed budgets and bundles.

## How to read the build

The sections are numbered continuously through the five layers (1.1–1.3, 2.4–2.6, 3.7–3.8, 4.9–4.11, 5.12–5.15), so the minor number of a section is its place in the whole roadmap. Lettered clauses are cited with their section (2.5(b), 5.13(c)). Layers 1–3 are pure algebra. Section 4.9 needs only the growth classes and could stand first; it stays in Layer 4 with the tame structures that use it. The section after the layers compares the definitions with the manuscripts of the collection.

Layer 1 sets up size controls, ideals, idempotents modulo an ideal, and their retracts, splittings and sums. Layer 2 builds transforms, reindexing, external products and their comparison isomorphisms. Layer 3 specialises to one ring: idempotent matrices, supports in subrings, change of rings and the entrywise comparison of arrows. Layer 4 defines budgets, tame structures, good matrix families, matrix functions with completeness, and local nets of subrings. Layer 5 defines finite dual bases, licensed projective families, their equivalence with idempotents modulo the zero ideal, and their tensor products.

## Conventions

- **Rings and shapes.** Rings are associative with 1, not necessarily commutative; ring homomorphisms and subrings are unital. A *shape* is a finite type with decidable equality in the lowest universe. 0 and 1 are the empty and the one-point shape, m + n is the disjoint union and m·n the product. Every finite type is in bijection with some {0, …, n − 1}, so this loses nothing.
- **Families.** I is an index set and R = (R_i)_(i∈I) a family of rings; a *shape family* is m = (m_i). M(m, n) is the set of *matrix families* a = (a_i), with a_i a matrix over R_i whose rows are indexed by m_i and columns by n_i. Sums, differences and products of families are taken index by index. A *0/1 family* is one all of whose entries are 0 or 1. The *constant family* R over I has R_i = R for every i. For f : J → I, f*a = (a_(f(j)))_j.
- **Arrows are matrices with rows at the target.** An arrow X → Y is represented by a matrix with rows indexed by the shape of Y and columns by that of X, and g∘f by the product g·f. Witness: over ℤ, the column a = (1, 0)ᵀ is an arrow F(1) → F(2) and the row b = (0, 1) an arrow F(2) → F(1); b∘a = b·a = (0), while a∘b = a·b is the 2 × 2 matrix whose only nonzero entry is a 1 in row 1 and column 2.
- **Kronecker products.** For matrices a and b, a ⊗ b has rows indexed by pairs of rows and columns by pairs of columns, with entry (a ⊗ b)((x, x′), (y, y′)) = a(x, y)·b(x′, y′), the entry of the left factor on the left (Mathlib `Matrix.kronecker`). For families it is taken index by index, with shapes (m·m′)_i = m_i × m′_i. Witness over the quaternions: (i) ⊗ (j) = (k), while (j) ⊗ (i) = (−k).
- **Congruence.** ≡ is congruence modulo an ideal (1.1): a ≡ b means a − b ∈ C.
- **Growth vocabulary.** ℓ(x) = log(1 + |x|) and sc(T) = max(1, T). Allowances, linear and polynomial bounds, moderate size and moderate size at a scale are those of GrowthBoundsAndRankEstimatesForDepthMatrices (its Conventions and its sections 1.1 and 1.2). Every bound is uniform over the index set, never eventual. Witness: sc(−5) = sc(0) = sc(1) = 1 and sc(3) = 3; for the budget v = −2, T = 3 on one index, u_b = 3·(1 + 2) = 9 (4.9).
- **Universes.** Budgets, tame structures, good families and licences quantify over index sets. They are defined relative to a universe w of index sets, fixed with the tame structure. The case w = 0, the lowest universe, is the one the collection's definitions use, and every statement of Layers 4 and 5 holds for each w. Label sets of local nets of subrings (4.11(d)) may lie in any universe. Matrix functions (4.11(a)) are defined on the matrices whose index sets are finite types of the lowest universe.
- **Statuses.** Each section ends with its status. *T1* means that the route written is complete from the hypotheses, earlier sections, the cited sections of named roadmaps, Mathlib and Tau Ceti. *Definitions* marks a section, or the part of one, that only defines. A clause marked *deduction* is derived here by the route of its section. A *general statement* is a short fact of category theory or matrix algebra, stated where it is first used at the generality of its subject and proved here. The collection's formal library (OAI26lib, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD at commit a2bbc6f) has closed declarations of the definitions and statements of each section, except the deductions, the presentation of G(C) and Q(C) as categories, the restatements through these categories, the general forms of the general statements and the pentagon of 2.6(c). Its files (below Log/ unless the path begins SharedCat/) and declarations are named at each section in plain type, as the collection's names and not as Lean names of this roadmap.
- **Names in the later part.** ControlledMatricesAndLicensedPresentationsPartII calls the objects of P(C) projectors for the ideal C, local nets of subrings support systems, and mat_(α,β) enc_(α,β).
- **Citations of other roadmaps.** GrowthBoundsAndRankEstimatesForDepthMatrices is cited by its section numbers, written after its name, on the lines of needs and in the Dependencies paragraphs.

## Layer 1: Ideals on size controls and idempotents modulo an ideal

Size controls and their ideals on a family of rings, the category of idempotents modulo an ideal with its equivalence to a Karoubi envelope, retracts onto free objects, splitting of idempotents and biproducts.

### 1.1 Size controls and their ideals

Let R = (R_i)_(i∈I) be a family of rings.

(a) Define a *size control* on R as a property *allowed* of shape families over I together with a property *good* of matrix families of each shape pair, such that: the shape families 0 and 1 are allowed, and m + n is allowed when m and n are; a good a ∈ M(m, n) has m and n allowed; every 0/1 family in M(m, n) with m and n allowed is good; differences of good families of one shape pair are good, and products of good families are good. (Deduction, by (b).) The allowed shape families as objects, the good families as arrows (a good a ∈ M(n, m) being an arrow m → n) and the matrix product as composition form a preadditive category. It depends only on the size control; when C is an ideal on that size control it is written G(C). Define an *ideal* C on a size control as a two-sided ideal of this category in the sense of Tau Ceti `TauCeti.MorphismIdeal`: for allowed m and n, an additive subgroup of the good families in M(m, n), containing a·b whenever one factor lies in it and the other is good. *C-good* means good for the size control, and a ≡ b means a − b ∈ C. The *zero ideal* consists of the zero families in M(m, n), m and n allowed.

(b) Prove: for m and n allowed, 0 ∈ M(m, n) and 1 ∈ M(m, m) are good, and good families are closed under negation and sums. On matrix families of one shape pair, good or not, ≡ is symmetric and transitive, compatible with sums, negatives and differences, and reflexive when both shapes are allowed; a ≡ b implies a·c ≡ b·c and c·a ≡ c·b for every good c for which the products are defined. So on the arrows of G(C) it is an additive congruence compatible with composition. Define Q(C) = G(C)/C, the quotient category (Tau Ceti `TauCeti.MorphismIdeal.Quotient`), in which a good family maps to 0 exactly when it lies in C (Tau Ceti `TauCeti.MorphismIdeal.quotientFunctor_map_eq_zero_iff`). For the zero ideal, a ≡ b implies a = b, and for a and b of allowed shapes a ≡ b holds exactly when a = b.

Route. 0 and 1 are 0/1 families; −a = 0 − a and a + b = a − (−b); the matrix product is associative and bilinear (Mathlib `Matrix.mul_assoc`, `Matrix.mul_apply`); and (a) is the definition of `TauCeti.MorphismIdeal` read on G(C). For the zero ideal congruence is equality, so the arrows of the categories built from it in 1.2 may be taken to be the representatives themselves.

*Needs:* Mathlib `Matrix`, `Matrix.mul_apply`, `Matrix.mul_assoc`; Tau Ceti `TauCeti.MorphismIdeal`, `TauCeti.MorphismIdeal.Quotient`, `TauCeti.MorphismIdeal.quotientFunctor_map_eq_zero_iff`.

**Checks.**

- The property "every m_i has at most one element" is not closed under m + n (1 + 1 has two elements), so it is the allowed property of no size control, while "every shape family" is one.
- On R = ℚ over one index, "every shape is allowed, and a matrix is good when its entries are integers" is a size control; the 1 × 1 matrix (1/2) is not good, so goodness is a real restriction.
- On R = ℤ over one index, with every matrix good, the matrices with even entries form an ideal C₂, and (3) ≡ (1) modulo C₂. For the ideal of all good families every arrow of Q(C) is zero, so every object of the category P(C) of 1.2 is a zero object: P(C) depends on C.

Status: definitions; T1. Locator: OAI26lib, Log/ControlDefs.lean (Shape, MF, Bounds, Control with its flag strict, which forces the zero ideal so that representatives serve as arrows, Control.Exact); Log/Ideal.lean (Good.mul, Good.sub, Good.neg, Good.add, Small.mul_right, Small.mul_left, Rel with its laws, Small.eq_zero).

### 1.2 Idempotents modulo an ideal

Let C be an ideal on a size control over R, with G(C) and Q(C) as in 1.1.

(a) Define an *idempotent modulo C* as a pair X = (n_X, e_X) of a shape family n_X and a good e_X ∈ M(n_X, n_X) with e_X·e_X ≡ e_X. A *representative* of an arrow X → Y is a good a ∈ M(n_Y, n_X) with a·e_X ≡ a ≡ e_Y·a. Define P(C) as the category induced (Mathlib `CategoryTheory.InducedCategory`) from the Karoubi envelope of Q(C) (Mathlib `CategoryTheory.Idempotents.Karoubi`; Weibel, The K-book, Chapter II, 7.3, p. 62) along X ↦ (n_X, [e_X]). Its arrows X → Y are the representatives modulo ≡, with 1_X = [e_X], [b]∘[a] = [b·a] and [a] + [b] = [a + b]; it is preadditive.

(b) (Deduction.) P(C) may equally be defined directly from the data of (a). The functor from P(C) to the Karoubi envelope of Q(C), X ↦ (n_X, [e_X]) and [a] ↦ [a], is additive, fully faithful and surjective on objects, hence an equivalence. An object of P(C) keeps its matrix family e_X, not only its class: each object carries an actual presenting matrix family, so that reindexings of that matrix compose strictly on objects (2.4(c)).

(c) Prove: [a] = 0 exactly when a ∈ C. For every good a ∈ M(n_Y, n_X), e_Y·a·e_X is a representative, of class [a] when a is one. A chosen representative ρ(f) of each arrow f (through Mathlib `Quotient.mk_out`) is injective in f and satisfies ρ([a]) ≡ a; hence ρ(1_X) ≡ e_X, ρ(0) ≡ 0, ρ(g∘f) ≡ ρ(g)·ρ(f), ρ(f ± g) ≡ ρ(f) ± ρ(g) and ρ(−f) ≡ −ρ(f). For the zero ideal, e_X·e_X = e_X, the arrows X → Y are the good a with a·e_X = a = e_Y·a, and these congruences are equalities.

(d) For allowed m, define the *free object* F(m) = (m, 1).

Route. (a), (b): the arrows of the envelope between images of objects are classes of representatives, unique modulo ≡ (Mathlib `CategoryTheory.Idempotents.Karoubi.Hom`, `CategoryTheory.Idempotents.Karoubi.p_comp`, `CategoryTheory.Idempotents.Karoubi.comp_p`). The closure properties of C (1.1) and distributivity give sums, negatives and additivity (Mathlib `CategoryTheory.Quotient.preadditive`). An envelope object (m, p) with p = [a], a good, is the image of (m, a), so the functor is surjective on objects; it is full because the quotient functor is full (Mathlib `CategoryTheory.Quotient.full_functor`), and faithful because [a] = [b] exactly when a ≡ b (Mathlib `CategoryTheory.Quotient.functor_map_eq_iff`). (c): e·e ≡ e and the closure of C make e_Y·a·e_X a representative, congruent to a·e_X ≡ a when a is one; ρ has the left inverse f ↦ [f] on representatives, so it is injective (Lean core `Function.LeftInverse.injective`), and [ρ(f)] = f gives the congruences. For the zero ideal ≡ is equality.

*Needs:* §1.1; Tau Ceti `TauCeti.MorphismIdeal.Quotient`; Mathlib `CategoryTheory.InducedCategory`, `CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.Idempotents.Karoubi.Hom`, `CategoryTheory.Idempotents.Karoubi.p_comp`, `CategoryTheory.Idempotents.Karoubi.comp_p`, `CategoryTheory.Quotient`, `CategoryTheory.Quotient.full_functor`, `CategoryTheory.Quotient.functor_map_eq_iff`, `CategoryTheory.Quotient.preadditive`, `Quotient.mk_out`; Lean core `Function.LeftInverse.injective`.

**Checks.**

- On R = ℤ over one index with every matrix good, modulo the ideal C₂ of even matrices: X = (1, (3)) is an idempotent modulo C₂ (9 − 3 = 6 is even) although (3) is not idempotent in ℤ, and [3] = [1], so X ≅ F(1) in P(C₂). X′ = (1, (2)) is an idempotent modulo C₂ with [2] = 0, so X′ is a zero object. A definition asking for e·e = e would lose X.
- For the zero ideal over one index with every matrix good, the arrows F(1) → F(1) are all 1 × 1 matrices, and ρ is the identity.
- The empty shape family gives F(0), whose only endomorphism is the empty matrix, so 1 = 0 there and F(0) is a zero object.

Status: definitions; T1. Locator: OAI26lib, Log/ControlDefs.lean (Proj); Log/Category.lean (StrictQuot, Rep, Hom, id, comp, the additive structure, eq_zero_iff_small, rel_mat_comp and the other laws of the chosen representative, Rep.project); Log/Ideal.lean (idem', idem_eq, free).

### 1.3 Retracts, splitting of idempotents and sums

(a) For every X in P(C), e_X represents arrows i_X : X → F(n_X) and p_X : F(n_X) → X with p_X∘i_X = 1_X.

(b) P(C) is idempotent complete: if f = [a] : X → X satisfies f∘f = f, then Y = (n_X, a) is an idempotent modulo C, and a represents arrows i : Y → X and p : X → Y with p∘i = 1_Y and i∘p = f.

(c) General statement (corner idempotents of a retract). In any category, let i : A → B and p : B → A satisfy p∘i = 1_A, let e ∈ End A and E = i∘e∘p. Then E∘i = i∘e and p∘E = e∘p, and E is idempotent when e is. In a category with zero arrows, if moreover i′ : A′ → B, p′ : B → A′ and e′ ∈ End A′ satisfy p′∘i = 0, then (i′∘e′∘p′)∘E = 0. Instance in G(C) and Q(C) (retracts in the sense of Mathlib `CategoryTheory.Retract`): let i ∈ M(m, n_X) and p ∈ M(n_X, m) be good with p·i = 1, and E = i·e_X·p. Then E is good, E·E ≡ E, E·i = i·e_X and p·E = e_X·p; these matrix identities, and those for E′ below, hold for every shape family m, allowed or not. For Z an idempotent modulo C on the shape family m: if e_Z·i = i·e_X, then j = [i·e_X] is an arrow X → Z; if p·e_Z = e_X·p, then q = [e_X·p] is an arrow Z → X; and then q∘j = 1_X and j∘q = [E]. For a pair (i′, p′) of the same kind for an idempotent Y on m with p′·i = 0, and E′ = i′·e_Y·p′: E′·i = 0, p′·E = 0 and E′·E = 0, and q′ = [e_Y·p′] : Z → Y satisfies q′∘j = 0 when p′·e_Z = e_Y·p′. For allowed shape families n and m and maps φ_t : n_t → m_t (t ∈ I), the families i = (δ_(y, φ(x))) ∈ M(m, n) and p = iᵀ are good; a·i selects columns of a, p·b selects rows of b, and p·i = 1 when every φ_t is injective.

(d) For X and Y in P(C), let X ⊕ Y = (n_X + n_Y, e) with e block diagonal in e_X and e_Y. Then X ⊕ Y is an idempotent modulo C and, with the arrows of (c) for the inclusions of n_X and n_Y into n_X + n_Y, a biproduct of X and Y; F(0) is a zero object. (Deduction.) So F(n_X + n_Y) is a biproduct of F(n_X) and F(n_Y) and F(0) a zero object in Q(C), which has finite biproducts; up to the isomorphism of F(n_X + n_Y) with the chosen biproduct, X ⊕ Y is the two-term bicone of Mathlib `CategoryTheory.Idempotents.Karoubi.Biproducts.bicone` over Q(C); and P(C) has finite biproducts, the case Q(C) of Mathlib `CategoryTheory.Idempotents.Karoubi.karoubi_hasFiniteBiproducts` through 1.2(b).

Route. (a): Mathlib `CategoryTheory.Idempotents.Karoubi.decompId` through 1.2(b). (b): a is good, e_X·a ≡ a ≡ a·e_X and a·a ≡ a; p∘i = [a·a] = 1_Y and i∘p = [a·a] = f. (c): substitute p∘i = 1 and p′∘i = 0; the closure of C (1.1); the selection identities come from Mathlib `Matrix.one_submatrix_mul` and `Matrix.mul_submatrix_one`. (d): (c) together with E·E′ = E′·E = 0 and j∘q + j′∘q′ = [E + E′] = 1; Mathlib `CategoryTheory.Limits.hasBinaryBiproduct_of_total`, `CategoryTheory.Limits.isBinaryBilimitOfTotal` and `CategoryTheory.Limits.IsZero.iff_id_eq_zero`; binary biproducts and a zero object give finite biproducts (Tau Ceti `TauCeti.hasFiniteBiproducts_of_hasBinaryBiproducts`). The comparison F(n_X + n_Y) ≅ F(n_X) ⊞ F(n_Y) carries e to the block sum of the bicone.

*Needs:* §§1.1 and 1.2; Mathlib `CategoryTheory.Retract`, `CategoryTheory.IsIdempotentComplete`, `CategoryTheory.Idempotents.Karoubi.decompId`, `CategoryTheory.Idempotents.Karoubi.karoubi_hasFiniteBiproducts`, `CategoryTheory.Idempotents.Karoubi.Biproducts.bicone`, `CategoryTheory.Limits.hasBinaryBiproduct_of_total`, `CategoryTheory.Limits.isBinaryBilimitOfTotal`, `CategoryTheory.Limits.IsZero.iff_id_eq_zero`, `Matrix.one_submatrix_mul`, `Matrix.mul_submatrix_one`; Tau Ceti `TauCeti.hasFiniteBiproducts_of_hasBinaryBiproducts`.

**Checks.**

- Injectivity is needed in the last clause of (c): for n_t = {1, 2}, m_t = {∗} and φ_t constant, i is the row (1, 1), p = iᵀ, and p·i is the 2 × 2 matrix of ones, not 1.
- With the zero ideal over ℚ and every matrix good: F(1) ⊕ F(1) = (1 + 1, identity), the free object on two points, and (1, (1)) ⊕ (1, (0)) has matrix diag(1, 0).
- In (b), for X = F(2) over ℚ with the zero ideal and f = [[1, 1], [0, 0]] (which is idempotent), Y = (2, f) and Y′ = (2, 1 − f) split f and 1 − f, and X ≅ Y ⊕ Y′ by (c) and (d).

Status: T1; the first sentence of (c), corner idempotents of a retract, is a general statement. Locator: OAI26lib, Log/Additive.lean (ambient, inclusion, projection, inclusion_projection; the splitting of an idempotent; Slot, endo, endo_idem, incl, proj, incl_proj, ofInjection, select, insert, select_insert_inj; plus, bicone, total, plusIsBilimit, null, null_isZero).

### Examples

Over R = ℤ and one index, with every matrix good and C₂ the ideal of even matrices, two integer matrices agree in Q(C₂) exactly when they agree modulo 2. X = (2, [[3, 1], [0, 2]]) is an idempotent modulo C₂: its square is [[9, 5], [0, 4]], which differs from it by the even matrix [[6, 4], [0, 2]]. By 1.3(b) and (d), the idempotent f = [[1, 1], [0, 0]] of F(2) modulo C₂ splits F(2) as (2, f) ⊕ (2, 1 − f), and X = (2, [[3, 1], [0, 2]]) is isomorphic to (2, f), because the two matrices are congruent modulo 2.

### Dependencies

1.1 needs the pinned libraries only: Mathlib's matrices and Tau Ceti's morphism ideals. 1.2 needs 1.1 and Mathlib's Karoubi envelopes and quotient categories. 1.3 needs 1.1 and 1.2.

## Layer 2: Transforms and external products

Transforms between ideals and the functors they induce, reindexing along maps of index sets, external products of idempotents modulo ideals, biadditive functors, and the comparison isomorphisms of external products given by permutations of indices.

### 2.4 Transforms and reindexing

Let C be an ideal on a size control over a family R = (R_i)_(i∈I), and D one over a family S = (S_j)_(j∈J).

(a) Define a *transform* T from C to D as a map sh from shape families over I to shape families over J together with, for all m and n, a map T : M_R(m, n) → M_S(sh m, sh n), defined on all families, such that for good a and b of the shape pairs concerned: T(a) is good; T(a) ∈ D when a ∈ C; T(a − b) ≡ T(a) − T(b); and T(a·b) ≡ T(a)·T(b). Nothing is asked of T(1).

(b) General statement (Karoubi extension of semifunctors). A *semifunctor* F : A → B is a map on objects and arrows that preserves composition but not necessarily identities. Prove that F induces a functor between the Karoubi envelopes, (X, e) ↦ (FX, F(e)) and a ↦ F(a), and that this functor is additive when A and B are preadditive and F is additive on hom groups. Instance (deduction): sh m is allowed when m is, T(a) ≡ T(b) for good a ≡ b, and T(a + b) ≡ T(a) + T(b) for good a and b; so T is an additive semifunctor Q(C) → Q(D). Through 1.2(a) it gives the additive functor P(T) : P(C) → P(D), X ↦ (sh n_X, T(e_X)) and [a] ↦ [T(a)], with ρ(P(T)f) ≡ T(ρ(f)), an equality when D is the zero ideal.

(c) Reindexing. For f : J → I and a ∈ M_R(m, n), f*a = (a_(f(j)))_j is a matrix family over (R_(f(j)))_(j∈J) of shapes m∘f and n∘f. An ideal E on a size control over (R_(f(j)))_j is *compatible with C along f* if f*a is E-good, respectively lies in E, whenever a is C-good, respectively lies in C. Then f* is a transform with equalities in its last two conditions, and f* : P(C) → P(E) is an additive functor with f*X = (n_X∘f, f*e_X). C is compatible with itself along the identity of I, with the identity functor. If an ideal E′ is compatible with E along g : K → J, then E′ is compatible with C along f∘g, and g*∘f* = (f∘g)*. Both are equalities of functors, equal on objects and on arrows.

Route. (b), general statement: F(e)·F(e) = F(e·e) = F(e) and F(a)·F(e) = F(a·e) = F(a), and likewise on the left; the identity e of (X, e) goes to F(e), the identity of (FX, F(e)); sums of arrows in the envelopes are sums of the underlying arrows, so additivity on hom groups passes to the induced functor. Instance: T(1) is good, so sh m is allowed (1.1(a)); for a ≡ b, T(a) − T(b) ≡ T(a − b) ∈ D; T(a + b) − T(b) ≡ T(a). (c): f* commutes with differences and products; objects agree by definition, arrows on representatives.

*Needs:* §§1.1 and 1.2; Mathlib `CategoryTheory.Idempotents.Karoubi`.

**Checks.**

- T = 0, with sh the identity, is a transform (0 is good, lies in D, and 0 ≡ 0 − 0 ≡ 0·0), and P(T) sends every object to (n, 0), a zero object. So T(1) = 0 is allowed, which is why (b) passes through semifunctors rather than functors of G(C).
- For I = {1, 2}, J = {∗} and f(∗) = 2, f*X = (n_X(2), e_X(2)). For g : K → J, the composite of the two reindexings is g*∘f* = (f∘g)*: reindexing is contravariant in the map of index sets.

Status: definitions; T1; the fact on semifunctors in (b) is a general statement. Locator: OAI26lib, Log/Transform.lean (Transform, size, map_rel, map_add, obj, mapHom, functor, rel_mat_map, mat_map; MF.pull, Reindex, transform, functor, id, trans, map_map, functor_comp, functor_id).

### 2.5 External products

Let C, D and E be ideals on size controls over one family R = (R_i)_(i∈I).

(a) Mixed product. For matrices a (m × k), b (m′ × k′), c (k × n) and d (k′ × n′) over a semiring, with k and k′ finite, if each entry of c commutes with each entry of b, then (a ⊗ b)·(c ⊗ d) = (a·c) ⊗ (b·d). This is Tau Ceti `Matrix.mul_kronecker_mul_of_commute`, over any non-unital semiring; the commutative case is Mathlib `Matrix.mul_kronecker_mul`. For families it holds index by index, as do Mathlib `Matrix.add_kronecker`, `Matrix.kronecker_add` and `Matrix.one_kronecker_one`.

(b) Say that (C, D) *multiplies into* E (the Kronecker condition) if, for every C-good a and D-good b, the entries of a_i commute with those of b_i for each i, a ⊗ b is E-good, and a ⊗ b lies in E when a ∈ C and b is D-good, or when a is C-good and b ∈ D.

(c) Descent to Karoubi envelopes. Let F : A × B → Z be a functor of preadditive categories, additive in each variable, and 𝔞, 𝔟 and 𝔠 ideals of A, B and Z with F(a, b) ∈ 𝔠 whenever a ∈ 𝔞 or b ∈ 𝔟. Then F induces a functor A/𝔞 × B/𝔟 → Z/𝔠, additive in each variable: in curried form this is Tau Ceti `TauCeti.MorphismIdeal.map₂`, the only functor on the quotients agreeing with F on representatives by `TauCeti.MorphismIdeal.map₂_unique`. General statement: prove that a functor G : A′ × B′ → Z′ of preadditive categories, additive in each variable, induces on Karoubi envelopes the functor ((X, e), (Y, f)) ↦ (G(X, Y), G(e, f)), (a, b) ↦ G(a, b), again additive in each variable. Instance: if (C, D) multiplies into E, then m·m′ is E-allowed for C-allowed m and D-allowed m′, and ⊗ : G(C) × G(D) → G(E) is a functor additive in each variable. Through 1.2(a) it gives ⊠ : P(C) × P(D) → P(E), X ⊠ Y = (n_X·n_Y, e_X ⊗ e_Y) and [a] ⊠ [b] = [a ⊗ b], additive in each variable, with ρ(f ⊠ g) ≡ ρ(f) ⊗ ρ(g), an equality when E is the zero ideal.

(d) Biadditive functors. Let A, B, C, A′, B′ and C′ be preadditive categories. Define a *biadditive* functor F : A × B → C as a functor on the product category, the uncurried form of a functor A → (B → C) (Mathlib `CategoryTheory.Functor.curryingEquiv`), whose partial functors F(x, −) and F(−, y) are additive; ⊠ is one. Prove: F is additive in each arrow; F(0, g) = 0 = F(f, 0); F(nf, g) = nF(f, g) = F(f, ng) for n ∈ ℤ; isomorphisms x ≅ x′ and y ≅ y′ give F(x, y) ≅ F(x′, y′); F(x, y) is a zero object when x or y is; and the swap B × A → C is biadditive. Curried form: F is the same as an additive functor A → (B → C) each of whose values F(x, −) is additive; conversely such a G gives the biadditive functor (x, y) ↦ G(x)(y), (f, g) ↦ G(x′)(g)∘G(f)_y. Define a *comparison* of F with a biadditive G : A′ × B′ → C′ along functors P : A → A′, Q : B → B′ and R : C → C′ as a natural isomorphism G(Px, Qy) ≅ R(F(x, y)) (Mathlib `CategoryTheory.CatCommSq`). For biadditive G : B × A′ → B′, H : C × A′ → C′ and K : A × B′ → C′, define an *associativity constraint* as a natural isomorphism H(F(x, y), z) ≅ K(x, G(y, z)) (in curried form, between Mathlib `CategoryTheory.bifunctorComp₁₂` and `CategoryTheory.bifunctorComp₂₃`). No coherence is asked of them.

Route. (a): the sum over k × k′ and Mathlib `Commute.mul_mul_mul_comm`. (c): F(a, b) − F(a′, b′) = F(a − a′, b) + F(a′, b − b′) puts the difference in 𝔠. For the Karoubi half, G(e, f)∘G(e, f) = G(e∘e, f∘f) = G(e, f) gives idempotence, and G(e′, f′)∘G(a, b)∘G(e, f) = G(e′∘a∘e, f′∘b∘f) = G(a, b) shows that arrows go to arrows; identities go to identities by absorption. Instance: 1 ⊗ 1 = 1 shows that m·m′ is allowed, and (a), under the commutation clause of (b), gives functoriality. (d): flip (Tau Ceti `CategoryTheory.Functor.additive_of_flip_obj`, `CategoryTheory.Functor.additive_flip_obj`); (f, g) = (f, 1)∘(1, g); additive functors preserve ℤ-multiples (Mathlib `CategoryTheory.Functor.map_zsmul`), zero objects (Mathlib `CategoryTheory.Functor.map_isZero`) and isomorphisms (Mathlib `CategoryTheory.Functor.mapIso`).

*Needs:* §§1.1 and 1.2; Mathlib `Matrix.kronecker`, `Matrix.add_kronecker`, `Matrix.kronecker_add`, `Matrix.one_kronecker_one`, `Matrix.mul_kronecker_mul`, `Commute.mul_mul_mul_comm`, `CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.Functor.Additive`, `CategoryTheory.Functor.curryingEquiv`, `CategoryTheory.Functor.map_zsmul`, `CategoryTheory.Functor.map_isZero`, `CategoryTheory.Functor.mapIso`, `CategoryTheory.CatCommSq`, `CategoryTheory.bifunctorComp₁₂`, `CategoryTheory.bifunctorComp₂₃`; Tau Ceti `Matrix.mul_kronecker_mul_of_commute`, `TauCeti.MorphismIdeal.map₂`, `TauCeti.MorphismIdeal.map₂_unique`, `CategoryTheory.Functor.additive_of_flip_obj`, `CategoryTheory.Functor.additive_flip_obj`.

**Checks.**

- The commutation clause is needed: over the quaternions, with the 1 × 1 matrices a = d = (1), b = (i) and c = (j), (a ⊗ b)·(c ⊗ d) = (i)·(j) = (k), while (a·c) ⊗ (b·d) = (j) ⊗ (i) = (−k).
- Over a commutative ring, with the zero ideal of the size control in which every shape is allowed and every matrix is good, (C, C) multiplies into C, and F(m) ⊠ F(n) = F(m·n), since 1 ⊗ 1 = 1.
- A biadditive functor is not additive on the product category: for 1 × 1 integer matrices, (1 + 1) ⊗ (1 + 1) = (4), while (1) ⊗ (1) + (1) ⊗ (1) = (2).

Status: definitions; T1; (a) is a citation, and the Karoubi half of (c) is a general statement. Locator: OAI26lib, Log/Kronecker.lean (kron, kron_mul, one_kron_one, Kronecker, rel₁, rel₂, size, obj, map, map_id, map_comp, map_add₁, map_add₂, map_zero₁, map_zero₂, mat_map, functor); SharedCat/BiAdd.lean (BiAdd, flip, mapAdd₁, mapAdd₂, map_zero₁, map_zero₂, map_zsmul₁, map_zsmul₂, iso, isZero₁, isZero₂, toFunctor, ofFunctor, Compare, Assoc); Log/Kronecker/KronBiAdd.lean (biAdd).

### 2.6 Permutation similarities and the comparison isomorphisms of external products

(a) Define a *permutation similarity* r : X → Y of idempotents modulo C as a family of bijections r_i : n_X(i) → n_Y(i) such that e_Y(i) is the reindexing of e_X(i) by (r_i, r_i) (Mathlib `Matrix.reindex`), that is, e_Y(i)(r_i x, r_i y) = e_X(i)(x, y) for all i, x and y. Identities, composites and inverses of permutation similarities are permutation similarities. Let P_r = (δ_(x, r y)) ∈ M(n_Y, n_X) be the permutation matrix family of r. Then e_Y·P_r = P_r·e_X, with entries e_Y(x, r y), and this family represents an arrow h_r : X → Y.

(b) General statement. In any category, let u : X → Y be invertible and e, f idempotents of X and Y with u∘e = f∘u. Then u∘e is an isomorphism (X, e) ≅ (Y, f) in the Karoubi envelope, with inverse e∘u⁻¹. For another such v : X′ → Y′ with idempotents e′ and f′, and arrows a : (X, e) → (X′, e′) and b : (Y, f) → (Y′, f′) of the envelope with v∘a = b∘u, (v∘e′)∘a = b∘(u∘e). In Q(C), with u = [P_r]: h_id = 1_X, h_s∘h_r = h_(s∘r) and h_r⁻¹ = h_(r⁻¹), so each h_r is an isomorphism. Square criterion: for permutation similarities r : X → Y and s : X′ → Y′ and representatives a : X → X′ and b : Y → Y′ with b(s x, r y) = a(x, y) for all indices, h_s∘[a] = [b]∘h_r. For f : J → I and E compatible with C along f (2.4(c)), (r∘f)_j = r_(f(j)) is a permutation similarity f*X → f*Y, and f*h_r = h_(r∘f). If (C, D) multiplies into E and r, s are permutation similarities for C and D, then r × s : X ⊠ X′ → Y ⊠ Y′ is one, and h_r ⊠ h_s = h_(r×s).

(c) Over a semiring, A ⊗ B reindexed by (x, y) ↦ (y, x) is B ⊗ A when the entries of A commute with those of B; A ⊗ (1) and (1) ⊗ A, reindexed by (x, ∗) ↦ x and (∗, x) ↦ x, are A; and Mathlib `Matrix.kronecker_assoc` reassociates. They give natural permutation similarities:

- the swap X ⊠ Y → Y ⊠ X, when (C, D) and (D, C) multiply into E;
- the associativity (X ⊠ Y) ⊠ Z → X ⊠ (Y ⊠ Z), when (C, D) multiplies into D₁, (D₁, E) into T, (D, E) into D₂ and (C, D₂) into T;
- the units X ⊠ 1_D → id*X, when (C, D) multiplies into E, 1_D = F(1) in P(D) and E is compatible with C along the identity of I, and 1_C ⊠ Y → id*Y, when E is compatible with D.

Reindexing: if (C, D) multiplies into E, p : J → I, the ideals C′, D′ and E′ are compatible with C, D and E along p, and (C′, D′) multiplies into E′, then p*(X ⊠ Y) = p*X ⊠ p*Y and p*(f ⊠ g) = p*f ⊠ p*g. By (b), coherence reduces to identities of bijections of indices. In particular, if (C, C) multiplies into C, then for idempotents X, Y, Z and W modulo C, with α the associativity similarity, the pentagon holds:

    h_α(X, Y, Z ⊠ W) ∘ h_α(X ⊠ Y, Z, W) = (1_X ⊠ h_α(Y, Z, W)) ∘ h_α(X, Y ⊠ Z, W) ∘ (h_α(X, Y, Z) ⊠ 1_W).

In the form of 2.5(d): the swap is a comparison of ⊠ with the swapped product along identities, the associativity is an associativity constraint, the units are natural isomorphisms − ⊠ 1_D ≅ id* and 1_C ⊠ − ≅ id*, and reindexing is a comparison along p* with identity components.

Route. (a): P_r permutes columns by r and rows by r⁻¹ (Mathlib `Matrix.mul_submatrix_one`, `Matrix.one_submatrix_mul`) and is C-good as a 0/1 family (1.1). (b): u⁻¹∘f = e∘u⁻¹; in the square both sides equal v∘a; P_s·P_r = P_(s∘r) and P_id = 1; the entries give P_s·a = b·P_r; pullback and product have equal entries. (c): entrywise, the swap using commuting entries (2.5(b)); naturality by the square criterion; the pentagon because, by h_s∘h_r = h_(s∘r) and 1_X ⊠ h_α = h_(id×α), both composites are h of the same bijection (((x, y), z), w) ↦ (x, (y, (z, w))).

*Needs:* §§1.1–1.3, 2.4 and 2.5; Mathlib `Matrix.reindex`, `Matrix.kronecker_assoc`, `Matrix.mul_submatrix_one`, `Matrix.one_submatrix_mul`.

**Checks.**

- On X = (2, diag(1, 0)) and Y = (2, diag(0, 1)) over ℚ with the zero ideal, the transposition r of {1, 2} is a permutation similarity, and h_r : X → Y is represented by e_Y·P_r = P_r·e_X = [[0, 0], [1, 0]].
- Permutation similarity is finer than isomorphism: over ℚ, e = [[1, 1], [0, 0]] and e′ = [[1, 0], [1, 0]] are idempotents of rank one, so (2, e) ≅ (2, e′) in Idem(ℚ) (3.7), but neither permutation of {1, 2} carries e to e′ (the transposition gives [[0, 0], [1, 1]]).
- The swap needs commuting entries: over the quaternions, (i) ⊗ (j) = (k) is its own reindexing by the swap, while (j) ⊗ (i) = (−k).

Status: definitions; T1; the Karoubi-envelope statements of (b) and the swap and unit identities of (c) are general statements. Locator: OAI26lib, Log/Relabel.lean (Relabel, refl, trans, symm, perm, good_perm, hom, square, hom_comp, iso, pull, pull_hom, kron, kron_hom, braid, braid_natural, assoc, assoc_natural, runit, runit_natural, lunit, lunit_natural, reindex_map); Log/Kronecker/KronBiAdd.lean (biSwap, biAssoc, biRUnit, biLUnit, biReindex). The pentagon has no declaration there; its route is the one above.

### Examples

Over ℚ and one index, with the zero ideal of the size control in which every matrix is good, let X = (2, diag(1, 0)). Then X ⊠ X = (2 × 2, diag(1, 0, 0, 0)), with the pairs ordered (1, 1), (1, 2), (2, 1), (2, 2); X ⊠ F(1) = (2 × 1, diag(1, 0)), which the unit similarity (x, ∗) ↦ x carries to X. For the reindexing f : {∗} → {1, 2}, f(∗) = 2, of a family over two indices, f*(X ⊠ Y) = f*X ⊠ f*Y is the product of the second components.

### Dependencies

2.4 needs 1.1 and 1.2. 2.5 needs 1.1 and 1.2, Tau Ceti's descent of bifunctors to ideal quotients and its mixed product of Kronecker products. 2.6 needs 1.1–1.3, 2.4 and 2.5.

## Layer 3: Subring supports and coefficient comparisons

Idempotent matrices over one ring and their identification with finitely generated projective right modules, objects and arrows supported in a subring, change of rings, commuting subrings, evaluation at an index, and the comparison of arrows along the entrywise map of a ring homomorphism.

### 3.7 Idempotent matrices over a ring, supports in a subring, change of ring, evaluation

Let R be a ring.

(a) Define Idem(R) as P(C) of 1.2 for the zero ideal C of the size control on R over one index in which every shape is allowed and every matrix is good. Its objects are X = (n_X, p_X) with p_X a square matrix on the shape n_X and p_X·p_X = p_X; its arrows X → Y are the matrices a with a·p_X = a = p_Y·a, composed by the product; and 1_X = p_X. (Deduction.) F(n) = (n, 1) is free on n. (Deduction.) By 1.2(b), Idem(R) is equivalent to the Karoubi envelope of Mathlib `CategoryTheory.Mat_` over the one-object category of R, by a ↦ its transpose: Mat_ indexes a matrix by source before target, and the one-object category composes in reverse (Mathlib `CategoryTheory.SingleObj.comp_as_mul`). Tau Ceti has this correspondence as `CategoryTheory.Mat_.singleObjHomEquiv`, with the arrows of the envelope given by matrices through `CategoryTheory.Idempotents.Karoubi.homOfMatrix`. That envelope is equivalent to the finitely generated projective modules over the one-object category (Tau Ceti `TauCeti.ModCat.nonempty_projEquivKaroubiMat`, for the module category `TauCeti.ModCat`), that is, to the finitely generated projective right R-modules (deduction: m·r = M(r)(m), composition being reversed; Tau Ceti's category of them is `TauCeti.FiniteProjectiveRight`). (Deduction.) Explicitly, X corresponds to its arrows F(1) → X: the columns v on n_X with p_X·v = v, acted on by r through v·r. This is the image of p_X, and Rⁿ for X = F(n). It is an equivalence because the arrows F(m) → F(n) are exactly the module maps Rᵐ → Rⁿ, X is the retract of F(n_X) cut out by p_X, and every finitely generated projective right module is a retract of some Rⁿ (Tau Ceti `TauCeti.FiniteProjectiveRight.exists_biprod_iso_free`; Weibel, The K-book, Chapter I, 2.1.2, pp. 7–8, and Chapter II, Example 7.3.1, p. 63). (Deduction.) X ≅ Y exactly when p_X and p_Y are equivalent idempotents (Tau Ceti `Matrix.IdempotentEquivalent`, through `CategoryTheory.Idempotents.Karoubi.nonempty_iso_iff_idempotentEquivalent`), the two matrices x and y of the equivalence being mutually inverse arrows Y → X and X → Y.

(b) Supports. For a subring S of R, an object or arrow of Idem(R) is *over S* if its matrix has entries in S. The arrows over S contain 0 and are closed under composition, sum, difference and negation; 1_X is over S exactly when X is. They form Idem_S(R), the P(C) of the zero ideal of the size control whose good matrices are those with entries in S. Restriction of entries Idem_S(R) → Idem(S) and the inclusion back are additive and mutually inverse. General statement (lifts through subcategories; deduction): let B be a subcategory of a category A, given by a class of objects and a class of arrows between them that contains their identities and is closed under composition. A functor into A all of whose values on objects and arrows lie in B factors uniquely through B; an isomorphism of A between objects of B lies in B exactly when both its arrows do; and when A is preadditive and the arrows of B between any two of its objects form a subgroup, additive functors factor through B additively. The full case is Mathlib `CategoryTheory.ObjectProperty.lift`, and the iso clause for a wide subcategory is Mathlib `CategoryTheory.WideSubcategory.isoMk`. Instance: the forgetful functor Idem_S(R) → Idem(R) is additive and faithful, and for S ≤ T the inclusion Idem_S(R) → Idem_T(R) is additive and faithful and keeps underlying arrows; objects, arrows, isomorphisms whose two arrows are over S, and functors lift to Idem_S(R), additively.

(c) Change of ring. A ring homomorphism φ : R → R′ gives, entrywise, an additive functor φ_* : Idem(R) → Idem(R′) (Tau Ceti `IsIdempotentElem.matrix_map`, Mathlib `Matrix.map_mul`). On objects it is (deduction) extension of scalars: through (a), (n, p) is the projective right module of p, and extending scalars along φ turns it into that of φ(p) (Tau Ceti `TauCeti.FiniteProjectiveModules.extendScalarsOfIdempotentIso`). φ_* is faithful when φ is injective. If φ(S) ⊆ S′ for subrings S ≤ R and S′ ≤ R′, it gives likewise Idem_S(R) → Idem_S′(R′), commuting with the forgetful functors. A ring homomorphism ψ : S → S′ gives the additive composite Idem_S(R) → Idem(S) → Idem(S′) → Idem_S′(R′), faithful when ψ is injective.

(d) Commuting subrings. Subrings S and T of R *commute inside* a subring U if S ⊔ T ≤ U (Mathlib `sup_le_iff`) and S lies in the centralizer of T (Mathlib `Subring.centralizer`, `Subring.mem_centralizer_iff`). Then every element of S commutes with every element of T, and the condition is symmetric in S and T. The zero ideals of the size controls of (b) for S and T multiply into that for U (2.5(b)), and 2.5 gives ⊠ : Idem_S(R) × Idem_T(R) → Idem_U(R) by Kronecker products.

(e) Evaluation. For the zero ideal C of a size control over a family (R_i)_(i∈I) and an index i, evaluation ev_i : P(C) → Idem(R_i), X ↦ (n_X(i), e_X(i)) and a ↦ a_i, is an additive functor.

Route. (a) and (e): 1.2(c) for the zero ideal. (b): lifts keep shapes, matrices and entries; restriction satisfies the idempotent and side equations in S because the inclusion S → R is injective and respects matrix products (Mathlib `Matrix.map_mul`). (c): Mathlib `Matrix.map_mul`; injectivity entrywise; the supported functor is the lift of (b) of the forgetful functor followed by φ_*. (d): 2.5(b); products of elements of S and of T lie in U; Kronecker products of zero families vanish.

*Needs:* §§1.1, 1.2, 2.4 and 2.5; Mathlib `Matrix.map_mul`, `CategoryTheory.Mat_`, `CategoryTheory.SingleObj.comp_as_mul`, `CategoryTheory.ObjectProperty.lift`, `CategoryTheory.WideSubcategory.isoMk`, `Subring.centralizer`, `Subring.mem_centralizer_iff`, `sup_le_iff`; Tau Ceti `TauCeti.ModCat`, `TauCeti.ModCat.nonempty_projEquivKaroubiMat`, `CategoryTheory.Mat_.singleObjHomEquiv`, `CategoryTheory.Idempotents.Karoubi.homOfMatrix`, `CategoryTheory.Idempotents.Karoubi.nonempty_iso_iff_idempotentEquivalent`, `Matrix.IdempotentEquivalent`, `IsIdempotentElem.matrix_map`, `TauCeti.FiniteProjectiveRight`, `TauCeti.FiniteProjectiveRight.exists_biprod_iso_free`, `TauCeti.FiniteProjectiveModules.extendScalarsOfIdempotentIso`.

**Checks.**

- In Idem(ℤ), X = (2, diag(1, 0)) ≅ F(1): x = (1, 0)ᵀ and y = (1, 0) satisfy x·y = diag(1, 0), y·x = (1) and the four side conditions, so they are mutually inverse arrows F(1) → X and X → F(1).
- Right, not left, modules: over the quaternions, the columns of F(1) with v·r satisfy (v·i)·j = v·(ij) = v·k, a right action, whereas v ↦ r·v gives j·(i·v) = −k·v ≠ (ij)·v. So the identification of (a) must use v·r.
- Being over S is a property of the presenting matrix, not of the isomorphism class: over R = ℚ and S = ℤ, X = (2, [[1, 1/2], [0, 0]]) is idempotent and not over ℤ, yet X ≅ F(1) (through x = (1, 0)ᵀ and y = (1, 1/2)), which is over ℤ.
- Change of ring along the non-injective φ : ℤ → 𝔽₂ is not faithful: the arrow (2) of F(1) goes to 0.
- In the quaternions, the subrings ℝ[i] and ℝ[j] do not commute (ji = −ij ≠ ij), so they commute inside no subring U.

Status: definitions; T1. Locator: OAI26lib, Log/ControlRaw.lean (Bounds.any, Raw, Proj.Hom.matrix, Proj.over, Proj.Hom.over and its closure laws over.comp, over.zero, over.add, over.neg, over.sub, over.id, eval); Log/RawOver.lean (baseChange, faithful_baseChange, RawOver, forget, lift, liftHom, liftIso, enlarge, liftFunctor, restrict, equiv, map, faithful_map, kronecker); Log/VPTensor.lean (Cross, Cross.swap, Cross.kron).

### 3.8 Arrows related by the entrywise map of a ring homomorphism

Let φ : R → R′ be a ring homomorphism.

(a) A matrix a′ over R′ lies in the graph of the entrywise matrix map of φ at a matrix a over R (Mathlib `Matrix.map`, `Function.graph`) when both have the same row and column shapes and a′ is φ applied entrywise to a. For arrows f : X → Y of Idem(R) and f′ : X′ → Y′ of Idem(R′), write f ↦_φ f′ when the matrix of f′ lies in this graph at that of f. Then n_X = n_X′ and n_Y = n_Y′, and projectors compare through 1_X ↦_φ 1_X′. The graph is compatible with reindexing rows and columns by the same maps on both sides (a deduction from Mathlib `Matrix.submatrix_map`), with Kronecker products (Tau Ceti `Matrix.map_kronecker`, and Mathlib `Matrix.kroneckerMap_submatrix_submatrix` for their reindexings), with identity matrices (φ(0) = 0 and φ(1) = 1) and with products (Mathlib `Matrix.map_mul`), and it carries entries in S to entries in S′ when φ(S) ⊆ S′. For arrows of Idem_S(R) and Idem_S′(R′) the relation is that of the underlying arrows.

(b) Prove: for given objects, at most one f′ has f ↦_φ f′; f ↦_φ φ_*f and 1_X ↦_φ 1 of φ_*X; the relation is compatible with composition; and if φ(S) ⊆ S′, f′ is over S′ when f is over S. Suppose 1_X ↦_φ 1_X′ and 1_Y ↦_φ 1_Y′. Then every f : X → Y has an f′ : X′ → Y′ with f ↦_φ f′; if f is an isomorphism, so is f′, and f⁻¹ ↦_φ (f′)⁻¹; and for permutation similarities r : X → Y and r′ : X′ → Y′ with the same bijections, h_r ↦_φ h_r′. For supported arrows: the relation persists after enlarging S and S′; the identity of F(1) in Idem_S(R) goes to that in Idem_S′(R′); for subrings S and T commuting inside U in R, and S′ and T′ commuting inside U′ in R′ (3.7(d)), f ↦_φ f′ and g ↦_φ g′ give f ⊠ g ↦_φ f′ ⊠ g′, so 1_X ↦_φ 1_X′ and 1_V ↦_φ 1_V′ give 1_(X⊠V) ↦_φ 1_(X′⊠V′); and when φ(S) ⊆ S′, f ↦_φ φ_*f and 1_X ↦_φ 1 of φ_*X hold for the supported change of coefficients.

Route. Given the two identities, φ(f)·p_X′ = φ(f·p_X) = φ(f) = p_Y′·φ(f), so φ(f) is an arrow X′ → Y′, and the unique one related to f. The image of f⁻¹ is a two-sided inverse of f′ by compatibility with composition and uniqueness. For h_r: the entries of p_Y with columns reindexed. Kronecker products: products of entries.

*Needs:* §§2.5, 2.6 and 3.7; Mathlib `Matrix.map`, `Function.graph`, `Matrix.submatrix_map`, `Matrix.kroneckerMap_submatrix_submatrix`, `Matrix.map_mul`; Tau Ceti `Matrix.map_kronecker`.

**Checks.**

- The hypothesis 1_X ↦_φ 1_X′ cannot be dropped: for φ : ℤ → 𝔽₂, X = F(1) and X′ = (1, (0)), the arrow 1_X = (1) has image (1), which is not an arrow X′ → X′, because (1)·(0) ≠ (1).
- Along φ : ℤ → 𝔽₂ with X = X′ = F(1), the arrow (3) of F(1) is related to (1) and to nothing else.

Status: definitions; T1. Locator: OAI26lib, Log/Entrywise.lean (Entrywise, graph, eq, unique, mul, one, over, reCol, kronMatrix, kron; Sent for Idem(R) with unique, graph, obj, comp, relabel, iso, inv_sent; Sent for supported arrows with unique, graph, obj, comp, enlarge, relabel, one, kron).

### Examples

Over R = ℚ with S = ℤ: X = (2, diag(1, 0)) lies in Idem_ℤ(ℚ), and restriction of entries identifies it with the object (2, diag(1, 0)) of Idem(ℤ). For S = T = U = ℚ, which commute inside ℚ, X ⊠ X = (2 × 2, diag(1, 0, 0, 0)). For the reduction φ : ℤ → 𝔽₂, φ_* sends (2, [[1, 2], [0, 0]]) to (2, diag(1, 0)), and the identity of the first is related to the identity of the second.

### Dependencies

3.7 needs 1.1, 1.2, 2.4 and 2.5, and Tau Ceti's matrices-as-envelope, projective modules and extension of scalars. 3.8 needs 2.5, 2.6 and 3.7.

## Layer 4: Budgets, tame structures, matrix functions and local nets of subrings

Budgets with their sizes, domination and bumps, shape families that fit a budget, tame structures on a ring with the good matrix families they define, faithful normalized product-bounded matrix functions with the completeness of a tame structure, and local nets of subrings.

### 4.9 Budgets and fitting shape families

Index sets are types of the universe w of the Conventions. ℓ and sc are those of the Conventions of GrowthBoundsAndRankEstimatesForDepthMatrices, as are allowances and growth classes (its 1.1(a) and (b)), moderate size at a scale (its 1.2) and bounds over finite fibres and finite covers (its 1.3(a) and (d)). A family f is *moderate for* a budget b = (v, T) when it is of moderate size in v at scale T, that is, when ℓ(f)/sc(T) is polynomially bounded in v. Uniform bounds use Mathlib `Asymptotics.isBigO_top`, `Asymptotics.IsBigO.comp_tendsto`, `Asymptotics.IsBigO.add` and `Asymptotics.IsBigO.mul`, and cardinalities of disjoint unions Mathlib `Nat.card_sigma`.

(a) Define a *budget* on I as a pair b = (v, T) of real functions on I, with *size* u_b = sc(T)·(1 + |v|). For r : J → I, b∘r = (v∘r, T∘r). The *basic budget* of w : I → ℝ is (w, 0). The *bump* of b is the budget b⁺ on I × ℕ with v(i, j) = |v_i| + j and T(i, j) = T_i. Say b ≤ b′ (*domination*) when v, sc(T)/sc(T′) and sc(T′)/sc(T) are polynomially bounded in v′. A shape family n *fits* b when i ↦ card n_i is moderate for b.

(b) Prove: 1 ≤ u_b, sc(T) ≤ u_b and 1 + |v| ≤ u_b; v and sc(T) are linearly bounded in u_b. If ℓ∘f is linearly bounded in u_b, then f is moderate for b; if f is moderate for b, then ℓ∘f is polynomially bounded in u_b. For the basic budget, u = 1 + |w|; the size of b⁺ at (i, j) is u_b(i) + sc(T_i)·j.

(c) Prove: ≤ is a preorder on budgets on I, and b ≤ b′ implies b∘r ≤ b′∘r. If T = T′ and v is polynomially bounded in v′, then b ≤ b′. If b ≤ b′, then u_b/sc(T′) is polynomially bounded in v′, and u_b in u_b′. b∘pr₁ ≤ b⁺, and pr₂ is linearly bounded in the v of b⁺. For r : J → I × ℕ and a budget c on J: if b∘pr₁∘r ≤ c and pr₂∘r is polynomially bounded in the v of c, then b⁺∘r ≤ c.

(d) Prove: constant shape families fit every budget. If n fits b, then n fits every b′ ≥ b, n∘r fits c whenever b∘r ≤ c, and every m with card m_i ≤ card n_i for all i fits b. If m and n fit b, so do m + n and m·n. If m fits b and a shape family w on the pairs (i, x), x ∈ m_i, fits b∘pr₁, then i ↦ the disjoint union over x ∈ m_i of the w(i, x) fits b. A shape family fits b if its restrictions to the members of a finite cover of I fit the restricted budgets.

Route. (b): sc ≥ 1, sc(0) = 1 and |v_i| + j ≥ 0. Forward, with the allowance C·(2 + x⁺), as 1 + u_b ≤ sc(T)·(2 + |v|); converse: ℓ(f) = (ℓ(f)/sc(T))·sc(T), the first factor polynomial in v, hence in u_b, the second linear in u_b. (c): the ratio is 1 for equal scales; precomposition (GrowthBoundsAndRankEstimatesForDepthMatrices 1.1(b)(ii)); transitivity chains the bounds through v′ and the scale ratios through T′; u_b/sc(T′) = (sc(T)/sc(T′))·(1 + |v|), and multiplying by sc(T′), with v′ and sc(T′) linear in u_b′, bounds u_b; |v_i| and j are at most |v_i| + j; for b⁺∘r add the two bounds, the scale ratios being unchanged. (d): the closure rules of GrowthBoundsAndRankEstimatesForDepthMatrices 1.2(b) and 1.2(c) for cardinalities, precomposition followed by passage to c, and its 1.3(a) and 1.3(d).

*Needs:* GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, GrowthBoundsAndRankEstimatesForDepthMatrices 1.2, GrowthBoundsAndRankEstimatesForDepthMatrices 1.3; Mathlib `Asymptotics.isBigO_top`, `Asymptotics.IsBigO.comp_tendsto`, `Asymptotics.IsBigO.add`, `Asymptotics.IsBigO.mul`, `Nat.card_sigma`.

**Checks.**

- For v_i = −2 and T_i = 3 on one index, u_b = 3·3 = 9, and the basic budget of w = −2 has u = 3. A size written with v in place of |v| would give 3·(1 − 2) = −3 < 1.
- The scale ratio is bounded both ways: on I = ℕ, the budgets (v, 0) and (v, T′) with v_i = i and T′_i = i dominate each other, while with v = 0 they are incomparable, because sc(T′_i)/sc(0) = max(1, i) is not bounded.
- On I = ℕ with v_i = i and T = 0, the shape family of sizes 2^i fits b, and that of sizes 2^(2^i) does not; the latter fits (v, T′) with T′_i = 2^i, for which ℓ(2^(2^i))/sc(T′_i) stays below log 2 + 1.

Status: definitions; T1. Locator: OAI26lib, Log/LogDefs.lean (Budget, basic, u, comp, bump, Le, Fits); Log/Basic.lean (one_le_u, scale_le_u, v_le_u, v_lin, scale_lin, scaledModerate_of_expLin, moderate, basic_u, bump_u, Le.of_same_scale, Le.refl, Le.trans, Le.comp, Le.u_ratio, Le.size, le_bump, bump_bound, bump_le, and the rules for fitting: const, mono, comp, reindex, of_le, add, mul, sigma, cover).

### 4.10 Tame structures and good matrix families

Let R be a ring.

(a) Define a *tame structure* L on R (the tame families of the manuscripts, compared after the layers) as an assignment, to each budget b on an index set I, of a set of families I → R called *tame for b*, such that:

- (i) every {0, 1}-valued family is tame;
- (ii) x − y and x·y are tame for b when x and y are;
- (iii) if x is tame for b, r : J → I and b∘r ≤ c, then x∘r is tame for c;
- (iv) if n_i (i ∈ I) are shapes with i ↦ card n_i moderate for b, and x(i, t), t ∈ n_i, is tame for b∘pr₁ as a family on the pairs (i, t), then i ↦ Σ_t x(i, t) is tame for b;
- (v) if n : I → ℕ is polynomially bounded in v and x(i, t), t < n_i, is tame for b∘pr₁, then the ordered product i ↦ x(i, 0)⋯x(i, n_i − 1), the empty product being 1, is tame for b.

(b) Prove: the families tame for b form a subring of R^I containing the {0, 1}-valued ones; with x and y it contains the family equal to x on A and to y off A, for every A ⊆ I. A family tame for b is tame for every b′ ≥ b. Write b|A for the restriction of b to A ⊆ I. Tame for b are: the extension by zero of a family on A tame for b|A; a family tame for b|A_k on each member A_k of a finite cover of I; and i ↦ f(i)·1 for f : I → ℤ moderate for b.

(c) For shape families m and n over I, say a ∈ M(m, n) over the constant family R is *good for b* when m and n fit b and (i, x, y) ↦ a_i(x, y) is tame for b∘pr₁. Prove the entry test: a is good for b exactly when m and n fit b and j ↦ a_(r(j))(x_j, y_j) is tame for b∘r for all r : J → I, x_j ∈ m_(r(j)) and y_j ∈ n_(r(j)). Prove that the following are good: the 0/1 families of fitting shapes; r*a for c, when a is good for b and b∘r ≤ c; −a, a + a′, a − a′, a·a′ and a ⊗ a′ for good a and a′; and a family good for b|A_k on each member A_k of a finite cover of I.

(d) For subrings S_i of R, the shape families fitting b and the families good for b with entries a_i in S_i form a size control on the constant family R (1.1(a)); C(L, b, S) denotes its zero ideal.

Route. (b): the subring from (i), (ii) and Mathlib `Subring.mk'`, `Subring.sum_mem`; the selection is y + χ_A·(x − y); monotonicity is (iii) with r the identity; zero extension is (iv) with n_i a point on A and empty off A, so that card n_i ≤ 1 is moderate for b and the summands on the disjoint union of the n_i are tame by (iii) along its identification with A; covers: choose k(i) with i ∈ A_(k(i)) and sum over k the zero extensions of the restrictions to {k(i) = k}; integers: (iv) with card n_i = |f(i)| and a sign selection. (c): the entry test is (iii) along j ↦ (r(j), x_j, y_j), and conversely J is the set of triples; through it, products by (ii), (iv) and 4.9(d); Kronecker products by (ii) and 4.9(d); covers by 4.9(d) and (b) on preimages under r; reindexing by (iii) and 4.9(d); 0/1 families by (i); ring operations by (b). (d): (c), 4.9(d) and Mathlib `Subring.sum_mem`.

*Needs:* §§1.1, 2.5 and 4.9; GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, GrowthBoundsAndRankEstimatesForDepthMatrices 1.2, GrowthBoundsAndRankEstimatesForDepthMatrices 1.3; Mathlib `Subring.mk'`, `Subring.sum_mem`.

**Checks.**

- On ℤ, "x is tame for b when x is of moderate size in v at scale T" is a tame structure: (i) holds by a constant bound, (ii) by the closure rules of GrowthBoundsAndRankEstimatesForDepthMatrices 1.2(b), through ℓ(xy) ≤ ℓ(x) + ℓ(y), (iii) by its 1.2(b) for reindexing and 1.2(c) for the change of budget, (iv) by its 1.3(a) at scale T, and (v) by its 1.3(b) at scale T.
- Rule (v) cannot ask only for moderate n: for the structure above with T = 1 and v_i = i, the product of n_i = ⌈exp(i)⌉ factors 2 has ℓ about exp(i)·log 2, not polynomial in i, although n is of moderate size.
- "Only the {0, 1}-valued families are tame" is not a tame structure on ℤ, since 0 − 1 = −1 must be tame by (ii); "every family is tame" is one, since each rule concludes only that some family is tame.
- For the structure of the first Check, the 1 × 1 family a_i = (2^(2^i)) on ℕ is not good for the basic budget of v_i = i, and it is good for (v, T) with T_i = 2^i.

Status: definitions; T1. Locator: OAI26lib, Log/LogDefs.lean (Plot, Plot.Good); Log/Basic.lean (the rules for tame families: zero, one, reindex, mono, congr, sub, mul, neg, add, finiteSum, extendZero, cover, ite, sum, natCast, intCast; for good families: bit, entry_reindex, entry, reindex, mono, neg, add, sub, test, mul, cover); Log/VPTensor.lean (Plot.Good.kron); Log/Virtual.lean (bounds, ctrl).

### 4.11 Matrix functions, completeness and local nets of subrings

(a) Define a *faithful normalized product-bounded matrix function* on a ring R as a function ν from the matrices over R, whose index sets are finite types of the lowest universe, to [0, ∞) with ν(x) = 0 exactly when x = 0, ν(x + y) ≤ ν(x) + ν(y), ν(x·y) ≤ ν(x), ν(x·y) ≤ ν(y), and value 1 at the 1 × 1 identity. Unlike a Sylvester matrix rank function, no additivity on block diagonal sums is required, while vanishing only at 0 is. For s ∈ R, ν(s) is the value at the 1 × 1 matrix (s). General statement (domination by inner rank; deduction): over any ring, if a function ν on matrices has ν(0) = 0, is subadditive, is bounded on products by each factor, and is 1 at the 1 × 1 identity, then ν(A) ≤ k whenever A = B·C with an inner index set of k elements. (Deduction.) Writing x = 1·x = x·1, ν(x) ≤ min(card m, card n) for x of shape m × n.

(b) A subset of R is *ν-closed* if it is sequentially closed (Mathlib `IsSeqClosed`) for d(s, x) = ν(s − x). (Deduction.) s ↦ ν(s) is an additive group norm on R (Mathlib `AddGroupNorm`), d is the metric of the normed group it induces (Mathlib `AddGroupNorm.toNormedAddCommGroup`), and a sequence converges exactly when its distances to the limit tend to zero (Mathlib `tendsto_iff_dist_tendsto_zero`).

(c) A tame structure L on R is *complete for ν* if, for every budget b = (v, T) on an index set I and every x : I × ℕ → R tame for b⁺ with ν(x(i, j + 1) − x(i, j)) ≤ exp(−sc(T_i)·j) for all i and j, there is y : I → R tame for b with ν(x(i, j) − y_i) → 0 as j → ∞, for every i.

(d) A *local net of subrings* on R with label set A, of any universe (the subring form of an isotonic local net over the subsets of A, with disjointness as the orthogonality relation), assigns to each s ⊆ A a subring R_s of R, with R_s ≤ R_t for s ⊆ t and every element of R_s commuting with every element of R_t when s ∩ t = ∅. (Deduction.) For disjoint s and t and u ⊇ s ∪ t, R_s and R_t commute inside R_u (3.7(d)).

Route (deductions). (a): A = Σ_t B_t·(1)·C_t over the inner indices t, with B_t the t-th column of B and C_t the t-th row of C; each term has value at most ν((1)) = 1 by the product bounds; the sum is empty when k = 0. (b): ν vanishes only at 0; ν(−s) = ν(s) by products with −1; subadditivity. (d): monotonicity.

*Needs:* §§3.7, 4.9 and 4.10; Mathlib `IsSeqClosed`, `tendsto_iff_dist_tendsto_zero`, `AddGroupNorm`, `AddGroupNorm.toNormedAddCommGroup`.

**Checks.**

- The rank of matrices over a field K is such a function. Its value at a scalar is 0 at 0 and 1 elsewhere, so the metric of (b) is the discrete one and every subset of K is ν-closed.
- ν(x) = min(1, rank x) over a field is also one (it vanishes only at 0, is subadditive, is not increased by products and is 1 at (1)), but ν(diag(1, 1)) = 1 ≠ 2: matrix functions need not be additive on block sums, so they are more general than Sylvester rank functions.
- The zero ring has no matrix function: its 1 × 1 identity is the zero matrix, whose value would be both 0 and 1.
- The tame structure of the first Check of 4.10 on ℤ is complete for the rank over ℚ: an increment bounded by exp(−sc(T_i)·j) < 1 for j ≥ 1 vanishes, so x(i, j) = x(i, 1) for j ≥ 1, and y_i = x(i, 1) is tame for b by rule (iii) along i ↦ (i, 1).
- Since ∅ is disjoint from every subset of A, itself included, R_∅ commutes with every R_t; so R_∅ is a commutative subring contained in the centre of R_A.

Status: definitions; T1 for the deductions; domination by inner rank in (a) is a general statement. Locator: OAI26lib, Log/LogDefs.lean (Rank, Rank.scalar, Rank.Closed, Complete); Log/Support.lean (Support).

### Examples

For the moderate-size structure on ℤ of the first Check of 4.10 and the basic budget b of v_i = i on ℕ: the family 2^i is tame for b, the family 2^(2^i) is not; the 2 × 2 family [[1, 2^i], [0, 1]] is good for b, with fitting constant shapes; and with S_i = ℤ, the good families of the size control of 4.10(d) are the integer matrix families of fitting shapes whose entries are of moderate size in i, uniformly over the entries. The rank over ℚ is a matrix function for which this structure is complete, and s ↦ ℤ for every s ⊆ A is a local net of subrings on ℤ.

### Dependencies

4.9 needs GrowthBoundsAndRankEstimatesForDepthMatrices 1.1, GrowthBoundsAndRankEstimatesForDepthMatrices 1.2 and GrowthBoundsAndRankEstimatesForDepthMatrices 1.3, and Mathlib's Landau relations. 4.10 needs 1.1, 2.5 and 4.9 and the same sections of GrowthBoundsAndRankEstimatesForDepthMatrices. 4.11 needs 3.7, 4.9 and 4.10.

## Layer 5: Licensed projective families

Finite dual bases and the matrices of arrows in them, licensed projective families with their arrows, pullbacks and concrete objects, the equivalence with idempotents modulo the zero ideal, and tensor products over commuting supports.

### 5.12 Finite dual bases and matrices of arrows

From here on R is one ring.

(a) Define a *finite dual basis* α of an object X of Idem(R) as a shape n_α with arrows ι_α : X → F(n_α) and π_α : F(n_α) → X such that π_α∘ι_α = 1_X (a retract in the sense of Mathlib `CategoryTheory.Retract`). Through 3.7(a) it is a splitting X → Rⁿ → X of 1_X, and every finitely generated projective right module has one (Tau Ceti `TauCeti.FiniteProjectiveRight.exists_biprod_iso_free`). It is *over* a subring S when ι_α and π_α are. General statement (corner description; deduction): in any category, let p_X∘i_X = 1_X and p_Y∘i_Y = 1_Y exhibit X as a retract of A_X and Y as a retract of A_Y, and let E_X = i_X∘p_X and E_Y = i_Y∘p_Y. Then f ↦ i_Y∘f∘p_X is a bijection from the arrows X → Y onto the arrows a : A_X → A_Y with E_Y∘a∘E_X = a, with inverse a ↦ p_Y∘a∘i_X; it preserves composition through any retract of the middle object and, in a preadditive category, sums. For f : X → Y and dual bases α of X and β of Y, define mat_(α,β)(f) as the matrix of ι_β∘f∘π_α, with rows n_β and columns n_α. Hence mat_(α,γ)(g∘f) = mat_(β,γ)(g)·mat_(α,β)(f) for every dual basis β of the middle object, and mat_(α,β) is additive; for families, index by index.

(b) The *tautological* dual basis τ_X has shape n_X and both arrows with matrix p_X. It is over S exactly when X is, and mat_(τ_X,τ_Y)(f) is the matrix of f.

(c) For a dual basis α of X put e_α = mat_(α,α)(1_X) = ι_α·π_α. General statement (uniqueness of splittings; deduction): in any category, if p∘i = 1 then i∘p is idempotent; if (i, p) and (j, q) split the same idempotent through A and A′, then q∘i and p∘j are mutually inverse isomorphisms. Instance: splitting e_α through X_α = (n_α, e_α) by the arrows with matrix e_α gives mutually inverse isomorphisms u_α : X → X_α and v_α : X_α → X with the matrices of ι_α and π_α, and mat_(α,τ)(u_α) = e_α = mat_(τ,α)(v_α) for τ = τ_(X_α).

Route. (a): cancel p∘i = 1; composition is the matrix product (3.7(a)). (b): 1.3(a) and p_Y·f·p_X = f. (c): insert p∘i = 1; q∘i∘p∘j = q∘j∘q∘j = 1. Instance: e_α·ι_α = ι_α and π_α·e_α = π_α, by π_α∘ι_α = 1_X.

*Needs:* §§1.3 and 3.7; Mathlib `CategoryTheory.Retract`; Tau Ceti `TauCeti.FiniteProjectiveRight.exists_biprod_iso_free`.

**Checks.**

- Dual bases are not unique, and e_α need not be the presenting matrix: for X = F(1) over ℚ, the dual basis β with n_β = {1, 2}, ι_β = (1, 1)ᵀ and π_β = (1, 0) has π_β·ι_β = (1) and e_β = [[1, 0], [1, 0]], while e_τ = (1); and mat_(τ,β)(1) = (1, 1)ᵀ.
- For every arrow f : X → Y, mat_(τ_X,τ_Y)(f) = p_Y·f·p_X = f: the tautological dual bases read arrows as their own matrices.

Status: definitions; T1; the corner description in (a) and the uniqueness of splittings in (c) are each a general statement. Locator: OAI26lib, Log/VP.lean (standard, Presentation, over, encode, encode_comp, encode_zero, encode_add, encode_neg, encode_sub, present; taut, taut_over, taut_encode); Log/Virtual.lean (matrix, matrix_idem, change, iso, encode_iso_hom, encode_iso_inv).

### 5.13 Licensed projective families

Let L be a tame structure on R, b a budget on I and S = (S_i)_(i∈I) a family of subrings of R.

(a) Define a *licensed projective family* for (L, b, S) (the projective families of the manuscripts) as a family X = (X_i) of objects of Idem(R) with X_i over S_i, together with sets Lic_X(r, c), for r : J → I and budgets c on J with b∘r ≤ c, of families (α_j)_(j∈J) of finite dual bases of the X_(r(j)), such that:

- (L1) Lic_X = Lic_X(id, b) is nonempty;
- (L2) α ∈ Lic_X(r, c) implies that every α_j is over S_(r(j));
- (L3) α, β ∈ Lic_X(r, c) imply that mat_(α_j,β_j)(1) is good for c;
- (L4) α ∈ Lic_X(r, c), s : K → J and a budget d on K with c∘s ≤ d imply α∘s ∈ Lic_X(r∘s, d).

No saturation is asked. The shapes of α ∈ Lic_X fit b; by the same argument (deduction), the shapes of α ∈ Lic_X(r, c) fit c.

(b) Arrows. A family f = (f_i : X_i → Y_i) of arrows of Idem(R) is *good* if mat_(α,β)(f) is good for b for all α ∈ Lic_X and β ∈ Lic_Y; one pair suffices. Good families are closed under identities, composites, 0, + and −. The arrows X → Y are the good f with every f_i over S_i; index by index they form a preadditive category V(L, b, S), and evaluation at i is an additive functor to Idem_(S_i)(R).

(c) Pullback. For r : J → I, a budget c on J with b∘r ≤ c and subrings T_j ⊇ S_(r(j)), put r*X = (X_(r(j))), Lic_(r*X)(s, d) = Lic_X(r∘s, d) and r*f = (f_(r(j))). This is an additive functor V(L, b, S) → V(L, c, T) with Lic_(r*X) = Lic_X(r, c), and pullbacks compose as an equality of functors. Instances: reindexing (c = b∘r and T = S∘r), larger supports, and budgets b′ ≥ b. A family f is good if it is good on each member of a finite cover of I.

(d) One family of dual bases. For objects X_i of Idem(R) and finite dual bases α_i of X_i over S_i with mat_(α_i,α_i)(1) good for b, Lic_X(r, c) = {α∘r} gives an object X. Call X *concrete* if (τ_(X_i)) ∈ Lic_X; the concrete constructor takes α = τ, for X_i over S_i with projectors good for b, and builds F(m) and the functor Φ of 5.14. For concrete X and Y, f is good exactly when its matrices are good for b, and the projectors are good for b. F(m) = (F(m_i)), for m fitting b, is concrete.

Route. (a): (L3) with β = α. (b): identities by (L3); composites by mat(g∘f) = mat(g)·mat(f) through some β ∈ Lic_Y (L1), 5.12(a) and 4.10(c); one pair suffices after multiplying by the matrices of 1; 0 has matrix 0, good for b because the shapes of α and β fit b ((a), 4.10(c)); ± by additivity of mat; supports by 3.7(b). (c): 4.9(c) and (L4); r*f by the pair (α∘r, β∘r) and 4.10(c); covers by 4.10(c) and (L4). (d): the projector is the product of the matrices of the α_i; (L3); free objects by 4.10(c); concreteness by 5.12(b).

*Needs:* §§3.7, 4.9, 4.10 and 5.12.

**Checks.**

- No saturation: for X = F(1) over I = {∗} with Lic_X(r, c) = {τ∘r}, the dual basis β of the first Check of 5.12 has mat_(τ,β)(1) = (1, 1)ᵀ, a 0/1 matrix good for every budget, yet β is not licensed.
- Condition (L1) is what makes goodness a condition: for a family with no licence at all, every family of arrows out of it would pass the test of (b) vacuously.
- Over the empty index set, V(L, b, S) has exactly one object, the empty family, whose only licence family is the empty one, and one arrow.

Status: definitions; T1. Locator: OAI26lib, Log/VP.lean (VP, Licensed, fits, Good, id, comp, test, zero, add, neg, sub, Hom, eval; pullObj, Good.pull, pull, pull_licensed, reindex, enlarge, relax, reparam, Good.cover; ofPresentation, concrete, IsConcrete, good_iff_concrete, IsConcrete.good, free, free_isConcrete); Log/VPTensor.lean (evalOver).

### 5.14 Equivalence with idempotents modulo the zero ideal

Let L, b and S be as in 5.13, and let C be the zero ideal of a size control on the constant family R over I whose good families are exactly the families good for b with entries a_i in S_i (the size control of 4.10(d), with its zero ideal C(L, b, S), is one).

(a) Prove that Φ : P(C) → V(L, b, S), sending X to the concrete object ((n_X(i), e_X(i)))_i and an arrow a to (a_i)_i, is an additive, full and faithful functor.

(b) For X in V(L, b, S) and α ∈ Lic_X, X_α = ((n_(α_i)), (e_(α_i))) is an idempotent modulo C, and (ι_(α_i)) and (π_(α_i)) are mutually inverse isomorphisms X → Φ(X_α) and Φ(X_α) → X of V(L, b, S). Hence Φ is essentially surjective and an equivalence P(C) ≃ V(L, b, S). *Realization* is the chosen additive quasi-inverse Ψ, with unit isomorphism id ≅ Φ∘Ψ for the reverse equivalence.

(c) V(L, b, S) has finite biproducts and is idempotent complete.

Route. (a): C-good means good for b with entries in the S_i, and C is zero, so e_X is idempotent and 5.13(d) gives the object. An arrow X → Y of P(C) is a C-good family a with a_i·e_X(i) = a_i = e_Y(i)·a_i; the two identities make each a_i an arrow between the concrete objects, and C-goodness makes the family over the S_i and, by the concrete criterion, good. Operations act index by index (5.13), so Φ is additive; it is faithful because a is its own family of matrices, and full because the matrices of an arrow Φ(X) → Φ(Y) are C-good and absorb the projectors. (b): e_α = ι_α·π_α is good for b by (L3), has entries in S_i by (L2), and is idempotent (5.12(c)); ι and π are over S_i by (L2) and good by the one-pair tests at (α, τ) and (τ, α), whose matrices are e_α (5.12(c)); they are inverse index by index. (L1) gives essential surjectivity, hence an equivalence (Mathlib `CategoryTheory.Functor.IsEquivalence`, `CategoryTheory.Functor.asEquivalence`) with an additive inverse (Mathlib `CategoryTheory.Equivalence.inverse_additive`). (c): 1.3 for C, moved along the equivalence by Mathlib `CategoryTheory.Adjunction.hasLimitsOfShape_of_equivalence`, `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteProducts` and `CategoryTheory.Idempotents.isIdempotentComplete_iff_of_equivalence`.

*Needs:* §§1.2, 1.3, 3.7, 4.10, 5.12 and 5.13; Mathlib `CategoryTheory.Functor.IsEquivalence`, `CategoryTheory.Functor.asEquivalence`, `CategoryTheory.Equivalence.inverse_additive`, `CategoryTheory.Adjunction.hasLimitsOfShape_of_equivalence`, `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteProducts`, `CategoryTheory.Idempotents.isIdempotentComplete_iff_of_equivalence`.

**Checks.**

- Over the empty index set, P(C) and V(L, b, S) each have exactly one object and one arrow, and Φ is the identity of the point.
- For I = {∗}, the tame structure in which every family is tame and S_∗ = R, P(C) is Idem(R), Φ is its inclusion as the concrete licensed families, and (b) says that a licensed family is isomorphic to Φ(X_α) for each of its licences α: each finite dual basis of a finitely generated projective right module presents it by the idempotent matrix e_α.

Status: T1. Locator: OAI26lib, Log/Virtual.lean (bounds, ctrl, Trivialization, trivialization; forgetObj, isConcrete, forget, forget_raw; matrix, matrix_idem, change, iso, presenting_good, presentObj, presentIso; equiv, realize).

### 5.15 Tensor products for commuting supports

(a) Dual bases. R is one ring throughout. Let S and T be subrings of R commuting inside U (3.7(d)), X an object of Idem_S(R) and Y one of Idem_T(R), α a finite dual basis of X over S and β one of Y over T. A functor preserves retracts (Mathlib `CategoryTheory.Retract.map`); ⊠ of 3.7(d), applied to the retract (α, β) of the product category, with F(n_α) ⊠ F(n_β) = F(n_α·n_β), gives the dual basis α ⊗ β = (n_α·n_β, ι_α ⊗ ι_β, π_α ⊗ π_β) of X ⊠ Y over U, and τ_X ⊗ τ_Y = τ_(X⊠Y). For f : X → X′ in Idem_S(R), g : Y → Y′ in Idem_T(R), and dual bases α′ of X′ over S and β′ of Y′ over T, mat_(α⊗β, α′⊗β′)(f ⊠ g) = mat_(α,α′)(f) ⊗ mat_(β,β′)(g).

(b) Let S, T and U be families of subrings of R over I with S_i and T_i commuting inside U_i for every i. For X in V(L, b, S) and Y in V(L, b, T), the family X ⊠ Y = (X_i ⊠ Y_i) with Lic(r, c) = {(α_j ⊗ β_j)_j : α ∈ Lic_X(r, c), β ∈ Lic_Y(r, c)} is an object of V(L, b, U); with (f ⊠ g)_i = f_i ⊠ g_i, ⊠ is a functor V(L, b, S) × V(L, b, T) → V(L, b, U), additive in each variable. Evaluation at i takes it to ⊠ of 3.7(d) on objects and arrows, and X ⊠ Y is concrete when X and Y are.

(c) Pullback. Let r : J → I, c a budget on J with b∘r ≤ c, and S′, T′ and U′ families of subrings over J with S′_j and T′_j commuting inside U′_j, S_(r(j)) ≤ S′_j, T_(r(j)) ≤ T′_j and U_(r(j)) ≤ U′_j for every j. Then r*(X ⊠ Y) = r*X ⊠ r*Y and r*(f ⊠ g) = r*f ⊠ r*g, as equalities of objects and of arrows.

Route. (a): Mathlib `CategoryTheory.Retract.map` for ⊠ on the product category; 1 ⊗ 1 = 1; the Kronecker entries (2.5(a)) lie in U; the matrix identity by functoriality of ⊠; τ ⊗ τ = τ by unfolding. (b): (L1) and (L4) from those of X and Y; (L2) by (a); (L3) because mat_(α,α′)(1) ⊗ mat_(β,β′)(1) is good for c (4.10(c)); f_i ⊠ g_i is over U_i (3.7(d)) and good by (a) and 4.10(c); functoriality and additivity index by index (2.5(c), 3.7(d)); concreteness by τ ⊗ τ = τ. (c): both sides have the objects X_(r(j)) ⊠ Y_(r(j)), which do not involve the subrings; their licences at a further reindexing s : K → J are, on both sides, the products of licences of X and of Y at r∘s; and the matrices of arrows agree.

*Needs:* §§2.5, 3.7, 4.10, 5.12 and 5.13; Mathlib `CategoryTheory.Retract.map`.

**Checks.**

- For X = Y = F(1), τ ⊗ τ is the dual basis of F(1 × 1) whose two matrices are 1, the tautological one.
- Supports must commute: with R the quaternions, S = ℝ[i], T = ℝ[j], f = 1 and g′ = 1 on F(1), and g = (j), f′ = (i), the two sides of functoriality differ: ((1)·(i)) ⊠ ((j)·(1)) = (i) ⊗ (j) = (k), while ((1) ⊠ (j))·((i) ⊠ (1)) = (j)·(i) = (−k).

Status: T1. Locator: OAI26lib, Log/VPTensor.lean (Cross, mkron, tensor, tensor_over, tensor_i_matrix, tensor_p_matrix, tensor_taut, encode_tensor, overObj, tensorObj, tensorMap, evalOver_tensor_obj, evalOver_tensor_map, tensor_licensed, IsConcrete.tensor, pull_tensor_obj, pull_tensor_map).

### Examples

For I = ℕ, the moderate-size structure L on ℤ of 4.10, the basic budget b of v_i = i and S_i = ℤ: the concrete family X_i = (2, [[1, 2^i], [0, 0]]) is an object of V(L, b, S) (its projectors are idempotent, integral and good for b), and by 5.14(b) it is isomorphic, through its tautological licence, to Φ of the idempotent modulo C(L, b, S) with the same matrices. With T_i = U_i = ℤ, X ⊠ X has the projectors [[1, 2^i], [0, 0]] ⊗ [[1, 2^i], [0, 0]], whose entries 1, 2^i and 4^i are of moderate size in i.

### Dependencies

5.12 needs 1.3 and 3.7. 5.13 needs 3.7, 4.9, 4.10 and 5.12. 5.14 needs 1.2, 1.3, 3.7, 4.10, 5.12 and 5.13. 5.15 needs 2.5, 3.7, 4.10, 5.12 and 5.13.

## Comparison with the manuscripts

The first manuscript of the collection, "Synthetic arithmetic cohomology I", states the notions of Layers 4 and 5 in its Definitions 9.1–9.5 (pp. 54–55), and the second, "Synthetic arithmetic cohomology II", repeats part of them in its Definitions 8.12 and 8.14 (pp. 46–48). The differences, with the form taken here:

- (a) Definition 9.1 of the first manuscript obtains its matrix function as a supremum over a nonempty, jointly faithful family of tests. 4.11(a) has no tests: it takes as axioms the properties the manuscript notes after its Definition 9.3 (subadditive, not increased by composition, zero only on 0), together with the value 1 on the 1 × 1 identity.
- (b) Definition 9.2 (log rings) has one parameter u_i ≥ 1, sizes exp(O(u_i)), reindexing with u = O(u′), all constant families tame, and products of nonempty lists of matrices of polynomial length. Here budgets have two parameters, sizes exp(sc(T)·P(|v|)) and domination (4.9(a)); only the {0, 1}-valued families are tame by axiom; there are rules for scalars, the empty product included; and finite unions and binary products of matrices are derived (4.10).
- (c) For T ≤ 1 the bump adds j to the parameter and the increment bound of 4.11(c) is exp(−j), as in Definition 9.2; in general both use sc(T_i)·j. Completeness is a separate hypothesis here.
- (d) Definition 9.3 has support subrings for nonempty finite sets of coordinates, closed under the limits of its completion rule; Definition 8.14 of the second manuscript has rational supports for all subsets, closed for the metric of 4.11(b). The local nets of 4.11(d) have a subring for every subset and no closure condition.
- (e) Definition 9.4 presents projective right modules by supported tame idempotents, with arrows f = q·f·p and changes of presentation by tame isomorphisms. P(C(L, b, S)), equivalent to V(L, b, S) by 5.14, uses this description with the bounds and rules of (b); disjoint supports give 5.15 through 4.11(d).
- (f) Definition 9.5 repeats families, takes the quotient by the arrows of small matrix-function value, and completes under retracts. Layer 1 allows such a quotient before completion, but the ideals built in this part are zero. Outside this part: the projective slot calculus of the first manuscript (Lemma 10.6, p. 58); the two rings of tame endomorphisms of a lattice of rank one as log rings, with the matrix function from normalized lengths of reduced images, in the second (Corollary 8.13, p. 47); and the reduction of projective modules along a reference lattice in "Synthetic arithmetic cohomology III" (Definition 7.8, pp. 37–38).

## Downstream consumers

- ControlledMatricesAndLicensedPresentationsPartII treats changes of coefficients of licensed families along ring homomorphisms that preserve tame families, vectors and the sets of vectors that span a licensed family, subpresheaves indexed by budgets or real parameters, relaxation of budgets and bundles. It uses 1.2(d), 1.3(a), 2.4(c), 2.5(b)–(d), 2.6(a)–(c), 3.7(b)–(d), 3.8(a) and (b), 4.9(a)–(d), 4.10(a) and (c), 4.11(d), 5.12(a) and (b), 5.13(a)–(d), 5.14(b), 5.15(b) and the comparison with the manuscripts, under the names listed in the Conventions.
- The roadmaps of the same family that assemble families of projective modules from licensed families, among them ArithmeticModelsForRestriction, BettiAndKummerColumns, CoefficientSystemsAndLocalConditions with its Parts IV and V, MatrixSheavesAndScalarExtensionPartII, RankTestsAndFrameConditions, ProjectiveFramesAndHighTwistsPartII, IntegralDescentAndPrimeWindowsPartIV, LatticeRealizationsAndTheProductFormulaPartII and LegMotionsJetPairingsAndInvariantCoefficientsPartIV.

## Scope and ownership

This roadmap owns: size controls, their ideals, the categories G(C), Q(C) and P(C) of idempotents modulo an ideal with chosen representatives, free objects, retracts, splittings and biproducts (Layer 1); transforms, reindexing, the Kronecker condition, external products, biadditive functors with comparisons and associativity constraints, permutation similarities and the comparison isomorphisms of external products with the pentagon (Layer 2); Idem(R), supports in subrings, change of rings, commuting subrings, evaluation and the entrywise relation of arrows (Layer 3); budgets, domination, bumps and fitting shape families, tame structures and good matrix families with the size control C(L, b, S), faithful normalized product-bounded matrix functions with ν-closed sets and completeness, and local nets of subrings (Layer 4); finite dual bases with their matrices, licensed projective families with the category V(L, b, S), pullbacks and concrete objects, the equivalence Φ with its quasi-inverse, and tensor products over commuting supports (Layer 5).

It states in place, each at the generality of its subject and proved here, the short general facts its routes use: corner idempotents of a retract (1.3(c)); the Karoubi extension of an additive semifunctor (2.4(b)); the extension to Karoubi envelopes of a functor additive in each variable (2.5(c)); the interface of biadditive functors (2.5(d)); isomorphisms of Karoubi envelopes from intertwining isomorphisms, and the square criterion (2.6(b)); the Kronecker swap under commuting entries and the Kronecker units (2.6(c)); lifts of functors through a subcategory (3.7(b)); domination of a matrix function by inner rank (4.11(a)); and the corner description of arrows and the uniqueness of splittings (5.12).

Stated elsewhere and cited:

- The growth classes, moderate size at a scale and bounds over finite fibres and finite covers are stated by GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1–1.3; 4.9 and 4.10 restate none of them. Its tame systems (its §1.6) mark families of morphisms of a preadditive category at one real parameter; they are not the ring-level tame structures of 4.10, which have a budget with two parameters and a scaled rule for sums.
- Ideals of preadditive categories, their quotient categories and the descent of bifunctors additive in each variable to ideal quotients are in Tau Ceti (`TauCeti.MorphismIdeal`, `TauCeti.MorphismIdeal.Quotient`, `TauCeti.MorphismIdeal.map₂`); 1.1 and 2.5(c) use them.
- The mixed product of Kronecker products under commuting entries is Tau Ceti `Matrix.mul_kronecker_mul_of_commute`; 2.5(a) cites it.
- The identification of the Karoubi envelope of the matrices over a ring with idempotent matrices and with finitely generated projective right modules, the criterion for isomorphism by equivalent idempotents, and extension of scalars on the module of an idempotent matrix are in Tau Ceti; 3.7(a) and (c) use them. AlgebraicKTheory §0.4 states equivalence of idempotent matrices and its comparison with isomorphism of their images as right modules; 3.7(a) uses the form that Tau Ceti proves for the Karoubi envelope.
- Karoubi envelopes, their biproducts and idempotent completeness, quotient categories, retracts and the extension of functors to Karoubi envelopes are Mathlib's.

This roadmap does not treat: changes of coefficients of licensed families, vectors and spanning sets, subpresheaves indexed by parameters, relaxation of budgets and bundles, which ControlledMatricesAndLicensedPresentationsPartII treats; the quotient by arrows of small matrix-function value followed by idempotent completion; and the projective slot calculus, the log-ring structures on endomorphisms of lattices and the reduction along a reference lattice, which are named only in the comparison with the manuscripts.

## Exact supplier contracts

### From Mathlib

- `Mathlib/LinearAlgebra/Matrix/Defs.lean`: `Matrix`; `Matrix.map` (entrywise image); `Matrix.submatrix_map` (reindexing commutes with the entrywise map); `Matrix.reindex` (reindexing rows and columns along equivalences).
- `Mathlib/Data/Matrix/Mul.lean`: `Matrix.mul_apply`; `Matrix.mul_assoc`; `Matrix.map_mul` (a ring homomorphism applied entrywise preserves products); `Matrix.one_submatrix_mul` and `Matrix.mul_submatrix_one` (products with reindexed identity matrices select rows and columns).
- `Mathlib/LinearAlgebra/Matrix/Kronecker.lean`: `Matrix.kronecker` with (a ⊗ b)((x, x′), (y, y′)) = a(x, y)·b(x′, y′); `Matrix.add_kronecker`, `Matrix.kronecker_add`, `Matrix.one_kronecker_one`; `Matrix.mul_kronecker_mul` (mixed product over a commutative semiring); `Matrix.kronecker_assoc` (over a semigroup); `Matrix.kroneckerMap_submatrix_submatrix`.
- `Mathlib/Algebra/Group/Commute/Defs.lean`: `Commute.mul_mul_mul_comm`.
- `Mathlib/CategoryTheory/InducedCategory.lean`: `CategoryTheory.InducedCategory`. `Mathlib/CategoryTheory/Widesubcategory.lean`: `CategoryTheory.WideSubcategory.isoMk` (an isomorphism both of whose arrows satisfy the property is one of the wide subcategory), named in 3.7(b) as the wide case. `Mathlib/CategoryTheory/ObjectProperty/FullSubcategory.lean`: `CategoryTheory.ObjectProperty.lift` (the factorisation through a full subcategory).
- `Mathlib/CategoryTheory/Idempotents/Karoubi.lean`: `CategoryTheory.Idempotents.Karoubi` (objects (X, p) with p idempotent, arrows f with p′∘f∘p = f), `CategoryTheory.Idempotents.Karoubi.Hom`, `CategoryTheory.Idempotents.Karoubi.p_comp`, `CategoryTheory.Idempotents.Karoubi.comp_p`, `CategoryTheory.Idempotents.Karoubi.decompId` (every object is a retract of the image of its underlying object). `Mathlib/CategoryTheory/Idempotents/Biproducts.lean`: `CategoryTheory.Idempotents.Karoubi.Biproducts.bicone` and `CategoryTheory.Idempotents.Karoubi.karoubi_hasFiniteBiproducts` (the envelope of a category with finite biproducts has finite biproducts). `Mathlib/CategoryTheory/Idempotents/Basic.lean`: `CategoryTheory.IsIdempotentComplete` and `CategoryTheory.Idempotents.isIdempotentComplete_iff_of_equivalence`.
- `Mathlib/CategoryTheory/Quotient.lean`: `CategoryTheory.Quotient`, `CategoryTheory.Quotient.full_functor`, `CategoryTheory.Quotient.functor_map_eq_iff`; `Mathlib/CategoryTheory/Quotient/Preadditive.lean`: `CategoryTheory.Quotient.preadditive`. `Mathlib/Data/Quot.lean`: `Quotient.mk_out`. Lean core: `Function.LeftInverse.injective`.
- `Mathlib/CategoryTheory/Retract.lean`: `CategoryTheory.Retract` (i with r∘i = 1) and `CategoryTheory.Retract.map` (functors preserve retracts).
- `Mathlib/CategoryTheory/Preadditive/Biproducts.lean`: `CategoryTheory.Limits.hasBinaryBiproduct_of_total`, `CategoryTheory.Limits.isBinaryBilimitOfTotal` (a bicone whose two idempotent composites sum to the identity is a biproduct), `CategoryTheory.Limits.HasFiniteBiproducts.of_hasFiniteProducts`. `Mathlib/CategoryTheory/Limits/Shapes/ZeroMorphisms.lean`: `CategoryTheory.Limits.IsZero.iff_id_eq_zero`.
- `Mathlib/CategoryTheory/Preadditive/AdditiveFunctor.lean`: `CategoryTheory.Functor.Additive`, `CategoryTheory.Functor.map_zsmul`, `CategoryTheory.Equivalence.inverse_additive`. `Mathlib/CategoryTheory/Limits/Preserves/Shapes/Zero.lean`: `CategoryTheory.Functor.map_isZero`. `Mathlib/CategoryTheory/Iso.lean`: `CategoryTheory.Functor.mapIso`.
- `Mathlib/CategoryTheory/Functor/Currying.lean`: `CategoryTheory.Functor.curryingEquiv`. `Mathlib/CategoryTheory/CatCommSq.lean`: `CategoryTheory.CatCommSq`. `Mathlib/CategoryTheory/Functor/Trifunctor.lean`: `CategoryTheory.bifunctorComp₁₂`, `CategoryTheory.bifunctorComp₂₃`.
- `Mathlib/CategoryTheory/Equivalence.lean`: `CategoryTheory.Functor.IsEquivalence`, `CategoryTheory.Functor.asEquivalence`. `Mathlib/CategoryTheory/Adjunction/Limits.lean`: `CategoryTheory.Adjunction.hasLimitsOfShape_of_equivalence`.
- `Mathlib/CategoryTheory/Preadditive/Mat.lean`: `CategoryTheory.Mat_`. `Mathlib/CategoryTheory/SingleObj.lean`: `CategoryTheory.SingleObj.comp_as_mul` (composition in the one-object category is multiplication in reverse order).
- `Mathlib/Algebra/Ring/Subring/Defs.lean`: `Subring.mk'`. `Mathlib/Algebra/Ring/Subring/Basic.lean`: `Subring.sum_mem`, `Subring.centralizer`, `Subring.mem_centralizer_iff`. `Mathlib/Order/Defs/Lattice.lean`: `sup_le_iff`. `Mathlib/Basic/Rel.lean`: `Function.graph`.
- `Mathlib/Analysis/Normed/Group/Seminorm.lean`: `AddGroupNorm`. `Mathlib/Analysis/Normed/Group/Defs.lean`: `AddGroupNorm.toNormedAddCommGroup`, the additive form of `GroupNorm.toNormedCommGroup`, with distance ν(s − x). `Mathlib/Topology/Defs/Sequences.lean`: `IsSeqClosed`. `Mathlib/Topology/MetricSpace/Pseudo/Defs.lean`: `tendsto_iff_dist_tendsto_zero`.
- `Mathlib/Analysis/Asymptotics/Lemmas.lean`: `Asymptotics.isBigO_top`; `Mathlib/Analysis/Asymptotics/Basic.lean`: `Asymptotics.IsBigO.comp_tendsto`; `Mathlib/Analysis/Asymptotics/Arith.lean`: `Asymptotics.IsBigO.add`; `Mathlib/Analysis/Asymptotics/Ring.lean`: `Asymptotics.IsBigO.mul`. `Mathlib/SetTheory/Cardinal/Finite.lean`: `Nat.card_sigma`.
- `Mathlib/CategoryTheory/Idempotents/FunctorExtension.lean`: `CategoryTheory.Idempotents.functorExtension₂`, the extension of a functor to Karoubi envelopes, the nearest form of 2.4(b) (for functors, not semifunctors).

### From Tau Ceti

- `TauCeti/CategoryTheory/Preadditive/MorphismIdeal/Basic.lean`: `TauCeti.MorphismIdeal` (for each pair of objects an additive subgroup of the arrows, closed under composition with any arrow on either side), `TauCeti.MorphismIdeal.Quotient` (the quotient category by congruence modulo the ideal, preadditive), `TauCeti.MorphismIdeal.quotientFunctor_map_eq_zero_iff` (an arrow becomes zero exactly when it lies in the ideal).
- `TauCeti/CategoryTheory/Preadditive/MorphismIdeal/Bifunctor.lean`: `TauCeti.MorphismIdeal.map₂` (a curried bifunctor additive in each variable that carries the ideals into the target ideal in each variable descends to the quotients, additive in each variable) and `TauCeti.MorphismIdeal.map₂_unique`.
- `TauCeti/CategoryTheory/Preadditive/FunctorCategory.lean`: `CategoryTheory.Functor.additive_of_flip_obj`, `CategoryTheory.Functor.additive_flip_obj`.
- `TauCeti/CategoryTheory/Limits/Shapes/Biproduct/Basic.lean`: `TauCeti.hasFiniteBiproducts_of_hasBinaryBiproducts` (zero arrows, a zero object and binary biproducts give finite biproducts).
- `TauCeti/LinearAlgebra/Matrix/Kronecker/Basic.lean`: `Matrix.mul_kronecker_mul_of_commute` (over a non-unital semiring, (A·B) ⊗ (C·D) = (A ⊗ C)·(B ⊗ D) when every entry of B commutes with every entry of C), `Matrix.map_kronecker` (a multiplicative map applied entrywise commutes with Kronecker products). `TauCeti/LinearAlgebra/Matrix/Kronecker/Fin.lean`: `Matrix.reindex_finProdFinEquiv_kroneckerMap_swap` and `Matrix.reindex_finProdFinEquiv_kronecker_comm`, special cases of the swap of 2.6(c) (index sets of the form {0, …, n − 1}, or commutative entries).
- `TauCeti/LinearAlgebra/Matrix/Idempotent/Basic.lean`: `Matrix.IdempotentEquivalent` (e = x·y and f = y·x with e·x = x = x·f and f·y = y = y·e), `IsIdempotentElem.matrix_map` (entrywise images of idempotent matrices are idempotent).
- `TauCeti/CategoryTheory/Preadditive/Mat.lean`: `CategoryTheory.Mat_.singleObjHomEquiv` (arrows of Mat_ over the one-object category of R as matrices, by transposition, composition going to the product in function-composition order). `TauCeti/CategoryTheory/Idempotents/MatSingleObj.lean`: `CategoryTheory.Idempotents.Karoubi.homOfMatrix` (an arrow of the envelope from a matrix x with q·x·p = x) and `CategoryTheory.Idempotents.Karoubi.nonempty_iso_iff_idempotentEquivalent` (objects are isomorphic exactly when their idempotents are equivalent).
- `TauCeti/CategoryTheory/Preadditive/ModCat/Basic.lean`: `TauCeti.ModCat` (contravariant additive functors to abelian groups). `TauCeti/CategoryTheory/Preadditive/ModCat/Proj.lean`: `TauCeti.ModCat.nonempty_projEquivKaroubiMat` (finitely generated projective modules over a preadditive category are equivalent to the Karoubi envelope of its matrices).
- `TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Defs.lean`: `TauCeti.FiniteProjectiveRight` (finitely generated projective right modules). `TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Free.lean`: `TauCeti.FiniteProjectiveRight.exists_biprod_iso_free` (each is a direct summand of some Rⁿ). `TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Idempotent.lean`: `TauCeti.FiniteProjectiveModules.extendScalarsOfIdempotentIso` (extending scalars of the module of an idempotent matrix e along f gives that of e mapped entrywise by f).

### From TauCetiRoadmap.GrowthBoundsAndRankEstimatesForDepthMatrices

- Conventions: ℓ(x) = log(1 + |x|), sc(T) = max(1, T), #A the natural cardinality.
- §1.1, clauses (a) and (b): allowances; the linear, polynomial, exponential-linear and moderate classes, uniform over the index set; their rules for reindexing, domination, sums, products and change of parameter.
- §1.2: moderate size in u at scale T, its criterion |f| ≤ exp(sc(T)·P(|u|)), (a) agreement with the unscaled class for T ≤ 1, (b) the closure rules, reindexing included, and (c) change of parameter and scale.
- §1.3, clauses (a), (b) and (d): sums and products over finite fibres, at scale T, and finite covers. Clause (b) is used by a Check of 4.10 only.

## References

- OpenAI, formal library of the repository openai/math, commit a2bbc6f, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD (Apache License 2.0): Log/ControlDefs.lean, Ideal.lean, Category.lean, Additive.lean, Transform.lean, Kronecker.lean, Kronecker/KronBiAdd.lean, Relabel.lean, ControlRaw.lean, RawOver.lean, Entrywise.lean, LogDefs.lean, Basic.lean, Support.lean, VP.lean, Virtual.lean and VPTensor.lean, and SharedCat/BiAdd.lean, at the declarations named above. Machine-written and unrefereed; it locates forms of statements.
- OpenAI, *Synthetic arithmetic cohomology I. Construction and Riemann–Roch* (2026), repository openai/math, folder preprints, commit a2bbc6f: Definitions 9.1 and 9.2, p. 54; Definitions 9.3–9.5, p. 55; Lemma 10.6, p. 58. Machine-written and unrefereed; compared only.
- OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology* (2026), same repository: Definition 8.12, p. 46; Corollary 8.13, p. 47; Definition 8.14, pp. 47–48. Compared only.
- OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators* (2026), same repository: Definition 7.8, pp. 37–38. Compared only.
- Charles A. Weibel, *The K-book: An introduction to algebraic K-theory*, Graduate Studies in Mathematics 145, American Mathematical Society (2013): Chapter I, 2.1.2, pp. 7–8 (finitely generated projective modules as images of idempotent matrices); Chapter II, 7.3, p. 62 (the idempotent completion) and Example 7.3.1, p. 63 (the idempotent completion of finitely generated free modules is that of finitely generated projective modules).
