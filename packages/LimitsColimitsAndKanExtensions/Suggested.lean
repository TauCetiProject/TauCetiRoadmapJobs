module

public import Mathlib.AlgebraicTopology.Quasicategory.StrictBicategory
public import Mathlib.CategoryTheory.Bicategory.Adjunction.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.CatInfty
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalFibration
public import TauCeti.AlgebraicTopology.Quasicategory.HasLimits
public import TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.Composition
public import TauCeti.AlgebraicTopology.Quasicategory.Spaces.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.Stable
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence

/-!
# Limits, colimits and Kan extensions in ∞-categories: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few simple
definitions their statements need. ∞-categories are quasicategories (`SSet.Quasicategory`),
functors are maps of simplicial sets, `Fun(K, C)` is Mathlib's internal hom `(ihom K).obj C`, and
limits and colimits are Tau Ceti's limit cones `SSet.slice.IsLimit` and colimit cocones
`SSet.coslice.IsColimit`. Adjunctions are adjunctions in Mathlib's homotopy 2-category
`SSet.QCat.bicategory`, which are the adjunctions of the README (AdjointFunctorsAndLocalizations
§2.1.2, compared with the homotopy 2-category in its §2.2.1). Tau Ceti's `SSet.spaces` and
`SSet.catInfty` are isomorphic to the README's `𝒮` and `QC`, so the existence statements are
stated for them.

The headline theorems stated here:
* §1.1.2, Kerodon's limits are the library's limit cones, in the form (c): an object is a limit in
  the morphism-space sense (`ExhibitsLimit`) exactly when some limit cone has it as cone point
  (`exists_exhibitsLimit_iff_exists_isLimit`);
* §2.2.1, left adjoints preserve colimits and right adjoints preserve limits:
  `preservesColimitsOfSize_of_adjunction`, `preservesLimitsOfSize_of_adjunction`;
* §4.1.1, colimits in functor ∞-categories are computed levelwise:
  `isColimit_iff_forall_isColimit_evalAt`, and limits exist levelwise: `hasLimitsOfSize_ihom`
  (the existence of colimits in (c) follows from the first in one term and is not restated);
* §6.6.3, restriction along a diagram has a right adjoint when the pointwise limits exist
  (`isLeftAdjoint_restriction`, the right Kan extension form);
* §6.6.5, restriction from the functors relatively right Kan extended from a full subcategory is a
  trivial Kan fibration onto the extendable lifting problems
  (`exists_trivialFibration_relRightKanExtendedFunctors`, the right Kan extension form);
* §8.1.3 and §8.3.1, the ∞-category of spaces has small limits and colimits:
  `hasLimitsOfSize_spaces`, `hasColimitsOfSize_spaces`;
* §9.1.2 and §9.2.1, the ∞-category of ∞-categories has small limits and colimits:
  `hasLimitsOfSize_catInfty`, `hasColimitsOfSize_catInfty`;
* §12.4.3, small colimits of spaces are strongly universal:
  `isColimitDiagram_iff_isCartesianTransformation_spaces`.

Headline theorems, or parts of them, that are not statable at the pins, and what each lacks:
* §1.1.2 (a) and (b): the oriented fiber product `C ×⃗_{Fun(K, C)} {u}` and the collapse map
  `Δ[1] × K → K◁` (InfinityCategoryFoundations §10.2.1, §10.3.1), through which a cone gives a
  natural transformation from a constant diagram, are not formed at the pins.
* §5.2.2 and §5.3.1 (final maps preserve and detect colimits; Theorem A): their form for the final
  maps of InfinityCategoryFoundations §9.3.1, defined through the contravariant model structure,
  has no carrier at the pins. Through Kerodon's right cofinal maps (Def. 7.2.1.1, expressible with
  `SSet.ihomOver` and `SSet.RightFibration`) and Tau Ceti's `SSet.IsFinal` they are statable, and
  for maps into an ∞-category they coincide with EnhancedDerivedSheaves §E0.4: its Theorem A,
  comparing `SSet.IsFinal` with Joyal's definition through right fibrations, and its colimit
  characterization; this file does not restate them.
* §6.6.3, the clause that the adjoint carries each diagram to a Kan extension along an arbitrary
  diagram `δ`: Kan extensions exhibited by a natural transformation `F ∘ δ → F₀` (Kerodon,
  Def. 7.3.1.2) are not formed at the pins, which have only Tau Ceti's pointwise cones of strict
  extensions (`SSet.comma.pointwiseCone`); along a full subcategory the description is the
  statement of §6.6.5 stated here.
* §8.1.3, §8.3.1, §9.1.2, §9.2.1 and §13.4.1, the descriptions of the limit and colimit of a
  diagram through the left or cocartesian fibration it classifies (sections, Kan replacement of
  the total space, cocartesian sections, localization at cocartesian edges): covariant transport
  representations (Straightening §4.2) are not at the pins; the existence of the limits and
  colimits is stated.
* §10.1.2, §10.1.4, §10.2.1 and §10.2.2 (homotopy limits and colimits of strict diagrams): the
  weighted nerve and the homotopy colimit `holim→` (CartesianFibrations §4.2.1, §4.2.11) are not
  at the pins.
* §11.2.1 (homotopy pullback squares of Kan complexes are the pullback squares of `𝒮`): homotopy
  pullback and pushout squares of Kan complexes (InfinityCategoryFoundations §2.1, §2.2) are not
  at the pins.
* §12.4.3 in `𝒮_{<λ}`: the ∞-categories of spaces of bounded size (Straightening §3.1.6) are not at
  the pins.
* §13.1.3 and §13.4.1 (functorial straightening; limits and colimits of `𝒬`): the universal
  cocartesian fibration `𝒬_• → 𝒬` and its morphism classifier (Straightening Layer 6) are not at
  the pins.
-/

@[expose] public section

noncomputable section

open CategoryTheory MonoidalCategory MonoidalClosed CartesianMonoidalCategory Limits Simplicial
  SSet

namespace TauCetiRoadmap.LimitsColimitsAndKanExtensions

universe w u

/-! ## Layer 1: Limits and colimits in an ∞-category -/

/-- 1.1.1. The diagonal `C → Fun(K, C)`, carrying an object of `C` to the constant diagram at it:
the map adjoint to the projection `K × C → C`. -/
def constDiagram (K C : SSet.{u}) : C ⟶ (ihom K).obj C :=
  curry (snd K C)

/-- 1.1.1 (Kerodon, Def. 7.1.1.1). A natural transformation `α : Y → u` from the constant diagram
at `Y` to a diagram `u : K → C`, an edge of `Fun(K, C)`, exhibits `Y` as a limit of `u`: for every
object `X`, the diagonal `Hom_C(X, Y) → Hom_{Fun(K, C)}(X, Y)` followed by composition with `α`
is a weak homotopy equivalence `Hom_C(X, Y) → Hom_{Fun(K, C)}(X, u)` of Kan complexes. The
composition is Tau Ceti's `SSet.mappingSpace.comp`, a chosen representative of the composition
law, unique up to homotopy. -/
def ExhibitsLimit {K C : SSet.{u}} [Quasicategory C] {Y : C _⦋0⦌} {u : K ⟶ C}
    (α : Edge ((constDiagram K C).app _ Y) ((ihomObj₀Equiv K C).symm u)) : Prop :=
  ∀ X : C _⦋0⦌, IsWeakHomotopyEquivalence
    (mappingSpace.map X Y (constDiagram K C) ≫
      lift (𝟙 _) (SSet.const (mappingSpace.obj₀Equiv.symm α)) ≫ mappingSpace.comp _ _ _)

/-- 1.1.2 (c) (Kerodon, Prop. 7.1.3.1, Cor. 7.1.3.2). For a diagram `u : K → C` in an
∞-category, an object `Y` is a limit of `u` in the morphism-space sense, that is some natural
transformation from the constant diagram at `Y` to `u` exhibits it as a limit, if and only if some
limit cone over `u` (a final vertex of the slice `C_{/u}`) has cone point `Y`. -/
theorem exists_exhibitsLimit_iff_exists_isLimit {K C : SSet.{u}} [Quasicategory C] (u : K ⟶ C)
    (Y : C _⦋0⦌) :
    (∃ α : Edge ((constDiagram K C).app _ Y) ((ihomObj₀Equiv K C).symm u), ExhibitsLimit α) ↔
      ∃ c : (slice u) _⦋0⦌, (slice.π u).app _ c = Y ∧ slice.IsLimit u c := by
  sorry

/-! ## Layer 2: Preservation, detection and creation of limits -/

/-- 2.2.1 (Kerodon, Cor. 7.1.4.28; HTT, Prop. 5.2.3.5). A functor of ∞-categories that is left
adjoint to some functor, in the homotopy 2-category of ∞-categories, preserves colimits indexed by
every simplicial set of the universe `w`. -/
theorem preservesColimitsOfSize_of_adjunction {C D : QCat.{max w u}} {F : C ⟶ D} {G : D ⟶ C}
    (adj : Bicategory.Adjunction F G) : PreservesColimitsOfSize.{w, u} F.hom := by
  sorry

/-- 2.2.1 (Kerodon, Cor. 7.1.4.28; HTT, Prop. 5.2.3.5). A functor of ∞-categories that is right
adjoint to some functor, in the homotopy 2-category of ∞-categories, preserves limits indexed by
every simplicial set of the universe `w`. -/
theorem preservesLimitsOfSize_of_adjunction {C D : QCat.{max w u}} {F : C ⟶ D} {G : D ⟶ C}
    (adj : Bicategory.Adjunction F G) : PreservesLimitsOfSize.{w, u} G.hom := by
  sorry

/-! ## Layer 3: Relative limits and colimits -/

/-- 3.2.1 (Kerodon, Def. 7.1.6.1, Prop. 7.1.5.16). A cone `σ : K◁ = Δ[0] ⋆ K → D` is a
`U`-limit diagram for `U : D → E`: the map `D_{/σ} → D_{/σ|K} ×_{E_{/U ∘ σ|K}} E_{/U ∘ σ}`
(`SSet.slice.restrictionMap`) is a trivial Kan fibration. For an inner fibration `U` of
∞-categories this map is a right fibration, and the condition is Kerodon's: `σ` is final relative
to the functor `D_{/σ|K} → E_{/U ∘ σ|K}`. For `U : D → Δ[0]` it says that `σ` is a limit diagram. -/
def IsRelLimitDiagram {K D E : SSet.{u}} (U : D ⟶ E) (σ : join Δ[0] K ⟶ D) : Prop :=
  (MorphismProperty.monomorphisms SSet.{u}).rlp (slice.restrictionMap (join.inr Δ[0] K) U σ)

/-! ## Layer 4: Colimits in functor ∞-categories, fiber products and sections -/

/-- 4.1.1. Evaluation `ev_b : Fun(B, C) → C` at a vertex `b` of `B`. -/
def evalAt {B C : SSet.{u}} (b : B _⦋0⦌) : (ihom B).obj C ⟶ C :=
  lift (SSet.const b) (𝟙 _) ≫ (ihom.ev B).app C

/-- 4.1.1 (c), the limit form (Kerodon, Prop. 7.1.8.2, dually; HTT, Cor. 5.1.2.3). If an
∞-category `C` has limits indexed by the simplicial sets of the universe `w`, then so does
`Fun(B, C)` for every simplicial set `B`. -/
theorem hasLimitsOfSize_ihom (B C : SSet.{max w u}) [Quasicategory C]
    [C.HasLimitsOfSize.{w, u}] : ((ihom B).obj C).HasLimitsOfSize.{w, u} := by
  sorry

/-- 4.1.1 (b) (Kerodon, Prop. 7.1.8.3). Let `C` be an ∞-category and `f : K → Fun(B, C)` a diagram
such that, for every vertex `b` of `B`, the diagram `ev_b ∘ f` has a colimit in `C`. Then `f` has
a colimit, and a cocone under `f` is a colimit cocone if and only if it is a levelwise colimit
cocone: its image under every evaluation `ev_b` is a colimit cocone. -/
theorem isColimit_iff_forall_isColimit_evalAt {K B C : SSet.{u}} [Quasicategory C]
    (f : K ⟶ (ihom B).obj C) (hf : ∀ b : B _⦋0⦌, ∃ c, coslice.IsColimit (f ≫ evalAt b) c) :
    (∃ c, coslice.IsColimit f c) ∧ ∀ c : (coslice f) _⦋0⦌, coslice.IsColimit f c ↔
      ∀ b : B _⦋0⦌, coslice.IsColimit (f ≫ evalAt b)
        ((coslice.map (𝟙 K) (evalAt b) (by simp) :
          coslice f ⟶ coslice (f ≫ evalAt b)).app _ c) := by
  sorry

/-! ## Layer 6: Kan extensions -/

/-- 6.6.3, the right Kan extension form (Kerodon, Cor. 7.3.6.4, dually; HTT, Prop. 4.3.3.7). Let
`C` and `D` be ∞-categories and `δ : K → C` a diagram such that, for every object `b` of `C`, the
∞-category `D` admits limits indexed by `K_{b/} = K ×_C C_{b/}` (Tau Ceti's `SSet.comma δ b`).
Then restriction along `δ`, the functor `Fun(C, D) → Fun(K, D)`, has a right adjoint in the
homotopy 2-category of ∞-categories. -/
theorem isLeftAdjoint_restriction {K C D : SSet.{u}} [Quasicategory C] [Quasicategory D]
    (δ : K ⟶ C) (hD : ∀ (b : C _⦋0⦌) (p : comma δ b ⟶ D), ∃ c, slice.IsLimit p c) :
    Bicategory.IsLeftAdjoint
      (ObjectProperty.homMk ((pre δ).app D) :
        (⟨(ihom C).obj D, inferInstance⟩ : QCat.{u}) ⟶ ⟨(ihom K).obj D, inferInstance⟩) := by
  sorry

/-- 6.6.5 (Kerodon, Def. 7.3.3.1, dually). For the full subcategory `C₀ ⊆ C` on the vertices
satisfying `P` and a functor `U : D → E`, the full subcategory `Fun′(C, D)` of `Fun(C, D)` on the
functors `F` that are `U`-right Kan extended from `C₀`: at every object `b` of `C`, the composite
of the tautological cone `(C₀ ×_C C_{b/})◁ → C` (`SSet.comma.coneMap`) with `F` is a `U`-limit
diagram. -/
def relRightKanExtendedFunctors {C D E : SSet.{u}} (P : C _⦋0⦌ → Prop) (U : D ⟶ E) :
    ((ihom C).obj D).Subcomplex :=
  ((ihom C).obj D).fullEnhancedSubcategory fun v ↦
    ∀ b : C _⦋0⦌, IsRelLimitDiagram U
      (comma.coneMap (C.fullEnhancedSubcategory P).ι b ≫ ihomObj₀Equiv C D v)

/-- 6.6.5. For the full subcategory `C₀ ⊆ C` on `P` and `U : D → E`, the map
`Fun(C, D) → Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)` given by restriction to `C₀` and
postcomposition with `U`. -/
def restrictionToPullback {C D E : SSet.{u}} (P : C _⦋0⦌ → Prop) (U : D ⟶ E) :
    (ihom C).obj D ⟶ pullback ((ihom (C.fullEnhancedSubcategory P : SSet.{u})).map U)
      ((pre (C.fullEnhancedSubcategory P).ι).app E) :=
  pullback.lift ((pre (C.fullEnhancedSubcategory P).ι).app D) ((ihom C).map U)
    ((pre (C.fullEnhancedSubcategory P).ι).naturality U).symm

/-- 6.6.5 (Kerodon, Thm 7.3.6.14, dually). The full subcategory `B` of
`Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)` on the lifting problems `(F₀, G)` such that, for every object
`b` of `C`, the induced lifting problem from `C₀ ×_C C_{b/} → C₀ → D` over the cone
`(C₀ ×_C C_{b/})◁ → C → E` has a solution that is a `U`-limit diagram. -/
def relRightKanExtendable {C D E : SSet.{u}} (P : C _⦋0⦌ → Prop) (U : D ⟶ E) :
    (pullback ((ihom (C.fullEnhancedSubcategory P : SSet.{u})).map U)
      ((pre (C.fullEnhancedSubcategory P).ι).app E)).Subcomplex :=
  SSet.fullEnhancedSubcategory (pullback ((ihom (C.fullEnhancedSubcategory P : SSet.{u})).map U)
      ((pre (C.fullEnhancedSubcategory P).ι).app E)) fun x ↦
    ∀ b : C _⦋0⦌, ∃ σ : join Δ[0] (comma (C.fullEnhancedSubcategory P).ι b) ⟶ D,
      join.inr _ _ ≫ σ = comma.π _ b ≫ ihomObj₀Equiv _ D ((pullback.fst
        ((ihom (C.fullEnhancedSubcategory P : SSet.{u})).map U)
        ((pre (C.fullEnhancedSubcategory P).ι).app E)).app _ x) ∧
      σ ≫ U = comma.coneMap _ b ≫ ihomObj₀Equiv C E ((pullback.snd
        ((ihom (C.fullEnhancedSubcategory P : SSet.{u})).map U)
        ((pre (C.fullEnhancedSubcategory P).ι).app E)).app _ x) ∧
      IsRelLimitDiagram U σ

/-- 6.6.5, the right Kan extension form (Kerodon, Thm 7.3.6.14 and Cor. 7.3.6.15, dually; HTT,
Prop. 4.3.2.15). Let `C` be an ∞-category, `C₀ ⊆ C` the full subcategory on the vertices satisfying
`P`, and `U : D → E` an isofibration of ∞-categories (Tau Ceti's `SSet.CategoricalFibration`).
Restriction maps the functors `U`-right Kan extended from `C₀` into the extendable lifting
problems, and the induced map `Fun′(C, D) → B` is a trivial Kan fibration. For `E = Δ[0]` this
says that restriction from the functors right Kan extended from `C₀` to the functors `C₀ → D`
whose diagrams `C₀ ×_C C_{b/} → D` have limits is a trivial Kan fibration. -/
theorem exists_trivialFibration_relRightKanExtendedFunctors {C D E : SSet.{u}} [Quasicategory C]
    [Quasicategory D] [Quasicategory E] (P : C _⦋0⦌ → Prop) (U : D ⟶ E)
    [CategoricalFibration U] :
    ∃ h : (relRightKanExtendedFunctors P U : SSet.{u}) ⟶ (relRightKanExtendable P U : SSet.{u}),
      h ≫ (relRightKanExtendable P U).ι =
          (relRightKanExtendedFunctors P U).ι ≫ restrictionToPullback P U ∧
        (MorphismProperty.monomorphisms SSet.{u}).rlp h := by
  sorry

/-! ## Layer 8: Limits and colimits of spaces -/

/-- 8.1.3 (Kerodon, Cor. 7.4.1.7). The ∞-category of spaces has small limits: every diagram
indexed by a simplicial set of the universe `u` has a limit in `SSet.spaces`. -/
theorem hasLimitsOfSize_spaces : SSet.HasLimitsOfSize.{u, u + 1} SSet.spaces.{u} := by
  sorry

/-- 8.3.1 (Kerodon, Cor. 7.4.3.3). The ∞-category of spaces has small colimits: every diagram
indexed by a simplicial set of the universe `u` has a colimit in `SSet.spaces`. -/
theorem hasColimitsOfSize_spaces : SSet.HasColimitsOfSize.{u, u + 1} SSet.spaces.{u} := by
  sorry

/-! ## Layer 9: Limits and colimits of ∞-categories -/

/-- 9.1.2 (Kerodon, Cor. 7.4.4.3). The ∞-category of small ∞-categories has small limits: every
diagram indexed by a simplicial set of the universe `u` has a limit in `SSet.catInfty`. -/
theorem hasLimitsOfSize_catInfty : SSet.HasLimitsOfSize.{u, u + 1} SSet.catInfty.{u} := by
  sorry

/-- 9.2.1 (Kerodon, Cor. 7.4.5.3). The ∞-category of small ∞-categories has small colimits: every
diagram indexed by a simplicial set of the universe `u` has a colimit in `SSet.catInfty`. -/
theorem hasColimitsOfSize_catInfty : SSet.HasColimitsOfSize.{u, u + 1} SSet.catInfty.{u} := by
  sorry

/-! ## Layer 12: Universality of colimits and descent -/

/-- 12.4.3. A map `F : K▷ = K ⋆ Δ[0] → C` is a colimit diagram: as a cocone under its restriction
to `K`, it is a colimit cocone. -/
def IsColimitDiagram {K C : SSet.{u}} (F : join K Δ[0] ⟶ C) : Prop :=
  coslice.IsColimit (join.inl K Δ[0] ≫ F) (coslice.objEquiv.symm ⟨F, rfl⟩)

/-- 12.1.1 (Kerodon, Def. 7.7.1.1). A natural transformation `γ : G → F` of diagrams `K → C`,
given as a map `Δ[1] × K → C` with `γ|{0} × K = G` and `γ|{1} × K = F`, is cartesian: for every
edge `e : x → y` of `K`, the square `Δ[1] × Δ[1] → C` it gives, with cone point `G(x)` over the
cospan `F(x) → F(y) ← G(y)`, is a pullback square (`SSet.IsPullbackSquare`). -/
def IsCartesianTransformation {K C : SSet.{u}} (γ : Δ[1] ⊗ K ⟶ C) : Prop :=
  ∀ e : Δ[1] ⟶ K, IsPullbackSquare (Δ[1] ◁ e ≫ γ)

/-- 12.1.1. The inclusion `X ≅ {i} × X ⊆ Δ[1] × X` at the vertex `i` of `Δ[1]`, along which a
natural transformation `Δ[1] × X → C` restricts to its source (`i = 0`) and target (`i = 1`). -/
def atVertex {X : SSet.{u}} (i : Fin 2) : X ⟶ Δ[1] ⊗ X :=
  lift (SSet.const (stdSimplex.const 1 i _)) (𝟙 X)

/-- 12.4.3 (Kerodon, Thm 7.7.0.4, Thm 7.7.6.1; HTT, Thm 6.1.3.9 (4) with Lemma 6.1.3.14). Small
colimits of spaces are strongly universal. Let `K` be a small simplicial set and `γ : G → F` a
natural transformation of diagrams `K▷ → SSet.spaces` whose target `F` is a colimit diagram and
whose restriction to `K` is cartesian. Then the source `G` is a colimit diagram if and only if `γ`
is cartesian. -/
theorem isColimitDiagram_iff_isCartesianTransformation_spaces {K : SSet.{u}}
    (γ : Δ[1] ⊗ join (uliftFunctor.{u + 1}.obj K) Δ[0] ⟶ spaces.{u})
    (hF : IsColimitDiagram (atVertex 1 ≫ γ))
    (hγ : IsCartesianTransformation (Δ[1] ◁ join.inl _ _ ≫ γ)) :
    IsColimitDiagram (atVertex 0 ≫ γ) ↔ IsCartesianTransformation γ := by
  sorry

end TauCetiRoadmap.LimitsColimitsAndKanExtensions
