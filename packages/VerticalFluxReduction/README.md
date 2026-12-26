# Roadmap: vertical flux reduction

**Summary.** This roadmap serves three arithmetic results that the source collection's formal proofs reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). Those proofs use this part through the vertical flux reduction of VerticalFluxReductionPartIII, which derives the flux theorem of VerticalFluxReductionPartII from two inputs: the strictification theorem for plates, stated and proved here, and the extraction theorem for Gaussian flags of ExtractionOfGaussianFlags.

This first part works with two scales D ≤ G, a length category C at G (with any signature) and an object X of C. Its central object is a *plate* on X: for every small internal index type A (a *wire*), a family of subobjects of the power X^A, called tight, closed under meets, joins, images and preimages under integer matrices and products over small families, together with a length ℓ with values in the residue field R_D that is monotone, modular and satisfies rank–nullity along every integer matrix, and an enumeration of the tight cuts. A *strictification* of a plate is a length category K at D, with the signature whose arrows are integer matrices, and a map from tight cuts to zones of K that carries ℓ to the dimension and keeps meets and images, onto legal families of zones.

Its headline theorems:

- *The strictification theorem.* For all scales D ≤ G, every length category C at G with any signature, every object X of C and every plate p on X, there is a strictification of p.
- *What a strictification identifies.* In every strictification, for tight U, V at one wire, the zone of U lies below that of V exactly when ℓ(U ⊓ V) = ℓ(U); two tight cuts have the same zone exactly when 2ℓ(U ⊔ V) − ℓ(U) − ℓ(V) = 0; and the zones at a wire form the quotient of the lattice of tight cuts by that relation, with ℓ becoming the dimension. In lattice form: if a meet-preserving map φ from a lattice with a modular function ℓ to a lattice with a modular, strictly increasing function w, both with values in a linearly ordered abelian group, satisfies w∘φ = ℓ, then φ keeps joins and φ(a) ≤ φ(b) holds exactly when ℓ(a ⊓ b) = ℓ(a).
- *The prices of a plate form a motor.* For a plate p, the price of a guard of linear membership tests (the loss of length ℓ(⊤) − ℓ(S) of its solution cut S, at a line long enough) satisfies the eleven laws of a motor of the signature of integer matrices, and the model of that motor, with the solution cuts of tickets sent to their zones, is a strictification of p.
- *Integer actions.* The G-moderate hyperintegers act on every object by hyperfinite sums of identities, and a ↦ scalar(X, a) is a ring homomorphism into the endomorphism ring of X, natural in X and compatible with hyperfinite sums; matrices of such integers over small index types act on powers, multiplicatively.

HyperfiniteLengthCategories and its Parts II, III and VI supply the universe, scales, residue fields, length categories, products over small types and sectors; ExtractionOfGaussianFlags supplies powers and matrices of maps; GlobalAndLocalRegistersPartII supplies markets, layouts, motors, tickets and the model of a motor; ContinuousRankLatticesAndFiltrationsPartIII supplies the rank pseudometric of an isotone valuation; DimensionModulesAndDefinableSubspaces, the theory of strict submodule calculi, is compared with plates, and the calculus of length functions proved in Layer 0 belongs in it.

## How to read the build

Below, Layer 0 proves two general statements against Mathlib and DimensionModulesAndDefinableSubspaces alone: the lattice form of what a strictification identifies (0.14) and the calculus of length functions on a strict calculus (0.15). Layer 1 lets moderate hyperintegers and integer matrices act on objects and powers, and assembles the signature of integer matrices with its realisation on the powers of X. Layer 2 collects the tools that this part, its later parts and other roadmaps use: descent of maps along arrows (spellings), the rank distance of cuts with the splice formula and tails along an order, operations on sectors with envelopes and subquotient presentations, and weights, residue representatives and restricted graphs. Layer 3 defines plates and strictifications, states the strictification theorem and deduces what every strictification identifies. Layer 4 prices guards of linear membership tests on a plate by the loss of length of their solution cuts and proves that these prices form a motor. Layer 5 takes the model of that motor and proves that it is a strictification.

## Conventions

- **Numbering.** The other parts of this roadmap and the roadmaps that use it cite its sections as §1–§13 with clause letters. Section n of that numbering is section k.n here, k its layer, and every clause letter is kept: §4(c) is 2.4(c), §13(a) is 5.13(a). Layer 1 holds §§1–2 (1.1–1.2), Layer 2 §§3–6 (2.3–2.6), Layer 3 §7 (3.7), Layer 4 §§8–12 (4.8–4.12) and Layer 5 §13 (5.13). The two sections of Layer 0, 0.14 and 0.15, have no counterpart in that numbering.
- **The family's suppliers.** HyperfiniteLengthCategories and its Parts II, III and VI, and ExtractionOfGaussianFlags, are cited at the ids of their headings: in each, the section with minor id N is the one the family cites as §N, so the family's short reference §18(c) to HyperfiniteLengthCategoriesPartIII is HyperfiniteLengthCategoriesPartIII §5.18(c), and §4(a) of ExtractionOfGaussianFlags is ExtractionOfGaussianFlags §2.4(a). GlobalAndLocalRegistersPartII is cited in the same form, L being the layer that holds its section N: Layer 1 its §§1–3, Layer 2 its §§4–7, Layer 3 its §§8–9, Layer 4 its §§10–13 and Layer 5 its §§14–16; so its model of a motor, §14, is GlobalAndLocalRegistersPartII §5.14, and the eleven laws (1)–(11) of a motor are those of its §2.4. Where these six roadmaps are listed among the needs of a section or in a layer's Dependencies, each id is written after the roadmap's full name, without a section sign, the name repeated before every id (HyperfiniteLengthCategoriesPartIII 5.18).
- **Notation.** D ≤ G are scales (HyperfiniteLengthCategoriesPartII §1.2(b)–(c)); R_D and R_G are their residue fields with val and res (HyperfiniteLengthCategoriesPartII §2.6). C is a length category at G with a signature kx (HyperfiniteLengthCategoriesPartIII §2.4), X an object of C, and a *cut* of X is a subobject, an element of Sub X (HyperfiniteLengthCategoriesPartIII §3.9). Memberships are of elements at the finest precision ⊤ unless a precision is named. ℕˢ, ℤˢ and ℝˢ are the internal types of hypernaturals, hyperintegers and hyperreals, and [n] = {0, …, n − 1} (HyperfiniteLengthCategories §§3.6–3.7). "Small at G" is HyperfiniteLengthCategoriesPartII §2.7(d); for an internal predicate p on I, ∅ and I are the empty and full predicates and p + i = p ∪ {i}. Z_G is the ring of 1.1(a). The scale D and the leakage D(U, V) = dim U − dim(U ⊓ V) of HyperfiniteLengthCategoriesPartIII §2.7 are different objects; the leakage always carries two arguments.
- **Words with two meanings.** Each object below has its own name in prose. A *plate* (3.7) is unrelated to the station plates of RestrictionSpacesOfStations. A cut is *tight for p* when the plate p says so; this is not the tight sector of a band (ExtractionOfGaussianFlags §2.3(a)). The *solution cut of a ticket* sc(E) (5.13(a); the library calls it flag) is a tight cut, not a flag of HyperfiniteLengthCategoriesPartIV. The *sector mass* mass(a) of 2.5(a) is not the mass of DimensionModulesAndDefinableSubspaces §4.6. The *tail cut* tail(T, p) of 2.4(c) is not tail(σ, a) of ExtractionOfGaussianFlags §1.2 nor tail(X, Y, a) of HyperfiniteLengthCategoriesPartVI. The *charge of a plate* (4.12) is not charge_s of HyperfiniteLengthCategoriesPartVI §4.14(d). A *line* (4.9(a)) is a list of keys indexed by a wire, not line(a, b) of HyperfiniteLengthCategoriesPartIV; a *rack* (4.9(a)) is a light hyperfinite set of keys; port(A), eye(A), route, budgets, markets, motors, cards, tickets and zones are GlobalAndLocalRegistersPartII's, with its meanings; pad(l, U) (4.11(a)) and spine(g) (4.9(c)) are defined where they appear. Prices and heights of guards (4.10) are not the heights predicted in VerticalFluxReductionPartII.
- **Matrices and arrows: the witness.** A matrix A ∈ Mat_G(I, J) has rows indexed by I and columns by J; act(A) runs from X^J to X^I, and eval_i(act(A)x) = Σ_j scalar(X, A(i, j))(eval_j x). An arrow A → B of the signature of integer matrices is a matrix in Mat_D(B, A), rows indexing the target. Witness: for I = J = K = {0, 1}, A = [[0, 1], [0, 0]] and B = [[0, 0], [1, 0]] (rows first), act(B)(x₀, x₁) = (0, x₀) and act(A)(0, x₀) = (x₀, 0), which is act(AB)(x₀, x₁) for AB = [[1, 0], [0, 0]]; the other order of composition would give act(BA)(x₀, x₁) = (0, x₁).
- **Legality.** Statements carry the library's legality hypotheses ("for legal W", HyperfiniteLengthCategories §4.9(b)). In routes, a family obtained by composing legal operations with legal families is legal (HyperfiniteLengthCategories §§4.9(d) and 4.11), and the routes do not repeat it. The side conditions the collection's Lean development closes without display are legality, the transfer of finite identities (HyperfiniteLengthCategories §2.5), and the moderateness of 0, 1, of maxima of moderate elements and of tiny elements (HyperfiniteLengthCategoriesPartII §1.2(d)); the routes name them.
- **Junk values.** Several constructions are total, with a fixed value outside the case that matters: Σf = 0 for an illegal family (1.1(a)); ΠW is the one-point wire when I is not small or W is not legal, and eval, single and tuple are 0 there (1.2(a)); text(A, n, k) takes, at a nonstandard n, its value at one fixed standard index (4.8(b)), and every statement holds for every choice of that index; the charge of a guard that is not admissible is 0 (4.12); off the tight cuts a strictification's map takes the value of 5.13(c), which no axiom constrains. A statement that needs legality, smallness or tightness says so.
- **Universe levels.** Wires and the index types of products are internal types of the lowest universe, as in the collection's Lean development (OAI26lib, ER/HX/LittleIndex.lean).
- **Statuses and the collection's proofs.** Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections of the named roadmaps and earlier sections. *Definitions*: the section only defines. The routes of Layers 1–5 use no deep theorem, and the only arguments of the collection's formal statements that are not data are the instance arguments of its framework, smallness and testability, so the strictification theorem holds with no hypothesis beyond the data D ≤ G, C, X and p. Every statement of 1.1–5.13 except those written here has a declaration with a closed term in the collection's Lean development (OAI26lib, lean/OAI/NumberTheory at commit 25d68c0, abbreviated ER = EllipticRank) and is proved there; its files and declarations are named at the section, in plain type, as the library's names and not as Lean names of this roadmap. Written here, and not the collection's: Layer 0, the classification of 1.1, the general order of 2.4(c) and the general choice of stores of 5.13(b), of which the collection's choices are instances, 3.7(d) with its lattice form, the Check, the dictionary and the comparisons of 3.7 and 4.10, and every Check. OAI26TSF (M2) and OAI26BSD (M1) are cited by printed number and page and are compared, never used. All three texts are machine-written and unrefereed.
- **Formal statements.** Plates, strictifications, length categories, legality, probes and the residue fields R_D are planned in HyperfiniteLengthCategories and its Parts II and III and are in neither pinned library. The roadmap's Lean file states one headline against the pinned Mathlib: the lattice form 0.14, as `meetMap_le_iff`, `meetMap_map_sup`, `meetMap_eq_iff` and `exists_latticeHom_ker_iff`. Its module docstring names as not statable at the pins the strictification theorem (3.7(c), proved in 5.13(c)), what a strictification identifies in its form for tight cuts (3.7(d)), the motor of a plate with its model (4.12, 5.13(c)) and the integer actions of 1.1, with the carriers they lack; the other statements of Layers 1–5 (among them 2.4 and 2.5) need the same carriers and are README targets, and so is 0.15, whose strict calculi are those of DimensionModulesAndDefinableSubspaces. Once the carriers exist, plates and strictifications are structures whose fields are data and propositions, and the strictification theorem is the existence of a strictification for every plate. The file declares no sorry'd data and sets no option.

## Layer 0: Meet-preserving maps of valued lattices; length functions

The deduction of 3.7(d) is a statement about lattices: a meet-preserving map that carries a modular function to a strictly increasing modular one keeps joins and identifies exactly the pairs at rank distance 0. This layer proves it once, with values in any linearly ordered abelian group, and proves the parallel calculus of length functions on a strict submodule calculus, of which the prices of 4.10 are the counterpart on tight cuts.

### 0.14 Meet-preserving maps that carry a modular function to a positive valuation

Let L and M be lattices and Γ a linearly ordered abelian group (Mathlib `LinearOrder`, `AddCommGroup`, `IsOrderedAddMonoid`). Let ℓ : L → Γ satisfy the modular law ℓ(a ⊔ b) + ℓ(a ⊓ b) = ℓ(a) + ℓ(b), let w : M → Γ be modular and strictly increasing, and let φ : L → M keep meets, φ(a ⊓ b) = φ(a) ⊓ φ(b) (Mathlib `InfHom`), with w(φ(a)) = ℓ(a) for all a, b ∈ L. In the terminology of valuations on a lattice (Loc10, Definition 3, p. 3, there with real values), ℓ is a valuation and w a positive valuation. Write rd(a, b) = ℓ(a ⊔ b) − ℓ(a ⊓ b), the rank distance of ℓ. Prove:

- (a) φ is monotone, and so is ℓ.
- (b) φ(a) ≤ φ(b) if and only if ℓ(a ⊓ b) = ℓ(a). Lean: `meetMap_le_iff`.
- (c) φ(a ⊔ b) = φ(a) ⊔ φ(b). Lean: `meetMap_map_sup`.
- (d) φ(a) = φ(b) if and only if ℓ(a ⊓ b) = ℓ(a) = ℓ(b), if and only if 2ℓ(a ⊔ b) − ℓ(a) − ℓ(b) = 0, if and only if rd(a, b) = 0. Lean: `meetMap_eq_iff`, for the second equivalence of φ(a) = φ(b).
- (e) φ is a lattice homomorphism (Mathlib `LatticeHom`), and its kernel congruence (Mathlib `LatticeCon.ker`, whose underlying relation is `Setoid.ker` of φ) is the relation rd(a, b) = 0. The quotient of L by this congruence is a lattice whose join and meet are the classes of a ⊔ b and a ⊓ b, ℓ is constant on its classes, and φ induces a lattice isomorphism from it onto the sublattice φ(L) of M that carries the function induced by ℓ to w; when φ is onto, that is a lattice isomorphism onto M. Mathlib has the congruence but no lattice structure on the quotient by a lattice congruence; that structure is constructed here. Lean: `exists_latticeHom_ker_iff`, for the lattice homomorphism and its kernel congruence.

(a) and (b) use only that φ keeps meets, that w∘φ = ℓ and that w is strictly increasing; (d) uses in addition the modularity of ℓ, and (c) and (e) the modularity of ℓ and of w.

Route (T1).
- (a) If a ≤ b, then φ(a) = φ(a ⊓ b) = φ(a) ⊓ φ(b) ≤ φ(b); and w is monotone, being strictly increasing, so ℓ = w∘φ is monotone.
- (b) φ(a ⊓ b) ≤ φ(a) by (a). If φ(a) ≤ φ(b), then φ(a ⊓ b) = φ(a) ⊓ φ(b) = φ(a), so ℓ(a ⊓ b) = ℓ(a). Conversely, two comparable elements with equal values of the strictly increasing w are equal, so ℓ(a ⊓ b) = ℓ(a) gives φ(a) = φ(a ⊓ b) ≤ φ(b).
- (c) φ(a) ⊔ φ(b) ≤ φ(a ⊔ b) by (a). By modularity of w, then of ℓ, w(φ(a) ⊔ φ(b)) = ℓ(a) + ℓ(b) − w(φ(a) ⊓ φ(b)) = ℓ(a) + ℓ(b) − ℓ(a ⊓ b) = ℓ(a ⊔ b) = w(φ(a ⊔ b)); strict increase of w gives equality.
- (d) The first equivalence is (b) in both orders. By modularity of ℓ, 2ℓ(a ⊔ b) − ℓ(a) − ℓ(b) = (ℓ(a) − ℓ(a ⊓ b)) + (ℓ(b) − ℓ(a ⊓ b)) = rd(a, b), a sum of two elements that are ≥ 0 by (a); in an ordered abelian group such a sum is 0 exactly when both terms are.
- (e) By (c), φ keeps joins and meets, so it is a lattice homomorphism and `LatticeCon.ker` applies; its relation φ(a) = φ(b) is rd(a, b) = 0 by (d). φ(L) is closed under ⊔ and ⊓ by (c), so it is a sublattice, and the map induced by φ from the classes onto φ(L) is a bijection; define the lattice operations of the quotient through it, so that the class of a ⊔ b is the join of the classes of a and b, and likewise for meets. ℓ is constant on classes because w∘φ = ℓ.

*Needs:* Mathlib `Lattice`, `LinearOrder`, `AddCommGroup`, `IsOrderedAddMonoid`, `InfHom`, `LatticeHom`, `StrictMono`, `LatticeCon.ker`, `Setoid.ker`.

**Checks.**

- *The pentagon.* Let L be the pentagon 0 < a < c < 1, 0 < b < 1 with b incomparable to a and c, and ℓ = 0, 1, 1, 1, 2 at 0, a, c, b, 1 (modular: ℓ(a ⊔ b) + ℓ(a ⊓ b) = 2 + 0 = ℓ(a) + ℓ(b), and likewise for c and b). Let M be the subspaces of K² for a field K with w = dim, and φ send 0, a, c, b, 1 to 0, ℓ₁, ℓ₁, ℓ₂, K² for two distinct lines ℓ₁, ℓ₂. φ keeps meets and w∘φ = ℓ. Then 2ℓ(a ⊔ c) − ℓ(a) − ℓ(c) = 2 − 1 − 1 = 0 and φ(a) = φ(c), as (d) says, while 2ℓ(a ⊔ b) − ℓ(a) − ℓ(b) = 4 − 1 − 1 = 2 and φ(a) ≠ φ(b); the quotient is the four-element Boolean lattice with values 0, 1, 1, 2.
- *Monotone is not enough.* On the four-element Boolean lattice {0, a, b, 1} with ℓ = 0, 1, 1, 2, the map φ to the subspaces of K² sending a and b to one line ℓ₁ (and 0, 1 to 0, K²) is monotone with w∘φ = ℓ, but φ(a ⊓ b) = 0 ≠ ℓ₁ = φ(a) ⊓ φ(b) and φ(a ⊔ b) = K² ≠ ℓ₁ = φ(a) ⊔ φ(b). Meet preservation, not monotonicity, is the hypothesis that yields (c).
- *Strict increase of w is needed.* Let M be 0 < x, y < u < 1 with x, y incomparable and x ⊔ y = u, and w = 0, 1, 1, 2, 2 at 0, x, y, u, 1: modular and monotone, not strictly increasing. On the Boolean lattice {0, a, b, 1} with ℓ = 0, 1, 1, 2, the map 0, a, b, 1 ↦ 0, x, y, 1 keeps meets with w∘φ = ℓ, but φ(a ⊔ b) = 1 ≠ u = φ(a) ⊔ φ(b).
- *Modularity of w is needed for (c), not for (b).* On the same M take w = 0, 2, 2, 3, 4 at 0, x, y, u, 1: strictly increasing, not modular (w(x ⊔ y) + w(x ⊓ y) = 3 ≠ 4 = w(x) + w(y)). The same map from the Boolean lattice with ℓ = 0, 2, 2, 4 (modular: 4 + 0 = 2 + 2) keeps meets with w∘φ = ℓ, and (b) holds for it (φ(a) ≰ φ(b) and ℓ(a ⊓ b) = 0 ≠ 2 = ℓ(a)), but φ(a ⊔ b) = 1 ≠ u = φ(a) ⊔ φ(b).

Comparison: in the terminology of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, read in Γ, (a) makes ℓ an isotone valuation and w is a positive valuation. ContinuousRankLatticesAndFiltrationsPartIII §3.3(d) assumes φ monotone, real values and a metric lattice as target, and factors φ through the separation quotient, keeping ⊔ and ⊓ when φ does. Here φ keeps ⊓ only, values lie in any linearly ordered abelian group, and keeping ⊔ and the criterion (b) are derived. The relative-rank laws of that roadmap read in Γ are HyperfiniteLengthCategoriesPartIII §0.21.

Status: T1. Locator: OAI26lib, written here; the case of tight cuts and zones is the route of ER/PlateBuild/Distance.lean (zone_le, zone_inf), read in a lattice.

### 0.15 Length functions on a strict calculus

This section belongs in Layer 4 of DimensionModulesAndDefinableSubspaces, as a section after its §4.6: it is the form of the rank–nullity of §4.6(b) there for a second function that has only monotonicity and the split, with values in any linearly ordered abelian group. Let M be a strict calculus (DimensionModulesAndDefinableSubspaces §2.1) whose arity one has a least subspace, so that every arity ι has the least subspace ⊥_ι and images tA and kernels A ∩ ker t are defined (DimensionModulesAndDefinableSubspaces §3.4(a)–(b)). Let ℓ be a function from the subspaces of every arity to a linearly ordered abelian group Γ that is monotone and satisfies the *split* ℓ(A ∩ ker t) + ℓ(tA) = ℓ(A) for every subspace A of arity ι and every κ × ι matrix t. Prove, for subspaces A, A′ of arity ι and B, B′ of arity κ:

- ℓ(⊥_ι) = 0; ℓ(A ⊕ B) = ℓ(A) + ℓ(B) for the direct sum of arity ι ⊔ κ (DimensionModulesAndDefinableSubspaces §3.2(c));
- ℓ is modular: ℓ(A ⊓ A′) + ℓ(A ⊔ A′) = ℓ(A) + ℓ(A′);
- ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = ℓ(A) + ℓ(B), so the data of M with ℓ in place of val satisfy (P0)–(P6) of DimensionModulesAndDefinableSubspaces §1.1, with values in Γ;
- for B ≤ B′: ℓ(A ∩ t⁻¹B′) − ℓ(A ∩ t⁻¹B) ≤ ℓ(B′) − ℓ(B);
- if arity one also has a greatest subspace, codim(A) = ℓ(⊤_ι) − ℓ(A) is antitone and codim(A ⊓ A′) ≤ codim(A) + codim(A′).

The last two inequalities have the shape of the bounds of DimensionModulesAndDefinableSubspaces §§4.2(a) and 4.5, with ℓ for val.

Route (T1).
- ℓ(⊥_ι): the split at t = 1 has A ∩ ker 1 = ⊥_ι and 1A = A (DimensionModulesAndDefinableSubspaces §3.4(b)–(c)), so ℓ(⊥_ι) + ℓ(A) = ℓ(A), for any subspace A of arity ι, which exists by (P0).
- Direct sums: the projection to κ maps A ⊕ B onto B with kernel A ⊕ ⊥_κ, and the projection to ι maps A ⊕ ⊥_κ onto A with kernel ⊥ (computed on points, DimensionModulesAndDefinableSubspaces §§2.4, 3.2 and 3.4(b)); two splits.
- Modularity: the matrix (1 | 1) maps A ⊕ A′ onto A ⊔ A′ (DimensionModulesAndDefinableSubspaces §3.1(a)) with kernel the subspace with points {(x, −x) : x ∈ A ⊓ A′}, which the first projection maps onto A ⊓ A′ with kernel ⊥ (by points); the splits and the formula for direct sums.
- (P6): (A ∩ t⁻¹B) ∩ ker t = A ∩ ker t and t(A ∩ t⁻¹B) = tA ⊓ B (by points, DimensionModulesAndDefinableSubspaces §§2.4(d) and 3.4(b)), so the split of A ∩ t⁻¹B along t gives ℓ(A ∩ t⁻¹B) = ℓ(A ∩ ker t) + ℓ(tA ⊓ B); tA + B = tA ⊔ B (DimensionModulesAndDefinableSubspaces §3.4(c)) and modularity give ℓ(tA + B) = ℓ(tA) + ℓ(B) − ℓ(tA ⊓ B); add, and split A. (P0)–(P5) do not involve ℓ except (P5), which is monotonicity.
- Contraction: by the previous step, ℓ(A ∩ t⁻¹B′) − ℓ(A ∩ t⁻¹B) = ℓ(tA ⊓ B′) − ℓ(tA ⊓ B) = (ℓ(B′) − ℓ(B)) − (ℓ(tA ⊔ B′) − ℓ(tA ⊔ B)), and the last bracket is ≥ 0 by monotonicity.
- Codimension: antitone by monotonicity; codim(A ⊓ A′) ≤ codim(A) + codim(A′) is ℓ(A ⊔ A′) ≤ ℓ(⊤_ι), by modularity.

*Needs:* DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.1, 3.2 and 3.4.

**Checks.**

- *The split is stronger than (P6).* In the field calculus of K, val = dim + 5·#ι satisfies (P5) and (P6) (DimensionModulesAndDefinableSubspaces §4.6, Checks; used by this Check only), but not the split: at t = 1 on A = K in arity one, ℓ(A ∩ ker 1) + ℓ(1A) = 5 + 6 ≠ 6 = ℓ(A). The split forces ℓ(⊥_ι) = 0, which (P6) does not.
- *A monotone function that fails the split.* In the field calculus of K, ℓ = dim² is monotone, but for A = K² and t = (1 0), ℓ(A ∩ ker t) + ℓ(tA) = 1 + 1 ≠ 4 = ℓ(A).
- *Values in a non-archimedean group.* For Γ = ℤ × ℤ ordered lexicographically and c = (1, 0) or c = (0, 1), ℓ = c·dim on the field calculus of K satisfies the hypotheses; for two distinct lines ℓ₁, ℓ₂ of arity two, codim(ℓ₁ ⊓ ℓ₂) = 2c = codim(ℓ₁) + codim(ℓ₂), so the subadditivity of codim is attained.

Comparison: for the submodule systems of ContinuousRankLatticesAndFiltrations and real values, ℓ(⊥) = 0, additivity on direct sums and the identity ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = ℓ(A) + ℓ(B) are RealisationOfMatrixRankFunctionals §5.1, which reads a length function as a measured system. When arity one has both a least and a greatest subspace and Γ = ℝ, DimensionModulesAndDefinableSubspaces §5.1 makes the subspaces of M a submodule system, and that section then gives these three statements. Here arity one need only have a least subspace, the values lie in any linearly ordered abelian group, and modularity, the contraction bound and the subadditivity of the codimension are added; so that section is not applied.

Status: T1. Locator: OAI26lib, written here: the collection's Lean development has no strict calculus; its counterpart on tight cuts is 4.10 (ER/PlateBuild/Head.lean, inc_pre, price_merge).

### Examples

The pentagon and the subspaces of K² with the dimension; the field calculus of K with ℓ = c·dim.

### Dependencies

0.14 uses Mathlib only. 0.15 uses DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.1, 3.2 and 3.4. Neither section uses the other.

## Layer 1: Moderate integers and integer matrices acting on powers

This layer lets the G-moderate hyperintegers act on every object of C by hyperfinite sums of identities, lets matrices of such integers over small index types act on powers through the matrices of maps of ExtractionOfGaussianFlags, and assembles from them the signature of integer matrices at a scale D, realised on the powers of a fixed object X.

### 1.1 Moderate hyperintegers, their action on objects, integer matrices

(a) *Moderate integers and their sums.* Z_G is the subring of ℤˢ of the G-moderate hyperintegers; for G ≤ H, Z_G ⊆ Z_H, the inclusion keeping the value. For a G-small internal type I and f : I → Z_G, Σf is the hyperfinite sum of the values (HyperfiniteLengthCategoriesPartII §4.10(b)) if f is legal, and 0 otherwise; it lies in Z_G. For legal f and g: Σ(f + g) = Σf + Σg; the sum of the family equal to a at one index and 0 elsewhere is a; Σ0 = 0. For an internal predicate p on I, partSum(f, p) = Σ_i (f_i if i ∈ p, else 0); partSum(f, ∅) = 0, partSum(f, I) = Σf, and partSum(f, p + i) = f_i + partSum(f, p) for i ∉ p and legal f. For a ∈ Z_G, pos(a) = max(a, 0) ∈ ℕˢ is G-moderate, and a = Σ_([pos a]) 1 − Σ_([pos(−a)]) 1.

(b) *The action on an object.* For n ∈ ℕˢ with [n] small at G, copies(X, n) = Σ_([n]) id_X, the hyperfinite sum of maps of HyperfiniteLengthCategoriesPartIII §4.16(c); for a ∈ Z_G, scalar(X, a) = copies(X, pos a) − copies(X, pos(−a)), legal in (X, a). Prove:
- *Constancy.* A legal function u from Z_G to the maps X → Y with u(a + 1) = u(a) for every a is constant.
- scalar(0) = 0, scalar(a + 1) = scalar(a) + id, scalar(1) = id, scalar(a + b) = scalar(a) + scalar(b), scalar(−a) = −scalar(a), scalar(a − b) = scalar(a) − scalar(b) and scalar(ab) = scalar(a)∘scalar(b); f∘scalar_X(a) = scalar_Y(a)∘f for every map f : X → Y.
- For a scale H ≤ G, an index type I small at H and at G and a legal u : I → Z_H: scalar(X, Σu) = Σ_i scalar(X, u_i), with Σu taken in Z_H.

So a ↦ scalar(X, a) is a ring homomorphism from Z_G into the endomorphism ring of X (HyperfiniteLengthCategoriesPartIII §3.13(c)), natural in X.

(c) *Integer matrices.* For G-small I and J, Mat_G(I, J) is the type of matrices I × J → Z_G whose entries form a legal family; a matrix is coded by the internal matrix of its values, so every matrix is legal. Entrywise 0, + and − make it an abelian group; the product is (AB)(i, k) = Σ_j A(i, j)B(j, k); for a legal p : I → J, pick(p) ∈ Mat_G(I, J) has entry 1 at (i, p(i)) and 0 elsewhere, (pick p)B has the rows B(p(i), ·), and A·pick(p)ᵀ has the entries A(i, p(k)); the identity matrix is pick(id); and there is transposition. All these operations are legal.

(d) *Action on powers.* For D ≤ G, index types I, J small at D and at G and A ∈ Mat_D(I, J), act(A) : X^J → X^I is the matrix of maps (i, j) ↦ scalar(X, A(i, j)) (ExtractionOfGaussianFlags §1.1(b)): eval_i(act(A)x) = Σ_j scalar(X, A(i, j))(eval_j x) for elements x at precisions s with J small at s.q. Prove: act(0) = 0, act is additive in A, act(AB) = act(A)∘act(B), act(id) = id, eval_i∘act(pick p) = eval_(p(i)), f^I∘act(A) = act(A)∘f^J for every map f : X → Y, and act is legal.

Route (T1).
- (a) A legal family over a small type is internal (HyperfiniteLengthCategories §4.10(c)); the identities are the transfers (HyperfiniteLengthCategories §2.5) of the finite ones; a hyperfinite sum of moderate values over a small type is moderate (HyperfiniteLengthCategoriesPartII §§4.11(b) and 4.12(a)); 0 and 1 are moderate and the moderate elements form a ring (HyperfiniteLengthCategoriesPartII §1.2(d)); pos by transfer of z = max(z, 0) − max(−z, 0) (Mathlib `max_zero_sub_max_neg_zero_eq_self`), the sum of the constant family 1 over [n] being n.
- (b) *Constancy:* for x, z ∈ Z_G, the legal function p ↦ u(x + partSum(1, p)) on the internal predicates of [pos z] does not change when one element is added, so it takes the same value at the full and at the empty predicate (HyperfiniteLengthCategoriesPartIII §5.18(c)): u(x + Σ_([pos z]) 1) = u(x). Hence, by (a), u(a) = u(a + Σ_([pos(−a)]) 1) = u(Σ_([pos a]) 1) = u(0). copies(n + 1) = copies(n) + id through an internal injection [n] → [n + 1] that misses one point (the transfer of the successor map, whose image misses only 0) and the laws of Σ of maps (HyperfiniteLengthCategoriesPartIII §§4.16(c) and 5.18(d)). scalar(a + 1): either pos(a + 1) = pos(a) + 1 and pos(−a − 1) = pos(−a), or pos(a + 1) = pos(a) and pos(−a) = pos(−a − 1) + 1 (transfer). Sums, products and naturality: constancy for z ↦ scalar(a + z) − scalar(z), for z ↦ scalar(az) − scalar(a)∘scalar(z) and for z ↦ f∘scalar(z) − scalar(z)∘f, whose steps vanish by the law for a + 1. Σ: HyperfiniteLengthCategoriesPartIII §5.18(c) along partSum.
- (c) Transfer; legality by the closure rules (HyperfiniteLengthCategories §4.11) and (a).
- (d) The entries of a composite are the sums of the composites of entries (ExtractionOfGaussianFlags §1.1(b)), with (b); naturality from the entries of f^I∘act(A) and act(A)∘f^J (ExtractionOfGaussianFlags §1.1(b), its rules for powers).

*Needs:* HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7, HyperfiniteLengthCategories 4.10 and HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.10, HyperfiniteLengthCategoriesPartII 4.11 and HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 5.18; ExtractionOfGaussianFlags 1.1; Mathlib `max_zero_sub_max_neg_zero_eq_self`.

**Checks.**

- *Standard integers.* scalar(X, 2) = id + id and scalar(X, −1) = −id_X; by the ring homomorphism property, scalar(X, n·1) = n·id_X for every standard n ∈ ℤ, a ring having only one homomorphism from ℤ. The plausible variant copies(X, |a|) gives id_X at a = −1, which differs from −id_X whenever id + id ≠ 0 on X.
- *The order of a product.* The witness of the Conventions: act(A)∘act(B) = act(AB) for A = [[0, 1], [0, 0]] and B = [[0, 0], [1, 0]], and not act(BA).
- *The empty index.* For J empty, Mat_G(I, J) has one element, every sum over J is 0, and act(A) = 0 : X^∅ → X^I, X^∅ having the single element 0.
- *A permutation.* For I = J = {0, 1} and p the swap, eval_i∘act(pick p) = eval_(p(i)) says that act(pick p) exchanges the two components of X^I.

Classification (written here; a comparison, not an input). For n ∈ ℤ, scalar(X, n·1) = n·id_X: on the standard integers, scalar is the action of ℤ on the maps of an additive category (Mathlib: the hom groups of a preadditive category, with `CategoryTheory.Preadditive.zsmul_comp` and `CategoryTheory.Preadditive.comp_zsmul`). Mat_G with its product, and act, are the counterparts of the category of matrices over a ring and of the extension of an additive functor to matrices over its source, which sends a matrix to the matrix of maps between biproducts (Mathlib `CategoryTheory.Mat_.lift`, taken at the functor a ↦ scalar(X, a) on the ring seen as a category with one object, whose matrices `CategoryTheory.Mat.equivalenceSingleObj` compares with those over the ring), with rows indexing the target here and the source there. They differ by what 1.2 and 4.9 use: index types internal and small at a scale (wires, index wires of racks), entries moderate hyperintegers, sums hyperfinite. No statement of Mathlib is applied. The arrows of the signature of 1.2 are these matrices, and its realisation (on, run) is this action.

Status: T1; the classification written here. Locator: OAI26lib, ER/HX/Integer.lean (sum, pos_sub_neg); ER/HX/Scalar.lean (integer_constant, copies, copies_step, scalar, scalar_step, scalar_mul, scalar_natural, scalar_widen_sum, scalar_sum); ER/HX/MatrixZ.lean (MatZ, comp); ER/HX/ActZ.lean (actZ, actZ_comp); proved in the collection's Lean development.

### 1.2 The signature of integer matrices and its realisation on powers

(a) *Wires and arrows.* For a scale D, an *integer wire* is a D-small internal type A of the lowest universe, coded by A, so every wire is legal. A × B is the wire A ⊔ B (ExtractionOfGaussianFlags §1.1(c)). For a D-small I and a legal family W of wires, ΠW is the wire of the internal dependent sum of the W(i), with the internal bijection slot from the pairs (i, j ∈ W(i)) onto ΠW; for I not small or W not legal, ΠW is the one-point type. An arrow A → B is a matrix in Mat_D(B, A), and composition is the product. The knobs are: id, the identity matrix; fst = pick(left) and snd = pick(right); ⟨f, g⟩, with the rows of f at left(·) and those of g at right(·); inl = ⟨id, 0⟩ and inr = ⟨0, id⟩; eval_i = pick(j ↦ slot(i, j)) and single_i its transpose; tuple(f), whose row slot(i, j) is the row j of f_i; diag = tuple(i ↦ id); and subtotal_p, the transpose of tuple(i ↦ id if i ∈ p, else 0). eval, single and tuple are 0 unless I is small and W (and f) is legal.

(b) These knobs are coherent with the arity "D-small" (HyperfiniteLengthCategoriesPartIII §1.2(b)), so they form a signature sig(D) at D (HyperfiniteLengthCategoriesPartIII §1.2(c)).

(c) *Realisation.* For D ≤ G and an object X of C, on(X, A) = X^A (A is G-small, HyperfiniteLengthCategoriesPartII §4.12(a)) and, for an arrow f : A → B, run(f) = act(f) : X^A → X^B (1.1(d)). Prove: run(0) = 0, run(id) = id, run(g∘f) = run(g)∘run(f), run(f + g) = run(f) + run(g), run(−f) = −run(f), run(f − g) = run(f) − run(g); on and run are legal. Under X^(A⊔B) ≅ X^A × X^B (ExtractionOfGaussianFlags §1.1(d)), run(fst) and run(snd) are the two components. For a D-small I and a legal W, ψ_W : X^(ΠW) ≅ Π_i X^(W(i)) is the isomorphism with components run(eval_i); its inverse reads the entry slot(i, j) as the entry j of the component i; and run(eval_i)x = eval_i(ψ_W x).

Route (T1).
- (a), (b) Entrywise identities of 0/1 matrices through pick (1.1(c)) and slot (the transfer of the identities of dependent sums, HyperfiniteLengthCategories §2.5): fst∘⟨f, g⟩ = f, snd∘⟨f, g⟩ = g, inl∘fst + inr∘snd = id, eval_i∘tuple(f) = f_i, eval_i∘single_i = id, eval_j∘single_i = 0 for j ≠ i, subtotal_∅ = 0, subtotal_(p+i) = eval_i + subtotal_p for i ∉ p, codiag∘single_i = id and f∘codiag = codiag∘tuple(i ↦ f∘eval_i); legality by HyperfiniteLengthCategories §4.11.
- (c) 1.1(d). ψ_W: both composites are the identity on components (HyperfiniteLengthCategoriesPartIII §4.15(b)–(c)), so ψ_W is bijective, an isomorphism (HyperfiniteLengthCategoriesPartIII §3.13(b)–(c)).

*Needs:* 1.1; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 4.15; ExtractionOfGaussianFlags 1.1.

**Checks.**

- *Arrows are matrices with rows indexing the target.* For A = B = pt, the one-point wire, A × B has the two points left(∗) and right(∗); fst is the 1 × 2 matrix (1 0) in Mat_D(A, A ⊔ B), and run(fst)(x_l, x_r) = x_l. Its transpose (1 0)ᵀ ∈ Mat_D(A ⊔ B, A) is inl, whose realisation runs the other way, run(inl)x = (x, 0): reading arrows with rows indexing the source would exchange fst and inl.
- *subtotal.* For I = [2] and the constant family pt, subtotal_({0}) = (1 0) and subtotal_({0, 1}) = (1 1) = eval_1 + subtotal_({0}), the codiagonal; the plausible rule subtotal_(p+i) = subtotal_p would make the codiagonal 0, contradicting codiag∘single_0 = id.
- *The junk wire.* For an index type I that is not D-small, ΠW is the one-point type, X^(ΠW) has dimension dim X, and eval_i = 0; ψ_W is asserted only for small I and legal W.

Status: T1. Locator: OAI26lib, ER/HX/LittleIndex.lean (Wire, pi); ER/HX/LittleOps.lean (Arr and the knobs); ER/HX/LittleSig.lean (sig); ER/HX/Little.lean (on, run, onPi); proved in the collection's Lean development.

### Examples

The scalars scalar(X, a) for a ∈ Z_G, the integer matrices pick(p) and their action on powers; the wires A ⊔ B and ΠW with the knobs of the signature sig(D); the isomorphism ψ_W.

### Dependencies

1.1 uses HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7, HyperfiniteLengthCategories 4.10 and HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.10, HyperfiniteLengthCategoriesPartII 4.11 and HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartIII 4.16 and HyperfiniteLengthCategoriesPartIII 5.18, and ExtractionOfGaussianFlags 1.1. 1.2 uses 1.1, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 2.7 and HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 3.13 and HyperfiniteLengthCategoriesPartIII 4.15, and ExtractionOfGaussianFlags 1.1.

## Layer 2: Tools for maps, cuts and sectors

This layer collects the tools that the later layers, the later parts of this roadmap and other roadmaps of the collection use: maps written as arrows of a signature, the rank distance of cuts with the splice formula and the tails of a cut along an order, the operations on sectors with envelopes and subquotient presentations, and the inequalities of weights, residue representatives and restricted graphs.

### 2.3 Spellings: maps written as descending arrows

A *spelling* of a map f : X → Y of C is an arrow u : X.w → Y.w of the signature of C that descends from X to Y (HyperfiniteLengthCategoriesPartIII §3.10(a)) and whose induced map is f. Prove that spellings exist, legally in all data, for: id, 0, fst and snd; composites, pairings, sums, negatives and differences of spelled maps; over a G-small I with legal families, products Π of spelled maps, blocks, eval_i, single_i, codiag, Σ_i and copi of spelled maps, and matrices of spelled maps (ExtractionOfGaussianFlags §1.1(b)); copies(X, n) and scalar(X, a); and act(A) for every A ∈ Mat_D(I, J) with D ≤ G, in any signature. A spelling of f is a spelling of g when f = g.

Route (T1). Identities, 0, composites, sums and negatives descend (HyperfiniteLengthCategoriesPartIII §3.10(a)). Tuples, blocks, single_i and codiag descend with the stated maps (HyperfiniteLengthCategoriesPartIII §§4.15(f) and 4.16(b)). fst and snd descend from X × Y, and ⟨u, v⟩ descends when u and v do, with the pairing of the two maps as its map: the numerator and denominator of X × Y are the product zones (HyperfiniteLengthCategoriesPartIII §3.10(b)), with the memberships of (Z) (HyperfiniteLengthCategoriesPartIII §2.4), and fst∘⟨u, v⟩ = u, snd∘⟨u, v⟩ = v and ⟨u, v⟩x = pair(ux, vx) (HyperfiniteLengthCategoriesPartIII §§1.2(b) and 2.5(b)). eval_i descends (HyperfiniteLengthCategoriesPartIII §4.15(b)). Σ = codiag∘Π; copi(f) = Σ_i f_i∘eval_i; a matrix is Π of copi; scalar comes from copies, and act from matrices.

*Needs:* 1.1; HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.5, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.16; ExtractionOfGaussianFlags 1.1.

**Checks.**

- *A map has many spellings.* For the zero map X → Y, both the zero arrow and every arrow u with u(num_X) ≤ den_Y descend with induced map 0; spellings are not unique, and the last clause says that each serves for every equal map.
- *Descent needs the denominators.* For X = (K, K, 0) and Z = (K, K, K) in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c) (used by this Check only), the identity arrow of K descends from X to Z (inducing 0) but not from Z to X, since den_Z = K is not carried into den_X = 0; so not every arrow between the wires spells a map.

Status: T1. Locator: OAI26lib, ER/HX/Spell.lean; ER/HX/SpellMatrix.lean (actZ); proved in the collection's Lean development.

### 2.4 Rank distance, the splice formula, powers of cuts, tails

(a) *Rank distance.* For zones U, V of a wire, and for cuts U, V of an object (where it equals that of their zones), rd(U, V) = D(U, V) + D(V, U) is the rank distance of the valuation dim: the rank pseudometric of ContinuousRankLatticesAndFiltrationsPartIII §2.2 with values in R_G, read through HyperfiniteLengthCategoriesPartIII §0.21. The library and VerticalFluxReductionPartII call it travel(U, V). By ContinuousRankLatticesAndFiltrationsPartIII §2.2(a), (b) and (e): rd ≥ 0 and rd is symmetric; rd(U, V) = 2·dim(U ⊔ V) − dim U − dim V = dim U + dim V − 2·dim(U ⊓ V), and rd(U, V) = dim V − dim U if U ≤ V; the triangle inequality holds; and the sorting inequality rd(U ⊓ V, W ⊓ Z) + rd(U ⊔ V, W ⊔ Z) ≤ rd(U, W) + rd(V, Z) holds, so each term on the left is at most the right side. In a length category moreover: rd(U, V) = 0 if and only if U = V; rd(U, ⊥) = dim U; rd(U × V, W × Z) = rd(U, W) + rd(V, Z); for cuts of X, rd(U, ⊤) = dim X − dim U; and for a map f and cuts U, V, rd(f(U), f(V)) ≤ rd(U, V) and rd(f⁻¹U, f⁻¹V) ≤ rd(U, V), with equality for f injective, respectively surjective.

(b) *Splice.* For f : X → Y, U ∈ Sub X and V ∈ Sub Y: dim(U ⊓ f⁻¹V) + dim(f(U) ⊔ V) = dim U + dim V. For a G-small I: ⊥^I = ⊥, ⊤^I = ⊤, (U ⊓ V)^I = U^I ⊓ V^I and (U ⊔ V)^I = U^I ⊔ V^I.

(c) *Tails.* Let I be a G-small internal type and ≺ an internal strict total order on I; before(i) is the internal predicate of the elements j ≺ i, so i ∉ before(i). For a legal f from the internal predicates of I to R_G: Σ_i [f(before i) − f(before i + i)] = f(∅) − f(I). For a legal family of objects A_i, a cut T of Π_i A_i and an internal predicate p: tail(T, p) = T ⊓ Π_i (⊥ if i ∈ p, else ⊤), and fragment(T, i) = eval_i(tail(T, before i)) ∈ Sub A_i, the possible leading entries at i. Then tail(T, I) = ⊥; tail(T, ∅) = T; tail(T, p) ≤ T; fragment is monotone in T; x ∈ tail(T, p) if and only if x ∈ T and eval_i x = 0 for every i ∈ p, and tail(T, p + i) = tail(T, p) ⊓ ker eval_i; and for a legal family of cuts U_i of A_i, single_i(U_i) ≤ tail(ΠU, before i) and fragment(ΠU, i) = U_i. In particular all of (c) holds for before(i) taken in the transfer of a fixed well-order of I, Mathlib's `WellOrderingRel`, which exists on every type.

Route (T1).
- (a) dim is a positive valuation on the cuts, with relative rank the leakage (HyperfiniteLengthCategoriesPartIII §§2.7(b)–(d) and 3.9(c)); ContinuousRankLatticesAndFiltrationsPartIII §2.2(a), (b) and (e), read in R_G by HyperfiniteLengthCategoriesPartIII §0.21, give the formulas, the triangle inequality and the sorting inequality. rd = 0 if and only if U = V by HyperfiniteLengthCategoriesPartIII §2.7(a); products by HyperfiniteLengthCategoriesPartIII §2.8(c) through zones (§3.14(b) there); maps by HyperfiniteLengthCategoriesPartIII §3.14(b).
- (b) D(f(U), V) = D(U, f⁻¹V) (HyperfiniteLengthCategoriesPartIII §3.12(d)) with D(A, B) = dim(A ⊔ B) − dim B (HyperfiniteLengthCategoriesPartIII §3.9(c)); powers by HyperfiniteLengthCategoriesPartIII §§4.15(d) and 4.16(d).
- (c) The telescoping identity is HyperfiniteLengthCategoriesPartII §4.13(a) for the predecessor predicates before(i) of ≺, applied to −f. Tails by the memberships of products (HyperfiniteLengthCategoriesPartIII §4.15(d)); tail(T, ∅) = T because Π⊤ = ⊤ for legal A. fragment(ΠU, i) ≤ U_i since eval_i(ΠU) ≤ U_i, and ≥ since single_i(U_i) ≤ tail(ΠU, before i) and eval_i∘single_i = id. The transfer of `WellOrderingRel` (HyperfiniteLengthCategories §2.5) is an internal strict total order.

*Needs:* HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 0.21, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.16; ContinuousRankLatticesAndFiltrationsPartIII §2.2; Mathlib `WellOrderingRel`.

**Checks.**

- *Lines in a plane.* In the subspaces of 𝔽₂² with the dimension, for distinct lines ℓ₁, ℓ₂: rd(ℓ₁, ℓ₂) = 2·2 − 1 − 1 = 2 = 1 + 1 − 2·0, rd(ℓ₁, 0) = 1 = dim ℓ₁, and rd(ℓ₁, 0) + rd(0, ℓ₂) = 2 = rd(ℓ₁, ℓ₂), so the triangle inequality is attained. The sorting inequality at (U, V, W, Z) = (ℓ₁, ℓ₂, ℓ₁, 0) reads rd(0, 0) + rd(𝔽₂², ℓ₁) = 0 + 1 ≤ rd(ℓ₁, ℓ₁) + rd(ℓ₂, 0) = 0 + 1, an equality.
- *The equality case of images needs injectivity.* For f(x, y) = (x, 0) on 𝔽₂² and U = ⟨(0, 1)⟩, V = 0: rd(f(U), f(V)) = 0 < 1 = rd(U, V).
- *The splice at the extremes.* At f = id the splice formula is the modular law dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V; at f = 0 it reads dim U + dim V = dim U + dim V, as f⁻¹V = ⊤ and f(U) = ⊥.
- *Fragments add up to the dimension.* Taking f(p) = dim tail(T, p) in the telescoping identity, rank–nullity for eval_i on tail(T, before i) (kernel tail(T, before i + i), image fragment(T, i)) gives Σ_i dim fragment(T, i) = dim T. For I = {0, 1} with 0 ≺ 1 and T the diagonal of X × X: fragment(T, 0) = X and fragment(T, 1) = eval_1(T ⊓ ker eval_0) = 0, with dims dim X + 0 = dim T; with the reversed order the two fragments exchange, so the fragments depend on the order while their sum does not.

Comparison: for submodules of a finite-dimensional vector space with dim the rank, the formulas of (a) and the splice formula of (b) follow from Mathlib's `Submodule.finrank_sup_add_finrank_inf_eq` (the modular law) and `LinearMap.finrank_range_add_finrank_ker` (rank–nullity), as in the route.

Status: T1; the general order of (c) written here. Locator: OAI26lib, ER/HX/Travel.lean; ER/HX/Splice.lean (splice_dim); ER/HX/Tail.lean (before, sum_before, tail, fragment, tail_plus, fragment_pi); proved in the collection's Lean development for the transfer of `WellOrderingRel`.

### 2.5 Operations on sectors; envelopes; subquotient presentations; stacked sectors

Sectors (lo ≤ hi) with obj, up, down and through, ordered componentwise, are those of HyperfiniteLengthCategoriesPartVI §4.14.

(a) *Operations on sectors.* For f : X → Y and sectors a of X and b of Y: f(a) = (f(a.lo), f(a.hi)) and f⁻¹(b) = (f⁻¹b.lo, f⁻¹b.hi). For legal families of objects A_i and of sectors u_i of A_i over a G-small I, Πu = (Π_i u_i.lo, Π_i u_i.hi), a^I = Π_I a, and fragment(a, i) = (fragment(a.lo, i), fragment(a.hi, i)) (2.4(c)). f(a) ≤ b if and only if a ≤ f⁻¹(b); image, Π and powers are monotone. For sectors a, b, c of X and d of Y put mass(a) = dim a.lo + dim a.hi, the sector mass, and tl(a, b) = D(a.lo, b.lo) + D(a.hi, b.hi), the total leakage. Then mass(⊥) = 0, mass(⊤) = 2·dim X, 0 ≤ mass(a) ≤ 2·dim X, and mass is monotone; tl ≥ 0; tl(a, b) = mass(a) − mass(a ⊓ b) = mass(a ⊔ b) − mass(b) = tl(b, a) + mass(a) − mass(b); tl(f(a), d) = tl(a, f⁻¹d); tl(a, c) ≤ tl(a, b) + tl(b, c); and dim obj(through(a, b)) ≤ tl(b, a).

(b) *Envelopes.* For a sector x of V, env(x) = x.lo × x.hi ∈ Sub(V × V); for U ∈ Sub(V × V), open(U) = (fst(U), fst(U) ⊔ snd(U)), a sector. open is monotone, U ≤ env(open U) and open(env x) = x; so U ≤ env(x) if and only if open(U) ≤ x (a Galois insertion), and env(x) ≤ env(y) if and only if x ≤ y. env(x ⊓ y) = env(x) ⊓ env(y), env(x ⊔ y) = env(x) ⊔ env(y), env(f⁻¹y) = (f × f)⁻¹env(y) and env(f(x)) = (f × f)(env x); for a G-small I, the isomorphism (V × V)^I ≅ V^I × V^I (ExtractionOfGaussianFlags §1.1(d)) carries env(x)^I to env(x^I).

(c) *Subquotient presentations.* For maps i : M → X and q : M → Y put up(U) = i(q⁻¹U) for U ∈ Sub Y and down(W) = q(i⁻¹W) for W ∈ Sub X. Both are monotone; up(⊤) = range i, up(⊥) = i(ker q) and up(down W) = up(⊥) ⊔ (up(⊤) ⊓ W). If i is injective and q surjective, down(up U) = U, and up(U) ≤ up(V) if and only if U ≤ V. up(U ⊓ V) = up(U) ⊓ up(V) if i is injective; up(U ⊔ V) = up(U) ⊔ up(V) if q is surjective. For a second presentation (i′, q′) from M′ to X′ and Y′, and maps f : X → X′, g : Y → Y′ and h : M → M′ with i′∘h = f∘i and q′∘h = g∘q: if q is surjective, up′(g(U)) = f(up U) ⊔ up′(⊥); if i′ is injective, up(g⁻¹V) = up(⊤) ⊓ f⁻¹(up′ V). For the presentation (inc, proj) of a sector t (the inclusion of t.hi and the quotient map of (d)), up and down are those of the sector, and the statements on up are HyperfiniteLengthCategoriesPartVI §4.14(a), cited there.

(d) *Stacked sectors.* For a sector t of X, let inc be the inclusion of the object t.hi (HyperfiniteLengthCategoriesPartIII §3.14(a)) and proj : t.hi → obj(t) the surjective quotient map (ExtractionOfGaussianFlags §2.4(a)). Then inc(x) ∈ up_t(U) if and only if proj(x) ∈ U, so inc(proj⁻¹U) = up_t(U). *Alignment:* if f : M → X is injective, q : M → Y surjective, f(ker q) = t.lo and range f = t.hi, then some isomorphism e : Y ≅ obj(t) has up_t(e(U)) = f(q⁻¹U) for every U ∈ Sub Y. *Pavilion:* for legal families of objects A_i and of sectors a_i of A_i over a G-small I and an injective f : Π_i A_i → Y, with t = f(Π_i a_i), some isomorphism e : Π_i obj(a_i) ≅ obj(t) has up_t(e(ΠU)) = f(Π_i up_(a_i)(U_i)) for every legal family U_i ∈ Sub obj(a_i).

Route (T1).
- (a) Componentwise from the leakage laws on subobjects (HyperfiniteLengthCategoriesPartIII §3.14(b), with §2.8(a)–(b) there), the Galois connection and the image of a preimage (HyperfiniteLengthCategoriesPartIII §§3.12(b) and 3.12(d)) and the products of HyperfiniteLengthCategoriesPartIII §4.15(d). dim obj(through(a, b)) = D(b.lo, a.hi) (HyperfiniteLengthCategoriesPartVI §4.14(a)) ≤ D(b.lo, a.lo), as a.lo ≤ a.hi and the leakage decreases in its second argument.
- (b) Memberships of products (HyperfiniteLengthCategoriesPartIII §3.10(b)): z ∈ U has fst z ∈ fst(U) and snd z ∈ fst(U) ⊔ snd(U); fst(env x) = x.lo and snd(env x) = x.hi; meets by the Galois insertion, joins elementwise, images, preimages and powers by memberships (HyperfiniteLengthCategoriesPartIII §4.15(d)).
- (c) f(f⁻¹V) = range f ⊓ V, f⁻¹(f(U)) = ker f ⊔ U, images of joins and f(U ⊓ f⁻¹V) = f(U) ⊓ V (HyperfiniteLengthCategoriesPartIII §3.12(b)); injective and surjective maps (HyperfiniteLengthCategoriesPartIII §3.13(a)). This is the correspondence theorem for a subquotient, read in a length category. Squares: if q is surjective, an element of q′⁻¹(g(U)) differs from the image under h of an element of q⁻¹U by an element of ker q′; if i′ is injective, i′(h m) ∈ i′(q′⁻¹V) forces q′(h m) = g(q m) ∈ V. The presentation (inc, proj) of a sector t: up = up_t by (d); and down = down_t, because up(down W) = up(⊥) ⊔ (up(⊤) ⊓ W) = t.lo ⊔ (t.hi ⊓ W), which is the value of up_t(down_t W) (HyperfiniteLengthCategoriesPartVI §4.14(a)), and up_t is injective there.
- (d) Memberships through views (HyperfiniteLengthCategoriesPartIII §§3.9(a) and 3.14(a)), and the span of up_t(U) ≤ t.hi by lifting elements. Alignment: Q = proj∘(f with values in t.hi) has f(x) ∈ up_t(U) if and only if Q(x) ∈ U, and q(x) = 0 if and only if Q(x) = 0 (f(ker q) = t.lo = up_t(⊥) and f injective); so Q = g∘q for an injective g (HyperfiniteLengthCategoriesPartIII §3.13(b)); up_t(g(U)) = f(q⁻¹U) for every U, both sides lying in t.hi = range f, with f(x) ∈ up_t(g(U)) if and only if g(q(x)) ∈ g(U), if and only if q(x) ∈ U; g is surjective because up_t(g(⊤)) = f(⊤) = t.hi = up_t(⊤) and up_t is injective (HyperfiniteLengthCategoriesPartVI §4.14(a)); e = g. Pavilion: alignment for f∘block(inc_i), which is injective (the kernel of a block is the product of the kernels, ⊥), and block(proj_i), which is surjective (the range of a block is the product of the ranges, ⊤), with the images and preimages of products under blocks (HyperfiniteLengthCategoriesPartIII §4.15(c)) and the span.

*Needs:* 2.4; HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartVI 4.14; ExtractionOfGaussianFlags 1.1 and ExtractionOfGaussianFlags 2.4.

**Checks.**

- *Sector mass and total leakage on a line.* In the subspaces of K² with the dimension, for a = (0, ℓ₁) and b = (ℓ₂, K²): mass(a) = 1, mass(b) = 3, a ⊓ b = (0, ℓ₁), a ⊔ b = (ℓ₂, K²); tl(a, b) = D(0, ℓ₂) + D(ℓ₁, K²) = 0 = mass(a) − mass(a ⊓ b) = mass(a ⊔ b) − mass(b), and tl(b, a) = D(ℓ₂, 0) + D(K², ℓ₁) = 2 = tl(a, b) + mass(b) − mass(a).
- *open is not injective.* For V = K and U the diagonal of K × K: fst U = snd U = K, so open(U) = (K, K) and env(open U) = K × K > U; the envelope is a Galois insertion, not an isomorphism.
- *Injectivity of i is needed for meets.* For M = K², X = K, Y = K², q = id and i(x, y) = x + y, with U and V the two coordinate axes: up(U ⊓ V) = 0 while up(U) ⊓ up(V) = K ⊓ K = K.
- *The presentation of a sector.* For t a sector and (i, q) = (inc, proj), up(⊤) = t.hi and up(⊥) = inc(ker proj) = t.lo, the values HyperfiniteLengthCategoriesPartVI §4.14(a) gives for up_t.

Comparison: for modules and linear maps i : M → X and q : M → Y, with up = map i ∘ comap q and down = map q ∘ comap i, (c) follows from Mathlib's `Submodule.comap_map_eq`, `Submodule.comap_map_eq_of_injective`, `Submodule.map_comap_eq_of_surjective`, `Submodule.map_inf`, `Submodule.map_sup` and `Submodule.comap_inf`, and the correspondence theorem for a quotient module is `Submodule.comapMkQRelIso`.

Status: T1. Locator: OAI26lib, ER/HX/SectorOps.lean (image, pi, pow, fragment, mass, totalLeak, through_bound); ER/HX/Envelope.lean (envelope, openAt, le_envelope, envelope_pow); ER/HX/Viewlift.lean (up, down, up_image, up_preimage); ER/HX/Pavilion.lean (span, align, pavilion); proved in the collection's Lean development.

### 2.6 Weights, residue representatives, restricted graphs

(a) *Weights.* For a weight w (HyperfiniteLengthCategoriesPartIII §4.17), zones U, V and arrows f: w(ker(U, f)) ≤ w(U); w(where(U, f, V)) + w(f(U) ⊔ V) ≤ w(U) + w(V); w(where(U, f, V)) ≤ w(U) + w(V); w(U ⊓ V) + w(U ⊔ V) ≤ w(U) + w(V), and w(U ⊓ V), w(U ⊔ V) ≤ w(U) + w(V). The zones of weight 0 are closed under images, kernels, ×, where, ⊓, ⊔ and, over a G-small I with legal families, Π.

(b) *Residue representatives.* x ∈ ℝˢ represents a ∈ R_G if x =ₐ_v(G) val a. Then x is moderate and res x = a; every moderate x represents res x; val a represents a; 0, 1 and 2 represent 0, 1 and 2; if x and y represent a and b, then −x, x + y, x − y and xy represent −a, a + b, a − b and ab, and x/y represents a/b when b ≠ 0.

(c) *Restricted graphs.* For cuts U ∈ Sub X and V ∈ Sub Y with inclusions inc_U and inc_V (HyperfiniteLengthCategoriesPartIII §3.14(a)): inc_U(W) has the zone of W for W ∈ Sub U.obj, and inc_U × inc_V = inc_(U×V). For a map g : U.obj → V.obj, bb(g) = (inc_U × inc_V)(graph g) ∈ Sub(X × Y) has the zone of graph g, and (x, y) ∈ bb(g) if and only if x = inc_U(a) and y = inc_V(g a) for some a. If inc_V∘g = f∘inc_U for a map f : X → Y, then bb(g) = graph f ⊓ (U × V), so the zone of graph g is that of graph f met with the product of the zones of U and V.

Route (T1).
- (a) With g = f∘fst − snd on U × V: g(U × V) = f(U) ⊔ V and fst(ker(U × V, g)) = where(U, f, V) (HyperfiniteLengthCategoriesPartIII §2.6(d)); w(fst(·)) ≤ w(·) and w(U × V) = w(U) + w(V) (HyperfiniteLengthCategoriesPartIII §4.17(a)), and the grading inequality of a weight. Submodularity is the case f = id, where(U, id, V) = U ⊓ V. The claims on weight 0 follow as w ≥ 0, with HyperfiniteLengthCategoriesPartIII §4.17(b) for Π.
- (b) HyperfiniteLengthCategoriesPartII §2.6(a)–(b): val is an ordered ring inclusion; the tiny elements form an ideal of the moderate ones (HyperfiniteLengthCategoriesPartII §1.2(d)); res(x/y) = res x/res y for y not tiny, and y is not tiny when it represents b ≠ 0.
- (c) Elementwise (HyperfiniteLengthCategoriesPartIII §§3.9–3.12 and 3.14(a)).

*Needs:* HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.11, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.17.

**Checks.**

- *Submodularity of the dimension is an equality.* dim is a weight (HyperfiniteLengthCategoriesPartIII §4.17(c)); for it the inequality w(U ⊓ V) + w(U ⊔ V) ≤ w(U) + w(V) is the modular law, an equality, and for two distinct lines of K², where(ℓ₁, id, ℓ₂) = 0 and dim(ℓ₁ ⊔ ℓ₂) = 2 = 1 + 1.
- *Quotients need a nonzero denominator.* For x = y tiny and nonzero, x represents 0 and x/x = 1 represents 1, while a/b = 0/0 = 0 under the convention 1/0 = 0; this is why the quotient clause asks b ≠ 0.
- *A restricted graph.* For U = ⊤ and V = ⊤, inc_U and inc_V are bijective and bb(g) is the image of graph g under the isomorphism ⊤.obj × ⊤.obj ≅ X × Y; for U = ⊥, U.obj has only the element 0 and bb(g) = ⊥.

Status: T1. Locator: OAI26lib, ER/HX/Fares.lean; ER/HX/Shine.lean; ER/HX/IncGraph.lean (billboard, billboard_graph, zone_graph_restrict); proved in the collection's Lean development.

### Examples

Spellings of act(A) for integer matrices; the rank distance of cuts and its sorting inequality; tails and fragments of a product cut along an internal order; sectors with their mass and total leakage, envelopes in V × V, the presentation (inc, proj) of a sector and the pavilion of a family of sectors; weights, residue representatives and restricted graphs.

### Dependencies

2.3 uses 1.1, HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.5, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.16, and ExtractionOfGaussianFlags 1.1. 2.4 uses HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 4.13, HyperfiniteLengthCategoriesPartIII 0.21, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.16, and ContinuousRankLatticesAndFiltrationsPartIII §2.2. 2.5 uses 2.4, HyperfiniteLengthCategoriesPartIII 2.8, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.13, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.15, HyperfiniteLengthCategoriesPartVI 4.14, and ExtractionOfGaussianFlags 1.1 and ExtractionOfGaussianFlags 2.4. 2.6 uses HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.10, HyperfiniteLengthCategoriesPartIII 3.11, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 3.14 and HyperfiniteLengthCategoriesPartIII 4.17.

## Layer 3: Plates and strictifications

This layer defines plates and their strictifications, states the strictification theorem, and deduces what every strictification identifies.

### 3.7 Plates, strictifications, the strictification theorem

Let D ≤ G, C and X be as in the Conventions. For an integer wire A at D (1.2(a)) the *cuts at A* are the cuts of X^A, and run(f) is as in 1.2(c).

(a) *Definition.* A plate p on X consists of a predicate "tight for p" on the cuts at every wire and a length ℓ(U) ∈ R_D for every cut U, such that:
- ⊥ and ⊤ are tight; the tight cuts are closed under ⊓, ⊔, run(f)(U) and run(f)⁻¹(V) for every arrow f; for a D-small I and a legal family W of wires, ψ_W⁻¹(Π_i U_i) is tight for every legal family of tight U_i;
- ℓ is legal as a function of (A, U, a proof that U is tight); ℓ(⊥) = 0 at every wire; for tight U and V, U ≤ V gives ℓ(U) ≤ ℓ(V), and ℓ(U ⊓ V) + ℓ(U ⊔ V) = ℓ(U) + ℓ(V);
- *split:* ℓ(U ⊓ ker run(f)) + ℓ(run(f)(U)) = ℓ(U) for tight U and every arrow f;
- *enumeration:* for every standard n a legal map browse_n from wires A and k ∈ ℕˢ to cuts at A, such that for every probe P, every legal family of wires A_t and every legal family of tight cuts U_t (t ∈ P) there is a standard N with: for every standard n ≥ N some internal κ : P → ℕˢ has browse_n(A_t, κ(t)) = U_t for all t. Enumerated cuts need not be tight.

(b) *Definition.* A strictification of p is a length category K at D with signature sig(D) (HyperfiniteLengthCategoriesPartIII §2.4) together with a map pass from the cuts at A to the zones of K at A, for every wire A, such that: pass is legal on tight cuts (as a function of (A, U, tightness)); for tight U, V and every arrow f, dim pass(U) = ℓ(U), pass(U ⊓ V) = pass(U) ⊓ pass(V), and pass(run(f)(U)) = f(pass U), the image of a zone (HyperfiniteLengthCategoriesPartIII §2.4, (Z)); *onto:* for every probe P, every legal family of wires A_t and every legal family of zones V_t of K at A_t, some legal family of tight cuts U_t has pass(U_t) = V_t.

(c) **Theorem (the strictification theorem).** For all scales D ≤ G, every length category C at G with any signature, every object X of C and every plate p on X, there is a strictification of p. It is proved in 5.13(c).

(d) *What a strictification identifies.* In every strictification, for tight U, V at a wire A: pass(U) ≤ pass(V) if and only if ℓ(U ⊓ V) = ℓ(U); so pass(U) = pass(V) if and only if ℓ(U ⊓ V) = ℓ(U) = ℓ(V), if and only if 2ℓ(U ⊔ V) − ℓ(U) − ℓ(V) = 0; pass is monotone on tight cuts, pass(U ⊔ V) = pass(U) ⊔ pass(V), and every zone of K at A is pass(U) for a tight U. So the relation 2ℓ(U ⊔ V) − ℓ(U) − ℓ(V) = 0 is a congruence of the lattice of tight cuts at A, and pass induces an isomorphism of lattices from the quotient onto the zones of K at A, carrying ℓ to dim.

Route of (d) (T1). It is 0.14 with L the tight cuts at A (a lattice, by (a)), M the zones of K at A, Γ = R_D, φ = pass and w = dim, which is modular and strictly increasing on zones (HyperfiniteLengthCategoriesPartIII §2.7(b) and (d)). Read directly: pass(U ⊓ V) = pass(U) ⊓ pass(V) ≤ pass(U) with dims ℓ(U ⊓ V) and ℓ(U), and a zone below another of no smaller dim equals it (HyperfiniteLengthCategoriesPartIII §2.7(b)); by modularity 2ℓ(U ⊔ V) − ℓ(U) − ℓ(V) is the sum of ℓ(U) − ℓ(U ⊓ V) ≥ 0 and ℓ(V) − ℓ(U ⊓ V) ≥ 0. Monotone: for U ≤ V, pass(U) = pass(U ⊓ V) ≤ pass(V). Joins: pass(U) ⊔ pass(V) ≤ pass(U ⊔ V), and both have dim ℓ(U) + ℓ(V) − ℓ(U ⊓ V), by the modularity of dim on zones (HyperfiniteLengthCategoriesPartIII §2.7(d)) and of ℓ; then HyperfiniteLengthCategoriesPartIII §2.7(b). Onto: the axiom *onto* for constant families over the one-point probe (HyperfiniteLengthCategories §§3.8(b) and 4.9(b)), wires and zones being legal (HyperfiniteLengthCategoriesPartIII §§1.2(a) and 2.4, (L)).

Classification of (d) (a comparison). This is the quotient of the lattice of tight cuts at A by its isotone valuation ℓ at rank distance 0, with its universal property: ContinuousRankLatticesAndFiltrationsPartIII §3.3 states it for real values, and the addition after that section that ExtractionOfGaussianFlagsPartIV writes (its §12), at N = 0, states it for values in an ordered abelian group, with the quotient lattice and its order. The statements on pass are proved here, by 0.14.

*Needs:* 0.14; 1.2; HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.11 and HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.16.

**Checks.**

- *The full plate.* If every cut is tight, D = G and ℓ = dim, the length axioms of (a) are HyperfiniteLengthCategoriesPartIII §§3.9(c) and 3.12(c) (the split is rank–nullity), and by (d) pass is injective on cuts, dim being strictly increasing (HyperfiniteLengthCategoriesPartIII §3.9(c)): ℓ(U ⊓ V) = ℓ(U) = ℓ(V) forces U ⊓ V = U = V.
- *The empty wire.* X^∅ has only the element 0 (HyperfiniteLengthCategoriesPartIII §4.15(b)), so ⊥ = ⊤ there and ℓ(⊤) = 0.
- *A plate of length zero.* If ℓ ≡ 0 on the tight cuts (the length axioms then hold), (d) gives pass(U) = pass(V) for all tight U, V at a wire, and every zone of K at A is pass(⊥), of dim 0, hence ⊥ (HyperfiniteLengthCategoriesPartIII §2.7(b)): a strictification of such a plate has only the zone ⊥ at each wire.
- *Meets, not joins, are the axiom.* The axioms of (b) ask pass to keep meets and images only; (d) derives that it keeps joins, by the modularity of ℓ and the strict increase of dim. The second Check of 0.14 shows that a monotone map carrying ℓ to dim need not keep joins.

Dictionary (a comparison, not an input). Over the ring Z_D, with arities the wires, objects of arity A the tight cuts at A, hom(U, V) = {f : run(f)(U) ≤ V}, tU + V = run(t)(U) ⊔ V, U ∩ t⁻¹V = U ⊓ run(t)⁻¹V and val = ℓ, the axioms (P0)–(P6) of DimensionModulesAndDefinableSubspaces §1.1 hold: ⊥ is tight; run(id) = id and run(g∘f) = run(g)∘run(f); images keep joins and form a Galois connection with preimages (HyperfiniteLengthCategoriesPartIII §3.12(b)), which gives (P3) and (P4); (P5) is monotonicity; hom(U, V) is closed under + and scalars (run(c·f) = scalar(X^B, c)∘run(f), 1.1(b), and scalar(X^B, c) keeps every cut, HyperfiniteLengthCategoriesPartIII §4.16(b)); (P6): (U ⊓ t⁻¹V) ⊓ ker t = U ⊓ ker t and t(U ⊓ t⁻¹V) = t(U) ⊓ V (HyperfiniteLengthCategoriesPartIII §3.12(b)), so the split gives ℓ(U ⊓ t⁻¹V) = ℓ(U ⊓ ker t) + ℓ(t(U) ⊓ V); add modularity for t(U) and V, and split U. The differences:
- (i) arities are D-small internal types, scalars D-moderate hyperintegers acting by hyperfinite sums and values in R_D, not finite arities and ℝ; a plate carries legality, products over D-small types and an enumeration, which DimensionModulesAndDefinableSubspaces has not;
- (ii) a plate need not be strict (DimensionModulesAndDefinableSubspaces §2.1): tight U ≤ V with ℓ(V) ≤ ℓ(U) may differ, and by (d) a strictification identifies exactly the tight cuts at distance 0;
- (iii) the output is a length category at D (elements and detection at every precision, lifting and products over small types, HyperfiniteLengthCategoriesPartIII §2.4) receiving the tight cuts by a map keeping length, meets and images and onto legal probe families, where DimensionModulesAndDefinableSubspaces §2.4 builds a module of points of a strict calculus and DimensionModulesAndDefinableSubspacesPartII §§10.1–10.2 identify objects at distance 0 by completing;
- (iv) the route has no chains of covers or compatible families (DimensionModulesAndDefinableSubspaces §§2.2–2.3) and no completion: it prices guards of membership tests by loss of length (4.10) and takes the model of that motor (GlobalAndLocalRegistersPartII §5.14). The nearest counterpart of this route is the calculus of labelled formulas with the value vol([k; p]) − vol(k) of a log-volume function, realised in its completion (DimensionModulesAndDefinableSubspacesPartII §§13.2–13.4), a guard standing for the equations k and an expression for the output p; that calculus has finite arities, real values and no precisions.

So the theorem is the collection's own, stated in its form; the nearest standard statement, the quotient at distance 0 of a submodule calculus (the image of A ↦ Â, DimensionModulesAndDefinableSubspacesPartII §§10.1–10.2), represented by DimensionModulesAndDefinableSubspaces §2.4, does not apply to a plate.

Manuscript (a comparison). OAI26TSF Definition 12.7 "The interval category" (p. 334) and the paragraph "The quotient by objects of flux zero" (p. 335) pass to the quotient of an abelian category by its subcategory of objects of flux zero, as OAI26TSF Definition 7.15 and Lemma 7.16 "Strictification" (p. 137) do for objects of length zero, which the manuscript states; OAI26BSD Definition 3.66 "Coarsening and strictification" (p. 91) cites them. The differences: (1) the collection's Lean development has no abelian category and no localisation: a plate is a family of tight cuts with a length, and its strictification a length category with a map keeping length, meets and images; (2) the manuscript's lifting of legal subobjects is here *onto* for legal probe families; (3) the manuscript's strictness after the quotient, and its statement that the map from tight cuts to subobjects keeps joins and meets, are (d) and the axiom on meets of (b) here.

Status: (a), (b) definitions; (c) T1, by 5.13(c); (d) T1, written here. Locator: OAI26lib, ER/HX/Plate.lean (Plate, Plate.Strict, Plate.Theorem); for (c), ER/PlateBuild/Done.lean (strict, build), proved in the collection's Lean development.

### Examples

The full plate (every cut tight, D = G, ℓ = dim), whose strictifications are injective on cuts; plates of length zero; the dictionary to submodule calculi.

### Dependencies

3.7 uses 0.14 for (d), 1.2 for the wires, run and ψ_W, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.11 and HyperfiniteLengthCategories 4.12 for probes and legality, HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartII 2.7 for R_D and small types, and HyperfiniteLengthCategoriesPartIII 1.2, HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 2.6, HyperfiniteLengthCategoriesPartIII 2.7, HyperfiniteLengthCategoriesPartIII 3.9, HyperfiniteLengthCategoriesPartIII 3.12, HyperfiniteLengthCategoriesPartIII 4.15 and HyperfiniteLengthCategoriesPartIII 4.16 for length categories, zones, cuts and products.

## Layer 4: Prices of guards of membership tests on a plate

Throughout, p is a plate on X. This layer builds the market of p: the alphabet whose sensors read tight cuts, the budget and the layout of sig(D); linear forms in keys read as integer matrices; membership tests and their solution cuts; the price of a guard as the loss of length of its solution cut at a line long enough; and the laws that make these prices a motor of GlobalAndLocalRegistersPartII §2.4.

### 4.8 The alphabet, sensors, budget and layout of a plate

(a) *The alphabet of p* (GlobalAndLocalRegistersPartII §1.1(a)) has one tag; its targets are the types; the coefficients of a target a are the maps a → ℤ; a sensor of any target is a pair (serial, handle) of naturals. Its internal alphabet is the transfer (GlobalAndLocalRegistersPartII §1.2(a)); port(A) is the internal target given by an internal type A, so a coefficient of port(A) has entries v_i ∈ ℤˢ (i ∈ A); for a wire A, port(A) is that of A.

(b) *Reading.* For standard n, text(A, n, k) = ⊥ if n = 0 and browse_m(A, k) if n = m + 1 (at a nonstandard n, the value at one fixed standard index); for a sensor r of port(A), body(A, r) = text(A, serial r, handle r). r is *valid* if its serial is standard, its target is the port of a D-small type and body(A, r) is tight. eye(A) = (0, 0) is valid, with body ⊥. *Decoding is legal:* (A, r, validity) ↦ body(A, r) is legal. *Encoding:* for every probe P and legal families of wires A_t and of tight cuts U_t (t ∈ P), some legal family of valid sensors r_t has body(A_t, r_t) = U_t.

(c) *The budget* B(p) at D (GlobalAndLocalRegistersPartII §1.3(a)): every tag is a source; the sensed sensors are the valid ones; the pool of a target is the subgroup of the coefficients all of whose entries are D-moderate, which is closed under hyperfinite sums over D-small index types.

(d) *The layout of sig(D)* (GlobalAndLocalRegistersPartII §2.4(b)): port(A), eye(A), and, for an arrow f : A → B, route(f), acting on coefficients by v ↦ (Σ_j f(i, j)v_j)_i. route sends pools to pools; route(id) = id, route(g∘f) = route(g)∘route(f), route(f + g) = route(f) + route(g) and route(pick q)(v)_i = v_(q(i)); and the layout is faithful: for a D-small I, a legal family W of wires and a coefficient v of port(ΠW), route(eval_i)v = 0 for every i ∈ I gives v = 0.

Route (T1).
- (b) Decoding: over a nonempty probe, the serials of a legal family of valid sensors form an internal family (HyperfiniteLengthCategories §4.10(c)) of standard hypernaturals with a largest value, by transfer of the fact that a function on a nonempty finite type attains its maximum (Mathlib `Finite.exists_max`), a probe being internally finite (HyperfiniteLengthCategories §3.8(b)); that value is a standard k, and on serials ≤ k the decoding is a finite case distinction among ⊥, browse_0, …, browse_(k−1), legal by HyperfiniteLengthCategories §4.11. Encoding: the enumeration of 3.7(a) at n = N gives an internal κ, and r_t = (N + 1, κ(t)).
- (c) Hyperfinite sums of D-moderate integers over a D-small type are D-moderate (HyperfiniteLengthCategoriesPartII §§4.11(b) and 4.12(a)), entry by entry.
- (d) Transfer (HyperfiniteLengthCategories §2.5) of the finite identities, the interchange of two finite sums and the sum of a pointwise sum, for internal representatives; pools by (c), products of moderate elements being moderate (HyperfiniteLengthCategoriesPartII §1.2(d)); faithfulness: route(eval_i) reads the entries at slot(i, ·) (1.2(a)), and every index is some slot(i, j).

*Needs:* 1.1, 1.2 and 3.7; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.10 and HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.10, HyperfiniteLengthCategoriesPartII 4.11 and HyperfiniteLengthCategoriesPartII 4.12; GlobalAndLocalRegistersPartII 1.1, GlobalAndLocalRegistersPartII 1.2, GlobalAndLocalRegistersPartII 1.3 and GlobalAndLocalRegistersPartII 2.4; Mathlib `Finite.exists_max`.

**Checks.**

- *The eye reads ⊥.* body(A, eye A) = text(A, 0, 0) = ⊥, the least cut, which every plate declares tight; a claim on the eye is therefore a vanishing condition (4.9(b), used by this Check only).
- *Validity needs a standard serial.* For a nonstandard serial, text takes the value at the fixed standard index; such a sensor is not valid, and decoding is asserted legal on valid sensors only, whose serials over a probe are bounded by a standard k.
- *route on a permutation.* For q the swap of {0, 1}, route(pick q)(v₀, v₁) = (v₁, v₀), in accordance with eval_i∘act(pick q) = eval_(q(i)) (1.1(d)).

Status: T1. Locator: OAI26lib, ER/PlateBuild/Cast.lean (font, Valid, legal_readValid, encode); ER/PlateBuild/Ink.lean (budget, pipes); proved in the collection's Lean development.

### 4.9 Lines, linear forms, scans, membership tests, solution cuts

(a) A *line* indexed by a wire R is an internal map l : R → keys; a *rack* is a D-light hyperfinite set t of keys, with the index wire span(t) = [card t] (D-small) and line(t), an internal bijection [card t] → t. For a good expression x of target port(A) (GlobalAndLocalRegistersPartII §1.3(b)), a key k and i ∈ A, x(k)_i ∈ Z_D; form(l, x) ∈ Arr(R, A) is the matrix (i, j) ↦ x(l(j))_i, and scan(l, x) = run(form(l, x)) : X^R → X^A: x read as a linear map whose variables are the keys listed by l. Then scan(l, 0) = 0, scan(l, x − y) = scan(l, x) − scan(l, y) and scan(l, route(f)x) = run(f)∘scan(l, x).

(b) For a safe claim c = ⟨r, d, x⟩ with r a sensor of port(A), test(l, c) = scan(l, x)⁻¹body(A, r): it is tight and independent of d. For an admissible guard g, sol(l, g) is the meet of the tests of its claims, formed as the preimage under run(diag) and ψ of the product of the tests over an internal enumeration [card g] → g (D-small, g being light): it is tight, and a ∈ sol(l, g) if and only if a ∈ test(l, c) for every claim c of g. sol(l, ⊥) = ⊤, sol(l, g ⊔ h) = sol(l, g) ⊓ sol(l, h), sol(l, {c}) = test(l, c), and g ⊆ h gives sol(l, h) ≤ sol(l, g); if scan(m, x_c) = scan(l, x_c)∘F for a map F and every claim c of g, then sol(m, g) = F⁻¹sol(l, g).

(c) For a rack t and a line m indexed by T, insert(t, m) ∈ Arr(T, span t) has entry 1 at (i, j) if line(t)(i) = m(j), and 0 otherwise. If the support of x lies in t, scan(m, x) = scan(line t, x)∘run(insert(t, m)). keys(x), the support of x, is a rack; spine(g), the union of keys(x) over the claims of g, is a rack containing each of them; and if spine(g) ⊆ t, then sol(m, g) = run(insert(t, m))⁻¹sol(line t, g).

Route (T1).
- (a) Entries in Z_D by goodness; form(l, route(f)x) = f·form(l, x) entrywise (transfer), then 1.1(c)–(d) and 1.2(c).
- (b) The meet by HyperfiniteLengthCategoriesPartIII §4.15(d)–(e) and the components of ψ_W (1.2(c)); a claim's sensor, offset and expression are its parts (transfer), and the test uses only the sensor and the expression; closure of p under products and preimages; the rest elementwise.
- (c) line(t) is injective, so the column j of form(line t, x)·insert(t, m) is the value of x at m(j) if m(j) ∈ t and 0 otherwise, where x vanishes; spine is a splice of light sets over a light index (GlobalAndLocalRegistersPartII §1.2(e)), the supports of good expressions being light (GlobalAndLocalRegistersPartII §1.3(b), HyperfiniteLengthCategoriesPartII §4.12(a)).

*Needs:* 1.1, 1.2, 3.7 and 4.8; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 4.15; GlobalAndLocalRegistersPartII 1.1, GlobalAndLocalRegistersPartII 1.2 and GlobalAndLocalRegistersPartII 1.3.

**Checks.**

- *A one-key form.* For A = R = pt, l the key k and x with value v ∈ Z_D at k: form(l, x) is the 1 × 1 matrix (v) and scan(l, x) = scalar(X, v). For v = 0, test(l, ⟨r, d, x⟩) = 0⁻¹body(A, r) = ⊤, since 0 lies in every cut: a claim on the zero expression tests nothing, which is the law *null* of 4.12 (used by this Check only).
- *The empty guard.* sol(l, ⊥) = ⊤, the meet over the empty enumeration (HyperfiniteLengthCategoriesPartIII §4.15, Checks).
- *The support hypothesis of (c).* If a key k of the support of x lies outside t and m lists k at j, the column j of insert(t, m) is 0, so scan(line t, x)∘run(insert(t, m)) has column j equal to 0, while the column j of form(m, x) is x(k) ≠ 0: the identity of (c) needs the support of x inside t.

Status: T1. Locator: OAI26lib, ER/PlateBuild/Line.lean (form, test); ER/PlateBuild/Stage.lean (sol); ER/PlateBuild/Funnel.lean (row_inj, funnel, spine); proved in the collection's Lean development.

### 4.10 Heights, prices and scopes: loss of length of solution cuts

Throughout 4.10 and 4.11, guards are admissible, expressions good and offsets moderate, so that every claim is safe (GlobalAndLocalRegistersPartII §1.3(b)) and its tests and solution cuts are those of 4.9(b).

(a) For tight U, V, W with V ≤ W: ℓ(U ⊓ W) − ℓ(U ⊓ V) ≤ ℓ(W) − ℓ(V). For an arrow f and tight U: ℓ(run(f)⁻¹U) = ℓ(ker run(f)) + ℓ(range run(f) ⊓ U); and for tight V ≤ W: ℓ(run(f)⁻¹W) − ℓ(run(f)⁻¹V) ≤ ℓ(W) − ℓ(V).

(b) height(l, g) = ℓ(⊤) − ℓ(sol(l, g)), ⊤ the cut X^R, and reach(l, g, x) = scan(l, x)(sol(l, g)), which is tight. If sol(l, g) = run(f)⁻¹sol(m, h), then height(l, g) ≤ height(m, h); if moreover scan(l, x) = scan(m, y)∘run(f), then reach(l, g, x) ≤ reach(m, h, y).

(c) price(g) = height(line(spine g), g) and scope(g, x) = reach(line(spine g ∪ keys x), g, x), which is tight; both are legal. For every line l: height(l, g) ≤ price(g), with equality at line(t) for every rack t ⊇ spine(g); and reach(l, g, x) ≤ scope(g, x), with equality at line(t) for every rack t ⊇ spine(g) ∪ keys(x). price(⊥) = 0; if sol(l, h) ≤ sol(l, g) for every l, then price(g) ≤ price(h); price is monotone; and price(g ⊔ h) ≤ price(g) + price(h).

(d) For a claim c = ⟨eye A, d, x⟩: price(g ⊔ {c}) = price(g) + ℓ(scope(g, x)). And scope(g, route(f)x) = run(f)(scope(g, x)).

Route (T1).
- (a) Modularity at (U, W) and at (U, V) gives ℓ(U ⊓ W) − ℓ(U ⊓ V) = ℓ(W) − ℓ(V) − (ℓ(U ⊔ W) − ℓ(U ⊔ V)), and ℓ(U ⊔ V) ≤ ℓ(U ⊔ W). The split of run(f)⁻¹U along f, with run(f)⁻¹U ⊓ ker run(f) = ker run(f) and run(f)(run(f)⁻¹U) = range run(f) ⊓ U (HyperfiniteLengthCategoriesPartIII §3.12(b)); the contraction is this at W and at V, with the first claim for U = range run(f).
- (b) (a) at V = sol(m, h) and W = ⊤, as run(f)⁻¹⊤ = ⊤; images of composites.
- (c) (b) with f = insert(t, l), by 4.9(c); price(⊥) = 0 since sol(l, ⊥) = ⊤; the criterion at the line of spine(g) and the first claim; subadditivity at l = line(spine(g ⊔ h)): with S = sol(l, g) and T = sol(l, h), ℓ(⊤) − ℓ(S ⊓ T) ≤ (ℓ(⊤) − ℓ(S)) + (ℓ(⊤) − ℓ(T)) is ℓ(S ⊔ T) ≤ ℓ(⊤), by modularity; then heights are at most prices. Legality by the closure rules (HyperfiniteLengthCategories §4.11).
- (d) At l = line(t) with t = spine(g ⊔ {c}) ∪ spine(g) ∪ keys(x), all three quantities are read by (c); sol(l, g ⊔ {c}) = sol(l, g) ⊓ scan(l, x)⁻¹⊥, the body of the eye being ⊥; then the split of sol(l, g) along form(l, x). Images: 4.9(a) at a common rack.

(a) and the subadditivity in (c) are the calculus of length functions of 0.15, read for tight cuts: their routes use only monotonicity, modularity and the split of ℓ and the identities of images and preimages of HyperfiniteLengthCategoriesPartIII §3.12(b). The cuts at the wires are not the subspaces of a strict calculus of DimensionModulesAndDefinableSubspaces (the arities are D-small internal types and the scalars lie in Z_D; 3.7, Dictionary (i)), and ℓ has its laws on tight cuts only, so 0.15 is not applied as stated. The contraction of (a) has the shape of DimensionModulesAndDefinableSubspaces §4.2(a), the subadditivity of (c) that of its §4.5, and (d) that of its §4.6(d) at A = ⊤.

*Needs:* 1.2, 3.7, 4.8 and 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartIII 3.12; GlobalAndLocalRegistersPartII 1.3.

**Checks.**

- *The price of one eye claim.* For g = ⊥, (d) gives price({⟨eye A, d, x⟩}) = 0 + ℓ(scope(⊥, x)), and scope(⊥, x) = scan(line(keys x), x)(⊤) is the range of the scan. For the expression of 5.13(b) whose scan is the identity of X^A (used by this Check only), this is ℓ(X^A), the full length at A.
- *Subadditivity is attained by separated guards.* For a guard g on a region U and h on its complement, 4.11(b) (used by this Check only) gives price(g ⊔ h) = price(g) + price(h), the equality case of (c); for g = h, price(g ⊔ g) = price(g) ≤ 2·price(g), strict when price(g) > 0.
- *The contraction at U = ⊤.* For U = ⊤, (a) reads ℓ(W) − ℓ(V) ≤ ℓ(W) − ℓ(V); for U = ⊥ it reads 0 ≤ ℓ(W) − ℓ(V), monotonicity.

Status: T1; the comparisons written here. Locator: OAI26lib, ER/PlateBuild/Head.lean (inc_pre, height, reach, price, scope, height_le, reach_le, price_mono, price_merge, price_width, scope_via); proved in the collection's Lean development.

### 4.11 Regions, separation, renaming and substitution

(a) For a line l indexed by R and a region U (GlobalAndLocalRegistersPartII §1.2(a)), pad(l, U) ∈ Arr(R, R) is the diagonal 0/1 matrix with 1 at j if the store of l(j) lies in U. Then scan(l, cut(U)x) = scan(l, x)∘run(pad(l, U)); for x on U this is scan(l, x), and for x on the complement Uᶜ it is 0. run(pad(l, U))⁻¹sol(l, g) = sol(l, cut(U) ▷ g), which is ⊤ if g is on Uᶜ.

(b) *Separation.* If g is on Uᶜ: price(g) + price(cut(U) ▷ h) ≤ price(g ⊔ h). If g is on U and h on Uᶜ: price(g ⊔ h) = price(g) + price(h), and for x on U and y on Uᶜ, reach(l, g ⊔ h, x − y) = reach(l, g, x) ⊔ reach(l, h, y) and scope(g ⊔ h, x − y) = scope(g, x) ⊔ scope(h, y).

(c) *Renaming and substitution.* price(shift(g, d)) = price(g) for moderate d. For a stable operation u (GlobalAndLocalRegistersPartII §2.6(d)), u ▷ g is admissible and u x is good; if lines l, m and an arrow F have scan(l, u x) = scan(m, x)∘run(F) for the expression x of every claim of g, then sol(l, u ▷ g) = run(F)⁻¹sol(m, g). u *spreads* if for every line l indexed by R and every rack t some F ∈ Arr(R, span t) has scan(l, u x) = scan(line t, x)∘run(F) whenever keys(x) ⊆ t; u is a *row map* if for every l some line m and F ∈ Arr(R, R) have scan(l, u x) = scan(m, x)∘run(F) for all x. If u spreads: price(u ▷ g) ≤ price(g) and scope(u ▷ g, u x) ≤ scope(g, x). Row maps spread, products of row maps are row maps, 0 and 1 spread, and sums and differences of spreading operations spread. peek(f) is a row map (m = l renamed by ren(f, 0)); post(f, d), d moderate, is a row map (m(j) chosen with ren(f, d)(m(j)) = l(j) when the store of l(j) lies in range f, and F = pad(l, range f)). So 1 ± post(i, d)·peek(f) spread for all sockets f, i and moderate d. And price(post(f, d) ▷ g) = price(g) and scope(post(f, d) ▷ g, post(f, d)x) = scope(g, x).

Route (T1).
- (a) Entrywise: pad keeps or kills the column j, and an expression on U vanishes at keys whose store is off U (GlobalAndLocalRegistersPartII §1.2(c)); the substitution rule of (c) at u = cut(U), m = l and F = pad(l, U), with 4.9(b).
- (b) The first: the contraction (4.10(a)) along run(pad(l, U)) between sol(l, g ⊔ h) ≤ sol(l, g), whose preimages are sol(l, cut(U) ▷ h) and ⊤, gives ℓ(⊤) − ℓ(sol(l, cut(U) ▷ h)) ≤ ℓ(sol(l, g)) − ℓ(sol(l, g ⊔ h)), that is height(l, g) + height(l, cut(U) ▷ h) ≤ height(l, g ⊔ h); then take the line of a rack containing spine(g) and spine(cut(U) ▷ h), heights being at most prices (4.10(c)). Separation: ≤ by 4.10(c); ≥ by the first for the region Uᶜ, as cut(Uᶜ) ▷ h = h. Reach: ≤ elementwise; ≥: for a ∈ sol(l, g), run(pad(l, U))a lies in sol(l, g ⊔ h) and is sent by scan(l, x − y) to scan(l, x)a, and −run(pad(l, Uᶜ))b likewise for b ∈ sol(l, h); scopes at a common rack (4.10(c)).
- (c) Shifts change only offsets (4.9(b)). Substitution: the claims of u ▷ g are the ⟨r, d, u x⟩ for ⟨r, d, x⟩ in g (GlobalAndLocalRegistersPartII §1.1(b)), and scan(l, u x)a lies in the body of r if and only if scan(m, x)(run(F)a) does (4.9(b)). Spreading: 4.10(b), as sol(l, u ▷ g) = run(F)⁻¹sol(line t, g) for t ⊇ spine(g) ∪ keys(x); closure by the additivity and composition of run and 4.9(c). Row maps by renaming entries (GlobalAndLocalRegistersPartII §1.2(b): peek(f)x has the value x(k, t, f(i)) at (k, t, i); post(f, d)x has the value x(k, t − d, i) at (k, t, f(i)) and 0 at stores off range f), m by an internal choice (transfer, HyperfiniteLengthCategories §2.5). Invariance under post: ≤ by spreading; ≥ since sol(renamed l, post(f, d) ▷ g) = sol(l, g) and heights are at most prices.

*Needs:* 1.1, 1.2, 4.9 and 4.10; HyperfiniteLengthCategories 2.5; GlobalAndLocalRegistersPartII 1.1, GlobalAndLocalRegistersPartII 1.2, GlobalAndLocalRegistersPartII 1.3 and GlobalAndLocalRegistersPartII 2.6.

**Checks.**

- *pad on a two-key line.* For R = {0, 1} and l listing a key with store in U and one with store off U, pad(l, U) = [[1, 0], [0, 0]], so scan(l, cut(U)x) keeps the first column of form(l, x) and kills the second, as cut(U)x is x on the first key and 0 on the second.
- *Separation needs disjoint regions.* For g on U and h = g (also on U), price(g ⊔ h) = price(g), which differs from 2·price(g) when price(g) > 0; the additivity of (b) asks h on Uᶜ. For g = ⊥, which is on U and on Uᶜ, both sides are 0.
- *A shift is invisible.* shift(g, d) changes only offsets, and tests do not read offsets (4.9(b)), so sol(l, shift(g, d)) = sol(l, g) for every l and the prices agree, for every moderate d of either sign.

Status: T1. Locator: OAI26lib, ER/PlateBuild/Separate.lean (price_tri, scope_separate); ER/PlateBuild/Pull.lean (RowsMap, Spread); ER/PlateBuild/Pad.lean (pad, spread_peel, price_post); proved in the collection's Lean development.

### 4.12 The prices of a plate form a motor

The *charge of p* is charge(g) = price(g) for admissible g, and 0 otherwise. *Free tests:* if g is admissible, r a valid sensor of port(A), d moderate, x good, and, for every line l, every element a of sol(l, g) has scan(l, x)a ∈ body(A, r), then charge(g ⊔ {⟨r, d, x⟩}) ≤ charge(g). The budget B(p) with the price charge and the layout of 4.8(d) is a motor H(p) of sig(D) at D (GlobalAndLocalRegistersPartII §2.4(c)):
- (1) charge(⊥) = 0;
- (2) g′ ⊆ h with h admissible gives charge(g′) ≤ charge(h);
- (3) null, (4) difference, (5) earlier and (11) wiring hold by free tests;
- (6) close: charge({⟨r, 0, x⟩}) ≤ charge({⟨r, d, x⟩}) for every moderate d, the two solution cuts being equal;
- (7) triangle and (8) separation hold by 4.11(b);
- (9) move, with move(g, f, d) = shift(post(f, d) ▷ g, d), holds by 4.11(c);
- (10) shear holds by 4.11(c), for all sockets f, i and moderate d, apart or not, of either sign;
- the price is legal on admissible guards (4.10(c)).

Route (T1). Free tests: sol(l, g ⊔ {c}) = sol(l, g) ⊓ test(l, c) = sol(l, g) for every l, and 4.10(c). (3): scan(l, 0)a = 0 lies in every cut. (4): scan(l, x − y)a = scan(l, x)a − scan(l, y)a, a difference of elements of the body, both claims lying in g (4.9(b)). (5): the test is independent of the offset. (11): the body of the eye is ⊥, and scan(l, route(f)w)a = run(f)(scan(l, w)a) = 0. The offsets used, 0 and a tiny d, are moderate (HyperfiniteLengthCategoriesPartII §1.2(d)).

*Needs:* 4.8, 4.9, 4.10 and 4.11; HyperfiniteLengthCategoriesPartII 1.2; GlobalAndLocalRegistersPartII 2.4.

**Checks.**

- *Law (6) holds for every moderate offset.* GlobalAndLocalRegistersPartII §2.4(a) asks (6) for tiny d only; here both guards have the solution cut scan(l, x)⁻¹body(A, r) at every line, so the inequality is an equality for every moderate d, of either sign.
- *A free claim.* For admissible g and a claim ⟨eye A, 0, x⟩ with scan(l, x) = 0 on sol(l, g) for every l, the free-test rule gives charge(g ⊔ {⟨eye A, 0, x⟩}) ≤ charge(g), and 4.10(d) computes the difference as ℓ(scope(g, x)) = ℓ(⊥) = 0.
- *The junk charge.* A guard that is not light, hence not admissible, has charge 0, so law (2) is asked only below an admissible guard, where every subset is admissible.

Status: T1. Locator: OAI26lib, ER/PlateBuild/Currency.lean (charge, free, motor); proved in the collection's Lean development.

### Examples

Lines of a rack and their insertion matrices; tests on the eye, which are kernels of scans; the price of a single eye claim, the full length; the motor H(p) of a plate.

### Dependencies

4.8 uses 1.1, 1.2 and 3.7, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.10 and HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategoriesPartII 4.10, HyperfiniteLengthCategoriesPartII 4.11 and HyperfiniteLengthCategoriesPartII 4.12, and GlobalAndLocalRegistersPartII 1.1, GlobalAndLocalRegistersPartII 1.2, GlobalAndLocalRegistersPartII 1.3 and GlobalAndLocalRegistersPartII 2.4. 4.9 uses 1.1, 1.2, 3.7 and 4.8, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 4.15, and GlobalAndLocalRegistersPartII 1.1, GlobalAndLocalRegistersPartII 1.2 and GlobalAndLocalRegistersPartII 1.3. 4.10 uses 1.2, 3.7, 4.8 and 4.9, HyperfiniteLengthCategories 4.11, HyperfiniteLengthCategoriesPartIII 3.12 and GlobalAndLocalRegistersPartII 1.3. 4.11 uses 1.1, 1.2, 4.9 and 4.10, HyperfiniteLengthCategories 2.5 and GlobalAndLocalRegistersPartII 1.1, GlobalAndLocalRegistersPartII 1.2, GlobalAndLocalRegistersPartII 1.3 and GlobalAndLocalRegistersPartII 2.6. 4.12 uses 4.8–4.11, HyperfiniteLengthCategoriesPartII 1.2 and GlobalAndLocalRegistersPartII 2.4.

## Layer 5: The strictification as the model of the motor

This layer reads the tickets of the motor H(p) through their solution cuts, exhibits every tight cut as such a cut, and proves that the model of the motor, with tight cuts sent to the zones of their tickets, is a strictification of p.

### 5.13 Tickets, their solution cuts and zones; the strictification of a plate

(a) A *ticket* E of a wire A for H(p) is a card of target port(A) (GlobalAndLocalRegistersPartII §4.10(b)): an admissible guard E.g and a good expression E.x. Its *solution cut* is sc(E) = scope(E.g, E.x), tight and legal in E (the library calls it flag). With c = charge:
- sc(into(E, f)) = sc(E) for every socket f; sc(image(E, f)) = run(f)(sc E) for every arrow f;
- c(full(E, eye A)) = c(E.g) + ℓ(sc E); dim zone(E) = ℓ(sc E);
- toll(eye A, E, F) = ℓ(sc E ⊔ sc F) − ℓ(sc F);
- zone(E) ≤ zone(F) if and only if ℓ(sc E ⊓ sc F) = ℓ(sc E); sc E ≤ sc F gives zone(E) ≤ zone(F), and equal solution cuts give equal zones; sc K = sc E ⊓ sc F gives zone(K) = zone(E) ⊓ zone(F).

(b) For a wire A and an internal injective choice of distinct stores s_i (i ∈ A), generic(A) is the expression of target port(A) whose value at the key k_i = (the tag, time 0, the store s_i) is the i-th unit vector, and 0 at other keys; it is good, and for the line self(A) : i ↦ k_i, scan(self(A), generic(A)) = id. For a valid sensor r of port(A), the ticket assign(r) = ({⟨r, 0, generic A⟩}, generic A) has the solution cut body(A, r). *Exhibition:* every tight cut is sc(E) for a ticket E, and every legal probe family of tight cuts is the family of solution cuts of a legal family of tickets. In particular all of (b) holds for the stores chosen internally from an enumeration of A by transfer, the choice of the collection's Lean development.

(c) *Construction.* Let K = M(H(p)), the model of the motor (GlobalAndLocalRegistersPartII §5.14), a length category at D with signature sig(D). There is a map pass from the cuts at A to the zones of K at A with pass(sc E) = zone(E) for every ticket E of A and pass(U) = zone(assign(eye A)) for every cut U that is not tight; it is well defined by (a) and (b), and (K, pass) is a strictification of p. So the strictification theorem (3.7(c)) holds, by the term p ↦ (K, pass) of the collection's Lean development, with no hypothesis beyond the data (D ≤ G, C, X, p) (Conventions, Statuses).

Route (T1).
- (a) into(E, f) = (plug(f) ▷ E.g, plug(f)E.x) with plug(f) = post(f, 0) (4.11(c)); image: 4.10(d); full and dim: 4.10(d) at ⟨eye A, 0, E.x⟩, with dim zone(E) = c(full(E, eye A)) − c(E.g) (GlobalAndLocalRegistersPartII §§4.12(b) and 5.14). Toll: toll(eye A, E, F) = cross(eye A, E′, F′) − c(E.g) − c(full(F, eye A)) with E′ = into(E, L) and F′ = into(F, R) (GlobalAndLocalRegistersPartII §4.10(c)); F′ is on range R and E′ on range L ⊆ (range R)ᶜ (GlobalAndLocalRegistersPartII §§2.5(b) and 4.10(b)), so the cross, the price of F′.g ⊔ E′.g ⊔ {⟨eye A, 0, F′.x − E′.x⟩}, is c(F.g) + c(E.g) + ℓ(sc F ⊔ sc E) by 4.10(d) and 4.11(b), prices being invariant under plug (GlobalAndLocalRegistersPartII §2.5(c)). Zones: zone(E) ≤ zone(F) if and only if the toll is 0 (GlobalAndLocalRegistersPartII §5.14, Rules), and ℓ(sc E ⊔ sc F) − ℓ(sc F) = ℓ(sc E) − ℓ(sc E ⊓ sc F) by modularity. Meets: every zone is zone(B) for a ticket B (GlobalAndLocalRegistersPartII §5.14, Rules); if ℓ(sc B ⊓ sc E) = ℓ(sc B) = ℓ(sc B ⊓ sc F), 4.10(a) at (sc E, sc B ⊓ sc F, sc B) gives ℓ(sc E ⊓ sc B ⊓ sc F) ≥ ℓ(sc E ⊓ sc B) = ℓ(sc B), and ≤ holds by monotonicity.
- (b) Entries 0 and 1, keys of time 0 (both moderate) and a light support (A is D-small, HyperfiniteLengthCategoriesPartII §4.12(a)): good; scan(self(A), generic A) is the identity matrix entrywise, the k_i being distinct. sc(assign r) ≤ body(A, r) as the image under scan(generic A) of scan(generic A)⁻¹body(A, r) (4.10(c)), and ≥ by the reach at self(A) (4.10(c)), where the scan is the identity. Exhibition: encoding (4.8(b)) and assign. The internal choice of distinct stores is a transfer (HyperfiniteLengthCategories §2.5).
- (c) A choice of a ticket for each tight cut, possible by (b), defines pass; (a) makes the zone independent of the choice. Over a probe (HyperfiniteLengthCategories §3.8(b)), a legal family of tight cuts has a legal exhibiting family of tickets, so its pass is a legal family of zones (GlobalAndLocalRegistersPartII §4.12(c)); dim by (a); meets: U ⊓ V is tight and exhibited, then (a); images: sc(image(E, f)) = run(f)(sc E) and f(zone E) = zone(image(E, f)) (GlobalAndLocalRegistersPartII §§4.13(a) and 5.14, Rules); onto: a legal family of zones over a probe is (zone(E_t)) for a legal family of tickets (GlobalAndLocalRegistersPartII §5.14, Rules), and U_t = sc(E_t) is a legal family of tight cuts with pass(U_t) = zone(E_t).

*Needs:* 3.7, 4.8, 4.9, 4.10, 4.11 and 4.12; HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 4.12; GlobalAndLocalRegistersPartII 2.5, GlobalAndLocalRegistersPartII 4.10, GlobalAndLocalRegistersPartII 4.12, GlobalAndLocalRegistersPartII 4.13 and GlobalAndLocalRegistersPartII 5.14.

**Checks.**

- *The eye ticket.* assign(eye A) has solution cut body(A, eye A) = ⊥, so dim zone(assign(eye A)) = ℓ(⊥) = 0 and its zone is ⊥ (HyperfiniteLengthCategoriesPartIII §2.7(b), used by this Check only); off the tight cuts, pass takes the value ⊥.
- *The generic ticket.* For a valid sensor r with body(A, r) = ⊤, which exists by encoding (4.8(b)), sc(assign r) = ⊤ = X^A, and dim zone(assign r) = ℓ(X^A); the price of its full guard is c(E.g) + ℓ(X^A), in accordance with the first Check of 4.10.
- *The toll measures the leakage of solution cuts.* For tickets E, F with sc E ≤ sc F, toll(eye A, E, F) = ℓ(sc F) − ℓ(sc F) = 0 and zone(E) ≤ zone(F); for sc E = X^A and sc F = ⊥, toll(eye A, E, F) = ℓ(X^A), positive exactly when ℓ(X^A) > 0, in which case zone(E) ≰ zone(F).
- *The order of the stores is a parameter.* Two internal injective choices of stores give two expressions generic(A) whose tickets assign(r) have the same solution cut body(A, r), hence the same zone; nothing in (c) depends on the choice.

Manuscript (a comparison): as 3.7.

Status: T1. Locator: OAI26lib, ER/PlateBuild/Distance.lean (Pass, flag, flag_image, dim_zone, toll, zone_le, zone_inf); ER/PlateBuild/Generic.lean (address, generic, scan_generic); ER/PlateBuild/Done.lean (assign, flag_assign, exhibit_family, exportZone, strict, build); proved in the collection's Lean development, with the stores chosen internally from an enumeration and pass chosen by exportZone, both instances of the choices above.

### Examples

The tickets assign(r) of valid sensors, whose solution cuts are the bodies of the sensors; the zone ⊥ of the eye ticket; the strictification (M(H(p)), pass) of every plate.

### Dependencies

5.13 uses 3.7 and 4.8–4.12, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategoriesPartII 4.12, and GlobalAndLocalRegistersPartII 2.5, GlobalAndLocalRegistersPartII 4.10, GlobalAndLocalRegistersPartII 4.12, GlobalAndLocalRegistersPartII 4.13 and GlobalAndLocalRegistersPartII 5.14.

## Downstream consumers

- **VerticalFluxReductionPartII** (requests, the flux theorem, quotes, the symmetric optimum and bands) uses 1.1 with 1.1(c)–(d), 2.3, 2.4 with 2.4(a)–(c), 2.5(a), 2.6(a)–(b), 3.7(c) and 5.13.
- **VerticalFluxReductionPartIII** (tight strata, the compiled action, delivery and mixing, and the vertical flux reduction) uses 1.1 and 1.2 with 1.1(c)–(d), 1.2(a) and 1.2(c), 2.5 with 2.5(a)–(d), 3.7 with 3.7(a)–(c), and 5.13; its reduction, the section the family cites as §18 of VerticalFluxReductionPartIII, takes the strictification theorem 3.7(c) as one of its two inputs, the extraction theorem of ExtractionOfGaussianFlags §2.8 being the other, builds plates, and derives the flux theorem, the section the family cites as §3(b) of VerticalFluxReductionPartII.
- **RestrictionToSynchronizedIntervalsPartIII** uses Z_G, scalar(X, a) and constancy (1.1, 1.1(b)) and spellings (2.3); **RestrictionToSynchronizedIntervalsPartVII** uses spellings (2.3); **RestrictionToSynchronizedIntervalsPartVIII** uses spellings (2.3) and the strictification of 5.13.
- Through them, the end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, whose formal proofs apply the vertical flux reduction.

## Scope and ownership

This roadmap owns the sections 0.14–5.13 above: the meet-preserving form of the strictification criterion (0.14); the action of moderate hyperintegers and of integer matrices on objects and powers and the signature of integer matrices with its realisation (Layer 1); spellings, the rank distance of cuts with the splice formula and tails along an internal order, the operations on sectors with envelopes, subquotient presentations for every pair of maps and stacked sectors, and the inequalities of weights, residue representatives and restricted graphs (Layer 2); plates, strictifications and the strictification theorem with what a strictification identifies (Layer 3); and the market and motor of a plate with its model as the strictification (Layers 4 and 5).

0.15, the calculus of length functions on a strict calculus, is stated here and belongs in Layer 4 of DimensionModulesAndDefinableSubspaces, as a section after its §4.6: that roadmap states the axioms (P0)–(P6) for its value and their consequences, of which 0.15 is the version for a second function with only monotonicity and the split.

It leaves to other roadmaps, by section:
- the universe, transfer, testable types, probes and legality: HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.12;
- scales, moderate and tiny elements, residue fields, small types, hyperfinite and residue sums and telescoping: HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7 and 4.10–4.13;
- signatures, length categories, zones, objects, cuts, maps, products, sums, weights and telescoping of maps: HyperfiniteLengthCategoriesPartIII §§0.21, 1.2, 2.4–2.8, 3.9–3.14, 4.15–4.17 and 5.18;
- sectors, obj, up, down and through, and up and down for the presentation of a sector: HyperfiniteLengthCategoriesPartVI §4.14;
- powers, matrices of maps, disjoint unions of index types and isomorphisms of powers, and the quotient map of a sector: ExtractionOfGaussianFlags §§1.1 and 2.4;
- alphabets, the internal syntax, budgets, markets, layouts, motors, channels, stable operations, cards, tolls, zones of tickets and the model of a motor: GlobalAndLocalRegistersPartII §§1.1–1.3, 2.4–2.6, 4.10, 4.12, 4.13 and 5.14;
- the rank pseudometric of an isotone valuation: ContinuousRankLatticesAndFiltrationsPartIII §2.2.

It does not treat the flux theorem, the prediction of heights, the regime or requests, which VerticalFluxReductionPartII states (the sections the family cites as its §3(b), §8, §1(a), §2 and §3(a)), nor the vertical flux reduction, which VerticalFluxReductionPartIII states and proves (the section the family cites as its §18), nor the extraction theorem for Gaussian flags, which ExtractionOfGaussianFlags §2.8 states and the section the family cites as §17 of ExtractionOfGaussianFlagsPartVI proves. Strict submodule calculi and their completion are DimensionModulesAndDefinableSubspaces's and DimensionModulesAndDefinableSubspacesPartII's, compared in 3.7; the quotient of a lattice by an isotone valuation is ContinuousRankLatticesAndFiltrationsPartIII §3.3's, compared in 3.7(d).

## Exact supplier contracts

### From Mathlib

- `Lattice`, `LinearOrder`, `AddCommGroup`, `IsOrderedAddMonoid` (a linearly ordered abelian group), `InfHom` (maps keeping binary meets), `LatticeHom` (maps keeping binary joins and meets), `StrictMono`, `Setoid.ker` (the kernel of a function, the equivalence relation of equal values) and `LatticeCon.ker` (the kernel of a lattice homomorphism as a lattice congruence; Mathlib has no lattice structure on the quotient by a lattice congruence, and 0.14(e) constructs the one it uses), for 0.14.
- `max_zero_sub_max_neg_zero_eq_self` (max(a, 0) − max(−a, 0) = a in a linearly ordered additive group), transferred in 1.1(a).
- `WellOrderingRel` (a well-order on every type), whose transfer is an instance of the order of 2.4(c).
- `Finite.exists_max` (a function on a finite nonempty type attains its maximum), transferred in 4.8(b).
- Compared only: `CategoryTheory.Preadditive.zsmul_comp`, `CategoryTheory.Preadditive.comp_zsmul`, `CategoryTheory.Mat_.lift`, `CategoryTheory.Mat.equivalenceSingleObj` (1.1); `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker` (2.4); `Submodule.comap_map_eq`, `Submodule.comap_map_eq_of_injective`, `Submodule.map_comap_eq_of_surjective`, `Submodule.map_inf`, `Submodule.map_sup`, `Submodule.comap_inf`, `Submodule.comapMkQRelIso` (2.5).

### From Tau Ceti

Nothing.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.5: transfer and the quotation ★, for the finite identities of 1.1, 1.2, 4.8, 4.9 and 4.11, the transfer of `WellOrderingRel` in 2.4(c) and the choice of stores in 5.13(b).
- §§3.6 and 3.7: internal types, maps, predicates, dependent sums and [n], and the hyper arithmetic of ℕˢ, ℤˢ and ℝˢ.
- §3.8: testable types and probes, internally finite; the one-point probe.
- §§4.9–4.12: laws, plots and legality, legal families on internal types being internal (§4.10(c)), the closure rules, packing and legal selection.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.2: scales and their order, moderate and tiny elements, the moderate elements forming a ring in which the tiny ones are an ideal.
- §§2.6 and 2.7: the residue field R_G with val and res, legal residue families and small types (§2.7(d)).
- §§4.10–4.12: hyperfinite sums, moderateness of hyperfinite sums of moderate values over small types (§4.11(b)), small types and light sets (§4.12(a)).
- §4.13: telescoping along an internal strict total order (§4.13(a)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §0.21: the relative-rank laws read in a linearly ordered abelian group.
- §1.2: knobs, coherence and signatures at a scale.
- §§2.4–2.8: length categories at a scale with (Z) and (L), pins, zones and their lattice with where, detection, rank–nullity and modularity, leakage.
- §§3.9–3.14: objects, cuts and dim, descending arrows and binary products, relations, maps with images, preimages and kernels and their identities (§3.12(b)–(d)), injective, surjective and bijective maps, isomorphisms and the endomorphism ring (§3.13), subobjects as objects, quotients and the contraction of leakage (§3.14).
- §§4.15–4.17: products, meets and blocks, the codiagonal, hyperfinite sums of maps and joins, weights.
- §5.18: telescoping of maps over internal predicates (§5.18(c)) and reindexing of sums (§5.18(d)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

- §4.14: sectors with obj, up, down and through, ordered componentwise; up and down for the presentation of a sector, and dim obj(through(a, b)) = D(b.lo, a.hi) (§4.14(a)).

### From TauCetiRoadmap.ExtractionOfGaussianFlags

- §1.1: powers X^I, U^I and f^I (a), matrices of maps with their composition (b), disjoint unions I ⊔ J with left, right and fork (c), and the isomorphisms X^(I⊔J) ≅ X^I × X^J and (X × Y)^I ≅ X^I × Y^I (d).
- §2.4(a): the quotient map from the object s.hi onto obj(s), surjective and legal in s.

### From TauCetiRoadmap.GlobalAndLocalRegistersPartII

- §§1.1–1.3: alphabets, sockets, keys, expressions, claims, guards and the operations post, peek, cut, ▷, shift and move (§1.1); the internal syntax, regions, "on U", supports and splices (§1.2); budgets, good expressions, safe claims and admissible guards (§1.3).
- §2.4: markets with the laws (1)–(10), layouts and motors with (11); §2.5(b)–(c): channels, the apart sockets L and R, and invariance of prices under plug; §2.6(d): stable operations.
- §4.10(b)–(c): cards, into, full, cross and toll; §4.12(b)–(c): dim of a ticket and zones, with the legal families of zones; §4.13(a): images of tickets.
- §5.14: the model M(H) of a motor, a length category at the scale with the signature of the layout, with its Rules.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- §2.2(a), (b) and (e): the formulas of the rank distance of an isotone valuation, that it is a pseudometric, and the sorting inequality of exponent 1; read in R_G through HyperfiniteLengthCategoriesPartIII §0.21.

### From TauCetiRoadmap.DimensionModulesAndDefinableSubspaces

- §§1.1, 2.1 and 2.4: submodule calculi with (P0)–(P6), strict calculi and the representation by points; §§3.1, 3.2 and 3.4: the lattice of subspaces, products and direct sums, least subspaces, images and kernels; all for 0.15.

## References

- [Loc10] A. Lochmann, *Irreducible elements in metric lattices*, arXiv 1005.5155v1 (2010): Definition 3 (p. 3), valuations, isotone and positive valuations on a lattice.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0 (2026); files under lean/OAI/NumberTheory/EllipticRank, folders HX and PlateBuild, cited by file and declaration name. Machine-written, not refereed.
- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition: Definition 7.15 and Lemma 7.16 (p. 137), Definition 12.7 (p. 334) and the paragraph on the quotient by objects of flux zero (p. 335). Machine-written, not refereed; compared only.
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition: Definition 3.66 (p. 91). Machine-written, not refereed; compared only.
