# Roadmap: ambient abelian varieties, part II: line bundles, the cube law, standard embeddings and re-embedding

**Summary.** This roadmap serves the finiteness of Tate–Shafarevich groups of abelian varieties over number fields, the theorem that TateShafarevichFiniteness reduces to a bound on periods and that the source collection's formal proof reaches from named class arguments. It is reached directly through AmbientAbelianVarietiesPartV, which states under those arguments that the collection's group Ш_loc(A/K) of everywhere locally trivial classes is finite, and through AmbientAbelianVarietiesPartIII and AmbientAbelianVarietiesPartIV, which build heights, chordal metrics and torus charts on the standard embeddings constructed here.

It is the second part of AmbientAbelianVarieties. On the projective algebraic sets over ℂ of that roadmap (zero sets of homogeneous ideals, each point named by its normalised coordinate vector, with the Zariski topology, forms and regular maps) it develops line bundles: a line bundle on X is an invertible sheaf on the reduced scheme 𝒳 of X together with a basis of its fibre at each point of X, described concretely by compatible classes of nowhere-zero functions. On ambient abelian varieties (irreducible projective algebraic sets with a commutative group law whose addition and negation are regular) it constructs standard embeddings, in which multiplication by every integer and the sum–difference map are given by explicit forms with prescribed scalar factors.

Its headline theorems:

- *Line bundles are the line bundles of the scheme.* For every projective algebraic set X, line bundles on X correspond bijectively to invertible sheaves on 𝒳 with a basis of the fibre at every point of X, and the group Pic(X) of line bundles modulo those with a nowhere-zero section is isomorphic to the Picard group of 𝒳; the hyperplane bundle O(1) goes to the restriction of the twisting sheaf O(1) of projective space, and pullback along a regular map to pullback along the corresponding morphism.
- *The cube law.* If X, Y, Z are irreducible projective algebraic sets with points x₀, y₀, z₀, a line bundle on X × Y × Z whose class is trivial on {x₀} × Y × Z, on X × {y₀} × Z and on X × Y × {z₀} has trivial class; for irreducible X and any Y the points y with trivial class on X × {y} form a closed set, and a line bundle on X × Y that is trivial on every X × {y} and on {x₀} × Y is trivial.
- *Standard embeddings.* Every ambient abelian variety X such that Γ(O(1)^d) is the space of forms of degree d for every d ≥ 0, and such that [−1]*O(1) and O(1) have the same class, carries law data: nowhere-zero functions ν_n (n ∈ ℤ) on X and π on X × X, equal to 1 at the origin, such that x ↦ ν_n(x)·coord_i(nx) is a form of degree n² and (x, y) ↦ π(x, y)·coord_i(x + y)·coord_j(x − y) a form of degree 2, satisfying the multiplicative identities of multiplication and of the parallelogram law, and invariant under every automorphism of ℂ under which X is stable.
- *Re-embedding.* Every ambient abelian variety X admits an additive bijection onto a standard ambient abelian variety Y, regular with regular inverse, under which every automorphism g of ℂ that stabilises X stabilises Y and commutes with the bijection.

The roadmap stands on AmbientAbelianVarieties, which supplies projective algebraic sets, regular maps, ambient abelian varieties with conjugation by Aut(ℂ), the scheme 𝒳 of X and the identification of regular maps with morphisms of these schemes. Tau Ceti supplies invertible sheaves and the Picard group of a scheme, with which the line bundles here are identified. Through that identification the cube law and quadraticity are the theorem of the cube over a field (JacobianChallenge), the seesaw principle and multiplication pullbacks of abelian schemes (AbelianSchemesAndArithmeticModuli) and the separatedness of Picard spaces (ComplexComparisonPartII). LocalDifferentsThroughEmbeddings supplies the fields inside ℂ that conjugation is measured against, and HeightsRationalPointsAndObstructions carries, with the section this roadmap adds to it, the classical form over any field of the presentations by forms.

## How to read the build

Below, Layer 4 treats line bundles on a projective algebraic set: 4.1 defines them by classes of frames, with their sections, trivialising sections and the group Pic(X); 4.2 defines the hyperplane bundle O(1), pullback along regular maps, presentations as sections, products and closed subsets, and fullness; 4.2d identifies all of it with invertible sheaves on the scheme 𝒳. Layer 5 treats ambient abelian varieties: 5.3 proves the cube law through 4.2d and the scheme theorems; 5.4 proves quadraticity of symmetric classes, defines law data and standard varieties, and proves that full varieties with symmetric O(1) are standard; 5.5 re-embeds every ambient abelian variety by the coordinates of (x, −x) until it is standard. Inside the roadmap, 4.2 uses 4.1; 4.2d uses 4.1 and 4.2; 5.3 uses 4.1, 4.2 and 4.2d; 5.4 uses 4.1, 4.2, 4.2d and 5.3; 5.5 uses 4.2, 5.3 and 5.4.

## Conventions

- **Numbering.** This roadmap is Part II of AmbientAbelianVarieties and holds the family's Layers 4 and 5; the roadmaps of the family cite its sections as §1–§6 with their clause letters. Here the minor id is that number:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §1 | 4.1 | line bundles, sections, trivialising sections, Pic(X) |
  | §2 | 4.2 | the hyperplane bundle, pullback, products, fullness |
  | — | 4.2d | comparison with invertible sheaves on the scheme 𝒳 |
  | §3 | 5.3 | the cube law |
  | §4 | 5.4 | quadraticity, law data, standard varieties |
  | §5 | 5.5 | the re-embedding kit and the standard re-embedding |
  | §6 | Relation to the manuscript | the comparison with the manuscript, after Layer 5 |

  "§n(x)" in that numbering is clause (x) of the section whose minor id is n here (§4(b) is 5.4(b)); fields (1)–(3) of the cube law are those of 5.3. The clauses this roadmap adds are the section 4.2d, 5.4(d) and 5.5(d).
- **AmbientAbelianVarieties.** Part I of the family numbers its sections by layer: its §§1–5 are AmbientAbelianVarieties 1.1–1.5, its §§6–8 are 2.6–2.8, its §§9–10 are 3.9–3.10, with the family's clause letters; its notation is its Conventions, and (A1) is the section it adds to SchemeAndStackFoundations §0.3 (the point set of a closed subscheme of projective space). "Part I §5(g)" of the family is AmbientAbelianVarieties 1.5(g) here.
- **Projective algebraic sets.** From AmbientAbelianVarieties (Conventions): ι is a finite linearly ordered set; a vector of ℂ^ι is normalised if its first nonzero entry is 1; a projective algebraic set X is a set with an injective map coord to the normalised vectors that satisfies the cut condition (X is the set of normalised zeros of the homogeneous polynomials vanishing on it). For x ∈ X, coord_i(x) is its i-th coordinate and lead(x) the index of its leading 1; forms_d(X) is the ℂ-space of functions x ↦ P(coord x) with P homogeneous of degree d ∈ ℕ; I(X) is the ideal of polynomials vanishing on the lines through the coord(x). The Zariski topology of X is generated by the supports of forms, and "near x" refers to it. A function f : X → ℂ is regular at x if some form g of some degree d has g(x) ≠ 0 and g·f ∈ forms_d(X). A map φ : X → Y is regular if every x has d and a function s with s(x) ≠ 0 and s·(coord_i∘φ) ∈ forms_d(X) for every i; such an s is a presentation of φ of degree d (a presentation need not be nonzero anywhere). X × Y is the Segre product, with coordinates coord_i(x)·coord_j(y) in lexicographic order, and a closed subset of X with the same coordinates is a projective algebraic set (AmbientAbelianVarieties 1.3). ℙ^m is the projective algebraic set of all normalised vectors of ℂ^(m+1), and ℙ⁰ is a point.
- **The scheme 𝒳.** The scheme of X is the closed subscheme 𝒳 of ℙ(ℂ^ι) = Proj ℂ[x_i] (Mathlib `AlgebraicGeometry.Proj` of the graded polynomial ring) cut out by I(X). It is reduced, and X is the set of its closed points, coord(x) being the normalised coordinate vector of x (AmbientAbelianVarieties, Conventions, through its addition (A1) with k = Ω = ℂ). For an open set V of 𝒳, V(ℂ) = V ∩ X is open in X, and every open subset of X is V(ℂ) for exactly one V.
- **Functions.** Functions on X are maps X → ℂ with pointwise operations, and f/g is the pointwise quotient. Every quotient written below is used only where its denominator has no zero (near the point considered, or everywhere), so the value of 1/0 never enters a statement.
- **Ambient abelian varieties and conjugation.** An ambient abelian variety (AmbientAbelianVarieties 2.6(a)) is written additively, with origin 0; [n] is multiplication by n ∈ ℤ, and translations, subtraction and the [n] are regular (AmbientAbelianVarieties 2.6(d)). For g ∈ AutC, act_g, "X is stable under g", "X is defined over F" (F ∈ Amb) and "x is rational over F" are those of AmbientAbelianVarieties 2.6(a), and gal_g f is the conjugate function of AmbientAbelianVarieties 2.6(c). Amb, AutC and "g fixes K" are those of LocalDifferentsThroughEmbeddings (Conventions).
- **Words with other meanings.**

  | Here | Not to be confused with |
  | --- | --- |
  | a line bundle on X (4.1(a)), called a *line* in the titles of the family | a line in projective space; an invertible sheaf on a scheme, which 4.2d compares with it |
  | a frame for L at x (4.1(a)), a function | Tau Ceti's frame torsors of a sheaf of modules (LineBundle/FrameTorsor.lean) |
  | a trivialising section (4.1(b)), called a *unit* in the other roadmaps of the family | a unit of a ring |
  | Pic(X) and cls (4.1(c)) | Mathlib's `CommRing.Pic`, the Picard group of a ring; Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`, the Picard group of a scheme, to which 4.2d compares it |
  | Γ(L), the global sections of a line bundle (4.1(b)) | Mathlib's notation Γ(X, U) for sections of the structure sheaf of a scheme |
  | O(1), the hyperplane bundle (4.2(a)) | the twisting sheaf O(1) on Proj, compared in 4.2d(iv) |
  | X full (4.2(a)): Γ(O(1)^d) = forms_d(X) for every d ≥ 0 | normality of X, and projective normality in the sense of a normal homogeneous coordinate ring |
  | the cube law (5.3), a statement about projective algebraic sets | the theorem of the cube over a field (JacobianChallenge §E.1) and for abelian schemes (AbelianSchemesAndArithmeticModuli §A1.5), from which 5.3 is derived |
  | π (5.4(b)), the scalar of the sum–difference law | the circle constant, and the projections pr₁, pr₂ |
  | X standard (5.4(b)): full with valid law data | a standard basis, a standard chart |
  | a re-embedding (5.5(b)) | a Veronese re-embedding: the re-embedding X′ of 5.5(a) uses the coordinates of (x, −x) |

- **Conventions pinned by witnesses.**
  - Pullback is contravariant: for φ : X → Y, φ*L is a line bundle on X, and sections pull back by s ↦ s∘φ. Witness: for the conic map φ : ℙ¹ → ℙ², [u₀ : u₁] ↦ [u₀² : u₀u₁ : u₁²], the constant 1 presents φ in degree 2 and φ*O(1) = O(1)² as line bundles (Checks of 4.2).
  - The line bundle of multiplication by n is N_n = O(1)^(n²)/[n]*O(1), not its inverse: ν_n is a section of N_n, so that ν_n·(coord_i∘[n]) is a form of degree n² (5.4(b)–(c)). Witness: on ℙ⁰ every ν_n is 1 and M_(n,0) = x₀^(n²); on the cubic E of the Checks of 5.4, ν_(−1)·(coord_i∘[−1]) is the linear form −X, Y, −Z for i = X, Y, Z.
  - π is normalised in its second argument: π(x, 0) = 1, while π(0, y) = ν_(−1)(y). Witness: on the cubic E: y²z = x³ + z³ of the Checks of 5.4, π(0, y) = −1 at every point y with coord_X(y) = 1, so π is not symmetric.
  - In A_(i,j) the first index is a coordinate of x + y and the second a coordinate of x − y.
- **Statuses and sources.** Each section carries a status, as the family uses them. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps, the additions named and earlier sections. Every lettered statement of 4.1–4.2 and 5.3–5.5(c), apart from the identifications with the scheme that 4.2d proves, restates declarations of the source collection's formal library, proved there; 4.2d, 5.4(d) and 5.5(d) are argued here. OAI26lib is that library at commit 25d68c0, cited by path and declaration name in plain type, with SAV = lean/OAI/NumberTheory/ShaAV; these are the library's names, not Lean names of this roadmap. OAI26TSF is the manuscript, cited by printed number and page, and serves only the comparison after Layer 5. Both texts are machine-written and unrefereed. Backticked names are Mathlib or Tau Ceti declarations.

## Layer 4: line bundles on projective algebraic sets

This layer defines line bundles on a projective algebraic set by compatible classes of nowhere-zero functions, with their regular sections, trivialising sections and classes; then the hyperplane bundle, pullback along regular maps, products, closed subsets and fullness; and it identifies all of it with invertible sheaves on the reduced scheme 𝒳 with bases of their fibres at the points of X.

### 4.1 Line bundles, sections, trivialising sections and classes

Let X be a projective algebraic set with scheme 𝒳. Write U(X) for the group of nowhere-zero functions X → ℂ and, for x ∈ X, R_x ⊆ U(X) for the subgroup of those regular at x (a nowhere-zero function regular at x has its inverse regular at x, AmbientAbelianVarieties 1.2(a)).

(a) *Line bundles.* A line bundle on X is an invertible sheaf on 𝒳 (Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf`) together with a basis of its fibre at every x ∈ X, up to isomorphisms carrying bases to bases; 4.2d proves that the following description, the collection's, gives exactly these. A line bundle L assigns to each x ∈ X a class L_x ∈ U(X)/R_x such that every x has u ∈ U(X) whose class in U(X)/R_y is L_y for every y near x; the u are the local generators read in the bases. Line bundles form a commutative group under pointwise product, which is the tensor product (4.2d(ii)); the identity is the trivial bundle 1. A function f is *regular for L at x* if f/u is regular at x for one, equivalently every, u ∈ U(X) of class L_x. A *frame* for L at x is a function regular for L at x and nonzero at x; every L has a frame at every point. For L = 1, regularity for L at x is regularity at x. Regularity for L at x depends only on f near x; if f is regular for L at x it is regular for L at every point near x, and if moreover f(x) ≠ 0 it has no zero near x. Functions regular for L at x are closed under sums, negatives and scalar multiples and contain 0; if f is regular for L at x and h regular for M at x, then fh is regular for LM at x; if f is regular for L at x and f(x) ≠ 0, then 1/f is regular for L⁻¹ at x. If h is a frame for M at x, then f is regular for L at x if and only if fh is regular for LM at x, and if and only if f/h is regular for L/M at x; in particular, for a frame g of L at x, f is regular for L at x if and only if f/g is regular at x. Two line bundles are equal if every point has a common frame. *Patching:* given functions t_x (x ∈ X) such that t_x has no zero near x and t_x/t_y is regular at y for every y near x, some line bundle L has t_x as a frame at x for every x.

(b) *Sections.* Γ(L) is the ℂ-space of functions regular for L at every point. Constants lie in Γ(1); Γ(L)·Γ(M) ⊆ Γ(LM); f ∈ Γ(L) gives f^n ∈ Γ(L^n) for n ∈ ℕ; finite products of sections of the L_i are sections of ∏ L_i; f ∈ Γ(L) with g ∈ Γ(M) nowhere zero gives f/g ∈ Γ(L/M). The support of a section is open and its zero set closed; a section vanishing on a dense set is 0, and two sections of L agreeing on a dense set are equal. If X is irreducible, a nonzero section has dense support and a product of a nonzero section of L and a nonzero section of M is nonzero. A *trivialising section* of L is a section with no zero. Trivialising sections multiply (of LM), invert (of L⁻¹), divide (of L/M), scale by nonzero constants and raise to every integer power (of L^n, n ∈ ℤ). If u is a trivialising section of L/M, then f ↦ uf is a bijection from Γ(M) onto Γ(L).

(c) *Classes.* Pic(X) is the group of line bundles modulo the subgroup of those having a trivialising section, and cls(L) is the class of L. cls(L) = 1 if and only if L has a trivialising section, and then for every x₀ ∈ X it has one with value 1 at x₀; cls(L) = cls(M) if and only if L/M has a trivialising section. Pic(X) is the Picard group of 𝒳 (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass`), cls(L) going to the class of the invertible sheaf of L: this is 4.2d(iii).

Route (T1).
- (a) Two u, v of class L_x have u/v and v/u regular at x, so regularity of f/u does not depend on u; the listed rules are those of AmbientAbelianVarieties 1.2(a) applied to quotients f/u. A frame at x is any u of class L_x. Equality: a common frame f at x has f/u_L and f/u_M regular and nonzero at x, so u_L/u_M ∈ R_x. Patching: let u_x be t_x with the value 1 at its zeros; for y near x, u_x/u_y agrees near y with t_x/t_y, regular and nonzero at y, so the classes of the u_x define a line bundle at which t_x is a frame.
- (b) The support of a section is open because a section nonzero at x is nonzero near x; a closed zero set containing a dense set is everything. On irreducible X two nonempty open sets meet, so the supports of two nonzero sections meet and their product is nonzero there. The rules for trivialising sections are those of (a) at every point; the bijection has inverse f ↦ f/u.
- (c) The subgroup of line bundles with a trivialising section is a subgroup by (b); a trivialising section u may be replaced by u/u(x₀).

*Needs:* AmbientAbelianVarieties §1.1(d); AmbientAbelianVarieties §1.2(a).

Locators: OAI26lib SAV/Line/Core.lean (Line, Line.RegAt, Line.exists_frame, Line.regAt_one, Line.RegAt.congr, Line.RegAt.eventually, Line.RegAt.nz, Line.RegAt.add, Line.RegAt.mul, Line.RegAt.inv, Line.ext, Line.exists_line) for (a); SAV/Line/Sections.lean (Line.RegAt.mul_iff, Line.RegAt.div_iff, Line.RegAt.test, Line.Γ, Line.mul_mem, Line.pow_mem, Line.prod_mem, Line.div_mem, Line.isOpen_support, Line.eq_zero_of_dense, Line.eq_of_dense, Line.dense_support, Line.mul_ne_zero_of_mem, Line.Unit with its laws, Line.Unit.map_iff) for (b); SAV/Line/Sections.lean (Pic, cls, Line.exists_unit) for (c).

*Status:* T1; the identification with the scheme in (a) and (c) is 4.2d.

**Checks.**

- *A point.* For X = ℙ⁰, every nowhere-zero function is a nonzero constant, regular at the point, so U(X)/R_x is trivial: 1 is the only line bundle, its trivialising sections are the nonzero constants, and Pic(X) is trivial.
- *Irreducibility in (b).* For X = {[1 : 0], [0 : 1]} ⊆ ℙ¹ the topology is discrete and every function is regular at both points (at [1 : 0] take g = coord_0, of degree 1: g·f is f([1 : 0])·coord_0). The indicator functions of the two points are nonzero sections of 1 with product 0; X is reducible, which is why the product statement of (b) asks X irreducible.
- *Classes versus line bundles.* On the plane cubic E of the Checks of 4.2, [−1]*O(1) and O(1) are different line bundles with the same class: equality of line bundles is finer than equality in Pic(X).

### 4.2 The hyperplane bundle, pullback, products and fullness

Let X, Y be projective algebraic sets.

(a) *The hyperplane bundle and fullness.* There is exactly one line bundle O(1) on X of which every coordinate function coord_i is a section; coord_lead(x) is a frame for it at x. For d ∈ ℕ and i with coord_i(x) ≠ 0, a function f is regular for O(1)^d at x if and only if f/coord_i^d is regular at x. forms_d(X) ⊆ Γ(O(1)^d). *Completion:* if f is regular for O(1)^d at x, there are e ∈ ℕ and g ∈ forms_e(X) with g(x) ≠ 0 and f·g ∈ forms_(d+e)(X). X is *full* if for every d ∈ ℕ every function f such that f/coord_i^d is regular at x whenever coord_i(x) ≠ 0 lies in forms_d(X); X is full if and only if Γ(O(1)^d) = forms_d(X) for every d ∈ ℕ, and if and only if Γ(O(1)^d) ⊆ forms_d(X) for every d ∈ ℕ. If X is saturated in degree d (AmbientAbelianVarieties 1.4(b)), then Γ(O(1)^d) = forms_d(X); hence this holds for all large d, and X is full if it is saturated in every degree. O(1) is the restriction to 𝒳 of the twisting sheaf O(1) of Proj ℂ[x_i], with the bases in which each x_i reads as coord_i: this is 4.2d(iv).

(b) *Pullback.* For every map φ : X → Y there is a homomorphism φ* from line bundles on Y to line bundles on X such that, if φ is regular, s∘φ is regular for φ*L at x whenever s is regular for L at φ(x); for regular φ this property determines φ*. For regular maps: (ψ∘φ)* = φ*ψ*, id* = id, and the pullback along a constant map is 1; s ∈ Γ(L) gives s∘φ ∈ Γ(φ*L), and trivialising sections pull back to trivialising sections, so φ* preserves classes (cls L = cls M gives cls φ*L = cls φ*M). If moreover ψ : Y → X is regular with φ∘ψ = id_Y, then s∘φ ∈ Γ(φ*L) if and only if s ∈ Γ(L). A presentation s of a regular φ of degree d is a section of O(1)^d/φ*O(1); conversely, if X is full, every section of O(1)^d/φ*O(1) is a presentation of φ of degree d. For regular φ, φ* is the pullback along the morphism 𝒳 → 𝒴 of AmbientAbelianVarieties 3.10(e), with the pulled-back bases: this is 4.2d(v). For a map φ that is not regular the homomorphism φ* is a choice with no further property, and no statement uses it.

(c) *Products and closed subsets.* On X × Y, O(1) = pr₁*O(1)·pr₂*O(1). For regular f : Z → X and g : Z → Y, (f, g)*O(1) = f*O(1)·g*O(1); for y ∈ Y the slice x ↦ (x, y) pulls O(1) of X × Y back to O(1) of X, and for x ∈ X the slice y ↦ (x, y) pulls it back to O(1) of Y. For a closed subset s ⊆ X (a projective algebraic set with the same coordinates, AmbientAbelianVarieties 1.3(b)), O(1) of s is the pullback of O(1) of X along the inclusion; for regular f : X → Y with values in a closed s ⊆ Y, the pullback of O(1) of s along f, viewed as a map into s, is f*O(1).

Route (T1).
- (a) Existence: by 4.1(a) patching with t_x = coord_lead(x); for y near x, coord_lead(x)/coord_lead(y) is regular at y (AmbientAbelianVarieties 1.2(a)); every coord_i is then a section (its quotient by the frame is regular where the frame is nonzero). Uniqueness: two such bundles share the frame coord_lead(x) at x (4.1(a)). The criterion is 4.1(a) with the frame coord_i^d of O(1)^d. A form of degree d divided by coord_lead(x)^d is regular at x. Completion: f/coord_lead(x)^d is regular at x, so g·f/coord_lead(x)^d is a form of degree e for some form g of degree e with g(x) ≠ 0, and multiplying by coord_lead(x)^d gives a form of degree d + e. Γ(O(1)^d) ⊆ forms_d(X) is the definition of full read through the frames coord_i^d. Saturation: a section f of O(1)^d satisfies the hypothesis of saturation in degree d by the completion, and AmbientAbelianVarieties 1.4(b) gives saturation in every large degree.
- (b) For regular φ, build φ*L by 4.1(a) patching from the frames t∘φ, t a frame of L at φ(x): the pullback of a function regular at φ(x) is regular at x (AmbientAbelianVarieties 1.2(b)), and t∘φ is nonzero near x by continuity. The construction is made once, so the identities are equalities of line bundles by common frames (4.1(a)); for a constant map the frame t(y)·1 is a constant. Right inverse: s = (s∘φ)∘ψ. Presentations: s·(coord_i∘φ) is a form, hence a section of O(1)^d, and coord_lead(φ(x))∘φ is a frame of φ*O(1) at x, so s is a section of O(1)^d/φ*O(1) by 4.1(a); conversely s·(coord_i∘φ) lies in Γ(O(1)^d) = forms_d(X) when X is full.
- (c) The products coord_i(x)·coord_j(y) are frames on both sides; the projections and pairs are regular (AmbientAbelianVarieties 1.3(a)), and the inclusion of s and the corestriction of f are regular (AmbientAbelianVarieties 1.3(b)); apply the uniqueness of (a) and (b).

*Needs:* §4.1; AmbientAbelianVarieties §1.1(b); AmbientAbelianVarieties §1.2(a); AmbientAbelianVarieties §1.2(b); AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §1.3(b); AmbientAbelianVarieties §1.4(b).

Locators: OAI26lib SAV/Line/Basic.lean (hyper, var_mem_Γ, eq_hyper, regAt_hyper_pow, forms_le_Γ, Full.Γ_eq, full_of_Γ_le, Line.RegAt.exists_mul_form) and SAV/Line/Full.lean (Full) and SAV/Line/Saturation.lean (Saturated.Γ_eq, eventually_Γ_eq, full_of_saturated) for (a); SAV/Line/Pull.lean (pull, Line.RegAt.comp, Line.comp_mem, Line.Unit.comp, pull_comp, pull_id, pull_const, cls_pull_one, cls_pull_congr, Line.comp_mem_iff, Presents.mem_Γ, Full.presents_iff) for (b); SAV/Line/Product.lean (prod_hyper, pull_prod_hyper, the two slice lemmas, sub_hyper, pull_sub_hyper) for (c).

*Status:* T1; the identifications with the scheme in (a) and (b) are 4.2d.

**Checks.**

- *Not full.* For X = {[1 : 0], [0 : 1]}, Γ(O(1)^0) = Γ(1) is the space of all functions on X, of dimension 2 (Checks of 4.1), while forms_0(X) is the constants, of dimension 1; so X is not full. This agrees with AmbientAbelianVarieties 1.4(b), by which X is not saturated in degree 0.
- *Fullness in the converse.* On X = {[1 : 0], [0 : 1]} every nowhere-zero function is regular at both points, so every line bundle is 1, O(1) = 1 among them, and every function is a section of O(1)^0/id*O(1). A presentation s of the identity of degree 0 needs s·coord_0 and s·coord_1 constant: the first takes the values s([1 : 0]) and 0, so s([1 : 0]) = 0, and the second the values 0 and s([0 : 1]), so s([0 : 1]) = 0. Hence 0 is the only presentation of degree 0, while the section 1 is nonzero: the converse of (b) fails on this X, which is not full.
- *A presentation and a pullback.* For φ : ℙ¹ → ℙ², [u₀ : u₁] ↦ [u₀² : u₀u₁ : u₁²], the normalised coordinates of φ([1 : t]) are (1, t, t²) and of φ([0 : 1]) are (0, 0, 1). The constant s = 1 satisfies s·(coord∘φ) = (x₀², x₀x₁, x₁²) evaluated at coord, so it presents φ in degree 2, and 1 is a section of O(1)²/φ*O(1); indeed φ*O(1) = O(1)² as line bundles, with the common frames coord_0² = coord_0∘φ and coord_1² = coord_2∘φ. The only presentation of φ of degree 1 is 0: at [1 : t], s = a + bt and s·t² = c + dt for constants a, b, c, d and every t, which forces a = b = c = d = 0, and then s([0 : 1]) = d = 0; while coord_0 presents φ in degree 3, s·(coord∘φ) being (x₀³, x₀²x₁, x₀x₁²) at coord.
- *The cubic E and negation.* Let E ⊆ ℙ² be the cubic y²z = x³ + z³ with coordinates ordered (X, Y, Z), origin O = [0 : 1 : 0] and negation [X : Y : Z] ↦ [X : −Y : Z]. On normalised coordinates, coord(−x) = ε(x)·(coord_X(x), −coord_Y(x), coord_Z(x)) with ε(x) = −1 at the three points led by Y (O, [0 : 1 : 1], [0 : −1 : 1]) and ε(x) = 1 at the others. The function −ε is a trivialising section of N = O(1)/[−1]*O(1): at a point led by X or Z the frame coord_i/(coord_i∘[−1]) of N is ε, and at a point led by Y it is −ε, so −ε divided by the frame is the constant −1 or 1. Hence cls([−1]*O(1)) = cls(O(1)). But [−1]*O(1) ≠ O(1) as line bundles: otherwise N = 1 and −ε would be a nowhere-zero function regular at every point of the irreducible E, hence constant (AmbientAbelianVarieties 1.5(g)), while it takes the values 1 at O and −1 at [2 : 3 : 1].

### 4.2d Line bundles on X and invertible sheaves on 𝒳

Let X be a projective algebraic set with scheme 𝒳, and for an open set V of 𝒳 let V(ℂ) = V ∩ X (Conventions). Regularity of a function on V(ℂ) at a point of V(ℂ), or regularity for a line bundle, is read on any extension of the function to X (it depends only on the function near the point, 4.1(a)).

(i) *Regular functions.* For every open V of 𝒳, restriction to closed points is an injective ring homomorphism from O_𝒳(V) onto the ring of functions V(ℂ) → ℂ regular at every point of V(ℂ).

(ii) *The invertible sheaf of a line bundle.* For a line bundle L on X, the functions on V(ℂ) regular for L at every point of V(ℂ), with O_𝒳(V) acting through (i), form an invertible sheaf ℒ_L on 𝒳 (a `TauCeti.AlgebraicGeometry.InvertibleSheaf`), and evaluation f ↦ f(x) identifies its fibre at x ∈ X with ℂ; let b_x be the basis vector of value 1. Then L ↦ (ℒ_L, (b_x)_(x ∈ X)) is a bijection from line bundles on X onto the isomorphism classes of pairs of an invertible sheaf on 𝒳 and a basis of its fibre at each point of X, where isomorphisms carry bases to bases. It carries LM to the tensor product with the product bases, and 1 to O_𝒳 with the bases 1.

(iii) *Picard groups.* L ↦ the class of ℒ_L induces a group isomorphism λ_X from Pic(X) onto `TauCeti.AlgebraicGeometry.LineBundleClass` 𝒳; L has a trivialising section if and only if ℒ_L is isomorphic to O_𝒳; and Γ(L) is the space of global sections of ℒ_L.

(iv) *The hyperplane bundle.* Let i : 𝒳 → ℙ(ℂ^ι) be the closed immersion and O(d) the twisting sheaf `AlgebraicGeometry.Proj.twistingSheaf` of degree d ∈ ℤ. For every d ∈ ℕ, ℒ_(O(1)^d) is isomorphic to i^*O(d) by an isomorphism sending the section of O(d) given by a homogeneous polynomial P of degree d to the function x ↦ P(coord x); and λ_X(cls O(1)^d) is the class of i^*O(d) for every d ∈ ℤ. Consequently Γ(O(1)^d) is the space of global sections of i^*O(d), and X is full if and only if, for every d ∈ ℕ, every global section of i^*O(d) is the restriction of a homogeneous polynomial of degree d.

(v) *Pullback.* For a regular map φ : X → Y, with φ̃ : 𝒳 → 𝒴 the morphism that φ determines (AmbientAbelianVarieties 3.10(e)), and every line bundle M on Y, ℒ_(φ*M) is isomorphic to φ̃^*ℒ_M with the pulled-back bases; hence λ_X(cls φ*M) is the pullback of λ_Y(cls M) along φ̃ (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.pullback`).

(vi) *Products.* Under the identification of the scheme of X × Y with 𝒳 ×_ℂ 𝒴, under which the projections correspond (AmbientAbelianVarieties 3.10(e)), λ_(X×Y)(cls(pr₁*L·pr₂*M)) = pr₁^*λ_X(cls L)·pr₂^*λ_Y(cls M) for line bundles L on X and M on Y.

(vii) *Irreducible sets.* If X is irreducible, 𝒳 is integral, proper and geometrically integral over ℂ. For every projective algebraic set Y the projection 𝒳 ×_ℂ 𝒴 → 𝒴 is then proper, flat and of finite presentation with geometrically integral fibres, and 𝒴 is reduced and Noetherian.

(i) is a statement about the objects of AmbientAbelianVarieties and belongs with its 3.10(e), whose identification of regular maps with morphisms it complements; it is stated here, where it is first used.

Route (T1).
- (i) 𝒳 is of finite type over ℂ, hence a Jacobson space (Mathlib `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace`), and its closed points are its ℂ-points (Mathlib `AlgebraicGeometry.pointEquivClosedPoint`). Injectivity: if s ∈ O_𝒳(V) vanishes at every closed point of V, its nonvanishing locus is an open set containing no closed point, hence empty (Mathlib `nonempty_inter_closedPoints`), and s = 0 because 𝒳 is reduced (Mathlib `AlgebraicGeometry.basicOpen_eq_bot_iff`). The basic opens D₊(h) ∩ 𝒳 with h homogeneous of positive degree form a basis (Tau Ceti `AlgebraicGeometry.Proj.isBasis_basicOpen_pos`), and on such a set a section is a/h^r with a homogeneous of degree r·deg h; the function x ↦ a(coord x)/h(coord x)^r is regular at every point of D₊(h)(ℂ) by the criterion of AmbientAbelianVarieties 1.2(a). Conversely, a function f regular at every point of V(ℂ) is, near each x, the function of a/g with a, g ∈ forms_d(X) and g(x) ≠ 0, which defines a section on D₊(g) ∩ V; two such sections agree at the closed points of their overlap, hence agree by injectivity, and glue to a section with function f.
- (ii) If t is a frame for L at x, it is regular for L and nonzero on an open W(ℂ) ∋ x (4.1(a)), and f ↦ f/t is an isomorphism from ℒ_L on W onto O_𝒳 on W by (i) and the criterion of 4.1(a); so ℒ_L is invertible (Tau Ceti `TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible_iff_exists_isOpenCover`). Writing f = g·t near x, f(x) = g(x)·t(x) vanishes exactly when g lies in the maximal ideal at x, which identifies the fibre with ℂ. Conversely, given (ℒ, b), a generator s of ℒ on an open U defines the function u_s on U(ℂ) whose value at y is the coordinate of s at y in the basis b_y; it has no zero, and for two generators u_(s′)/u_s is the function of a unit of O_𝒳 on the overlap, regular and nowhere zero by (i). Extending each u_s by 1 off U(ℂ), their classes define a line bundle (4.1(a)), and isomorphisms carrying bases to bases leave the u_s unchanged. The two constructions are inverse, frames corresponding to generators, and frames of L and M multiply to frames of LM.
- (iii) λ_X is a homomorphism by (ii). ℒ_L ≅ O_𝒳 (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.mk_eq_one_iff`) means a global generator, which by (ii) is a section of L with no zero, that is a trivialising section; so λ_X is well defined on Pic(X) and injective. It is onto: the fibre of an invertible sheaf ℒ at x is a one-dimensional ℂ-space, so bases b_x exist, and (ii) gives L with ℒ_L ≅ ℒ. Γ(L) is ℒ_L(𝒳) by definition. Equivalently, a second description: with F* the sheaf of nowhere-zero functions on the opens of X and O* its subsheaf of regular ones, line bundles are the global sections of F*/O*, by local representability; their quotient by the image of the global sections of F* is Pic(X), which is H¹(X, O*), and through (i) and the correspondence of opens this is H¹ of the units of 𝒳, the Picard group of SchemeAndStackFoundations §2.11.
- (iv) On D₊(x_j) ∩ 𝒳 the section x_j generates i^*O(1), and the ratios x_k/x_j have the functions coord_k/coord_j (regular where coord_j ≠ 0, AmbientAbelianVarieties 1.2(a)). With b_x = x_lead(x) ⊗ 1 one has x_k ⊗ 1 = coord_k(x)·b_x, so (i^*O(1), b) corresponds under (ii) to the line bundle of which every coord_k is a section, which is O(1) (4.2(a)). Tensor powers give degree d ∈ ℕ, and λ_X and the restriction of `AlgebraicGeometry.Proj.lineBundleClass_twistingSheaf_eq_zpow` (in the form `TauCeti.SymmetricAlgebra.lineBundleClass_twistingSheaf_eq_zpow` for the polynomial ring) are homomorphisms in d, which gives every d ∈ ℤ. The criterion for fullness is 4.2(a) read through (iii).
- (v) A frame t of M at φ(x) pulls back to the frame t∘φ of φ*M (4.2(b)); the corresponding generator of ℒ_M pulls back along φ̃ to a generator of φ̃^*ℒ_M whose function is t∘φ, since φ̃ is φ on closed points (AmbientAbelianVarieties 3.10(e)). Compare through (ii); for classes use Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.pullback_mk`.
- (vi) The projections are regular (AmbientAbelianVarieties 1.3(a)) and correspond to the scheme projections; apply (v) and the multiplicativity of λ.
- (vii) 𝒳 is closed in projective space, hence proper over ℂ; it is irreducible, being the closure of the irreducible set X of its closed points, and reduced, hence integral. Over the algebraically closed field ℂ it is geometrically reduced (Tau Ceti `TauCeti.AlgebraicGeometry.isReduced_pullback_of_perfectField`) and geometrically irreducible (Tau Ceti `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed`), hence geometrically integral (Mathlib `AlgebraicGeometry.GeometricallyIntegral.of_geometricallyReduced_of_geometricallyIrreducible`). Base change along 𝒴 → Spec ℂ keeps properness, flatness (every module over a field is flat) and finite presentation, and its fibres are base changes of 𝒳 to residue fields, geometrically integral. 𝒴 is reduced and of finite type over ℂ, hence Noetherian. The route of AmbientAbelianVarieties 3.10(e) uses the same argument for ambient abelian varieties.

*Needs:* §4.1; §4.2; AmbientAbelianVarieties §1.2(a); AmbientAbelianVarieties §1.2(b); AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §3.10(e); SchemeAndStackFoundations §2.11; Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.LineBundleClass`, `TauCeti.AlgebraicGeometry.LineBundleClass.mk_eq_one_iff`, `TauCeti.AlgebraicGeometry.LineBundleClass.pullback`, `TauCeti.AlgebraicGeometry.LineBundleClass.pullback_mk`, `TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible_iff_exists_isOpenCover`, `AlgebraicGeometry.Proj.twistingSheaf`, `AlgebraicGeometry.Proj.isBasis_basicOpen_pos`, `AlgebraicGeometry.Proj.lineBundleClass_twistingSheaf_eq_zpow`, `TauCeti.SymmetricAlgebra.lineBundleClass_twistingSheaf_eq_zpow`, `TauCeti.AlgebraicGeometry.isReduced_pullback_of_perfectField`, `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed`; Mathlib `AlgebraicGeometry.Proj`, `AlgebraicGeometry.IsReduced`, `AlgebraicGeometry.basicOpen_eq_bot_iff`, `AlgebraicGeometry.pointEquivClosedPoint`, `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace`, `nonempty_inter_closedPoints`, `AlgebraicGeometry.GeometricallyIntegral.of_geometricallyReduced_of_geometricallyIrreducible`.

Locators: OAI26lib SAV/Line/Core.lean, its module documentation (line bundles with a chosen basis at every point, local frames with regular-unit transitions), which the comparison makes precise; the collection's Lean does not state it, and it is argued here, in the routes of (i)–(vii) above.

*Status:* T1, argued here.

**Checks.**

- *The projective line.* For X = ℙ¹, I(X) = 0 and 𝒳 is the projective line over ℂ, so λ_X and Tau Ceti `TauCeti.AlgebraicGeometry.projectiveLine.picardDegreeEquiv` give Pic(ℙ¹) ≅ ℤ, with cls O(1) going to the class of the twisting sheaf O(1) by (iv), of degree 1. So Pic(ℙ¹) is infinite cyclic, generated by cls O(1).
- *Two points.* For X = {[1 : 0], [0 : 1]}, 𝒳 is two reduced points and the global sections of i^*O(0) = O_𝒳 form ℂ², while the polynomials of degree 0 restrict to the constants ℂ: by (iv), X is not full, as in the Checks of 4.2.
- *The bases are needed.* On the cubic E of the Checks of 4.2, the line bundles 1 and N = O(1)/[−1]*O(1) are different, yet ℒ_N ≅ O_𝒳 through the trivialising section −ε. Under this isomorphism the bases of N become −1 at the points led by X or Z and 1 at the points led by Y, and no automorphism of O_𝒳, a nonzero constant, carries them to the bases 1 of the trivial bundle. Forgetting the bases in (ii) would identify 1 and N.

### Examples

The projective line, with Pic ≅ ℤ generated by cls O(1); the two-point set {[1 : 0], [0 : 1]}, which is not full and whose ring of sections Γ(1) is not a domain; the conic map ℙ¹ → ℙ², presented by the constant 1 in degree 2; the cubic y²z = x³ + z³, on which [−1]*O(1) and O(1) are different line bundles with the same class.

### Dependencies

4.1 needs AmbientAbelianVarieties §1.1(d); AmbientAbelianVarieties §1.2(a). 4.2 needs 4.1; AmbientAbelianVarieties §1.1(b); AmbientAbelianVarieties §1.2(a); AmbientAbelianVarieties §1.2(b); AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §1.3(b); AmbientAbelianVarieties §1.4(b). 4.2d needs 4.1, 4.2; AmbientAbelianVarieties §1.2(a); AmbientAbelianVarieties §1.2(b); AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §3.10(e); SchemeAndStackFoundations §2.11; and the Tau Ceti and Mathlib declarations named there.

## Layer 5: the cube law, standard embeddings and re-embedding

This layer proves the cube law for line bundles on products of irreducible projective algebraic sets, from the scheme theorems through 4.2d; deduces that symmetric classes on an ambient abelian variety are quadratic; defines law data and standard varieties and proves that a full ambient abelian variety with symmetric O(1) is standard; and re-embeds every ambient abelian variety until it is standard.

### 5.3 The cube law

The *cube law* is the statement that the following three properties hold for all projective algebraic sets X, Y, Z, with no group law, smoothness or normality assumed (the collection packages it as a class with three fields, CubeLaw). For a line bundle L on X × Y and y ∈ Y write L_y for the pullback of L along x ↦ (x, y), and for x ∈ X write L^x for its pullback along y ↦ (x, y).

(1) *Closedness.* If X is irreducible and L is a line bundle on X × Y, the set of y ∈ Y with cls(L_y) = 1 is closed in Y.

(2) *Seesaw.* If X is irreducible, x₀ ∈ X, and L is a line bundle on X × Y with cls(L_y) = 1 for every y ∈ Y and cls(L^(x₀)) = 1, then cls(L) = 1.

(3) *Cube.* If X, Y, Z are irreducible with points x₀, y₀, z₀, and L is a line bundle on X × (Y × Z) whose pullbacks along q ↦ (x₀, q) on Y × Z, along (x, z) ↦ (x, (y₀, z)) on X × Z and along (x, y) ↦ (x, (y, z₀)) on X × Y all have class 1, then cls(L) = 1.

*The cube law holds* (the collection's term cubeLaw, which takes no class argument).

Route (T1). The collection proves the cube law by a point-set route of its own (OAI26lib, the proof files below), which is not restated; here (1)–(3) are known theorems on schemes read on closed points through 4.2d. By 4.2d(ii)–(vi) a line bundle L on X × Y is the invertible sheaf ℒ = ℒ_L on 𝒳 ×_ℂ 𝒴 with bases at the closed points, restriction to X × {y} or {x₀} × Y is pullback along the corresponding morphism, and cls is the class in the Picard group. For X irreducible, f : 𝒳 ×_ℂ 𝒴 → 𝒴 is proper, flat and of finite presentation with geometrically integral fibres, and 𝒴 is reduced and Noetherian (4.2d(vii)).
- (3) is the theorem of the cube over a field, JacobianChallenge §E.1, for 𝒳 and 𝒴 (proper and geometrically integral with the rational points x₀, y₀), the connected 𝒵 (irreducible by 4.2d(vii)) with z₀, and the invertible sheaf ℒ on 𝒳 ×_ℂ (𝒴 ×_ℂ 𝒵), whose restrictions to the three faces are trivial by 4.2d(iii) and (v).
- (1) By AlgebraicModuliForArithmeticGeometry §7.2 (universal functions), O_T → (f_T)_*O is an isomorphism for every 𝒴-scheme T, the fibres being geometrically reduced and connected; so the relative Picard sheaf of f is an algebraic space (ComplexComparisonPartII §C3.2d.2), separated over 𝒴 because the geometric fibres are integral (ComplexComparisonPartII §C3.2d.3). Its zero section is therefore a closed immersion, and its preimage under the 𝒴-point given by the class of ℒ is a closed subscheme T of 𝒴. At a closed point y, with residue field ℂ, the class of ℒ restricted to 𝒳 × {y} vanishes in the relative Picard sheaf if and only if that restriction is trivial (AlgebraicModuliForArithmeticGeometry §7.6.1, relativePicardKernel, since Pic(Spec ℂ) = 0). So the set of (1) is the set of closed points of T, closed in Y (Conventions: the topology of Y is that of the closed points of 𝒴).
- (2) is the seesaw principle, AbelianSchemesAndArithmeticModuli §A1.4 (relativeSeesaw), for f and its section (x₀, id). By hypothesis T contains every closed point of 𝒴; closed points are dense (Mathlib `closure_closedPoints`), so T = 𝒴, and T is all of 𝒴 as a subscheme since 𝒴 is reduced. Hence the class of ℒ vanishes in the relative Picard sheaf at every point, so ℒ is trivial on every geometric fibre, and ℒ ≅ f^*(ℒ restricted to {x₀} × 𝒴), which is trivial by hypothesis and 4.2d(v).

*Needs:* §§4.1, 4.2 and 4.2d; AmbientAbelianVarieties §3.10(e); JacobianChallenge §E.1; AbelianSchemesAndArithmeticModuli §A1.4; ComplexComparisonPartII §§C3.2d.2–C3.2d.3; AlgebraicModuliForArithmeticGeometry §§7.2 and 7.6.1; Mathlib `closure_closedPoints`.

Locators: OAI26lib SAV/Line/CubeLaw.lean (CubeLaw with its fields isClosed_triv, seesaw, cube) and SAV/Line/Cube.lean (cubeLaw); the collection's own proof runs through SAV/Line/{Seesaw, Clearing, FiberTests, KernelTest, Detection, Evaluation, Family, Interpolation}.lean (isClosed_trivial and trivial_of_rows are fields (1) and (2)).

*Status:* T1; the cube law is proved in the collection's Lean development with no class argument.

**Checks.**

- *Three faces are needed.* On ℙ¹ × ℙ¹ × ℙ¹ the line bundle pr₁*O(1) pulls back to 1 along q ↦ (x₀, q) (a constant map into the first factor, 4.2(b)), but along (x, z) ↦ (x, (y₀, z)) it pulls back to pr₁*O(1) on ℙ¹ × ℙ¹, whose restriction to ℙ¹ × {z} is O(1), of class a generator of Pic(ℙ¹) ≅ ℤ (Checks of 4.2d); so triviality on one face does not give triviality, consistent with (3).
- *Irreducibility in the seesaw.* Let X = {a, b} = {[1 : 0], [0 : 1]} and Y = ℙ¹, so that X × Y is two disjoint copies of ℙ¹, both open. The line bundle L with frame 1 at the points of {a} × Y and frame coord_lead(y)(y) at the points (b, y) exists by patching (4.1(a)). Every L_y lives on a two-point set and has class 1 (Checks of 4.1), and L^a = 1; but L^b = O(1) on ℙ¹, of nontrivial class, so cls(L) ≠ 1. The seesaw (2) fails for this reducible X, which is why it asks X irreducible.

### 5.4 Quadraticity, law data and standard embeddings

Let X be an ambient abelian variety, and write H = O(1) on X, H₂ = O(1) on X × X, N_n = H^(n²)/[n]*H for n ∈ ℤ, and Q = H₂²/(s*H·d*H) on X × X, where s(x, y) = x + y and d(x, y) = x − y.

(a) *Quadraticity.* Assume the cube law. Let L be a line bundle on X with cls([−1]*L) = cls(L), S a projective algebraic set and x, y : S → X regular maps. Then cls((x + y)*L)·cls((x − y)*L) = cls(x*L)²·cls(y*L)², and cls((n·x)*L) = cls(x*L)^(n²) for every n ∈ ℤ (n² = |n|²).

(b) *Law data and standard varieties.* Law data for X are functions ν_n : X → ℂ (n ∈ ℤ) and π : X × X → ℂ with polynomials M_(n,i) (n ∈ ℤ, i ∈ ι) in the coordinates of X and A_(i,j) (i, j ∈ ι) in the Segre coordinates of X × X. They are *valid* if:
- ν_n and π have no zero; ν_n(0) = 1, π(x, 0) = 1, π(0, y) = ν_(−1)(y) and π(x, x) = ν_2(x);
- ν_(mn)(x) = ν_m(nx)·ν_n(x)^(m²) for all m, n ∈ ℤ and x;
- π(nx, ny)·ν_n(x)²·ν_n(y)² = π(x, y)^(n²)·ν_n(x + y)·ν_n(x − y) for all n ∈ ℤ and x, y;
- M_(n,i) is homogeneous of degree n² with value ν_n(x)·coord_i(nx) at coord(x);
- A_(i,j) is homogeneous of degree 2 with value π(x, y)·coord_i(x + y)·coord_j(x − y) at the Segre coordinates of (x, y);
- for every g ∈ AutC under which X is stable (AmbientAbelianVarieties 2.6(a)), ν_n(act_g x) = g(ν_n(x)), π(act_g x, act_g y) = g(π(x, y)), and g fixes the coefficients of every M_(n,i) and every A_(i,j).

X is *standard* if it is full and has valid law data. For X standard fix one valid law data (a choice from this existence), and write D_i = M_(2,i), the duplication forms, homogeneous of degree 4 with value ν_2(x)·coord_i(2x). Then: x ↦ ν_n(x)·coord_i(nx) is a form of degree n²; (x, y) ↦ π(x, y)·coord_i(x + y)·coord_j(x − y) is a form of degree 2 on X × X; ν_n is a trivialising section of N_n and π a trivialising section of Q; π(0, 0) = 1; and if X is defined over F ∈ Amb and x, y are rational over F, then ν_n(x) and π(x, y) lie in F and the coefficients of every M_(n,i), D_i and A_(i,j) lie in F.

(c) *The term standard.* Assume the cube law. Every ambient abelian variety X that is full and has cls([−1]*O(1)) = cls(O(1)) is standard. Conversely, a standard X has cls([−1]*O(1)) = cls(O(1)). The hypothesis of the cube law is met by 5.3.

(d) *Closed forms.* By 5.3, (a) holds for every ambient abelian variety with no hypothesis beyond its own, and every full ambient abelian variety with cls([−1]*O(1)) = cls(O(1)) is standard.

Route (T1).
- (a) AbelianSchemesAndArithmeticModuli §A1.5 for the abelian variety 𝒳 (AmbientAbelianVarieties 3.10(e)), viewed as an abelian scheme over Spec ℂ (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety`, AbelianSchemesAndArithmeticModuli §A0.1), and the invertible sheaf ℒ_L of 4.2d, rigidified at 0 by a basis of its fibre and symmetric because λ_X(cls [−1]*L) = λ_X(cls L) (4.2d(iii) and (v)). Its sum–difference isomorphism s^*ℒ ⊗ d^*ℒ ≅ pr₁^*ℒ² ⊗ pr₂^*ℒ² on 𝒳 ×_ℂ 𝒳, pulled back along the morphism of (x, y) : S → X × X, and its [n]^*ℒ ≅ ℒ^(n²), pulled back along x, give the two identities through 4.2d(iii), (v) and (vi), the sum, difference and multiplication maps being the morphisms of the group law (AmbientAbelianVarieties 3.10(e)). The collection derives (a) instead from field (3) of the cube law: for P(x, y) = (x + y)*L/(x*L·y*L), P(p, q + r)/(P(p, q)·P(p, r)) on X × (X × X) has class 1 on the three faces, so cls P is additive in its second argument, and a_n = cls((nx)*L) satisfies a_0 = 1 and a_(n+1)·a_(n−1) = a_n²·a_1², whence a_n = a_1^(n²).
- (b) The forms: M_(n,i) and A_(i,j) evaluate to the stated functions (AmbientAbelianVarieties, Conventions). Sections: ν_n·(coord_i∘[n]) is a form of degree n², so ν_n is a presentation of [n] of degree n², hence a section of N_n by 4.2(b), with no zero; π·(coord_(i,j)∘(s, d)) is a form of degree 2 on X × X, so π presents (s, d) : X × X → X × X in degree 2 and is a section of H₂²/(s, d)*H₂ = Q (4.2(c)). π(0, 0) = 1 is π(x, 0) = 1 at x = 0. Rationality: for g fixing F, X is stable under g and act_g fixes x and y, so ν_n(x) = g(ν_n(x)) and π(x, y) = g(π(x, y)); likewise the coefficients are fixed by every g fixing F; LocalDifferentsThroughEmbeddings 1.1(d) puts them in F.
- (c) By (a) with S = X, x = id and n ∈ ℤ, and with S = X × X and the projections, N_n and Q have class 1; let ν_n and π be their trivialising sections with value 1 at 0 (4.1(c)). Uniqueness: two trivialising sections of one line bundle on an irreducible projective algebraic set that agree at one point are equal, their quotient being a nowhere-zero function regular at every point, hence constant (AmbientAbelianVarieties 1.5(g)); X × X is irreducible (AmbientAbelianVarieties 1.5(e)). The identities follow from equalities of line bundles, by 4.2(b)–(c): Q pulls back along x ↦ (x, 0) to H²/(H·H) = 1, along y ↦ (0, y) to H²/(H·[−1]*H) = N_(−1), and along the diagonal to H⁴/[2]*H = N_2; N_(mn) = [n]*N_m·N_n^(m²); and with a = pr₁*H, b = pr₂*H, σ = (n·s)*H and δ = (n·d)*H on X × X, both ([n] × [n])*Q·pr₁*N_n²·pr₂*N_n² and Q^(n²)·s*N_n·d*N_n equal (ab)^(2n²)/(σδ). The two sides of each identity are then trivialising sections of the same line bundle equal to 1 at the origin. X × X is full: for f ∈ Γ(H₂^d) each f(·, y) lies in forms_d(X) (4.2(a) and the slices of 4.2(c)); with a basis b_1, …, b_r of forms_d(X) and points x_1, …, x_r with det(b_k(x_l)) ≠ 0 (AmbientAbelianVarieties 1.5(b)), f(x, y) = Σ_k b_k(x)·c_k(y) with each c_k a linear combination of the functions f(x_l, ·), which are forms of degree d on X; so f ∈ forms_d(X × X) (AmbientAbelianVarieties 1.3(a)). Hence by 4.2(b) ν_n presents [n] in degree n² and π presents (s, d) in degree 2. For g under which X is stable, gal_g ν_n and gal_g π (AmbientAbelianVarieties 2.6(c)) present the same maps, act_g being additive and gal_g fixing the coordinate functions and preserving forms, have no zero and are 1 at 0; so they equal ν_n and π, which gives the conjugation clauses. Put M_(n,i) = P_(n²)(ν_n·(coord_i∘[n])) and A_(i,j) = P_2(π·(coord_(i,j)∘(s, d))), with the equivariant representatives of AmbientAbelianVarieties 2.7(b): stable g fix their coefficients. Conversely, for X standard, ν_(−1) has no zero and presents [−1] in degree 1, so it is a trivialising section of H/[−1]*H (4.2(b)), and cls([−1]*H) = cls(H).
- (d) Apply (a) and (c) with the cube law given by 5.3.

The classical form of (b)–(c), over any field and for every integer n, is HeightsRationalPointsAndObstructions §0.25 (quartic duplication, the case n = 2) together with the section this roadmap adds at the end of HeightsRationalPointsAndObstructions Layer 0, stated under "Exact supplier contracts" below: multiplication by n by forms of degree n², the sum–difference map by forms of degree 2 in Segre coordinates, and the uniqueness and equivariance of the rigidified isomorphisms. It is a comparison; the route above does not use it.

*Needs:* §§4.1, 4.2, 4.2d and 5.3; AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §1.5(b); AmbientAbelianVarieties §1.5(e); AmbientAbelianVarieties §1.5(g); AmbientAbelianVarieties §2.6(a); AmbientAbelianVarieties §2.6(b); AmbientAbelianVarieties §2.6(c); AmbientAbelianVarieties §2.6(d); AmbientAbelianVarieties §2.7(b); AmbientAbelianVarieties §3.10(e); LocalDifferentsThroughEmbeddings §1.1(d); AbelianSchemesAndArithmeticModuli §§A0.1 and A1.5; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety`.

Locators: OAI26lib SAV/Line/Quadratic.lean (cls_neg, cls_parallelogram, cls_nsmul, cls_zsmul) for (a), with SAV/Line/Bilinear.lean (poinc, cls_poinc_add) for the collection's route; SAV/Line/Standard.lean (LawData, LawData.Valid, Standard, normer, para, mulPoly, dup, addPoly, normer_mem, para_mem, Stable.normer_act, Stable.para_act, Stable.mulPoly_map, Stable.addPoly_map, Defined.normer_mem, Defined.para_mem, Defined.mulPoly_coeff_mem, Defined.dup_coeff_mem, Defined.addPoly_coeff_mem) and SAV/Line/StandardLine.lean (normerLine, paraLine, normer_unit, para_unit) for (b); SAV/Line/StandardProof.lean (standard) and SAV/Line/StandardLine.lean (symmetric) for (c), with the route files SAV/Line/{Rigid, Unique, FullProd, Separate}.lean.

*Status:* T1. standard is proved in the collection's Lean development given its class argument, which 5.3 closes; (d) is argued here.

**Checks.**

- *Degree zero and one.* M_(0,i) is homogeneous of degree 0, a constant c_i, so ν_0(x)·coord_i(0) = c_i for every x; at i = lead(0), coord_i(0) = 1, so ν_0 is constant, and ν_0(0) = 1 gives ν_0 = 1. The identity for m = n = 1 reads ν_1(x) = ν_1(x)·ν_1(x), and ν_1 has no zero, so ν_1 = 1. 
- *The diagonal.* π(x, x) = ν_2(x) matches the forms: A_(i,j)(x, x) = π(x, x)·coord_i(2x)·coord_j(0), and D_i(x)·coord_j(0) = ν_2(x)·coord_i(2x)·coord_j(0); the two agree exactly when π(x, x) = ν_2(x). With y = x, the parallelogram law of (a) reads cls((2x)*L)·cls(0*L) = cls(x*L)⁴, and the pullback along the constant map 0 is 1, which is the case n = 2 of the second identity.
- *The point.* For X = ℙ⁰ (the zero variety, coordinate vector (1)), Γ(O(1)^d) and forms_d are both the constants, so X is full; the law data are ν_n = 1, π = 1, M_(n,0) = x₀^(n²) and A_(0,0) = w₀₀², with w₀₀ the Segre coordinate.
- *The cubic.* On E: y²z = x³ + z³ (Checks of 4.2), N_(−1) = O(1)/[−1]*O(1) has the trivialising section −ε with value 1 at O, so ν_(−1) = −ε: it is 1 at O, [0 : 1 : 1] and [0 : −1 : 1] and −1 elsewhere, a trivialising section of a line bundle of class 1 that is not constant, and ν_(−1)·(coord_i∘[−1]) is the linear form M_(−1,i), with M_(−1) = (−X, Y, −Z). The identity for m = n = −1 reads 1 = ν_1(x) = ν_(−1)(−x)·ν_(−1)(x) = ε(−x)·ε(x), true because negation preserves the set of points led by Y. And π(0, y) = ν_(−1)(y) is −1 at the points led by X while π(y, 0) = 1: π is not symmetric. A plausible wrong model, ν_n a regular function equal to 1 at 0, is refuted here: ν_(−1) is not regular at O.
- *Small n.* For n = 0 the second identity of (a) says that the pullback along the constant map 0 has class 1, which is 4.2(b); for n = −1, where n² = 1, it is the hypothesis cls([−1]*L) = cls(L) pulled back along x (4.2(b)). An exponent n in place of n² would turn the case n = −1 into cls(x*L)⁻¹ = cls(x*L), a condition the hypothesis does not give; the even exponent n² is what makes the cases n and −n agree, as the symmetry of L requires.

### 5.5 The re-embedding kit and the standard re-embedding

Let X be an ambient abelian variety. A *re-embedding* of X is an ambient abelian variety Y with an additive bijection e : X → Y, regular with regular inverse, such that every g ∈ AutC under which X is stable is one under which Y is stable, with e(act_g x) = act_g(e x) for every x ∈ X.

(a) *The next re-embedding.* Let X′ be the set X with the group law of X and coordinates coord_i(x)·coord_j(−x) (i, j ∈ ι, lexicographically), the coordinates of (x, −x) in X × X. X′ is a projective algebraic set and an ambient abelian variety, and the identity X → X′ is a re-embedding. Negation permutes the coordinate functions of X′. If negation permutes the coordinate functions of X (for every i some j has coord_i(−x) = coord_j(x) for all x), then forms_d(X′) = forms_(2d)(X) for every d ∈ ℕ, and X saturated in degree 2d (AmbientAbelianVarieties 1.4(b)) implies X′ saturated in degree d.

(b) *Saturated re-embedding.* Every ambient abelian variety X has a re-embedding Y that is saturated in every degree, hence full, on which negation permutes the coordinate functions, hence with [−1]*O(1) = O(1).

(c) *The re-embedding kit.* The re-embedding kit (the collection's class ReembedKit) is the statement that every ambient abelian variety has a standard re-embedding (5.4(b)). It holds by the term reembedKit, whose explicit hypothesis is the conclusion of 5.4(c) for every ambient abelian variety: every full ambient abelian variety with cls([−1]*O(1)) = cls(O(1)) is standard. The collection applies reembedKit to standard of 5.4(c), with cubeLaw (5.3) as the instance of the cube law.

(d) *The standard re-embedding.* Every ambient abelian variety has a standard re-embedding: for every ambient abelian variety X there are a standard ambient abelian variety Y and an additive bijection e : X → Y, regular with regular inverse, such that every g ∈ AutC under which X is stable is one under which Y is stable and e(act_g x) = act_g(e x) for every x.

Route (T1).
- (a) X′ is the image of the graph of negation, a closed subset of X × X (AmbientAbelianVarieties 1.3(a)) with the same coordinates, hence a projective algebraic set (AmbientAbelianVarieties 1.3(b)); its first nonzero coordinate is coord_lead(x)(x)·coord_lead(−x)(−x) = 1. The identity X → X′ is (id, [−1]) followed by the inclusion, regular; its inverse is presented near x by s = coord_b∘[−1] with b = lead(−x), since s·coord_a = coord′_(a,b). So X′ is irreducible and its addition and negation are regular, composites of regular maps. For g stable for X, act_g commutes with negation (AmbientAbelianVarieties 2.6(b)), so g∘coord′ = coord′∘act_g, and g is stable for X′ with the same action. Permutation: coord′_(a,b)(−x) = coord_a(−x)·coord_b(x) = coord′_(b,a)(x). If negation permutes the coordinates of X, forms_1(X′) is spanned by the coord_a·(coord_b∘[−1]), which are the products coord_a·coord_c, so forms_1(X′) = forms_2(X), and then forms_d(X′) = forms_(2d)(X) by AmbientAbelianVarieties 1.1(b); saturation transfers through these equalities with degrees doubled.
- (b) X′ is saturated in every degree d > D for some D (AmbientAbelianVarieties 1.4(b)). By induction on D: if an ambient abelian variety on which negation permutes the coordinates is saturated in every degree d > D + 1, its next re-embedding is saturated in every degree d > D, since 2d > D + 1 when d > D, by (a). After D steps from X′ every degree d ≥ 1 is reached, and degree 0 holds for every irreducible projective algebraic set (AmbientAbelianVarieties 1.5(g)). Re-embeddings compose. Full by 4.2(a). [−1]*O(1) = O(1): the coordinate functions pulled back by negation are coordinate functions, hence sections of O(1), so every coordinate function is a section of [−1]*O(1) (4.2(b)), and 4.2(a) gives equality.
- (c) Apply the hypothesis to the Y of (b), which is full and has cls([−1]*O(1)) = cls(O(1)).
- (d) (c) with its hypothesis supplied by 5.4(c), whose class argument 5.3 supplies.

*Needs:* §§4.2, 5.3 and 5.4; AmbientAbelianVarieties §1.1(b); AmbientAbelianVarieties §1.2(b); AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §1.3(b); AmbientAbelianVarieties §1.4(b); AmbientAbelianVarieties §1.5(g); AmbientAbelianVarieties §2.6(a); AmbientAbelianVarieties §2.6(b); AmbientAbelianVarieties §2.6(d).

Locators: OAI26lib SAV/Line/ReembedProof.lean (nextPV, NegPerm, nextAV_negPerm, nextAV_forms, nextAV_saturated, mk_of_bound, reembed_negPerm) for (a)–(b); SAV/Line/Reembed.lean (ReembedKit) and SAV/Line/ReembedProof.lean (reembedKit) for (c); SAV/Finiteness.lean (afterBaseChange and mordellWeil, where cubeLaw is a local instance and the kit is reembedKit applied to standard) for (c)–(d).

*Status:* T1. reembedKit is proved in the collection's Lean development given its hypothesis, which 5.4(c) supplies; (d) is argued here.

**Checks.**

- *The point.* For X = ℙ⁰, X′ is one point with coordinate 1·1 = 1, negation permutes the single coordinate, and every step of (b) is the identity.
- *Symmetrisation.* For every X, the identity ι : X → X′ pulls O(1) of X′ back to O(1)·[−1]*O(1) on X as line bundles, since the frames coord_a·(coord_b∘[−1]) are products of frames of O(1) and of [−1]*O(1); this line bundle is invariant under [−1]* even when O(1) of X is not symmetric, as (a) asserts for X′.
- *The hypothesis of (a) is needed.* On the cubic E of the Checks of 4.2, negation does not permute the coordinates (coord_Y(−x) = −ε(x)·coord_Y(x)). The coordinate function coord_Y·(coord_Y∘[−1]) = −ε·coord_Y² of E′ lies in forms_1(E′) but not in forms_2(E). Otherwise −ε = Q(coord)/coord_Y² near O for a quadratic form Q, regular at O (AmbientAbelianVarieties 1.2(a)); the set where it equals −1 would then be closed near O, and it contains every point near O except the three points led by Y, so it would contain O, where −ε is 1. So forms_1(E′) ≠ forms_2(E).

### Examples

ℙ⁰, the zero variety, standard with trivial law data; the cubic y²z = x³ + z³, where ν_(−1) = −ε is not constant, π is not symmetric and the re-embedding by (x, −x) does not halve degrees; ℙ¹ × ℙ¹ × ℙ¹ with pr₁*O(1), trivial on one face of the cube only; two disjoint projective lines, on which the seesaw fails.

### Dependencies

5.3 needs 4.1, 4.2, 4.2d; AmbientAbelianVarieties §3.10(e); JacobianChallenge §E.1; AbelianSchemesAndArithmeticModuli §A1.4; ComplexComparisonPartII §§C3.2d.2–C3.2d.3; AlgebraicModuliForArithmeticGeometry §§7.2 and 7.6.1; and Mathlib `closure_closedPoints`. 5.4 needs 4.1, 4.2, 4.2d, 5.3; AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §1.5(b); AmbientAbelianVarieties §1.5(e); AmbientAbelianVarieties §1.5(g); AmbientAbelianVarieties §2.6(a); AmbientAbelianVarieties §2.6(b); AmbientAbelianVarieties §2.6(c); AmbientAbelianVarieties §2.6(d); AmbientAbelianVarieties §2.7(b); AmbientAbelianVarieties §3.10(e); LocalDifferentsThroughEmbeddings §1.1(d); AbelianSchemesAndArithmeticModuli §§A0.1 and A1.5. 5.5 needs 4.2, 5.3, 5.4; AmbientAbelianVarieties §1.1(b); AmbientAbelianVarieties §1.2(b); AmbientAbelianVarieties §1.3(a); AmbientAbelianVarieties §1.3(b); AmbientAbelianVarieties §1.4(b); AmbientAbelianVarieties §1.5(g); AmbientAbelianVarieties §2.6(a); AmbientAbelianVarieties §2.6(b); AmbientAbelianVarieties §2.6(d).

## Relation to the manuscript

OAI26TSF Definition 2.9 and the paragraph after it (p. 22) use the theorem of the cube: with P(x, y) = Θ(x + y)/(Θ(x)Θ(y)), P is biadditive and Θ(kx) ≅ Θ(x)^(k²) for integers k, by rigidified isomorphisms that commute with duplication. Θ and the embeddings are those of its Lemma 1.3 (p. 3) and of the opening of its §2 (pp. 16–17), which AmbientAbelianVarieties compares in its closing section. The differences, one each:

1. The manuscript embeds by projectively normal powers of an ample symmetric Θ; the collection takes any ambient abelian variety, with no polarisation, and reaches a standard embedding by re-embedding (5.5).
2. The manuscript cites the theorem of the cube; the collection proves its point-set form for irreducible projective algebraic sets (5.3) and derives quadraticity (5.4(a)) from it; this roadmap derives both from the scheme theorems through 4.2d.
3. The manuscript's rigidified isomorphisms are here the trivialising sections ν_n and π, with polynomial presentations, equivariant under Aut(ℂ) (5.4(b)).

## Downstream consumers

The family cites this roadmap in its own numbering, §n being the section with minor id n (Conventions).

- AmbientAbelianVarietiesPartIII: 4.1(b), 4.2(a)–(c), 5.3 and 5.4(b)–(c), for chordal distances, canonical weights and heights on standard varieties; it names 5.5 among the family's headlines.
- AmbientAbelianVarietiesPartIV: 5.3 and 5.4, for arcs, discs and the torus classes; it names 5.5 among the family's headlines.
- AmbientAbelianVarietiesPartV: 4.1(c), 4.2, 4.2d, 5.3, 5.4(a) and 5.5(c), for twists, periods, descent and the finiteness of Ш_loc(A/K).
- ArcsAndDiscsOnAmbientAbelianVarieties and its later parts: 5.4, 5.4(b) and 5.4(c), for standard varieties and their law data at infinitesimal points.
- SmallSectionsOnAmbientAbelianVarietiesPartIII and SmallSectionsOnAmbientAbelianVarietiesPartIV: 4.1(b), 4.2 and 5.4(b), for the law data and their coefficients over a field of definition.
- AbelianTorsorPoints and its later parts: 4.1(b), 4.2(a)–(b) and 5.4(b), for the law data π, A_(i,j) and standard varieties.
- AmbientAbelianVarieties names 5.5 among the family's headlines.

## Scope and ownership

This roadmap owns, over ℂ and for the projective algebraic sets of AmbientAbelianVarieties:

- line bundles described by classes of frames, regularity for a line bundle, frames, sections, trivialising sections, Pic(X) and cls (4.1);
- the hyperplane bundle, fullness, pullback along regular maps with presentations as sections, and O(1) on products, slices and closed subsets (4.2);
- the comparison of all of these with invertible sheaves on the reduced scheme 𝒳 with bases at the closed points, with the Picard group of 𝒳, the twisting sheaf and pullback of classes, and the regular-function comparison 4.2d(i), which belongs with AmbientAbelianVarieties 3.10(e) (4.2d);
- the cube law for irreducible projective algebraic sets (5.3);
- quadraticity of symmetric classes on ambient abelian varieties, law data, standard varieties and the theorem that full varieties with symmetric O(1) are standard (5.4);
- the re-embedding by (x, −x), the saturated re-embedding, the re-embedding kit and the standard re-embedding (5.5).

It leaves to named roadmaps:

- projective algebraic sets, forms, regularity, regular maps, presentations, Segre products, closed subsets, saturation, minors, irreducible products, constants, ambient abelian varieties, conjugation, equivariant representatives, the scheme 𝒳, the identification of regular maps with morphisms and the addition (A1): AmbientAbelianVarieties;
- fields inside ℂ and the fixed-field criterion: LocalDifferentsThroughEmbeddings (Conventions and 1.1(d));
- the scheme forms, over every field or base: the theorem of the cube over a field (JacobianChallenge §E.1); the seesaw principle and the theorem of the cube with multiplication pullbacks for abelian schemes (AbelianSchemesAndArithmeticModuli §§A1.4 and A1.5, with the field adapter of §A0.1); representability and separatedness of Picard spaces (ComplexComparisonPartII §§C3.2d.2–C3.2d.3); universal functions and the Picard kernel (AlgebraicModuliForArithmeticGeometry §§7.2 and 7.6.1); the Picard group as H¹ of the units (SchemeAndStackFoundations §2.11);
- quartic duplication and the classical presentations by forms of multiplication and of the sum–difference map: HeightsRationalPointsAndObstructions §0.25, with the section this roadmap adds to its Layer 0, and §5.9d, presentations of degree O(n²) with height bounds;
- invertible sheaves, the Picard group of a scheme, its pullbacks, the twisting sheaves of Proj and the Picard group of the projective line: Tau Ceti.

Chordal distances, weights and heights are AmbientAbelianVarietiesPartIII's; arcs, discs and the torus classes are AmbientAbelianVarietiesPartIV's; the law data at infinitesimal points are ArcsAndDiscsOnAmbientAbelianVarietiesPartII's.

## Exact supplier contracts

### From Mathlib

- Schemes and points: `AlgebraicGeometry.Proj` (projective space as Proj of the graded polynomial ring), `AlgebraicGeometry.IsReduced`, `AlgebraicGeometry.basicOpen_eq_bot_iff` (on a reduced scheme a section with empty nonvanishing locus is 0), `AlgebraicGeometry.pointEquivClosedPoint` (the closed points of a scheme of finite type over an algebraically closed field are its rational points), `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace`, `JacobsonSpace`, `closure_closedPoints` and `nonempty_inter_closedPoints` (closed points are dense, and meet every nonempty locally closed set, in a Jacobson space), `AlgebraicGeometry.GeometricallyIntegral.of_geometricallyReduced_of_geometricallyIrreducible`. Used in 4.2d and 5.3.
- Algebra: `MvPolynomial`, `MvPolynomial.IsHomogeneous`, `IrreducibleSpace`, `Module.finrank`; `CommRing.Pic` is named only to distinguish it from Pic(X).

### From Tau Ceti

- Line bundles on schemes (AlgebraicGeometry/LineBundle/Basic.lean, Class.lean, Functoriality.lean): `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible_iff_exists_isOpenCover`, `TauCeti.AlgebraicGeometry.LineBundleClass` with its group structure, `TauCeti.AlgebraicGeometry.LineBundleClass.mk_eq_one_iff` (a class is trivial exactly when the sheaf is isomorphic to the structure sheaf), `TauCeti.AlgebraicGeometry.LineBundleClass.pullback` and `TauCeti.AlgebraicGeometry.LineBundleClass.pullback_mk` (4.2d).
- Proj (AlgebraicGeometry/ProjectiveSpectrum): `AlgebraicGeometry.Proj.twistingSheaf`, `AlgebraicGeometry.Proj.isBasis_basicOpen_pos`, `AlgebraicGeometry.Proj.lineBundleClass_twistingSheaf_eq_zpow` and `TauCeti.SymmetricAlgebra.lineBundleClass_twistingSheaf_eq_zpow` (the class of O(n) is the n-th power of that of O(1)); `TauCeti.AlgebraicGeometry.projectiveLine.picardDegreeEquiv` (Pic of the projective line is ℤ by degree, O(1) going to 1), in the Checks of 4.2d.
- Geometric properties over a field: `TauCeti.AlgebraicGeometry.isReduced_pullback_of_perfectField`, `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed` (4.2d(vii)).
- Abelian varieties: `TauCeti.AlgebraicGeometry.AbelianVariety` and `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety` (the field adapter of AbelianSchemesAndArithmeticModuli §A0.1), in 5.4(a).

### From TauCetiRoadmap.AmbientAbelianVarieties

- Conventions: projective algebraic sets with the cut condition, coord, lead, forms_d, I(X), the Zariski topology, regularity at a point, regular maps and presentations, and the scheme 𝒳 with X its set of closed points, through the addition (A1) to SchemeAndStackFoundations §0.3.
- 1.1(b) (forms_1 spanned by coordinates, products of forms), 1.1(d) (supports of forms are a basis); 1.2(a) (regularity at a point: the ring rules, locality, the criterion, coord_j/coord_i), 1.2(b) (regular maps: composites, constants, pullback of regular functions, continuity); 1.3(a) (Segre products, projections, pairs, graphs, forms on products and slices), 1.3(b) (closed subsets); 1.4(b) (saturation, and saturation in every large degree); 1.5(b) (minors), 1.5(e) (irreducible products), 1.5(g) (functions regular at every point of an irreducible set are constant; saturation in degree 0).
- 2.6(a)–(d) (ambient abelian varieties, act_g, stability, definition over F, rational points, conjugate functions, regularity of translations and of the [n]); 2.7(b) (equivariant representatives P_d).
- 3.10(e): regular maps X → Y are the ℂ-morphisms 𝒳 → 𝒴 read on closed points, the scheme of X × Y is 𝒳 ×_ℂ 𝒴, and an ambient abelian variety X is the set of points of the abelian variety 𝒳 with its group law.

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

- Conventions: Amb, AutC and "g fixes K".
- 1.1(d): z ∈ K if and only if every g ∈ AutC fixing K fixes z (5.4(b)).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §2.11: the Picard group of a scheme is H¹ of its units, Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass` (the second description in the route of 4.2d(iii)).

### From TauCetiRoadmap.JacobianChallenge

- §E.1: the theorem of the cube over a field, for proper geometrically integral U, V with rational points and a connected W (5.3(3)).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

- §A0.1: abelian schemes, with the field adapter from Tau Ceti abelian varieties (5.4(a)).
- §A1.4: relativeSeesaw, for a proper flat finitely presented family with geometrically integral fibres over a reduced locally Noetherian base with a section (5.3(2)).
- §A1.5: relativeCube; for a symmetric rigidified line bundle, [n]^*L ≅ L^(n²) and the sum–difference map pulls L ⊠ L back to L² ⊠ L² (5.4(a)).

### From TauCetiRoadmap.ComplexComparisonPartII

- §C3.2d.2: relative_picard_algebraicSpace, for proper flat finitely presented families with universal functions (5.3(1)).
- §C3.2d.3: relative_picard_separated, separatedness when the geometric fibres are integral (5.3(1)).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- §7.2: universal_functions, for proper flat finitely presented families with geometrically reduced and connected fibres (5.3(1)).
- §7.6.1: relativePicardSheaf and relativePicardKernel, the exact sequence 0 → Pic(T) → Pic(X_T) → Pic_(X/B)(T) under universal functions (5.3(1)–(2)).

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §0.25: exists_quartic_duplication, the case n = 2 of the classical form of 5.4(b)–(c); §5.9d: multiplication_polynomialPresentation, presentations of degree O(n²) with height bounds. Both are compared in 5.4.
- **Added by this roadmap, a new section at the end of Layer 0 (height classes, the Weil machine and canonical heights):** *Multiplication and the sum–difference map by forms.* Let A be an abelian variety over a field k and L a symmetric very ample line bundle on A, rigidified at 0, such that the complete linear system of L embeds A projectively normally (for a basis s_0, …, s_N of H⁰(A, L), every element of H⁰(A, L^d), d ∈ ℕ, is a homogeneous polynomial of degree d in the s_k). Let φ_n : L^(n²) ≅ [n]^*L (n ∈ ℤ) and ψ : L² ⊠ L² ≅ (x + y, x − y)^*(L ⊠ L) be the rigidified isomorphisms of AbelianSchemesAndArithmeticModuli §A1.5. (i) For every n ∈ ℤ there are homogeneous polynomials of degree n² in the s_k, without common zero on A, giving [n] on A, and homogeneous polynomials of degree 2 in the Segre coordinates s_a(x)·s_b(y) of A × A giving (x, y) ↦ (x + y, x − y). (ii) Any two isomorphisms between the same line bundles on a power of A built from the φ_n and ψ by pullback along homomorphisms, tensor products, inverses and composition are equal. (iii) φ_n and ψ commute with extension of k, and with every automorphism σ of k for which a given isomorphism identifies the conjugates of A, L, its rigidification and the basis (s_k) with themselves; the polynomials of (i) can be chosen fixed, coefficientwise, by every such σ. Route: AbelianSchemesAndArithmeticModuli §A1.5 gives φ_n and ψ; projective normality lifts the sections [n]^*s_k, read in L^(n²) through φ_n, to polynomials of degree n², and Künneth, H⁰(A × A, L² ⊠ L²) = H⁰(A, L²) ⊗ H⁰(A, L²), lifts the sections of ψ to polynomials of bidegree (2, 2), which are the polynomials of degree 2 in the Segre coordinates; the absence of common zeros holds because the s_k have none. In (ii) both isomorphisms are rigidified, so they differ by a global unit on the proper geometrically integral power of A, a constant equal to 1 at 0. This uniqueness gives the first half of (iii); for the second take, in each degree, the lift whose coefficients vanish at the pivot monomials of the row-reduced basis of the space of polynomials of that degree vanishing on A, or on A × A, a normalisation preserved by σ. Checks: for n = 0 the polynomials are the constants s_k(0), and [0] is the constant map to 0; for n = 1 they are the s_k themselves; for n = 2 this is §0.25's quartic duplication. This roadmap compares it with 5.4(b)–(c), which are its point-set form over ℂ with the normalisations ν_n(0) = 1 and π(x, 0) = 1.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026; machine-written, not refereed. Cited for Lemma 1.3 (p. 3), the opening of §2 (pp. 16–17) and Definition 2.9 with the paragraph after it (p. 22), in the comparison after Layer 5 only.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0; machine-written, not refereed. Cited by path and declaration name for the collection's statements of 4.1–4.2 and 5.3–5.5.
