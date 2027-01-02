# Roadmap: ind-objects and pro-objects

**Summary.** The end goal this roadmap serves is the Birch–Swinnerton-Dyer formula for abelian
varieties over number fields (the order of vanishing of the L-function at `s = 1` equals the rank
of the group of rational points, and the leading coefficient is the predicted one), which
LeadingTermsOfLFunctionsOfAbelianVarieties states given named inputs. It is reached through the
roadmaps of that family that work with ind- and pro-objects of abelian categories, among them
ArithmeticPacketsAndBandTestsPartII, CellCochainsAndColouredContractionsPartIII,
CompactResiduesAndPortConstancy and ResidueRecurrenceAndMarkedQuotientsPartIV, and through the two
sequels IndAndProObjectsPartII and IndAndProObjectsPartIII, which build on this Part.

This roadmap is the general library of ind-objects and pro-objects of a category `C` whose
morphisms lie in one universe `Type v` and whose objects lie in any universe. The ind-category
`Ind C` is Mathlib's category of presheaves that are small filtered colimits of representables;
the pro-category `Pro C` is the opposite of `Ind Cᵒᵖ`. Index categories are small (objects and
morphisms in `Type v`) or, where a statement says so, essentially small. Apart from the comparison
with Mathlib's structures on the ind-category of a small category, no smallness of `C` is assumed.

The headline theorems are these.

- If `A` is an abelian category with morphisms in `Type v`, then `Ind A` and `Pro A` are abelian,
  and so is every category obtained from `A` by finitely many applications of Ind and Pro, such as
  `Pro(Ind(Pro A))`.
- For such `A`, colimits in `Ind A` over filtered, essentially small index categories are exact,
  and limits in `Pro A` over cofiltered, essentially small index categories are exact; in
  particular a cofiltered limit of short exact sequences in `Pro A` is short exact, although the
  corresponding limit in `A` itself need not be.
- For every such `C` there is an equivalence between `Ind C` and the opposite of `Pro Cᵒᵖ` which
  sends each representable ind-object to the opposite of the corresponding constant pro-object,
  and each formal colimit of a filtered diagram to the opposite of the formal limit of the
  opposite diagram.
- The embeddings `C → Ind C` and `C → Pro C` are fully faithful, preserve every finite limit and
  finite colimit that exists, and preserve and reflect monomorphisms and epimorphisms; when `C` is
  abelian they are exact and additive, and so is every composite of such embeddings along a finite
  word in Ind and Pro.

Mathlib supplies the ind-category, its limits and colimits, and its abelian structure for a small
abelian `C`; Tau Ceti supplies the pro-category, its constant embedding and formal limits, and the
functors induced by equivalences, which AdicSpacesPartII planned. The two sequels treat the Hom
formulas, prolongation of functors and realization on top of this Part.

The layers below follow the dependencies: carriers and their limits (Layer 1), transport along
equivalences (Layer 2), the duality between Ind and Pro (Layer 3), the abelian structure (Layer 4),
exactness of filtered colimits in Ind and cofiltered limits in Pro (Layer 5), and the two embeddings
and their composites (Layer 6).

## Conventions

- **Sizes.** `C`, `D`, `A` are categories with objects in any universe and morphisms in `Type v`
  (Mathlib `Category.{v}`). An index category is *small* when its objects and morphisms lie in
  `Type v` (`SmallCategory`), and *essentially small* when it is equivalent to a small one
  (Mathlib `CategoryTheory.EssentiallySmall.{v}`). `Ind C` and `Pro C` again have morphisms in
  `Type v`, so Ind and Pro can be iterated without changing `v`. A category is *essentially
  v-small* when it is equivalent to a small category.
- **Carriers.** `Ind C` is Mathlib's `CategoryTheory.Ind C`; `Pro C` is Tau Ceti's
  `TauCeti.Pro C`, which is by definition the opposite of `Ind Cᵒᵖ`, so every instance of an
  opposite category applies to it.
- **Embeddings and formal (co)limits.** `y : C → Ind C` is the ind-embedding
  `CategoryTheory.Ind.yoneda`, and `c : C → Pro C` the constant embedding `TauCeti.Pro.const`. For
  `F : I → C` with `I` small filtered, `“colim” F` is the formal colimit `(Ind.lim I).obj F`, the
  colimit of `y ∘ F` in `Ind C`, with coprojections `ι_i : y(F_i) → “colim” F`. For `Y : I → C`
  with `I` small cofiltered, `“lim” Y` is the formal limit `TauCeti.Pro.mk Y`, with stage
  projections `π_i : “lim” Y → c(Y_i)` (`TauCeti.Pro.π`).
- **Composition.** `g ∘ f` is `f` followed by `g` (Lean `f ≫ g`).
- **Stage representatives.** A morphism `g : Y_i → Z_j` represents `f : “lim” Y → “lim” Z` at
  `(i, j)` when `π_j ∘ f = c(g) ∘ π_i`; a morphism `g : F_i → G_j` represents
  `f : “colim” F → “colim” G` at `(i, j)` when `f ∘ ι_i = ι_j ∘ y(g)`.
- **Iterates.** `IP(C) = Ind(Pro C)` and `PIP(C) = Pro(Ind(Pro C))`.
- **Prolongations.** `Ind Φ` and `Pro Φ` denote the prolongations of a functor `Φ`, which
  IndAndProObjectsPartII §5 treats; this Part does not use them.
- **Exactness.** An *exact functor* preserves finite limits and finite colimits. Short exact
  sequences are written `0 → X → Y → Z → 0` and are Mathlib's `ShortComplex.ShortExact`. Exact
  colimits and limits of a shape are Mathlib's `HasExactColimitsOfShape` and
  `HasExactLimitsOfShape`; AB5 and AB5* are the forms `AB5` and `AB5Star` of Mathlib.
- **Duality.** A proof "by duality from S" is the translation fixed in §3.3.
- **Routes and formal proofs.** A route called an outline names the steps of the standard proof in
  order, with what each step takes; a route not so called is complete from what is stated, earlier
  sections and the cited declarations. "Proved in OAI26lib" at a statement means that the formal
  development OAI26lib proves it, at the stated generality or a more general one, at the named file
  and declaration; "OAI26lib proves the case …" names a special case proved there, and the rest of
  the statement is deduced in the route.
- **Numbering.** The section numbers are fixed so that the sequels can cite them. A citation of
  this roadmap in the lettered form §`N(x)` denotes §`N.m`, where `m` is the position of the letter
  `x` in the alphabet, and §`N` without a letter denotes Layer `N`: so §1(d) is §1.4, §2(c) is
  §2.3, §3(b) is §3.2, §4(b) is §4.2, §5(c) is §5.3 and §6(h) is §6.8. §3.4 has no lettered form.
- **Instances on `Ind A`.** Mathlib registers a preadditive and an abelian structure on `Ind C`
  for a small `C` as global instances. The general structures of §4.2 and §4.3 are named
  definitions, installed as local instances where they are used and never registered globally, so
  that no second instance competes with Mathlib's on a small `C`; §4.2 proves that on a small `C`
  the two preadditive structures are equal, so every statement Mathlib proves for the small case
  transfers to the general structure.
- **Direction witness.** `c(f) = op(y(fᵒᵖ))` for `f : X → Y` in `C`, a morphism `c(X) → c(Y)`
  (Tau Ceti `TauCeti.Pro.const_map`). For the category `[1]` with objects `0`, `1` and one
  non-identity arrow `0 → 1`, `Hom(c(0), c(1))` has one element and `Hom(c(1), c(0))` none, as in
  `[1]`; a contravariant reading of `c` would swap the two counts.

## Layer 1: Ind-objects, pro-objects and their limits

This layer fixes the two carriers and records which limits and colimits they have. Its first three
sections are the library's definitions, which the rest of the roadmap uses as stated; §1.4 adds
the limits and colimits of `Pro C` and the essentially small shapes.

### 1.1 Ind-objects

The ind-category of `C` is Mathlib's `CategoryTheory.Ind C`, with morphisms in `Type v`. It is
equivalent, through `CategoryTheory.Ind.equivalence`, to the full subcategory of presheaves
`Cᵒᵖ → Type v` that are ind-objects, and `CategoryTheory.Ind.inclusion` is the fully faithful
inclusion into presheaves. A presheaf is an ind-object (`CategoryTheory.Limits.IsIndObject`) when
it is the colimit of a diagram of representable presheaves indexed by a small filtered category; a
choice of such a diagram and colimit is an ind-presentation
(`CategoryTheory.Limits.IndObjectPresentation`). By `CategoryTheory.Limits.isIndObject_iff`
(KS06, Theorem 6.1.5), a presheaf is an ind-object exactly when its category of representables over
it is filtered and finally small. This is the ind-category of Stacks, Tag 05PW, whose Hom sets are
`lim_i colim_j Hom_C(F(i), G(j))`.

*Needs:* Mathlib `CategoryTheory.Ind`, `CategoryTheory.Ind.equivalence`,
`CategoryTheory.Ind.inclusion`, `CategoryTheory.Limits.IsIndObject`,
`CategoryTheory.Limits.IndObjectPresentation`, `CategoryTheory.Limits.isIndObject_iff`.

### 1.2 The ind-embedding and formal colimits

The ind-embedding `y` is `CategoryTheory.Ind.yoneda`. For a small filtered `I`, the functor
`CategoryTheory.Ind.lim I : (I → C) → Ind C` sends `F` to the formal colimit `“colim” F`, the
colimit of `y ∘ F` in `Ind C`, functorially in `F`. Every ind-object `X` is isomorphic to the
formal colimit of its chosen presentation: `CategoryTheory.Ind.presentation X` is the presentation
and `CategoryTheory.Ind.colimitPresentationCompYoneda X` the isomorphism (also proved in OAI26lib,
Extension.lean, presentationCocone and presentationIsColimit).

*Needs:* §1.1; Mathlib `CategoryTheory.Ind.yoneda`, `CategoryTheory.Ind.lim`,
`CategoryTheory.Ind.presentation`, `CategoryTheory.Ind.colimitPresentationCompYoneda`.

### 1.3 Pro-objects

The pro-category is Tau Ceti's `TauCeti.Pro C`, the opposite of `Ind Cᵒᵖ`; it is the pro-category
of Stacks, Tag 05PX, with Hom sets `lim_j colim_i Hom_C(Y(i), Z(j))`. The constant embedding `c` is
`TauCeti.Pro.const`. For `Y : I → C` with `I` small cofiltered, `TauCeti.Pro.lim` and
`TauCeti.Pro.mk` give the formal limit `“lim” Y`, and `TauCeti.Pro.π` its stage projections. The
cone of stage projections is a limit of `c ∘ Y` in `Pro C` (`TauCeti.Pro.mkConeIsLimit`), with
universal map `TauCeti.Pro.lift` and uniqueness `TauCeti.Pro.hom_ext`. Every pro-object is
isomorphic to `“lim” Y` for some small cofiltered `Y` (`TauCeti.Pro.exists_nonempty_iso_mk`; also
proved in OAI26lib, Presentation.lean, presentationCone and presentationIsLimit). For a
small cofiltered `I`, which is nonempty, the formal limit of the constant diagram on `X` is
isomorphic to `c(X)` (`TauCeti.Pro.mkConstIso`); for the index with one object and only its
identity this identifies the formal limit of a single object with its constant pro-object.

*Needs:* §1.1, §1.2; Tau Ceti `TauCeti.Pro`, `TauCeti.Pro.const`, `TauCeti.Pro.lim`,
`TauCeti.Pro.mk`, `TauCeti.Pro.π`, `TauCeti.Pro.mkConeIsLimit`, `TauCeti.Pro.lift`,
`TauCeti.Pro.hom_ext`, `TauCeti.Pro.exists_nonempty_iso_mk`, `TauCeti.Pro.mkConstIso`.

### 1.4 Limits and colimits in `Ind C` and `Pro C`

The ind-category has, by the anonymous instances of
`Mathlib/CategoryTheory/Limits/Indization/Category.lean` (KS06, Theorem 6.1.8 and Propositions
6.1.16 to 6.1.18), for every `C`: colimits of every small filtered shape; products indexed by a
type in `Type v`, equalizers, finite limits or small limits whenever `C` has them; coproducts of a
given finite shape indexed in `Type v`, or coequalizers, whenever `C` has them; coproducts indexed
in `Type v` when `C` has finite coproducts; and all small colimits when `C` has finite colimits.

Prove the corresponding statements for `Pro C`, for every `C` with morphisms in `Type v`:

- `Pro C` has limits of every small cofiltered shape;
- `Pro C` has coproducts indexed by a type in `Type v`, coequalizers, finite colimits or small
  colimits whenever `C` has the colimits of the same kind;
- `Pro C` has products of a given finite shape indexed in `Type v`, or equalizers, whenever `C`
  has them; products indexed in `Type v` when `C` has finite products; and all small limits when
  `C` has finite limits (for finite limits, Isa02, Proposition 3.2).

Prove also the statements for essentially small shapes: for every `C`, `Ind C` has colimits of
every filtered essentially small shape and `Pro C` has limits of every cofiltered essentially small
shape; if `C` has finite colimits, `Ind C` has colimits of every essentially small shape; if `C`
has finite limits, `Pro C` has limits of every essentially small shape (proved in OAI26lib,
Presentation.lean, hasFilteredColimitsOfShape_small, hasCofilteredLimitsOfShape_small and the
instances for essentially small shapes).

The route for `Pro C`: `Pro C` is the opposite of `Ind Cᵒᵖ`, the opposite of a colimit cocone of a
diagram `G` is a limit cone of `Gᵒᵖ` and conversely, and the opposite of a small filtered category is
small cofiltered. So each statement is an instance for `Ind Cᵒᵖ` read through
`CategoryTheory.Limits.hasLimitsOfShape_op_of_hasColimitsOfShape` and its dual: small cofiltered
limits in `Pro C` are small filtered colimits in `Ind Cᵒᵖ`; finite or small colimits in `Pro C` are
finite or small limits in `Ind Cᵒᵖ`, which exist when `Cᵒᵖ` has finite or small limits, that is when
`C` has finite or small colimits; small limits in `Pro C` are small colimits in `Ind Cᵒᵖ`, which
exist when `Cᵒᵖ` has finite colimits, that is when `C` has finite limits. Products and equalizers of
`Ind Cᵒᵖ` give coproducts and coequalizers of `Pro C`, and finite coproducts, small coproducts and
coequalizers of `Ind Cᵒᵖ` give finite products, small products and equalizers of `Pro C`. For
essentially small shapes, `CategoryTheory.Limits.hasColimitsOfShape_of_essentiallySmall` and
`CategoryTheory.Limits.hasLimitsOfShape_of_essentiallySmall` pass from all small colimits and limits
to essentially small shapes. For a filtered essentially small `J`, its small model
(`CategoryTheory.equivSmallModel`) is small filtered (`CategoryTheory.IsFiltered.of_equivalence`),
`Ind C` has colimits of that shape, and `CategoryTheory.Limits.hasColimitsOfShape_of_equivalence`
transports them to `J`; the cofiltered case for `Pro C` uses `CategoryTheory.IsCofiltered.of_equivalence`
and `CategoryTheory.Limits.hasLimitsOfShape_of_equivalence`.

*Needs:* §1.1, §1.3; Mathlib the anonymous instances of
`Mathlib/CategoryTheory/Limits/Indization/Category.lean` at lines 137, 152, 162, 171, 177, 248,
267, 283 and 292, `CategoryTheory.Limits.hasLimitsOfShape_op_of_hasColimitsOfShape`,
`CategoryTheory.Limits.hasLimitsOfShape_of_hasColimitsOfShape_op`,
`CategoryTheory.Limits.hasColimitsOfShape_of_essentiallySmall`,
`CategoryTheory.Limits.hasLimitsOfShape_of_essentiallySmall`, `CategoryTheory.EssentiallySmall`,
`CategoryTheory.equivSmallModel`, `CategoryTheory.IsFiltered.of_equivalence`,
`CategoryTheory.IsCofiltered.of_equivalence`,
`CategoryTheory.Limits.hasColimitsOfShape_of_equivalence`,
`CategoryTheory.Limits.hasLimitsOfShape_of_equivalence`; Tau Ceti `TauCeti.Pro`.

**Checks.**

- If `C` is empty, so are `Ind C` and `Pro C` (§2.3), and the statements on filtered and
  cofiltered shapes hold with no diagram to test; the statements with a hypothesis on `C` are not
  triggered, since an empty category has neither an initial nor a terminal object.
- The order `ℕ`, whose objects and morphisms lie in `Type 0`, is a category in `Type v` only for
  `v = 0`, but it is essentially small for every `v`; so `Ind C` has colimits of shape `ℕ` and
  `Pro C` limits of shape `ℕᵒᵖ` for every `C` and every `v`. A statement that required the shape
  itself to lie in `Type v` would miss this case.
- The hypothesis of finite limits cannot be dropped from the statement on small limits of `Pro C`.
  For `C` the discrete category on two objects, which has no terminal object, a cofiltered diagram
  in `C` is connected and so takes one value with identity transition maps; its formal limit is
  the constant pro-object on that value (§1.3), so `c` is an equivalence from `C` onto `Pro C`, and
  `Pro C` has no terminal object, that is, no limit of the empty diagram.

### Examples

- For `C` the finite sets, the formal limit of the tower `⋯ → {0,1}² → {0,1}` of coordinate
  projections is a limit of the constant pro-objects `c({0,1}ⁿ)` in `Pro C`, while `C` has no limit
  of this tower.
- For `C` the finitely generated abelian groups and `p` a prime, the tower `⋯ → ℤ/p² → ℤ/p` has the
  formal limit `“lim” ℤ/pⁿ` in `Pro C`, a limit of the `c(ℤ/pⁿ)`.

### Dependencies

§1.1 and §1.2 use only Mathlib; §1.3 uses Tau Ceti and §§1.1–1.2; §1.4 uses §1.1, §1.3, Mathlib and
Tau Ceti.

## Layer 2: Transport along equivalences of categories

An equivalence of categories induces functors on ind- and pro-objects, which Tau Ceti constructs
also when the target has morphisms in a larger universe (§§2.1–2.2). This layer proves that they
are equivalences when both sides have morphisms in `Type v` (§2.3) and draws the consequence for
essentially small categories (§2.4).

### 2.1 Ind-objects along an equivalence

Let `e : C ≌ C′` be an equivalence, the morphisms of `C` in `Type v` and those of `C′` in
`Type (max v w)`. The induced functor `e_Ind : Ind C → Ind C′` is Tau Ceti's
`CategoryTheory.Equivalence.mapInd`. It is fully faithful
(`CategoryTheory.Equivalence.fullyFaithfulMapInd`), satisfies `e_Ind ∘ y ≅ y ∘ e` naturally
(`CategoryTheory.Equivalence.yonedaCompMapIndIso`), and preserves colimits of every small filtered
shape in `Type v` (the anonymous instance of
`TauCeti/CategoryTheory/Limits/Indization/Equivalence.lean`, line 143).

*Needs:* §1.2; Tau Ceti `CategoryTheory.Equivalence.mapInd`,
`CategoryTheory.Equivalence.fullyFaithfulMapInd`, `CategoryTheory.Equivalence.yonedaCompMapIndIso`,
the anonymous instance of `TauCeti/CategoryTheory/Limits/Indization/Equivalence.lean` at line 143.

### 2.2 Pro-objects along an equivalence and the change of index universe

With `e` as in §2.1, the functor `e_Pro : Pro C → Pro C′` is Tau Ceti's
`CategoryTheory.Equivalence.mapPro`, the opposite of the functor of §2.1 for `eᵒᵖ`. It is fully
faithful (`CategoryTheory.Equivalence.fullyFaithfulMapPro`), satisfies `e_Pro ∘ c ≅ c ∘ e`
(`CategoryTheory.Equivalence.constCompMapProIso`), and sends `“lim” Y` to the formal limit of
`e ∘ Y` reindexed along the copy of the index in `Type (max v w)`, naturally in `Y`
(`CategoryTheory.Equivalence.limCompMapProIso`) and compatibly with the stage projections
(`CategoryTheory.Equivalence.limCompMapProIso_hom_app_π`); it preserves limits of every small
cofiltered shape in `Type v` (the anonymous instance of `TauCeti/CategoryTheory/Pro/Equivalence.lean`,
line 79). For `C` with morphisms in `Type v`, the pro-objects of `C` indexed by small categories in
`Type (max v w)` are the pro-objects of the category with the objects of `C` and morphisms lifted to
`Type (max v w)`, and they embed fully faithfully among those indexed in `Type (max v w w′)`,
compatibly with constants and formal limits (`TauCeti.Pro.uliftIndex`,
`TauCeti.Pro.uliftIndex.fullyFaithful`, `TauCeti.Pro.constCompUliftIndexIso`,
`TauCeti.Pro.limCompUliftIndexIso`).

*Needs:* §1.3, §2.1; Tau Ceti `CategoryTheory.Equivalence.mapPro`,
`CategoryTheory.Equivalence.fullyFaithfulMapPro`, `CategoryTheory.Equivalence.constCompMapProIso`,
`CategoryTheory.Equivalence.limCompMapProIso`,
`CategoryTheory.Equivalence.limCompMapProIso_hom_app_π`, the anonymous instance of
`TauCeti/CategoryTheory/Pro/Equivalence.lean` at line 79, `TauCeti.Pro.uliftIndex`,
`TauCeti.Pro.uliftIndex.fullyFaithful`, `TauCeti.Pro.constCompUliftIndexIso`,
`TauCeti.Pro.limCompUliftIndexIso`.

### 2.3 Equivalences of categories induce equivalences

Let `e : C ≌ C′` be an equivalence such that the morphisms of `C` and of `C′` both lie in
`Type v`, and take `w = v` in §2.1 and §2.2. Prove that `e_Ind : Ind C → Ind C′` and
`e_Pro : Pro C → Pro C′` are equivalences of categories. Prove also that if `C` is empty then
`Ind C` and `Pro C` are empty, since an ind-object is presented over a nonempty index.

The route (an outline) for `e_Ind`: let `X` be an object of `Ind C′`, isomorphic to the formal colimit of its
chosen presentation `F : I → C′` with `I` small filtered (§1.2). Since `F ≅ e ∘ e⁻¹ ∘ F`, the
diagram `y ∘ F` is isomorphic to `e_Ind ∘ y ∘ e⁻¹ ∘ F` (§2.1). The colimit of `y ∘ e⁻¹ ∘ F`
exists in `Ind C` (§1.4), and `e_Ind` preserves colimits of shape `I` (§2.1), so `e_Ind` of that
colimit is isomorphic to `X`; thus `e_Ind` is essentially surjective. It is fully faithful (§2.1),
hence an equivalence (`CategoryTheory.Functor.IsEquivalence`, `CategoryTheory.Functor.asEquivalence`).
The functor `e_Pro` is the opposite of the functor of §2.1 for `eᵒᵖ : Cᵒᵖ ≌ C′ᵒᵖ`, whose two sides
again have morphisms in `Type v`; that functor is an equivalence by the first part, so its opposite
is one. For the empty case, a presentation of an ind-object is a functor from a nonempty filtered
category to `C`.

*Needs:* §1.2, §1.4, §2.1, §2.2; Mathlib `CategoryTheory.Functor.IsEquivalence`,
`CategoryTheory.Functor.asEquivalence`.

**Checks.**

- The hypothesis that both sides have morphisms in `Type v` is needed. For `C` the finite sets with
  morphisms in `Type 0` and `C′` the same objects with morphisms lifted to `Type 1`, the induced
  functor corresponds, under the identification of ind-objects of finite sets with sets (every set
  is the filtered union of its finite subsets), to the inclusion of sets of `Type 0` among sets of
  `Type 1`, which misses the sets of `Type 1` too large for `Type 0`.
- For `C` empty, `C′` is empty too, and `e_Ind` and `e_Pro` are the empty functor between empty
  categories, an equivalence.

### 2.4 Essentially small categories

Let `C` be essentially v-small, with an equivalence `e : C ≌ C₀` onto a small category `C₀`. Prove
that §2.3 gives equivalences `Ind C ≌ Ind C₀` and `Pro C ≌ Pro C₀`, compatible with the
ind-embeddings and with the constant embeddings (the isomorphisms `e_Ind ∘ y ≅ y ∘ e` and
`e_Pro ∘ c ≅ c ∘ e` of §2.1 and §2.2). A property of Ind or Pro that is invariant under
equivalences compatible with the embeddings therefore holds for `C` as soon as it holds for `C₀`.
The route (an outline) applies §2.3 to `e`; the compatibilities are those of §2.1 and §2.2.

*Needs:* §2.1, §2.2, §2.3; Mathlib `CategoryTheory.EssentiallySmall`,
`CategoryTheory.equivSmallModel`.

### Examples

- The finitely generated abelian groups form a category with objects in `Type 1` and morphisms in
  `Type 0`, essentially small since it has countably many isomorphism classes. §2.4 identifies its
  ind-category with the ind-category of a small model, to which Mathlib's abelian structure
  applies.
- For the identity-on-objects equivalence between a category and the same objects with morphisms
  lifted to a larger universe, §2.3 does not apply and `e_Ind` is only fully faithful (§2.1).

### Dependencies

§2.1 and §2.2 are Tau Ceti's; §2.3 uses §1.2, §1.4, §2.1 and §2.2; §2.4 uses §§2.1–2.3.

## Layer 3: Duality between Ind and Pro

`Pro C` is defined as the opposite of `Ind Cᵒᵖ`, so every statement about ind-objects has a dual
about pro-objects. This layer records the definitional identifications (§3.1), proves the
equivalence in the other direction (§3.2), fixes the translation that later routes call "by duality"
(§3.3), and proves the two facts about exactness and short exact sequences in opposite categories
that the translation uses (§3.4).

### 3.1 Constant and presented pro-objects as opposites

Tau Ceti takes the duality between pro-objects of `C` and ind-objects of `Cᵒᵖ` (Isa02, §1) as the
definition of `Pro C`, so the following identifications hold by definition, for `C` with morphisms
in `Type v`: `c(X)` is the opposite of the ind-embedding of `X` viewed as an object of `Cᵒᵖ`
(`TauCeti.Pro.const_obj`); `c(f)` is the opposite of `y(fᵒᵖ)`
(`TauCeti.Pro.const_map`); for `Y : I → C` with `I` small cofiltered, `“lim” Y` is the opposite of
the formal colimit in `Ind Cᵒᵖ` of `Yᵒᵖ : Iᵒᵖ → Cᵒᵖ` (`TauCeti.Pro.mk_def`); and `π_i` is the
opposite of the coprojection of that formal colimit at `i` (`TauCeti.Pro.π_def`).

*Needs:* §1.2, §1.3; Tau Ceti `TauCeti.Pro.const_obj`, `TauCeti.Pro.const_map`,
`TauCeti.Pro.mk_def`, `TauCeti.Pro.π_def`.

### 3.2 The duality equivalence

For every `C` with morphisms in `Type v`, construct an equivalence, which we call the duality
equivalence, from `Ind C` to the opposite of `Pro Cᵒᵖ` (Isa02, §1), and prove:

- it carries `y` to the opposite of the constant embedding of `Cᵒᵖ`: the composite of `y` with the
  duality equivalence is naturally isomorphic to the functor `C → (Pro Cᵒᵖ)ᵒᵖ` sending `X` to the
  opposite of the constant pro-object on `X` viewed in `Cᵒᵖ`;
- for `F : I → C` with `I` small filtered, it carries `“colim” F` to the opposite of `“lim” Fᵒᵖ`,
  the formal limit of `Fᵒᵖ : Iᵒᵖ → Cᵒᵖ` over the small cofiltered `Iᵒᵖ`, naturally in `F`;
- under these identifications it carries each coprojection `ι_i : y(F_i) → “colim” F` to the
  opposite of the stage projection of `“lim” Fᵒᵖ` at `i`, regarded as an object of `Iᵒᵖ`, whose
  target is the constant pro-object on `F_i` viewed in `Cᵒᵖ`.

When `C` is empty both sides are empty, since a filtered index is nonempty.

The route (an outline): by definition `Pro Cᵒᵖ` is the opposite of `Ind(Cᵒᵖᵒᵖ)`, so the opposite of `Pro Cᵒᵖ` is
the double opposite of `Ind(Cᵒᵖᵒᵖ)`, which `CategoryTheory.opOpEquivalence` identifies with
`Ind(Cᵒᵖᵒᵖ)`. The inverse of `CategoryTheory.opOpEquivalence` for `C` is an equivalence
`C ≌ Cᵒᵖᵒᵖ` with morphisms in `Type v` on both sides, so by §2.3 its induced functor is an equivalence
`Ind C ≌ Ind(Cᵒᵖᵒᵖ)`; composing the two gives the duality equivalence. By §2.1 the induced functor
sends `y(X)` to the ind-embedding of the double opposite of `X`, which by §3.1 is the opposite of
`c` applied to the object `X` of `Cᵒᵖ`, naturally in `X`. The formal colimit `“colim” F` is the
colimit of `y ∘ F`; the induced functor preserves small filtered colimits (§2.1), so it sends
`“colim” F` to the colimit of the ind-embeddings of the values of the double opposite of `F`;
reindexing along `I ≌ Iᵒᵖᵒᵖ` does not change this colimit, and by §3.1 the result is the opposite
of `“lim” Fᵒᵖ` with matching coprojections and stage projections. Each step is natural in `F`.

*Needs:* §1.2, §1.3, §2.1, §2.3, §3.1; Mathlib `CategoryTheory.opOpEquivalence`.

**Checks.**

- Variance. For `C = [1]` (objects `0`, `1`, one arrow `0 → 1`), `Hom(y(0), y(1))` has one element
  and `Hom(y(1), y(0))` none. On the other side, the morphisms from the opposite of `c(0)` to the
  opposite of `c(1)` are the morphisms `c(1) → c(0)` of `Pro Cᵒᵖ`, that is the morphisms `1 → 0` of
  `Cᵒᵖ`, one element; and in the other direction none. A version that sent `y(X)` to `c(X)` in
  `Pro Cᵒᵖ` itself, without the outer opposite, would need the one-element set `Hom(y(0), y(1))` to
  correspond to `Hom_{Pro Cᵒᵖ}(c(0), c(1)) = Hom_C(1, 0)`, which is empty.
- For `I` the category with one object and only its identity, `“colim” F = y(F_*)` and
  `“lim” Fᵒᵖ = c(F_*)` in `Pro Cᵒᵖ` (§1.3), and the third property reduces to the first.

### 3.3 The translation "by duality"

A route "by duality from S" applies S to the opposite category (`Cᵒᵖ`, `Aᵒᵖ` or `Dᵒᵖ`) and
translates the conclusion along §3.1 when it concerns pro-objects, and along §3.2 when it concerns
ind-objects. The translation exchanges filtered with cofiltered index categories, colimits with
limits, hypotheses of finite limits with hypotheses of finite colimits, monomorphisms with
epimorphisms, and initial with final functors, and it reverses arrows; isomorphisms are self-dual.
A short exact sequence `0 → X → Y → Z → 0` in an abelian `A` is the short exact sequence
`0 → Z → Y → X → 0` of `Aᵒᵖ`, read backwards (§3.4). This section defines a convention and proves
nothing.

*Needs:* §3.1, §3.2, §3.4.

### 3.4 Exactness and short exact sequences in the opposite category

Let `J` and `D` be categories. Prove that if `D` has colimits of shape `J`, then colimits of shape
`J` are exact in `D` if and only if limits of shape `Jᵒᵖ` are exact in `Dᵒᵖ`; dually, if `D` has
limits of shape `J`, then limits of shape `J` are exact in `D` if and only if colimits of shape
`Jᵒᵖ` are exact in `Dᵒᵖ`. The limits and colimits of `Dᵒᵖ` here are those of
`CategoryTheory.Limits.hasLimitsOfShape_op_of_hasColimitsOfShape` and its dual. For an abelian `A`,
a short complex is short exact in `A` exactly when its opposite is short exact in `Aᵒᵖ`
(`CategoryTheory.ShortComplex.shortExact_iff_op`).

The route: the category of functors `Jᵒᵖ → Dᵒᵖ` is equivalent to the opposite of the category of
functors `J → D` (`CategoryTheory.Functor.opUnopEquiv`), and under this equivalence the limit
functor of shape `Jᵒᵖ` on `Dᵒᵖ` is isomorphic to the opposite of the colimit functor of shape `J` on
`D` (`CategoryTheory.Limits.limitOpIsoOpColimit`, naturally in the diagram). A functor preserves
finite limits exactly when its opposite preserves finite colimits
(`CategoryTheory.Limits.preservesFiniteColimits_op`, `CategoryTheory.Limits.preservesFiniteLimits_op`),
and an equivalence preserves both.

*Needs:* Mathlib `CategoryTheory.HasExactColimitsOfShape`, `CategoryTheory.HasExactLimitsOfShape`,
`CategoryTheory.Limits.hasLimitsOfShape_op_of_hasColimitsOfShape`,
`CategoryTheory.Functor.opUnopEquiv`, `CategoryTheory.Limits.limitOpIsoOpColimit`,
`CategoryTheory.Limits.preservesFiniteColimits_op`,
`CategoryTheory.Limits.preservesFiniteLimits_op`,
`CategoryTheory.ShortComplex.shortExact_iff_op`.

**Checks.**

- For `J` empty, colimits of shape `J` are exact in `D` exactly when an initial object of `D` is
  also terminal, and limits of shape `Jᵒᵖ` are exact in `Dᵒᵖ` exactly when a terminal object of
  `Dᵒᵖ`, the opposite of an initial object of `D`, is also initial there: the same condition. Both
  hold for abelian groups and both fail for sets, whose initial object is empty.
- For `A` the abelian groups and the short exact sequence `0 → ℤ → ℤ → ℤ/2 → 0` with first map
  multiplication by `2`, the opposite sequence in `Aᵒᵖ` has the objects `ℤ/2`, `ℤ`, `ℤ` in this
  order, and its first map is the opposite of the projection `ℤ → ℤ/2`, a monomorphism of `Aᵒᵖ`
  because the projection is an epimorphism of `A`. The same objects in the same order carry no
  short exact sequence of `A` itself, since every map `ℤ/2 → ℤ` is zero.

### Examples

- For `C` the finite sets, §3.2 identifies `Ind C` with the opposite of the pro-category of
  `Cᵒᵖ`; a set `S`, the filtered colimit of its finite subsets, goes to the opposite of the formal
  limit of the same finite sets read in `Cᵒᵖ`.

### Dependencies

§3.1 is Tau Ceti's; §3.2 uses §1.2, §1.3, §2.1, §2.3 and §3.1; §3.3 uses §3.1, §3.2 and §3.4; §3.4
uses only Mathlib.

## Layer 4: The abelian structure of `Ind A` and `Pro A`

Mathlib makes `Ind C` abelian for a small abelian `C` (§4.1). This layer removes the smallness
(§4.2), dualizes to `Pro A` and iterates (§4.3). The preadditive structure appears here only as part
of the abelian one; the preadditive structure of `Ind C` and `Pro C` for a merely preadditive `C` is
left to IndAndProObjectsPartII (see Scope and ownership).

### 4.1 Mathlib's structures for a small category

For a small abelian `C`, `Ind C` is abelian (the anonymous instance of
`Mathlib/CategoryTheory/Abelian/Indization.lean`, line 42) and Grothendieck abelian
(`CategoryTheory.Limits.isGrothendieckAbelian_ind`). For a small preadditive `C` with finite
colimits, `Ind C` is preadditive with finite biproducts (the anonymous instances of
`Mathlib/CategoryTheory/Preadditive/Indization.lean`, lines 28 and 33). For every `C` the objects
`y(X)` separate `Ind C` (`CategoryTheory.Ind.isSeparating_range_yoneda`), and for a small preadditive
`C` with finite colimits their coproduct is a separator (`CategoryTheory.Ind.isSeparator_range_yoneda`).
OAI26lib proves the Grothendieck instance again (IndBasic.lean, the instance after
CategoryTheory.Ind.abelian) and a preadditive structure with finite biproducts on `Ind C` for every
preadditive `C` with finite colimits (IndBasic.lean, CategoryTheory.Ind.preadditive); that general
preadditive structure is treated in IndAndProObjectsPartII.

*Needs:* §1.1, §1.2; Mathlib the anonymous instances of
`Mathlib/CategoryTheory/Abelian/Indization.lean` and `Mathlib/CategoryTheory/Preadditive/Indization.lean`,
`CategoryTheory.Limits.isGrothendieckAbelian_ind`, `CategoryTheory.Ind.isSeparating_range_yoneda`,
`CategoryTheory.Ind.isSeparator_range_yoneda`.

### 4.2 Ind of an abelian category

Let `C` be abelian with morphisms in `Type v` and objects in any universe. Prove that `Ind C` is
abelian (proved in OAI26lib, IndBasic.lean, CategoryTheory.Ind.abelian; for the dual statement on
pro-objects, Isa02, §7). Prove the sum formula: if `f, g : X → Y` are presented over one small filtered index
`I`, that is, there are isomorphisms `X ≅ “colim” F` and `Y ≅ “colim” G` and natural
transformations `φ, ψ : F → G` such that `f` and `g` correspond to `“colim” φ` and `“colim” ψ`,
then `f + g` corresponds to `“colim” (φ + ψ)` under the same isomorphisms; equivalently, the
functor `Ind.lim I` from functors `I → C` to `Ind C` is additive. Prove that when `C` is small the
preadditive structure of `Ind C` is the one of §4.1. The statement includes every essentially
v-small abelian `C`.

The route, an outline in five steps. First, `Ind C` has finite limits and all small colimits, as `C` has finite
limits and finite colimits (§1.4), and `y(0)` is a zero object, since `y` preserves limits and
finite colimits (the anonymous instances of `Mathlib/CategoryTheory/Limits/Indization/Category.lean`
at lines 180 and 211); so `Ind C` has zero morphisms, kernels and cokernels. Second, any two objects
are formal colimits over one small filtered index, by a level representation of the zero morphism
between them (`CategoryTheory.Ind.exists_nonempty_arrow_mk_iso_ind_lim`), and a parallel pair has a
common level presentation (`CategoryTheory.nonempty_indParallelPairPresentation`,
`CategoryTheory.IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`). Third, the
formal colimit over a fixed small filtered index preserves finite limits and finite colimits (the
anonymous instances of `Mathlib/CategoryTheory/Limits/Indization/Category.lean` at lines 236 and
243), hence zero morphisms, so it sends levelwise biproducts in the abelian category of diagrams
(`CategoryTheory.Abelian.functorCategoryAbelian`) to biproducts; with the second step, `Ind C` has
binary biproducts, its Hom sets are commutative monoids with bilinear composition
(`CategoryTheory.SemiadditiveOfBinaryBiproducts.addCommMonoidHomOfHasBinaryBiproducts`,
`CategoryTheory.SemiadditiveOfBinaryBiproducts.add_comp`,
`CategoryTheory.SemiadditiveOfBinaryBiproducts.comp_add`), and the formal colimit sends sums to sums,
which is the sum formula. Fourth, for `f` represented by `φ`, the formal colimit of `−φ`,
transported along the same isomorphisms, is an additive inverse of `f`, since `φ + (−φ) = 0`; so
`Ind C` is preadditive. Fifth, as in the proof of the instance of §4.1, the coimage–image comparison
of `f` is, up to isomorphism of arrows, the formal colimit of the comparison of `φ`, which is an
isomorphism in the abelian category of diagrams; this uses that the formal colimit preserves kernels
and cokernels, and none of the steps uses smallness of `C`. `CategoryTheory.Abelian.ofCoimageImageComparisonIsIso`
concludes. For the comparison with §4.1: a category with zero morphisms and binary biproducts has at
most one preadditive structure (`CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`).

*Needs:* §1.2, §1.4, §4.1; Mathlib `CategoryTheory.Ind.exists_nonempty_arrow_mk_iso_ind_lim`,
`CategoryTheory.nonempty_indParallelPairPresentation`,
`CategoryTheory.IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`, the anonymous
instances of `Mathlib/CategoryTheory/Limits/Indization/Category.lean` at lines 180, 211, 236 and 243,
`CategoryTheory.Abelian.functorCategoryAbelian`,
`CategoryTheory.SemiadditiveOfBinaryBiproducts.addCommMonoidHomOfHasBinaryBiproducts`,
`CategoryTheory.SemiadditiveOfBinaryBiproducts.add_comp`,
`CategoryTheory.SemiadditiveOfBinaryBiproducts.comp_add`,
`CategoryTheory.Abelian.ofCoimageImageComparisonIsIso`,
`CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`.

**Checks.**

- For `C` the finitely generated abelian groups and `f = g` the identity of `y(ℤ)`, presented over
  the one-object index by `φ = ψ = id_ℤ`, the sum formula gives `f + g = y(2)`, the image of
  multiplication by `2`.
- Abelian, not merely additive, is needed. For `C` the finitely generated free abelian groups, an
  additive category with finite limits, `y(2) : y(ℤ) → y(ℤ)` is a monomorphism, since `y` preserves
  the kernel pair of the monomorphism `2`, and an epimorphism: every object is a formal colimit
  `“colim” G` (§1.2), and two maps `u, u′ : y(ℤ) → “colim” G` with `u ∘ y(2) = u′ ∘ y(2)` factor
  through one stage as `ι_j ∘ y(a)` and `ι_j ∘ y(a′)` with `G(t) ∘ a ∘ 2 = G(t) ∘ a′ ∘ 2` after a
  transition `G(t) : G_j → G_k`; since `G_k` is torsion-free, `G(t) ∘ a = G(t) ∘ a′`, so `u = u′`. It
  is not an isomorphism, as `y` is fully faithful and `2` is not invertible, so `Ind C` is not
  abelian.
- For the zero category, `Ind C` is the zero category, which is abelian, and the sum formula is
  trivial.

### 4.3 Pro of an abelian category; iterates

Let `A` be abelian with morphisms in `Type v`. Prove that `Pro A` is abelian (Isa02, §7); for a small
`A` this is also the instance of §4.1 for `Aᵒᵖ`, read in the opposite. Prove that `IP(A) = Ind(Pro A)`
is abelian by §4.2, and, by induction, that every category obtained from `A` by finitely many
applications of Ind and Pro is abelian. The route is by duality from §4.2: `Aᵒᵖ` is abelian (the
anonymous instance of `Mathlib/CategoryTheory/Abelian/Opposite.lean`, line 25), so `Ind Aᵒᵖ` is
abelian by §4.2, and so is its opposite `Pro A`; the iterates follow from §4.2 and this section by
induction on the number of letters, since each stage again has morphisms in `Type v` (§1.1, §1.3).
This route is an outline.

*Needs:* §1.3, §3.3, §4.2; Mathlib the anonymous instance of
`Mathlib/CategoryTheory/Abelian/Opposite.lean` at line 25.

**Checks.**

- The general form of §4.2 is what the iterates need. For `A` the finite abelian groups, a small
  abelian category, `Pro A` is not essentially small: the product of copies of `c(ℤ/2)` indexed by
  a set `S` of `Type v` has the group `⊕_S ℤ/2` of maps to `c(ℤ/2)`, so products over sets of
  different infinite cardinalities are not isomorphic, and there are too many isomorphism classes for
  a small category. So neither Mathlib's small-case instance of §4.1 nor §2.4 applies to
  `Ind(Pro A)`.
- For `A` the abelian groups and `p` a prime, the tower of inclusions `⋯ ⊂ p²ℤ ⊂ pℤ ⊂ ℤ` has a
  nonzero formal limit in `Pro A`, whereas its limit in `A` is `0`: the maps from the formal limit
  to `c(ℤ)` are `colim_n Hom(pⁿℤ, ℤ)`, in which the class of the inclusions is not zero, since no
  inclusion `pⁿℤ → ℤ` is zero.

### Examples

- `Pro` of the finite abelian groups is abelian by §4.3, and so is `Ind` of the finitely generated
  abelian groups by §4.2, with no smallness hypothesis to check.
- `Pro(Ind(Pro A))` for `A` the finitely generated abelian groups is abelian by three applications
  of §§4.2–4.3.

### Dependencies

§4.1 is Mathlib's; §4.2 uses §1.2, §1.4, §4.1 and Mathlib; §4.3 uses §1.3, §3.3 and §4.2.

## Layer 5: Exact filtered colimits in Ind and exact cofiltered limits in Pro

Filtered colimits in `Ind C` commute with finite limits; cofiltered limits in `Pro A` commute with
finite colimits. This layer proves both at the generality of essentially small shapes and draws the
consequences for short exact sequences and for epimorphisms.

### 5.1 Exact filtered colimits in `Ind C`

Mathlib proves that for every small filtered `J` in `Type v` colimits of shape `J` are exact in
`Ind C`, and that `Ind C` satisfies AB5, whenever `C` has finite limits, with no smallness of `C`
(the anonymous instances of `Mathlib/CategoryTheory/Abelian/GrothendieckAxioms/Indization.lean`,
lines 32 and 36): the colimit functor from diagrams `J → Ind C` to `Ind C` preserves finite limits.

Prove the general form: for every `C` with morphisms in `Type v` such that `Ind C` has finite limits,
and for every filtered essentially small `J`, colimits of shape `J` are exact in `Ind C` (proved in
OAI26lib, Presentation.lean, hasExactFilteredColimitsOfShape_small, for `C` with finite limits, with
the passage to essentially small shapes in the lemmas before it). The route (an outline): for
`J` small, the inclusion of `Ind C` into presheaves creates colimits of shape `J` (the anonymous
instance of `Mathlib/CategoryTheory/Limits/Indization/Category.lean` at line 132); it preserves every
limit that exists in `Ind C`, since its value at `A` is `Hom(y(A), −)` (`CategoryTheory.yonedaEquiv`,
`CategoryTheory.Ind.yonedaCompInclusion`) and evaluations jointly reflect limits of presheaves
(`CategoryTheory.Limits.evaluationJointlyReflectsLimits`); and it reflects limits, being fully
faithful (`CategoryTheory.Limits.fullyFaithful_reflectsLimits`). In presheaves of types, computed
objectwise, filtered colimits commute with finite limits
(`CategoryTheory.Limits.colimitLimitToLimitColimit_isIso`), so colimits of shape `J` are exact
there, and `CategoryTheory.HasExactColimitsOfShape.domain_of_functor` applied to the inclusion gives
exactness in `Ind C`. For `J` essentially small, let `J′` be its small model
(`CategoryTheory.equivSmallModel`), small filtered by `CategoryTheory.IsFiltered.of_equivalence`;
`Ind C` has colimits of shape `J′` (§1.4) and exact ones by the small case, and both pass to `J`
(`CategoryTheory.Limits.hasColimitsOfShape_of_equivalence`,
`CategoryTheory.HasExactColimitsOfShape.of_domain_equivalence`).

*Needs:* §1.1, §1.2, §1.4; Mathlib the anonymous instances of
`Mathlib/CategoryTheory/Abelian/GrothendieckAxioms/Indization.lean`, the anonymous instance of
`Mathlib/CategoryTheory/Limits/Indization/Category.lean` at line 132, `CategoryTheory.yonedaEquiv`,
`CategoryTheory.Ind.yonedaCompInclusion`, `CategoryTheory.Limits.evaluationJointlyReflectsLimits`,
`CategoryTheory.Limits.fullyFaithful_reflectsLimits`,
`CategoryTheory.Limits.colimitLimitToLimitColimit_isIso`,
`CategoryTheory.HasExactColimitsOfShape.domain_of_functor`, `CategoryTheory.equivSmallModel`,
`CategoryTheory.IsFiltered.of_equivalence`, `CategoryTheory.Limits.hasColimitsOfShape_of_equivalence`,
`CategoryTheory.HasExactColimitsOfShape.of_domain_equivalence`.

**Checks.**

- For `J` with one object and only its identity, the colimit functor is evaluation at that object,
  an equivalence, and exactness holds trivially.
- The order `ℕ` of `Type 0` is a filtered shape outside `Type v` for `v ≠ 0`; the general form
  covers it through its small model, Mathlib's instance does not.

### 5.2 Filtered colimits of short exact sequences in `Ind A`

Let `A` be abelian with morphisms in `Type v` and `J` a filtered essentially small category. Prove
that for every diagram `J → Ind A` of short complexes `0 → X_j → Y_j → Z_j → 0` that are short exact
in `Ind A` for each `j`, the colimit sequence `0 → colim X → colim Y → colim Z → 0` is short exact
in `Ind A` (OAI26lib proves the case of `Ind(Pro C)` over `ℤᵒᵖ`: BSD/P4/Filament/Thread.lean, ses).
The route (an outline): `Ind A` is abelian (§4.2) and has colimits of shape `J` and finite colimits (§1.4). The diagram
is a short complex `S` in the category of functors `J → Ind A`, abelian with kernels and cokernels
computed objectwise (`CategoryTheory.Abelian.functorCategoryAbelian`), so `S` is short exact there.
The colimit functor of shape `J` preserves finite limits by §5.1 applied with `C = A`, which has
finite limits; it preserves all colimits, because colimits commute with colimits
(`CategoryTheory.Limits.colimitFlipCompColimIsoColimitCompColim`); hence it preserves zero morphisms.
`CategoryTheory.ShortComplex.ShortExact.map_of_exact` applied to this functor and `S` concludes.

*Needs:* §1.4, §4.2, §5.1; Mathlib `CategoryTheory.Abelian.functorCategoryAbelian`,
`CategoryTheory.Limits.colimitFlipCompColimIsoColimitCompColim`,
`CategoryTheory.ShortComplex.ShortExact.map_of_exact`.

**Checks.**

- For `J` the order `ℕ` and `A` the finitely generated abelian groups, take the sequences
  `0 → ℤ → ℤ → ℤ/pⁿ → 0` with first map multiplication by `pⁿ`, connected by the identity on the
  first term, multiplication by `p` on the second and the injection `ℤ/pⁿ → ℤ/pⁿ⁺¹` given by
  multiplication by `p` on the third; both squares commute, since `p · pⁿx = pⁿ⁺¹x`. Their colimit is
  short exact in `Ind A`, with first term `y(ℤ)`, second term the formal colimit of
  `ℤ → ℤ → ⋯` along multiplication by `p` and third term the formal colimit of the `ℤ/pⁿ`. The third
  term is not isomorphic to `y(B)` for any finitely generated `B`: its maps from `y(ℤ/pᵐ)` form
  `ℤ/pᵐ` for every `m`, which no finitely generated `B` allows.

### 5.3 Exact cofiltered limits in `Pro A`

Let `A` have morphisms in `Type v` and finite colimits, and let `I` be a cofiltered essentially small
category; this includes every small cofiltered category and, for every `v`, every cofiltered
category whose objects and morphisms lie in `Type 0`, such as `ℤᵒᵖ` and `ℝᵒᵖ`. Prove that `Pro A`
has limits of shape `I` and finite colimits and that limits of shape `I` are exact in `Pro A`: the
limit functor from diagrams `I → Pro A` to `Pro A` preserves finite colimits. This is axiom AB5* for
the shape `I` (Isa02, Theorem 6.1; proved in OAI26lib, Presentation.lean,
hasExactCofilteredLimitsOfShape_small, for `A` with finite colimits).
Prove the same conclusion under the weaker hypothesis that `Pro A` has finite colimits. In
particular `Pro A` satisfies Mathlib's `AB5Star` whenever `A` has finite colimits.

The route (an outline) is by duality from §5.1: `Aᵒᵖ` has finite limits because `A` has finite colimits, and
`Iᵒᵖ` is filtered and essentially small, so colimits of shape `Iᵒᵖ` are exact in `Ind Aᵒᵖ` (§5.1);
`Pro A` is the opposite of `Ind Aᵒᵖ`, and §3.4 turns exact colimits of shape `Iᵒᵖ` in `Ind Aᵒᵖ` into
exact limits of shape `I` in `Pro A`. Existence of the limits and finite colimits is §1.4. Under the
weaker hypothesis, `Ind Aᵒᵖ` has finite limits because `Pro A` has finite colimits, and the general
form of §5.1 applies. A category whose objects and morphisms lie in `Type 0` is essentially small
for every `v`, since every type in `Type 0` is `v`-small (`small_zero`,
`CategoryTheory.essentiallySmall_of_small_of_locallySmall`).

*Needs:* §1.4, §3.3, §3.4, §5.1; Tau Ceti `TauCeti.Pro`; Mathlib `small_zero`,
`CategoryTheory.essentiallySmall_of_small_of_locallySmall`.

**Checks.**

- Exactness of cofiltered limits is a property of `Pro A`, not of `A`. In the abelian groups, the
  limit of the tower of short exact sequences `0 → pⁿℤ → ℤ → ℤ/pⁿ → 0` is `0 → 0 → ℤ → ℤ_p → 0`, which
  is not exact at `ℤ_p`, since `ℤ → ℤ_p` is not surjective. In `Pro A` the limit of the same tower of
  constant sequences is the formal sequence `0 → “lim” pⁿℤ → c(ℤ) → “lim” ℤ/pⁿ → 0`, short exact by
  §5.4, with a nonzero first term (§4.3).
- AB5 fails in `Pro A`: for `A` the abelian groups, a filtered colimit in `Pro A` of monomorphisms
  need not be a monomorphism (Isa02, Example 7.2), so the analogue of §5.1 for `Pro A` is false.

### 5.4 Cofiltered limits of short exact sequences in `Pro A`

Let `A` be abelian with morphisms in `Type v` and `I` a cofiltered essentially small category. Prove
that the limit in `Pro A` of a diagram `I → Pro A` of short exact sequences is short exact (Isa02,
Theorem 7.1). This applies in particular when `I` is the opposite of a nonempty directed preorder
whose carrier is `v`-small, for example a preorder in `Type v` or in `Type 0`. When `I` has one
object and only its identity, the limit is the value of the diagram and the statement is trivial.
OAI26lib proves the case of `Pro(Ind(Pro C))` over `ℝᵒᵖ` (BSD/P4/Rect/Pane.lean, AMap). The route (an
outline) is by duality from §5.2, using the abelian structure of `Pro A` (§4.3), the exactness of
§5.3 and the self-duality of short exact sequences (§3.4); a nonempty directed preorder is filtered,
so its opposite is cofiltered.

*Needs:* §3.3, §3.4, §4.3, §5.2, §5.3.

**Checks.**

- The first Check of §5.3 is an instance, over `ℕᵒᵖ`, with the formal limit of the `ℤ/pⁿ` as the
  third term; in `A` the same tower has a limit sequence that is not short exact.

### 5.5 Epimorphisms onto a limit over a connected shape

Let `D` be an abelian category and `J` a connected category such that `D` has limits of shape `J`
and these are exact. Let `F : J → D` be a diagram and `X → F_j` (`j` in `J`) a cone all of whose
legs are epimorphisms. Prove that the induced morphism from `X` to the vertex of any limit cone of
`F` is an epimorphism (proved in OAI26lib, BSD/P4/Filament/Thread.lean, lift_epi). In particular,
for `A` abelian with morphisms in `Type v` and `J` cofiltered and essentially small, this holds in
`D = Pro A` by §5.3 (OAI26lib proves the case of `Pro A` over `ℤᵒᵖ` in the same file, in the
epimorphism instance that applies lift_epi).

The route (an outline): the legs form a morphism from the constant diagram at `X` to `F`, an epimorphism in the
category of diagrams because it is one at each `j` (`CategoryTheory.NatTrans.epi_iff_epi_app`). The
limit functor of shape `J` preserves finite colimits, hence epimorphisms. The limit of the constant
diagram at `X` is `X` because `J` is connected (`CategoryTheory.Limits.isLimitConstCone`), and under
this identification the limit of the morphism, followed by the isomorphism to the chosen limit
vertex, is the induced morphism from `X`. For the instance, a cofiltered category is connected and
`Pro A` is abelian (§4.3).

*Needs:* §4.3, §5.3; Mathlib `CategoryTheory.NatTrans.epi_iff_epi_app`,
`CategoryTheory.Limits.isLimitConstCone`.

**Checks.**

- Connectedness is needed: for `J` the discrete category on two objects, `D` the abelian groups,
  `F` constant at `ℤ` and both legs the identity of `ℤ`, the induced map `ℤ → ℤ × ℤ` is the
  diagonal, not an epimorphism.
- Exactness of the limits is needed: in the abelian groups over `ℕᵒᵖ`, the projections
  `ℤ → ℤ/pⁿ` are epimorphisms, and the induced map `ℤ → ℤ_p` is not.
- For `J` with one object and only its identity, the induced morphism is the single leg.

### Examples

- For `A` the finitely generated abelian groups and `I = ℤᵒᵖ`, §5.3 and §5.4 apply for every `v`.
- For `D = Pro(Ind(Pro A))` and `J = ℝᵒᵖ`, §5.5 applies through §4.3 and §5.3.

### Dependencies

§5.1 uses §1.1, §1.2 and §1.4; §5.2 uses §1.4, §4.2 and §5.1; §5.3 uses §1.4, §3.3, §3.4 and §5.1;
§5.4 uses §3.3, §3.4, §4.3, §5.2 and §5.3; §5.5 uses §4.3 and §5.3.

## Layer 6: The two embeddings

This layer proves the properties of `y : C → Ind C` and `c : C → Pro C` that the consumers use:
preservation of limits and colimits (§§6.1–6.3), of monomorphisms and epimorphisms (§6.4), exactness
and additivity (§§6.5–6.6), their composites along finite words (§6.7), and jointly monomorphic and
jointly epimorphic families, with two tests for the vanishing of a map out of a constant pro-object
(§6.8).

### 6.1 The ind-embedding

For every `C` with morphisms in `Type v`, `y` is fully faithful (`CategoryTheory.Ind.yoneda.fullyFaithful`;
Stacks, Tag 05PW),
preserves small limits (the anonymous instance of `Mathlib/CategoryTheory/Limits/Indization/Category.lean`
at line 180) and finite colimits (the anonymous instance there at line 211), and followed by the
inclusion into presheaves it is the Yoneda embedding (`CategoryTheory.Ind.yonedaCompInclusion`).
Prove that `y` preserves every limit that exists in `C`, of any shape and size. The route (an
outline): the
Yoneda embedding preserves limits of every size (`CategoryTheory.yonedaFunctor_preservesLimits`), the
inclusion into presheaves is fully faithful and so reflects limits of every size
(`CategoryTheory.Limits.fullyFaithful_reflectsLimits`), and `y` followed by the inclusion is the
Yoneda embedding.

*Needs:* §1.1, §1.2; Mathlib `CategoryTheory.Ind.yoneda.fullyFaithful`, the anonymous instances of
`Mathlib/CategoryTheory/Limits/Indization/Category.lean` at lines 180 and 211,
`CategoryTheory.Ind.yonedaCompInclusion`, `CategoryTheory.yonedaFunctor_preservesLimits`,
`CategoryTheory.Limits.fullyFaithful_reflectsLimits`.

**Checks.**

- `y` does not preserve infinite coproducts. For `C` the abelian groups, the coprojections of the
  summands into `⊕_ℕ ℤ` are jointly epimorphic, but their images under `y` are not: the map `f` of
  the first Check of §6.8 vanishes on the image of every summand and is not zero. So `y(⊕_ℕ ℤ)` is not
  a coproduct of the `y(ℤ)` in `Ind C`, although `y` preserves every limit (this section) and every
  finite colimit.

### 6.2 The constant embedding

`c` is fully faithful (`TauCeti.Pro.const.fullyFaithful`; Stacks, Tag 05PX; also proved in OAI26lib,
IndBasic.lean, the instances for Pro.const), preserves monomorphisms (`TauCeti.Pro.mono_const_map`;
OAI26lib proves the case of `c` from `IP(C)` to `PIP(C)` in BSD/P4/Basin/Rigging.lean, loom_mono), and
sends an initial object `A` to an initial object `c(A)` (`CategoryTheory.Limits.IsInitial.proConst`).

*Needs:* §1.3; Tau Ceti `TauCeti.Pro.const.fullyFaithful`, `TauCeti.Pro.mono_const_map`,
`CategoryTheory.Limits.IsInitial.proConst`.

### 6.3 Colimits and finite limits under the constant embedding

For every `C` with morphisms in `Type v`, prove that `c` preserves every colimit that exists in `C`,
of any shape and size, and every finite limit that exists in `C` (proved in OAI26lib, IndBasic.lean,
the instances for Pro.const). The route (an outline): `c` is obtained from the ind-embedding of `Cᵒᵖ` by passing to
opposites (`TauCeti.Pro.const`); that embedding preserves limits of every size and finite colimits
(§6.1 for `Cᵒᵖ`), and `CategoryTheory.Limits.preservesColimitsOfSize_rightOp`, for every pair of
universe levels of the shape, and `CategoryTheory.Limits.preservesFiniteLimits_rightOp` give the
claim.

*Needs:* §1.3, §6.1; Tau Ceti `TauCeti.Pro.const`; Mathlib
`CategoryTheory.Limits.preservesColimitsOfSize_rightOp`,
`CategoryTheory.Limits.preservesFiniteLimits_rightOp`.

**Checks.**

- `c` sends a terminal object `T` to a terminal object: the maps from `“lim” Y` to `c(T)` form
  `colim_i Hom(Y_i, T)`, a filtered colimit of one-element sets over a nonempty index, which has one
  element.
- `c` does not preserve infinite products in general. For `C` the sets and `2 = {0, 1}`, the product
  of countably many copies of `c(2)` in `Pro C` is the formal limit of the finite powers `2ⁿ`, and
  the maps from it to `c(2)` are the functions `2^ℕ → 2` that depend on finitely many coordinates,
  countably many, whereas the maps `c(2^ℕ) → c(2)` are all functions `2^ℕ → 2`, uncountably many; so
  the comparison map `c(2^ℕ) → ∏ c(2)` is not an isomorphism.

### 6.4 Monomorphisms and epimorphisms

For every `C` with morphisms in `Type v`, with no further hypothesis, prove that `y` and `c` each
preserve and reflect monomorphisms and epimorphisms (OAI26lib proves the case of a monomorphism
and `c` from `IP(C)` to `PIP(C)`: BSD/P4/Basin/Rigging.lean, loom_mono). The route (an outline):
`y` and `c` are faithful (§6.1,
§6.2), so they reflect monomorphisms and epimorphisms
(`CategoryTheory.Functor.reflectsMonomorphisms_of_faithful`,
`CategoryTheory.Functor.reflectsEpimorphisms_of_faithful`); by §6.1 and §6.3 both preserve pullbacks
and pushouts, hence monomorphisms and epimorphisms
(`CategoryTheory.preservesMonomorphisms_of_preservesLimitsOfShape`,
`CategoryTheory.preservesEpimorphisms_of_preservesColimitsOfShape`).

*Needs:* §6.1, §6.2, §6.3; Mathlib `CategoryTheory.Functor.reflectsMonomorphisms_of_faithful`,
`CategoryTheory.Functor.reflectsEpimorphisms_of_faithful`,
`CategoryTheory.preservesMonomorphisms_of_preservesLimitsOfShape`,
`CategoryTheory.preservesEpimorphisms_of_preservesColimitsOfShape`.

**Checks.**

- The surjection `{0, 1} → {0}` of finite sets is an epimorphism and `y` of it is an epimorphism of
  `Ind C`: a map from `y({0})` to `“colim” G` is a point of some `G_i`, and two such points that agree
  after composing with the surjection are equal.
- No hypothesis on `C` is needed for epimorphisms: a morphism `f` is an epimorphism exactly when the
  square with two copies of `f` and two identities is a pushout, a finite colimit that exists in
  every category where `f` is an epimorphism, and `y` preserves it.

### 6.5 Exactness and additivity for an abelian category

Let `A` be abelian with morphisms in `Type v`. Prove that `y : A → Ind A` and `c : A → Pro A` are
exact functors between abelian categories; that they preserve and reflect short exact sequences,
monomorphisms and epimorphisms; and that they are additive (additivity proved in OAI26lib,
IndBasic.lean, the additivity instances for Ind.yoneda and Pro.const; OAI26lib proves the case of
short exact sequences and `c` from `IP(C)` to `PIP(C)`, applied objectwise, in
BSD/P4/Basin/Rigging.lean, loom_ses, and uses the case of `PIP(C)` in BSD/P4/Rect/Pane.lean, AMap).
The route (an outline): `Ind A` and `Pro A` are abelian (§4.2, §4.3).
`y` and `c` preserve finite limits and finite colimits (§6.1, §6.3), hence zero morphisms, and
`CategoryTheory.ShortComplex.ShortExact.map_of_exact` shows that they preserve short exact sequences;
they preserve monomorphisms and epimorphisms by §6.4. An exact functor between abelian categories
preserves the homology of short complexes (`CategoryTheory.Functor.preservesHomologyOfExact`), so
`CategoryTheory.ShortComplex.exact_map_iff_of_faithful` reflects exactness, and with the reflection of
monomorphisms and epimorphisms (§6.4) `y` and `c` reflect short exactness. They preserve binary
products and zero morphisms, so they are additive
(`CategoryTheory.Functor.additive_of_preserves_binary_products`).

*Needs:* §4.2, §4.3, §6.1, §6.3, §6.4; Mathlib `CategoryTheory.ShortComplex.ShortExact.map_of_exact`,
`CategoryTheory.Functor.preservesHomologyOfExact`,
`CategoryTheory.ShortComplex.exact_map_iff_of_faithful`,
`CategoryTheory.Functor.additive_of_preserves_binary_products`.

**Checks.**

- `y` sends the short exact sequence `0 → ℤ → ℤ → ℤ/2 → 0` of finitely generated abelian groups to a
  short exact sequence of `Ind A`, and `c` to one of `Pro A`; the reflection direction says that a
  sequence of `A` whose image is short exact in `Ind A` is already short exact in `A`. For instance
  the short complex `0 → ℤ → ℤ → ℤ/2 → 0` with maps multiplication by `4` and the projection, whose
  composite is zero but which is not exact at the middle (the kernel `2ℤ` of the projection is not
  the image `4ℤ`), has an image under `y` that is not short exact.

### 6.6 Additivity for Mathlib's structure on a small preadditive category

Let `C` be small and preadditive with finite colimits. Prove that `y : C → Ind C` is additive for the
preadditive structure of §4.1. Dually, let `C` be small and preadditive with finite limits; prove that
`c : C → Pro C` is additive for the opposite of the structure of §4.1 on `Ind Cᵒᵖ`. The route: `C` has
finite biproducts, being preadditive with finite coproducts, hence binary products, which `y`
preserves (§6.1). Next, `y(0)` is terminal by §6.1 and initial by the preservation of finite colimits
in §6.1, hence a zero object of `Ind C`; every zero morphism of `C` factors through `0`, so `y` sends
it to a zero morphism. `CategoryTheory.Functor.additive_of_preserves_binary_products` gives
additivity. For `c`, apply this to `Cᵒᵖ`, which is small and preadditive with finite colimits, and
pass to opposites through `TauCeti.Pro.const` (`CategoryTheory.Functor.rightOp_additive`). This
route is an outline.

*Needs:* §4.1, §6.1, §6.2; Tau Ceti `TauCeti.Pro.const`; Mathlib
`CategoryTheory.Functor.additive_of_preserves_binary_products`,
`CategoryTheory.Functor.rightOp_additive`.

### 6.7 Composites along finite words

Let `W = (L_1, …, L_n)` be a finite word in the letters Ind and Pro. Put `W_0(C) = C` and
`W_k(C) = L_k(W_{k−1}(C))`, and write `W(C) = W_n(C)`; every `W_k(C)` again has morphisms in `Type v`
(§1.1, §1.3). Let `ε_k : W_{k−1}(C) → W_k(C)` be `y` when `L_k` is Ind and `c` when `L_k` is Pro, and for
`k ≤ m` let `ε_{k,m} : W_k(C) → W_m(C)` be the composite `ε_m ∘ ⋯ ∘ ε_{k+1}`. Prove:

- every `ε_{k,m}`, in particular the composite from `C` to `W(C)`, is fully faithful and preserves
  every finite limit and every finite colimit that exists in its source;
- for every `C`, every `ε_{k,m}` preserves and reflects monomorphisms and epimorphisms;
- if `C` is abelian, every `W_k(C)` is abelian and every `ε_{k,m}` is exact and additive.

State the first two items as the closure under composition of the class of functors between
categories with morphisms in `Type v` that are fully faithful, preserve finite limits and finite
colimits, and preserve and reflect monomorphisms and epimorphisms, together with the membership of
`y` and `c` of every such category in that class; the statement for words follows by induction on `n`
(OAI26lib, BSD/SharedCat/PIP.lean, IP, PIP, IP.const, PIP.const and PIP.ofPro, proves the cases
`C → IP(C)`, `C → PIP(C)` and `Pro C → PIP(C)`: full, faithful and preserving finite limits and
finite colimits for every `C`, additive for abelian `C`). The route (an outline): each factor `ε_k` is fully faithful by §6.1
and §6.2, preserves finite limits and finite colimits by §6.1 and §6.3, and preserves and reflects
monomorphisms and epimorphisms by §6.4. A finite limit existing at one stage is sent to a limit at
the next, which the following factor preserves, and likewise for finite colimits; full faithfulness
and the preservation and reflection of monomorphisms and epimorphisms pass to composites. For
abelian `C`, each stage is abelian by §4.2 and §4.3 applied to the preceding stage, each factor is
exact and additive by §6.5, and so is every composite.

*Needs:* §1.1, §1.3, §4.2, §4.3, §6.1, §6.2, §6.3, §6.4, §6.5.

**Checks.**

- For the empty word, `W(C) = C` and the only composite is the identity, which has every property.
- For the word (Pro, Ind, Pro), the stages are `C`, `Pro C`, `IP(C)` and `PIP(C)`, and the composites
  include `C → Pro C → IP(C) → PIP(C)` and `ε_{1,3} : Pro C → PIP(C)`.
- The statement is about finite limits. For `C` the sets, `c` does not preserve the countable power
  of `{0, 1}` (§6.3), and the later factors are fully faithful and so reflect limits; so no composite
  beginning with `c` preserves all small limits.

### 6.8 Jointly monomorphic and jointly epimorphic families; zero tests

For every `C` with morphisms in `Type v`, prove:

- if maps `m_s : A → A_s`, for `s` in any index type, are jointly monomorphic in `C` (two maps into
  `A` that agree after every `m_s` are equal), then the maps `y(m_s)` are jointly monomorphic in
  `Ind C`; if maps `e_s : A_s → A` are jointly epimorphic in `C`, the maps `c(e_s)` are jointly
  epimorphic in `Pro C`;
- for a finite index type, `y` also carries jointly epimorphic families to jointly epimorphic
  families, and `c` jointly monomorphic families to jointly monomorphic ones;
- being faithful, `y` and `c` reflect jointly monomorphic and jointly epimorphic families of any
  size.

Prove two consequences, for `C` abelian, `X` in `C`, `P` in `Pro C` and `f : c(X) → P`:

1. Let `S_s`, for `s` in any index type, be subobjects of `X` whose supremum in the poset of
   subobjects of `X` exists and is `X`: every subobject of `X` containing each `S_s` is `X`. If
   `f ∘ c(S_s → X) = 0` for every `s`, then `f = 0` (OAI26lib, Pro.lean, zero_test_cover, under the
   hypothesis that every set of subobjects has a supremum).
2. Let `J` be a nonempty directed preorder, let `g_t : X → V_t`, for `t` in a finite index type, be
   maps of `C`, and for each `t` let `S_t(j)`, `j` in `J`, be an increasing family of subobjects of
   `V_t` such that for every map `u : R → V_t` of `C` the pullbacks `u⁻¹(S_t(j))` have supremum `R`
   among the subobjects of `R`. If `f ∘ c(r) = 0` for every `r : R → X` and every `j` in `J` such that
   each `g_t ∘ r` factors through `S_t(j)`, then `f = 0` (OAI26lib, Pro.lean, cover_inf, cover_fin and
   zero_test_bounded, under the same hypothesis and with the factorization tested on elements). The
   hypothesis on the pullbacks holds when `C` has colimits of shape `J`, these colimits are exact,
   and the `S_t(j)` have supremum `V_t`.

The route (an outline) for joint monomorphy under `y`: let `f, g : Z → y(A)` with `y(m_s) ∘ f = y(m_s) ∘ g` for all
`s`, and `a : y(B) → Z`. By fullness, `f ∘ a = y(f′)` and `g ∘ a = y(g′)`, and faithfulness gives
`m_s ∘ f′ = m_s ∘ g′` for all `s`, so `f′ = g′`; the objects `y(B)` separate `Ind C`
(`CategoryTheory.Ind.isSeparating_range_yoneda`), so `f = g`. The statement for `c` is the one for `y`
applied to `Cᵒᵖ`, by §3.1 and §3.3. For finite families, let `e_s : A_s → A` be jointly epimorphic, `s`
in a finite set, and let `f, g : y(A) → Z` agree after every `y(e_s)`. As `y(A)` is finitely
presentable (the anonymous instance of `TauCeti/CategoryTheory/Presentable/Ind.lean` at line 61, with
`CategoryTheory.IsCardinalPresentable.exists_hom_of_isColimit` and
`CategoryTheory.IsCardinalPresentable.exists_eq_of_isColimit`), `f = ι_j ∘ y(h)` and `g = ι_j ∘ y(h′)`
at one stage `j` of a presentation `Z ≅ “colim” G` (§1.2), and for each `s` the maps `h ∘ e_s` and
`h′ ∘ e_s` agree after a transition of `G`. The index is filtered and the family finite, so one
transition `G(a)` serves for all `s`; then `G(a) ∘ h = G(a) ∘ h′` and `f = g`. The case of `c` is
dual. Every faithful functor reflects such families.

For the first consequence: the inclusions `S_s → X` are jointly epimorphic in `C`, since if
`u, u′ : X → B` agree on every `S_s`, each `S_s` lies in the kernel of `u − u′`, hence so does their
supremum `X`; apply the statement for `c` to `f` and `0`. For the second: the subobjects
`U_j = ⋂_t g_t⁻¹(S_t(j))` of `X` increase with `j`, and `f ∘ c(U_j → X) = 0`. They have supremum `X`,
by induction on the number of maps: with no map, `U_j = X` and `J` is nonempty. For one more map
`g : X → V` with family `S(j)`, write `A_j` for the earlier intersections and `B_j = g⁻¹(S(j))`, and
let a subobject `T` of `X` contain every `A_j ∩ B_j`. By directedness `T` contains every `A_i ∩ B_j`,
so the pullback of `T` to `A_i` contains the pullbacks of the `S(j)` along `A_i → X → V`, whose
supremum is `A_i`; hence `T` contains every `A_i`, and `T = X`. So the first consequence applies.
Under the exactness hypothesis, the colimit of the `S_t(j)` maps monomorphically to `V_t` with image
their supremum `V_t`, hence isomorphically, and pullback along `u` commutes with this colimit; so the
pullbacks have supremum `R`.

*Needs:* §1.2, §3.1, §3.3, §6.1, §6.2; Mathlib `CategoryTheory.Ind.isSeparating_range_yoneda`,
`CategoryTheory.IsCardinalPresentable.exists_hom_of_isColimit`,
`CategoryTheory.IsCardinalPresentable.exists_eq_of_isColimit`; Tau Ceti the anonymous instance of
`TauCeti/CategoryTheory/Presentable/Ind.lean` at line 61.

**Checks.**

- Joint epimorphy is preserved by `y` only for finite families. For `C` the abelian groups,
  `X = ⊕_ℕ ℤ` and `S_n = ⊕_{k<n} ℤ`, the inclusions `S_n → X` are jointly epimorphic. Let `Q` be the
  formal colimit of the quotients `X/S_n` along the projections, and `f : y(X) → Q` the map given at
  stage `0` by the identity of `X = X/S_0`. Then `f ∘ y(S_n → X)` vanishes at stage `n`, for every
  `n`, but `f ≠ 0`, since its class in `colim_n Hom(X, X/S_n)` is represented at each stage by the
  nonzero projection. So the analogue of the first consequence for `Ind C` is false, while the first
  consequence itself, for `Pro C`, holds for this infinite family.
- The supremum hypothesis of the first consequence is needed: for `X = ℤ` and the single subobject
  `2ℤ`, the map `c(ℤ) → c(ℤ/2)` induced by the projection vanishes on `c(2ℤ)` and is not zero.
- In the second consequence `J` must be nonempty: for `J` empty and no maps `g_t`, the hypothesis is
  vacuous and the conclusion fails for any nonzero `f`. With `J` nonempty and no maps, the hypothesis
  applied to `r` the identity of `X` gives `f = 0` directly.
- For the empty family, joint monomorphy of maps out of `A` says that `A` has at most one map from
  each object; for such `A`, the maps into `y(A)` from `“colim” F` form `lim_i Hom(F_i, A)`, a limit of
  sets with at most one element, so `y(A)` has the same property, as the first item says.

### Examples

- The embeddings `C → Pro C → IP(C) → PIP(C)` and `Pro C → PIP(C)` are fully faithful and preserve
  finite limits and finite colimits for every `C` (§6.7), and for abelian `C` they are exact and
  additive.
- For `C` the finitely generated abelian groups, `c` is exact and additive (§6.5), and a map
  `c(ℤ²) → P` that vanishes on `c(ℤ × 0)` and on `c(0 × ℤ)` is zero (§6.8, first consequence).

### Dependencies

§6.1 uses §§1.1–1.2; §6.2 uses §1.3; §6.3 uses §1.3 and §6.1; §6.4 uses §§6.1–6.3; §6.5 uses §4.2,
§4.3, §6.1, §6.3 and §6.4; §6.6 uses §4.1, §6.1 and §6.2; §6.7 uses §1.1, §1.3, §4.2, §4.3 and
§§6.1–6.5; §6.8 uses §1.2, §3.1, §3.3, §6.1 and §6.2.

## Downstream consumers

- IndAndProObjectsPartII, the sequel that treats the Hom formulas, the additive structure of `Ind C`
  and `Pro C` for a preadditive `C`, level representations and the prolongation of functors, uses
  §1.4, §§3.1–3.3, §§4.1–4.3, §6.1, §6.3 and §6.7; its abelian statements rest on §4.2 and §4.3.
- IndAndProObjectsPartIII, the sequel that treats realization, the universal property of `Ind C`,
  extension-closed essential images, ind-objects of noetherian objects and the comparison of Ext
  groups, uses §1.2, §1.4, §3.3, §4.2, §4.3, §5.1, §5.2, §6.1, §6.4, §6.5 and §6.7.
- In the family of the end goal: ArithmeticPacketsAndBandTestsPartII uses Layer 4 and Layer 5
  (the abelian structure and exact cofiltered limits in `Pro A`);
  CellCochainsAndColouredContractionsPartIII uses Layer 6 (the embeddings and their composites);
  CompactResiduesAndPortConstancy uses §5.3, §5.4 and Layer 6; ResidueRecurrenceAndMarkedQuotientsPartIV
  uses Layer 6. BandsAndRealizationOfWideSystemsPartIII, ChangeOfPoolAndArithmeticLieCoordinatesPartIV
  and CourseArenasFeesAndRoundsPartIII also use this Part.

## Scope and ownership

This roadmap owns the following statements, above: the limits and colimits of `Pro C` and the
essentially small shapes for `Ind C` and `Pro C` (§1.4); the equivalences induced by equivalences of
categories with morphisms in one universe, and the transport from a small model (§§2.3–2.4); the
duality equivalence between `Ind C` and the opposite of `Pro Cᵒᵖ`, and the translation convention
(§§3.2–3.3); the exactness of colimits and limits under passage to the opposite category (§3.4); the
abelian structure of `Ind A` and `Pro A` for every abelian `A` with morphisms in `Type v`, and of all
finite iterates (§§4.2–4.3); exact filtered colimits in `Ind C` for essentially small shapes whenever
`Ind C` has finite limits, exact cofiltered limits in `Pro A`, the short exact sequences of both, and
the epimorphism criterion (§§5.1–5.5, §5.1 in its general form); and the properties of the two
embeddings and of their composites (§6.1 for shapes of every size, §§6.3–6.8). §3.4 is general
category theory that this roadmap is the first to need; it is stated here at the generality of an
arbitrary category and shape.

Already in the library, and cited rather than restated: the ind-category, its presentations, its
embedding and formal colimits (Mathlib, §§1.1–1.2); the pro-category, its constant embedding, formal
limits and presentations (Tau Ceti, §1.3); the limits and colimits of `Ind C` (Mathlib, §1.4); the
functors induced by an equivalence and the change of index universe (Tau Ceti, §§2.1–2.2); the
definitional descriptions of constant and presented pro-objects as opposites (Tau Ceti, §3.1); the
preadditive, abelian and Grothendieck structure of `Ind C` for a small `C`, and the separating family
`y(X)` (Mathlib, §4.1); exact filtered colimits in `Ind C` for small shapes in `Type v` when `C` has
finite limits (Mathlib, §5.1); the full faithfulness of `y` with its preservation of small limits and
finite colimits (Mathlib, §6.1); and the full faithfulness of `c`, its preservation of monomorphisms
and of initial objects (Tau Ceti, §6.2). AdicSpacesPartII §R0.19.9 plans the pro-category with its Hom
formula and AdicSpacesPartII §R0.19.12 the change of index universe; Tau Ceti realises both, and this
roadmap uses them through those declarations.

Left to the sequels: the Hom formulas, the preadditive structure of `Ind C` and `Pro C` for every
preadditive `C` with the additivity of `y` and `c` there, level representations, the isomorphism test
and the prolongation of functors are treated in IndAndProObjectsPartII; realization, the universal
property of `Ind C`, extension-closed essential images, ind-objects of noetherian objects and the
comparison of Ext groups in IndAndProObjectsPartIII. §6.6 is the special case, for Mathlib's
structure on a small preadditive `C`, of the general additivity that IndAndProObjectsPartII states;
the two preadditive structures agree by `CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`.
This roadmap does not treat ∞-categorical or stable ind-categories.

## Exact supplier contracts

### From Mathlib

- The ind-category: `CategoryTheory.Ind`, `CategoryTheory.Ind.equivalence`,
  `CategoryTheory.Ind.inclusion`, `CategoryTheory.Ind.yoneda`, `CategoryTheory.Ind.lim`,
  `CategoryTheory.Ind.presentation`, `CategoryTheory.Ind.colimitPresentationCompYoneda`,
  `CategoryTheory.Ind.yoneda.fullyFaithful`, `CategoryTheory.Ind.yonedaCompInclusion`,
  `CategoryTheory.Ind.exists_nonempty_arrow_mk_iso_ind_lim`, `CategoryTheory.Ind.isSeparating_range_yoneda`,
  `CategoryTheory.Ind.isSeparator_range_yoneda`, `CategoryTheory.Limits.IsIndObject`,
  `CategoryTheory.Limits.IndObjectPresentation`, `CategoryTheory.Limits.isIndObject_iff`,
  `CategoryTheory.nonempty_indParallelPairPresentation`,
  `CategoryTheory.IndParallelPairPresentation.parallelPairIsoParallelPairCompIndYoneda`. Assumed: the
  statements as at the pin, for `C` with morphisms in `Type v` and objects in any universe.
- The anonymous instances of `Mathlib/CategoryTheory/Limits/Indization/Category.lean`: line 132
  (the inclusion into presheaves creates colimits of small filtered shapes), 137 (small filtered
  colimits), 152, 162, 171 and 177 (products indexed in `Type v`, equalizers, finite limits, small
  limits, each when `C` has them), 180 (`y` preserves small limits), 211 (`y` preserves finite
  colimits), 236 and 243 (the formal colimit over a fixed small filtered index preserves finite limits
  and finite colimits that `C` has), 248, 267, 283 and 292 (finite coproducts of a given shape,
  coproducts indexed in `Type v` from finite coproducts, coequalizers, small colimits from finite
  colimits).
- The abelian structure for a small category: the anonymous instances of
  `Mathlib/CategoryTheory/Abelian/Indization.lean` (line 42, `Ind C` abelian for small abelian `C`) and
  `Mathlib/CategoryTheory/Preadditive/Indization.lean` (lines 28 and 33, preadditive with finite
  biproducts for small preadditive `C` with finite colimits), `CategoryTheory.Limits.isGrothendieckAbelian_ind`,
  and the anonymous instances of `Mathlib/CategoryTheory/Abelian/GrothendieckAxioms/Indization.lean`
  (lines 32 and 36: exact colimits of small filtered shapes in `Type v` and AB5 for `Ind C`, when `C`
  has finite limits). Assumed: smallness of `C` exactly where these instances state it.
- Exactness and Grothendieck axioms: `CategoryTheory.HasExactColimitsOfShape`,
  `CategoryTheory.HasExactLimitsOfShape`, `CategoryTheory.HasExactColimitsOfShape.domain_of_functor`,
  `CategoryTheory.HasExactColimitsOfShape.of_domain_equivalence`, `CategoryTheory.AB5Star`,
  `CategoryTheory.Limits.colimitLimitToLimitColimit_isIso`,
  `CategoryTheory.Limits.colimitFlipCompColimIsoColimitCompColim`.
- Opposites: `CategoryTheory.opOpEquivalence`, `CategoryTheory.Functor.opUnopEquiv`,
  `CategoryTheory.Limits.limitOpIsoOpColimit`, `CategoryTheory.Limits.hasLimitsOfShape_op_of_hasColimitsOfShape`,
  `CategoryTheory.Limits.hasLimitsOfShape_of_hasColimitsOfShape_op`,
  `CategoryTheory.Limits.preservesFiniteColimits_op`, `CategoryTheory.Limits.preservesFiniteLimits_op`,
  `CategoryTheory.Limits.preservesColimitsOfSize_rightOp`, `CategoryTheory.Limits.preservesFiniteLimits_rightOp`,
  `CategoryTheory.Functor.rightOp_additive`, the anonymous instance `Abelian Cᵒᵖ` of
  `Mathlib/CategoryTheory/Abelian/Opposite.lean` (line 25), `CategoryTheory.ShortComplex.shortExact_iff_op`.
- Sizes: `CategoryTheory.EssentiallySmall`, `CategoryTheory.equivSmallModel`,
  `CategoryTheory.essentiallySmall_of_small_of_locallySmall`, `small_zero`,
  `CategoryTheory.IsFiltered.of_equivalence`, `CategoryTheory.IsCofiltered.of_equivalence`,
  `CategoryTheory.Limits.hasColimitsOfShape_of_essentiallySmall`,
  `CategoryTheory.Limits.hasLimitsOfShape_of_essentiallySmall`,
  `CategoryTheory.Limits.hasColimitsOfShape_of_equivalence`,
  `CategoryTheory.Limits.hasLimitsOfShape_of_equivalence`.
- Abelian and homological algebra: `CategoryTheory.Abelian.functorCategoryAbelian`,
  `CategoryTheory.Abelian.ofCoimageImageComparisonIsIso`,
  `CategoryTheory.subsingleton_preadditive_of_hasBinaryBiproducts`,
  `CategoryTheory.SemiadditiveOfBinaryBiproducts.addCommMonoidHomOfHasBinaryBiproducts`,
  `CategoryTheory.SemiadditiveOfBinaryBiproducts.add_comp`,
  `CategoryTheory.SemiadditiveOfBinaryBiproducts.comp_add`,
  `CategoryTheory.Functor.additive_of_preserves_binary_products`,
  `CategoryTheory.ShortComplex.ShortExact.map_of_exact`,
  `CategoryTheory.ShortComplex.exact_map_iff_of_faithful`, `CategoryTheory.Functor.preservesHomologyOfExact`
  (`Mathlib/Algebra/Homology/ShortComplex/PreservesHomology.lean`, line 59).
- General category theory: `CategoryTheory.yonedaEquiv`, `CategoryTheory.yonedaFunctor_preservesLimits`,
  `CategoryTheory.Limits.fullyFaithful_reflectsLimits`, `CategoryTheory.Limits.evaluationJointlyReflectsLimits`,
  `CategoryTheory.Limits.isLimitConstCone`, `CategoryTheory.NatTrans.epi_iff_epi_app`,
  `CategoryTheory.Functor.reflectsMonomorphisms_of_faithful`,
  `CategoryTheory.Functor.reflectsEpimorphisms_of_faithful`,
  `CategoryTheory.preservesMonomorphisms_of_preservesLimitsOfShape`,
  `CategoryTheory.preservesEpimorphisms_of_preservesColimitsOfShape`,
  `CategoryTheory.Functor.IsEquivalence`, `CategoryTheory.Functor.asEquivalence`,
  `CategoryTheory.IsCardinalPresentable.exists_hom_of_isColimit`,
  `CategoryTheory.IsCardinalPresentable.exists_eq_of_isColimit`.

### From Tau Ceti

- `TauCeti/CategoryTheory/Pro/Basic.lean`: `TauCeti.Pro` (by definition the opposite of `Ind Cᵒᵖ`),
  `TauCeti.Pro.const`, `TauCeti.Pro.const.fullyFaithful`, `TauCeti.Pro.const_obj`,
  `TauCeti.Pro.const_map`, `TauCeti.Pro.lim`, `TauCeti.Pro.mk`, `TauCeti.Pro.mk_def`, `TauCeti.Pro.π`,
  `TauCeti.Pro.π_def`, `TauCeti.Pro.mkConeIsLimit`, `TauCeti.Pro.lift`, `TauCeti.Pro.hom_ext`,
  `TauCeti.Pro.mkConstIso`, `TauCeti.Pro.exists_nonempty_iso_mk`,
  `CategoryTheory.Limits.IsInitial.proConst`. These realise the pro-category that AdicSpacesPartII
  §R0.19.9 plans.
- `TauCeti/CategoryTheory/Pro/EpiMono.lean`: `TauCeti.Pro.mono_const_map`.
- `TauCeti/CategoryTheory/Limits/Indization/Equivalence.lean`: `CategoryTheory.Equivalence.mapInd`,
  `CategoryTheory.Equivalence.fullyFaithfulMapInd`, `CategoryTheory.Equivalence.yonedaCompMapIndIso`,
  and the anonymous instance at line 143 (preservation of colimits of small filtered shapes in
  `Type v`).
- `TauCeti/CategoryTheory/Pro/Equivalence.lean`: `CategoryTheory.Equivalence.mapPro`,
  `CategoryTheory.Equivalence.fullyFaithfulMapPro`, `CategoryTheory.Equivalence.constCompMapProIso`,
  `CategoryTheory.Equivalence.limCompMapProIso`, `CategoryTheory.Equivalence.limCompMapProIso_hom_app_π`,
  the anonymous instance at line 79 (preservation of limits of small cofiltered shapes in `Type v`),
  `TauCeti.Pro.uliftIndex`, `TauCeti.Pro.uliftIndex.fullyFaithful`, `TauCeti.Pro.constCompUliftIndexIso`,
  `TauCeti.Pro.limCompUliftIndexIso`. These realise the change of index universe that AdicSpacesPartII
  §R0.19.12 plans.
- `TauCeti/CategoryTheory/Presentable/Ind.lean`: the anonymous instance at line 61 (`y(X)` is finitely
  presentable).

Assumed of all of these: the statements at the pin, for categories with morphisms in `Type v` and
objects in any universe.

## References

- [KS06] M. Kashiwara, P. Schapira, *Categories and Sheaves*, Grundlehren der mathematischen
  Wissenschaften 332, Springer, 2006: Theorem 6.1.5, Theorem 6.1.8, Propositions 6.1.16–6.1.18 (the
  numbering cited in Mathlib's `Mathlib/CategoryTheory/Limits/Indization` files).
- [Isa02] D. C. Isaksen, *Calculating limits and colimits in pro-categories*, arXiv:math/0106094v1
  (2001), published in Fund. Math. 175 (2002); numbering as in the arXiv version: §1, Proposition 3.2,
  Theorem 6.1, §7, Theorem 7.1, Example 7.2.
- [Stacks] The Stacks project authors, *The Stacks project*, Tags 05PW and 05PX.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder `lean/OAI/NumberTheory/BirchSwinnertonDyer`, machine-written: IndBasic.lean,
  Presentation.lean, Extension.lean, Pro.lean, BSD/P4/Filament/Thread.lean, BSD/P4/Rect/Pane.lean,
  BSD/P4/Basin/Rigging.lean and BSD/SharedCat/PIP.lean, cited by file and declaration name.
