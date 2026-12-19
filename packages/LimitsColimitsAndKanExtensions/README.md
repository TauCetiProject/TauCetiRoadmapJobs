# Roadmap: limits, colimits and Kan extensions in ∞-categories

**Summary.** This roadmap develops limits, colimits and Kan extensions for ∞-categories, modelled as quasicategories,
together with their computation in the ∞-category of spaces `𝒮` and the ∞-category of ∞-categories `QC`, and the
functorial form of the classification of cocartesian fibrations. A diagram is a map of simplicial sets `u : K → C`
into an ∞-category, a cone over it is a map `K◁ = Δ[0] ⋆ K → C` extending it, and a limit is a cone that is a final
object of the slice `C_{/u}`; equivalently, a natural transformation from a constant diagram induces homotopy
equivalences of morphism spaces. Colimits are limits in the opposite ∞-category. A functor `F : C → D` is a left Kan
extension of `F₀ : K → D` along `δ : K → C` when each value `F(X)` is a colimit of `F₀` restricted to `K ×_C C_{/X}`.

The headline theorems are these.

- If a functor of ∞-categories has a right adjoint, it preserves every colimit that exists and its right adjoint
  preserves every limit. A map `F : C → D` of simplicial sets with `D` an ∞-category is final exactly when every fiber
  product `C ×_D D_{X/}` is weakly contractible (Theorem A), and a map into an ∞-category is final exactly when
  restriction along it carries colimit diagrams to colimit diagrams, which may be tested on diagrams of spaces.
- If an ∞-category `D` admits colimits of all diagrams indexed by the simplicial sets `K ×_C C_{/X}`, restriction
  along `δ : K → C` from `Fun(C, D)` to `Fun(K, D)` has a left adjoint carrying each diagram to its left Kan extension;
  for a full subcategory, the functors left Kan extended from it form a trivial Kan fibration over the diagrams
  whose pointwise colimits exist.
- `𝒮` and `QC` admit all small limits and colimits. For a diagram classified by a left fibration `E → C`, its limit
  in `𝒮` is the Kan complex of sections and its colimit is a Kan replacement of `E`; for a diagram classified by a
  cocartesian fibration `E → C`, its limit in `QC` is the ∞-category of cocartesian sections and its colimit is the
  localization of `E` at its cocartesian edges. Every small colimit in `𝒮` is strongly universal: it satisfies descent.
- For a small ∞-category `A`, functors from `A` to the ∞-category `𝒬` that carries the universal cocartesian fibration
  form an ∞-category equivalent to the ∞-category of small cocartesian fibrations over `A`, compatibly with base
  change up to isomorphism.

The roadmap is the fifth Part of the InfinityCategoryTheory family. Part InfinityCategoryFoundations supplies slices,
morphism spaces, oriented fiber products, final objects and the final and initial maps of the covariant model
structures; Part CartesianFibrations supplies cocartesian fibrations, transport and homotopy colimits; Part
Straightening supplies `QC`, `𝒮`, transport representations and the universal cocartesian fibration `𝒬`;
AdjointFunctorsAndLocalizations supplies adjunctions and localizations. Tau Ceti's limit cones, final maps and
pointwise Kan extension cones are the library forms with which Kerodon's definitions are compared here. The guide to
the layers follows.

## How to read the build

Layers 1 and 2 define limits through morphism spaces, prove that they are the library's limit cones, and treat
existence, limit functors, powers and copowers, preservation, detection and creation, adjoints and reflective
subcategories. Layer 3 develops relative limits over a functor and colimits relative to a fibration; Layer 4 computes
colimits in functor ∞-categories, oriented and homotopy fiber products, towers and ∞-categories of sections. Layer 5
is cofinality and Theorem A. Layers 6 and 7 develop Kan extensions: definitions, Kan extensions along full
subcategories, relative to a functor and along cocartesian fibrations, pointwise existence, the universal property,
the Kan extension adjunction, transitivity and Kan extensions in relative exponentials. Layers 8 and 9 compute limits
and colimits in `𝒮` and `QC`. Layer 10 compares them with homotopy limits and colimits of strict diagrams and with
model-categorical homotopy limits for the Kan–Quillen and Joyal structures. Layer 11 treats products, pullbacks,
equalizers, towers and completeness; Layer 12 universality of colimits and descent, in full for `𝒮`; Layer 13 the
functorial form of straightening. Every label is one definition, construction or theorem, or a small group of them,
with its locator, its route and its *Needs:* line; each layer ends with Examples and Dependencies. The headline
theorems are §1.1.2, §2.2.1, §4.1.1, §5.2.2, §5.3.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1, §10.1.2,
§10.1.4, §10.2.1, §10.2.2, §11.2.1, §12.4.3, §13.1.3 and §13.4.1; `Suggested.lean` states those that the pinned
libraries can express, in the limit or right Kan extension form where those are the forms of the library's carriers,
and names the others with what the pinned libraries lack.

## Conventions

- **Terminology** is Kerodon's. An ∞-category is a simplicial set satisfying `SSet.Quasicategory`; a functor is a map
  of simplicial sets; `Fun(K, C)` is Mathlib's internal hom `(ihom K).obj C`; a natural transformation is an edge of
  `Fun(K, C)` and an isomorphism of an ∞-category is an edge satisfying `SSet.Edge.IsEquivalence`. `X` also denotes
  the constant diagram at an object `X`. Adjunctions are those of AdjointFunctorsAndLocalizations §2.1.2, which are
  the adjunctions of Mathlib's homotopy 2-category `SSet.QCat.bicategory` (AdjointFunctorsAndLocalizations §2.2.1).
- **Cones and limits.** `K◁ = Δ[0] ⋆ K` and `K▷ = K ⋆ Δ[0]`, with cone point the vertex of `Δ[0]`; a map `K◁ → C`
  extending `u : K → C` is a vertex of Tau Ceti's slice `SSet.slice u` (`SSet.slice.homEquiv`), and Kerodon's limit
  diagrams are Tau Ceti's limit cones `SSet.slice.IsLimit` (§1.1.2); colimit diagrams are `SSet.coslice.IsColimit`.
  Witness: in `Δ[1]` the vertex `1` is a limit of the empty diagram and `0` is not (`Hom_{Δ[1]}(1, 0)` is empty).
  Every statement about limits has a colimit form obtained by passing to opposites
  (`SSet.coslice.isColimit_iff_isLimit_op`), and each label states the form it needs.
- **Morphism spaces.** `Hom_C(X, Y)` is the morphism space of Part InfinityCategoryFoundations §10.1 (Tau Ceti
  `SSet.mappingSpace`), a Kan complex for an ∞-category, taken up to homotopy equivalence; composition with a homotopy
  class is the composition law of Part InfinityCategoryFoundations §10.4, a morphism of the homotopy category `hKan`.
- **Final and initial maps.** Final and initial maps are those of Part InfinityCategoryFoundations §9.3.1. Kerodon's
  right cofinal maps are the final maps and his left cofinal maps the initial maps (§5.1.1); HTT calls final maps
  cofinal, and Cisinski calls initial maps cofinal. Initial maps preserve and detect limits, final maps colimits
  (§5.2.2). Witness: `{1} → Δ[1]` is final and not initial, `{0} → Δ[1]` is initial and not final. Tau Ceti's
  `SSet.IsFinal` is the condition of Theorem A, equivalent to finality over an ∞-category (§5.3.1).
- **Kan extensions.** For `δ : K → C` and an object `X`, `K_{/X} = K ×_C C_{/X}` and `K_{X/} = K ×_C C_{X/}`; Tau
  Ceti's `SSet.comma δ X` is `K_{X/}`. A left Kan extension is given by `β : F₀ → F ∘ δ`, its values being colimits over
  `K_{/X}`; a right Kan extension by `α : F ∘ δ → F₀`, with limits over `K_{X/}`. Witness: for `δ : {0} → Δ[1]`, the
  left Kan extension of an object `Y` has value `Y` at `1`, and its right Kan extension, when it exists, takes a final value at `1`.
- **Spaces and ∞-categories.** `𝒮 = N^hc(Kan)` is the ∞-category of spaces (Part InfinityCategoryFoundations §1.1) and
  `QC = N^hc(QCat)` the ∞-category of small ∞-categories (Part Straightening §3.1.1), both in `SSet.{u+1}`; `𝒬` is the
  base of the universal cocartesian fibration (Part Straightening Layer 6), equivalent to `QC` (Part Straightening
  §6.9.3). Tau Ceti's `SSet.spaces` and `SSet.catInfty` are isomorphic to `𝒮` and `QC` by isomorphisms acting by
  `X ↦ Xᵒᵖ` on vertices (Part Straightening §3.0.1), so existence statements transfer to them while statements that
  name a fiber carry the opposite. `∫_C F` is the ∞-category of elements and a covariant transport representation is
  that of Part Straightening §4.1–§4.3.
- **Sizes.** Simplicial sets are `SSet.{u}`; "small" means `u`-small and "admits small limits" is Tau Ceti's
  `SSet.HasLimitsOfSize.{u}` (§1.2.1); `κ` denotes an uncountable cardinal and `𝒮_{<κ}`, `QC_{<κ}` the full
  subcategories of essentially `κ`-small objects (Part Straightening §3.1.6).
- **Locators and labels.** Kerodon is cited by the numbering of the PDF of 25 June 2026 with the stable tag, as in
  `(Kerodon, Prop. 7.1.3.1, tag 02W7)`; HTT by number and printed page; Cisinski and Nguyen's *The universal
  coCartesian fibration* by the numbering of its arXiv version. A statement here is labelled `L.S.K` (layer, section,
  position) and cited as `§L.S.K`; the other Parts of the family are cited by section, as `Part CartesianFibrations
  §3.2.11`. A statement marked "no locator" or "proved here from its *Needs:* items" has no numbered counterpart in
  the sources and is proved from the items its *Needs:* line lists.

## Layer 1: Limits and colimits in an ∞-category

Tau Ceti already defines limits and colimits as terminal vertices of slices and initial vertices of coslices
(`SSet.slice.IsLimit`, `SSet.coslice.IsColimit`, Limit/Basic.lean), with the uniqueness of limit cones
(`SSet.slice.IsLimit.isEquivalence`), duality (`SSet.coslice.isColimit_iff_isLimit_op`), the empty diagram
(`SSet.slice.isLimit_iff_isTerminalVertex_π`), limits in nerves of categories and posets
(`SSet.slice.isLimit_iff_nonempty_isTerminal`, `SSet.coslice.isColimit_iff_isLUB`) and the mapping-space criterion
(`SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`, HTT, Lemma 4.2.4.3, p. 257). This layer states
Kerodon's definition through morphism spaces, proves that it agrees with the library's (§1.1.2), and develops the
basic theory: invariance, existence and limit functors, powers and copowers. Throughout, `C` is an ∞-category, `K` a
simplicial set and `u : K → C` a diagram; `K◁ = Δ[0] ⋆ K` and `K▷ = K ⋆ Δ[0]`, and a map `ū : K◁ → C` extending `u`
is a vertex of `SSet.slice u` under `SSet.slice.homEquiv`.

### 1.1 Limit diagrams and the morphism-space definition

**1.1.1.** Define natural transformations exhibiting limits and colimits (Kerodon, Def. 7.1.1.1, tag 02VZ;
Def. 7.1.1.11, tag 02JB; Rem. 7.1.1.2, tag 02W0). A natural transformation `α : Y → u` from the constant diagram at
an object `Y` exhibits `Y` as a limit of `u` if, for every object `X` of `C`, the composite of the diagonal map
`Hom_C(X, Y) → Hom_{Fun(K, C)}(X, Y)` with postcomposition by `[α]` (Part InfinityCategoryFoundations §10.4.8, tag
01TP) is an isomorphism `Hom_C(X, Y) → Hom_{Fun(K, C)}(X, u)` of the homotopy category `hKan`; dually `β : u → Y`
exhibits `Y` as a colimit of `u` if precomposition with `[β]` gives isomorphisms
`Hom_C(Y, Z) → Hom_{Fun(K, C)}(u, Z)` for every object `Z`. An object `Y` is a limit (colimit) of `u` if some
natural transformation exhibits it as one. In `Suggested.lean` the limit condition is `ExhibitsLimit`, with the
diagonal `C → Fun(K, C)` written `constDiagram`, Tau Ceti's two-sided morphism spaces `SSet.mappingSpace` and their
functoriality `SSet.mappingSpace.map`, and Tau Ceti's composition `SSet.mappingSpace.comp`, a representative of the
composition law unique up to homotopy; an isomorphism of `hKan` between these Kan complexes is a weak homotopy
equivalence. API:
- the condition depends only on the homotopy class `[α]` (Kerodon, Rem. 7.1.1.7, tag 02W1);
- duality: `α` exhibits `Y` as a limit of `u` if and only if `αᵒᵖ` exhibits `Y` as a colimit of
  `uᵒᵖ : Kᵒᵖ → Cᵒᵖ`, read in `Fun(Kᵒᵖ, Cᵒᵖ) ≅ Fun(K, C)ᵒᵖ` (Kerodon, Rem. 7.1.1.3, tag 02JC);
- invariance: if `β : u → u′` is an isomorphism of `Fun(K, C)` and `α′` is a composite of `α : Y → u` with `β`,
  then `α` exhibits `Y` as a limit of `u` if and only if `α′` exhibits `Y` as a limit of `u′`; if `f : X → Y` is a
  morphism and `α` is a composite of the constant transformation `f` with `β : Y → u`, any two of "`α` exhibits a
  limit", "`β` exhibits a limit", "`f` is an isomorphism" imply the third (Kerodon, Rem. 7.1.1.8, tag 02W2;
  Rem. 7.1.1.9, tag 02W3);
- if `F : C → D` is fully faithful (Part InfinityCategoryFoundations §12.1) and `F(α)` exhibits `F(Y)` as a limit of
  `F ∘ u`, then `α` exhibits `Y` as a limit of `u`; the converse holds when `F` is an equivalence (Kerodon,
  Rem. 7.1.1.10, tag 02W4).

*Needs:* Part InfinityCategoryFoundations §7.2, §7.3, §10.1, §10.4.6, §10.4.8, §12.1; Mathlib `SSet.Quasicategory`,
`CategoryTheory.ihom`, `CategoryTheory.MonoidalClosed.curry`; Tau Ceti `SSet.mappingSpace`,
`SSet.mappingSpace.map`, `SSet.mappingSpace.comp`, `SSet.ihomObj₀Equiv`.

**Checks.**
- For a category `𝒞` and a diagram `u : K → N(𝒞)`, identified with a functor `U : hK → 𝒞`, a natural transformation
  `Y → u` exhibits `Y` as a limit of `u` exactly when the corresponding cone `Y → U` is a limit cone in Mathlib's
  sense (`CategoryTheory.Limits.IsLimit`) (Kerodon, Def. 7.1.0.1, tag 02H2; Ex. 7.1.1.4, tag 02JD); for the poset `{a < b, a < c}` and the
  discrete diagram `{b, c}` the limit is `a`, while in `{a < b, a < c, a′ < b, a′ < c}` with `a`, `a′` incomparable the
  diagram `{b, c}` has no limit.
- A morphism `f : X → Y` exhibits `X` as a limit of the one-point diagram `{Y} → C` if and only if `f` is an
  isomorphism (Kerodon, Ex. 7.1.1.5, tag 02JR): in `Δ[1]` the edge `0 → 1` does not exhibit `0` as a limit of `{1}`,
  since `Hom_{Δ[1]}(1, 0)` is empty while `Hom_{Δ[1]}(1, 1)` is a point.
- An object is final if and only if it is a limit of the empty diagram, and initial if and only if it is a colimit of
  the empty diagram (Kerodon, Ex. 7.1.1.6, tag 038Z): for `K = ∅` the target `Hom_{Fun(∅, C)}(X, u)` is a point.

**1.1.2.** Prove that Kerodon's limits are the library's limit cones (Kerodon, Prop. 7.1.3.1, tag 02W7;
Cor. 7.1.3.2, tag 02W8; Cor. 7.1.3.3, tag 02W9; Def. 7.1.3.4, tag 02JM; Var. 7.1.3.5, tag 02JN; Rem. 7.1.3.6, tag
02WA; Rem. 7.1.3.7, tag 02JP; HTT, Def. 1.2.13.4, p. 47). Let `C` be an ∞-category and `u : K → C` a diagram.
(a) A natural transformation `α : Y → u` exhibits `Y` as a limit of `u` if and only if `α` is a final object of the
oriented fiber product `C ×⃗_{Fun(K, C)} {u}`. (b) A map `ū : K◁ → C` extending `u`, regarded as a vertex `c` of
`SSet.slice u`, satisfies `SSet.slice.IsLimit u c` (Kerodon's limit diagram) if and only if the natural transformation
`Δ[1] × K → K◁ → C` obtained from `ū` by the collapse map exhibits `ū(cone point)` as a limit of `u`. (c) An object
`Y` is a limit of `u` if and only if some vertex of `C_{/u}` lying over `Y` is a final object of `C_{/u}`, if and
only if some vertex of `C ×⃗_{Fun(K, C)} {u}` lying over `Y` is final there; so `u` has a limit if and only if
`C_{/u}` has a final object. Dually for colimits, `SSet.coslice.IsColimit` and initial objects. This is a headline
theorem; `Suggested.lean` states its form (c) for limits as `exists_exhibitsLimit_iff_exists_isLimit`, the pinned
libraries having neither the oriented fiber product nor the collapse map that (a) and (b) use. The route: the fiber of `C ×⃗_{Fun(K, C)} {u} → C` over `X` is `Hom_{Fun(K, C)}(X, u)`
(Part InfinityCategoryFoundations §10.3.1), so condition (∗) of §1.1.1 is the morphism-space characterization of a
final object (Part InfinityCategoryFoundations §11.3.1); the slice diagonal `C_{/u} → C ×⃗_{Fun(K, C)} {u}` is an
equivalence of ∞-categories (Part InfinityCategoryFoundations §10.3.9) and equivalences preserve and reflect final
objects (Part InfinityCategoryFoundations §11.3.6); a final object of `C_{/u}` is a terminal vertex
(`SSet.slice.isLimit_iff`, Part InfinityCategoryFoundations §11.3.1).

*Needs:* §1.1.1; Part InfinityCategoryFoundations §10.2.1, §10.3.1, §10.3.6, §10.3.9, §11.3.1, §11.3.6; Tau Ceti
`SSet.slice`, `SSet.slice.homEquiv`, `SSet.slice.IsLimit`, `SSet.slice.isLimit_iff`, `SSet.coslice.IsColimit`,
`SSet.coslice.isColimit_iff`.

**Checks.**
- For `C = Δ[1]` and the empty diagram the unique cone with apex `1` is a limit cone and the cone with apex `0` is
  not, matching §1.1.1: `1` is final and `Hom_{Δ[1]}(1, 0)` is empty.
- The orientation of (a) is pinned by `C = Δ[1]`, `K = Δ[0]`, `u = 0`: the oriented fiber product `C ×⃗_C {0}` has
  the single object `(0, id_0)`, which is final, so `0` is a limit of the one-point diagram at `0`; the other
  orientation `{0} ×⃗_C C` has the objects `(0, id_0)` and `(1, 0 → 1)`, and its final object `(1, 0 → 1)` lies
  over `1`, which is not a limit of that diagram.

**1.1.3.** Prove uniqueness of limits (Kerodon, Prop. 7.1.1.12, tag 02JH; Notation 7.1.1.13, tag 02JJ). If `u` has a
limit `Y`, an object `X` of `C` is a limit of `u` if and only if `X` is isomorphic to `Y`; dually for colimits. The
route: §1.1.2 (c) and the uniqueness of final objects up to isomorphism (Part InfinityCategoryFoundations §11.3.9),
with `SSet.slice.IsLimit.isEquivalence` for the cones.

*Needs:* §1.1.2; Part InfinityCategoryFoundations §11.3.9; Tau Ceti `SSet.slice.IsLimit.isEquivalence`.

**1.1.4.** Prove the restriction criteria for limit diagrams (Kerodon, Prop. 7.1.3.17, tag 02JU; Rem. 7.1.3.16, tag
02JT). For `f̄ : K◁ → C` with restriction `f = f̄|K` the following are equivalent: (1) `f̄` is a limit diagram;
(2) the restriction map `C_{/f̄} → C_{/f}` is a trivial Kan fibration; (3) it is an equivalence of ∞-categories;
(4) for every object `X`, the map of fibers `{X} ×_C C_{/f̄} → {X} ×_C C_{/f}` is a homotopy equivalence of Kan
complexes. Form (4) with right morphism spaces is Tau Ceti's
`SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`. Moreover, for `g : B → C` a diagram
`A◁ → C_{/g}`, identified with `(A ⋆ B)◁ ≅ A◁ ⋆ B → C`, is a limit diagram in `C_{/g}` if and only if the latter is a
limit diagram in `C` (Kerodon, Rem. 7.1.3.16, tag 02JT). Dually for colimit diagrams and coslices. The route:
(1) ⇔ (2) because `C_{/f̄} ≅ (C_{/f})_{/f̄}` over `C_{/f}` (`SSet.slice.iteratedIso`) and a vertex is terminal
exactly when the projection from the slice over it is a trivial Kan fibration
(`SSet.isTerminalVertex_iff_rlp_monomorphisms_π`); (2) ⇔ (3) because the restriction map is a right fibration
(Part InfinityCategoryFoundations §5.6.4), hence an isofibration, and an isofibration is an equivalence exactly when
it is a trivial Kan fibration (Part InfinityCategoryFoundations §7.3); (3) ⇔ (4) is the fiberwise criterion for
right fibrations (Part CartesianFibrations §2.2.6). The statement on slices follows from the same iterated slice
isomorphism.

*Needs:* §1.1.2; Part InfinityCategoryFoundations §5.6.4, §7.3; Part CartesianFibrations §2.2.6; Tau Ceti
`SSet.slice.iteratedIso`, `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`,
`SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`,
`SSet.coslice.isColimit_iff_forall_isWeakHomotopyEquivalence_precomp`.

**1.1.5.** Prove the invariance of limit diagrams (Kerodon, Prop. 7.1.3.18, tag 0391; Cor. 7.1.3.19, tag 02K1;
Cor. 7.1.3.20, tag 02K2; Rem. 7.1.3.8, tag 02JS; Ex. 7.1.3.11, tag 069M). (a) Let `ρ : F → G` be a natural
transformation of diagrams `F, G : K◁ → C` with `ρ_x` an isomorphism for every vertex `x` of `K`; then any two of
"`F` is a limit diagram", "`G` is a limit diagram", "`ρ` is an isomorphism at the cone point" imply the third.
(b) Diagrams `K◁ → C` that are isomorphic in `Fun(K◁, C)` are limit diagrams together, and diagrams `K → C` that are
isomorphic in `Fun(K, C)` extend to limit diagrams together. (c) A map `K◁ → ∏_{i ∈ I} C_i` into a product of
∞-categories is a limit diagram if and only if each component is; hence the product admits `K`-indexed limits if
each factor does, and conversely when every factor is nonempty. Dually for colimits. The route: (a) by §1.1.1
(invariance under composites with isomorphisms) applied through §1.1.2 (b); (b) from (a); (c) morphism spaces of a
product are products of morphism spaces (Part InfinityCategoryFoundations §10.1).

*Needs:* §1.1.1, §1.1.2; Part InfinityCategoryFoundations §7.2, §10.1.

**Checks.**
- (c) needs nonemptiness for the converse: for `C₁ = ∅` the product `C₁ × C₂` is empty and admits `K`-indexed
  limits for every nonempty `K`, whatever `C₂` is.

**1.1.6.** Prove the descriptions of truncated objects and truncated morphisms by limits (Kerodon, Rem. 7.1.3.13,
tag 05EM; Rem. 7.1.3.14, tag 05EN; Prop. 7.1.3.15, tag 06TF). Let `n ≥ −2`. (a) An object `X` is `n`-truncated (Part
InfinityCategoryFoundations §11.2.1) if and only if the constant map `(∂Δ[n + 2])◁ ≅ Λ[n + 3, 0] → {X} → C` is a
limit diagram, if and only if `∂Δ[n + 2] → {id_X} ⊆ Hom_C(X, X)` exhibits `X` as a power of itself by `∂Δ[n + 2]`
(§1.3.1); `∂Δ[n + 2]` may be replaced by any simplicial set weakly homotopy equivalent to it, for instance its
subdivision. (b) For `n ≥ 0` let `□^{n+1}` be the cube `(Δ[1])^{n+1}` with initial vertex `x`, final vertex `y` and
`Q : □^{n+1} → Δ[1]` the map sending `y` to `1` and every other vertex to `0`; a morphism `f : X → Y` of `C` is
`(n − 2)`-truncated (Part InfinityCategoryFoundations §11.2.7) if and only if `f ∘ Q : □^{n+1} → C` is a limit
diagram, where `□^{n+1}` is read as the cone `{x} ⋆ (Sd(∂Δ[n]) ⋆ {y})` through the isomorphism
`□^{n+1} ≅ {x} ⋆ Sd(∂Δ[n]) ⋆ {y}` (Kerodon, Prop. 3.3.3.17, tag 00YL). The route: (a) by §1.1.2 and the filling
criterion for truncated objects (Part InfinityCategoryFoundations §11.2.3); (b) by §1.1.4 (limit diagrams in the
slice `C_{/Y}`), the description of truncated morphisms as truncated objects of `C_{/Y}` (Part
InfinityCategoryFoundations §11.2.8) and (a) with `∂Δ[n]` replaced by its subdivision.

*Needs:* §1.1.2, §1.1.4, §1.3.1 (for the power form of (a)); Part InfinityCategoryFoundations §11.2.1, §11.2.3,
§11.2.7, §11.2.8; Mathlib `SSet.boundary`, `SSet.horn`, `SSet.sd`.

**Checks.**
- For `n = −2`, (a) says `X` is final exactly when the constant map `Λ[1, 0] = Δ[0] → C` at `X` is a limit diagram
  of the empty diagram, recovering the third Check of §1.1.1; for `n = −1` and `C = 𝒮`, (a) says a Kan complex is
  `(−1)`-truncated exactly when it is empty or contractible.

### 1.2 Admitting limits, and limit functors

**1.2.1.** Define `K`-indexed limits and colimits and compare them with the library's size classes (Kerodon,
Def. 7.1.1.14, tag 02JK; Var. 7.1.1.15, tag 0390; Rem. 7.1.1.16, tag 03U1). `C` admits `K`-indexed limits if every
diagram `K → C` has a limit; it admits finite limits if it admits `K`-indexed limits for every finite simplicial set
`K` (Part InfinityCategoryFoundations §6.1), and small limits if it does for every simplicial set `K` in `SSet.{u}`;
dually for colimits. API:
- `C` admits small limits if and only if `SSet.HasLimitsOfSize.{u} C`, and small colimits if and only if
  `SSet.HasColimitsOfSize.{u} C`, by §1.1.2 and `SSet.hasLimitsOfSize_iff_forall_exists_isLimit`;
- if `K → K′` is a categorical equivalence, `C` admits `K`-indexed limits if and only if it admits `K′`-indexed
  limits (Kerodon, Rem. 7.1.1.16, tag 03U1), since restriction `Fun(K′, C) → Fun(K, C)` is an equivalence (Part
  InfinityCategoryFoundations §7.7) and the slices over `u′` and `u′|K` are equivalent (Part
  InfinityCategoryFoundations §10.3.3, §10.3.9);
- every ∞-category admits `K`-indexed limits for `K = Δ[0]` (the diagram itself, by the second Check of §1.1.1) and,
  for `K` empty, exactly when it has a final object.

*Needs:* §1.1.2; Part InfinityCategoryFoundations §6.1, §7.7, §10.3.3, §10.3.9; Tau Ceti `SSet.HasLimitsOfSize`,
`SSet.HasColimitsOfSize`, `SSet.hasLimitsOfSize_iff_forall_exists_isLimit`,
`SSet.hasColimitsOfSize_iff_forall_exists_isColimit`.

**1.2.2.** Prove that limits and colimits are adjoints of the diagonal (Kerodon, Def. 7.1.1.17, tag 05Q9;
Prop. 7.1.1.18, tag 02JL). Let `δ : C → Fun(K, C)` be precomposition with `K → Δ[0]`. A limit functor for `C` is a
right adjoint of `δ` and a colimit functor a left adjoint, in the sense of AdjointFunctorsAndLocalizations §2.1.2;
each is unique up to isomorphism. `C` admits `K`-indexed limits if and only if `δ` admits a right adjoint, and then
every right adjoint carries each diagram `u` to a limit of `u`, the counit at `u` exhibiting it; dually, `C` admits
`K`-indexed colimits if and only if `δ` admits a left adjoint, the unit at `u` exhibiting the colimit. The route:
the local existence criterion (AdjointFunctorsAndLocalizations §6.1.1) with the morphism-space characterization of
units and counits (AdjointFunctorsAndLocalizations §6.1.2), whose pointwise condition is condition (∗) of §1.1.1;
uniqueness by AdjointFunctorsAndLocalizations §2.2.2.

*Needs:* §1.1.1; AdjointFunctorsAndLocalizations §2.1.2, §2.2.2, §6.1.1, §6.1.2.

**Checks.**
- For `K = ∅`, `Fun(∅, C) = Δ[0]`, and `δ` has a right adjoint exactly when `C` has a final object, the right adjoint
  picking it out; `δ` on `C = Δ[1]` has the right adjoint `1` and the left adjoint `0`.

### 1.3 Powers and copowers

**1.3.1.** Define powers and copowers (Kerodon, Def. 7.1.2.1, tag 03EY; Warning 7.1.2.2, tag 03EZ; Rem. 7.1.2.3, tag
03F0; Rem. 7.1.2.4, tag 03F1; Notation 7.1.2.5, tag 03F2). A map `e : K → Hom_C(X, Y)` exhibits `X` as a power of `Y`
by `K` if, for every object `W`, the composition law of Part InfinityCategoryFoundations §10.4.6 induces a homotopy
equivalence `Hom_C(W, X) → Fun(K, Hom_C(W, Y))`; it exhibits `Y` as a copower of `X` by `K` if the maps
`Hom_C(Y, Z) → Fun(K, Hom_C(X, Z))` are homotopy equivalences. API:
- the conditions depend only on the homotopy class of `e`, although the composition law is defined only up to
  homotopy;
- duality: `e` exhibits `X` as a power of `Y` by `K` if and only if `eᵒᵖ` exhibits `X` as a copower of `Y` by `Kᵒᵖ`
  in `Cᵒᵖ`;
- uniqueness: a power `Y^K` and a copower `K ⊗ Y` are unique up to isomorphism when they exist;
- powers are limits of constant diagrams: identifying `e` with a natural transformation `α : X → Y` of constant
  diagrams `K → C`, `α` exhibits `X` as a limit of the constant diagram at `Y` if and only if `e` exhibits `X` as a
  power of `Y` by `K` (Kerodon, Rem. 7.1.2.6, tag 03F3); a map `K → Hom^L_C(X, Y)` read as `K◁ → C` is a limit
  diagram if and only if its composite with `Hom^L_C(X, Y) → Hom_C(X, Y)` exhibits `X` as a power of `Y` (Kerodon,
  Ex. 7.1.3.12, tag 06TE);
- the empty map `∅ → Hom_C(X, Y)` exhibits `X` as a power of `Y` by `∅` if and only if `X` is final (Kerodon,
  Ex. 7.1.2.7, tag 03F5).

*Needs:* §1.1.1, §1.1.2; Part InfinityCategoryFoundations §10.4.1, §10.4.6.

**1.3.2.** Prove the criterion for powers in homotopy coherent nerves and its instances in `𝒮` and `QC` (Kerodon,
Prop. 7.1.2.8, tag 03F6; Ex. 7.1.2.9, tag 03F7; Ex. 7.1.2.10, tag 03F8; Ex. 7.1.2.13, tag 03F9). Let `𝒞` be a locally
Kan simplicial category, `X`, `Y` objects and `e : K → Hom_𝒞(X, Y)` a map. Then `θ_{X,Y} ∘ e` exhibits `X` as a power
of `Y` by `K` in `N^hc(𝒞)` if and only if composition with `e` gives homotopy equivalences
`Hom_𝒞(W, X) → Fun(K, Hom_𝒞(W, Y))` for all objects `W`; dually for copowers. Consequently, for Kan complexes `X`,
`Y` and `e₀ : K → Fun(X, Y)`, the induced `e` exhibits `X` as a power of `Y` by `K` in `𝒮` if and only if
`X → Fun(K, Y)` is a homotopy equivalence, and `Y` as a copower of `X` by `K` if and only if `K × X → Y` is a weak
homotopy equivalence; `e : K → Hom_𝒮(Δ[0], Y)` exhibits `Y` as a copower of `Δ[0]` by `K` exactly when `e` is a
weak homotopy equivalence; for small ∞-categories `C`, `D` and a Kan complex `K` with `e₀ : K → Fun(C, D)^≃`, `e`
exhibits `C` as a power of `D` by `K` in `QC` if and only if `C → Fun(K, D)` is an equivalence, and `D` as a
copower of `C` by `K` if and only if `K × C → D` is an equivalence. The route: the comparison maps
`θ : Hom_𝒞(X, Y) → Hom_{N^hc(𝒞)}(X, Y)` are homotopy equivalences compatible with composition (Part
InfinityCategoryFoundations §10.5.6, §10.5.7); for `𝒮` and `QC`, Part InfinityCategoryFoundations §1.1 and Part
Straightening §3.1.2.

*Needs:* §1.3.1; Part InfinityCategoryFoundations §1.1, §7.7, §10.5.2, §10.5.6, §10.5.7; Part Straightening §3.1.1,
§3.1.2, §3.1.4.

**Checks.**
- The Kan complex hypothesis in the `QC` case cannot be dropped (Kerodon, Warning 7.1.2.14, tag 03FA): for
  `K = Δ[1]` and `C = D = Δ[0]`, `K × C = Δ[1]` is not equivalent to `Δ[0]`, while the copower of `Δ[0]` by `Δ[1]`
  in `QC` is `Δ[0]`, because `Hom_QC(Δ[0], Z) → Fun(Δ[1], Hom_QC(Δ[0], Z))` is a homotopy equivalence for every `Z`.
- In `𝒮`, the copower of `Δ[0]` by `∂Δ[2]` is a circle: `e : ∂Δ[2] → Hom_𝒮(Δ[0], Y)` exhibits `Y` as that copower
  exactly when it is a weak homotopy equivalence, so the constant map to `Y = Δ[0]` does not exhibit a copower,
  although it does exhibit `Δ[0]` as a power of itself by `∂Δ[2]` (the power `Fun(∂Δ[2], Δ[0]) = Δ[0]`).

**1.3.3.** Prove the criterion for copowers in `𝒮_{<κ}` (Kerodon, Var. 7.1.2.11, tag 05QA). Let `κ` be an
uncountable cardinal, `Y` an essentially `κ`-small Kan complex and `e : K → Hom_{𝒮_{<κ}}(Δ[0], Y)` a map with `K`
essentially `κ`-small. Then `e` is a weak homotopy equivalence if and only if it exhibits `Y` as a copower of
`Δ[0]` by `K` in `𝒮_{<κ}` (Part Straightening §3.1.6). Without the smallness of `K` the "if" direction fails
(Kerodon, Exercise 7.1.2.12, tag 05QB). The route: by §1.3.2, the copower in `𝒮` is a Kan replacement of `K`, which
is essentially `κ`-small (Part InfinityCategoryFoundations §14.2), and a full subcategory containing the copower
computes it.

*Needs:* §1.3.2; Part InfinityCategoryFoundations §14.1, §14.2; Part Straightening §3.1.6.

**1.3.4.** Prove the characterization of ∞-categories equivalent to posets by powers (Kerodon, Prop. 7.1.2.15, tag
048B). For an infinite set `S`, of cardinality `κ`, and an ∞-category `C` that is locally `κ⁺`-small (Part
InfinityCategoryFoundations §14.3), these conditions are equivalent: (1) `C ≃ N(P)` for some partially ordered set
`P`; (2) every object `X` is a power of itself by every nonempty simplicial set `K`, through the constant map
`K → Hom_C(X, X)` at `id_X`; (3) each object has a power by the discrete simplicial set on `S`. The route: (1) ⇒ (2)
because the morphism spaces of a poset are empty or contractible; (3) ⇒ (1) by a cardinality argument on `π₀` of the
morphism spaces and the characterization of ∞-categories equivalent to posets (Part InfinityCategoryFoundations
§11.3.20).

*Needs:* §1.3.1; Part InfinityCategoryFoundations §11.3.20, §14.3.

**Checks.**
- The ∞-category `N(Fin 2)` of the discrete category with two objects satisfies (1), and `X` is a power of itself by
  any nonempty `K`; the nerve of the group `ℤ/2` (one object) fails (3), since `Fun(S, Hom(X, X))` has `2^κ` components
  while `Hom(X, X)` has two.

**1.3.5.** Prove the criterion for copowers in differential graded nerves, with homology and cohomology as a
colimit and a limit (Kerodon, Prop. 7.1.2.16, tag 03FB; Ex. 7.1.2.17, tag 03FC; Var. 7.1.2.18, tag 03FD). Let `𝒞` be a
differential graded category, `X`, `Y` objects and `e₀ : S → K(Hom_𝒞(X, Y)_*)` a map, identified with a chain map
`f : N_*(S; ℤ) → Hom_𝒞(X, Y)_*`, and `e = ρ_{X,Y} ∘ e₀`. Then `e` exhibits `Y` as a copower of `X` by `S` in
`N^dg(𝒞)` if and only if, for every object `Z`, the chain map
`Hom_𝒞(Y, Z)_* → Hom_{Ch(ℤ)}(N_*(S; ℤ), Hom_𝒞(X, Z)_*)_*` induced by `f` is an isomorphism on homology in degrees
`≥ 0`. In particular, for an abelian group `A`, the normalized chain complex `N_*(S; A)` is a colimit of the constant
diagram `S → {A}` in `N^dg(Ch(ℤ))`, and the normalized cochain complex `N^*(S; A)` a limit of the constant diagram
`S → {A}`. The route: the comparison `ρ_{X,Y}` of Part InfinityCategoryFoundations §10.5.8 and the Dold–Kan
correspondence on homotopy groups.

*Needs:* §1.3.1; Part InfinityCategoryFoundations §10.5.8; Mathlib `AlgebraicTopology.normalizedMooreComplex`,
`CategoryTheory.Abelian.DoldKan.equivalence`.

### Examples

- In `N(Set)` every diagram indexed by a small simplicial set has a limit, the limit of the corresponding functor on
  `hK`; in `N(Fin 2)` (two objects, no non-identity morphisms) the empty diagram has no limit.
- In `𝒮` the power of `Y` by `K` is `Fun(K, Y)` and the copower of `Δ[0]` by `K` is a Kan replacement of `K`
  (§1.3.2).

### Dependencies

Part InfinityCategoryFoundations (morphism spaces and their composition law, oriented fiber products and the slice
diagonal, final objects, truncated objects, fully faithful functors, sizes); Part Straightening §3.1 (`QC`, `𝒮`,
bounded sizes); AdjointFunctorsAndLocalizations §2.1, §2.2, §6.1 (adjunctions, the local existence criterion); Tau
Ceti's limit cones, size classes and mapping-space criterion; Mathlib's internal hom and Dold–Kan correspondence.

## Layer 2: Preservation, detection and creation of limits

This layer treats functors and limits: which functors preserve limits and colimits, which detect them, which create
them, and the limits of reflective subcategories. Its main theorem is that left adjoints preserve colimits and right
adjoints preserve limits (§2.2.1). Throughout, `F : C → D` is a functor of ∞-categories and `K` a simplicial set.

### 2.1 Preservation and detection

**2.1.1.** Define preservation of limits and colimits and compare it with the library's classes (Kerodon,
Def. 7.1.4.1, tag 0392; Rem. 7.1.4.2, tag 0393; Rem. 7.1.4.3, tag 0394; Def. 7.1.4.4, tag 02JW; Var. 7.1.4.5, tag
0395; Exercise 7.1.4.9, tag 02WC; Rem. 7.1.4.20, tag 02K5). For a diagram `q : K → C` with a limit diagram
`q̄ : K◁ → C`, `F` preserves the limit of `q` if `F ∘ q̄` is a limit diagram; `F` preserves `K`-indexed limits if it
carries every limit diagram `K◁ → C` to a limit diagram, and preserves finite (small) limits if it does so for every
finite (`u`-small) `K`; dually for colimits. API:
- preserving the limit of `q` does not depend on the chosen limit diagram `q̄`, and holds exactly when `F(α)`
  exhibits `F(X)` as a limit of `F ∘ q` for one, equivalently every, `α : X → q` exhibiting a limit;
- `F` preserves small limits if and only if `SSet.PreservesLimitsOfSize.{u} F`, and small colimits if and only if
  `SSet.PreservesColimitsOfSize.{u} F` (`SSet.preservesLimitsOfSize_iff_forall_isLimit_map`);
- every functor preserves `Δ[0]`-indexed limits and colimits, since functors carry isomorphisms to isomorphisms
  (Kerodon, Ex. 7.1.4.6, tag 02JX); the projections of a product `∏_i C_i` preserve all limits and colimits (Kerodon,
  Ex. 7.1.4.7, tag 069N);
- a functor that preserves finite limits carries `n`-truncated objects and morphisms to `n`-truncated objects and
  morphisms, for every `n` (Kerodon, Rem. 7.1.4.10, tag 05EP), by §1.1.6;
- comparison map: if `q` has a limit `C₀` and `F ∘ q` a limit `D₀`, there is a morphism `γ : F(C₀) → D₀`, unique up
  to homotopy, compatible with the limit transformations, and `F` preserves the limit of `q` exactly when `γ` is an
  isomorphism (Kerodon, Rem. 7.1.4.11, tag 05QC).

*Needs:* §1.1.1, §1.1.2, §1.1.5, §1.1.6, §1.2.1; Tau Ceti `SSet.PreservesLimitsOfSize`,
`SSet.PreservesColimitsOfSize`, `SSet.preservesLimitsOfSize_iff_forall_isLimit_map`,
`SSet.preservesColimitsOfSize_iff_forall_isColimit_map`.

**Checks.**
- Preservation is vacuous when `C` has no limit diagrams of the given shape (Kerodon, Warning 7.1.4.8, tag 02JY): the
  functor `N(Fin 2) → Δ[0]` preserves `∅`-indexed limits because `N(Fin 2)` has no final object, although `Δ[0]` has
  one.
- The inclusion `{0} → Δ[1]` does not preserve `∅`-indexed limits: `0` is final in `{0}` and not in `Δ[1]`.

**2.1.2.** Prove that equivalences preserve, reflect and transport limits (Kerodon, Prop. 7.1.4.12, tag 02JZ;
Cor. 7.1.4.18, tag 02K3; Cor. 7.1.4.19, tag 02K4). If `F` is an equivalence of ∞-categories, a map `K◁ → C` is a limit
diagram if and only if its composite with `F` is, a diagram `K → C` extends to a limit diagram if and only if its
composite with `F` does, and `C` admits `K`-indexed limits if and only if `D` does; dually for colimits. The route:
§1.1.1 (equivalences and morphism spaces, Part InfinityCategoryFoundations §10.1.5) and §1.1.2; for extensions,
essential surjectivity of `Fun(K◁, C) → Fun(K◁, D)` (Part InfinityCategoryFoundations §7.7) with §1.1.5 (b).

*Needs:* §1.1.1, §1.1.2, §1.1.5; Part InfinityCategoryFoundations §7.3, §7.7, §10.1.5.

**2.1.3.** Prove that fully faithful functors reflect limits (Kerodon, Var. 7.1.4.13, tag 02WD). If `F` is fully
faithful and `F ∘ ū` is a limit diagram for `ū : K◁ → C`, then `ū` is a limit diagram; dually for colimits. The
route: §1.1.1 (the fully faithful case) through §1.1.2.

*Needs:* §1.1.1, §1.1.2; Part InfinityCategoryFoundations §12.1.

**Checks.**
- A fully faithful functor need not preserve limits: the inclusion of the full subcategory `{0, 1} ⊆ N([2])` on the
  objects `0` and `1` is fully faithful, `1` is final in `{0, 1}` and not in `N([2])`.

**2.1.4.** Prove the detection of limits along right fibrations with truncated fibers (Kerodon, Var. 7.1.4.14, tag
06TG; Cor. 7.1.4.15, tag 05YC; Ex. 7.1.4.16, tag 06TH; Cor. 7.1.4.17, tag 05YE). (a) Let `U : E → C` be a right
fibration of ∞-categories whose fibers are `n`-truncated Kan complexes and `K` an `(n + 1)`-connective simplicial
set (Part InfinityCategoryFoundations §3.1); then `F : K◁ → E` is a limit diagram if and only if `U ∘ F` is, so `U`
preserves `K`-indexed limits. (b) For an `n`-truncated object `X` of `C` and `(n + 1)`-connective `K`, a diagram
`K◁ → C_{/X}` is a limit diagram exactly when its image in `C` is; for a discrete object `X` (Part
InfinityCategoryFoundations §11.3.21) this holds for every connected `K`, and for a subterminal object (Part
InfinityCategoryFoundations §11.3.16) for every nonempty `K`. (c) For an `n`-truncated morphism `f : X → Y` and
`(n + 1)`-connective `K`, a diagram `K◁ → C_{/X}` is a limit diagram exactly when its composite with
`f_! : C_{/X} → C_{/Y}` (Part InfinityCategoryFoundations §5.6.6) is. The route: (a) for `F₀ = F|K`, the map
`U_{/F₀} : E_{/F₀} → C_{/(U ∘ F₀)}` is a trivial Kan fibration (Part InfinityCategoryFoundations §11.2.16), hence an
equivalence of ∞-categories, so the vertex `F` of `E_{/F₀}` is final if and only if its image `U ∘ F` is final in
`C_{/(U ∘ F₀)}` (Part InfinityCategoryFoundations §11.3.6), which is the assertion by §1.1.2; (b), (c) are (a) for the
right fibrations `C_{/X} → C` and `f_!` (Part InfinityCategoryFoundations §11.2.8, §11.2.10).

*Needs:* §1.1.2; Part InfinityCategoryFoundations §3.1, §5.6.6, §11.2.8, §11.2.10, §11.2.16, §11.3.6, §11.3.16,
§11.3.21.

**Checks.**
- The connectivity hypothesis is needed: for `C = 𝒮`, the discrete object `X = {a, b}` (two points) and the empty
  (not `0`-connective) diagram, the final object of `𝒮_{/X}` is `id_X`, whose image `X` in `𝒮` is not final. For the
  same `X` and `K = ∂Δ[1]`, which is nonempty (`0`-connective) and not connected (not `1`-connective), the product of
  `id_X` with itself in `𝒮_{/X}` is `X ×_X X = X`, two points, while the product of the images in `𝒮` is `X × X`,
  four points: for a discrete object, (b) needs `K` connected, nonemptiness being enough only for subterminal
  objects.

**2.1.5.** Prove that conservative functors detect limits they preserve (Kerodon, Prop. 7.1.4.21, tag 02K6;
Lemma 7.1.4.22, tag 02K7). If `F` is conservative and `u : K → C` has a limit diagram `ū` with `F ∘ ū` a limit
diagram, then an arbitrary extension `ū′ : K◁ → C` of `u` is a limit diagram if and only if `F ∘ ū′` is. Hence if
`C` admits `K`-indexed limits and `F` preserves them, `F` reflects them; dually for colimits. The route: compare
`ū′` with `ū` through the morphism `ū′(cone point) → ū(cone point)` and apply §1.1.5 (a) twice.

*Needs:* §1.1.5; Part InfinityCategoryFoundations §12.1.

### 2.2 Adjoints, creation and reflective subcategories

**2.2.1.** Prove that left adjoints preserve colimits and right adjoints preserve limits (Kerodon, Cor. 7.1.4.28,
tag 02KE; HTT, Prop. 5.2.3.5, p. 349). If `F : C → D` admits a right adjoint `G : D → C` (AdjointFunctorsAndLocalizations
§2.1.2), then for every simplicial set `K`, `F` preserves `K`-indexed colimits and `G` preserves `K`-indexed limits.
This is a headline theorem, stated in `Suggested.lean` as `preservesColimitsOfSize_of_adjunction` and
`preservesLimitsOfSize_of_adjunction`, for every universe of indexing simplicial sets and for adjunctions in Mathlib's
homotopy 2-category `SSet.QCat.bicategory` (AdjointFunctorsAndLocalizations §2.2.1). The route (Kerodon's): a limit
diagram `ū : K◁ → D` is a final object of
`D_{/u}`; the induced functor `D_{/u} → C_{/(G ∘ u)}` admits a left adjoint (AdjointFunctorsAndLocalizations §6.1.4),
and a right adjoint preserves final objects, because the morphism spaces into `G(Z)` are those out of the left
adjoint into `Z` (AdjointFunctorsAndLocalizations §3.1.1) and a final object is one with contractible morphism spaces
into it (Part InfinityCategoryFoundations §11.3.1); so `G ∘ ū` is final in `C_{/(G ∘ u)}`. The colimit statement
follows by passing to opposites.

*Needs:* §1.1.2; AdjointFunctorsAndLocalizations §2.1.2, §2.2.1, §3.1.1, §6.1.4; Part InfinityCategoryFoundations
§11.3.1; Mathlib `SSet.QCat.bicategory`, `CategoryTheory.Bicategory.Adjunction`; Tau Ceti `SSet.slice.IsLimit`,
`SSet.coslice.IsColimit`, `SSet.coslice.isColimit_iff_isLimit_op`, `SSet.PreservesLimitsOfSize`,
`SSet.PreservesColimitsOfSize`.

**Checks.**
- For the inclusion `ι : ℤ → ℝ` of partially ordered sets, with left adjoint the ceiling (`⌈x⌉ ≤ n` exactly when
  `x ≤ n`): the ceiling preserves the supremum `sup_{n ≥ 1} (−1/n) = 0`, since `sup_{n ≥ 1} ⌈−1/n⌉ = 0 = ⌈0⌉`, but it
  does not preserve the infimum `inf_{n ≥ 1} 1/n = 0`, since `inf_{n ≥ 1} ⌈1/n⌉ = 1 ≠ 0 = ⌈0⌉`; so a left adjoint
  need not preserve limits.

**2.2.2.** Define creation of limits and prove its characterization (Kerodon, Def. 7.1.4.23, tag 02K8; Rem. 7.1.4.24,
tag 02K9; Prop. 7.1.4.25, tag 02KA). `F` creates `K`-indexed limits if every diagram `u : K → C` such that `F ∘ u`
has a limit in `D` extends to a limit diagram `ū : K◁ → C` with `F ∘ ū` a limit diagram; dually for colimits. If `D`
admits `K`-indexed limits, `F` creates `K`-indexed limits if and only if `C` admits `K`-indexed limits and `F`
preserves them. If `F` is conservative and creates `K`-indexed limits, an extension `ū` of a diagram `u` for which
`F ∘ u` has a limit is a limit diagram if and only if `F ∘ ū` is. The route: definitions, §2.1.1 and §2.1.5.

*Needs:* §1.2.1, §2.1.1, §2.1.5.

**2.2.3.** Prove that coslice projections create limits (Kerodon, Prop. 7.1.4.26, tag 02KB; Cor. 7.1.4.27, tag 02KC).
For a diagram `f : A → C`, the projection `C_{f/} → C` creates `K`-indexed limits and the projection `C_{/f} → C`
creates `K`-indexed colimits, for every `K`. Consequently, if `C` admits `K`-indexed limits then so does `C_{f/}`, and
a map `K◁ → C_{f/}` is a limit diagram exactly when its image in `C` is; dually for colimits in `C_{/f}`. The route: a
diagram `K◁ → C_{f/}` is a map `A ⋆ K◁ → C`; the restriction maps of §1.1.4 for `C_{f/}` are base changes of those
for `C` along left fibrations (Part InfinityCategoryFoundations §5.6.4, §5.6.8), and the iterated coslice
isomorphism (`SSet.coslice.iteratedIso`); then §2.2.2.

*Needs:* §1.1.4, §2.2.2; Part InfinityCategoryFoundations §5.6.4, §5.6.8; Tau Ceti `SSet.coslice.iteratedIso`.

**Checks.**
- The slice projection need not preserve limits: for `C = Δ[1]` and `f = 0`, the slice `C_{/0}` is a point, final
  in itself, while its image `0` is not final in `Δ[1]`.

**2.2.4.** Prove the existence of limits and colimits in reflective subcategories (Kerodon, Cor. 7.1.4.29, tag 04JW;
Warning 7.1.4.30, tag 03Y0; Var. 7.1.4.31, tag 04JX; Lemma 7.1.4.32, tag 04JY; Cor. 7.1.4.33, tag 03Y1). Let `C′ ⊆ C`
be a reflective subcategory (AdjointFunctorsAndLocalizations §4.1.2) and `u : K → C′` a diagram. (a) If `u` has a
colimit in `C`, it has a colimit in `C′`, the reflection of the colimit in `C`. (b) `u` has a limit in `C′` if and
only if it has one in `C`, and then the inclusion preserves it. (c) If `C` has a final object `X`, then `C′` contains
an object isomorphic to `X`, and every final object of `C` when `C′` is replete. (d) If `C` admits `K`-indexed limits
or colimits, so does `C′`. The route: (a) the reflection functor is a left adjoint (AdjointFunctorsAndLocalizations
§4.2.4) and preserves colimits (§2.2.1), and the restriction of the colimit cocone along the counit is a colimit
diagram in `C′`; (c) reflect `X`: the unit `X → L X` has a retraction, and `X` final forces it to be an isomorphism;
(b) by (c) applied to the slices, using that reflections lift to slices (AdjointFunctorsAndLocalizations §4.1.4) and
§1.1.2 (c).

*Needs:* §1.1.2, §2.2.1; AdjointFunctorsAndLocalizations §4.1.2, §4.1.4, §4.2.4; Part InfinityCategoryFoundations
§11.3.9.

**Checks.**
- The inclusion need not preserve colimits (Kerodon, Warning 7.1.4.30): in the partially ordered set
  `{a, b < d < t}` the full subcategory on `{a, b, t}` is reflective (`d` reflects to `t`), and the join of `a` and
  `b` is `d` in the poset and `t` in the subcategory.

### Examples

- In `N(Set)`, the forgetful functor from the coslice under a set `A` creates limits (§2.2.3): limits of `A`-pointed
  sets are computed on underlying sets.
- The core inclusion `Δ[1]^≃ = ∂Δ[1] → Δ[1]` is conservative and does not create `∅`-indexed limits: `Δ[1]` has
  the final object `1` and `∂Δ[1]` has no final object.

### Dependencies

Layer 1; AdjointFunctorsAndLocalizations §2.1.2, §3.1.1, §4.1, §4.2.4, §6.1.4 (adjunctions, reflective
subcategories, adjoints of slices); Part InfinityCategoryFoundations (slices, connectivity, truncated objects,
equivalences, fully faithful and conservative functors); Tau Ceti's preservation classes and coslices.

## Layer 3: Relative limits and colimits

Relative final objects and relative limits are the form of the definitions of Layer 1 over a base functor
`U : C → D`: they are what Kan extensions relative to a functor (Layer 6), limits in functor ∞-categories (Layer 4)
and cocartesian fibrations (§3.3, §7.3) are made of. For `U : C → Δ[0]` every notion of this layer reduces to the
absolute one of Layer 1. Throughout, `U : C → D` is a functor of ∞-categories.

### 3.1 Relative initial and final objects

**3.1.1.** Define `U`-final and `U`-initial objects (Kerodon, Def. 7.1.5.1, tag 02KU). An object `Y` of `C` is `U`-final
if for every object `X` the map `Hom_C(X, Y) → Hom_D(U X, U Y)` induced by `U` is a homotopy equivalence, and
`U`-initial if every `Hom_C(Y, Z) → Hom_D(U Y, U Z)` is. API:
- for `U : C → Δ[0]` the `U`-final objects are the final objects (Kerodon, Ex. 7.1.5.2, tag 02WF);
- `U` restricted to the full subcategory of `U`-final objects is fully faithful, and `U` is fully faithful exactly
  when every object is `U`-final (Kerodon, Rem. 7.1.5.3, tag 0396; Ex. 7.1.5.4, tag 02WG);
- `Y` is `U`-initial if and only if it is `Uᵒᵖ`-final in `Cᵒᵖ` (Kerodon, Rem. 7.1.5.5, tag 02WH);
- transitivity: if `U(Y)` is `V`-final for `V : D → E`, then `Y` is `U`-final if and only if it is `(V ∘ U)`-final;
  in particular, if `U(Y)` is final then `Y` is final exactly when it is `U`-final (Kerodon, Rem. 7.1.5.6, tag 02WJ;
  Rem. 7.1.5.7, tag 02WK);
- invariance: an object is `U`-final if and only if it is `V`-final for `V` isomorphic to `U` in `Fun(C, D)`, and the
  notion is invariant under equivalences of the arrow `U` (Kerodon, Rem. 7.1.5.8, tag 02WL; Rem. 7.1.5.9, tag 02WM).

*Needs:* Part InfinityCategoryFoundations §10.1, §10.1.5, §12.1; Layer 1.

**Checks.**
- For `U : Δ[1] → Δ[0]` the object `1` is `U`-final and `0` is not, since `Hom_{Δ[1]}(1, 0)` is empty; for the fully
  faithful inclusion `U : {0} → Δ[1]` the object `0` is `U`-final although `U(0) = 0` is not final in `Δ[1]`.

**3.1.2.** Prove the two-out-of-three property and uniqueness (Kerodon, Prop. 7.1.5.10, tag 02WN; Cor. 7.1.5.11, tag
02WP; Cor. 7.1.5.12, tag 02WQ). For a morphism `f : X → Y` of `C` with `U(f)` an isomorphism, any two of "`X` is
`U`-initial", "`Y` is `U`-initial", "`f` is an isomorphism" imply the third; `U`-initial and `U`-final objects are
invariant under isomorphism; two `U`-initial objects `X`, `Y` are isomorphic if and only if `U(X)` and `U(Y)` are.
The route: compare the morphism spaces through precomposition with `[f]` (Part InfinityCategoryFoundations §10.4.8).

*Needs:* §3.1.1; Part InfinityCategoryFoundations §10.4.8.

**3.1.3.** Prove the characterization of coreflective localization functors by relative initial objects (Kerodon,
Prop. 7.1.5.13, tag 0397; Lemma 7.1.5.14, tag 0398; Cor. 7.1.5.15, tag 0399). `U` is a coreflective localization
functor (it admits a fully faithful left adjoint; the dual of AdjointFunctorsAndLocalizations §9.1.2) if and only if
for every object `D₀` of `D` there are a `U`-initial object `C₀` and an isomorphism `D₀ → U(C₀)`. More precisely, if
`C₀ ⊆ C` is the full subcategory of `U`-initial objects and `U|C₀` is essentially surjective, then `U|C₀` is an
equivalence, a morphism `e : X → Y` with `X` `U`-initial exhibits `X` as a `C₀`-coreflection of `Y` exactly when
`U(e)` is an isomorphism, `C₀` is coreflective, and a homotopy inverse of `U|C₀` followed by the inclusion is a left
adjoint of `U`. If `U` is an isofibration, `U` is a coreflective localization functor if and only if each fiber
`{Y} ×_D C` contains a `U`-initial object. The route: §3.1.1 (`U|C₀` fully faithful), Part
InfinityCategoryFoundations §12.3.1, and the definition of coreflections (AdjointFunctorsAndLocalizations §4.1.2,
§4.2.4).

*Needs:* §3.1.1, §3.1.2; AdjointFunctorsAndLocalizations §4.1.2, §4.2.4, §9.1.2; Part InfinityCategoryFoundations
§7.1, §12.3.1.

**3.1.4.** Prove the slice criterion for relative final objects (Kerodon, Prop. 7.1.5.16, tag 02WR; Cor. 7.1.5.17,
tag 02WS; Cor. 7.1.5.18, tag 02WT). (a) `Y` is `U`-initial if and only if `U` induces an equivalence
`C_{Y/} → C ×_D D_{U(Y)/}`, and `U`-final if and only if it induces an equivalence `C_{/Y} → C ×_D D_{/U(Y)}`.
(b) If `U` is an inner fibration, `Y` is `U`-initial if and only if `C_{Y/} → C ×_D D_{U(Y)/}` is a trivial Kan
fibration, if and only if every lifting problem `∂Δ[n] → C` over `Δ[n] → D` with `n ≥ 1` and initial vertex `Y` has a
solution. (c) If `U` is an inner fibration and `C₀ ⊆ C` is a full subcategory of `U`-initial objects, then
`U|C₀ : C₀ → D₀` is a trivial Kan fibration onto the full subcategory `D₀` spanned by the images. The route: (a)
fiberwise over `C` the map is `Hom^L_C(Y, X) → Hom^L_D(U Y, U X)` (Part CartesianFibrations §2.2.6); (b) the map is a
left fibration for inner `U` (Part InfinityCategoryFoundations §5.6.4), and a left fibration is trivial exactly when it
is an equivalence; (c) from (b) by lifting against boundary inclusions.

*Needs:* §3.1.1; Part InfinityCategoryFoundations §5.6.4, §7.3, §10.4.2; Part CartesianFibrations §2.2.6.

**3.1.5.** Prove the behaviour of relative initial objects in fibrations (Kerodon, Prop. 7.1.5.19, tag 02WU;
Exercise 7.1.5.20, tag 02WW; Cor. 7.1.5.21, tag 02WV; Cor. 7.1.5.22, tag 039A). Let `U : C → E` and `V : D → E` be
inner fibrations and `F : C → D` a functor over `E`; for an object `E₀` let `F_{E₀} : C_{E₀} → D_{E₀}` be the induced
functor of fibers. (a) An object `X` of `C_{E₀}` that is `F`-initial is `F_{E₀}`-initial. (b) If `U` and `V` are
cartesian fibrations and `F` carries `U`-cartesian morphisms to `V`-cartesian morphisms, an `F_{E₀}`-initial object
is `F`-initial. (c) In particular, for an inner fibration `U : C → D`, a `U`-initial object `C₀` is initial in its
fiber `C_{U(C₀)}`, and the converse holds when `U` is a cartesian fibration. (d) A cartesian fibration `U` is a
coreflective localization functor if and only if every fiber has an initial object. (e) For a cocartesian fibration
`U`, an object `C₀` over `D₀` is `U`-initial if and only if every covariant transport functor `f_! : C_{D₀} → C_{D₁}`
(Part CartesianFibrations §3.1) carries `C₀` to an initial object. The route: (a), (b) by §3.1.4 (b) and the
description of the morphism spaces of a cartesian fibration through cartesian lifts (Part CartesianFibrations
§1.2.1); (d) by (c) and §3.1.3; (e) by the morphism-space description of cocartesian edges.

*Needs:* §3.1.3, §3.1.4; Part CartesianFibrations §1.2.1, §1.3.1, §3.1.

**Checks.**
- The converse in (c) needs a cartesian fibration: the map `U : Δ[0] ⊔ Δ[0] → Δ[1]` sending the two points `a`, `b`
  to `0`, `1` is an inner fibration whose fibers are points, so `a` is initial in its fiber, but `a` is not
  `U`-initial, since `Hom(a, b)` is empty while `Hom_{Δ[1]}(0, 1)` is a point; `0 → 1` has no cartesian lift.
- For (e): the map of partially ordered sets `{x < y, z < w, x < w, y < w} → [1]` sending `x, y ↦ 0` and `z, w ↦ 1` is
  a cocartesian fibration whose transport sends `x` and `y` to `w`; the object `x` is initial in its fiber and not
  `U`-initial, because transport carries it to `w`, which is not initial in the fiber `{z < w}`; directly, there is
  no morphism `x → z`.

### 3.2 Relative limits and colimits

**3.2.1.** Define `U`-limit and `U`-colimit diagrams (Kerodon, Def. 7.1.6.1, tag 02KG; Rem. 7.1.6.2, tag 02KH;
Ex. 7.1.6.3, tag 02KK; Ex. 7.1.6.4, tag 02KM; Ex. 7.1.6.5, tag 02WX; Rem. 7.1.6.6, tag 02WY; Rem. 7.1.6.7, tag 02WZ;
Rem. 7.1.6.8, tag 02KJ; Prop. 7.1.6.9, tag 02X4). A map `f̄ : K◁ → C` with `f = f̄|K` is a `U`-limit diagram if it is
`U_{/f}`-final as an object of `C_{/f}`, where `U_{/f} : C_{/f} → D_{/(U ∘ f)}`; dually `ḡ : K▷ → C` is a `U`-colimit
diagram if it is `U_{g/}`-initial in `C_{g/}`. API:
- `f̄` is a `U`-limit diagram if and only if `f̄ᵒᵖ` is a `Uᵒᵖ`-colimit diagram;
- for `U : C → Δ[0]` these are the limit and colimit diagrams; for `U` fully faithful every diagram is a `U`-limit
  and a `U`-colimit diagram; for `K = ∅` they are the `U`-final and `U`-initial objects;
- invariance under isomorphism of `U` in `Fun(C, D)`, under equivalences of the arrow `U`, and under isomorphism of
  `f̄` in `Fun(K◁, C)`;
- `f̄` is a `U`-limit diagram if and only if `C_{/f̄} → C_{/f} ×_{D_{/(U ∘ f)}} D_{/(U ∘ f̄)}` is an equivalence;
  if `U` is an inner fibration this map, Tau Ceti's `SSet.slice.restrictionMap`, is a right fibration
  (`SSet.slice.rightFibration_restrictionMap`), hence an isofibration, so `f̄` is a `U`-limit diagram exactly when it
  is a trivial Kan fibration (Part InfinityCategoryFoundations §7.3). `Suggested.lean` takes this form as its
  predicate `IsRelLimitDiagram`; for `U : C → Δ[0]` it is criterion (2) of §1.1.4.

*Needs:* §1.1.2, §3.1.1, §3.1.4; Part InfinityCategoryFoundations §5.5, §5.6.4, §7.3; Tau Ceti
`SSet.slice.restrictionMap`, `SSet.slice.rightFibration_restrictionMap`.

**3.2.2.** Prove transitivity of relative limits (Kerodon, Prop. 7.1.6.10, tag 02KQ; Cor. 7.1.6.11, tag 02X5;
Cor. 7.1.6.12, tag 02KR). Let `U : C → D` and `V : D → E` be functors and `f̄ : K◁ → C`. If `U ∘ f̄` is a `V`-limit
diagram, then `f̄` is a `U`-limit diagram if and only if it is a `(V ∘ U)`-limit diagram. If `V` is fully faithful,
`U`-limit and `(V ∘ U)`-limit diagrams agree. If `U ∘ f̄` is a limit diagram, `f̄` is a limit diagram if and only if
it is a `U`-limit diagram. Dually for colimits. The route: §3.1.1 (transitivity) for the slice functors.

*Needs:* §3.2.1, §3.1.1.

**3.2.3.** Prove that relative limit diagrams are relative final objects of diagram ∞-categories (Kerodon,
Prop. 7.1.6.13, tag 02XB; Cor. 7.1.6.14, tag 06MC; Cor. 7.1.6.15, tag 06MD; Cor. 7.1.6.16, tag 02XD). (a) `f̄` is a
`U`-limit diagram if and only if it is `U′`-final for the restriction
`U′ : Fun(K◁, C) → Fun(K, C) ×_{Fun(K, D)} Fun(K◁, D)`. (b) `f̄` is a limit diagram if and only if it is final
relative to the restriction `Fun(K◁, C) → Fun(K, C)`. (c) If `U` is a cocartesian fibration, `f̄` is a `U`-limit
diagram if and only if it is final in `Fun_{/D}(K◁, C) ×_{Fun_{/D}(K, C)} {f}`; if `U` is a left fibration, if and
only if that Kan complex is contractible. The route: (a) through §1.1.4 and the description of morphism spaces of
diagram ∞-categories (Part InfinityCategoryFoundations §10.1.1); (c) from (a) with §3.1.5 (c) for the cocartesian
fibration `Fun(K◁, C) → Fun(K, C) ×_{Fun(K, D)} Fun(K◁, D)` (Part CartesianFibrations §7.4.4).

*Needs:* §1.1.4, §3.1.5, §3.2.1; Part InfinityCategoryFoundations §10.1.1; Part CartesianFibrations §7.4.4.

**3.2.4.** Prove that limit diagrams are functorial in the diagram (Kerodon, Cor. 7.1.6.17, tag 05QH; Rem. 7.1.6.18,
tag 05QJ). If `C` admits `K`-indexed limits and `Fun′(K◁, C) ⊆ Fun(K◁, C)` is the full subcategory of limit diagrams,
then restriction `Fun′(K◁, C) → Fun(K, C)` is a trivial Kan fibration; a section followed by evaluation at the cone
point is a limit functor, right adjoint to the diagonal (§1.2.2). Dually for colimits. The route: §3.2.3 (b) and
§3.1.4 (c), with the restriction map an inner fibration (Part InfinityCategoryFoundations §5.2).

*Needs:* §1.2.2, §3.1.4, §3.2.3; Part InfinityCategoryFoundations §5.2.

**Checks.**
- For `K = ∅` the statement says the full subcategory of final objects of `C` is a contractible Kan complex when
  nonempty (Part InfinityCategoryFoundations §11.3.8).

**3.2.5.** Prove the homotopy pullback criterion (Kerodon, Prop. 7.1.6.19, tag 02X1; Cor. 7.1.6.20, tag 05QE). `f̄`
is a `U`-limit diagram if and only if for every `ḡ : K◁ → C` the square of Kan complexes with corners
`Hom_{Fun(K◁, C)}(ḡ, f̄)`, `Hom_{Fun(K, C)}(ḡ|K, f̄|K)`, `Hom_{Fun(K◁, D)}(U ḡ, U f̄)`,
`Hom_{Fun(K, D)}(U ḡ|K, U f̄|K)` is a homotopy pullback square (Part InfinityCategoryFoundations §2.1), if and only
if this holds for every `ḡ` constant at an object of `C`. In particular `f̄` is a limit diagram if and only if every
restriction `Hom_{Fun(K◁, C)}(ḡ, f̄) → Hom_{Fun(K, C)}(ḡ|K, f̄|K)` is a homotopy equivalence, if and only if this
holds for `ḡ` constant at an object. The route: §3.2.3 (a) and the homotopy fiber products of morphism spaces (Part
InfinityCategoryFoundations §10.1.11); for the constant form, source and target of the map
`C_{/f̄} → C_{/f} ×_{D_{/(U ∘ f)}} D_{/(U ∘ f̄)}` of §3.2.1 are right fibrations over `C` (Part
InfinityCategoryFoundations §5.6.4; Tau Ceti `SSet.slice.rightFibration_restrictionMap`), so it is an equivalence
exactly when it is one on the fibers over every object `X` (Part CartesianFibrations §2.2.6), and those fibers are
the morphism spaces from the constant diagram at `X` (Part InfinityCategoryFoundations §10.4.3), the fiber of the
target being a fiber product along a Kan fibration, hence a homotopy fiber product.

*Needs:* §3.2.1, §3.2.3; Part InfinityCategoryFoundations §2.1, §5.6.4, §10.1.11, §10.4.3; Part CartesianFibrations
§2.2.6; Tau Ceti `SSet.slice.rightFibration_restrictionMap`.

### 3.3 Colimits relative to a fibration

Throughout this section `U : E → C` is an inner fibration of ∞-categories.

**3.3.1.** Prove the lifting criterion for relative colimits (Kerodon, Prop. 7.1.7.1, tag 069Q; Ex. 7.1.7.2, tag
02KL; Ex. 7.1.7.3, tag 02KN). A map `q : K▷ → E` is a `U`-colimit diagram if and only if every lifting problem
`K ⋆ ∂Δ[n] → E` over `K ⋆ Δ[n] → C` with `n ≥ 1` whose restriction to `K ⋆ {0} ≅ K▷` is `q` has a solution. An edge
`f : X → Y` of `E` is `U`-cocartesian (Part CartesianFibrations §1.1.1) if and only if it is a `U`-colimit diagram
`Δ[0]▷ = Δ[1] → E`. If `K` is weakly contractible and `U` a left fibration, every map `K▷ → E` is a `U`-colimit
diagram; dually for right fibrations and `U`-limit diagrams. The route: §3.1.4 (b) for `U_{q/}` with the iterated
coslice isomorphism (`SSet.coslice.iteratedIso`); for left fibrations, Part InfinityCategoryFoundations §5.6.8.

*Needs:* §3.1.4, §3.2.1; Part CartesianFibrations §1.1.1, §1.1.2; Part InfinityCategoryFoundations §5.6.8; Tau
Ceti `SSet.coslice.iteratedIso`.

**Checks.**
- The convention is pinned by `U : Δ[1] → Δ[1]` the identity and `q` the edge `0 → 1`: it is `U`-cocartesian and a
  `U`-colimit diagram; for `U : Δ[1] → Δ[0]` the same edge is a `U`-colimit diagram `Δ[1] → Δ[1]` exactly when it is
  a colimit diagram of the one-point diagram `{0}`, which fails because `0 → 1` is not an isomorphism.

**3.3.2.** Prove that left and right fibrations create colimits and limits indexed by weakly contractible simplicial
sets (Kerodon, Cor. 7.1.7.4, tag 02KS; Cor. 7.1.7.5, tag 02KT). If `K` is weakly contractible and `U : E → C` is a left
fibration, `U` creates `K`-indexed colimits; if `C` admits them, so does `E` and `U` preserves them. Dually right
fibrations create `K`-indexed limits. The route: §3.3.1 with §3.2.2 and §2.2.2.

*Needs:* §2.2.2, §3.2.2, §3.3.1.

**Checks.**
- Weak contractibility is needed: the left fibration `Δ[0] ⊔ Δ[0] → Δ[0]` does not create `∅`-indexed colimits, as
  `Δ[0]` has an initial object and `Δ[0] ⊔ Δ[0]` has none.

**3.3.3.** Prove that relative colimits are stable under base change (Kerodon, Prop. 7.1.7.6, tag 069R; Cor. 7.1.7.7,
tag 069S). In a pullback square of ∞-categories `E′ = C′ ×_C E` with `U` an inner fibration, a map `q : K▷ → E′`
whose image in `E` is a `U`-colimit diagram is a `U′`-colimit diagram. The same holds for a categorical pullback
square (Part InfinityCategoryFoundations §8.2) with `U′ : E′ → C′`. The route: §3.3.1, since lifting problems for
`U′` are lifting problems for `U`; for categorical pullbacks, replace the square by a strict pullback along an
isofibration (Part InfinityCategoryFoundations §8.2) and use §3.2.1 (invariance).

*Needs:* §3.2.1, §3.3.1; Part InfinityCategoryFoundations §8.2.

**3.3.4.** Prove the fiberwise description of relative colimits (Kerodon, Cor. 7.1.7.8, tag 02KY; Def. 7.1.7.9, tag
069U; Ex. 7.1.7.10, tag 069V; Rem. 7.1.7.11, tag 069W; Ex. 7.1.7.12, tag 069X; Rem. 7.1.7.13, tag 069Y;
Prop. 7.1.7.14, tag 05J6; Cor. 7.1.7.15, tag 069Z; Cor. 7.1.7.16, tag 06A0). Let `C₀` be an object of `C` and
`q : K▷ → E_{C₀}` a diagram in the fiber. Call `q` an edgewise `U`-colimit diagram if, for every edge `e : C₀ → C₁`
of `C`, its composite with `E_{C₀} ⊆ Δ[1] ×_C E` is a colimit diagram in `Δ[1] ×_C E`. Then: `q` is a `U`-colimit
diagram if and only if it is an edgewise `U`-colimit diagram; a `U`-colimit diagram is a colimit diagram in
`E_{C₀}`; if `U` is locally cartesian (Part CartesianFibrations §2.1.1), `q` is a `U`-colimit diagram if and only if
it is a colimit diagram in `E_{C₀}`; if `U` is locally cocartesian, if and only if it is a colimit diagram in
`E_{C₀}` preserved by every covariant transport functor `e_! : E_{C₀} → E_{C₁}`. In particular, if `U` is locally
cartesian and locally cocartesian, every `e_!` preserves `K`-indexed colimits. The route: §3.3.1 reduces to
`C = Δ[1]`, where the edgewise condition is the definition; for locally (co)cartesian `U`, the morphism spaces of
`Δ[1] ×_C E` into the target fiber are computed by (co)cartesian lifts (Part CartesianFibrations §1.2.12).

*Needs:* §3.3.1, §3.3.3; Part CartesianFibrations §1.2.12, §2.1.1, §3.1; §2.2.1 (for the last statement).

**Checks.**
- For the cocartesian fibration of partially ordered sets of the last Check of §3.1.5, the empty diagram in the fiber
  over `0` has the colimit `x` there, and `x` is not a `U`-colimit of it: the transport `w` of `x` is not initial in
  the fiber over `1`, as the locally cocartesian criterion requires.

**3.3.5.** Prove that relative colimits pass to bases of cartesian fibrations (Kerodon, Prop. 7.1.7.18, tag 02X6). In
a diagram of ∞-categories `E′ → D′ → C′` over `E → D → C`, with both squares pullbacks, the maps `V : E → C` and
`U : D → C` cartesian fibrations and `F : E → D` carrying `V`-cartesian morphisms to `U`-cartesian morphisms, if
`f : K▷ → E′` is an `F′`-colimit diagram then its image in `E` is an `F`-colimit diagram. The route: §3.3.4 applied
fiberwise with §3.1.5 (b).

*Needs:* §3.1.5, §3.3.4; Part CartesianFibrations §1.3.1, §1.3.3.

### Examples

- For a functor of categories `U : 𝒞 → 𝒟`, an object `Y` is `N(U)`-final exactly when every map
  `Hom_𝒞(X, Y) → Hom_𝒟(U X, U Y)` is bijective, since the morphism spaces of nerves are discrete.
- For a left fibration `U : E → C` and `K = Δ[0]`, every edge of `E` is a `U`-colimit diagram (§3.3.1), recovering
  that every edge of a left fibration is cocartesian.

### Dependencies

Layers 1 and 2; Part InfinityCategoryFoundations (slices, morphism spaces, homotopy pullbacks, categorical pullbacks,
recognition of equivalences); Part CartesianFibrations Layers 1–3 (cartesian and cocartesian edges and fibrations,
covariant transport) and §7.4.4 (restriction from a cone); AdjointFunctorsAndLocalizations §4.1.2, §4.2.4, §9.1.2.

## Layer 4: Colimits in functor ∞-categories, fiber products and sections

Colimits in an ∞-category of functors, in an oriented or homotopy fiber product, in a sequential limit of
∞-categories and in an ∞-category of sections of a fibration are computed pointwise, under hypotheses that make the
pointwise colimits exist and be preserved. The key tool is a relative extension result (§4.1.2) that reduces the
pointwise statements to the case `K = ∅`. Every statement has the dual form for limits, obtained by passing to
opposites, and is stated with it. Throughout, `C` is an ∞-category and `B`, `K` are simplicial sets.

### 4.1 Colimits in functor ∞-categories

**4.1.1.** Define levelwise colimit diagrams and prove that colimits in functor ∞-categories are computed levelwise
(Kerodon, Def. 7.1.8.1, tag 05QF; Prop. 7.1.8.2, tag 05QG; Prop. 7.1.8.3, tag 02X9; Cor. 7.1.8.9, tag 02XJ; Warning 7.1.8.16, tag 05QK;
Cor. 7.1.8.15, tag 02XP; HTT, Cor. 5.1.2.3, p. 319). A map `f̄ : K▷ → Fun(B, C)` is a levelwise colimit diagram if
`ev_b ∘ f̄ : K▷ → C` is a colimit diagram for every vertex `b` of `B`; dually levelwise limit diagrams. (a) Every
levelwise colimit diagram is a colimit diagram. (b) If `f : K → Fun(B, C)` is such that every `ev_b ∘ f` has a
colimit in `C`, then `f` extends to a levelwise colimit diagram, so it has a colimit, and an extension of `f` is a
colimit diagram if and only if it is a levelwise colimit diagram. (c) If `C` admits `K`-indexed colimits, so does
`Fun(B, C)`, its colimit diagrams are the levelwise ones, and every evaluation functor preserves `K`-indexed colimits.
Without the pointwise colimits of (b), a colimit diagram in `Fun(B, C)` need not be levelwise. Dually for limits. This
is a headline theorem, stated in `Suggested.lean` as `isColimit_iff_forall_isColimit_evalAt` ((b), with `evalAt` the
evaluation functor `ev_b : Fun(B, C) → C`) and `hasLimitsOfSize_ihom` (the existence of limits in (c), for every
universe of indexing simplicial sets); the existence of colimits in (c) follows from (b) in one step and is not
restated there. The route: (b) existence by §4.1.2 for `U : C → Δ[0]`,
`A = sk₀ B`; (a) by §4.1.3 for `F : C → Δ[0]`.

*Needs:* §4.1.2, §4.1.3; Mathlib `CategoryTheory.ihom`, `CategoryTheory.ihom.ev`, `SSet.const`; Tau
Ceti `SSet.coslice.IsColimit`, `SSet.coslice.map`, `SSet.HasColimitsOfSize`, `SSet.HasLimitsOfSize`.

**Checks.**
- For a category `𝒞` with all small colimits, (c) for `C = N(𝒞)` and `B = N(ℐ)` is the pointwise computation of
  colimits in the functor category `ℐ ⥤ 𝒞` (Mathlib `CategoryTheory.Limits.functorCategoryHasColimitsOfShape`),
  through `Fun(N(ℐ), N(𝒞)) ≅ N(ℐ ⥤ 𝒞)` (Part InfinityCategoryFoundations §1.0.10).

**4.1.2.** Prove the relative extension theorem for colimits in families (Kerodon, Prop. 7.1.8.7, tag 06A5;
Cor. 7.1.8.8, tag 02XG). Let `U : C → D` be an inner fibration of ∞-categories, `A ⊆ B` a simplicial subset containing
every vertex of `B`, and a lifting problem from `(B × K) ⊔_{A × K} (A × K▷)` to `C` over `B × K▷ → D` such that for
every simplex `σ` of `B` not in `A`, with initial vertex `a`, the restriction to `{a} × K▷` is a `U`-colimit diagram.
Then the lifting problem has a solution. In particular, a lifting problem `B × K → C` over `B × K▷ → D` has a
solution extending prescribed `U`-colimit diagrams `f_b : K▷ → C` over `{b} × K▷` for every vertex `b`. The route:
induction on the nondegenerate simplices of `B` not in `A`, each step a lifting problem
`K ⋆ ∂Δ[n] → C` over `K ⋆ Δ[n] → D` of the form of §3.3.1, using `Δ[n] × K▷` filtered by joins.

*Needs:* §3.3.1; Part InfinityCategoryFoundations §5.5.1, §5.6.2, §6.1.

**4.1.3.** Prove that levelwise relative colimits are relative colimits (Kerodon, Prop. 7.1.8.10, tag 02XK;
Cor. 7.1.8.11, tag 02XM; Ex. 7.1.8.12, tag 06A6; Def. 7.1.8.13, tag 06A7; Cor. 7.1.8.14, tag 02XN). Let `F : C → D` be
a functor of ∞-categories, `A ⊆ B` and `F′ : Fun(B, C) → Fun(A, C) ×_{Fun(A, D)} Fun(B, D)` the induced functor. If
`f̄ : K▷ → Fun(B, C)` is such that for every simplex `σ` of `B` not in `A`, with `b = σ(0)`, the composite
`ev_b ∘ f̄` is an `F`-colimit diagram, then `f̄` is an `F′`-colimit diagram. Special cases: for `F = C → Δ[0]` and
the restriction `Fun(B, C) → Fun(A, C)`; for `A = ∅`, a levelwise `F`-colimit diagram (one with every `ev_b ∘ f̄` an
`F`-colimit diagram) is an `F_B`-colimit diagram for `F_B : Fun(B, C) → Fun(B, D)`; for `B = Δ[1]`, `A = {1}`, if
`ev_0 ∘ f̄` is a colimit diagram then `f̄` is an `ev_1`-colimit diagram and a `(ev_0, ev_1)`-colimit diagram. The
route: the lifting criterion of §3.3.1 for `F′`, translated by §4.1.2.

*Needs:* §3.2.1, §3.3.1, §4.1.2.

**4.1.4.** Prove Fubini's theorem for colimits (Kerodon, Cor. 7.1.8.4, tag 06A2; Rem. 7.1.8.5, tag 06A3;
Cor. 7.1.8.6, tag 06A4). Let `F : B × K → C` be a diagram such that each `F(b, •) : K → C` has a colimit. Then the
diagram `f : K → Fun(B, C)`, `k ↦ F(•, k)`, has a colimit; a natural transformation `α : f → G` to a constant diagram
exhibits `G` as a colimit of `f` exactly when every `α_b` exhibits `G(b)` as a colimit of `F(b, •)`; and for a colimit
`G` of `f`, an object of `C` is a colimit of `G` if and only if it is a colimit of `F`. Hence if `C` admits `B`-indexed
and `K`-indexed colimits it admits `(B × K)`-indexed colimits, and the iterated colimits in either order are
isomorphic to the colimit of `F`. Dually for limits. The route: the first two statements are §4.1.1 (b); for the
third, identify `Fun(K, Fun(B, C))` with `Fun(B × K, C)`, under which, for every object `D`, precomposition with `[α]`
is a homotopy equivalence `Hom_{Fun(B, C)}(G, D_B) → Hom_{Fun(B × K, C)}(F, D_{B × K})` (§1.1.1, `α` exhibiting `G`
as a colimit of `f`); so a cocone `β : G → Y_B` exhibits an object `Y` as a colimit of `G` exactly when its composite
with `α` exhibits `Y` as a colimit of `F` (§1.1.1), and every cocone under `F` is such a composite up to homotopy.

*Needs:* §1.1.1, §4.1.1.

### 4.2 Colimits in fiber products and towers

**4.2.1.** Prove the recognition and existence of colimits in oriented fiber products (Kerodon, Lemma 7.1.9.2, tag
06AC; Lemma 7.1.9.3, tag 06AD; Prop. 7.1.9.4, tag 06AE; Cor. 7.1.9.5, tag 06AF). Let `F₀ : C₀ → C`, `F₁ : C₁ → C` be
functors and `C₀ ×⃗_C C₁` the oriented fiber product (Part InfinityCategoryFoundations §10.3.1). (a) A diagram
`q̄ : K▷ → C₀ ×⃗_C C₁` with `F₀ ∘ ev₀ ∘ q̄` a colimit diagram is an `(ev₀, ev₁)`-colimit diagram. (b) If `ev₀ ∘ q̄`,
`ev₁ ∘ q̄` and `F₀ ∘ ev₀ ∘ q̄` are colimit diagrams, `q̄` is a colimit diagram. (c) If `ev₀ ∘ q` has a colimit
preserved by `F₀` and `ev₁ ∘ q` has a colimit, then `q` has a colimit, and an extension is a colimit diagram exactly
when its two projections are. (d) If `C₀` admits `K`-indexed colimits preserved by `F₀` and `C₁` admits `K`-indexed
colimits, the oriented fiber product admits them, computed componentwise. Dually for limits, with the roles of `F₀`
and `F₁` exchanged. The route: (a) §4.1.3 for `B = Δ[1]`; (b) from (a) by §3.2.2; (c), (d) by §4.1.2.

*Needs:* §3.2.2, §4.1.2, §4.1.3; Part InfinityCategoryFoundations §10.3.1, §10.3.2.

**4.2.2.** Prove that categorical pullbacks and sequential limits of isofibrations have pointwise colimits (Kerodon,
Prop. 7.1.9.1, tag 06AA; Rem. 7.1.9.6, tag 06AG; Cor. 7.1.9.7, tag 06AH; Prop. 7.1.9.8, tag 06AJ; Prop. 7.1.9.9, tag
06AL; Cor. 7.1.9.10, tag 06AM). (a) For functors `F₀ : C₀ → C`, `F₁ : C₁ → C` and a diagram `q : K → C₀ ×^h_C C₁` in
the homotopy fiber product (Part InfinityCategoryFoundations §8.2.1) whose projections have colimits preserved by
`F₀` and `F₁`, `q` has a colimit, and an extension is a colimit diagram exactly when both projections are. (b) The same
holds for a categorical pullback square (Part InfinityCategoryFoundations §8.2.2) with corner `C₀₁`; so if `C₀`, `C₁`
admit `K`-indexed colimits preserved by `F₀`, `F₁`, then `C₀₁` admits `K`-indexed colimits and the projections
preserve them. (c) For a tower `⋯ → C₂ → C₁ → C₀` of isofibrations and a diagram `q` in `lim_n C_n` whose components
have colimits preserved by the transition functors, `q` has a colimit computed componentwise; if every `C_n` admits
`K`-indexed colimits preserved by the transition functors, so does `lim_n C_n`. Dually for limits. The route: (a) the
homotopy fiber product is the full subcategory of the oriented one on the triples with an invertible arrow, which is
closed under the colimits of §4.2.1 when both functors preserve them; (b) invariance under the equivalence
`C₀₁ → C₀ ×^h_C C₁` (§2.1.2); (c) the limit of a tower of isofibrations is a categorical limit (Part
InfinityCategoryFoundations §8.3.7), reduced to (a) through the homotopy fiber products of the tower.

*Needs:* §2.1.2, §4.2.1; Part InfinityCategoryFoundations §8.2.1, §8.2.2, §8.2.4, §8.3.7.

### 4.3 Colimits in ∞-categories of sections

Throughout this section `U : E → C` is an inner fibration of simplicial sets and `Fun_{/C}(C, E)` its ∞-category of
sections; Tau Ceti's `SSet.ihomOver` and `SSet.coherentSections` are its carriers.

**4.3.1.** Prove that colimits of sections are computed fiberwise (Kerodon, Prop. 7.1.10.1, tag 06AP; Lemma 7.1.10.8,
tag 06AW). (a) A diagram `q̄ : K▷ → Fun_{/C}(C, E)` whose evaluation `q̄_{C₀} : K▷ → E_{C₀}` at every vertex `C₀` is an
edgewise `U`-colimit diagram (§3.3.4) is a colimit diagram. (b) If `q : K → Fun_{/C}(C, E)` is such that each
`q_{C₀}` extends to a colimit diagram in `E_{C₀}` that is an edgewise `U`-colimit diagram, then `q` has a colimit,
and an extension `q̄` is a colimit diagram if and only if every `q̄_{C₀}` is a colimit diagram in `E_{C₀}`. The
route: (a) by the lifting criterion of §3.3.1 for the restriction maps of sections over the skeleta of `C`, as in
§4.1.2; (b) by §4.1.2 for `B = C` and the fibration `U`, then (a).

*Needs:* §3.3.1, §3.3.4, §4.1.2; Tau Ceti `SSet.ihomOver`, `SSet.coherentSections`.

**4.3.2.** Prove the forms for locally cartesian and locally cocartesian fibrations (Kerodon, Cor. 7.1.10.2, tag
06AQ; Cor. 7.1.10.3, tag 06AR; Cor. 7.1.10.4, tag 06AS; Cor. 7.1.10.5, tag 06AT; Ex. 7.1.10.6, tag 06AU; Cor. 7.1.10.7,
tag 06AV). (a) If `U` is locally cartesian and every fiber `E_{C₀}` admits `K`-indexed colimits, then
`Fun_{/C}(C, E)` admits `K`-indexed colimits, computed fiberwise. (b) If `U` is locally cocartesian and
`q : K → Fun_{/C}(C, E)` is a diagram each of whose evaluations `q_{C₀}` has a colimit in `E_{C₀}` preserved by every
covariant transport functor `e_! : E_{C₀} → E_{C₁}`, then `q` has a colimit, and an extension `q̄` is a colimit
diagram if and only if every `q̄_{C₀}` is a colimit diagram in `E_{C₀}`; so if every fiber admits `K`-indexed colimits
and every covariant transport functor preserves them, the same conclusion as in (a) holds. (c) More
generally the conclusion holds when every fiber admits `K`-indexed colimits and every colimit diagram in a fiber is
an edgewise `U`-colimit diagram. (d) For `U : C × B → B`, a cartesian fibration, (a) recovers §4.1.1 (c). The route:
§4.3.1 with §3.3.4.

*Needs:* §3.3.4, §4.3.1; Part CartesianFibrations §2.1.1, §3.1.

**Checks.**
- The transport hypothesis in (b) is needed: for the cocartesian fibration of partially ordered sets
  `{x < y, z < w, x < w, y < w} → [1]` of §3.1.5, both fibers have initial objects (`x` and `z`) but transport does not
  preserve them, and the ∞-category of sections, the poset of pairs `(e₀ ≤ e₁)` with `e₀ ∈ {x, y}`, `e₁ ∈ {z, w}`,
  is `{(x, w) < (y, w)}`, whose initial object `(x, w)` does not restrict to the initial object `z` of the fiber over
  `1`; so its colimits are not computed fiberwise.

### Examples

- `Fun(Δ[1], C)` admits pushouts whenever `C` does, computed pointwise, and the two evaluation functors preserve them
  (§4.1.1); the projections of `C ×⃗_C C = Fun(Δ[1], C)` give the same computation through §4.2.1.
- For a tower of isofibrations of ∞-categories each with an initial object preserved by the transition functors, the
  limit has an initial object (§4.2.2 (c) with `K = ∅`).

### Dependencies

Layers 1–3; Part InfinityCategoryFoundations (joins, finite simplicial sets, oriented, homotopy and categorical fiber
products, isofibrant towers); Part CartesianFibrations Layers 1–3; Tau Ceti's ∞-categories of sections.

## Layer 5: Cofinality and Theorem A

Final and initial maps of simplicial sets are defined in Part InfinityCategoryFoundations §9.3.1 through the
contravariant and covariant model structures, and Part InfinityCategoryFoundations §9.3–§9.5 proves their closure
properties. Kerodon calls them right cofinal and left cofinal and defines them by the condition on spaces of sections
that Part InfinityCategoryFoundations §9.3.5 proves equivalent; HTT calls final maps cofinal, and Cisinski calls
initial maps cofinal. Tau Ceti's `SSet.IsFinal` is the condition of Theorem A. This layer identifies the three
(§5.1.1, §5.3.1), proves that final maps preserve and detect colimits (§5.2.2), and proves Theorem A and its
consequences. Initial maps go with limits and final maps with colimits.

### 5.1 Cofinal morphisms

**5.1.1.** Prove the dictionary for cofinal morphisms (Kerodon, Def. 7.2.1.1, tag 02N1; Rem. 7.2.1.2, tag 02N2;
Ex. 7.2.1.4, tag 03LQ; Warning 7.2.1.8, tag 02N8). A morphism `f : A → B` of simplicial sets is right cofinal in
Kerodon's sense (for every right fibration `E → B`, restriction `Fun_{/B}(B, E) → Fun_{/B}(A, E)` is a homotopy
equivalence) if and only if it is final (Part InfinityCategoryFoundations §9.3.1), and left cofinal (the same for left
fibrations) if and only if it is initial; `f` is left cofinal exactly when `fᵒᵖ` is right cofinal. For an object `X`
of an ∞-category `C`, `{X} ↪ C` is right cofinal if and only if `X` is final, and left cofinal if and only if `X` is
initial. The following statements of Kerodon §7.2.1 are therefore those of Part InfinityCategoryFoundations: the
cofinal monomorphisms are the one-sided anodyne maps (Kerodon, Prop. 7.2.1.3, tag 02N3; §9.3.2); cofinal maps are weak
homotopy equivalences (Prop. 7.2.1.5 (1), tag 02N5; §9.3.6 (a)); right cancellation and composition (Prop. 7.2.1.6, tag
02N6; Cor. 7.2.1.7, tag 02N7; §9.3.3 (b), (e)); categorical equivalences are cofinal, and cofinality is invariant
under composition with categorical equivalences on either side (Cor. 7.2.1.13, tag 02NC; Prop. 7.2.1.21, tag 02NM;
Cor. 7.2.1.22, tag 02NN; §9.5.5); the factorization criterion (Cor. 7.2.1.15, tag 02NE; §9.3.3 (c)); filtered colimits
and products with a simplicial set (Cor. 7.2.1.17, tag 02NH; Cor. 7.2.1.18, tag 02NJ; Cor. 7.2.1.19, tag 02NK;
§9.3.6 (b), (d)). The route: the first statement is Part InfinityCategoryFoundations §9.3.5, read in Kerodon's terms;
the statement on objects by Part InfinityCategoryFoundations §9.3.2 and §11.3.14.

*Needs:* Part InfinityCategoryFoundations §9.3.1, §9.3.2, §9.3.3, §9.3.5, §9.3.6, §9.5.5, §11.3.14.

**Checks.**
- Handedness witness: the inclusion `{1} ↪ Δ[1]` is right cofinal (final), since `1` is final, and not left cofinal,
  since it is not left anodyne; the projection `Δ[1] → Δ[0]` and the composite `{1} → Δ[0]` are both left cofinal, so
  left cofinal maps do not satisfy two-out-of-three (Kerodon, Warning 7.2.1.8). Tau Ceti's
  `SSet.stdSimplex.isFinal_const_last` and `SSet.stdSimplex.not_isFinal_const_zero` record the right cofinal side for
  `{1}` and `{0}`.

**5.1.2.** Prove the remaining closure properties of cofinal morphisms (Kerodon, Prop. 7.2.1.5 (2), tag 02N5;
Cor. 7.2.1.9, tag 043E; Cor. 7.2.1.14, tag 02ND; Cor. 7.2.1.16, tag 02NF; Cor. 7.2.1.20, tag 02NL; Cor. 7.2.1.23, tag
02NP). (a) A weak homotopy equivalence `f : A → B` with `B` a Kan complex is left and right cofinal. (b) A functor of
∞-categories `F : C → D` with `C` having an initial object `X` is left cofinal if and only if `F(X)` is initial. (c)
For `q : X → S` the following are equivalent: `q` is a left cofinal left fibration; `q` is a right cofinal right
fibration; `q` is a trivial Kan fibration. (d) In a categorical pushout square of simplicial sets (Part
InfinityCategoryFoundations §8.2.23) the pushout of a left cofinal morphism is left cofinal. (e) A product of two left
cofinal morphisms is left cofinal. (f) For diagrams `f₀, f₁ : K → C` in an ∞-category that are isomorphic in
`Fun(K, C)`, `f₀` is left cofinal if and only if `f₁` is. Dually for right cofinal morphisms. The route: (a) every left
fibration over a Kan complex is a Kan fibration, and section spaces of Kan fibrations are invariant under weak
equivalences of the base (Part InfinityCategoryFoundations §1.1, §5.3); (b) by §5.1.1 for `{X} → C` and right
cancellation; (c) by Part InfinityCategoryFoundations §9.3.2 (b); (d) by left properness of the covariant model
structure (Part InfinityCategoryFoundations §9.3.6 (c), §8.2.31); (e) by Part InfinityCategoryFoundations §9.3.6 (b)
and composition; (f) by Part
InfinityCategoryFoundations §9.5.5 applied to an isomorphism `K × Δ[1] → C` or `K × J → C`.

*Needs:* §5.1.1; Part InfinityCategoryFoundations §1.1, §5.3, §8.2.23, §8.2.31, §9.3.2, §9.3.6, §9.5.5, §7.4.

**Checks.**
- (a) needs a Kan complex: `{0} → Δ[1]` is a weak homotopy equivalence and not right cofinal.

**5.1.3.** Prove that localizations and universally localizing morphisms are cofinal (Kerodon, Prop. 7.2.1.10, tag
02N9; Cor. 7.2.1.11, tag 02NA; Cor. 7.2.1.12, tag 02NB). (a) If `f : A → B` exhibits `B` as a localization of `A` at a
collection of edges `W` (Tau Ceti `SSet.IsLocalization f W`; AdjointFunctorsAndLocalizations §8.1.2), then `f` is left
and right cofinal. (b) Every universally localizing morphism (AdjointFunctorsAndLocalizations §12.1.1) is left and
right cofinal. (c) Every simplicial set `C` receives a left and right cofinal map `N(A) → C` from the nerve of a
partially ordered set, with `A` finite when `C` is finite. The route: (a) for a left fibration `E → B`, a section over
`A` inverts `W` automatically, since edges of a left fibration over isomorphisms are isomorphisms, so
`Fun_{/B}(B, E) → Fun_{/B}(A, E)` is the restriction of an equivalence of functor ∞-categories to fibers over a vertex
(AdjointFunctorsAndLocalizations §8.1.2, §8.1.3); (b) from (a); (c) from (b) and AdjointFunctorsAndLocalizations
§13.2.4.

*Needs:* §5.1.1; AdjointFunctorsAndLocalizations §8.1.2, §8.1.3, §12.1.1, §13.2.4; Tau Ceti `SSet.IsLocalization`.

**Checks.**
- The map `Δ[1] → Δ[0]` exhibits `Δ[0]` as the localization of `Δ[1]` at its nondegenerate edge, so it is left and
  right cofinal by (a), in agreement with §5.1.2 (a) for the weak homotopy equivalence `Δ[1] → Δ[0]` to a Kan
  complex; the inclusion `{0} → Δ[1]` is not right cofinal, and it is a localization at no collection of edges, since
  every localization of `Δ[0]` is equivalent to `Δ[0]` and `Δ[1]` is not.

### 5.2 Cofinality and limits

**5.2.1.** Prove the pushout criterion for cofinality (Kerodon, Prop. 7.2.2.1, tag 02NR). For `F : A → B` the
following are equivalent: (1) `F` is left cofinal; (2) the square with vertices `A`, `A◁`, `B`, `B◁` is a categorical
pushout square of simplicial sets (Part InfinityCategoryFoundations §8.2.23); (3) the square with vertices `A`,
`Δ[0] ⋄ A`, `B`, `Δ[0] ⋄ B` (blunt joins, Part InfinityCategoryFoundations §10.2.2) is a categorical pushout square.
Dually for right cofinal maps and right cones. The route: (2) ⇔ (3) by the comparison of joins and blunt joins (Part
InfinityCategoryFoundations §10.2.4); (1) ⇔ (3) because the blunt-join square is a homotopy pushout of the mapping
cylinders, and categorical pushouts along a map to a cone test the covariant equivalences over `B◁` (Part
InfinityCategoryFoundations §9.3.4, §9.6).

*Needs:* §5.1.1; Part InfinityCategoryFoundations §8.2.23, §8.2.24, §9.3.4, §9.6, §10.2.2, §10.2.4.

**5.2.2.** Prove that initial maps preserve and detect limits, and final maps colimits (Kerodon, Cor. 7.2.2.2, tag
02XQ; Cor. 7.2.2.3, tag 02XR; Rem. 7.2.2.4, tag 02NT; Cor. 7.2.2.7, tag 02XS; HTT, Prop. 4.1.1.8, p. 226). Let
`e : A → B` be left cofinal (initial). For every functor of ∞-categories `U : C → D`, a map `f̄ : B◁ → C` is a
`U`-limit diagram if and only if `f̄ ∘ e◁ : A◁ → C` is; in particular `f̄` is a limit diagram if and only if
`f̄ ∘ e◁` is, and a natural transformation `α : C₀ → f` exhibits `C₀` as a limit of `f : B → C` if and only if `α|A`
exhibits `C₀` as a limit of `f|A`. Dually, for `e` right cofinal (final), `f̄ : B▷ → C` is a (`U`-)colimit diagram if
and only if `f̄ ∘ e▷` is. The converse, that a map with this property for all diagrams in `𝒮` is cofinal, is §8.3.5.
This is a headline theorem. For a map into an ∞-category and absolute colimits, its form for Tau Ceti's
`SSet.IsFinal`, equivalently (by §5.3.1) for Kerodon's right cofinal maps, which the pins can express through
`SSet.ihomOver` and `SSet.RightFibration`, is one direction of the colimit characterization of EnhancedDerivedSheaves
§E0.4 (Scope and ownership, below), and `Suggested.lean` does not restate it; its form for the final maps of Part
InfinityCategoryFoundations §9.3.1, defined through the contravariant model structure, has no carrier at the pins. The
route:
§5.2.1 (2) and the invariance of slices under categorical pushouts: the restriction `C_{/f̄} → C_{/f̄ e◁}` is a
categorical equivalence compatible with the projections (Part InfinityCategoryFoundations §8.2.25, §10.3.3), then
§3.2.1.

*Needs:* §1.1.1, §3.2.1, §5.2.1; Part InfinityCategoryFoundations §8.2.25, §10.3.3; Tau Ceti
`SSet.coslice.IsColimit`, `SSet.IsFinal`.

**Checks.**
- For `e : {1} → Δ[1]` (final) and `f̄ : Δ[1]▷ → C`, `f̄` is a colimit diagram exactly when `f̄` carries the edge from
  `1` to the cone point to an isomorphism, which is the colimit condition for `f̄ ∘ e▷ : Δ[1] → C`; for `e : {0} → Δ[1]`,
  which is not final, the diagram `Δ[1] ⋆ Δ[0] → Δ[1]` that is the identity on `Δ[1]` and sends the cone point to `1`
  is a colimit diagram, while its restriction `{0} ⋆ Δ[0] → Δ[1]`, the edge `0 → 1`, is not.

**5.2.3.** Prove that cofinal maps transfer existence, preservation and creation of limits (Kerodon, Cor. 7.2.2.8, tag
02NV; Prop. 7.2.2.9, tag 02XT; Cor. 7.2.2.10, tag 02NS; Cor. 7.2.2.11, tag 02XU; Cor. 7.2.2.12, tag 02NU;
Cor. 7.2.2.13, tag 02NW). Let `e : A → B` be left cofinal. (a) For an inner fibration `U : C → D`, a map `f : B → C`
and `ḡ : B◁ → D` extending `U ∘ f`, there is a `U`-limit diagram extending `f` over `ḡ` if and only if there is one
extending `f ∘ e` over `ḡ ∘ e◁`. (b) A diagram `f : B → C` has a limit if and only if `f ∘ e` has one, with the same
limits. (c) If `C` admits `A`-indexed limits it admits `B`-indexed limits. (d) If `F : C → D` preserves (creates)
`A`-indexed limits, it preserves (creates) `B`-indexed limits. Dually for right cofinal maps and colimits. The route:
(a) through §5.2.2 and the extension of `B◁ ⊔_{A◁} ...` along the categorical pushout of §5.2.1, lifting against the
inner fibration (Part InfinityCategoryFoundations §8.2.31); (b)–(d) from (a) and §5.2.2.

*Needs:* §2.2.2, §5.2.1, §5.2.2; Part InfinityCategoryFoundations §8.2.31.

**5.2.4.** Prove the description of limits indexed by ∞-categories with an initial object (Kerodon, Cor. 7.2.2.5, tag
02XV; Cor. 7.2.2.6, tag 02XW; Cor. 7.2.2.14, tag 039B, whose statement there names a final object where its proof
uses the left cofinal inclusion of an initial one). Let `C` be an ∞-category with an initial object `Y` and
`U : D → E` an inner fibration. A diagram `C◁ → D` is a `U`-limit diagram if and only if it carries the edge
`{Y}◁ ≅ Δ[1]` to a `U`-cartesian morphism; in particular a diagram `C◁ → D` of ∞-categories is a limit diagram if and
only if it carries that edge to an isomorphism. If `U` is a cartesian fibration of ∞-categories and `C` has an
initial object, every lifting problem `C → D` over `C◁ → E` has a solution that is a `U`-limit diagram. Dually for
final objects, colimits and cocartesian morphisms. The route: `{Y} → C` is left cofinal (§5.1.1), so §5.2.2 reduces
to `Δ[0]◁ = Δ[1]`, where `U`-limit diagrams are `U`-cartesian edges (§3.3.1).

*Needs:* §3.3.1, §5.1.1, §5.2.2; Part CartesianFibrations §1.1.1.

**Checks.**
- The limit of a diagram `N([n]) → C` is its value at `0`, the initial object of `[n]`, and its colimit is its value
  at `n`; for `n = 1` the diagram `X₀ → X₁` has limit `X₀` and colimit `X₁`, and these differ unless the morphism is
  an isomorphism.
- The existence statement needs an initial object, not a final one: for `E = Δ[0]`, `D` the nerve of the partially
  ordered set `{a < c, b < c}` and `C = Λ[2, 2]`, the nerve of `{0 < 2, 1 < 2}`, whose vertex `2` is final while `C`
  has no initial object, the lifting problem given by the cospan `a → c ← b` has no `U`-limit solution, since `a` and
  `b` have no common lower bound in `D`.

### 5.3 Theorem A

**5.3.1.** Prove Theorem A for ∞-categories and identify Tau Ceti's final maps (Kerodon, Thm 7.2.3.1, tag 02NY;
Rem. 7.2.3.2, tag 02NZ; HTT, Thm 4.1.3.1, p. 236). Let `F : C → D` be a morphism of simplicial sets with `D` an
∞-category. Then `F` is left cofinal if and only if `C ×_D D_{/X}` is weakly contractible for every object `X` of `D`,
and right cofinal if and only if `C ×_D D_{X/}` is weakly contractible for every `X`; the slices may be replaced by
the oriented fiber products `C ×⃗_D {X}` and `{X} ×⃗_D C`. Consequently, for `D` an ∞-category, Tau Ceti's
`SSet.IsFinal F` holds if and only if `F` is final (Part InfinityCategoryFoundations §9.3.1). This is a headline
theorem. Through Kerodon's right cofinal maps (§5.1.1), its comparison with `SSet.IsFinal` is the Theorem A of
EnhancedDerivedSheaves §E0.4, which compares `SSet.IsFinal` with Joyal's definition through right fibrations, and
`Suggested.lean` does not restate it; its form for the final maps of Part InfinityCategoryFoundations §9.3.1 has no
carrier at the pins. The route (Kerodon's): by §5.2.1 the question is whether the cone square is a categorical pushout;
test it against the fibers over each `X` using the slice diagonal equivalences (Part InfinityCategoryFoundations
§10.3.9) and the covariant model structure, where the fiber of `C ×_D D_{X/}` computes the derived pullback of the
cone square; `SSet.IsFinal` unfolds to the condition on `SSet.comma F X = C ×_D D_{X/}`, and Tau Ceti's weak
contractibility (constant maps into Kan complexes are homotopy equivalences) is Kerodon's (`K → Δ[0]` a weak homotopy
equivalence) by `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`.

*Needs:* §5.1.1, §5.2.1; Part InfinityCategoryFoundations §9.3.4, §9.6, §10.3.9; Tau Ceti `SSet.IsFinal`,
`SSet.isFinal_iff`, `SSet.comma`, `SSet.IsWeaklyContractible`,
`SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`.

**Checks.**
- Quillen's Theorem A (Kerodon, Ex. 7.2.3.3, tag 02P0): for a functor of categories `F : 𝒞 → 𝒟` whose structured-arrow
  categories `StructuredArrow X F` (objects `(c, X → F c)`) have weakly contractible nerves, `N(F)` is right cofinal, hence a weak homotopy
  equivalence; this is Tau Ceti's `CategoryTheory.Functor.isFinal_nerveMap_iff` read through §5.3.1, and
  `CategoryTheory.Functor.final_of_isFinal_nerveMap` gives Mathlib's `Functor.Final`.
- For the inclusion of a terminal vertex, `SSet.IsTerminalVertex.isFinal_const` agrees with §5.1.1.

**5.3.2.** Prove the criterion for linearly ordered sets (Kerodon, Cor. 7.2.3.4, tag 03U2). For a nondecreasing
function `f : S → T` of linearly ordered sets, `N(f)` is right cofinal if and only if `f` is cofinal in the order
sense: every `t ∈ T` satisfies `t ≤ f(s)` for some `s ∈ S`. The route: §5.3.1, since `S ×_T T_{t/}` is the nerve of
the linearly ordered set `{s : t ≤ f(s)}`, weakly contractible exactly when nonempty.

*Needs:* §5.3.1; Mathlib `CategoryTheory.nerve`.

**Checks.**
- `ℕ → ℕ`, `n ↦ 2n` is cofinal and `N` of it is right cofinal; the inclusion `{0} → ℕ` is not; for `T = [1]`,
  `{0} → [1]` fails the order condition at `t = 1`.

**5.3.3.** Prove that adjoints are cofinal (Kerodon, Cor. 7.2.3.7, tag 02P3; Ex. 7.2.3.8, tag 03J7; Cor. 7.2.3.9, tag
02P4). A left adjoint functor of ∞-categories is left cofinal and a right adjoint is right cofinal; in particular the
inclusion of a reflective subcategory is right cofinal and that of a coreflective subcategory left cofinal. The
diagonal `C → Fun(K, C)` is right cofinal if and only if every coslice `C_{f/}`, `f : K → C`, is weakly contractible.
The route: for a right adjoint `G : D → C` with left adjoint `F`, `D ×_C C_{X/}` has the initial object given by the
unit at `X` (AdjointFunctorsAndLocalizations §6.1.3), so it is weakly contractible (Part InfinityCategoryFoundations
§11.3.15); then §5.3.1.

*Needs:* §5.3.1; AdjointFunctorsAndLocalizations §4.2.4, §6.1.3; Part InfinityCategoryFoundations §11.3.15.

**5.3.4.** Prove that cofinality is stable under pullback along cocartesian fibrations (Kerodon, Prop. 7.2.3.10, tag
02P6; Cor. 7.2.3.11, tag 02P7; Ex. 7.2.3.12, tag 03J8). In a pullback square of simplicial sets `C′ = D′ ×_D C` with
`π : C → D` a cocartesian fibration, if `F : D′ → D` is right cofinal (right anodyne) then so is the projection
`C′ → C`. For a cocartesian fibration of ∞-categories `C → D` and a final object `X` of `D`, the inclusion of the fiber
`C_X ⊆ C` is right anodyne, hence right cofinal. The route (Kerodon's): by the factorization of §5.1.1 it suffices
that `F` is right anodyne, and since the class of maps whose base changes along all cocartesian fibrations are right
anodyne is weakly saturated, that `F` is a horn inclusion `Λ[n, i] ⊆ Δ[n]` with `0 < i ≤ n`; over `Δ[n]` the
cocartesian fibration has a scaffold `holim→(G) → C` (Part CartesianFibrations §4.3.2), the base change of the horn
inclusion to `holim→(G)` is right anodyne (Part CartesianFibrations §6.1.1), and the scaffolds are categorical
equivalences stable under base change (Part CartesianFibrations §4.3.9, §6.1.2), so §5.1.1 (invariance under
categorical equivalences) concludes; the last statement by Part InfinityCategoryFoundations §11.3.14 applied to `{X}
⊆ D`.

*Needs:* §5.1.1; Part InfinityCategoryFoundations §11.3.14; Part CartesianFibrations §1.3.1, §4.3.2, §4.3.9, §6.1.1,
§6.1.2.

**5.3.5.** Prove the criteria for right cofinality by base change (Kerodon, Cor. 7.2.3.13, tag 05ZU). For
`F : C → D` the following are equivalent: (1) `F` is right cofinal; (2) for every cocartesian fibration `D̃ → D` the
projection `C ×_D D̃ → D̃` is right cofinal; (3) for every left fibration `D̃ → D` the projection `C ×_D D̃ → D̃` is a
weak homotopy equivalence; (4) for every left fibration `D̃ → D` with `D̃` weakly contractible, `C ×_D D̃` is weakly
contractible. The route: (1) ⇒ (2) by §5.3.4; (2) ⇒ (3) by Part InfinityCategoryFoundations §9.3.6 (a); (3) ⇒ (4)
trivially; (4) ⇒ (1) by §5.3.1 for the left fibrations `D_{X/} → D` after replacing `D` by an ∞-category (§5.1.1;
Part InfinityCategoryFoundations §9.5.5).

*Needs:* §5.1.1, §5.3.1, §5.3.4; Part InfinityCategoryFoundations §9.3.6, §9.5.5.

**5.3.6.** Prove the fiberwise cofinality criterion (Kerodon, Cor. 7.2.3.14, tag 03LR). Let `U : E → C` and
`U′ : E′ → C` be cartesian fibrations and `F : E′ → E` a map over `C` carrying `U′`-cartesian edges to `U`-cartesian
edges. Then `F` is right cofinal if and only if every map of fibers `F_C : E′_C → E_C` is right cofinal. The route:
§5.3.5 (4) for the left fibrations over `E`, which restrict to left fibrations over the fibers, using that the
fibers' inclusions are right cofinal in the slices of the cartesian fibration (§5.3.4 dually).

*Needs:* §5.3.4, §5.3.5; Part CartesianFibrations §1.3.1.

**5.3.7.** Prove the description of limit diagrams that invert all edges (Kerodon, Cor. 7.2.3.5, tag 02XX;
Cor. 7.2.3.6, tag 02XY). (a) For a weakly contractible simplicial set `A` and `f̄ : A◁ → C`, `f̄` carries every edge
to an isomorphism if and only if `f̄|A` does and `f̄` is a limit diagram. (b) If `C` has an initial object `Y` and
`F : C◁ → D` carries `{Y}◁ ≅ Δ[1]` to an isomorphism, `F` is a `U`-limit diagram for every functor `U : D → E`.
Dually for colimits. The route: (a) a diagram inverting all edges factors through the localization of `A` at all
edges, a Kan complex weakly equivalent to a point, and §5.1.2 (a) with §5.2.2; (b) §5.2.4 and §3.1.2.

*Needs:* §3.1.2, §5.1.2, §5.1.3, §5.2.2, §5.2.4.

### Examples

- The inclusion `ℕ ⊆ ℕ ∪ {∞}` (with `∞` largest) is not right cofinal, while `ℕ → ℕ`, `n ↦ n + 1` is (§5.3.2); the
  diagonal `N(ℕ) → N(ℕ × ℕ)` is right cofinal, since every pair is bounded by a diagonal element and the relevant
  slices are nerves of nonempty filtered posets.
- A reflective subcategory inclusion is right cofinal (§5.3.3), so colimits of diagrams indexed by `C` may be computed
  over a reflective subcategory of `C`.

### Dependencies

Layers 1–3; Part InfinityCategoryFoundations §9.3–§9.6 (final and initial maps, the covariant and contravariant
model structures), §8.2 (categorical pushouts), §10.2–§10.3 (blunt joins, slice diagonals), §11.3 (final objects);
AdjointFunctorsAndLocalizations §6.1.3, §8.1, §12.1, §13.2.4 (adjoints, localizations, the poset theorem); Tau Ceti's
`SSet.IsFinal` and its nerve comparison.

## Layer 6: Kan extensions

A Kan extension is defined pointwise: `F : C → D` is a left Kan extension of `F₀ : K → D` along `δ : K → C` when, at
every object `C`, the value `F(C)` is a colimit of `F₀` restricted to `K ×_C C_{/C}`. Tau Ceti already has the
comma simplicial set `SSet.comma δ C = K ×_C C_{C/}` and the pointwise cone `SSet.comma.pointwiseCone` of a right Kan
extension; this layer defines Kan extensions through them, treats Kan extensions along full subcategories and
relative to a functor, and proves pointwise existence (§6.5.2), the universal property (§6.6.2), the Kan extension
adjunction (§6.6.3) and the universal property of the ∞-category of Kan extended functors (§6.6.5). Every statement
has a right Kan extension form, obtained by passing to opposites, stated with it. Throughout, `C` and `D` are
∞-categories, `δ : K → C` and `F₀ : K → D` are diagrams, `K_{/C} = K ×_C C_{/C}` and `K_{C/} = K ×_C C_{C/}`.

### 6.1 Kan extensions along a diagram

**6.1.1.** Define left and right Kan extensions along a diagram and compare them with the library's pointwise cones
(Kerodon, Notation 7.3.1.1, tag 02Y8; Def. 7.3.1.2, tag 02Y9; Rem. 7.3.1.3, tag 02YA; Warning 7.3.1.4, tag 02YB;
Var. 7.3.1.5, tag 02YC). A natural transformation `α : F ∘ δ → F₀` exhibits `F : C → D` as
a right Kan extension of `F₀` along `δ` if, for every object `C`, the composite of `F(γ′) : F(C) → (F ∘ δ)|K_{C/}`
(from the coslice diagonal, Part InfinityCategoryFoundations §10.3.6) with `α|K_{C/}` exhibits `F(C)` as a limit of
`F₀|K_{C/}` (§1.1.1); dually `β : F₀ → F ∘ δ` exhibits `F` as a left Kan extension if each `β_C` exhibits `F(C)` as a
colimit of `F₀|K_{/C}`. When `F ∘ δ = F₀` and `α` is the identity, `α` exhibits a right Kan extension if and only if
`SSet.comma.pointwiseCone δ C F h` is a limit cone (`SSet.slice.IsLimit`) for every vertex `C`. API:
- the conditions depend only on the homotopy classes `[α]`, `[β]` (Kerodon, Rem. 7.3.1.10, tag 02YG);
- duality: `β` exhibits a left Kan extension if and only if `βᵒᵖ` exhibits `Fᵒᵖ` as a right Kan extension of `F₀ᵒᵖ`
  along `δᵒᵖ` (Kerodon, Rem. 7.3.1.6, tag 02YD);
- invariance under an isomorphism `F₀ ≅ F₀′` of `Fun(K, D)`, and under composites with natural isomorphisms of `F`
  (Kerodon, Rem. 7.3.1.11, tag 02YH; Rem. 7.3.1.12, tag 02YJ);
- change of target: if `G : D → D′` is fully faithful and `G(α)` exhibits a right Kan extension then `α` does; the
  converse holds for an equivalence `G` (Kerodon, Rem. 7.3.1.13, tag 02YK);
- for `δ : K → Δ[0]`, `α` exhibits `F` as a right Kan extension exactly when it exhibits the object `F` as a limit
  of `F₀` (Kerodon, Ex. 7.3.1.7, tag 02YE); for `δ = id_C`, `α : F → G` exhibits `F` as a right Kan extension of `G`
  if and only if `α` is an isomorphism (Kerodon, Ex. 7.3.1.8, tag 02YF).

*Needs:* §1.1.1, §1.1.2; Part InfinityCategoryFoundations §10.3.6, §10.3.9, §12.1; Tau Ceti `SSet.comma`,
`SSet.comma.cone`, `SSet.comma.pointwiseCone`, `SSet.slice.IsLimit`.

**Checks.**
- If `SSet.comma δ C` is empty, `F` is right Kan extended at `C` exactly when `F(C)` is final in `D`
  (`SSet.comma.isLimit_pointwiseCone_iff_of_not_nonempty`); for `δ : {0} → Δ[1]` and `C = 1`, `K_{1/}` is empty, so
  a right Kan extension `F : Δ[1] → D` of an object `X` at `0` has `F(1)` final, while a left Kan extension has
  `F(1) ≅ X`, since `K_{/1} = {0 → 1}` is a point.

**6.1.2.** Prove the change-of-diagram and fully faithful properties (Kerodon, Prop. 7.3.1.14, tag 02YL;
Cor. 7.3.1.15, tag 06ME; Prop. 7.3.1.16, tag 02YM; Cor. 7.3.1.17, tag 02YN; Prop. 7.3.1.18, tag 039N). (a) For a
categorical equivalence `ε : K′ → K`, `α` exhibits a right Kan extension of `F₀` along `δ` if and only if the induced
`α′` exhibits one of `F₀ ∘ ε` along `δ ∘ ε`. (b) Kan extensions along isomorphic diagrams `δ ≅ δ′ : K → C`
correspond under composition with the isomorphism. (c) If `δ = G ∘ δ₀` with `G : C₀ → C` fully faithful and `α`
exhibits `F` as a right Kan extension along `δ`, it exhibits `F ∘ G` as one along `δ₀`; if `G` is an equivalence the
converse holds. (d) If `G : C₀ → C` is fully faithful and `α : F ∘ G → F₀` exhibits a right Kan extension along `G`,
then `α` is an isomorphism of `Fun(C₀, D)`. (e) If `δ` exhibits `C` as a localization of `K` (Tau Ceti
`SSet.IsLocalization`) and `α` is an isomorphism, `α` exhibits a right Kan extension. Dually for left Kan extensions.
The route: (a) by the categorical equivalences `K′_{C/} → K_{C/}` (Part InfinityCategoryFoundations §10.3.3) and
§5.1.1; (c) since `C₀ ×_C C_{C/} → (C₀)_{C/}`-comparison is an equivalence for fully faithful `G`; (d) from (c) with
`δ₀ = id` and §6.1.1; (e) the projection `C_{C/} → C` is a left fibration (`SSet.coslice.leftFibration_π`) and
`K_{C/} → K` is its pullback along `δ`, so `δ_{C/} : K_{C/} → C_{C/}` is a localization
(AdjointFunctorsAndLocalizations §11.1.3), hence left cofinal (§5.1.3); by §5.2.2 the cone from `F(C)` exhibits it as
a limit of `(F ∘ δ)|K_{C/}` if and only if it exhibits it as a limit of the restriction of `F` to `C_{C/}`, which
holds since `id_C` is initial in `C_{C/}` and the cone's component there is the identity (§5.2.4).

*Needs:* §5.1.1, §5.1.3, §5.2.2, §5.2.4, §6.1.1; Part InfinityCategoryFoundations §10.3.3, §12.1;
AdjointFunctorsAndLocalizations §11.1.3; Tau Ceti `SSet.IsLocalization`, `SSet.coslice.leftFibration_π`.

### 6.2 Kan extensions along full subcategories

**6.2.1.** Define functors Kan extended from a full subcategory (Kerodon, Def. 7.3.2.1, tag 02YQ; Rem. 7.3.2.2, tag
02YR; Exercise 7.3.2.3, tag 02YS; Rem. 7.3.2.4, tag 04K2; Def. 7.3.2.9, tag 02YX; Warning 7.3.2.10, tag 02YY). For a
full subcategory `C₀ ⊆ C` and an object `C`, `F : C → D` is left Kan extended from `C₀` at `C` if the composite
`(C₀ ×_C C_{/C})▷ → (C_{/C})▷ → C → D`, through the slice contraction (Part InfinityCategoryFoundations §5.5.12), is a
colimit diagram; right Kan extended at `C` if the dual composite through `C_{C/}` is a limit diagram; left (right)
Kan extended from `C₀` if this holds at every object. A functor `F` is a left Kan extension of `F₀ : C₀ → D` if it is
left Kan extended from `C₀` and `F|C₀ = F₀`. API:
- `F` is right Kan extended from `C₀` if and only if `Fᵒᵖ` is left Kan extended from `C₀ᵒᵖ`;
- every functor is left and right Kan extended from `C₀` at each object of `C₀` (generalized in §6.3.1);
- for `F : B ⋆ C → D` viewed as `f : C → D_{F|B/}`, `f` is left Kan extended from `C₀` if and only if `F` is left Kan
  extended from `B ⋆ C₀` (by §1.1.4, the statement on coslices);
- for a functor of categories `F : 𝒞 → 𝒟` and a full subcategory `𝒞₀`, `N(F)` is left Kan extended from `N(𝒞₀)`
  if and only if `F` is pointwise left Kan extended from `𝒞₀` in the sense of ordinary category theory (Kerodon,
  Def. 7.3.0.1, tag 02Y2; Ex. 7.3.2.5, tag 02YT).

*Needs:* §1.1.4, §6.1.1; Part InfinityCategoryFoundations §5.5.12, §5.5.17.

**Checks.**
- The difference between "left Kan extension of `F₀`" (equality on `C₀`) and "left Kan extension of `F₀` along the
  inclusion" (a transformation `F₀ → F|C₀` exhibiting it) is only up to isomorphism (Kerodon, Warning 7.3.2.10):
  §6.2.2 shows that the second transformation is always an isomorphism.

**6.2.2.** Prove the comparison with Kan extensions along the inclusion (Kerodon, Prop. 7.3.2.6, tag 02YU;
Cor. 7.3.2.7, tag 02YV; Cor. 7.3.2.8, tag 02YW). For `ι : C₀ ⊆ C` and `F₀ = F|C₀`, `F` is left Kan extended from `C₀`
if and only if the identity `F₀ → F ∘ ι` exhibits `F` as a left Kan extension of `F₀` along `ι`; a transformation
`β : F₀ → F|C₀` exhibits `F` as a left Kan extension along `ι` if and only if `F` is left Kan extended from `C₀` and
`β` is an isomorphism; and `F₀` has a left Kan extension along `ι` if and only if some `F` left Kan extended from
`C₀` restricts to `F₀`. The route: the slice contraction identifies `C₀ ×_C C_{/C}`-diagrams of §6.2.1 with those
of §6.1.1 up to the coslice diagonal equivalence (Part InfinityCategoryFoundations §10.3.9), then §6.1.2 (d) and the
lifting of isomorphisms along the isofibration `Fun(C, D) → Fun(C₀, D)` (Part InfinityCategoryFoundations §7.2).

*Needs:* §6.1.1, §6.1.2, §6.2.1; Part InfinityCategoryFoundations §7.2, §10.3.9.

**6.2.3.** Prove the comparison through relative joins (Kerodon, Prop. 7.3.2.11, tag 02YZ; Warning 7.3.2.12, tag
02Z0; Cor. 7.3.2.13, tag 02Z1; Cor. 7.3.2.14, tag 03U3). Let `δ : K → C` be a functor of ∞-categories and
`F : K ⋆_C C → D` a functor on the relative join (Part CartesianFibrations §3.2) with restrictions `F₀ = F|K`,
`F₁ = F|C`, giving `β : F₀ → F₁ ∘ δ`. Then `F` is left Kan extended from `K` if and only if `β` exhibits `F₁` as a
left Kan extension of `F₀` along `δ`; and `δ`-left Kan extensions of `F₀` exist exactly when such an `F` exists. For
a cocartesian fibration `U : C → Δ[1]` with fibers `C₀`, `C₁` and covariant transport `G : C₀ → C₁` with
`β : id → G`, a functor `F : C → D` is left Kan extended from `C₀` if and only if `F(β)` exhibits `F|C₁` as a left Kan
extension of `F|C₀` along `G`. The route: `K ⋆_C C`, the relative join, has `K ×_{K ⋆_C C} (K ⋆_C C)_{/C} ≅ K_{/C}`
over `K` (Part CartesianFibrations §3.2), so the conditions match by §6.2.1; for `U : C → Δ[1]`, the fibration is
equivalent to the relative join of `G` (Part CartesianFibrations §3.2.15, with §3.2.12). For a general diagram `δ`, not a functor
of ∞-categories, the relative join is not an ∞-category and only the second form is available (Kerodon, Warning
7.3.2.12).

*Needs:* §6.1.1, §6.2.1, §6.2.2; Part CartesianFibrations §3.1, §3.2.

### 6.3 Relative Kan extensions

**6.3.1.** Define relative Kan extensions (Kerodon, Def. 7.3.3.1, tag 02Z3; Rem. 7.3.3.2, tag 02Z4; Rem. 7.3.3.3, tag
03Y2; Rem. 7.3.3.4, tag 02Z5; Ex. 7.3.3.5, tag 02Z7; Ex. 7.3.3.6, tag 043F; Prop. 7.3.3.7, tag 02Z8; Ex. 7.3.3.8, tag
03U4; Ex. 7.3.3.9, tag 02Z9; Ex. 7.3.3.10, tag 02ZA; Rem. 7.3.3.15, tag 02ZB; Rem. 7.3.3.16, tag 02ZC; Rem. 7.3.3.17,
tag 02ZD; Rem. 7.3.3.19, tag 02ZE; Rem. 7.3.3.20, tag 02ZF; HTT, Def. 4.3.2.2, p. 271). For functors `F : C → D`, `U : D → E` and a full
subcategory `C₀ ⊆ C`, `F` is `U`-left Kan extended from `C₀` at `C` if the composite of §6.2.1 is a `U`-colimit
diagram (§3.2.1), and `U`-left Kan extended from `C₀` if this holds at every object; dually `U`-right Kan extended.
API:
- for `U : D → Δ[0]` these are the notions of §6.2.1; `F` is `U`-right Kan extended if and only if `Fᵒᵖ` is
  `Uᵒᵖ`-left Kan extended; for `U` fully faithful every `F` is `U`-left and `U`-right Kan extended;
- `F` is `U`-left Kan extended from `∅` exactly when it carries every object to a `U`-initial object (§3.1.1);
- at an object isomorphic to an object of `C₀`, every `F` is `U`-left and `U`-right Kan extended from `C₀`; in
  particular every `F` is `U`-left Kan extended from `C` itself;
- a functor `F̄ : C▷ → D` is a `U`-colimit diagram if and only if it is `U`-left Kan extended from `C`, and
  `F̄` is `U`-left Kan extended from `C₀▷` if and only if `F̄|C` is `U`-left Kan extended from `C₀`;
- invariance under isomorphism of `U` and of `F`, and under equivalences of the arrow `U`; transitivity: if `U ∘ F`
  is `V`-left Kan extended from `C₀`, then `F` is `U`-left Kan extended if and only if it is `(V ∘ U)`-left Kan
  extended, and if `U ∘ F` is left Kan extended, `F` is left Kan extended if and only if it is `U`-left Kan extended;
- `F` is `U`-left Kan extended from `C₀` at `C` if and only if `(C, F)` satisfies the corresponding condition for the
  evaluation functor `C × Fun(C, D) → D` (Kerodon, Rem. 7.3.3.3).

*Needs:* §3.1.1, §3.1.2, §3.2.1, §3.2.2, §6.2.1.

**6.3.2.** Prove the descriptions of Kan extensions from coreflective subcategories and from initial objects (Kerodon,
Prop. 7.3.3.11, tag 039R; Cor. 7.3.3.12, tag 039S; Cor. 7.3.3.13, tag 043G; Cor. 7.3.3.14, tag 05E0). Let
`U : D → E` be an inner fibration and `C₀ ⊆ C` a coreflective subcategory (AdjointFunctorsAndLocalizations §4.1.2)
with coreflection functor `T : C → C₀`. The following are equivalent: `F` is `U`-left Kan extended from `C₀`; `F`
carries every morphism exhibiting a `C₀`-coreflection to a `U`-cocartesian morphism; `F` carries every morphism `e`
with `T(e)` an isomorphism to a `U`-cocartesian morphism. For `U : D → Δ[0]`, "`U`-cocartesian" becomes
"isomorphism". If `C` has an initial object, `F` is `U`-left Kan extended from the full subcategory `C_init` of
initial objects if and only if `F` carries every morphism to a `U`-cocartesian morphism; and `F` is left Kan
extended from `C_init` if and only if it inverts every morphism, if and only if it is isomorphic to a constant
functor. The route: `C₀ ×_C C_{/C}` has the final object given by the coreflection of `C` (AdjointFunctorsAndLocalizations
§6.1.3), so §5.2.4 reduces the condition to that morphism.

*Needs:* §5.2.4, §6.3.1; AdjointFunctorsAndLocalizations §4.1.2, §4.2.4, §6.1.3; Part CartesianFibrations §1.1.1.

**Checks.**
- For `C = N([1])`, `C₀ = {0}` (coreflective: the coreflection of `1` is `0 → 1`), a functor `F : N([1]) → D` is left
  Kan extended from `{0}` exactly when `F(0 → 1)` is an isomorphism, matching the Check of §6.1.1.

**6.3.3.** Prove change of source and base change for relative Kan extensions (Kerodon, Prop. 7.3.3.18, tag 03U5;
Prop. 7.3.3.21, tag 02ZG; Cor. 7.3.3.22, tag 02ZJ; Cor. 7.3.3.23, tag 02ZK; Rem. 7.3.3.24, tag 05J9). (a) For a
replete full subcategory `C₀ ⊆ C`, an equivalence `G : B → C` and `B₀ = C₀ ×_C B`, `F` is `U`-left Kan extended from
`C₀` if and only if `F ∘ G` is `U`-left Kan extended from `B₀`. (b) Let `U : D → B` and `V : E → B` be inner
fibrations of ∞-categories, `H : D → E` a functor with `V ∘ H = U`, `B′ → B` a functor, `E′ = B′ ×_B E` and
`D′ = B′ ×_B D = E′ ×_E D`, with projection `G : D′ → D` and `H′ : D′ → E′` induced by `H`, and let `F : C → D′` be a
functor. If `G ∘ F` is `H`-left Kan extended from `C₀`, then `F` is `H′`-left Kan extended from `C₀`; conversely when
`U` and `V` are cartesian fibrations and `H` carries `U`-cartesian morphisms to `V`-cartesian morphisms (Kerodon's
Prop. 7.3.3.21 (2) names `G` there, where its types and its proof through Prop. 7.1.7.18 require `H`). (c) Let
`U : D → E` be an inner fibration of ∞-categories, `E′ → E` a functor, `U′ : D′ = E′ ×_E D → E′` the pullback with
projection `G : D′ → D`, and `F : C → D′` a functor. If `G ∘ F` is `U`-left Kan extended from `C₀`, then `F` is
`U′`-left Kan extended from `C₀`; conversely when `U` is a cartesian fibration. (d) For an inner fibration
`U : D → E` and `F : C → D_E` into a fiber, `U`-left Kan extended implies left Kan extended in `D_E`, conversely when
`U` is cartesian; in general `F` is `U`-left Kan extended exactly when its composites with `D_E ⊆ Δ[1] ×_E D` are
left Kan extended for every morphism `E → E′`. The route: §3.3.3, §3.3.4 and §3.3.5 applied at each object.

*Needs:* §3.3.3, §3.3.4, §3.3.5, §6.3.1; Part InfinityCategoryFoundations §10.3.10.

### 6.4 Kan extensions along cocartesian fibrations

**6.4.1.** Prove that Kan extensions along cocartesian fibrations are computed fiberwise (Kerodon, Prop. 7.3.4.1, tag
02ZM; Cor. 7.3.4.2, tag 02ZN; Prop. 7.3.4.3, tag 02ZP). Let `δ : K → C` be a cocartesian fibration of ∞-categories.
(a) `β : F₀ → F ∘ δ` exhibits `F` as a left Kan extension of `F₀` along `δ` if and only if, for every object `C`,
its restriction to the fiber `K_C` exhibits `F(C)` as a colimit of `F₀|K_C`. (b) For `F : K ⋆_C C → D` and
`U : D → E`, `F` is `U`-left Kan extended from `K` if and only if every `F_C : K_C▷ ≅ K_C ⋆_{C} {C} → D` is a
`U`-colimit diagram. The route: the inclusion of the fiber `K_C ⊆ K_{/C}` is right cofinal (§5.3.4, the fiber over
the final object `id_C` of `C_{/C}`), so §5.2.2 applies; (b) through §6.2.3.

*Needs:* §5.2.2, §5.3.4, §6.1.1, §6.2.3, §6.3.1; Part CartesianFibrations §3.2.

**6.4.2.** Prove the existence of Kan extensions along cocartesian fibrations (Kerodon, Lemma 7.3.4.5, tag 02ZR;
Lemma 7.3.4.6, tag 02ZU; Prop. 7.3.4.4, tag 02ZQ; Prop. 7.3.4.7, tag 02ZW; Cor. 7.3.4.8, tag 02ZY). Let
`δ : K → C` be a cocartesian fibration of ∞-categories and `U : D → E` an isofibration. A lifting problem
`K → D` over `K ⋆_C C → E` has a solution that is `U`-left Kan extended from `K` if and only if, for every object
`C`, the restricted problem over `K_C▷` has a solution that is a `U`-colimit diagram. In particular `F₀ : K → D` has
a left Kan extension along `δ` if and only if every `F₀|K_C` has a colimit in `D`. The route: induction over the
simplices of `C` (Kerodon, Lemma 7.3.4.5), each step a lifting problem of the form of §4.1.2 relative to the
cocartesian fibration, then §6.4.1 (b).

*Needs:* §4.1.2, §6.4.1; Part CartesianFibrations §3.2; Part InfinityCategoryFoundations §7.1.

### 6.5 Existence of Kan extensions

**6.5.1.** Prove the relative existence criterion (Kerodon, Prop. 7.3.5.5, tag 0302; Ex. 7.3.5.6, tag 043H). Let
`C₀ ⊆ C` be a full subcategory and `U : D → E` an isofibration. A lifting problem `C₀ → D` over `G : C → E` has a
solution that is `U`-left Kan extended from `C₀` if and only if, for every object `C`, the induced lifting problem
`C₀ ×_C C_{/C} → D` over `(C₀ ×_C C_{/C})▷ → C → E` has a solution that is a `U`-colimit diagram. For `C₀ = ∅`: if
every `G(C)` lifts to a `U`-initial object, `G` lifts to a functor carrying every object to a `U`-initial object.
The route (Kerodon's): the oriented fiber product `K = C₀ ×⃗_C C` maps to `C` by evaluation at the target, a
cocartesian fibration (Part CartesianFibrations §7.4) whose fiber over `C` is `C₀ ×⃗_C {C}`, equivalent to
`C₀ ×_C C_{/C}` by the slice diagonal (Part InfinityCategoryFoundations §10.3.9); by §5.2.3 (a) the fiberwise lifting
problems have `U`-colimit solutions, so §6.4.2 solves the lifting problem on the relative join `K ⋆_C C`, and
restriction along the diagonal `C₀ → K` gives the solution.

*Needs:* §5.2.3, §6.3.1, §6.4.2; Part CartesianFibrations §3.2, §7.4; Part InfinityCategoryFoundations §10.3.1,
§10.3.9.

**6.5.2.** Prove the pointwise existence criterion (Kerodon, Prop. 7.3.5.1, tag 0300; Cor. 7.3.5.2, tag 0301;
Cor. 7.3.5.8, tag 0307; HTT, Lemma 4.3.2.13, p. 282). `F₀ : K → D` has a left Kan extension along `δ : K → C` if and
only if every diagram `K_{/C} → K → D` has a colimit in `D`, and a right Kan extension if and only if every
`K_{C/} → D` has a limit; so if `D` admits `K_{/C}`-indexed colimits for every `C`, every `F₀` has a left Kan
extension. For a full subcategory `C₀ ⊆ C`, `F₀ : C₀ → D` has a left Kan extension `F : C → D` (with `F|C₀ = F₀`)
if and only if every `C₀ ×_C C_{/C} → D` has a colimit. The route: the second statement is §6.5.1 for
`U : D → Δ[0]`; for a general `δ`, replace `K` by an ∞-category through a categorical equivalence (§6.1.2 (a)) and
`δ` by an inner fibration, so that `K` is a full subcategory of the relative join `K ⋆_C C`, and apply §6.2.3.

*Needs:* §6.1.2, §6.2.3, §6.5.1; Part InfinityCategoryFoundations §7.6.

**Checks.**
- For `δ : {0} → Δ[1]`: `K_{/0}` and `K_{/1}` are points, so every `F₀ : {0} → D` has a left Kan extension, with
  `F(1) ≅ F₀(0)`; `K_{0/}` is a point and `K_{1/}` is empty, so a right Kan extension exists exactly when `D` has a
  final object, matching the Check of §6.1.1.

**6.5.3.** Prove the existence criterion along the projection of a homotopy colimit (Kerodon, Cor. 7.3.5.3, tag 039T;
Rem. 7.3.5.4, tag 039U). For a category `𝒞`, a diagram `G : 𝒞 → SSet` and `F₀ : holim→(G) → D` (Part
CartesianFibrations §4.2.1), `F₀` has a left Kan extension along the projection `holim→(G) → N(𝒞)` if and only if
every restriction `F₀|G(C)` has a colimit, and `β : F₀ → F ∘ U` exhibits a left Kan extension exactly when every
`β_C` exhibits `F(C)` as a colimit of `F₀|G(C)`. The route: the inclusion
`G(C) ⊆ N(𝒞_{/C}) ×_{N(𝒞)} holim→(G)` is right anodyne (Part CartesianFibrations §6.1.1), hence right cofinal, so
§6.5.2 and §5.2.3 (b) apply.

*Needs:* §5.2.3, §6.5.2; Part CartesianFibrations §4.2.1, §6.1.1.

**6.5.4.** Prove the existence of relative Kan extensions from coreflective subcategories and initial objects
(Kerodon, Cor. 7.3.5.7, tag 043J; Cor. 7.3.5.9, tag 047U; Cor. 7.3.5.10, tag 039V; Cor. 7.3.5.11, tag 043K). (a) For
a coreflective `C₀ ⊆ C` and an isofibration `U`, a lifting problem `C₀ → D` over `G : C → E` has a `U`-left Kan
extended solution if and only if, for every morphism `u : C′ → C` exhibiting a `C₀`-coreflection, `G(u)` lifts to a
`U`-cocartesian morphism with source `F₀(C′)`; in particular it always has one when `U` is a cocartesian fibration,
for instance when `C` has an initial object and `C₀ = C_init`. (b) If `U : D → C` is a cartesian fibration whose
fibers have initial objects, `Fun_{/C}(C, D)` has an initial object, namely any section taking initial values in
every fiber. The route: (a) §6.5.1 with §6.3.2; (b) §6.5.1 for `C₀ = ∅` relative to the cartesian fibration, with
§3.1.5 (c).

*Needs:* §3.1.5, §6.3.2, §6.5.1; Part CartesianFibrations §1.3.1.

### 6.6 The universal property of Kan extensions

**6.6.1.** Prove the homotopy pullback property of relative Kan extensions (Kerodon, Prop. 7.3.6.7, tag 030F;
Rem. 7.3.6.8, tag 030H; Cor. 7.3.6.9, tag 030M; Cor. 7.3.6.12, tag 030N; Cor. 7.3.6.13, tag 030Q). Let `U : D → E`
be a functor, `C₀ ⊆ C` a full subcategory and `F, G : C → D` functors. If `F` is `U`-left Kan extended from `C₀` or
`G` is `U`-right Kan extended from `C₀`, the square of morphism spaces with corners `Hom_{Fun(C, D)}(F, G)`,
`Hom_{Fun(C₀, D)}(F|C₀, G|C₀)`, `Hom_{Fun(C, E)}(U F, U G)`, `Hom_{Fun(C₀, E)}(U F|C₀, U G|C₀)` is a homotopy pullback
square; for `U : D → Δ[0]` the restriction map `Hom_{Fun(C, D)}(F, G) → Hom_{Fun(C₀, D)}(F|C₀, G|C₀)` is a trivial
Kan fibration. Conversely, if the lifting problem `C₀ → D` over `U ∘ F` has some `U`-left Kan extended solution,
then `F` is `U`-left Kan extended from `C₀` if and only if these squares are homotopy pullbacks for every `G`; for
`U : D → Δ[0]`, if and only if every restriction map is a homotopy equivalence, if and only if every one is a
trivial Kan fibration. The route: induction over the nondegenerate simplices of `C` not in `C₀`, each step the
homotopy pullback criterion §3.2.5 for the `U`-colimit diagram at an object; the horizontal maps are Kan fibrations
(Part InfinityCategoryFoundations §10.1.9).

*Needs:* §3.2.5, §4.1.2, §6.3.1; Part InfinityCategoryFoundations §2.1, §10.1.8, §10.1.9.

**6.6.2.** Prove the universal property of left Kan extensions (Kerodon, Prop. 7.3.6.1, tag 0309; Warning 7.3.6.2,
tag 030A; Cor. 7.3.6.5, tag 030D; Rem. 7.3.6.6, tag 030E; HTT, Prop. 4.3.2.17, p. 284). If `β : F₀ → F ∘ δ` exhibits
`F` as a left Kan extension of `F₀` along `δ`, then for every functor `G : C → D` the composite
`Hom_{Fun(C, D)}(F, G) → Hom_{Fun(K, D)}(F ∘ δ, G ∘ δ) → Hom_{Fun(K, D)}(F₀, G ∘ δ)` (restriction, then
precomposition with `[β]`) is a homotopy equivalence. Conversely, if `F₀` has some left Kan extension along `δ`,
then `β : F₀ → F ∘ δ` exhibits `F` as one if and only if these maps are homotopy equivalences for every `G`, if and
only if they are bijective on `π₀` (on homotopy categories) for every `G`. Hence a left Kan extension, when it
exists, is unique up to isomorphism in `Fun(C, D)`. The existence hypothesis cannot be dropped: a transformation can
have the universal property without exhibiting a pointwise Kan extension (Kerodon, Warning 7.3.6.2). The route:
§6.6.1 for `U : D → Δ[0]` and the relative join of §6.2.3, which reduces `δ` to the inclusion of a full
subcategory.

*Needs:* §6.2.3, §6.6.1; Part InfinityCategoryFoundations §10.1, §10.4.8.

**6.6.3.** Prove that left Kan extension is left adjoint to restriction (Kerodon, Cor. 7.3.6.3, tag 030B;
Cor. 7.3.6.4, tag 030C; HTT, Prop. 4.3.3.7, p. 288). If every diagram `F₀ : K → D` has a left Kan extension along
`δ : K → C`, in particular if `D` admits `K_{/C}`-indexed colimits for every object `C`, then restriction
`δ^* : Fun(C, D) → Fun(K, D)` admits a left adjoint (AdjointFunctorsAndLocalizations §2.1.2) carrying each `F₀` to a
left Kan extension of `F₀` along `δ`, the unit at `F₀` exhibiting it. For `δ : K → Δ[0]` this is the colimit functor
of §1.2.2. Dually, if every `F₀` has a right Kan extension along `δ`, in particular if `D` admits `K_{C/}`-indexed
limits for every object `C`, restriction has a right adjoint carrying each `F₀` to a right Kan extension of `F₀`
along `δ`, the counit at `F₀` exhibiting it. This is a headline theorem. `Suggested.lean` states the existence of the
right adjoint, under the hypothesis on `K_{C/}`-indexed limits (Tau Ceti's `SSet.comma δ C` is `K_{C/}`), as
`isLeftAdjoint_restriction`; the clause on its values is not stated there, the pinned libraries having no Kan
extensions along an arbitrary diagram exhibited by a natural transformation, and along a full subcategory it is the
statement of §6.6.5. The route: the local existence criterion (AdjointFunctorsAndLocalizations §6.1.1, dual form), whose pointwise condition
is the universal property of §6.6.2, and §6.5.2 for the existence.

*Needs:* §1.2.2, §6.5.2, §6.6.2; AdjointFunctorsAndLocalizations §2.1.2, §2.2.1, §6.1.1, §6.1.2; Mathlib
`CategoryTheory.MonoidalClosed.pre`, `CategoryTheory.Bicategory.IsLeftAdjoint`; Tau Ceti `SSet.comma`.

**Checks.**
- For `δ : {0} → Δ[1]` and any `D`, the left adjoint of `ev₀ : Fun(Δ[1], D) → D` sends `X` to the identity `X → X`,
  and the right adjoint (which exists when `D` has a final object `∗`) sends `X` to `X → ∗`; the left adjoint exists
  for every `D`. The hypothesis on right Kan extensions is sufficient, not necessary: for `D = Δ[0] ⊔ Δ[0]`, which
  has no final object, no object has a right Kan extension along `δ`, although every map `Δ[1] → D` is constant, so
  that `ev₀` is an isomorphism and has a right adjoint (a witness for Kerodon, Warning 7.3.6.2, in its right form).
  For `D` the nerve of the partially ordered set `{y < z₁, y < z₂}` the right adjoint does not exist: its value at
  `y` would be an arrow `y → B` with `z₁ ≤ B` and `z₂ ≤ B`.

**6.6.4.** Prove the morphism spaces out of functors carrying all morphisms to cocartesian morphisms (Kerodon,
Cor. 7.3.6.10, tag 043M; Cor. 7.3.6.11, tag 043N). Let `C` have an initial object `C₀` and `U : D → E` be a
cocartesian fibration. For functors `F, G : C → D` over a fixed `C → E` with `F` carrying every morphism to a
`U`-cocartesian morphism, evaluation at `C₀` is a homotopy equivalence
`Hom_{Fun_{/E}(C, D)}(F, G) → Hom_{D_{E₀}}(F(C₀), G(C₀))`. If moreover `D_{E₀}` has an initial object, `Fun_{/E}(C, D)`
has an initial object, characterized by an initial value at `C₀` and cocartesian images of all morphisms. The route:
§6.3.2 and §6.6.1 for `C₀ = C_init`.

*Needs:* §6.3.2, §6.6.1.

**6.6.5.** Prove the universal property of the ∞-category of Kan extended functors (Kerodon, Thm 7.3.6.14, tag 030R;
Cor. 7.3.6.15, tag 030S; HTT, Prop. 4.3.2.15, p. 284). Let `C₀ ⊆ C` be a full subcategory and `U : D → E` an
isofibration of ∞-categories. Let `Fun′(C, D) ⊆ Fun(C, D)` be the full subcategory of functors `U`-left Kan extended
from `C₀`, and `B` the full subcategory of `Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)` of the lifting problems for which,
at every object `C`, the induced lifting problem over `(C₀ ×_C C_{/C})▷` has a solution that is a `U`-colimit
diagram. Then the restriction map `Fun(C, D) → Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)` restricts to a trivial Kan
fibration `Fun′(C, D) → B`. In particular, for `U : D → Δ[0]`, restriction from the functors left Kan extended from
`C₀` to the functors `C₀ → D` whose diagrams `C₀ ×_C C_{/C} → D` have colimits is a trivial Kan fibration. Dually for
the functors `U`-right Kan extended from `C₀`, with `U`-limit diagrams and the lifting problems over
`(C₀ ×_C C_{C/})◁`. This is a headline theorem, stated in `Suggested.lean` in that right form as
`exists_trivialFibration_relRightKanExtendedFunctors`, for the full subcategory `C₀` on a predicate of the objects
(Tau Ceti's `SSet.fullEnhancedSubcategory`) and for `U` an isofibration (Tau Ceti's `SSet.CategoricalFibration`):
`relRightKanExtendedFunctors` is the full subcategory of the functors `U`-right Kan extended from `C₀`, read through
Tau Ceti's tautological cones `SSet.comma.coneMap` and the predicate `IsRelLimitDiagram` of §3.2.1,
`relRightKanExtendable` is the full subcategory `B`, and `restrictionToPullback` is the restriction map. The route: essential surjectivity is §6.5.1; full faithfulness and the trivial
fibration property are §6.6.1 applied in families, with the restriction map an isofibration (Part
InfinityCategoryFoundations §7.2, §8.3.4).

*Needs:* §3.2.1, §6.5.1, §6.6.1; Part InfinityCategoryFoundations §7.2, §7.3, §8.3.4; Mathlib
`CategoryTheory.Limits.pullback`; Tau Ceti `SSet.fullEnhancedSubcategory`, `SSet.CategoricalFibration`,
`SSet.comma.coneMap`, `SSet.comma.π`.

### Examples

- For a category `𝒞` with small colimits and functors of small categories `ℐ → 𝒥`, the left adjoint of §6.6.3 for
  `N(ℐ) → N(𝒥)` and `D = N(𝒞)` is, on homotopy categories, Mathlib's pointwise left Kan extension
  (`CategoryTheory.Functor.lan`).
- For `C = K◁` and `δ` the inclusion `K ⊆ K◁`, a right Kan extension of `F₀ : K → D` along `δ` is a limit diagram
  extending `F₀`, and §6.6.5 recovers the trivial Kan fibration of limit diagrams of §3.2.4.

### Dependencies

Layers 1–5; Part InfinityCategoryFoundations (slices and slice contractions, oriented fiber products, morphism spaces,
isofibrations); Part CartesianFibrations §3.1–§3.2, §4.2, §7.4 (transport, relative joins, homotopy colimits, path
fibrations); AdjointFunctorsAndLocalizations §2.1.2, §4.1.2, §6.1 (adjunctions, coreflections, local existence),
§11.1.3 (base change of localizations); Tau Ceti's comma simplicial sets, pointwise cones and coslice left
fibrations.

## Layer 7: Transitivity of Kan extensions and Kan extensions in families

This layer proves that Kan extensions compose and interact well with colimits (§7.1), that Kan extensions can be
formed in relative exponentials, objectwise in a family (§7.2), and that relative colimits along a cocartesian
fibration are computed in the fibers when the transport functors preserve them (§7.3). Throughout, `F : C → D` and
`U : D → E` are functors of ∞-categories and `C₀ ⊆ C` is a full subcategory.

### 7.1 Transitivity of Kan extensions

**7.1.1.** Prove that colimits of Kan extended functors are computed on the subcategory (Kerodon, Prop. 7.3.8.1, tag
030V; Cor. 7.3.8.2, tag 06AX; Cor. 7.3.8.3, tag 030Y; Cor. 7.3.8.19, tag 031B; Cor. 7.3.8.20, tag 031E). Let
`F̄ : C▷ → D` with `F = F̄|C` `U`-left Kan extended from `C₀`. Then `F̄` is a `U`-colimit diagram if and only if
`F̄|C₀▷` is; a lifting problem `C → D` over `C▷ → E` has a `U`-colimit solution if and only if the restricted
problem over `C₀▷` has one (for an inner fibration `U`); `F` has a colimit if and only if `F|C₀` has one. For a
diagram `F̄ : K▷ → D` carrying every vertex of `K` to a `U`-initial object, `F̄` is a `U`-colimit diagram if and only
if it carries the cone point to a `U`-initial object. The route (Kerodon's): by the constant form of §3.2.5 (dually),
`F̄` is a `U`-colimit diagram exactly when, for every object `D` of `D`, the square of morphism spaces from `F̄` to
the constant functor at `D` that restricts from `C▷` to `C` is a homotopy pullback square; the square that restricts
from `C` to `C₀` is one by §6.6.1, so by transitivity (Part InfinityCategoryFoundations §2.1) the condition is that
the composite rectangle, restricting from `C▷` to `C₀`, is one. The constant functors on `C▷` and on `C₀▷` are right
Kan extended from the cone point (§6.3.2, dually), so by §6.6.1 and two out of three, restriction from `C▷` to `C₀▷`
is a homotopy equivalence on the morphism spaces into them, in `D` and in `E`; the rectangle is thus levelwise
equivalent to the square of §3.2.5 for `F̄|C₀▷`, and homotopy invariance (Part InfinityCategoryFoundations §2.1)
concludes. For the lifting problem, a `U`-colimit solution over `C₀▷` extends to a solution over `C▷` through the
trivial Kan fibration of §7.1.5, which is a `U`-colimit diagram by the first statement; the statement on colimits is
the case `E = Δ[0]`. The case of `U`-initial values is `C₀ = ∅` (§6.3.1), after replacing `K` by an ∞-category
through an inner anodyne map (§5.2.2 with §5.1.1).

*Needs:* §3.2.5, §5.1.1, §5.2.2, §6.3.1, §6.3.2, §6.6.1, §7.1.5; Part InfinityCategoryFoundations §2.1.

**7.1.2.** Prove Fubini's theorem for relative colimits and the closure of colimit diagrams under colimits (Kerodon,
Cor. 7.3.8.4, tag 06AY; Var. 7.3.8.5, tag 06AZ; Cor. 7.3.8.6, tag 06B0; Cor. 7.3.8.7, tag 06TJ; Cor. 7.3.8.8, tag
06B1). (a) Let `F : K▷ × L▷ → D` be such that every `F(k, •) : L▷ → D`, `k` a vertex of `K`, is a `U`-colimit diagram;
then the following are equivalent: (1) `F(•, w) : K▷ → D` is a `U`-colimit diagram; (2) the restriction of `F` to
`(K × L)▷ ⊆ K▷ × L▷` is a `U`-colimit diagram. If also every `F(•, l)` is a `U`-colimit diagram, these are equivalent
to `F(v, •)` being one. (b) The `U`-colimit diagrams `K▷ → D`, and in particular the colimit diagrams, are closed
under levelwise `U`-colimits in `Fun(K▷, D)`. (c) For every `n`, the `n`-truncated objects of an ∞-category are closed
under limits. The route (Kerodon's): after replacing `K` and `L` by ∞-categories (§5.2.2 with §5.1.1), let
`C = K × L▷`, so that `C▷` is the full subcategory of `K▷ × L▷` on `C` and `(v, w)`; the inclusion `K × {w} ⊆ C` is
right cofinal (§5.1.1, products with the final object `w`), so (1) says that `F|C▷` is a `U`-colimit diagram (§5.2.2);
`F|C` is `U`-left Kan extended from `K × L` because every `F(k, •)` is a `U`-colimit diagram (§6.4.1 for the
cocartesian fibration `K × L▷ → K`), and §7.1.1 gives the equivalence with (2); (b) by (a) and §4.1.3; (c) by (b)
dually, since `n`-truncatedness of an object is the limit condition of §1.1.6 (a).

*Needs:* §1.1.6, §4.1.3, §5.1.1, §5.2.2, §6.4.1, §7.1.1.

**Checks.**
- (c) fails for colimits: in `𝒮` the discrete objects `Δ[0]` (two copies) and `Δ[0]` have the pushout
  `Δ[0] ⊔_{Δ[0] ⊔ Δ[0]} Δ[0]`, a circle, which is not `0`-truncated.

**7.1.3.** Prove that Kan extensions pull back along right fibrations (Kerodon, Prop. 7.3.8.9, tag 030Z;
Cor. 7.3.8.10, tag 0310; Cor. 7.3.8.11, tag 0311). Let `V : B → C` be a right fibration of ∞-categories and
`B₀ = C₀ ×_C B`. For every object `B` of `B`, `F ∘ V` is `U`-left Kan extended from `B₀` at `B` if and only if `F` is
`U`-left Kan extended from `C₀` at `V(B)`; hence if `F` is `U`-left Kan extended from `C₀` so is `F ∘ V`, and the
converse holds when every fiber of `V` is nonempty. The route: since `V` is a right fibration, the map of slices
`B_{/B} → C_{/V(B)}` is a trivial Kan fibration (Tau Ceti `SSet.slice.rlp_map_of_rightFibration`), and so is its base
change `B₀ ×_B B_{/B} → C₀ ×_C C_{/V(B)}`; a trivial Kan fibration is a categorical equivalence (Part
InfinityCategoryFoundations §7.6), hence right cofinal (§5.1.1), so the two `U`-colimit conditions agree by §5.2.2.

*Needs:* §5.1.1, §5.2.2, §6.3.1; Part InfinityCategoryFoundations §7.6; Tau Ceti
`SSet.slice.rlp_map_of_rightFibration`.

**7.1.4.** Prove transitivity of Kan extensions along full subcategories (Kerodon, Prop. 7.3.8.12, tag 0312;
Cor. 7.3.8.14, tag 0314; Cor. 7.3.8.15, tag 0315; HTT, Prop. 4.3.2.8, p. 277). For full subcategories `C₀ ⊆ C₁ ⊆ C`,
`F` is `U`-left Kan extended from `C₀` if and only if `F` is `U`-left Kan extended from `C₁` and `F|C₁` is `U`-left Kan
extended from `C₀`. Being `U`-left Kan extended from `C₀` at an object is invariant under isomorphism of the object.
The route (Kerodon's): induction reduces to comparing the `U`-colimit conditions over `C₀ ×_C C_{/C}` and
`C₁ ×_C C_{/C}`; the restriction of `F` to `(C₁ ×_C C_{/C})▷` is `U`-left Kan extended from `C₀ ×_C C_{/C}` by §7.1.3
applied to the right fibration `C₁ ×_C C_{/C} → C₁`, and §7.1.1 concludes.

*Needs:* §6.3.1, §7.1.1, §7.1.3.

**Checks.**
- For `C = N([2])`, `C₀ = {0}`, `C₁ = {0, 1}`, a functor `F : N([2]) → D` is left Kan extended from `{0}` exactly
  when `F(0 → 1)` and `F(0 → 2)` are isomorphisms, which is the conjunction of "`F` is left Kan extended from `{0, 1}`"
  (`F(1 → 2)` invertible) and "`F|{0, 1}` is left Kan extended from `{0}`" (`F(0 → 1)` invertible).

**7.1.5.** Prove that coslices under a Kan extended functor are computed on the subcategory (Kerodon,
Prop. 7.3.8.16, tag 0316; Cor. 7.3.8.17, tag 0319; Cor. 7.3.8.18, tag 031A). If `F` is `U`-left Kan extended from
`C₀` and `F₀ = F|C₀`, the restriction map `D_{F/} → D_{F₀/} ×_{E_{(U ∘ F₀)/}} E_{(U ∘ F)/}` is an equivalence of
∞-categories, and a trivial Kan fibration when `U` is an inner fibration; for `U : D → Δ[0]`, `D_{F/} → D_{F₀/}` is a
trivial Kan fibration. The route (Kerodon's): source and target are left fibrations over `D` (Part
InfinityCategoryFoundations §5.6.4; Tau Ceti `SSet.coslice.leftFibration_restrictionMap`), so by the fiberwise
criterion for left fibrations (Part CartesianFibrations §2.2.6, applied to opposites) it suffices that the map of
fibers over every object `D` be a homotopy equivalence; those fibers are the morphism spaces from `F`, `F₀`, `U ∘ F`
and `U ∘ F₀` to the constant functors at `D` and `U(D)` (Part InfinityCategoryFoundations §10.4.3), so the condition
is that the square of §6.6.1 for the constant functor at `D` is a homotopy pullback square (Part
InfinityCategoryFoundations §2.1). For an inner
fibration `U` the map is moreover a left fibration (`SSet.coslice.leftFibration_restrictionMap`), hence an
isofibration, and an isofibration that is an equivalence of ∞-categories is a trivial Kan fibration (Part
InfinityCategoryFoundations §7.6).

*Needs:* §6.6.1; Part InfinityCategoryFoundations §2.1, §5.6.4, §7.6, §10.4.3; Part CartesianFibrations §2.2.6; Tau
Ceti `SSet.coslice.leftFibration_restrictionMap`.

**7.1.6.** Prove the extension of Kan extended functors to larger subcategories (Kerodon, Prop. 7.3.8.22, tag 031F;
Cor. 7.3.8.23, tag 031L). Let `C ⊆ 𝒞` be a full subcategory of an ∞-category `𝒞`, `U : D → E` an isofibration and
`F : C → D` a functor `U`-left Kan extended from `C₀ ⊆ C`. A lifting problem `C → D` over `𝒞 → E` has a solution that
is `U`-left Kan extended from `C` if and only if the problem `C₀ → D` over `𝒞 → E` has a solution `U`-left Kan
extended from `C₀`; in particular `F` has a left Kan extension `𝒞 → D` if and only if `F|C₀` has one. The route:
§6.5.1 with §7.1.4.

*Needs:* §6.5.1, §7.1.4.

**7.1.7.** Prove transitivity of Kan extensions along composites (Kerodon, Prop. 7.3.8.24, tag 031M; Prop. 7.3.8.25,
tag 031N; Cor. 7.3.8.26, tag 039X). Let `G : C₀ → C₁` and `H : C₁ → C₂` be functors and
`α : F₀ → F₁ ∘ G` exhibit `F₁` as a left Kan extension of `F₀` along `G`. For `β : F₁ → F₂ ∘ H`, `β` exhibits `F₂` as
a left Kan extension of `F₁` along `H` if and only if the composite `γ : F₀ → F₂ ∘ H ∘ G` exhibits `F₂` as a left Kan
extension of `F₀` along `H ∘ G`; and `F₁` has a left Kan extension along `H` if and only if `F₀` has one along
`H ∘ G`. For a diagram `δ : K → C` and `α : F₀ → F ∘ δ` exhibiting a left Kan extension, `F` has a colimit if and only
if `F₀` has one, and `β : F → X` exhibits a colimit of `F` exactly when `β|K ∘ α` exhibits one of `F₀`. The route:
reduce to full subcategories through relative joins (§6.2.3), with `C₀ ⊆ C₀ ⋆_{C₁} C₁ ⊆ (C₀ ⋆_{C₁} C₁) ⋆_{C₂} C₂`,
and apply §7.1.4; the colimit statement is the case `C₂ = Δ[0]`.

*Needs:* §6.2.3, §6.5.2, §7.1.4; Part CartesianFibrations §3.2.

### 7.2 Kan extensions in relative exponentials

**7.2.1.** Prove that Kan extensions in relative exponentials are computed in the total space (Kerodon, Thm 7.3.7.1,
tag 047W; Cor. 7.3.7.3, tag 047Y; Cor. 7.3.7.4, tag 047Z; Cor. 7.3.7.5, tag 0480; Lemma 7.3.7.10, tag 0485). Let
`U : C → B` be an exponentiable inner fibration of ∞-categories (Part InfinityCategoryFoundations §8.3.12), `V : D → E`
a functor and `V′ : Fun(C/B, D) → Fun(C/B, E)` postcomposition with `V` on the relative exponentials (Part
InfinityCategoryFoundations §8.3.10). Let `f : A → Fun(C/B, D)` be a functor, corresponding to `A → B` and
`F : A ×_B C → D`, and `A₀ ⊆ A` a full subcategory. If `F` is `V`-left Kan extended from `A₀ ×_B C`, then `f` is
`V′`-left Kan extended from `A₀`. In particular, if `F` is left Kan extended from `A₀ ×_B C`, then `f` is `π`-left Kan
extended from `A₀` for the projection `π : Fun(C/B, D) → B`; and for `B = Δ[0]`, if `F : A × C → D` is (`V`-)left Kan
extended from `A₀ × C`, then `f : A → Fun(C, D)` is (`V′`-)left Kan extended from `A₀`. The route (Kerodon's): reduce
to an object `A` of `A` and the diagram `(A₀ ×_A A_{/A})▷ → Fun(C/B, D)`; the `V′`-colimit condition is checked by
Kerodon's Lemma 7.3.7.10, a criterion for a full subcategory of `Fun_{/E}(K▷, D)` to consist of `V`-colimit diagrams,
whose hypothesis is supplied by §6.6.5 applied to `F` over the exponentiable `U` (Part InfinityCategoryFoundations
§8.3.11, §8.3.13).

*Needs:* §6.6.5, §6.3.1; Part InfinityCategoryFoundations §8.3.10, §8.3.11, §8.3.12, §8.3.13.

**7.2.2.** Prove the colimit and cocartesian consequences (Kerodon, Prop. 7.3.7.13, tag 0488; Cor. 7.3.7.6, tag 0481;
Cor. 7.3.7.9, tag 0484). With `U`, `V`, `V′` as in §7.2.1: (a) for an ∞-category `K` and `f : K▷ → Fun(C/B, D)`,
corresponding to `K▷ → B` and `F : K▷ ×_B C → D`, if `F` is `V`-left Kan extended from `K ×_B C` then `f` is a
`V′`-colimit diagram; (b) if `V` is an isofibration, a morphism of `Fun(C/B, D)` corresponding to a morphism `e` of
`B` and `f : Δ[1] ×_B C → D` is `V′`-cocartesian when `f` is `V`-left Kan extended from `{0} ×_B C`; for `D → Δ[0]`
it is then `π`-cocartesian. The route: (a) is §7.2.1 for `A = K▷`, `A₀ = K` with §6.3.1 (`U`-colimit diagrams are
`U`-left Kan extended from the base); (b) is (a) for `K = Δ[0]` with §3.3.1.

*Needs:* §3.3.1, §6.3.1, §7.2.1.

### 7.3 Relative colimits for cocartesian fibrations

**7.3.1.** Prove the existence of relative colimits for cocartesian fibrations (Kerodon, Prop. 7.3.9.1, tag 06B2;
Cor. 7.3.9.2, tag 0320; Prop. 7.3.9.5, tag 031W). For a cocartesian fibration `U : D → E` of ∞-categories and a
simplicial set `K`, the following are equivalent: (1) every fiber `D_E` admits `K`-indexed colimits and every
covariant transport functor `u_! : D_E → D_{E′}` preserves them; (2) every lifting problem `K → D` over `K▷ → E`
has a solution that is a `U`-colimit diagram. Consequently, if every fiber admits `C₀ ×_C C_{/C}`-indexed colimits
preserved by every transport functor, every lifting problem `C₀ → D` over `C → E` has a solution that is `U`-left
Kan extended from `C₀`. The route: given a lifting problem over `g : K▷ → E` with cone point over `E₀`, transport the
diagram along `g` into the fiber `D_{E₀}` by a natural transformation with `U`-cocartesian components (Kerodon,
Prop. 7.3.9.5, from the cocartesian lifting property, Part CartesianFibrations §1.3.1); a `U`-colimit of the
transported diagram in the fiber exists by §3.3.4 (the locally cocartesian criterion) and transfers back by §7.3.2;
the converse by §3.3.4; the Kan extension statement by §6.5.1.

*Needs:* §3.3.4, §6.5.1, §7.3.2; Part CartesianFibrations §1.3.1, §3.1.

**7.3.2.** Prove that relative colimit diagrams are invariant under cocartesian transformations (Kerodon,
Prop. 7.3.9.3, tag 031R; Cor. 7.3.9.4, tag 031V). Let `U : D → E` be an inner fibration and `α : F₀ → F₁` a natural
transformation of diagrams `K▷ → D` whose components are `U`-cocartesian. If `F₀` is a `U`-colimit diagram then so is
`F₁`; if `F₁` is a `U`-colimit diagram and `α` is an isomorphism at the cone point, then `F₀` is one. For a
cocartesian fibration `U`, a weakly contractible `K` and `f̄ : K▷ → D`, `f̄` carries every edge to a `U`-cocartesian
morphism if and only if `f̄|K` does and `f̄` is a `U`-colimit diagram. The route: through the homotopy pullback
criterion §3.2.5 and the morphism-space description of cocartesian morphisms (Part CartesianFibrations §1.2.1);
the last statement as §5.3.7.

*Needs:* §3.2.5, §5.3.7; Part CartesianFibrations §1.2.1.

### Examples

- For the cocartesian fibration `C × E → E`, the fibers are `C` and the transport functors identities, so §7.3.1
  recovers that relative colimits in `C × E` over `E` exist exactly when `C` admits the colimits.
- For `A = Δ[1]`, `A₀ = {0}` and `B = Δ[0]`: the subcategory `{0} × C ⊆ Δ[1] × C` is coreflective, so
  `F : Δ[1] × C → D` is left Kan extended from it exactly when every `F(0, c) → F(1, c)` is invertible (§6.3.2), and
  §7.2.1 concludes that the corresponding edge of `Fun(C, D)` is left Kan extended from `{0}`, that is, an
  isomorphism — the pointwise criterion for natural isomorphisms.

### Dependencies

Layers 1–6; Part InfinityCategoryFoundations §2.1 (homotopy pullback squares), §5.6 (slices of left and right
fibrations), §7.6 (trivial Kan fibrations), §8.3.10–§8.3.13 (relative exponentials and exponentiable morphisms),
§10.4.3 (fibers of coslices); Part CartesianFibrations §1.2–§1.3, §2.2.6, §3.1–§3.2 (cocartesian edges and transport,
the fiberwise criterion for right and left fibrations, relative joins); Tau Ceti's slice maps of right fibrations and
coslice maps of inner fibrations.

## Layer 8: Limits and colimits of spaces

The ∞-category of spaces `𝒮` (Part InfinityCategoryFoundations §1.1) has all small limits and colimits, computed
through left fibrations: if `F : C → 𝒮` is the covariant transport representation of a left fibration `E → C` (Part
Straightening §4.2, §4.3.12), its limit is the Kan complex of sections `Fun_{/C}(C, E)` and its colimit is any Kan
complex weakly homotopy equivalent to `E`. This layer proves these descriptions (§8.1.3, §8.3.1), the functoriality of
covariant transport on homotopy categories (§8.2.2), the identification of covariant transport with a left Kan
extension (§8.2.3), and the test of cofinality against diagrams of spaces (§8.3.5). Throughout, `κ` denotes an
uncountable cardinal and `𝒮_{<κ} ⊆ 𝒮` the full subcategory of essentially `κ`-small Kan complexes (Part
Straightening §3.1.6). Tau Ceti's `SSet.spaces` is isomorphic to `𝒮` by the isomorphism of Part Straightening §3.0.1,
which sends a Kan complex `X` to `Xᵒᵖ`.

### 8.1 Limits of spaces

**8.1.1.** Prove that limits of spaces are morphism spaces of diagrams (Kerodon, Prop. 7.4.1.1, tag 05QN;
Cor. 7.4.1.2, tag 05QP; Cor. 7.4.1.3, tag 05QQ; Var. 7.4.1.4, tag 05QR; Rem. 7.4.1.5, tag 05E2). For a simplicial set
`C`, a Kan complex `Y` and `β : Y → F` in `Fun(C, 𝒮)` from the constant diagram, `β` exhibits `Y` as a limit of `F`
if and only if composition with `β` is a homotopy equivalence `Hom_𝒮(Δ[0], Y) → Hom_{Fun(C, 𝒮)}(Δ[0], F)`. If the
Kan complex `M = Hom_{Fun(C, 𝒮)}(Δ[0], F)` is essentially small, `M` is a limit of `F`; in particular `𝒮` admits small
limits. A diagram `F : C → 𝒮_{<κ}` has a limit in `𝒮_{<κ}` if and only if `M` is essentially `κ`-small, and then the
limit is `M`, preserved by the inclusions `𝒮_{<κ} ⊆ 𝒮_{<λ}`. The `n`-truncated spaces are closed under small limits.
The route: §1.1.1 for the corepresenting object `Δ[0]` of `𝒮` (`Hom_𝒮(Δ[0], X) ≃ X`, Part InfinityCategoryFoundations
§1.1), together with the morphism spaces of `Fun(C, 𝒮)` (Part InfinityCategoryFoundations §10.1.1); truncation by
§7.1.2 (c) and Part InfinityCategoryFoundations §11.2.5.

*Needs:* §1.1.1, §1.2.1, §7.1.2; Part InfinityCategoryFoundations §1.1, §10.1.1, §11.2.5, §14.2; Part Straightening
§3.1.4, §3.1.6.

**8.1.2.** Define covariant transport representations by natural transformations and compare the definitions
(Kerodon, Def. 7.4.1.8, tag 05QT; Prop. 7.4.1.9, tag 05QU; Ex. 7.4.1.10, tag 05QV; Ex. 7.4.1.11, tag 05QW;
Ex. 7.4.1.12, tag 05QX). For a left fibration `U : E → C`, a diagram `F : C → 𝒮` and a natural transformation
`α : Δ[0]_E → F|E`, `α` exhibits `F` as a covariant transport representation for `U` if every induced map
`α_C : E_C → Hom_𝒮(Δ[0], F(C))` is a homotopy equivalence. The following are equivalent: `F` is a covariant transport
representation for `U` in the sense of Part Straightening §4.2.1; some `α` exhibits it; `U` is equivalent over `C` to
the left fibration `{Δ[0]} ×⃗_𝒮 C → C`. For a functor `F₀ : 𝒞 → Kan` of a category, the weighted nerve `N^{F₀}(𝒞)`
(Part CartesianFibrations §4.2.11) comes with such an `α` for `N^hc(F₀)`, by the equivalence just stated, since
`N^hc(F₀)` is a covariant transport representation of it in the sense of Part Straightening §4.2.1 (Part Straightening
§4.2.4). The route: the coslice diagonal `∫_C F = C ×_𝒮 𝒮_{Δ[0]/} → {Δ[0]} ×⃗_𝒮 C` is a categorical equivalence (Part
InfinityCategoryFoundations §10.3.9) and supplies the tautological `α`; comparison of left fibrations by fibers (Part
CartesianFibrations §2.2.6, applied to opposites).

*Needs:* §1.1.1; Part Straightening §4.1.5, §4.2.1, §4.2.4, §4.3.12; Part CartesianFibrations §2.2.6, §4.2.11,
§4.2.19; Part InfinityCategoryFoundations §10.3.1, §10.3.9.

**8.1.3.** Prove that sections of a left fibration compute the limit of its transport representation (Kerodon,
Constr. 7.4.1.13, tag 05QY; Prop. 7.4.1.14, tag 05QZ; Prop. 7.4.1.6, tag 05QS; Cor. 7.4.1.7, tag 02VD; Var. 7.4.1.15,
tag 03UB). For a left fibration `U : E → C` and `α : Δ[0]_E → F|E` exhibiting `F : C → 𝒮` as a covariant transport
representation, the comparison map `T : Fun_{/C}(C, E) → Hom_{Fun(C, 𝒮)}(Δ[0], F)`, obtained by applying `α` along
the evaluation `Fun_{/C}(C, E) × C → E`, is a homotopy equivalence of Kan complexes. Hence for a small simplicial set
`C` the Kan complex of sections `Fun_{/C}(C, E)` (Tau Ceti `SSet.ihomOver`) is a limit of `F`, and every diagram
`F : C → 𝒮` has the limit `Fun_{/C}(C, ∫_C F)`. If `λ` is uncountable, `κ` its exponential cofinality and `C` is
`κ`-small, `𝒮_{<λ}` admits `κ`-small limits, computed in the same way. Consequently Tau Ceti's `SSet.spaces` has
small limits, `SSet.HasLimitsOfSize.{u} SSet.spaces`. This is a headline theorem; `Suggested.lean` states the last
statement as `hasLimitsOfSize_spaces`, the pinned libraries having no covariant transport representations. The route:
§8.1.1, with
`T` a homotopy equivalence checked by induction over the skeleta of `C`, both sides carrying pushouts of `C` to
homotopy pullbacks; smallness: for `F : C → 𝒮_{<λ}` the left fibration `∫_C F → C` is essentially `λ`-small (Part
InfinityCategoryFoundations §14.4, tested on the edges of `C`: over an edge it is an ∞-category with two `λ`-small
fibers, essentially `μ`-small by Part CartesianFibrations §2.1.10, applied to its opposite, for an uncountable regular
`μ ≤ λ` exceeding the sizes of both fibers), so its Kan complex of sections is essentially `λ`-small (Part
CartesianFibrations §7.5.9) and, by §8.1.1, is a limit of `F` in `𝒮_{<λ}`; the statement for `SSet.spaces` by Part
Straightening §3.0.1 and `SSet.HasLimitsOfSize.of_iso`.

*Needs:* §8.1.1, §8.1.2; Part InfinityCategoryFoundations §5.4, §14.0.3, §14.2, §14.4; Part CartesianFibrations
§2.1.10, §7.5.9; Part Straightening §3.0.1, §4.1.5; Tau Ceti `SSet.ihomOver`, `SSet.spaces`, `SSet.HasLimitsOfSize`,
`SSet.HasLimitsOfSize.of_iso`.

**Checks.**
- For `C = ∂Δ[1]` (two points) and `F` with values `X`, `Y`, the left fibration is `X ⊔ Y → ∂Δ[1]` and its sections
  are `X × Y`, the product; for `C = Δ[1]` the sections of a left fibration over `Δ[1]` are equivalent to its fiber over
  `0`, the limit of a diagram indexed by `Δ[1]` being its value at the initial vertex (§5.2.4).
- For `C = Λ[2, 2]` and the cospan `Δ[0] → X ← Δ[0]` at a point `x`, the limit is the loop space `Ω(X, x)`, not the
  strict pullback `Δ[0] ×_X Δ[0] = Δ[0]`: the sections of the left fibration are paths in `X` from `x` to `x`.

**8.1.4.** Prove the description of limit diagrams of spaces by sections (Kerodon, Prop. 7.4.1.16, tag 05R3;
Rem. 7.4.1.17, tag 05R4; Cor. 7.4.1.18, tag 06MF; Cor. 7.4.1.19, tag 06MH; Cor. 7.4.1.20, tag 06MK; Cor. 7.4.1.21, tag
06ML). (a) For an essentially small left fibration `Ū : Ē → C◁` with restriction `U : E → C` and covariant
transport representation `F̄ : C◁ → 𝒮`, `F̄` is a limit diagram if and only if restriction
`Fun_{/C◁}(C◁, Ē) → Fun_{/C}(C, E)` is a homotopy equivalence; essential smallness may be replaced by essential
`κ`-smallness. (b) For a left fibration `U : E → C` of ∞-categories with covariant transport representation
`Tr_{E/C}` and `F̄ : K◁ → C`, `Tr_{E/C} ∘ F̄` is a limit diagram if and only if every lift of `F̄|K` to `E` extends to a
`U`-limit diagram over `F̄`, and then every lift of `F̄` is a `U`-limit diagram. (c) If `F̄` is a limit diagram,
`Tr_{E/C} ∘ F̄` is a limit diagram if and only if every lift of `F̄|K` has a limit preserved by `U`. (d) If `C` admits
`K`-indexed limits, `Tr_{E/C}` preserves them if and only if `E` admits `K`-indexed limits and `U` preserves them. The
route: (a) by §8.1.3 for `C◁` and `C`, with `Fun_{/C◁}(C◁, Ē) ≃ Ē_{cone point}` (§5.2.4); (b)–(d) by (a) for the
pullbacks of `U` along `F̄`, with §3.3.1 and §3.2.2.

*Needs:* §3.2.2, §3.3.1, §5.2.4, §8.1.3; Part Straightening §4.3.12.

**8.1.5.** Prove that corepresentable functors preserve and detect limits (Kerodon, Prop. 7.4.1.22, tag 039L;
Cor. 7.4.1.23, tag 039M; Rem. 7.4.1.24, tag 04KM; Rem. 7.4.1.25, tag 05ES). Let `C` be a locally `κ`-small ∞-category
(Part InfinityCategoryFoundations §14.3) and `h^X : C → 𝒮_{<κ}` the functor corepresented by `X` (Part Straightening
§5.7.9). A map `F̄ : K◁ → C` is a limit diagram if and only if `h^X ∘ F̄` is a limit diagram for every object `X`;
every `h^X` preserves `K`-indexed limits and every representable `h_X : Cᵒᵖ → 𝒮_{<κ}` carries colimits of `C` to
limits. Consequently, for a collection `W` of morphisms of `C`, the `W`-local objects (AdjointFunctorsAndLocalizations
§9.2.1) are closed under all limits that exist in `C`, and the objects `Y` with `Hom_C(Y, X)` `n`-truncated are closed
under colimits. The route: `h^X ∘ F̄` is the transport representation of the left fibration `C_{X/} ×_C K◁ → K◁`, so
§8.1.4 (a) and §1.1.4 (4) give the equivalence.

*Needs:* §1.1.4, §8.1.1, §8.1.4; Part Straightening §5.7.1, §5.7.9; Part InfinityCategoryFoundations §14.3;
AdjointFunctorsAndLocalizations §9.2.1.

### 8.2 Functoriality of covariant transport

**8.2.1.** Define compatibility of maps of left fibrations with natural transformations of their transport
representations, and prove existence and uniqueness (Kerodon, Notation 7.4.2.1, tag 05R6; Def. 7.4.2.2, tag 05R7;
Warning 7.4.2.3, tag 05R8; Prop. 7.4.2.6, tag 05RB; Ex. 7.4.2.9, tag 05RF; Rem. 7.4.2.10, tag 05RG; Prop. 7.4.2.11,
tag 05RH). `LFib(C)` is the locally Kan simplicial category of essentially small left fibrations over `C` with
morphism Kan complexes `Fun_{/C}(E, E′)`. For left fibrations `U`, `U′` with transport representations `F`, `F′`
exhibited by `α`, `α′`, a map `Γ : E → E′` over `C` and `γ : F → F′` are compatible if `γ|E ∘ α` and `α′|E′ ∘ Γ` are
homotopic in `Fun(E, 𝒮)`. For every `γ` there is a compatible `Γ`, unique up to homotopy, and for every `Γ` a
compatible `γ`, unique up to homotopy; compatibility is preserved by composition and identities. The route: the
universal property of §8.2.3 (precomposition with `α` is a homotopy equivalence
`Hom_{Fun(C, 𝒮)}(F, F′) → Hom_{Fun(E, 𝒮)}(Δ[0]_E, F′|E)`) and §8.1.3 applied to the pullback of `U′` to `E`.

*Needs:* §8.1.2, §8.1.3, §8.2.3; Part InfinityCategoryFoundations §5.4.

**8.2.2.** Prove that covariant transport is an equivalence of homotopy categories (Kerodon, Thm 7.4.2.4, tag 05R9;
Rem. 7.4.2.5, tag 05RA; Ex. 7.4.2.7, tag 05RD; Ex. 7.4.2.8, tag 05RE). For a simplicial set `C`, the construction
`F ↦ (∫_C F → C)` induces an equivalence of homotopy categories `hFun(C, 𝒮) → hLFib(C)` carrying the class of `γ` to
the class of a compatible `Γ`. Its refinement to an equivalence of ∞-categories, for a small ∞-category `C`, is
§13.3.1. The route: §8.2.1 makes the construction a functor of homotopy categories that is fully faithful
(precomposition with `α` and §8.1.3 identify `π₀` of both morphism spaces) and essentially surjective (Part
Straightening §4.3.12).

*Needs:* §8.1.3, §8.2.1; Part Straightening §4.1.1, §4.3.12.

**8.2.3.** Prove that covariant transport is a left Kan extension (Kerodon, Prop. 7.4.2.13, tag 03LT; Var. 7.4.2.14,
tag 05RK; Cor. 7.4.2.15, tag 03LV; Rem. 7.4.2.16, tag 05RL; Cor. 7.4.2.17, tag 05RM; Ex. 7.3.1.9, tag 05QL). For an
essentially small left fibration `U : E → C` of ∞-categories, `F : C → 𝒮` and `α : Δ[0]_E → F|E`, `α` exhibits `F` as
a covariant transport representation for `U` if and only if it exhibits `F` as a left Kan extension of the constant
diagram `Δ[0]_E` along `U` (§6.1.1). For `F : C → 𝒮_{<κ}` and `U` essentially `κ`-small the same holds in `𝒮_{<κ}`,
and without the smallness of `U` the "if" direction fails (Kerodon, Exercise 7.1.2.12). Consequently precomposition
with `α` is a homotopy equivalence `Hom_{Fun(C, 𝒮_{<κ})}(F, G) → Hom_{Fun(E, 𝒮_{<κ})}(Δ[0]_E, G|E)` for every `G`. For
a locally small ∞-category `C` and a small diagram `δ : K → C`, `δ` is left cofinal if and only if the constant
functor `Δ[0]_C : C → 𝒮` is a left Kan extension of `Δ[0]_K` along `δ`. The route: at an object `C`, `E ×_C C_{/C}`
is equivalent to `E_C` by a right cofinal inclusion (§5.3.4), so the left Kan extension condition is that `F(C)` is a
colimit of the constant diagram `Δ[0]_{E_C}`, which by §1.3.2 says that `α_C` is a weak homotopy equivalence; the
universal property by §6.6.2; the cofinality statement by §5.3.1 with §1.3.2 (Kerodon's route for Ex. 7.3.1.9): `δ`
is left cofinal exactly when every `K_{/C}` is weakly contractible, that is, when `Δ[0]` is a colimit in `𝒮` of the
constant diagram at `Δ[0]` indexed by `K_{/C}`.

*Needs:* §1.3.2, §5.3.1, §5.3.4, §6.1.1, §6.6.2, §8.1.2.

### 8.3 Colimits of spaces

**8.3.1.** Prove that colimits of spaces are realized by total spaces of left fibrations (Kerodon, Prop. 7.4.3.1, tag
02VE; Rem. 7.4.3.2, tag 05RP; Cor. 7.4.3.3, tag 02VF; Cor. 7.4.3.4, tag 039K; Ex. 7.4.3.5, tag 05RQ; HTT, Cor. 3.3.4.6,
p. 221). For a small simplicial set `C` and `F : C → 𝒮` the covariant transport representation of a left fibration
`U : E → C`, a Kan complex `X` is a colimit of `F` if and only if there is a weak homotopy equivalence `E → X`; so
every small diagram `F : C → 𝒮` has a colimit, a Kan replacement of `∫_C F`, and `𝒮` admits small colimits. For a
small category `𝒞` and a functor `F : 𝒞 → Kan`, a Kan complex is a colimit of `N^hc(F)` exactly when it is weakly
homotopy equivalent to the weighted nerve `N^F(𝒞)`. Consequently `SSet.HasColimitsOfSize.{u} SSet.spaces`. This is a
headline theorem; `Suggested.lean` states the last statement as `hasColimitsOfSize_spaces`, for the same reason as in
§8.1.3. The route (Kerodon's): first reduce to `C` an ∞-category. `U` is the pullback of a left
fibration `U′ : E′ → C′` of ∞-categories along an inner anodyne inclusion `C ⊆ C′` (Part CartesianFibrations §6.3.2),
which is bijective on vertices, so that `U′` has the fibers of `U`, and `E ⊆ E′` is a categorical equivalence (Part
CartesianFibrations §6.3.4). Choose `α` exhibiting `F` as in §8.1.2 and extend `F` and `α` along `C ⊆ C′` and
`E ⊆ E′` (restriction along a monomorphism that is a categorical equivalence is a trivial Kan fibration of functor
∞-categories, Part InfinityCategoryFoundations §7.7.3) to `F′` and `α′`; `α′` exhibits `F′` as a covariant transport
representation for `U′`, the condition of §8.1.2 being one on fibers. Both inclusions are right cofinal (§5.1.1), so
`F` and `F′` have the same colimits, and so have `Δ[0]_E` and `Δ[0]_{E′}` (§5.2.3 (b)). For `C` an ∞-category, by
§8.2.3, `F` is the left Kan extension of the constant diagram `Δ[0]_E` along `U`, so by §7.1.7 its colimit is the
colimit of `Δ[0]_E`, which is the copower of `Δ[0]` by `E`, a Kan replacement of `E` (§1.3.2).

*Needs:* §1.3.2, §5.1.1, §5.2.3, §7.1.7, §8.1.2, §8.2.3; Part CartesianFibrations §4.2.11, §6.3.2, §6.3.4; Part
InfinityCategoryFoundations §7.7.3; Part Straightening §3.0.1; Tau Ceti `SSet.spaces`, `SSet.HasColimitsOfSize`,
`SSet.HasColimitsOfSize.of_iso`.

**Checks.**
- The colimit of the constant diagram `Δ[0]_C` is a Kan replacement of `C` (Kerodon, Ex. 7.4.3.5): for `C = ∂Δ[2]` a
  circle, for `C = Δ[n]` a point; for the span `Δ[0] ← ∂Δ[1] → Δ[0]` of Kan complexes the colimit is a circle, while
  the strict pushout is `Δ[0]`.

**8.3.2.** Prove the bounded forms (Kerodon, Prop. 7.4.3.6, tag 05RR; Cor. 7.4.3.8, tag 05RT, whose statement
assumes `λ` regular, which its proof does not use; Cor. 7.4.3.10, tag 05RV). For `F : C → 𝒮_{<κ}` the covariant
transport representation of a left fibration `U : E → C` with `E` essentially `κ`-small, a Kan complex `X` is a
colimit of `F` in `𝒮_{<κ}` exactly when there is a weak homotopy equivalence `E → X`. For an uncountable cardinal
`λ`, `𝒮_{<λ}` admits `cf(λ)`-small colimits, preserved by the inclusions `𝒮_{<λ} ⊆ 𝒮_{<μ}` for `μ ≥ λ`; for `λ`
regular these are the `λ`-small colimits. The route: the first statement as §8.3.1, with its reduction to `C` an
∞-category (`E′` is essentially `κ`-small with `E`, Part InfinityCategoryFoundations §14.2) and the copower criterion
in `𝒮_{<κ}` (§1.3.3) in place of §1.3.2; for the second, a diagram `F : C → 𝒮_{<λ}` with `C` `cf(λ)`-small has
`∫_C F` essentially `λ`-small (Part CartesianFibrations §7.5.8), so a Kan replacement of `∫_C F` lies in `𝒮_{<λ}`
(Part InfinityCategoryFoundations §14.1, §14.2) and is, by the first statement, a colimit of `F` in `𝒮_{<λ}` and in
every `𝒮_{<μ}`.

*Needs:* §1.3.3, §8.3.1; Part CartesianFibrations §7.5.8; Part InfinityCategoryFoundations §14.1, §14.2.

**8.3.3.** Prove the description of colimit diagrams of spaces by left fibrations (Kerodon, Prop. 7.4.3.13, tag 05RW;
Cor. 7.4.3.14, tag 02VJ; Cor. 7.4.3.15, tag 05JA). (a) Let `κ` be an uncountable regular cardinal and
`Ū : Ē → C▷` a left fibration such that `Ū` and `C` are essentially `κ`-small, with restriction `U : E → C` and
covariant transport representation `F̄ : C▷ → 𝒮_{<κ}`. The following are equivalent: (1) `E ⊆ Ē` is a weak homotopy
equivalence; (2) `E ⊆ Ē` is left cofinal; (3) `F̄` is a colimit diagram. The same holds for `F̄` with values in
`𝒮_{<λ}`, for an uncountable cardinal `λ` such that `Ū` is essentially `λ`-small and `C` is `cf(λ)`-small, and for `F̄`
with values in `𝒮` when `C` and `Ē` are small. (b) For an uncountable regular cardinal `κ`, a left fibration
`U : E → C` of ∞-categories with `U` and `C` essentially `κ`-small, a full subcategory `C₀ ⊆ C` and `E₀ = E ×_C C₀`,
the covariant transport representation `Tr_{E/C} : C → 𝒮_{<κ}` is left Kan extended from `C₀` if and only if
`E₀ ⊆ E` is left cofinal. The precise form of §8.3.2 (Kerodon, Prop. 7.4.3.13): for an
uncountable cardinal `κ`, a left fibration `U : E → C` with `E` essentially `κ`-small, a natural transformation
`α : Δ[0]_E → F|E` exhibiting `F : C → 𝒮_{<κ}` as a covariant transport representation for `U` (§8.1.2) and
`β : F → X_C`, `β` exhibits `X` as a colimit of `F` in `𝒮_{<κ}` if and only if the composite
`β|E ∘ α : Δ[0]_E → X_E`, a map `E → Hom_{𝒮_{<κ}}(Δ[0], X)`, is a weak homotopy equivalence. The route (Kerodon's):
the precise form as §8.3.1, after the reduction made there to `C` an ∞-category, with `β` extended together with `F`
and `α` (the colimit condition is unchanged by §5.2.2, and the weak homotopy equivalence condition because `E ⊆ E′`
is a categorical equivalence, hence a weak homotopy equivalence, Part InfinityCategoryFoundations §7.3.3, with `E′`
essentially `κ`-small, Part InfinityCategoryFoundations §14.2); then `α` exhibits `F` as a left Kan extension of
`Δ[0]_E` along `U` (§8.2.3), so that §7.1.7 reduces it to the copower criterion §1.3.3. For (a), the fiber `Ē_v`
over the cone point `v` is a right anodyne subcomplex of `Ē` (§5.3.4), so the map
`Ē → Hom_{𝒮_{<κ}}(Δ[0], F̄(v))` given by the transport datum and the cocone `F̄` is a weak homotopy equivalence, and (1) ⇔ (3) is the precise form for `F̄|C` with §1.1.2 (b), dually; (2) ⇒ (1) by §5.1.1; for
(1) ⇒ (2), reduce to `C` an ∞-category by extending `Ū` to a left fibration over `C′▷` for an inner anodyne
`C ⊆ C′` (Part CartesianFibrations §6.3.1, §6.3.2), the restrictions being categorical equivalences (Part
CartesianFibrations §6.3.4) under which left cofinality is invariant (§5.1.1), and apply Theorem A (§5.3.1): for `X`
in `E` the oriented fiber product `E ×⃗_Ē {X}` has the final object `(X, id_X)`, and for `X` in `Ē_v` it is the fiber over
`X` of the isofibration `E ×⃗_Ē Ē_v → Ē_v` (Part InfinityCategoryFoundations §10.3.2), a homotopy fiber since `Ē_v`
is a Kan complex (Part InfinityCategoryFoundations §8.2.6, §8.2.14), of a map that (1) makes a weak homotopy
equivalence, its other projection, to `E`, being a trivial Kan fibration since `Ū` is a left fibration. The variants
of (a) follow by comparison with `𝒮_{<μ}` for a regular `μ ≥ λ` for which `Ū` and `C` are essentially `μ`-small: `E` is
essentially `λ`-small (Part CartesianFibrations §7.5.8), so the colimit of `F̄|C` in `𝒮_{<μ}`, a Kan replacement of
`E` (§8.3.2; Part InfinityCategoryFoundations §14.1, §14.2), lies in `𝒮_{<λ}`, and it is a colimit in `𝒮` by §8.3.1.
(b) by (a) at each object, through §6.2.1 and the left fibrations `E ×_C C_{/C}`.

*Needs:* §1.1.2, §1.3.3, §5.1.1, §5.2.2, §5.3.1, §5.3.4, §6.2.1, §7.1.7, §8.1.2, §8.2.3, §8.3.1, §8.3.2; Part
CartesianFibrations §6.3.1, §6.3.2, §6.3.4, §7.5.8; Part InfinityCategoryFoundations §7.3.3, §8.2.6, §8.2.14,
§10.3.2, §14.1, §14.2.

**Checks.**
- The smallness of `C` in (a) is needed (Kerodon, Exercise 7.1.2.12, tag 05QB): for a connected acyclic Kan complex
  `K` whose fundamental group is simple of cardinality at least `κ`, `C = K` and `Ū` the identity of `K▷` (its fibers
  are points), `F̄` is constant at `Δ[0]` and is a colimit diagram in `𝒮_{<κ}` by that exercise, while `K ⊆ K▷` is not
  a weak homotopy equivalence, since `K▷` is weakly contractible and `π₁(K) ≠ 1`; here `C = K` is not essentially
  `κ`-small. In `𝒮` the colimit of the constant diagram is a Kan replacement of `K` (§8.3.1), so there `F̄` is not a
  colimit diagram, as the form of (a) for `𝒮` says.

**8.3.4.** Prove that the inclusion `𝒮 ⊆ QC` preserves small limits and colimits (Kerodon, Ex. 6.2.2.24, tag 02SU, for
the adjoints). The inclusion of the full subcategory `𝒮` into `QC` (Part Straightening §3.1.4) preserves `K`-indexed
limits and colimits for every simplicial set `K`. The route: the inclusion has a left adjoint and a right adjoint, the
core functor (AdjointFunctorsAndLocalizations §4.4.1), so §2.2.1 applies to both.

*Needs:* §2.2.1; AdjointFunctorsAndLocalizations §4.4.1; Part Straightening §3.1.4.

**8.3.5.** Prove that cofinality is detected by diagrams of spaces (Kerodon, Prop. 7.4.3.11, tag 04K3;
Cor. 7.4.3.12, tag 03E7; Rem. 7.2.2.4, tag 02NT; HTT, Prop. 4.1.1.8, p. 226). For an ∞-category `C` and
`F : C′ → C`, the following are equivalent: (1) `F` is right cofinal; (2) for every functor `G : C → D` with a
colimit `X`, `X` is a colimit of `G ∘ F`; (3) for every uncountable regular `κ` and every `G : C → 𝒮_{<κ}` with a
colimit `X`, `X` is a colimit of `G ∘ F`; (4) for every uncountable regular `κ` and every corepresentable
`G : C → 𝒮_{<κ}`, the colimit of `G ∘ F` is contractible. Dually, for a cardinal `λ` of exponential cofinality at
least `κ`, where `C′`, `C` are essentially `κ`-small, `F` is left cofinal if and only if `G ∘ F◁` is a limit diagram
for every limit diagram `G : C◁ → 𝒮_{<λ}`. The route:
(1) ⇒ (2) is §5.2.2; (2) ⇒ (3) ⇒ (4) are formal, the colimit of a corepresentable `h^X` being contractible (it is a
Kan replacement of `C_{X/}`, §8.3.1, which has an initial object); (4) ⇒ (1): the colimit of `h^X ∘ F` is a Kan
replacement of `C′ ×_C C_{X/}` (§8.3.1), whose weak contractibility for every `X` is right cofinality by §5.3.1.

*Needs:* §5.2.2, §5.3.1, §8.3.1, §8.3.2; Part Straightening §5.7.9; Part InfinityCategoryFoundations §11.3.15,
§14.0.3.

### Examples

- The limit of the constant diagram `C → 𝒮` at `Y` is `Fun(C, Y)` (a power, §1.3.2), and its colimit is `C × Y` up to
  weak equivalence; for `C = B(ℤ/2)` (the nerve of the group) and `Y = Δ[0]` the colimit is `B(ℤ/2)` itself, the
  limit a point.
- The pullback in `𝒮` of `X → Z ← Y` is the homotopy fiber product `X ×^h_Z Y` (Part InfinityCategoryFoundations
  §2.1): sections of the left fibration over `Λ[2, 2]` are triples with a path in `Z`.

### Dependencies

Layers 1–7; Part InfinityCategoryFoundations §1.1 (`𝒮`), §7.3.3, §7.7.3 (categorical equivalences and restriction
along them), §8.2 (categorical pullback squares), §10 (morphism spaces, oriented fiber products), §11.2 (truncated
spaces), §14 (sizes); Part CartesianFibrations §2.1, §2.2, §4.2, §6.3,
§7.5.8, §7.5.9 (left fibrations, weighted nerves, extension along categorical equivalences, smallness of total spaces
and of ∞-categories of sections); Part
Straightening §3.0.1, §3.1, §4.1–§4.3, §5.7 (`𝒮` and `QC`, elements, transport representations, corepresentable
functors); AdjointFunctorsAndLocalizations §4.4.1, §9.2.1; Tau Ceti's `SSet.spaces` and sections.

## Layer 9: Limits and colimits of ∞-categories

The ∞-category `QC` of small ∞-categories (Part Straightening §3.1.1) has all small limits and colimits. If
`F : C → QC` is the covariant transport representation of a cocartesian fibration `U : E → C` (Part Straightening
§4.2.1, §4.3.11), its limit is the ∞-category of cocartesian sections `Fun^{CCart}_{/C}(C, E)` (Tau Ceti
`SSet.coCartesianSections`) and its colimit is the localization `E[W⁻¹]` of `E` at the `U`-cocartesian edges (Tau
Ceti `SSet.IsLocalization`). This layer proves both descriptions with their criteria for limit and colimit diagrams
(diffraction and refraction), the computation of colimits inside a limit of ∞-categories, and the forms for
cartesian fibrations. Tau Ceti's `SSet.catInfty` is isomorphic to `QC` by the isomorphism of Part Straightening
§3.0.1, which sends an ∞-category `C` to `Cᵒᵖ`, so the existence statements transfer to it. Throughout, `κ` and `λ`
are uncountable cardinals and `QC_{<κ}` is the full subcategory of essentially `κ`-small ∞-categories (Part
Straightening §3.1.6).

### 9.1 Limits of ∞-categories

**9.1.1.** Prove the diffraction criterion for limit diagrams in `QC` (Kerodon, Thm 7.4.4.6, tag 02T8; Constr. 7.4.4.9,
tag 02TD; Prop. 7.4.4.12, tag 02TG). For a pullback of an essentially `κ`-small cocartesian fibration
`Ū : Ē → C◁` to `U : E → C`, restriction `Fun^{CCart}_{/C◁}(C◁, Ē) → Fun^{CCart}_{/C}(C, E)` is an equivalence (then
automatically a trivial Kan fibration) if and only if the covariant transport representation
`Tr_{Ē/C◁} : C◁ → QC_{<κ}` is a limit diagram. Evaluation at the cone point is a trivial Kan fibration
`Fun^{CCart}_{/C◁}(C◁, Ē) → Ē₀` (Part CartesianFibrations §4.1), so a section of it followed by restriction defines the
covariant diffraction functor `Ē₀ → Fun^{CCart}_{/C}(C, E)`, well defined up to isomorphism, whose composite with
evaluation at a vertex `C` is covariant transport along the edge from the cone point to `C`. Every cocartesian
fibration `E → C` extends to one over `C◁` whose diffraction functor is an equivalence. The route (Kerodon's): choose
`λ` with `QC_{<κ}` locally `λ`-small; by §8.1.5 it suffices that each corepresentable `h^K`, the core of `Fun(K, −)`
(Part Straightening §5.7.5), carries `Tr_{Ē/C◁}` to a limit diagram exactly when the cores of `Fun(K, −)` of the
restriction map are homotopy equivalences; replacing `Ū` by `C◁ ×_{Fun(K, C◁)} Fun(K, Ē)` (Part Straightening §4.2.7)
reduces to `K = Δ[0]`, which is §8.1.4 (a) for the underlying left fibration of cores (Part Straightening §4.2.6); the
extension statement by Part Straightening §4.3.8 and a limit cone in `QC`.

*Needs:* §8.1.4, §8.1.5; Part CartesianFibrations §4.1; Part Straightening §3.1.6, §4.2.6, §4.2.7, §4.3.8, §4.3.13,
§5.7.5, §5.8.1.

**9.1.2.** Prove that cocartesian sections compute limits in `QC` (Kerodon, Prop. 7.4.4.1, tag 05RX; Cor. 7.4.4.2,
tag 02TK; Cor. 7.4.4.3, tag 02TL; Var. 7.4.4.14, tag 05S1; HTT, Cor. 3.3.3.2, p. 216, in cartesian form). For a
cocartesian fibration `U : E → C` of small simplicial sets with covariant transport representation `F : C → QC`, the
∞-category of cocartesian sections `Fun^{CCart}_{/C}(C, E)` is a limit of `F`; every diagram `F : C → QC` indexed by
a small simplicial set has the limit `Fun^{CCart}_{/C}(C, ∫_C F)`, and `QC` admits small limits. If `λ` is
uncountable with exponential cofinality `κ` and `C` is `κ`-small, `QC_{<λ}` admits `κ`-small limits, computed in the
same way and preserved by the inclusions `QC_{<λ} ⊆ QC_{<μ}`. Consequently `SSet.HasLimitsOfSize.{u} SSet.catInfty`.
This is a headline theorem; `Suggested.lean` states the last statement as `hasLimitsOfSize_catInfty`, the pinned
libraries having no covariant transport representations. The route: by §9.1.1, for the extension of `U` to `C◁` whose
diffraction functor is an equivalence, the cone over `F` with apex the fiber over the cone point is a limit cone, and
that fiber is equivalent to `Fun^{CCart}_{/C}(C, E)`; smallness: for `F : C → QC_{<λ}` the cocartesian fibration
`∫_C F → C` is essentially `λ`-small by the argument of §8.1.3 (Part InfinityCategoryFoundations §14.4 on the edges of
`C`, Part CartesianFibrations §2.1.10 on their opposites), so `Fun_{/C}(C, ∫_C F)` is essentially `λ`-small (Part
CartesianFibrations §7.5.9), and so is its full subcategory of cocartesian sections (Part InfinityCategoryFoundations
§14.2); the statement for `SSet.catInfty` by Part Straightening §3.0.1 and `SSet.HasLimitsOfSize.of_iso`.

*Needs:* §8.1.3, §9.1.1; Part Straightening §3.0.1, §3.1.1, §3.1.2, §3.1.6, §4.1.1, §4.2.1, §4.3.11; Part
CartesianFibrations §2.1.10, §6.1.4, §6.1.8, §7.5.9; Part InfinityCategoryFoundations §14.0.3, §14.2, §14.4; Tau Ceti
`SSet.coCartesianSections`, `SSet.catInfty`,
`SSet.HasLimitsOfSize`, `SSet.HasLimitsOfSize.of_iso`.

**Checks.**
- For `C = ∂Δ[1]` the cocartesian sections of `X ⊔ Y → ∂Δ[1]` are `X × Y`; for the cospan `Δ[0] → D ← Δ[0]` at objects
  `x`, `y` the limit is the ∞-category of sections of the fibration over `Λ[2, 2]` carrying edges to cocartesian edges,
  equivalent to the Kan complex of isomorphisms `x ≅ y` in `D`, not to the morphism space `Hom_D(x, y)`: the
  cocartesian condition forces the path to be invertible.

**9.1.3.** Prove that colimits in a limit of ∞-categories are computed componentwise (Kerodon, Prop. 7.4.4.15, tag
06B4; Prop. 7.4.4.16, tag 06B5; Cor. 7.4.4.17, tag 06B6). Let `F : C → QC` have a limit `lim F` with projections
`lim F → F(C)`. A diagram `q̄ : K▷ → lim F` whose components are colimit diagrams is a colimit diagram. If every
component of `q : K → lim F` has a colimit preserved by the functors `F(e)`, then `q` has a colimit and an extension
is a colimit diagram exactly when all its components are. Hence if every `F(C)` admits `K`-indexed colimits and every
`F(e)` preserves them, `lim F` admits `K`-indexed colimits computed componentwise. The route: identify `lim F` with
cocartesian sections of `∫_C F → C` (§9.1.2), whose covariant transport functors are the `F(e)` up to isomorphism, a
full subcategory of the ∞-category of sections closed under these colimits, and apply the form of §4.3.2 (b) for one
diagram; for the first statement, the components of `q̄` are carried to one another by the transport functors, which
therefore preserve their colimits.

*Needs:* §4.3.2, §9.1.2.

**9.1.4.** Prove the cartesian forms (Kerodon, Prop. 8.6.8.13, tag 05WP; Prop. 8.6.8.16, tag 05WR). For a cartesian
fibration `U : E → C` of small simplicial sets, the ∞-category of cartesian sections `Fun^{Cart}_{/C}(C, E)` is a
limit of the contravariant transport representation `Tr_{E/C} : Cᵒᵖ → QC` (Part Straightening §7.3.1). For an
essentially `κ`-small cartesian fibration `Ū : Ē → C▷` with restriction `U : E → C`, `Tr_{Ē/C▷} : (C▷)ᵒᵖ → QC_{<κ}` is
a limit diagram if and only if restriction `Fun^{Cart}_{/C▷}(C▷, Ē) → Fun^{Cart}_{/C}(C, E)` is an equivalence. The
route: `Uᵒᵖ` is a cocartesian fibration and `Tr_{E/C}` is isomorphic to `σ ∘ Tr_{Eᵒᵖ/Cᵒᵖ}` for the opposition functor
`σ : QC → QC` (Part Straightening §7.2.6, §7.2.7, §7.3.1); `σ` is an equivalence (Part Straightening §7.2.8), so it
preserves limits (§2.1.2) and carries the limit `Fun^{CCart}_{/Cᵒᵖ}(Cᵒᵖ, Eᵒᵖ)` of §9.1.2 to its opposite, which is
`Fun^{Cart}_{/C}(C, E)`; the diagram form follows from §9.1.1 in the same way.

*Needs:* §2.1.2, §9.1.1, §9.1.2; Part Straightening §7.2.6, §7.2.7, §7.2.8, §7.3.1, §7.3.3.

**Checks.**
- The opposition is needed: for the cartesian fibration given by the map of partially ordered sets
  `{x < y < z} → [1]` (`x, y ↦ 0`, `z ↦ 1`), the only cartesian section is `y → z`, so the limit is `Δ[0]`, the fiber
  over `1`, which is the value of `Tr_{E/C}` at the initial vertex of `Δ[1]ᵒᵖ` (§5.2.4); reading the transport
  covariantly on `Δ[1]` would predict the fiber `{x < y}` over `0`.

### 9.2 Colimits of ∞-categories

**9.2.1.** Prove that localizations at cocartesian edges compute colimits in `QC` (Kerodon, Prop. 7.4.5.1, tag 05S2;
Cor. 7.4.5.2, tag 02V0; Cor. 7.4.5.3, tag 02V1; Cor. 7.4.5.5, tag 039J; HTT, Cor. 3.3.4.3, p. 219, in cartesian form).
For a cocartesian fibration `U : E → C` of small simplicial sets with covariant transport representation `F`, `F` has
a colimit in `QC`, and an ∞-category `D` is a colimit of `F` if and only if it is equivalent to the localization
`E[W⁻¹]` of `E` at the collection `W` of `U`-cocartesian edges (Tau Ceti `SSet.IsLocalization`; Tau Ceti
`SSet.exists_isLocalization` gives its existence). So every small diagram `F : C → QC` has the colimit
`(∫_C F)[W⁻¹]`, and `QC` admits small colimits; for a strict diagram `F : 𝒞 → QCat` of a small category, the colimit of
`N^hc(F)` is the localization of the weighted nerve `N^F(𝒞)` at its cocartesian edges. Consequently
`SSet.HasColimitsOfSize.{u} SSet.catInfty`. This is a headline theorem; `Suggested.lean` states the last statement as
`hasColimitsOfSize_catInfty`, for the same reason as in §9.1.2. The route (Kerodon's): extend
`U` to a cocartesian fibration over `C▷` whose refraction diagram exhibits the fiber over the cone point as
`E[W⁻¹]` (§9.2.2), and apply the refraction criterion (§9.2.3).

*Needs:* §9.2.2, §9.2.3; Part Straightening §3.0.1, §4.1.1, §4.2.4; Part CartesianFibrations §4.2.11; Tau Ceti
`SSet.IsLocalization`, `SSet.exists_isLocalization`, `SSet.catInfty`, `SSet.HasColimitsOfSize`,
`SSet.HasColimitsOfSize.of_iso`.

**Checks.**
- For the constant diagram `C → QC` at `Δ[0]`, `E = C` and every edge is cocartesian, so the colimit is the
  localization of `C` at all edges, a Kan complex weakly equivalent to `C` (AdjointFunctorsAndLocalizations §8.1.4),
  in agreement with §8.3.4 and §8.3.1; for `C = Δ[1]` it is `Δ[0]`, not `Δ[1]`.
- For the pushout of `Δ[0] ← ∂Δ[1] → Δ[1]` the colimit in `QC` is `Δ[1]` modulo identification of its endpoints
  through a categorical pushout, whose homotopy category is the free category on one endomorphism, the monoid `ℕ`, not
  the trivial category.

**9.2.2.** Define covariant refraction diagrams and prove their existence (Kerodon, Def. 7.4.5.8, tag 02UP;
Prop. 7.4.5.10, tag 02UR; Prop. 7.4.5.18, tag 02UX). Let `Ū : Ē → C▷` be a cocartesian fibration with restriction
`E` over `C` and fiber `Ē₁` over the cone point. A map `Rf : E → Ē₁` is a covariant refraction diagram if there is
`H : Δ[1] × E → Ē` with `H|{0} × E` the inclusion, `H|{1} × E = Rf` and every `H|Δ[1] × {X}` a `Ū`-cocartesian edge.
Covariant refraction diagrams exist and form one isomorphism class in `Fun(E, Ē₁)`. Every cocartesian fibration
`E → C` extends to one over `C▷` with a refraction diagram exhibiting `Ē₁` as the localization of `E` at the
`U`-cocartesian edges. The route: the cocartesian lifts of the edges to the cone point (Part CartesianFibrations
§1.3.1) assemble by the relative lifting property of cocartesian fibrations (Part CartesianFibrations §1.3.18); for
the extension, take `Ē` the relative join of `E` with a localization `E → E[W⁻¹]` (Part CartesianFibrations §3.2;
Tau Ceti `SSet.exists_isLocalization`).

*Needs:* Part CartesianFibrations §1.3.1, §1.3.18, §3.2; Tau Ceti `SSet.exists_isLocalization`,
`SSet.IsLocalization`.

**9.2.3.** Prove the refraction criterion (Kerodon, Thm 7.4.5.13, tag 02UU; Lemma 7.4.6.1, tag 02V3; Prop. 7.4.6.2,
tag 02V4; Lemma 7.4.6.3, tag 02V7). For a pullback of an essentially `λ`-small cocartesian fibration `Ū : Ē → C▷` to
`U : E → C` and `W` the `U`-cocartesian edges, if the refraction diagram `Rf : E → Ē₁` exhibits `Ē₁` as a localization
of `E` at `W`, then `Tr_{Ē/C▷} : C▷ → QC_{<λ}` is a colimit diagram; the converse holds when `C` is `κ`-small for
`κ = cf(λ)`. Ingredients, each a statement here: (a) for `n ≥ 2`, a diagram `X : Λ[n, 0] → QC_{<κ}` and a collection
`W` of morphisms of `X(0)` inverted by every `X(0 < i)` with `X(0 < 1)` a localization at `W` extends to `Δ[n]`; (b)
the criterion when `C` is an ∞-category and `κ` is regular; (c) for a pullback of cocartesian fibrations along an
inner anodyne map `C₀ → C`, the induced functor `E₀[W₀⁻¹] → E[W⁻¹]` is an equivalence. The route (Kerodon's, §7.4.6):
(a) by the morphism spaces of coslices of `QC` (Part InfinityCategoryFoundations §10.4.10, Part Straightening §3.1.2)
and the universal property of localization; (b) by testing initiality in `(QC_{<κ})_{Tr/}` against horns, extending
the fibration by Part CartesianFibrations §6.2.6 and Part Straightening §4.3.8, and using (a); (c) by Part
CartesianFibrations §6.3.1 and the two-out-of-three property of localizations (AdjointFunctorsAndLocalizations
§8.1.3, §8.1.5); the general case reduces to (b) by an inner
anodyne replacement of `C` (Part InfinityCategoryFoundations §5.2) and (c), with §5.2.2 for the right anodyne
inclusion.

*Needs:* §5.2.2, §9.2.2; Part InfinityCategoryFoundations §5.2, §10.4.10, §11.3.1; Part CartesianFibrations §1.2.1,
§6.2.6, §6.3.1, §6.3.5; Part Straightening §3.1.2, §4.3.8, §4.3.13; AdjointFunctorsAndLocalizations §8.1.2, §8.1.3,
§8.1.5, §11.1.4.

**9.2.4.** Prove that functors inverting cocartesian morphisms are Kan extended from the total space (Kerodon,
Cor. 7.4.5.17, tag 039P). Let `C` be a small ∞-category, `Ū : Ē → C▷` an essentially small cocartesian fibration with
restriction `E` over `C`, and `F : Ē → D` a functor carrying `Ū`-cocartesian morphisms to isomorphisms. If
`Tr_{Ē/C▷}` is a colimit diagram, then `F` is left Kan extended from `E`. The route (Kerodon's): let `Rf : E → Ē₁` be
a covariant refraction diagram with its transformation `H` from the inclusion of `E` (§9.2.2); by §9.2.3, `Rf`
exhibits `Ē₁` as a localization of `E` at the `U`-cocartesian edges. Every component of `H` is `Ū`-cocartesian, so
`F(H) : F|E → F|Ē₁ ∘ Rf` is an isomorphism (the pointwise criterion, Part InfinityCategoryFoundations §7.2) and
exhibits `F|Ē₁` as a left Kan extension of `F|E` along `Rf` (§6.1.2 (e), in its left form). The projection `C▷ → Δ[1]`
is a cocartesian fibration whose cocartesian morphisms are those into the cone point (Part CartesianFibrations
§3.2.10, for `C → Δ[0]`), so the composite `Ē → Δ[1]` is a cocartesian fibration with fibers `E` and `Ē₁` for which
`H` exhibits `Rf` as covariant transport (Part CartesianFibrations §1.3.11, applied to opposites); the form of §6.2.3
over `Δ[1]` then shows that `F` is left Kan extended from `E`.

*Needs:* §6.1.2, §6.2.3, §9.2.2, §9.2.3; Part CartesianFibrations §1.3.11, §3.2.10; Part InfinityCategoryFoundations
§7.2.

**9.2.5.** Prove the bounded forms of colimits of ∞-categories (Kerodon, Prop. 7.4.5.20, tag 05S5; Cor. 7.4.5.22,
tag 03U9; Cor. 7.4.5.23, tag 03U8). For `κ = cf(λ)` and `F : C → QC_{<λ}` the covariant transport representation of a
cocartesian fibration `U : E → C` with `C` `κ`-small, `E[W⁻¹]` is a colimit of `F` in `QC_{<λ}`, preserved by the
inclusions `QC_{<λ} ⊆ QC_{<μ}`, `μ ≥ λ`; hence `QC_{<λ}` admits `κ`-small colimits, and for `κ` uncountable regular,
`QC_{<κ}` admits `κ`-small colimits preserved by the inclusions. The route: §9.2.3 with the smallness of localizations
(AdjointFunctorsAndLocalizations §8.2.7).

*Needs:* §9.2.3; AdjointFunctorsAndLocalizations §8.2.7; Part Straightening §3.1.6.

### Examples

- The product of ∞-categories `C × D` is their product in `QC` (§9.1.2 for `C = ∂Δ[1]`), and the coproduct is the
  disjoint union (§9.2.1, no cocartesian edge between the two fibers).
- For a group `G` acting on an ∞-category `X`, viewed as a functor `BG → QC`, the limit is the ∞-category of homotopy
  fixed points (cocartesian sections over `BG`) and the colimit is the localization of the total space of the action
  at its cocartesian edges, the homotopy orbits.

### Dependencies

Layers 1–8; Part Straightening §3.0.1, §3.1, §4.1–§4.3, §7.2–§7.3 (`QC`, elements, transport representations,
universality, the opposition functor, contravariant transport); Part CartesianFibrations §1.3, §2.1, §3.2, §4.1,
§6.1–§6.3, §7.5.9 (cocartesian fibrations, relative joins, cocartesian sections, extension properties, smallness of
∞-categories of sections); AdjointFunctorsAndLocalizations §8.1, §8.2, §11.1 (localization); Part
InfinityCategoryFoundations §7.2 (the pointwise criterion), §14.0.3 (exponential cofinality), §14.2, §14.4 (essential
smallness); Tau Ceti's cocartesian sections, localizations and `SSet.catInfty`.

## Layer 10: Homotopy limits and colimits

Strictly commutative diagrams of Kan complexes or of ∞-categories indexed by a category `𝒞` have explicit homotopy
limits (sections of the weighted nerve) and homotopy colimits (`holim→`, Part CartesianFibrations §4.2.1). This layer
proves that these compute limits and colimits in `𝒮` and `QC` of the homotopy coherent nerve of the diagram,
identifies the homotopy limit and colimit diagrams with the limit and colimit diagrams there, and compares them with
the homotopy limits and colimits of model category theory for the Kan–Quillen and Joyal structures. The general
comparison for fibrant simplicial categories, such as the fibrant–cofibrant objects of a simplicial model category
(HTT, Thm 4.2.4.1, p. 257), is not stated here (see Scope and ownership). Throughout, `𝒞` is a small category, `N^hc`
the homotopy coherent nerve, `𝒮 = N^hc(Kan)` and `QC = N^hc(QCat)`; as in Kerodon, `𝒞◁ = {0} ⋆ 𝒞` and `𝒞▷ = 𝒞 ⋆ {1}`,
so that `F̄(0)` and `F̄(1)` denote the value of a diagram `F̄` at the cone point.

### 10.1 Homotopy limits

**10.1.1.** Define homotopy limits of diagrams of Kan complexes and of ∞-categories (Kerodon, Constr. 7.5.1.1, tag
03A0; Prop. 7.5.1.2, tag 03A1; Constr. 7.5.2.1, tag 03A8; Var. 7.5.2.4, tag 03Y3). For `F : 𝒞 → Kan`,
`holim←(F) = Fun_{/N(𝒞)}(N(𝒞), N^F(𝒞))` is the Kan complex of sections of the weighted nerve (Part CartesianFibrations
§4.2.11); for `F : 𝒞 → QCat`, `holim←(F)` is the full subcategory of cocartesian sections, `SSet.coCartesianSections`
of the projection `N^F(𝒞) → N(𝒞)`. For `F : 𝒞 → Cat`, `holim←(N ∘ F)` is the nerve of the category of cocartesian
sections of the Grothendieck construction. The limit of `F` maps to `holim←(F)` by a comparison map `ι` (the constant
sections). The route: `N^F(𝒞) → N(𝒞)` is a left fibration, respectively a cocartesian fibration (Part
CartesianFibrations §4.2.16), so the sections form a Kan complex (Part InfinityCategoryFoundations §5.4) and the
cocartesian sections an ∞-category.

*Needs:* Part CartesianFibrations §4.2.11, §4.2.14, §4.2.16, §4.2.17; Part InfinityCategoryFoundations §5.4; Tau
Ceti `SSet.ihomOver`, `SSet.coCartesianSections`.

**10.1.2.** Prove that homotopy limits compute limits in `𝒮` and `QC` (Kerodon, Prop. 7.5.1.5, tag 03A4;
Prop. 7.5.2.6, tag 03AB; HTT, Thm 4.2.4.1, p. 257, in its dual form for limits, for the fibrant simplicial categories
`Kan` and `QCat`). For `F : 𝒞 → Kan`, `holim←(F)` is a limit of `N^hc(F) : N(𝒞) → 𝒮`; for `F : 𝒞 → QCat`, `holim←(F)`
is a limit of `N^hc(F) : N(𝒞) → QC`. This is a headline theorem; `Suggested.lean` does not state it, the pinned
libraries having no weighted nerve. The route: `N^hc(F)` is a covariant
transport representation of `N^F(𝒞) → N(𝒞)` (Part CartesianFibrations §4.2.19; Part Straightening §4.2.4), so §8.1.3
and §9.1.2 apply.

*Needs:* §8.1.3, §9.1.2, §10.1.1; Part CartesianFibrations §4.2.19; Part Straightening §4.2.4.

**10.1.3.** Prove that limits of isofibrant diagrams are homotopy limits (Kerodon, Prop. 7.5.2.13, tag 03AJ;
Constr. 7.5.3.3, tag 03AS; Prop. 7.5.3.4, tag 03AT; Prop. 7.5.3.7, tag 03AW; Prop. 7.5.3.12, tag 03B1; Cor. 7.5.5.9,
tag 03BV). For `F : 𝒞 → QCat` the explicit replacement `F → F⁺` (the strict transport representation of
`N^F(𝒞) → N(𝒞)`) is a levelwise categorical equivalence and a monomorphism onto an isofibrant diagram (Part
InfinityCategoryFoundations §8.3.1), and `holim←(F) ≅ lim F⁺`. If `F` is isofibrant, or if `𝒞` has an initial object,
`ι : lim F → holim←(F)` is an equivalence of ∞-categories; consequently the limit in `QCat` of an isofibrant diagram is
preserved by `N(QCat) → QC`. The route: the strict transport representation (Part CartesianFibrations §4.1) and the
universal scaffold (Part CartesianFibrations §4.3.2, §4.3.10); levelwise equivalences of isofibrant diagrams have
homotopy inverses (Part InfinityCategoryFoundations §8.3.6); for an initial object, §5.2.4.

*Needs:* §5.2.4, §10.1.2; Part InfinityCategoryFoundations §8.3.1, §8.3.4, §8.3.6; Part CartesianFibrations §4.1,
§4.3.2, §4.3.10.

**10.1.4.** Define homotopy limit diagrams and categorical limit diagrams and identify them with limit diagrams
(Kerodon, Def. 7.5.4.1, tag 03B6; Prop. 7.5.4.4, tag 03B9; Prop. 7.5.4.5, tag 03BA; Def. 7.5.4.8, tag 03BD;
Prop. 7.5.4.10, tag 03BF; Def. 7.5.5.1, tag 03BM; Prop. 7.5.5.7, tag 03BT; Cor. 7.5.5.8, tag 03BU; Cor. 7.5.5.10, tag
03BW; Def. 7.5.5.11, tag 03BY; Prop. 7.5.5.13, tag 03C0). A functor `F̄ : 𝒞◁ → Kan` is a homotopy limit diagram if
`F̄(0) → lim F → holim←(F)` is a homotopy equivalence, where `F = F̄|𝒞`; `F̄ : 𝒞◁ → SSet` is a homotopy limit diagram
if it is levelwise weakly equivalent to a homotopy limit diagram of Kan complexes, equivalently if every levelwise
weakly equivalent diagram of Kan complexes is one. Dually with categorical equivalences and `QCat`, giving
categorical limit diagrams. Then: homotopy limit diagrams are invariant under levelwise homotopy equivalence (two
out of three); `F̄ : 𝒞◁ → Kan` is a homotopy limit diagram if and only if `N^hc(F̄) : N(𝒞◁) → 𝒮` is a limit diagram;
`F̄ : 𝒞◁ → QCat` is a categorical limit diagram if and only if `N^hc(F̄)` is a limit diagram in `QC`, if and only if
every `C ↦ Fun(K, F̄(C))^≃` is a homotopy limit diagram, if and only if this holds for `K = Δ[1]`; a commutative square
of ∞-categories is a categorical pullback square (Part InfinityCategoryFoundations §8.2.2) if and only if it is a
categorical limit diagram. This is a headline theorem; `Suggested.lean` does not state it, the pinned libraries
having no homotopy limits of strict diagrams. The route: §10.1.2 for `𝒞` and `𝒞◁` with §8.1.4 (a) and §9.1.1; the
core criteria by §8.1.5 and Part Straightening §3.1.2.

*Needs:* §8.1.4, §8.1.5, §9.1.1, §10.1.2, §10.1.3; Part InfinityCategoryFoundations §8.2.2, §8.2.4; Part
Straightening §3.1.2.

**Checks.**
- For the cospan `Δ[0] → X ← Δ[0]` of Kan complexes at a vertex `x`, the homotopy limit is the loop space `Ω(X, x)`;
  for `X` a Kan replacement of `∂Δ[2]` (a circle) its set of components is `ℤ`, while the strict pullback is a point,
  so the strict pullback square is not a homotopy limit diagram.

### 10.2 Homotopy colimits

**10.2.1.** Prove that homotopy colimits compute colimits in `𝒮` and identify homotopy colimit diagrams (Kerodon,
Prop. 7.5.7.1, tag 03CN; Def. 7.5.7.3, tag 03CQ; Prop. 7.5.7.6, tag 03CT; Cor. 7.5.7.7, tag 03CU). For
`F : 𝒞 → Kan`, a Kan complex is a colimit of `N^hc(F)` if and only if it is weakly homotopy equivalent to `holim→(F)`.
A functor `F̄ : 𝒞▷ → SSet` is a homotopy colimit diagram if `holim→(F) → colim F → F̄(1)` is a weak homotopy
equivalence (Part CartesianFibrations §4.2.3); this holds if and only if every `C ↦ Fun(F̄(C), X)`, `X` a Kan
complex, is a homotopy limit diagram; and for `F̄ : 𝒞▷ → Kan`, if and only if `N^hc(F̄)` is a colimit diagram in `𝒮`.
This is a headline theorem; `Suggested.lean` does not state it, the pinned libraries having no homotopy colimit
`holim→`. The route: `holim→(F)` is weakly equivalent to the weighted nerve, the total
space of the left fibration classified by `N^hc(F)` (Part CartesianFibrations §4.3.10), so §8.3.1 applies; the
diagram statements by §8.3.3 and §10.1.4.

*Needs:* §8.3.1, §8.3.3, §10.1.4; Part CartesianFibrations §4.2.1, §4.2.3, §4.3.10.

**10.2.2.** Prove that localizations of homotopy colimits compute colimits in `QC` and identify categorical colimit
diagrams (Kerodon, Prop. 7.5.8.1, tag 03CZ; Def. 7.5.8.2, tag 03D0; Prop. 7.5.8.4, tag 03D2; Cor. 7.5.8.9, tag 03D8).
For `F : 𝒞 → QCat` and `W` the horizontal edges of `holim→(F)` (Part CartesianFibrations §4.3.1), an ∞-category is a
colimit of `N^hc(F)` in `QC` if and only if it is a localization of `holim→(F)` at `W` (Tau Ceti
`SSet.IsLocalization`). A functor `F̄ : 𝒞▷ → SSet` is a categorical colimit diagram if `holim→(F) → F̄(1)` exhibits
`F̄(1)` as a localization of `holim→(F)` at `W`; this holds if and only if every `C ↦ Fun(F̄(C), D)`, `D` an
∞-category, is a categorical limit diagram, if and only if every `C ↦ Fun(F̄(C), D)^≃` is a homotopy limit diagram;
for `F̄ : 𝒞▷ → QCat`, if and only if `N^hc(F̄)` is a colimit diagram in `QC`. This is a headline theorem; as for
§10.2.1, `Suggested.lean` does not state it.
The route: the universal scaffold `holim→(F) → N^F(𝒞)` is a categorical equivalence carrying horizontal edges to
cocartesian edges (Part CartesianFibrations §4.3.10), so §9.2.1 applies; the diagram statements by §9.2.3 and §10.1.4.

*Needs:* §9.2.1, §9.2.3, §10.1.4; Part CartesianFibrations §4.3.1, §4.3.10; AdjointFunctorsAndLocalizations §8.1.3;
Tau Ceti `SSet.IsLocalization`.

**10.2.3.** Prove that the homotopy colimit is the colimit of an explicit projectively cofibrant replacement
(Kerodon, Def. 7.5.6.1, tag 03C4; Prop. 7.5.6.7, tag 03CB; Constr. 7.5.6.8, tag 03CC; Prop. 7.5.6.9, tag 03CD;
Prop. 7.5.6.12, tag 03CG). A diagram `F : 𝒞 → SSet` is projectively cofibrant if every natural transformation to the
target of a levelwise trivial Kan fibration factors through it. Colimits of projectively cofibrant diagrams carry
levelwise categorical equivalences to categorical equivalences and levelwise weak homotopy equivalences to weak
homotopy equivalences. For `F : 𝒞 → SSet` the diagram `F⁺(C) = holim→(F|𝒞_{/C})` is projectively cofibrant, the
comparison `F⁺ → F` is a levelwise weak homotopy equivalence and an epimorphism, and `colim F⁺ ≅ holim→(F)`. The
route: `F⁺` is a cell complex of representables tensored with simplices (Part CartesianFibrations §4.2.4, §4.2.8); the
colimit statement by the projective model structures (ModelCategoryTheory, Part ModelCategories §6.1.2, §6.1.4) for
the Kan–Quillen structure (ModelCategoryTheory, Part KanQuillen §1.2.1, §1.2.2) and the Joyal structure (Part
InfinityCategoryFoundations §7.6.1).

*Needs:* Part CartesianFibrations §4.2.1, §4.2.3, §4.2.4, §4.2.8, §4.2.9; ModelCategoryTheory, Part ModelCategories
§6.1.2, §6.1.4; ModelCategoryTheory, Part KanQuillen §1.2.1, §1.2.2; Part InfinityCategoryFoundations §7.6.1.

### 10.3 Comparison with model-categorical homotopy limits and colimits

**10.3.1.** Prove that the homotopy limit and colimit diagrams of simplicial sets are the model-categorical
homotopy limits and colimits (Kerodon, Rem. 7.5.3.15, tag 03B4; Rem. 7.5.6.16, tag 03CL; no numbered statement for
the comparison). Let `F̄ : 𝒞▷ → SSet` with `F = F̄|𝒞`. (a) `F̄` is a homotopy colimit diagram (§10.2.1) if and only if
the cocone `F̄` exhibits `F̄(1)` as a homotopy colimit of `F` in the sense of ModelCategoryTheory, Part ModelCategories
§3.1.1 for the Kan–Quillen structure (ModelCategoryTheory, Part KanQuillen §1.2.1) with levelwise weak homotopy
equivalences; (b) `F̄` is a categorical colimit diagram (§10.2.2) if and only if it exhibits `F̄(1)` as such a homotopy
colimit for the Joyal structure (Part InfinityCategoryFoundations §7.6.1) with levelwise categorical equivalences.
Dually, `F̄ : 𝒞◁ → SSet` is a homotopy (categorical) limit diagram (§10.1.4) if and only if it exhibits a homotopy limit
in the sense of the dual of Part ModelCategories §3.1.1 for the Kan–Quillen (Joyal) structure. Consequently, for these
two model structures, model-categorical homotopy limits and colimits of diagrams of Kan complexes (of ∞-categories)
are limits and colimits in `𝒮` (in `QC`) of the homotopy coherent nerve. The route: (a) Part ModelCategories §3.1.4 with
the projective structure (Part ModelCategories §6.1.2) and the cofibrant replacement `F⁺ → F` of §10.2.3, with
`colim F⁺ ≅ holim→(F)`; (b) for the Joyal structure the model-categorical homotopy colimit is `colim F′` for a levelwise
categorical equivalence `F′ → F` from a projectively cofibrant `F′` (not `F⁺`, whose comparison with `F` is only a
levelwise weak homotopy equivalence: for `𝒞 = [1]` and `F` constant at `Δ[0]`, `F⁺(1) = Δ[1]`), whose functor
∞-categories `Fun(colim F′, D)` compute the categorical limit of `Fun(F(C), D)`, so (b) follows from the
characterization in §10.2.2 of categorical colimit diagrams by the categorical limit diagrams `C ↦ Fun(F̄(C), D)`, by
testing against the cotensors `Fun(K, D)`;
limits dually with the injective structures (Part ModelCategories §6.1.2; Part InfinityCategoryFoundations §8.3.2) and
the isofibrant replacement of §10.1.3.

*Needs:* §10.1.3, §10.1.4, §10.2.1, §10.2.2, §10.2.3; ModelCategoryTheory, Part ModelCategories §3.1.1, §3.1.4,
§6.1.2, §6.1.4; ModelCategoryTheory, Part KanQuillen §1.2.1; Part InfinityCategoryFoundations §7.6.1, §7.7, §8.3.2.

**Checks.**
- For `𝒞` the discrete category on two objects, both notions say that `F̄(1)` is weakly equivalent (categorically
  equivalent) to the coproduct `F(a) ⊔ F(b)`; for the span `Δ[0] ← ∂Δ[1] → Δ[0]`, the strict pushout `Δ[0]` is not a
  homotopy colimit for Kan–Quillen (the homotopy colimit is a circle) nor for Joyal (the colimit in `QC` of this
  diagram of Kan complexes is again a circle, by §8.3.4).

### Examples

- For `F : 𝒞 → Kan` constant at `Δ[0]`, `holim→(F) = N(𝒞)`, so the colimit of `N^hc(F)` in `𝒮` is a Kan replacement of
  `N(𝒞)` (Thomason's theorem in this form), and `holim←(F)` is a point.
- For `𝒞 = [1]` and an isofibration `F(0) → F(1)` of ∞-categories, the limit `F(0)` is the homotopy limit (§10.1.3,
  initial object).

### Dependencies

Layers 1–9; Part CartesianFibrations §4.1–§4.3 (weighted nerves, homotopy colimits, scaffolds); Part
InfinityCategoryFoundations §7.6, §8.2, §8.3 (the Joyal model structure, categorical pullbacks, isofibrant diagrams);
ModelCategoryTheory, Parts ModelCategories and KanQuillen (homotopy colimit cocones, projective and injective
structures, the Kan–Quillen structure).

## Layer 11: Products, pullbacks, equalizers, towers and completeness

This layer states the basic shapes of limits and colimits once each: products, pullback and pushout squares
(with the pullback functors on slices and the target fibration `ev₁`), equalizers and towers, and the reduction of
κ-completeness to products and finite limits. Pullback and pushout squares are Tau Ceti's `SSet.IsPullbackSquare` and
`SSet.IsPushoutSquare` (Stable.lean), which read a square
`Δ[1] × Δ[1] → C` as a cone over its cospan through `Δ[0] ⋆ Λ[2, 2] ≅ Δ[1] × Δ[1]`; this is Kerodon's definition (Def.
7.6.2.1, tag 03FF), so it is compared, not repeated. Throughout, `C` is an ∞-category.

### 11.1 Products and coproducts

**11.1.1.** Prove the description of products and coproducts, and compute them in `𝒮` and `QC` (Kerodon,
Def. 7.6.1.1, tag 03EA; Def. 7.6.1.3, tag 03EC; Ex. 7.6.1.19, tag 03EN; Ex. 7.6.1.20, tag 03EP; Prop. 7.6.1.23, tag
03ES; Cor. 7.6.1.25, tag 03EU). Morphisms
`q_i : Y → Y_i` exhibit `Y` as a product of `{Y_i}_{i ∈ I}` if every `Hom_C(X, Y) → ∏_i Hom_C(X, Y_i)` is a homotopy
equivalence, equivalently if they exhibit `Y` as a limit of the diagram on the discrete simplicial set `I` (§1.1.1);
dually coproducts. For diagrams `f_i : K_i → C` (`i ∈ I`) with limits `X_i`, an object is a limit of the diagram
`f : K → C` they define on the coproduct `K = ⊔_i K_i` if and only if it is a product of the `X_i`; hence if `C` admits
`I`-indexed products and `K_i`-indexed limits for every `i`, it admits `K`-indexed limits, and a functor that preserves
`I`-indexed products and `K_i`-indexed limits for every `i` preserves `K`-indexed limits (the statement of Cor.
7.6.1.25 in Kerodon says colimits indexed by the summands where limits are meant). In `𝒮` the product and coproduct of
Kan complexes formed in simplicial sets, with their projections
and inclusions, are a product and a coproduct; in `QC` the product and coproduct of ∞-categories formed in simplicial
sets are a product and a coproduct. The route: the morphism spaces of a homotopy coherent nerve are those of the
simplicial category up to homotopy equivalence (Part InfinityCategoryFoundations §10.5.6), which turn products of
simplicial sets into products of morphism spaces; for `QC` also §9.1.2 and §9.2.1 over the discrete `I`. For a
coproduct `K = ⊔_i K_i`, `Fun(K, C) ≅ ∏_i Fun(K_i, C)` and the morphism spaces of a product are the products of the
morphism spaces (Part InfinityCategoryFoundations §10.1.1), so for every object `W` the morphism space from the constant
diagram at `W` to `f` is `∏_i Hom_{Fun(K_i, C)}(W, f_i) ≃ ∏_i Hom_C(W, X_i)` (§1.1.1); the functor form is the same
computation after applying the functor.

*Needs:* §1.1.1, §9.1.2, §9.2.1; Part InfinityCategoryFoundations §10.1.1, §10.4.7, §10.5.6; Part Straightening
§3.1.2.

**Checks.**
- In `𝒮` the product of an empty family is `Δ[0]` (final) and the coproduct the empty Kan complex (initial); in
  `N(Fin 2)` (two objects, identities only) the product of the two objects does not exist.
- For `K = Δ[0] ⊔ Δ[1]` the limit of the diagram given by an object `X` and a morphism `Y₀ → Y₁` is `X × Y₀`, the
  limit of `Y₀ → Y₁` being its value `Y₀` at the initial vertex (§5.2.4), not `X × Y₁`.

### 11.2 Pullback and pushout squares

**11.2.1.** Prove that homotopy pullback and pushout squares of Kan complexes are the pullback and pushout squares of
`𝒮` (Kerodon, Ex. 7.6.3.2, tag 03G5; Ex. 7.6.3.3, tag 03G6; Rem. 3.4.0.11, tag 010J). A strictly commutative square of
Kan complexes is a homotopy pullback square (Part InfinityCategoryFoundations §2.1) if and only if the induced square
`Δ[1] × Δ[1] → 𝒮` is a pullback square (`SSet.IsPullbackSquare`), and a homotopy pushout square (Part
InfinityCategoryFoundations §2.2) if and only if it is a pushout square (`SSet.IsPushoutSquare`). This is a headline
theorem; `Suggested.lean` does not state it, the pinned libraries having no homotopy pullback or pushout squares of Kan
complexes. The route: a square of Kan complexes is a functor `[1] × [1] → Kan`, and its homotopy coherent nerve
is the induced square; homotopy pullback squares are homotopy limit diagrams of the cospan (Part
InfinityCategoryFoundations §2.1; §10.1.4) and homotopy pushout squares homotopy colimit diagrams of the span (Part
InfinityCategoryFoundations §2.2; §10.2.1), so §10.1.4 and §10.2.1 apply.

*Needs:* §10.1.4, §10.2.1; Part InfinityCategoryFoundations §2.1, §2.2; Tau Ceti `SSet.IsPullbackSquare`,
`SSet.IsPushoutSquare`, `SSet.spaces`.

**Checks.**
- The strictly commutative square with corners `Δ[0]`, `Δ[0]`, `Δ[0]` over a Kan complex `X` at a vertex `x` is a
  pullback square in `𝒮` exactly when `Ω(X, x)` is contractible, the homotopy fiber product `Δ[0] ×^h_X Δ[0]` being
  `Ω(X, x)`; for `X` a circle it is not, although `Δ[0] ×_X Δ[0] = Δ[0]` is the strict pullback.

**11.2.2.** Prove the pasting law and the reduction of finite limits to pullbacks (Kerodon, Prop. 7.6.2.40, tag 03FZ;
Prop. 7.6.2.41, tag 03G1; Cor. 7.6.2.42, tag 03G2). (a) For a functor `U : C → D`, call a square
`Δ[1] × Δ[1] ≅ Λ[2, 2]◁ → C` a `U`-pullback if it is a `U`-limit diagram (§3.2.1), and a square
`Δ[1] × Δ[1] ≅ Λ[2, 0]▷ → C` a `U`-pushout if it is a `U`-colimit diagram. For a diagram `Δ[2] × Δ[1] → C`
consisting of two adjacent squares, if the right square is a `U`-pullback then the left square is a `U`-pullback if and
only if the outer rectangle is; dually, if the left square is a `U`-pushout then the right square is a `U`-pushout if
and only if the outer rectangle is. (b) For a categorical pushout square of simplicial sets `K → K₀, K → K₁, K₀, K₁ →
K₀₁` and an ∞-category with pullbacks admitting `K`-, `K₀`- and `K₁`-indexed limits, `C` admits `K₀₁`-indexed limits;
a functor preserving pullbacks and these limits preserves `K₀₁`-indexed limits. (c) `C` admits finite limits if and
only if it admits pullbacks and has a final object, and a functor between such ∞-categories preserves finite limits if
and only if it preserves pullbacks and final objects. The route: (a) by §7.1.4 (transitivity of Kan extensions along the full
subcategories of `Δ[2] × Δ[1]` on the right square and on the outer rectangle) with §6.3.1; (b) the slice over a
`K₀₁`-indexed diagram is the categorical pullback of the slices over its restrictions to `K₀` and `K₁` over the slice
over `K` (Part InfinityCategoryFoundations §8.2.24, §10.3.11), these slices admit pullbacks computed in `C`, since the right fibrations `C_{/u} → C` create limits indexed by the
weakly contractible `Λ[2, 2]` (§3.3.2),
and in such a categorical pullback a limit of the final objects of the three slices is final (§4.2.2 (b), in its
form for limits); (c) from (b) by induction over the nondegenerate simplices of a finite simplicial set (Part
InfinityCategoryFoundations §6.1, §8.2.31), the empty diagram giving the final object and a simplex, which has an
initial vertex, giving its value there (§5.2.4).

*Needs:* §3.2.1, §3.3.2, §4.2.2, §5.2.4, §6.3.1, §7.1.4; Part InfinityCategoryFoundations §6.1, §8.2.24, §8.2.31,
§10.3.11.

**11.2.3.** Prove that pullback squares are the cartesian morphisms of the target fibration, and define pullback
functors on slices (Kerodon, Prop. 7.6.2.31, tag 05S7; Def. 7.6.2.33, tag 04Q9; Var. 7.6.2.34, tag 05S9;
Prop. 7.6.2.35, tag 04QB; Cor. 7.6.2.37, tag 05SA). Let `ev₁ : Fun(Δ[1], C) → C` be evaluation at the vertex `1`: a
cocartesian fibration whose fiber over an object `Y` is the oriented fiber product `C ×⃗_C {Y}` and whose covariant
transport along a morphism `f : X → Y` corresponds, under the slice diagonal equivalences, to postcomposition
`f_! : C_{/X} → C_{/Y}` (Part CartesianFibrations §7.4.3, §7.4.5; Part InfinityCategoryFoundations §5.6.6, §10.3.9).
(a) Regard a square `σ : Δ[1] × Δ[1] → C` as a morphism `u` of `Fun(Δ[1], C)` from the edge `f′ : σ(0, 0) → σ(0, 1)`
to the edge `f : σ(1, 0) → σ(1, 1)`, lying over the edge `g : σ(0, 1) → σ(1, 1)` under `ev₁`. Then `σ` is a pullback
square (`SSet.IsPullbackSquare`) if and only if `u` is `ev₁`-cartesian, if and only if `u` is locally `ev₁`-cartesian.
(b) For a morphism `f : X → Y`, a pullback functor along `f` is a functor `f^* : C_{/Y} → C_{/X}` right adjoint to
`f_!`; on oriented fibers, it is a functor `C ×⃗_C {Y} → C ×⃗_C {X}` right adjoint to the covariant transport of `ev₁`
along `f`. Each is unique up to isomorphism when it exists, and the slice diagonal equivalences carry pullback
functors of one kind to pullback functors of the other, up to isomorphism. The following are equivalent: `f` has a
pullback functor on slices; `f` has one on oriented fibers; the pullback `Δ[1] ×_C Fun(Δ[1], C) → Δ[1]` of `ev₁` along
`f` is a cartesian fibration; every morphism `Y′ → Y` has a pullback along `f`. In that case every pullback functor
along `f` sends an object `Y′ → Y` to a pullback `X ×_Y Y′ → X`. (c) The following are equivalent: `C` admits
pullbacks; every postcomposition functor `f_!` has a right adjoint; `ev₁` is a locally cartesian fibration (Part
CartesianFibrations §2.1.1); `ev₁` is a cartesian fibration. The route: (a) by §3.2.3 (b), `σ` is a pullback square
exactly when it is final relative to the restriction `V : Fun(Δ[1] × Δ[1], C) → Fun(Λ[2, 2], C)` to its cospan, a
cocartesian fibration (Part CartesianFibrations §7.4.4), hence exactly when it is final in its fiber over that cospan
(the dual of §3.1.5 (c)); by §3.3.1 and §3.2.1 (read through the slice diagonal), `u` is `ev₁`-cartesian exactly when
it is final relative to the functor `Fun(Δ[1], C) ×⃗_{Fun(Δ[1], C)} {f} → C ×⃗_C {σ(1, 1)}` induced by `ev₁`, which is a
base change of `V` (Part CartesianFibrations §1.3.3), so again exactly when it is final in its fiber, and the two
fibers agree; locally `ev₁`-cartesian morphisms are `ev₁`-cartesian because `ev₁` is a cocartesian fibration
(AdjointFunctorsAndLocalizations §5.2.1). (b) Adjoints transport along equivalences and isomorphisms of functors and
are unique up to isomorphism (AdjointFunctorsAndLocalizations §2.2.2, §2.2.3), which gives the comparison of the two
kinds; the pullback of `ev₁` along `f` is a cocartesian fibration over `Δ[1]` with covariant transport that of `ev₁`
along `f`, so this transport has a right adjoint exactly when the pullback is a cartesian fibration, a right adjoint
being contravariant transport (AdjointFunctorsAndLocalizations §5.1.2); the pullback is a cartesian fibration exactly
when every object `g : Y′ → Y` over `1` is the target of a morphism over `0 → 1` that is cartesian for it, that is, of
a locally `ev₁`-cartesian morphism over `f`, and by (a) these are the pullback squares with sides `f` and `g`, whose
source edge `X ×_Y Y′ → X` is the contravariant transport of `g`. (c) is (b) for every `f`, the locally
`ev₁`-cartesian lifts of `f` being the cartesian lifts for the pullback of `ev₁` along `f`, with
AdjointFunctorsAndLocalizations §5.2.1 for the passage from locally cartesian to cartesian.

*Needs:* §3.1.5, §3.2.1, §3.2.3, §3.3.1; Part CartesianFibrations §1.3.3, §2.1.1, §7.4.3, §7.4.4, §7.4.5; Part
InfinityCategoryFoundations §5.6.6, §10.3.1, §10.3.9; AdjointFunctorsAndLocalizations §2.2.2, §2.2.3, §5.1.2, §5.2.1;
Tau Ceti `SSet.IsPullbackSquare`.

**Checks.**
- The handedness of (a) is pinned in `N(Set)` by `g : ∅ → {∗}`, `f = id_{∗}` and `f′ = id_∅`: the square is a pullback
  square and `u : id_∅ → id_{∗}` is `ev₁`-cartesian, but `u` is not `ev₁`-cocartesian, the cocartesian morphisms of
  `ev₁` being those whose component `ev₀(u)` is an isomorphism (Part CartesianFibrations §7.4.3), and here
  `ev₀(u) = g`. In `N(Set)` the pullback functor along a map `f : X → Y` sends `g : Y′ → Y` to the projection
  `X ×_Y Y′ → X`: for `X = {0}`, `Y = {0, 1}`, `f(0) = 0` and `g : {p, q} → Y` with `p ↦ 0`, `q ↦ 1`, the one-point
  set `{(0, p)}`.
- Pullbacks are needed: in the nerve of the partially ordered set `{a < c, b < c}` no object lies below both `a` and
  `b`, so `a → c` has no pullback along `b → c`; there is no pullback functor along `b → c`, since `C_{/b}` is a point
  sent by `f_!` to `b → c`, and a right adjoint would need `Hom_{C_{/c}}(b → c, a → c)` to be a point while it is
  empty; and `ev₁`, a cocartesian fibration, is not a cartesian fibration there, the object `a → c` over `c` having no
  lift of `b → c` at all.

### 11.3 Equalizers

**11.3.1.** Prove that finite limits are finite products and equalizers (Kerodon, Def. 7.6.4.4, tag 03GQ;
Def. 7.6.4.10, tag 03GW; Prop. 7.6.4.22, tag 03HC; Prop. 7.6.4.23, tag 03HD; Cor. 7.6.4.25, tag 03HF). An equalizer
of `f₀, f₁ : Y → X` is a limit of the diagram on the simplicial set with two vertices and two parallel edges, and an
equalizer diagram is a limit diagram on its left cone. If `X × X` exists, an object is an equalizer of `f₀, f₁` if and
only if it is a fiber product of `(f₀, f₁) : Y → X × X` with the diagonal `X → X × X`; if `X₀ × X₁` exists, an object
is a pullback of `f₀ : X₀ → X ← X₁ : f₁` if and only if it is an equalizer of the two composites
`X₀ × X₁ → X`. Hence `C` admits finite limits if and only if it admits finite products and equalizers, and a functor
between such ∞-categories preserves finite limits if and only if it preserves finite products and equalizers. The
route: compare the morphism spaces (§1.1.1) through the homotopy pullbacks of Kan complexes they form, then §11.2.2
(c).

*Needs:* §1.1.1, §11.1.1, §11.2.2; Part InfinityCategoryFoundations §2.1.

### 11.4 Towers

**11.4.1.** Prove the description of sequential limits (Kerodon, Def. 7.6.5.1, tag 03HH; Var. 7.6.5.11, tag 03HU;
Var. 7.6.5.12, tag 03HV; Prop. 7.6.5.13, tag 03HX; Cor. 7.6.5.14, tag 03HY; Prop. 7.6.5.16, tag 03J0). A tower in
`C` is a functor `N(ℤ_{≥0}ᵒᵖ) → C`; `C` is sequentially complete if every tower has a limit. (a) For a tower of Kan
fibrations of Kan complexes, the limit in simplicial sets is
a Kan complex and a limit of the tower in `𝒮`; for a tower of isofibrations of ∞-categories, the limit in simplicial
sets is a limit in `QC`, and every tower in `QC` is equivalent to such a tower (by iterated homotopy fiber products).
(b) If the product `P` of a tower `X` exists, there is a morphism `f : P → P`, unique up to homotopy, with
`q_n ∘ f ≃ f_n ∘ q_{n+1}` in `hC`, and an object is a limit of `X` if and only if it is an equalizer of `id_P` and `f`.
(c) Let `K(0) → K(1) → ⋯` be a sequence of simplicial sets with colimit `K`, and `g : K → C` a diagram whose
restrictions `g_n : K(n) → K → C` have limits. There is a tower `X` in `C` with `X(n)` a limit of `g_n` such that an
object is a limit of `g` if and only if it is a limit of `X`, and a functor preserving the limits of the `g_n`
preserves the limit of `g` if and only if it preserves that of `X`. Hence if `C` is sequentially complete and admits
`K(n)`-indexed limits for every `n`, it admits `K`-indexed limits, and a functor preserving sequential limits and
`K(n)`-indexed limits preserves `K`-indexed limits (the first sentence of Kerodon's Cor. 7.6.5.14 says colimits
indexed by `K` where limits are meant). The route: (a)
§10.1.3 (isofibrant towers, Part InfinityCategoryFoundations §8.3.7) with §10.1.2 and §8.3.4; (b) by §1.1.1 both
conditions say that every `Hom_C(W, −)` carries the cone to a limit of the tower of Kan complexes
`Hom_C(W, X(n))`, and for a tower of Kan complexes the limit in `𝒮` is the homotopy equalizer of the identity and the
shift map of the product, by (a) after replacing the tower by a tower of Kan fibrations and §11.3.1 in `𝒮`; (c) first
reduces to an increasing union: factor the maps of the sequence inductively as monomorphisms `K′(n) ⊆ K′(n + 1)`
followed by trivial Kan fibrations `K′(n) → K(n)` compatible with them (Part InfinityCategoryFoundations §7.6.3 (d));
trivial Kan fibrations are categorical equivalences (Part InfinityCategoryFoundations §7.6.3 (b)), and so is the map
`⋃ K′(n) → K` of colimits, categorical equivalences being closed under filtered colimits (Part
InfinityCategoryFoundations §13.3.7); categorical equivalences are left cofinal (§5.1.1), so by §5.2.3 (b) the
diagrams indexed by `K′(n)` and `K(n)`, and by `⋃ K′(n)` and `K`, have the same limits, and it suffices to treat the
union `K′(0) ⊆ K′(1) ⊆ ⋯`. For such a union, rewrite the limit as Kerodon does for colimits: `K` is a categorical
colimit of the sequence (§10.2.2), since for every ∞-category `D` the limit `Fun(K, D)` of the tower of isofibrations
`Fun(K(n), D)` (Part InfinityCategoryFoundations §7.7.3, §8.3.3) is a categorical limit (§10.1.3, §10.1.4), and the
same holds for the opposite sequence; so in `Cᵒᵖ` the comparison map `θ` from the homotopy colimit of the opposite
sequence to `Kᵒᵖ` is a localization at the horizontal edges, hence left and right cofinal (§5.1.3), and `gᵒᵖ` and
`gᵒᵖ ∘ θ` have the same colimits (§5.2.3 (b)); `X` is the opposite of the left Kan extension of `gᵒᵖ ∘ θ` along the
projection of that homotopy colimit to `N(ℤ_{≥0})`, which exists with values the colimits of the `g_nᵒᵖ` and is
preserved by a functor preserving them (§6.5.3), and its colimit is that of `gᵒᵖ ∘ θ` (§7.1.7).

*Needs:* §1.1.1, §5.1.1, §5.1.3, §5.2.3, §6.5.3, §7.1.7, §8.3.4, §10.1.2, §10.1.3, §10.1.4, §10.2.2, §11.3.1; Part
InfinityCategoryFoundations §1.1, §7.6.3, §7.7.3, §8.2.1, §8.3.3, §8.3.7, §13.3.7.

### 11.5 Completeness

**11.5.1.** Prove that κ-completeness is κ-small products and finite limits (Kerodon, Def. 7.6.6.1, tag 06B7;
Def. 7.6.6.6, tag 03UD; Prop. 7.6.6.15, tag 03UL). `C` is complete (cocomplete) if it admits `K`-indexed limits
(colimits) for every small simplicial set `K`, which is Tau Ceti's `SSet.HasLimitsOfSize.{u} C`
(`SSet.HasColimitsOfSize.{u} C`) by §1.2.1; for an infinite cardinal `κ`, `κ`-complete if it admits `K`-indexed limits
for every `κ`-small `K`, and a functor is `κ`-continuous if it preserves them. Then `C` is `κ`-complete if and only if it
admits `κ`-small products and finite limits. The route: a `κ`-small simplicial set `K` is the union of its skeleta,
each obtained from the previous one by a pushout along a `κ`-small coproduct of boundary inclusions `∂Δ[n] ⊆ Δ[n]`;
such pushouts of monomorphisms are
categorical pushouts (Part InfinityCategoryFoundations §8.2.31), so §11.2.2 (b) reduces to coproducts of simplices,
whose limits are `κ`-small products of values at initial vertices (§11.1.1 for coproducts of indexing simplicial
sets, §5.2.4), and the union of the skeleta to a sequential limit (§11.4.1 (c)), which §11.4.1 (b) computes from
products and an equalizer.

*Needs:* §1.2.1, §5.2.4, §11.1.1, §11.2.2, §11.3.1, §11.4.1; Part InfinityCategoryFoundations §8.2.31, §14.1; Tau Ceti
`SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize`.

**Checks.**
- The nerve of the category of finite sets has finite limits, so it is `ℵ₀`-complete, and it is not `ℵ₁`-complete: a
  product of countably many two-element sets would have as many points as maps from a point into it, uncountably
  many.

### Examples

- `𝒮` and `QC` are complete and cocomplete (§8.1.3, §8.3.1, §9.1.2, §9.2.1).
- In `𝒮` the equalizer of `id_X` and `id_X` is the free loop space `Fun(∂Δ[2], X)` up to homotopy equivalence (the
  homotopy fiber product of the diagonal with itself, §11.3.1), not `X`.

### Dependencies

Layers 1–10; Part InfinityCategoryFoundations §2.1–§2.2 (homotopy pullback and pushout squares of Kan complexes),
§5.6.6, §6.1, §7.6.3 and §13.3.7 (factorizations, filtered colimits of categorical equivalences), §8.2–§8.3, §10.3,
§10.5, §14.1; Part CartesianFibrations §1.3.3, §2.1.1, §7.4 (the target fibration);
AdjointFunctorsAndLocalizations §2.2, §5.1–§5.2 (adjoints of transport functors); Tau Ceti's `SSet.IsPullbackSquare`,
`SSet.IsPushoutSquare`, `SSet.HasLimitsOfSize`.

## Layer 12: Universality of colimits and descent

A colimit is universal when it is stable under pullback, and strongly universal when, moreover, every cartesian
transformation into a colimit diagram from a diagram whose restriction is cartesian is itself cartesian exactly when
its source is a colimit diagram (descent). This layer defines these notions for a general ∞-category, relates
universality to descent for the target fibration `ev₁ : Fun(Δ[1], C) → C` (§12.2.3), to local cartesian closedness
and to the Mather cube theorems (§12.3), and proves that every small colimit in `𝒮` is strongly universal (§12.4.3).
`QC` satisfies neither cube theorem, and in the category of sets colimits are universal but not strongly universal.
Throughout, `C` is an ∞-category, `K` a simplicial set and `K▷` has cone point `1`.

### 12.1 Cartesian transformations and universal colimits

**12.1.1.** Define cartesian natural transformations (Kerodon, Def. 7.7.1.1, tag 05SM; Prop. 7.7.1.13, tag 05T0;
Var. 7.7.1.14, tag 05T1). A natural transformation `γ : F → G` of diagrams `K → C` is cartesian if, for every edge
`e : x → y` of `K`, the square formed by `F(e)`, `G(e)`, `γ_x`, `γ_y` is a pullback square (`SSet.IsPullbackSquare`),
with cone point `F(x)` over the cospan `G(x) → G(y) ← F(y)`.
In `Suggested.lean` a natural transformation is a map `Δ[1] × K → C`, the condition is `IsCartesianTransformation`,
and `atVertex` restricts a transformation to its source and its target. For `γ : F̄ → Ḡ` between diagrams `K▷ → C`, `γ` is cartesian if and only if the square in `Fun(K▷, C)` comparing it with
the constant diagrams at the cone points is a levelwise pullback square; if `γ` is the levelwise pullback of a morphism
`f : C → D` of constant diagrams along `Ḡ → D`, then `γ` is cartesian. The route: the pasting law §11.2.2 (a).

*Needs:* §11.2.2; Tau Ceti `SSet.IsPullbackSquare`.

**12.1.2.** Define universal colimits and universal colimit diagrams (Kerodon, Def. 7.7.0.1, tag 05SE; Def. 7.7.1.15,
tag 05T3; Ex. 7.7.1.17, tag 05T5; Prop. 7.7.1.19, tag 05T7; Cor. 7.7.1.20, tag 05T9; Def. 7.7.1.21, tag 05TA). A
diagram `F̄ : K▷ → C` is a universal colimit diagram if, for every cartesian `F̄′ → F̄`, `F̄′` is a colimit diagram;
equivalently, for every morphism `u : C′ → F̄(1)` and every levelwise pullback of the cocone `F̄|K → F̄(1)` along `u`,
the pulled-back cocone exhibits `C′` as a colimit. `K`-indexed colimits in `C` are universal if every colimit diagram
`K▷ → C` is a universal colimit diagram. For `K = ∅`, a universal colimit diagram is a universal initial object: an
initial object `∅` such that every morphism `C′ → ∅` is an isomorphism. The route: §12.1.1 and the definitions.

*Needs:* §1.1.2, §12.1.1.

**Checks.**
- In `N(Set)` the initial object `∅` is universal (any map into `∅` is a bijection), and in `N(Set)ᵒᵖ` the initial
  object (the one-point set `∗`) is not: a morphism `C′ → ∗` of `N(Set)ᵒᵖ` is a function `∗ → C′`, which is not a
  bijection when `C′` has two elements.

### 12.2 Descent

**12.2.1.** Define descent diagrams and strongly universal colimits (Kerodon, Notation 7.7.2.1, tag 05TD; Def. 7.7.2.5,
tag 05TJ; Notation 7.7.2.10, tag 05TN; Def. 7.7.2.13, tag 05TR; Def. 7.7.2.15, tag 05TT; Cor. 7.7.2.19, tag 05TX;
Cor. 7.7.2.23, tag 05U1). For a cartesian fibration `U : E → C` (Part CartesianFibrations §1.3.1) and `F : K → C`,
`Fun^{ACart}_{/C}(K, E) ⊆ Fun_{/C}(K, E)` is the full subcategory of lifts carrying every edge to a `U`-cartesian edge.
A diagram `F̄ : K▷ → C` is a descent diagram for `U` if restriction
`Fun^{ACart}_{/C}(K▷, E) → Fun^{ACart}_{/C}(K, E)` is fully faithful, and an effective descent diagram if it is an
equivalence. For `C` with pullbacks, `ev₁ : Fun(Δ[1], C) → C` is a cartesian fibration whose cartesian morphisms are
the pullback squares (§11.2.3), and `Fun^{ACart}_{/C}(K, Fun(Δ[1], C))` is equivalent to the ∞-category
`Fun(K, C)^{Cart}_{/F}` of cartesian
transformations into `F`. For `C` with pullbacks and `K`-indexed colimits, `F̄` is a strongly universal colimit diagram
if it is an effective descent diagram for `ev₁`; this holds if and only if a natural transformation `γ : G → F̄` is
cartesian exactly when `γ|K` is cartesian and `G` is a colimit diagram. Being an effective descent diagram is invariant
under isomorphism in `Fun(K▷, C)` (Kerodon, Rem. 7.7.2.6, tag 05TG), and any two colimit diagrams extending the same
`F : K → C` are isomorphic there, so for colimit diagrams `F̄` the condition depends only on `F̄|K`: the colimit of `F`
is strongly universal if one, equivalently every, colimit diagram extending `F` is strongly universal, and `K`-indexed
colimits in `C` are strongly universal if the colimit of every `F : K → C` is. The route: the slice diagonal equivalence
(Part InfinityCategoryFoundations §10.3.9) restricted to cartesian transformations, with §12.1.1 and §11.2.3 (a), (c);
for the criterion, when restriction is fully faithful every cartesian `γ : G → F̄` satisfies the criterion of §12.2.2
with `β = γ`, so `G` is a weak colimit diagram and, `C` having `K`-indexed colimits, a colimit diagram, and conversely
§12.2.2 gives full faithfulness once every such `G` is a colimit diagram, the remaining comparisons of colimit diagrams
being §3.2.5 (dually) and §1.1.5 (a); colimit diagrams extending `F` form a fiber of the trivial Kan fibration of
§3.2.4 (dually), hence are isomorphic.

*Needs:* §1.1.5, §3.2.4, §3.2.5, §11.2.3, §12.1.1, §12.2.2; Part CartesianFibrations §1.3.1, §1.3.13; Part
InfinityCategoryFoundations §10.3.1, §10.3.9.

**Checks.**
- Independence of the extension holds only among colimit diagrams: in `𝒮` with `K = ∅`, the diagrams `F̄ = ∅` and
  `F̄ = Δ[0]` have the same (empty) restriction to `K`, and restriction is the functor `𝒮_{/F̄(1)} → Δ[0]`, an
  equivalence for `∅` (`𝒮_{/∅} ≃ Δ[0]`) and not for `Δ[0]` (`𝒮_{/Δ[0]} ≃ 𝒮`); so `∅` is a strongly universal colimit
  diagram and `Δ[0]`, not a colimit of the empty diagram, is not. The criterion agrees: `id : Δ[0] → Δ[0]` is
  cartesian and `Δ[0]` is not initial.

**12.2.2.** Define weak colimit diagrams and prove their characterizations (Kerodon, Def. 7.7.2.24, tag 05U2;
Prop. 7.7.2.26, tag 05U4; Cor. 7.7.2.28, tag 05U6; Cor. 7.7.2.30, tag 05U8). `F̄ : K▷ → C` with cone point at `C₀` is a
weak colimit diagram if its tautological lift to `C_{/C₀}` is a colimit diagram. Every colimit diagram is a weak
colimit diagram, and conversely when `C` admits finite products or `K`-indexed colimits. For `C` with pullbacks, `F̄` is a
weak colimit diagram if and only if every lift to a slice `C_{/C₁}` is a colimit diagram, if and only if some lift is.
For `C` with pullbacks and a natural transformation `β : F̄′ → F̄` of diagrams `K▷ → C`, the source `F̄′` is a weak
colimit diagram if and only if, for every cartesian natural transformation `G → F̄` of diagrams `K▷ → C`, restriction
`Hom_{Fun(K▷, C)_{/F̄}}(F̄′, G) → Hom_{Fun(K, C)_{/F̄|K}}(F̄′|K, G|K)` is a homotopy equivalence. The route: §2.2.3
(slice projections create colimits) and §3.2.5; for the converse when `C` admits finite products, the forgetful
functor `C_{/C₀} → C` has the right adjoint `X ↦ (X × C₀ → C₀)` (AdjointFunctorsAndLocalizations §6.1.1, the morphism
spaces into `X × C₀ → C₀` being the homotopy fibers of `Hom_C(Z, X × C₀) ≃ Hom_C(Z, X) × Hom_C(Z, C₀) → Hom_C(Z, C₀)`,
by §11.1.1 and Part InfinityCategoryFoundations §10.4.10), so it preserves colimits (§2.2.1) and carries the colimit
diagram lifting `F̄` to `F̄`; for the criterion on `F̄′`, reduce to constant `F̄` and `G` by §12.1.1, read `β` as a
lift of `F̄′` to the oriented fiber product `C ×⃗_C {F̄(1)}` (Part InfinityCategoryFoundations §10.3.9), where the
condition is the morphism-space criterion of §3.2.5 for that lift, and apply the first statements.

*Needs:* §2.2.1, §2.2.3, §3.2.5, §11.1.1, §12.1.1; Part InfinityCategoryFoundations §10.3.9, §10.4.10;
AdjointFunctorsAndLocalizations §6.1.1.

**Checks.**
- The criterion characterizes the source of `β`, not its target: in `N(Set)` with `K = ∅` every transformation is
  cartesian, and for `β : ∅ → {∗}` both morphism spaces are points for every `G → {∗}`; `∅` is a weak colimit diagram
  (`id_∅` is initial in `Set_{/∅}`), while `{∗}` is not (`id_{∗}` is final, not initial, in `Set_{/∗} ≅ Set`).

**12.2.3.** Prove that universal colimits are descent diagrams for the target fibration (Kerodon, Thm 7.7.2.8, tag
05TL; Warning 7.7.2.9, tag 05TM; Cor. 7.7.2.12, tag 05TQ; Cor. 7.7.2.31, tag 05U9; Cor. 7.7.2.32, tag 05UA;
Cor. 7.7.2.33, tag 05UC; Cor. 7.7.2.34, tag 05UD). Let `C` admit pullbacks. A universal colimit diagram `F̄ : K▷ → C` is a
descent diagram for `ev₁ : Fun(Δ[1], C) → C`; the converse holds if `C` admits `K`-indexed colimits or has a final
object. More precisely, `F̄` is a descent diagram for `ev₁` if and only if every `F̄′` with a cartesian `F̄′ → F̄` is a weak
colimit diagram, if and only if base change along every `u : C′ → F̄(1)` (the pullback functor of §11.2.3 (b) on
oriented fibers) carries lifts of `F̄` to `C ×⃗_C {F̄(1)}` to colimit diagrams; every weak colimit diagram is a descent
diagram for `ev₁` exactly when every pullback functor `u^* : C_{/C₁} → C_{/C₂}` (§11.2.3 (b)) preserves `K`-indexed
colimits; and if `C` has a final object or `K`-indexed colimits, `K`-indexed
colimits in `C` are universal exactly when every `u^*` preserves `K`-indexed colimits. The route: by §12.2.1, `F̄` is
a descent diagram for `ev₁` exactly when restriction is a homotopy equivalence on the morphism spaces
`Hom_{Fun(K▷, C)_{/F̄}}(F̄′, G)` for all cartesian `F̄′ → F̄` and `G → F̄`, and for a fixed `F̄′` this is the criterion of
§12.2.2 on `F̄′`; the converse uses §12.2.2 to promote weak colimit diagrams to colimit diagrams.

*Needs:* §11.2.3, §12.2.1, §12.2.2; Part InfinityCategoryFoundations §10.3.9.

**Checks.**
- The converse needs `K`-indexed colimits or a final object (Kerodon, Warning 7.7.2.9): if `C` is a Kan complex,
  `ev₁ : Fun(Δ[1], C) → C` is a trivial Kan fibration, so every `F̄ : K▷ → C` is an effective descent diagram, while for
  `C = ∂Δ[1]` (two points) and `K = ∅` the vertex `0` is not initial, so not a universal colimit diagram.

### 12.3 Universality in general ∞-categories

**12.3.1.** Prove that locally cartesian closed ∞-categories have universal colimits (Kerodon, Def. 7.7.3.4, tag
05UJ; Prop. 7.7.3.13, tag 05UT; Def. 7.7.3.14, tag 05UV; Prop. 7.7.3.19, tag 05V1; Cor. 7.7.3.20, tag 05V2;
Cor. 7.7.3.21, tag 05V3). For `C` with finite products, `e : M × X → Y` exhibits `M` as an exponential `Y^X` if every
`Hom_C(C₀, M) → Hom_C(C₀ × X, Y)` is a homotopy equivalence; `C` is cartesian closed if exponentials exist, and locally
cartesian closed if every slice `C_{/Y}` is cartesian closed. For `C` with finite limits and `G : C → C_{/X}` the
right adjoint of the forgetful functor (the pullback functor along `X → 1` of §11.2.3 (b), read through the trivial
Kan fibration `C_{/1} → C`, Tau Ceti `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`), exponentials `Y^X` exist for
all `Y` exactly when `G` has a right adjoint. `C` is
locally cartesian closed if and only if it admits pullbacks and every pullback functor `f^* : C_{/Y} → C_{/X}`
(§11.2.3 (b)) has a right adjoint. Then every weak colimit diagram is a descent diagram for `ev₁`, and if `C` has a
final object or
`K`-indexed colimits, `K`-indexed colimits in `C` are universal. The route: adjunctions on slices
(AdjointFunctorsAndLocalizations §6.1.1, §6.1.4); `f^*` is then a left adjoint and preserves colimits (§2.2.1), and
§12.2.3 applies.

*Needs:* §2.2.1, §11.1.1, §11.2.3, §12.2.3; AdjointFunctorsAndLocalizations §2.1.2, §2.2.2, §2.2.3, §6.1.1, §6.1.4;
Tau Ceti `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`.

**12.3.2.** Prove the cube-theorem characterizations of universal finite colimits (Kerodon, Def. 7.7.5.1, tag 05VN;
Rem. 7.7.5.2, tag 05VQ; Prop. 7.7.5.6, tag 05VU; Var. 7.7.5.7, tag 05VV; Prop. 7.7.5.8, tag 05VW; Cor. 7.7.5.9, tag
05VX). `C` satisfies the first Mather cube theorem if, in every cube `Δ[1]³ → C` whose back and left faces are pullback
squares and whose top and bottom faces are pushout squares, the front and right faces are pullback squares; it
satisfies the second Mather cube theorem if, in every cube whose bottom face is a pushout square and whose four vertical
faces are pullback squares, the top face is a pushout square (pushouts are universal). For `C` with pullbacks and finite
colimits: finite colimits are universal if and only if `C` satisfies the second cube theorem and its initial object is
universal; finite colimits are strongly universal if and only if `C` satisfies both cube theorems and its initial object
is universal; for `C` with pullbacks and `κ`-small colimits, `κ`-small colimits are universal (strongly universal) if
and only if `κ`-small coproducts are universal and `C` satisfies the second cube theorem (both cube theorems). The route:
finite colimits are generated by pushouts and the initial object (the dual of §11.2.2 (c)), and §12.2.1 for pushouts
read through the two cube conditions.

*Needs:* §11.2.2, §11.5.1, §12.2.1, §12.2.3.

**12.3.3.** Prove the relation between disjoint and strongly universal coproducts (Kerodon, Def. 7.7.4.1, tag 05V7;
Def. 7.7.4.5, tag 05VC; Var. 7.7.4.8, tag 05VF; Prop. 7.7.4.9, tag 05VG; Prop. 7.7.4.10, tag 05VJ; Cor. 7.7.4.11, tag
05VK). Objects `{X_i}` have a disjoint coproduct if they have a coproduct `X` whose insertions are monomorphisms (Part
InfinityCategoryFoundations §11.3.25) with `X_i ×_X X_j` initial for `i ≠ j`; `C` has disjoint coproducts if it has an
initial object and every pair has a disjoint coproduct. If `C` has disjoint coproducts and `I`-indexed coproducts, every
`I`-indexed family has a disjoint coproduct. If `C` has pullbacks and `I`-indexed coproducts, which are universal, and a
universal initial object, an `I`-indexed coproduct is strongly universal if and only if it is disjoint. For `C` with
pullbacks and `κ`-small coproducts, `κ`-small coproducts are strongly universal if and only if they are universal and
finite coproducts are strongly universal, if and only if they are universal and disjoint. `QC` has disjoint
coproducts. The route: §12.2.1 for discrete `K`, where cartesian transformations are arbitrary families and the
condition is the disjointness of pullbacks; for `QC`, §11.1.1 and that fully faithful functors are monomorphisms of `QC`
(Part Straightening §5.8.3).

*Needs:* §11.1.1, §12.1.2, §12.2.1; Part InfinityCategoryFoundations §11.3.25; Part Straightening §5.8.3.

**12.3.4.** Prove the criteria for commutation of limits with colimits (Kerodon, Prop. 7.7.7.1, tag 05XH;
Def. 7.7.7.2, tag 05XJ; Prop. 7.7.7.3, tag 05XK; Var. 7.7.7.4, tag 05XL). For `C` admitting `K`-indexed colimits and
`L`-indexed limits the following are equivalent: the limit functor `Fun(L, C) → C` preserves `K`-indexed colimits; the
limit diagrams in `Fun(L◁, C)` are closed under `K`-indexed colimits; the colimit functor `Fun(K, C) → C` preserves
`L`-indexed limits; the colimit diagrams in `Fun(K▷, C)` are closed under `L`-indexed limits; `K`-indexed colimits are
then said to commute with `L`-indexed limits. In `𝒮` (and in `𝒮_{<μ}` for `μ` of cofinality at least `κ` and
exponential cofinality at least `λ`, `K` `κ`-small, `L` `λ`-small) this holds if and only if the diagrams `K → 𝒮` with
contractible colimit are closed under `L`-indexed limits in `Fun(K, 𝒮)`. The route (Kerodon's): the limit functor is a
section of the trivial Kan fibration of §3.2.4 followed by evaluation, and §4.1.1 computes colimits in `Fun(L◁, C)`; for
`𝒮`, by §12.4.3, every diagram with colimit `X` is a cartesian transformation over the constant diagram at `X` up to
pulling back along points of `X`; `𝒮_{<μ}` admits these colimits and limits by §8.3.2 and §8.1.3.

*Needs:* §3.2.4, §4.1.1, §8.1.3, §8.3.2, §12.4.3; Part Straightening §3.1.6; Part InfinityCategoryFoundations
§14.0.3.

### 12.4 Descent in the ∞-category of spaces

**12.4.1.** Prove the fibration lemmas for left fibrations (Kerodon, Prop. 7.7.6.2, tag 05W1; Lemma 7.7.6.3, tag 05W3).
(a) For left fibrations `U : E → C` and `U′ : E′ → C` and a map `Γ : E′ → E` over `C`, `Γ` is an isofibration if and only
if it is a left fibration. (b) Consider maps `ι′ : E′ → Ē′`, `ι : E → Ē` and `C → C▷`, vertical left fibrations
`Ū : Ē′ → Ē`, `U : E′ → E`, `Ē → C▷`, `E → C`, with both squares pullbacks (`E′ = E ×_Ē Ē′`, `E = C ×_{C▷} Ē`). If `U` is
a Kan fibration and `ι` is a weak homotopy equivalence, then `ι′` is a weak homotopy equivalence if and only if `Ū` is a
Kan fibration. The route: (a) the left lifting criterion against
`{0} ⊆ Δ[1]` reduces both to the fibers (Part InfinityCategoryFoundations §5.3, §7.1); (b) right properness of the
Kan–Quillen model structure (ModelCategoryTheory, Part KanQuillen §2.3.1) and the fiberwise criterion for Kan
fibrations between left fibrations over `C▷` (Part InfinityCategoryFoundations §1.1, §5.3).

*Needs:* Part InfinityCategoryFoundations §1.1, §5.3, §7.1; ModelCategoryTheory, Part KanQuillen §2.3.1, §2.3.3.

**12.4.2.** Prove that cartesian transformations of spaces correspond to Kan fibrations of left fibrations (Kerodon,
Prop. 7.7.6.5, tag 05W6). For left fibrations `U : E → C`, `U′ : E′ → C` with transport representations `F`, `F′` and an
isofibration `Γ : E′ → E` over `C` compatible with `γ : F′ → F` (§8.2.1), the following are equivalent: `Γ` is a Kan
fibration; composition with `Γ` is a trivial Kan fibration `Fun(Δ[1], E′) → Fun({1}, E′) ×_{Fun({1}, E)} Fun(Δ[1], E)`;
for every edge `u` of `C` the corresponding map of Kan complexes of lifts of `u` is a homotopy equivalence, equivalently
the square of Kan complexes of lifts is a homotopy pullback square; `γ` is cartesian. The route: through §12.4.1 (a), the
homotopy pullback squares of Kan complexes are the pullback squares of `𝒮` (§11.2.1), and the fibers of `E`, `E′` over
the endpoints of `u` are the values of `F`, `F′` (§8.1.2).

*Needs:* §8.1.2, §8.2.1, §11.2.1, §12.4.1; Part InfinityCategoryFoundations §2.1, §5.4.

**12.4.3.** Prove that colimits of spaces are strongly universal (Kerodon, Thm 7.7.0.4, tag 05SH; Warning 7.7.0.5, tag
05SJ; Cor. 7.7.0.6, tag 05SK; Thm 7.7.6.1, tag 05W0; Prop. 7.7.6.6, tag 05W9; Prop. 7.7.6.7, tag 05WA; Cor. 7.7.5.10,
tag 05VY; HTT, Thm 6.1.3.9 (4), p. 548, with Lemma 6.1.3.14, p. 550). For a small simplicial set `C`, every
colimit diagram `F̄ : C▷ → 𝒮` is strongly
universal: for a natural transformation `γ : F̄′ → F̄` with `F̄` a colimit diagram and `γ|C` cartesian, `F̄′` is a colimit
diagram if and only if `γ` is cartesian. In particular, for a Kan complex `X`, a cocone `β : F → X` of a small diagram
exhibits `X` as a colimit if and only if, for every map of Kan complexes `X′ → X`, the pullback of `β` exhibits `X′` as a
colimit. The same holds in `𝒮_{<λ}` for `C` `cf(λ)`-small. This is a headline theorem, stated in `Suggested.lean` for
Tau Ceti's `SSet.spaces` as `isColimitDiagram_iff_isCartesianTransformation_spaces`, with `IsColimitDiagram` for
colimit diagrams `K▷ → C` and the notions of §12.1.1; the form in `𝒮_{<λ}` is not stated there, the pinned libraries
having no bounded ∞-categories of spaces. The route (Kerodon's):
realize `γ` by an isofibration of left fibrations over `C▷` compatible with it (§8.2.1, §12.4.1 (a)); `F̄` is a colimit
diagram exactly when `E ⊆ Ē` is a weak homotopy equivalence (§8.3.3), `γ` is cartesian exactly when the map of total
spaces is a Kan fibration (§12.4.2), and §12.4.1 (b) compares the two conditions.

*Needs:* §8.2.1, §8.3.2, §8.3.3, §12.1.1, §12.2.1, §12.4.1, §12.4.2; Tau Ceti `SSet.spaces`, `SSet.IsPullbackSquare`,
`SSet.coslice.IsColimit`, `SSet.coslice.objEquiv`.

**Checks.**
- In `N(Set)` small colimits are universal and not strongly universal (Kerodon, Warning 7.7.0.5; Ex. 7.7.2.22, tag
  05U0): for `G = ℤ/2` and `K = B(ℤ/2)`, the colimit of the trivial action on a point is a point, and for the free action
  on `X′ = {a, b}` with its equivariant map to the point, the square with corners `X′`, `X′/G`, `{∗}`, `{∗}/G` is not a
  pullback, since `X′` has two elements and the pullback one. In `𝒮` the colimit of the trivial action is `B(ℤ/2)`,
  that of the free action is a point, and the square with corners `{a, b}`, `Δ[0]`, `Δ[0]`, `B(ℤ/2)` is a pullback
  square, the homotopy fiber of `Δ[0] → B(ℤ/2)` being `ℤ/2`.

**12.4.4.** Prove that `𝒮` is locally cartesian closed and satisfies both Mather cube theorems, while `QC` satisfies
neither, and that small coproducts are strongly universal in `𝒮` and `QC` (Kerodon, Prop. 7.7.3.17, tag 05UY;
Cor. 7.7.3.23, tag 05V5; Ex. 7.7.5.3, tag 05VR; Ex. 7.7.5.5, tag 05VT; Cor. 7.7.4.12, tag 05VL). For a Kan complex `Y`,
`𝒮_{/Y}` is equivalent to `Fun(Y, 𝒮)` and is cartesian closed; colimits in `𝒮` are universal; a cube of Kan complexes
is subject to Mather's cube theorems in `𝒮` (Part InfinityCategoryFoundations §2.2.18, §2.2.19, transported by §11.2.1);
small coproducts in `𝒮` and in `QC` are strongly universal. `QC` violates both cube theorems. The route: local cartesian
closedness by §8.1.3 (exponentials are section spaces of left fibrations) or by §12.4.3 with §12.3.1; the cube
theorems by §11.2.1 and Part InfinityCategoryFoundations §2.2.18, §2.2.19, after replacing a cube in `𝒮` by a strictly
commutative cube of Kan complexes (Part Straightening §4.2.4); coproducts by §12.3.3.

*Needs:* §8.1.3, §11.2.1, §12.3.1, §12.3.2, §12.3.3, §12.4.3; Part InfinityCategoryFoundations §2.2.18, §2.2.19; Part
Straightening §4.2.4, §5.8.3.

**Checks.**
- `QC` violates the second cube theorem: gluing two edges `0 → 1` and `1 → 2` at the vertex `1` gives the pushout
  `Δ[2]` in `QC` (the inclusion `Λ[2, 1] ⊆ Δ[2]` is a categorical equivalence); pulling back along the edge
  `u : Δ[1] → Δ[2]` from `0` to `2` gives the pieces `{0}`, `{2}` and `∅`, whose pushout `{0} ⊔ {2}` is discrete, while
  the pullback of `Δ[2]` along `u` is `Δ[1]`.

### Examples

- In `𝒮`, a map `E → B` with `B` the colimit of `B_i` is recovered from its restrictions `E_i = E ×_B B_i`:
  `E` is the colimit of the `E_i` (§12.4.3); for `B = S¹` presented as the coequalizer of two maps `Δ[0] ⇉ Δ[0]`, a
  space over `S¹` is the same as a space with a self-equivalence (its fiber with monodromy).

### Dependencies

Layers 1–11; Part InfinityCategoryFoundations §1.1, §2.1–§2.2 (Kan complexes, homotopy pullbacks and the cube theorems
for Kan complexes), §5.3, §10.3, §10.4.10, §11.3.25, §14.0.3 (exponential cofinality); Part CartesianFibrations
§1.3; Part Straightening §4.2.4, §5.8.3;
AdjointFunctorsAndLocalizations §6.1; ModelCategoryTheory, Part KanQuillen §2.3 (right properness).

## Layer 13: Functorial straightening

Part Straightening constructs the universal cocartesian fibration `q_univ : 𝒬_• → 𝒬` (its Layer 6), proves that it
classifies cocartesian fibrations with small fibers up to equivalence, and proves that the Grothendieck construction
`F ↦ F^*𝒬_•` is an equivalence of `hKan`-enriched homotopy categories `h Fun(A, 𝒬) ≃ hcoCart(A)`, naturally in `A`
(Part Straightening §6.7.1–§6.7.3). This layer upgrades it to an equivalence of ∞-categories. For a small
∞-category `A`, regarded as an object `𝒜` of `𝒬`, the ∞-category `coCart(𝒜)` of small cocartesian fibrations over `A`
is a subcategory of the fiber over `𝒜` of the universal morphism classifier of Part Straightening §6.4.6, equivalent
to Cisinski and Nguyen's subcategory of the slice `𝒬_{/𝒜}` (§13.1.1); a comparison functor
`Φ_A : Fun(A, 𝒬) → coCart(𝒜)` is built from the evaluation map (§13.1.2), and it is an equivalence by directed
univalence and the recognition of equivalences (§13.1.3). This route uses no model-categorical localization; it is
the one this roadmap plans, and its statements without a locator are proved here from their *Needs:* items.
Naturality in the base is stated up to isomorphism of functors, coherently on composites in the homotopy
2-category (§13.2.1); a fully coherent natural equivalence of functors of `A` is not stated. The forms for `QC`, for
left fibrations, for cartesian and right fibrations, the small limits and colimits of `𝒬`, and the transfer to Tau
Ceti's `SSet.catInfty` follow (§13.3, §13.4). Throughout, `𝒬 : SSet.{u+1}`, `A` and `B` are small ∞-categories
(∞-categories in `SSet.{u}`, regarded in `SSet.{u+1}` through `SSet.uliftFunctor`), and "cocartesian fibration over
`A`" means one with small fibers (Part Straightening §6.1.1).

### 13.1 The ∞-category of cocartesian fibrations and the comparison functor

**13.1.1.** Define the ∞-category `coCart(𝒜)` of small cocartesian fibrations over `A` (Cisinski–Nguyen, 8.15, for the
slice model; the model through the morphism classifier is defined here from its *Needs:* items). Let
`H_𝒜 = Hom_{𝒬×𝒬}(𝒬_•⁰, 𝒬_•¹) ×_𝒬 {𝒜}` be the fiber over the vertex `𝒜` of the target map of the universal morphism
classifier (Part Straightening §6.4.6): an `n`-simplex is a cocartesian fibration `Z → Δ[n]` with small fibers
together with a morphism of cocartesian fibrations `Z → Δ[n] × A` over `Δ[n]`, so that its objects are the pairs
`(X, p : X → A)` of a small ∞-category and a functor. `coCart(𝒜) ⊆ H_𝒜` is the subcategory (Part
InfinityCategoryFoundations §5.1) whose objects are the pairs isomorphic in `H_𝒜` to a pair `(X, p)` with `p` a
cocartesian fibration, and whose morphisms are the edges whose underlying functor over `A`, determined up to
isomorphism over `A` by a transport (Part Straightening §6.5.2), preserves cocartesian edges once source and target
are replaced by isomorphic pairs whose functors are cocartesian fibrations. This does not depend on the
replacements, since an isomorphism of `H_𝒜` between two such pairs is an equivalence of cocartesian fibrations over
`A`, which preserves cocartesian edges (Part CartesianFibrations §6.3.5). So `coCart(𝒜)` is replete in `H_𝒜`, as
Cisinski and Nguyen's subcategory of the slice is (8.15): every object of `H_𝒜` isomorphic to one of its objects lies
in it. API:
- `H_𝒜` is an ∞-category, and the source map `H_𝒜 → 𝒬` is a right fibration (Part Straightening §6.4.4, §6.4.6);
- directed univalence (Part Straightening §6.7.4) identifies `H_𝒜` with the fiber `Fun(Δ[1], 𝒬) ×_𝒬 {𝒜}`, which the
  slice diagonal (Part InfinityCategoryFoundations §10.3.9) identifies with the slice `𝒬_{/𝒜}`; under these
  equivalences `coCart(𝒜)` corresponds to Cisinski and Nguyen's subcategory `coCart(𝒜) ⊆ 𝒬_{/𝒜}`;
- the morphism space of `coCart(𝒜)` from `(X, p)` to `(Y, q)` is homotopy equivalent to the Kan complex
  `Map♯_A(X, Y)`, the core of the ∞-category of functors over `A` preserving cocartesian edges (Part Straightening
  §6.5.1), compatibly with composition; so the homotopy category of `coCart(𝒜)` is `hcoCart(A)` (Part Straightening
  §6.5.5) and its `hKan`-enriched homotopy category is the enriched `hcoCart(A)`;
- the full subcategory `LFib(𝒜) ⊆ coCart(𝒜)` on the left fibrations has as morphisms all functors over `A`, and its
  homotopy category is Kerodon's `hLFib(A)` (§8.2.1; Kerodon, Notation 7.4.2.1, tag 05R6).

*Needs:* Part Straightening §6.4.4, §6.4.6, §6.5.1, §6.5.2, §6.5.5, §6.7.2, §6.7.4, §6.8.1; Part
InfinityCategoryFoundations §5.1, §7.2, §10.1, §10.3.9; Part CartesianFibrations §1.2.5, §5.4, §6.3.5.

**Checks.**
- For `A = Δ[0]`, `coCart(𝒜) = H_𝒜`, since every functor to a point is a cocartesian fibration and every functor over
  a point preserves cocartesian edges (the isomorphisms); by directed univalence it is equivalent to `𝒬_{/Δ[0]} ≃ 𝒬`.
- The subcategory is not full: for `A = Δ[1]`, the diagonal `Δ[1] → Δ[1] × Δ[1]` is a functor over `Δ[1]` from `id`
  to the projection to the second factor, and it does not preserve cocartesian edges: `0 → 1` is `id`-cocartesian, while
  its image `(0, 0) → (1, 1)` is not cocartesian for the projection, whose cocartesian edges are the `(j, 0) → (j, 1)`.
- The subcategory is replete, which taking only the pairs whose functor is a cocartesian fibration would not give: for
  `A = J`, the nerve of the contractible groupoid on two objects `0` and `1`, the pair `(Δ[0], {0} → J)` is isomorphic
  in `H_𝒥` to `(J, id)`, the inclusion `{0} → J` being an equivalence over `J`; `{0} → J` is not a cocartesian
  fibration, the edge `0 → 1` having no lift, yet `(Δ[0], {0} → J)` is an object of `coCart(𝒥)` because `(J, id)`
  is.

**13.1.2.** Construct the comparison functor `Φ_A : Fun(A, 𝒬) → coCart(𝒜)` (no locator; constructed here from the
items of its *Needs:* line). The evaluation map `Fun(A, 𝒬) × A → 𝒬` classifies the pullback `E_A → Fun(A, 𝒬) × A` of `q_univ`;
the composite `E_A → Fun(A, 𝒬)` is a cocartesian fibration with small fibers (a composite of cocartesian fibrations,
the projection of a product with an ∞-category being one), whose fiber over `f` is `f^*𝒬_•`, and `E_A → Fun(A, 𝒬) × A`
is a morphism of cocartesian fibrations over `Fun(A, 𝒬)` to the product fibration, which is classified by the
constant map at `𝒜`. By the universal property of the morphism classifier (Part Straightening §6.4.6) this datum is a
map `Fun(A, 𝒬) → H_𝒜`; it factors through `coCart(𝒜)` and carries `f` to `(f^*𝒬_• → A)`, and an edge `α : f → g` to
the transport `f^*𝒬_• → g^*𝒬_•` of the fibration over `Δ[1] × A` classified by `α` (Part Straightening §6.5.2). API:
- on homotopy categories `Φ_A` is the Grothendieck construction `Gr_A` (Part Straightening §6.5.6);
- on morphism spaces `Φ_A` is, up to homotopy, the comparison map
  `Hom_{Fun(A, 𝒬)}(f, g) → Map♯_A(f^*𝒬_•, g^*𝒬_•)` of Part Straightening §6.5.3, composed with the identification of
  §13.1.1.
The route: transports along edges of `Fun(A, 𝒬)` preserve cocartesian edges over `A`, because cocartesian lifts in
`E_A → Fun(A, 𝒬) × A` of the edges `(α, id_a)` and `(id_g, e)` compose in either order to cocartesian lifts of
`(α, e)` (Part CartesianFibrations §1.2.4, §1.3.1); the comparison with Part Straightening §6.5.3 holds by
construction, both being defined from the universal morphism classifier.

*Needs:* §13.1.1; Part Straightening §6.2.2, §6.4.6, §6.5.2, §6.5.3, §6.5.6; Part CartesianFibrations §1.2.4,
§1.3.1, §1.3.11, §2.1.10; Mathlib `CategoryTheory.ihom`.

**13.1.3.** Prove that the comparison functor is an equivalence of ∞-categories (Cisinski–Nguyen, Thm 8.16, for the
statement; Prop. 7.2, Cor. 7.3, Rem. 8.14 for its homotopy-category and morphism-space forms; the proof here uses no
model-categorical localization). For every small ∞-category `A`, `Φ_A : Fun(A, 𝒬) → coCart(𝒜)` is an equivalence of
∞-categories. This is a headline theorem; `Suggested.lean` does not state it, the pinned libraries having no
universal cocartesian fibration. The route: `Φ_A` is fully faithful because on morphism spaces it
is, by §13.1.2, the comparison map of Part Straightening §6.5.3, a homotopy equivalence by Part Straightening §6.7.2,
followed by the identification of §13.1.1; it is essentially surjective because every small cocartesian fibration over
`A` is classified by a map `A → 𝒬` (Part Straightening §6.2.2), and an isomorphism of cocartesian fibrations over `A`
is an isomorphism of `coCart(𝒜)`; conclude by the recognition of equivalences (Part InfinityCategoryFoundations
§12.3.1).

*Needs:* §13.1.1, §13.1.2; Part Straightening §6.2.2, §6.7.2, §6.7.3; Part InfinityCategoryFoundations §12.1,
§12.3.1.

**Checks.**
- For `A = Δ[0]`, `Φ_A` is, up to the identification of §13.1.1, the identity of `𝒬`: a vertex `X` of `𝒬` goes to
  `(X → Δ[0])`.
- For `A = Δ[1]`, an object of `Fun(Δ[1], 𝒬)` is an edge `X₀ → X₁` of `𝒬`, and `Φ_A` sends it to a cocartesian
  fibration over `Δ[1]` with fibers `X₀`, `X₁` whose transport is the corresponding functor (its mapping cylinder,
  Part CartesianFibrations §3.2); for the edges given by `id : Δ[0] → Δ[0]` and by `∅ → Δ[0]` these are `id_{Δ[1]}` and
  the inclusion `{1} → Δ[1]`.

### 13.2 Naturality in the base

**13.2.1.** Prove that the comparison functors are natural in the base up to isomorphism (no locator; proved here from
its *Needs:* items). For a functor `u : A → B` of small ∞-categories, let `u^* : coCart(ℬ) → coCart(𝒜)` be base change,
the restriction of a right adjoint of postcomposition `Σ_u : 𝒬_{/𝒜} → 𝒬_{/ℬ}` with the edge `𝒜 → ℬ` of `𝒬`
classifying `u`, read on `H_𝒜` and `H_ℬ` through the identifications of §13.1.1 (the right adjoint exists by §11.2.3 (b), since `𝒬` has pullbacks, §13.4.1, and is unique up to isomorphism by
AdjointFunctorsAndLocalizations §2.2.2); it takes values in `coCart(𝒜)`, which is replete (§13.1.1), because a
pullback of a cocartesian fibration is a cocartesian fibration and base change preserves cocartesian edges (Part
CartesianFibrations §1.3.3). Then `Φ_A ∘ (− ∘ u)` and `u^* ∘ Φ_B` are isomorphic in
`Fun(Fun(B, 𝒬), coCart(𝒜))`, by an isomorphism whose
value at `f` is the canonical equivalence `(f ∘ u)^*𝒬_• ≅ A ×_B f^*𝒬_•`; for composable `u : A → B`, `v : B → C` the
isomorphism for `v ∘ u` is the composite of those for `u` and `v` in the homotopy category of `Fun(Fun(C, 𝒬),
coCart(𝒜))`. The route: the strict pullback of a cocartesian fibration along `u` is a categorical pullback (Part
InfinityCategoryFoundations §8.2.14), hence a pullback in `𝒬 ≃ QC` (§10.1.4); the natural map
`A ×_B (−)^*𝒬_• → (−)^*𝒬_•` over `u` is a morphism of cocartesian fibrations over `Fun(B, 𝒬)`, which the morphism
classifier turns into a natural transformation `Σ_u ∘ Φ_A ∘ (− ∘ u) → Φ_B` over `ℬ`, adjoint to the comparison
(postcomposition carries the adjunction on slices to one between functor ∞-categories, AdjointFunctorsAndLocalizations
§2.2.4 (1)); it is an isomorphism pointwise, hence an isomorphism (Part InfinityCategoryFoundations §7.2); the
compatibility with composites holds on objects by the pasting of pullbacks (§11.2.2 (a)) and is checked in the
homotopy category by Part Straightening §6.7.3.

*Needs:* §10.1.4, §11.2.2, §11.2.3, §13.1.1, §13.1.2, §13.4.1; AdjointFunctorsAndLocalizations §2.1.2, §2.2.2, §2.2.4,
§6.1.4; Part Straightening §6.4.6, §6.7.1, §6.7.3; Part InfinityCategoryFoundations §7.2, §8.2.14, §10.3.9; Part
CartesianFibrations §1.3.3.

**13.2.2.** Prove that base change has a left adjoint corresponding to left Kan extension (no locator; proved here
from its *Needs:* items). For `u : A → B`, base change `u^* : coCart(ℬ) → coCart(𝒜)` has a left adjoint, and under
`Φ_A`, `Φ_B` it corresponds to the left Kan extension functor `u_! : Fun(A, 𝒬) → Fun(B, 𝒬)` along `u`, the left
adjoint of restriction (§6.6.3), which exists because `𝒬` admits small colimits (§13.4.1); likewise base change has
a right adjoint corresponding to right Kan extension. The route: transport the adjunction `u_! ⊣ (− ∘ u)` along the
equivalences of §13.1.3 and the isomorphism of §13.2.1, using that adjoints are unique up to isomorphism
(AdjointFunctorsAndLocalizations §2.2.2) and that adjunctions transport along equivalences
(AdjointFunctorsAndLocalizations §2.2.3).

*Needs:* §6.6.3, §13.1.3, §13.2.1, §13.4.1; AdjointFunctorsAndLocalizations §2.2.2, §2.2.3.

**Checks.**
- For `u : A → Δ[0]`, `u^* : 𝒬 → coCart(𝒜)` sends `X` to `X × A → A`, and its left adjoint corresponds to the colimit
  functor `Fun(A, 𝒬) → 𝒬`, so it sends a cocartesian fibration `E → A` to the localization of `E` at its cocartesian
  edges (§9.2.1), not to `E` itself: for `E = A = Δ[1]` the left adjoint gives `Δ[0]`.

### 13.3 The forms for left, cartesian and right fibrations

**13.3.1.** Prove the forms for `QC` and for left fibrations (no locator for the `QC` form; Kerodon, Thm 7.4.2.4, tag
05R9, Rem. 7.4.2.5, tag 05RA, for the homotopy-category form for left fibrations). Composing with the equivalence
`Ψ : 𝒬 → QC` and its inverse (Part Straightening §6.9.3) gives an equivalence `Fun(A, QC) ≃ coCart(𝒜)` sending `F` to
a cocartesian fibration whose covariant transport representation is `F` (Part Straightening §6.9.4), equivalently to
`∫_A F → A` (Part Straightening §4.1.1, §4.3.11). `Φ_A` restricts to an equivalence `Fun(A, 𝒬_Kan) ≃ LFib(𝒜)` (Part
Straightening §6.8.1), hence `Fun(A, 𝒮) ≃ LFib(𝒜)`, natural in `A` as in §13.2.1; on homotopy categories it is the
equivalence `hFun(A, 𝒮) ≃ hLFib(A)` of §8.2.2, up to natural isomorphism. The route: §13.1.3 and the full
subcategories of left fibrations and of Kan complexes (Part Straightening §6.8.1, §6.8.4, §6.9.4); the comparison with
§8.2.2 by §13.1.2 (on homotopy categories `Φ_A` is `Gr_A`) and §8.2.1 (compatibility of transports).

*Needs:* §8.2.1, §8.2.2, §13.1.1, §13.1.2, §13.1.3, §13.2.1; Part Straightening §4.1.1, §4.3.11, §6.8.1, §6.8.4,
§6.9.3, §6.9.4.

**13.3.2.** Prove the forms for cartesian and right fibrations (no locator; proved here from its *Needs:* items). For a
small ∞-category `C`, let `Cart(𝒞)` be the subcategory of `H_𝒞` defined as §13.1.1 defines `coCart(𝒜)`: its objects
are the pairs isomorphic in `H_𝒞` to a pair `(X, p)` with `p` a cartesian fibration, and its morphisms are the edges
whose underlying functor over `C` preserves cartesian edges once source and target are replaced by isomorphic pairs
whose functors are cartesian fibrations (independent of the replacements, an equivalence of cartesian fibrations over
`C` preserving cartesian edges by Part CartesianFibrations §6.3.5 applied to opposites), so that `Cart(𝒞)` is replete
in `H_𝒞`; let `RFib(𝒞)` be its full subcategory on the right fibrations. There are equivalences
`Fun(Cᵒᵖ, 𝒬) ≃ Cart(𝒞)` and `Fun(Cᵒᵖ, 𝒬_Kan) ≃ RFib(𝒞)` sending `f` to a cartesian fibration over `C` whose fiber over
`c` is equivalent to `f(c)`, compatible with the contravariant transport representations of Part Straightening
§7.3.1 under `Ψ`, and natural in `C` as in §13.2.1. The route: `f ↦ (Φ_{Cᵒᵖ}(σ ∘ f))ᵒᵖ`, where `σ` is the opposition
functor (Part Straightening §7.2.6), transported to `𝒬` along Part Straightening §6.9.3; passing to opposites carries
cocartesian fibrations over `Cᵒᵖ` to cartesian fibrations over `C` (Part CartesianFibrations §1.3.1; Part
Straightening §6.9.6) and is an equivalence `coCart(𝒞ᵒᵖ) ≃ Cart(𝒞)` (the restriction of `σ` on slices, Part Straightening §7.2.7, §7.2.8);
compatibility with contravariant transport by Part Straightening §7.3.3.

*Needs:* §13.1.1, §13.1.3, §13.2.1, §13.3.1; Part Straightening §6.8.1, §6.9.3, §6.9.6, §7.2.6, §7.2.7, §7.2.8,
§7.3.1, §7.3.3, §7.3.5; Part CartesianFibrations §1.3.1, §6.3.5.

**Checks.**
- The opposition is needed: for `C = Δ[1]` and `f : Δ[1]ᵒᵖ → 𝒬` with `f(1) = Δ[0]`, `f(0) = Δ[1]` and transport
  picking the initial vertex `0` of `Δ[1]`, the cartesian fibration of this section is the map of partially ordered
  sets `{a < b, a < c} → [1]` (`a, b ↦ 0`, `c ↦ 1`), whose cartesian lift of `0 → 1` at `c` starts at the initial
  vertex `a` of the fiber over `0`; omitting `σ` gives `(Φ_{Cᵒᵖ}(f))ᵒᵖ`, whose cartesian lift starts at the final
  vertex of the fiber over `0`, and the two are not equivalent over `Δ[1]`.

### 13.4 Limits and colimits of `𝒬` and the transfer to `SSet.catInfty`

**13.4.1.** Prove that `𝒬` admits small limits and colimits (Cisinski–Nguyen, Cor. 7.4, Rem. 7.5, for colimits; the
route here is the comparison with `QC`). `𝒬` admits small limits and colimits; the limit of `f : C → 𝒬` is the
∞-category of cocartesian sections of `f^*𝒬_• → C` and its colimit is the localization of `f^*𝒬_•` at its cocartesian
edges. This is a headline theorem; as for §13.1.3, `Suggested.lean` does not state it. The route: `Ψ : 𝒬 → QC` is an
equivalence (Part Straightening §6.9.3)
under which classifying maps become transport representations (Part Straightening §6.9.4); §9.1.2, §9.2.1 and
§2.1.2.

*Needs:* §2.1.2, §9.1.2, §9.2.1; Part Straightening §6.9.3, §6.9.4.

**13.4.2.** Prove the transfer to Tau Ceti's ∞-category of ∞-categories (no locator; proved here from its *Needs:*
items). The isomorphism `QC ≅ SSet.catInfty` of Part Straightening §3.0.1, which sends an ∞-category `X` to `Xᵒᵖ`,
composed with `σ` and with §13.3.1, gives an equivalence `Fun(A, SSet.catInfty) ≃ coCart(𝒜)` sending `F` to a
cocartesian fibration whose fiber over `a` is equivalent to the ∞-category `F(a)`, natural in `A` as in §13.2.1; in
particular `SSet.catInfty` has small limits and colimits (§9.1.2, §9.2.1). The route: `σ` is an involution of `QC`
(Part Straightening §7.2.8) correcting the passage to opposites of Part Straightening §3.0.1.

*Needs:* §9.1.2, §9.2.1, §13.3.1; Part Straightening §3.0.1, §7.2.6, §7.2.7, §7.2.8; Tau Ceti `SSet.catInfty`.

### Examples

- For `A = BG` the nerve of a group, `coCart(𝒜)` is the ∞-category of small ∞-categories with a `G`-action in the
  homotopy-coherent sense, and §13.1.3 identifies it with `Fun(BG, 𝒬)`; base change along `Δ[0] → BG` forgets the
  action, and its left adjoint is induction, `X ↦ ⊔_{g ∈ G} X` with `G` permuting the summands (§13.2.2: by §6.1.1
  the left Kan extension along `Δ[0] → BG` takes at the object `∗` of `BG` the colimit of the constant diagram at `X`
  over `Δ[0] ×_{BG} BG_{/∗}`, the discrete set `G`); base change along `BG → Δ[0]` equips an ∞-category with the
  trivial action, and its left adjoint is the homotopy orbits, the colimit over `BG` (§13.2.2, §13.4.1). For
  `G = ℤ/2` and `X = Δ[0]` the first gives two points exchanged by the action, the second `B(ℤ/2)`.

### Dependencies

Layers 1–12 (limits and colimits of `QC`, Kan extensions, adjunctions); Part Straightening Layer 6 (the universal
cocartesian fibration, the morphism classifier, univalence, directed univalence, the comparison with `QC`) and §7.2–§7.3
(the opposition functor, contravariant transport); Part InfinityCategoryFoundations §8.2, §10.3, §12.3;
AdjointFunctorsAndLocalizations §2.2.

## Downstream consumers

- The planned Part YonedaEmbedding of the family index would use Kan extensions (Layers 6 and 7) to make the
  presheaf ∞-category functorial and to describe free cocompletion, limits and colimits of spaces (Layer 8) for the
  Hom functor and corepresentability, and the cartesian forms of §9.1.4.
- The planned Part AccessibleAndPresentable of the family index would use cofinality (Layer 5), the bounded forms of
  the limits and colimits of `𝒮` and `QC` (§8.3.2, §9.2.5) and the commutation of limits with colimits (§12.3.4).

## Scope and ownership

This roadmap owns limits, colimits and Kan extensions in ∞-categories in Kerodon's formulation, and their
computation in `𝒮` and `QC`: the morphism-space definition of limits and its comparison with the library's limit
cones, existence, limit functors, powers and copowers (Layer 1); preservation, detection, creation, adjoints and
reflective subcategories (Layer 2); relative limits (Layer 3); colimits in functor ∞-categories, fiber products,
towers and sections (Layer 4); Kerodon's cofinal maps, their identification with the final and initial maps of Part
InfinityCategoryFoundations and with Tau Ceti's `SSet.IsFinal`, and Theorem A (Layer 5); Kan extensions (Layers 6 and
7); limits and colimits of spaces and of ∞-categories, with the cartesian forms (Layers 8 and 9); homotopy limits and
colimits of strict diagrams and their comparison with model-categorical homotopy limits for the Kan–Quillen and
Joyal structures (Layer 10); products, pullbacks, equalizers, towers and completeness (Layer 11); universality of
colimits and descent (Layer 12); and the functorial form of straightening (Layer 13). It is the InfinityCategoryTheory
family's Part on limits and Kan extensions, which the family index and Parts InfinityCategoryFoundations,
CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations call Part LimitsAndKanExtensions; the roadmap
LimitsAndKanExtensions of the HTT-based family, below, is a different text. The family assigns to this Part the
identification of Kerodon's right cofinal maps with final maps and Theorem A (Part InfinityCategoryFoundations,
Scope and ownership; §5.1.1, §5.3.1), the description of homotopy pullback and pushout squares of Kan complexes as pullback and pushout squares of `𝒮` (Kerodon, Rem. 3.4.0.11, tag
010J; §11.2.1), Kan extensions in relative exponentials (Kerodon §7.3.7; §7.2.1) and the description of colimits of strict diagrams of ∞-categories by localizing `holim→`
(Kerodon §7.5; §10.2.2), both from Part CartesianFibrations, and the forms for `QC` and `𝒬` of the functorial
classification of cocartesian fibrations (Part Straightening, Layer 6 and Scope and ownership; Layer 13). Kerodon's
Prop. 8.6.8.13 and Prop. 8.6.8.16 (tags 05WP, 05WR), the cartesian forms of the limit of a diagram of ∞-categories,
are stated here (§9.1.4) because the family places them after Part Straightening and before Part YonedaEmbedding.

Already in the libraries, and cited above rather than restated:
- Tau Ceti: limit and colimit cones as terminal and initial vertices of slices and coslices (`SSet.slice.IsLimit`,
  `SSet.coslice.IsColimit`), their uniqueness, duality, the empty diagram, limits in nerves of categories and posets,
  the mapping-space criterion (`SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp`); the size classes
  `SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize`, `SSet.PreservesLimitsOfSize`, `SSet.PreservesColimitsOfSize` with
  their duality, invariance and shrinking lemmas; pullback and pushout squares `SSet.IsPullbackSquare`,
  `SSet.IsPushoutSquare` (Kerodon, Def. 7.6.2.1, tag 03FF); final maps in the form of Theorem A (`SSet.IsFinal`), the
  finality of terminal vertices and the comparison with Mathlib's final functors on nerves
  (`CategoryTheory.Functor.isFinal_nerveMap_iff`, `CategoryTheory.Functor.final_of_isFinal_nerveMap`); the comma
  simplicial sets and pointwise cones of Kan extensions (`SSet.comma`, `SSet.comma.pointwiseCone`); sections and
  cocartesian sections (`SSet.ihomOver`, `SSet.coherentSections`, `SSet.coCartesianSections`, HTT, Cor. 3.3.3.2 in its
  cocartesian dual); the localization of a simplicial set at a set of edges with its existence
  (`SSet.IsLocalization`, `SSet.exists_isLocalization`); `SSet.spaces` and `SSet.catInfty`.
- Mathlib has no limits of quasicategories; its limits, final functors and Kan extensions of categories appear here
  only in Checks through nerves. Kan extensions here are not defined through Mathlib's
  `CategoryTheory.Bicategory.LeftExtension` in the homotopy 2-category `SSet.QCat.bicategory`, which records only
  homotopy classes.

Boundaries with the planned later Parts of the family index, none of which is consumed here. The index plans the
Yoneda embedding, presheaves, twisted arrows beyond Part Straightening §7.1, cospans, couplings, the Hom functor
`Cᵒᵖ × C → 𝒮`, free cocompletion, idempotents and conjugate and dual fibrations as Part YonedaEmbedding, which is also
the place of Kerodon's Rem. 8.6.8.7 (tag 05WK); §9.1.4 is proved through the opposition functor of Part Straightening
§7.2 and does not use it. It plans filtered colimits, Ind-completions and compact objects as Part
AccessibleAndPresentable.

Further subjects lie outside this roadmap, and no section here states them: sifted colimits, geometric realizations,
simplicial and groupoid objects; limits in ∞-categories of presentable ∞-categories; lax, oplax and weighted limits,
ends and coends; decomposition of a colimit along a colimit of indexing ∞-categories and bar constructions;
adjointable squares, relative adjunctions and adjunctions in families; homotopy limits and colimits in a general
fibrant simplicial category, such as the fibrant–cofibrant objects of a simplicial model category (HTT, Thm 4.2.4.1,
p. 257, which Layer 10 states only for `Kan` and `QCat`, the cases of the Kan–Quillen and Joyal structures); relative
∞-categories, the localization functor and Theorem B; descent in ∞-topoi; and a fully coherent naturality of
straightening in the base, as a natural equivalence of functors of the base (Layer 13 states it up to isomorphism,
coherently in the homotopy 2-category).

Boundary with GeneralizedCohomology §2.11. Its paragraphs "Coherent model diagrams and stable enhancements" and
"Marked fibrations and Kan extensions" plan statements that coincide with statements here, in its own model (marked
straightening and rectification). GeneralizedCohomology §2.11 owns each of them in its form; the sections named below
are kept variants, each differing as its clause says, and this roadmap does not consume §2.11:
- limits as terminal cones with the mapping-space criterion: Tau Ceti library facts, cited by both; §1.1.1 and
  §1.1.2 add Kerodon's morphism-space definition and its comparison;
- the homotopy (co)limit comparison of HTT, Thm 4.2.4.1, for fibrant simplicial categories: §10.1.2, §10.1.4,
  §10.2.1, §10.2.2 and §10.3.1 are the instances `Kan` and `QCat` (the Kan–Quillen and Joyal structures), proved
  through Kerodon's explicit homotopy limits and colimits;
- colimits in `Cat∞` constructed from the marked model: §9.2.1 computes colimits in Kerodon's `QC` as localizations at
  cocartesian edges, and transfers existence to `SSet.catInfty`;
- the identification of straightening with `Fun(S, Cat∞)`, natural under pullback, and the identification of right
  fibrations with `Fun(Sᵒᵖ, Spaces)`: Layer 13 states the forms for `𝒬`, `QC`, left, cartesian and right fibrations,
  with `coCart(𝒜)` modelled through the universal morphism classifier of Part Straightening and proved from directed
  univalence without marked straightening;
- descent of cocartesian fibrations across a colimit of bases: Layer 12 states universality and descent for the
  target fibration and strong universality of colimits in `𝒮`, not descent of cocartesian fibrations;
- Kan extensions defined by functor-space universal properties, with pointwise formulas, existence, composition,
  base change and absoluteness: Layers 6 and 7 define Kan extensions pointwise (Kerodon's definition, through Tau
  Ceti's pointwise cones) and prove the functor-space universal property (§6.6.2), existence (§6.5.2), transitivity
  (§7.1.4, §7.1.7) and base change for relative Kan extensions (§6.3.3); absolute Kan extensions are not stated.

Boundary with EnhancedDerivedSheaves. Its sections plan, in the form its later sections use and with foundations it
takes from GeneralizedCohomology §2.11, statements that coincide with statements here; EnhancedDerivedSheaves owns
each in its form and the sections named below are kept variants; this roadmap does not consume EnhancedDerivedSheaves:
- §E0.4 (Tau Ceti's `SSet.IsFinal` with Theorem A, the colimit characterization, composition and the comparison with
  Mathlib's `Functor.Final`): §E0.4 compares two definitions of final maps, the weak contractibility of the fiber
  products `K ×_L L_{y/}` and Joyal's through right fibrations, while §5.3.1 with §5.1.1 compares three, adding the
  final maps of Part InfinityCategoryFoundations §9.3.1 defined through the contravariant model structure, and §5.2.2
  proves the colimit characterization for them;
- §E0.7 (limits as cocartesian sections of a fibration classified by `B → Cat∞`): §9.1.2 is the form for Kerodon's
  `QC` and covariant transport representations, with the diffraction criterion §9.1.1;
- §E3.1 (relative left Kan extension along a full inclusion and the finality of a terminal fiber): §E3.1 states the
  trivial Kan fibration of relative left Kan extensions for a categorical fibration `p : D → B` over one fixed
  functor `C → B`, while §6.6.5 states it, for an isofibration `U : D → E`, over the whole of
  `Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)`, of which §E3.1's form is the fiber over one vertex of `Fun(C, E)`; §5.3.4
  obtains the finality of the fiber over a final object as a case of the stability of right cofinal maps under
  pullback along cocartesian fibrations of simplicial sets.

GeneralizedCohomology §2.11 and EnhancedDerivedSheaves §E0.4, §E0.7 and §E3.1 state, in their own forms, the
statements that coincide with statements here (the two boundaries above); they may cite this roadmap for the forms
stated here.

Neighbouring roadmaps that use the same notions and consume no section here: StableHomotopyKTheory §2.29, §2.31,
§2.33 and §2.34 and ModelCategoryTheory, Part KanQuillen §3.5.2 and §3.5.3 (Thomason's homotopy colimit comparison and
Quillen's Theorems A and B for categories; Quillen's Theorem A appears here only as a Check of §5.3.1, Kerodon's
Ex. 7.2.3.3); PresentableNCategories, which takes Kan extensions and limits from EnhancedDerivedSheaves §E3.1 and
§E3.2.

The HTT-based InfinityCategoryTheory family has a roadmap LimitsAndKanExtensions on the same subject (fat joins and
slices, cofinal maps, Theorem A, homotopy colimits and HTT's Thm 4.2.4.1, limits in spaces and `Cat∞`, Kan extensions,
presheaf ∞-categories, simplicial and groupoid objects) built on that family's foundations. This roadmap owns the
results the two state in common: limits as final objects of slices (§1.1.2), cofinality and Theorem A (Layer 5), Kan
extensions with their existence and adjunction (Layer 6), and limits and colimits in spaces and ∞-categories (Layers 8
and 9). That roadmap is not a supplier here: it rests on its own family's Parts, not on the Parts cited above.

## Exact supplier contracts

### From Mathlib

- `SSet.Quasicategory`, `CategoryTheory.ihom` (functor ∞-categories), `SSet.uliftFunctor`,
  `SSet.boundary`, `SSet.horn`, `SSet.sd`, `CategoryTheory.nerve`: the carriers of ∞-categories, diagrams and indexing
  simplicial sets.
- `CategoryTheory.Limits.IsLimit`, `CategoryTheory.Limits.functorCategoryHasColimitsOfShape`,
  `CategoryTheory.Functor.lan`: limits, pointwise colimits and pointwise left Kan extensions of categories, used in
  Checks and Examples through nerves.
- `AlgebraicTopology.normalizedMooreComplex`, `CategoryTheory.Abelian.DoldKan.equivalence`: the normalized chain
  complex and the Dold–Kan correspondence (§1.3.5).
- `SSet.QCat.bicategory`, `CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Bicategory.IsLeftAdjoint`: the
  homotopy 2-category of ∞-categories and its adjunctions, the carriers of §2.2.1 and §6.6.3 in `Suggested.lean`;
  assumed: they are the adjunctions of AdjointFunctorsAndLocalizations §2.1.2 (its §2.2.1).
- `CategoryTheory.MonoidalClosed.pre`, `CategoryTheory.MonoidalClosed.curry`, `CategoryTheory.ihom.ev`, `SSet.const`,
  `CategoryTheory.Limits.pullback`: restriction of functors, the diagonal, evaluation at a vertex and fiber products
  of simplicial sets.

### From Tau Ceti

- Limits and colimits: `SSet.slice`, `SSet.slice.homEquiv`, `SSet.slice.IsLimit`, `SSet.slice.isLimit_iff`,
  `SSet.slice.IsLimit.isEquivalence`, `SSet.slice.isLimit_iff_nonempty_isTerminal`, `SSet.coslice.IsColimit`,
  `SSet.coslice.isColimit_iff`, `SSet.coslice.isColimit_iff_isLimit_op`, `SSet.coslice.isColimit_iff_isLUB`, the
  mapping-space criteria `SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp` and
  `SSet.coslice.isColimit_iff_forall_isWeakHomotopyEquivalence_precomp`, the iterated slices `SSet.slice.iteratedIso`,
  `SSet.coslice.iteratedIso`, and `SSet.isTerminalVertex_iff_rlp_monomorphisms_π`; assumed: a limit cone is a terminal
  vertex of the slice and colimits are limits in the opposite.
- Size classes: `SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize`, `SSet.PreservesLimitsOfSize`,
  `SSet.PreservesColimitsOfSize`, `SSet.hasLimitsOfSize_iff_forall_exists_isLimit`,
  `SSet.hasColimitsOfSize_iff_forall_exists_isColimit`, `SSet.preservesLimitsOfSize_iff_forall_isLimit_map`,
  `SSet.preservesColimitsOfSize_iff_forall_isColimit_map`, `SSet.HasLimitsOfSize.of_iso`,
  `SSet.HasColimitsOfSize.of_iso`.
- Squares: `SSet.IsPullbackSquare`, `SSet.IsPushoutSquare`, read through `Δ[0] ⋆ Λ[2, 2] ≅ Δ[1] × Δ[1]`.
- Slices of fibrations: `SSet.slice.rightFibration_restrictionMap`, `SSet.coslice.leftFibration_restrictionMap`,
  `SSet.slice.rlp_map_of_rightFibration`, `SSet.coslice.leftFibration_π`; assumed: the relative slice and coslice
  maps of an inner fibration along a monomorphism are a right and a left fibration, the map of slices of a right
  fibration over a vertex is a trivial Kan fibration, and the projection of a coslice of an ∞-category is a left
  fibration.
- Finality: `SSet.IsFinal`, `SSet.isFinal_iff`, `SSet.IsTerminalVertex.isFinal_const`,
  `SSet.stdSimplex.isFinal_const_last`, `SSet.stdSimplex.not_isFinal_const_zero`,
  `CategoryTheory.Functor.isFinal_nerveMap_iff`, `CategoryTheory.Functor.final_of_isFinal_nerveMap`,
  `SSet.IsWeaklyContractible`, `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`, `SSet.RightFibration`;
  assumed: `SSet.IsFinal f` is the weak contractibility of every `SSet.comma f y`.
- Kan extensions: `SSet.comma`, `SSet.comma.cone`, `SSet.comma.pointwiseCone`,
  `SSet.comma.isLimit_pointwiseCone_iff_of_not_nonempty`; assumed: `SSet.comma i b = A ×_B B_{b/}` with its
  tautological cone.
- Sections and localization: `SSet.ihomOver`, `SSet.coherentSections`, `SSet.coCartesianSections`,
  `SSet.IsLocalization`, `SSet.exists_isLocalization`, `SSet.mappingSpace`.
- Spaces and ∞-categories: `SSet.spaces`, `SSet.catInfty`.
- Morphism spaces: `SSet.mappingSpace`, `SSet.mappingSpace.map`, `SSet.mappingSpace.comp`,
  `SSet.mappingSpace.obj₀Equiv`, `SSet.IsWeakHomotopyEquivalence`; assumed: for an ∞-category the two-sided morphism
  spaces are Kan complexes, and `SSet.mappingSpace.comp` represents the composition law up to homotopy.
- Carriers of `Suggested.lean`: `SSet.ihomObj₀Equiv` (vertices of `Fun(K, C)` are functors), `SSet.join`,
  `SSet.slice.restrictionMap`, `SSet.coslice.map`, `SSet.coslice.objEquiv`, `SSet.comma.coneMap`, `SSet.comma.π`,
  `SSet.fullEnhancedSubcategory` (the full subcategory on a predicate of the vertices), `SSet.CategoricalFibration`
  (Kerodon's isofibrations: inner fibrations along which isomorphisms lift with prescribed source).

### From TauCetiRoadmap.InfinityCategoryFoundations

Statements consumed, as stated there:
- §1.0.10: The nerve commutes with functor categories, `N(Fun(𝒞, 𝒟)) ≅ Fun(N(𝒞), N(𝒟))`.
- §1.1: Kan fibrations, covering maps and homotopy equivalences.
- §2.1: Homotopy fiber products and homotopy pullback squares.
- §2.2: Homotopy pushout squares, the gluing lemma and Mather's cube theorems.
- §2.2.18: Mather's second cube theorem.
- §2.2.19: Mather's first cube theorem.
- §3.1: Connective morphisms and their lifting characterization.
- §5.1: Inner fibrations and subcategories of ∞-categories.
- §5.2: Inner anodyne maps and exponentiation for inner fibrations.
- §5.3: Left and right fibrations and covering maps.
- §5.4: Left and right anodyne maps, exponentiation and homotopy extension lifting.
- §5.5: Joins and slices of simplicial sets.
- §5.5.1: The join of augmented simplicial sets.
- §5.5.12: The slice and coslice contraction morphisms.
- §5.5.17: Slices of a nerve over an arbitrary diagram are nerves of slice categories.
- §5.6.2: The pushout-join of a right anodyne map with a monomorphism, or of a monomorphism with a left anodyne map, is inner anodyne.
- §5.6.4: The fibration properties of the maps from a slice of an inner fibration to the slice of its base.
- §5.6.6: The precomposition and postcomposition functors between slices.
- §5.6.8: Slices of right and left fibrations along anodyne maps are trivial Kan fibrations.
- §6.1: Finite simplicial sets and exactness of geometric realization.
- §7.1: Isofibrations of ∞-categories and lifting of isomorphisms.
- §7.2: Cores, natural isomorphisms and exponentiation for isofibrations.
- §7.3: Equivalences, categorical equivalences and isofibrations.
- §7.3.3: Categorical equivalences of simplicial sets; every categorical equivalence is a weak homotopy equivalence.
- §7.4: The interval J and categorical anodyne extensions.
- §7.6: The Joyal model structure.
- §7.6.1: The Joyal model structure.
- §7.6.3: The fibrations and weak factorization systems of the Joyal model structure: trivial Kan fibrations are
  categorical equivalences, and every morphism factors as a monomorphism followed by a trivial Kan fibration.
- §7.7: Products, function complexes and opposites.
- §7.7.3: For a monomorphism that is a categorical equivalence and an ∞-category `C`, restriction of functors into `C` is a trivial Kan fibration.
- §8.2: Categorical pullback and pushout squares.
- §8.2.1: The homotopy fiber product of ∞-categories.
- §8.2.2: Categorical pullback squares.
- §8.2.4: A commutative square of ∞-categories is a categorical pullback square if and only if it is a homotopy
  cartesian square of the Joyal model structure.
- §8.2.6: A categorical pullback square of ∞-categories whose base is a Kan complex is a homotopy pullback square.
- §8.2.14: The criterion for squares containing an isofibration.
- §8.2.23: Categorical pushout squares.
- §8.2.24: A commutative square of simplicial sets is a categorical pushout square if and only if, for every
  ∞-category `C`, applying `Fun(−, C)` gives a categorical pullback square.
- §8.2.25: Restriction along a categorical pushout of monomorphisms is an equivalence on ∞-categories of extensions.
- §8.2.31: The criterion for squares containing a monomorphism.
- §8.3.1: Levelwise properties of natural transformations and isofibrant diagrams.
- §8.3.2: The isofibrant diagrams are the fibrant objects of the injective model structure.
- §8.3.3: The characterization of isofibrant diagrams indexed by a well-founded partially ordered set, and of
  isofibrant towers.
- §8.3.4: Mapping into an isofibrant diagram is an isofibration.
- §8.3.6: A levelwise categorical equivalence of isofibrant diagrams has a homotopy inverse.
- §8.3.7: A sequential limit along isofibrations is a categorical pullback.
- §8.3.10: The relative exponential `Fun(C/B, D)`.
- §8.3.11: The universal property of the relative exponential.
- §8.3.12: Exponentiable morphisms of simplicial sets.
- §8.3.13: The characterization of exponentiable morphisms by relative exponentials.
- §9.3.1: Final and initial maps.
- §9.3.2: The characterization of final monomorphisms and of final right fibrations.
- §9.3.3: The closure properties of final maps.
- §9.3.4: The criterion for final maps over a right fibration.
- §9.3.5: The section-space criterion for final maps.
- §9.3.6: The stability properties of final maps.
- §9.5.5: Categorical equivalences are final and initial.
- §9.6: Comparison with the Joyal and Kan–Quillen structures and with cones.
- §10.1: Morphism spaces and relative morphism spaces.
- §10.1.1: The basic isomorphisms of morphism spaces.
- §10.1.5: Morphism spaces are invariant under equivalence.
- §10.1.8: The fibration property of relative diagram spaces.
- §10.1.9: An inner fibration of ∞-categories induces Kan fibrations on morphism spaces.
- §10.1.11: The formula for morphism spaces in a homotopy fiber product.
- §10.2.1: The collapse map `c : X × Δ[1] × Y → X ⋆ Y`.
- §10.2.2: The blunt join `X ⋄ Y` and the comparison map `c_{X,Y} : X ⋄ Y → X ⋆ Y`.
- §10.2.4: The comparison map `c_{X,Y} : X ⋄ Y → X ⋆ Y` is a categorical equivalence for all simplicial sets `X` and `Y`.
- §10.3.1: The oriented fiber product.
- §10.3.2: The projection of an oriented fiber product is an isofibration.
- §10.3.3: The homotopy invariance of oriented fiber products.
- §10.3.6: The slice diagonal and coslice diagonal morphisms.
- §10.3.9: The slice and coslice diagonal morphisms are equivalences.
- §10.3.10: Slices are invariant under equivalence.
- §10.3.11: Slices preserve categorical pullback squares.
- §10.4.1: The remaining formal properties of the pinched morphism spaces.
- §10.4.2: The library's pinch inclusions are the restrictions of the slice and coslice diagonals.
- §10.4.3: The comparison of the fibers of a slice with the fibers of the oriented fiber product.
- §10.4.6: The composition law and prove that it is unital and associative.
- §10.4.7: The `hKan`-enriched homotopy category of an ∞-category.
- §10.4.8: Precomposition and postcomposition maps.
- §10.4.10: The description of morphism spaces of a coslice as homotopy fibers.
- §10.5.2: The comparison map `θ : sHom X Y ⟶ Hom^L_{N^hc(C)}(X, Y)`.
- §10.5.6: The comparison theorem for morphism spaces of the homotopy coherent nerve.
- §10.5.7: The comparison with the homotopy coherent nerve respects composition.
- §10.5.8: The description of the composition law of the differential graded nerve.
- §11.2.1: `n`-truncated objects.
- §11.2.3: The filling criterion for truncated objects.
- §11.2.5: The characterization of truncated Kan complexes as truncated objects of `𝒮`.
- §11.2.7: `n`-truncated morphisms.
- §11.2.8: Truncated morphisms are truncated objects of slices.
- §11.2.10: Right fibrations detect truncated morphisms.
- §11.2.16: Slices of sufficiently truncated right fibrations are trivial.
- §11.3.1: The comparison of final and initial objects with the morphism-space definition.
- §11.3.6: Invariance of initial and final objects under equivalence.
- §11.3.8: The final objects of a simplicial set span an empty or contractible Kan complex.
- §11.3.9: Uniqueness of final objects up to isomorphism.
- §11.3.14: The right anodyne criterion for final objects.
- §11.3.15: A simplicial set with an initial or a terminal vertex is weakly contractible.
- §11.3.16: Subterminal objects.
- §11.3.20: The characterization of ∞-categories equivalent to partially ordered sets.
- §11.3.21: Discrete objects.
- §11.3.25: Monomorphisms of an ∞-category.
- §12.1: Essential surjectivity, fullness and faithfulness.
- §12.3.1: The main theorem.
- §13.3.7: Categorical equivalences are closed under filtered colimits.
- §14.0.3: The exponential cofinality `ecf(λ)` of an infinite cardinal.
- §14.1: `κ`-small simplicial sets and their closure properties.
- §14.2: Essential smallness of simplicial sets and Kan complexes.
- §14.3: Local smallness and the recognition theorem.
- §14.4: Smallness conditions on inner fibrations.

### From TauCetiRoadmap.CartesianFibrations

Statements consumed, as stated there:
- §1.1.1: `q`-cartesian and `q`-cocartesian edges.
- §1.1.2: The horn criterion.
- §1.2.1: The morphism-space criterion.
- §1.2.4: The two-out-of-three property for composites.
- §1.2.5: Invariance under isomorphism of arrows.
- §1.2.12: The morphism-space criterion for locally cartesian edges.
- §1.3.1: Cartesian and cocartesian fibrations.
- §1.3.3: Stability under base change, with cartesian edges.
- §1.3.11: The composition theorem.
- §1.3.13: Stability under slices.
- §1.3.18: Cartesian and cocartesian fibrations over an arbitrary simplicial set lift against categorical anodyne
  extensions.
- §2.1.1: Locally cartesian and locally cocartesian fibrations.
- §2.1.10: The smallness of the total ∞-category.
- §2.2.6: The fiberwise criterion for right fibrations of ∞-categories.
- §3.1: Covariant and contravariant transport.
- §3.2: The relative join and cocartesian fibrations over `Δ[1]` as mapping cylinders.
- §3.2.10: Every functor is a covariant transport functor.
- §3.2.12: The relative join is a model of the mapping cylinder.
- §3.2.15: A cocartesian fibration over `Δ[1]` is the mapping cylinder of its covariant transport functor.
- §4.1: Weak and strict transport representations.
- §4.2.1: The homotopy colimit of a diagram of simplicial sets.
- §4.2.3: The comparison map with the colimit.
- §4.2.4: The pushout description of mapping simplices.
- §4.2.8: The adjunctions of the homotopy colimit.
- §4.2.9: The homotopy colimit is a left Quillen functor.
- §4.2.11: The weighted nerve.
- §4.2.14: The lifting correspondence for weighted nerves and its consequences.
- §4.2.16: The weighted nerve of a diagram of ∞-categories is a cocartesian fibration.
- §4.2.17: The comparison with the Grothendieck construction.
- §4.2.19: The weighted nerve realizes a strict diagram as a transport representation.
- §4.3.1: Horizontal edges and scaffolds.
- §4.3.2: The universal scaffold.
- §4.3.9: Scaffolds are the categorical equivalences.
- §4.3.10: The universal and the taut scaffolds are categorical equivalences.
- §5.4: Mapping spaces, equivalences and enrichment.
- §6.1.1: The base change property of homotopy colimits.
- §6.1.2: Scaffolds are stable under arbitrary base change.
- §6.1.4: Cartesian and cocartesian fibrations of ∞-categories are exponentiable.
- §6.1.8: The formula for the transport representation of a relative exponential.
- §6.2.6: The extension of equivalences.
- §6.3.1: The extension of cocartesian fibrations along categorical equivalences.
- §6.3.2: Every cocartesian fibration is a pullback of a cocartesian fibration of ∞-categories.
- §6.3.4: Cartesian and cocartesian fibrations of simplicial sets are exponentiable.
- §6.3.5: Equivalences of cocartesian fibrations are the categorical equivalences.
- §7.4: Oriented fiber products, path fibrations and cocartesian direct images.
- §7.4.3: The projections of an oriented fiber product are fibrations; `ev₁ : Fun(Δ[1], C) → C` is a cocartesian fibration whose cocartesian morphisms are those with invertible source component.
- §7.4.4: Restriction from a cone is a cocartesian fibration.
- §7.4.5: Covariant transport for the path fibration is composition.
- §7.5.8: The smallness of total spaces.
- §7.5.9: The smallness of ∞-categories of sections.

### From TauCetiRoadmap.Straightening

Statements consumed, as stated there:
- §3.0.1: `X ↦ Xᵒᵖ` is an isomorphism of simplicial categories from `SSet.{u}` (with morphism objects `Fun(X, Y)`) to its conjugate.
- §3.1.1: The simplicial category `QCat` and the ∞-category of ∞-categories `QC = N^hc(QCat)`.
- §3.1.2: The comparison of morphism spaces.
- §3.1.4: `𝒮` as the full subcategory of `QC` on the Kan complexes, and the core functor `QC → 𝒮`.
- §3.1.6: The ∞-categories of ∞-categories and of spaces of bounded size.
- §4.1.1: The ∞-category of elements `∫_C F` of a diagram `F : C → QC`.
- §4.1.5: For `F : C → 𝒮`, `∫_C F` is the pullback of the ∞-category of pointed spaces.
- §4.2.1: Covariant transport representations of a cocartesian fibration.
- §4.2.4: The weighted nerve of a strict diagram and the ∞-category of elements of its homotopy coherent nerve.
- §4.2.6: The core of a transport representation represents the underlying left fibration.
- §4.2.7: `Fun(K, −) ∘ F` is a transport representation of the fibration of `K`-indexed diagrams in the fibers.
- §4.3.8: The relative universality theorem.
- §4.3.11: The universality theorem.
- §4.3.12: The classification of left fibrations by functors to `𝒮`.
- §4.3.13: The covariant transport representation `Tr_{E/C} : C → QC` of an essentially small cocartesian fibration.
- §5.7.1: Corepresentable functors.
- §5.7.5: Corepresentability of the homotopy coherent nerve of a corepresented simplicial functor.
- §5.7.9: The existence and uniqueness of corepresentable functors.
- §5.8.1: Local smallness of `QC_{<κ}` and `𝒮_{<κ}`.
- §5.8.3: Monomorphisms of `QC` are the fully faithful functors.
- §6.1.1: Maps with small fibers.
- §6.2.2: `q_univ` is a cocartesian fibration with small fibers classifying every such fibration by pullback.
- §6.4.4: Bifibrations.
- §6.4.6: The universal morphism classifier and the universal equivalence classifier.
- §6.5.1: The simplicial sets of morphisms of cocartesian fibrations.
- §6.5.2: The transport morphism of a cocartesian fibration over `Δ[1] × A`.
- §6.5.3: The comparison map.
- §6.5.5: The homotopy category of cocartesian fibrations.
- §6.5.6: The Grothendieck construction on homotopy categories.
- §6.7.1: The Grothendieck construction is an equivalence.
- §6.7.2: The computation of morphism spaces.
- §6.7.3: The enriched form.
- §6.7.4: Directed univalence.
- §6.8.1: `𝒬_Kan` and the universal left fibration `p_univ : 𝒬_{Kan,•} → 𝒬_Kan`.
- §6.8.4: The groupoidal forms of §6.6 and §6.7.
- §6.9.3: `Ψ : 𝒬 → QC` and `Φ : QC → 𝒬` are mutually inverse equivalences matching the universal fibrations.
- §6.9.4: The comparison of classifying maps and transport representations.
- §6.9.6: The cartesian duals.
- §7.2.6: The opposition functor `σ : QC → QC`.
- §7.2.7: The opposition functor is given by `C ↦ Cᵒᵖ`.
- §7.2.8: The opposition functor is an involution.
- §7.3.1: The contravariant transport representation of a cartesian fibration.
- §7.3.3: The classification of cartesian fibrations.
- §7.3.5: The classification of right fibrations.

### From TauCetiRoadmap.AdjointFunctorsAndLocalizations

Statements consumed, as stated there:
- §2.1.2: Units, counits and adjoint functors.
- §2.2.1: The comparison with the homotopy 2-category: adjunctions are the adjunctions of `SSet.QCat.bicategory`,
  and a functor has a right adjoint exactly when it is a left adjoint there (`CategoryTheory.Bicategory.IsLeftAdjoint`).
- §2.2.2: The formal consequences.
- §2.2.3: The comparison with homotopy inverses.
- §2.2.4: Functor ∞-categories carry adjunctions to adjunctions.
- §3.1.1: A unit induces homotopy equivalences of morphism spaces.
- §4.1.2: Reflections and reflective subcategories.
- §4.1.4: Reflections lift to slices.
- §4.2.4: The reflective subcategories are those with a left adjoint inclusion.
- §4.4.1: `𝒮` is reflective and coreflective in `QC`.
- §5.1.2: Transport along a cocartesian fibration over `Δ[1]` has a right adjoint exactly when the fibration is cartesian, the right adjoint being contravariant transport.
- §5.2.1: Locally cartesian edges of a cocartesian fibration are cartesian.
- §6.1.1: The local existence criterion.
- §6.1.2: The morphism-space characterization of units.
- §6.1.3: The existence criteria through initial objects and corepresentability.
- §6.1.4: Adjoints pass to slices.
- §8.1.2: The agreement with Kerodon's definition and its characterizations.
- §8.1.3: The formal properties of localizations.
- §8.1.4: A functor of ∞-categories is a localization at all edges exactly when its target is a Kan complex and it
  is a weak homotopy equivalence.
- §8.1.5: Transitivity and saturation.
- §8.2.7: Localizations of small ∞-categories are small.
- §9.1.2: Reflective localization functors.
- §9.2.1: Local objects.
- §11.1.3: Base change of localizations along cocartesian fibrations.
- §11.1.4: The fiberwise localization theorem.
- §12.1.1: Universally localizing morphisms.
- §13.2.4: Every simplicial set is a universal localization of the nerve of a poset.

### From TauCetiRoadmap.ModelCategoryTheory

Part ModelCategories, as stated there:
- §3.1.1: Homotopy colimit cocones and homotopy limit cones in a category with weak equivalences.
- §3.1.4: The criterion for homotopy colimit cocones through a cofibrant replacement in a model structure on diagrams
  with levelwise weak equivalences.
- §6.1.2: The projective and injective model structures on diagrams in an accessible model category.
- §6.1.4: Projective cofibrations are levelwise cofibrations, injective fibrations are levelwise fibrations, and the
  identity is a Quillen equivalence between the two structures.

Part KanQuillen, as stated there:
- §1.2.1: The Kan–Quillen model structure on simplicial sets.
- §1.2.2: The Kan–Quillen model structure is combinatorial.
- §2.3.1: The Kan–Quillen model structure is right proper.
- §2.3.3: A Kan fibration is a weak homotopy equivalence exactly when its fibers over all vertices are contractible.

## References

- J. Lurie, *Kerodon: an online resource for homotopy-coherent mathematics*, https://kerodon.net, PDF of 25 June
  2026; chapter 7, Rem. 3.4.0.11 and Prop. 8.6.8.13, Prop. 8.6.8.16, cited by number and stable tag.
- J. Lurie, *Higher Topos Theory*, Annals of Mathematics Studies 170, Princeton University Press, 2009 (author's revised
  version of 9 April 2017), cited by number and printed page.
- D.-C. Cisinski and H. K. Nguyen, *The universal coCartesian fibration*, arXiv:2210.08945, cited by its numbering
  (Prop. 7.2, Cor. 7.3, Cor. 7.4, Rem. 7.5, §8.15, Thm 8.16, Rem. 8.14).
- D.-C. Cisinski, *Higher Categories and Homotopical Algebra*, Cambridge Studies in Advanced Mathematics 180, Cambridge
  University Press, 2019 (author's version), consulted for the route of Cisinski and Nguyen's §8, which this roadmap
  does not follow.
