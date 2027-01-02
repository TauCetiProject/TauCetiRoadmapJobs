module

public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.Algebra.Algebra.Hom.Rat
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.NumberTheory.Padics.Complex
public import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.NumberField

import Mathlib.Tactic.Abel

/-!
# Elliptic curve torsor points: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the roadmap's headline theorems that are statable at the pins,
together with the simple definitions their statements need. Every definition has a real body.

Stated here, for a Weierstrass curve `W` over `ℚ` with nonzero discriminant and the twists of
Mathlib's complex points `W(ℂ)` (README 4.15(d): a cocycle on the field automorphisms of `ℂ`
with algebraic values, trivial on the fixer of a number field, with a centre at every field
isomorphism `ℂ ≃ ℂ_p` and admitting a real point):

* *Ш inside classes of twists* (README 4.16(i)): there is an injective additive map from Tau
  Ceti's Tate–Shafarevich group `WeierstrassCurve.sha W` to the group of classes whose image is the
  set of classes of twists of `W(ℂ)` (`exists_addMonoidHom_sha_twistClasses`);
* *bounded periods* (README 4.17(e)): for `m ≥ 1` the classes `x` of twists of `W(ℂ)` with
  `m • x = 0` are finitely many (`finite_twistClasses_nsmul_eq_zero`);
* *reduction to unbounded periods* (README 4.17(e)): if for some `N` no twist of `W(ℂ)` of period
  `m ≥ N` is killed by `m`, then `WeierstrassCurve.sha W` is finite
  (`finite_sha_of_not_killedBy_period`).

Not stated here:

* the same headlines on a metrized theta model `E` (README 4.16(d)–(e), 4.17(c)–(d)): the
  metrized theta model, its torus `T²` with the action of the automorphisms of `ℂ`, the places of
  `ℂ` with their metrics, and the group `Class(E)` are the objects of EllipticCurveEnvironments
  (its sections 3.10 and 4.11), which are not in Mathlib or Tau Ceti at the pins; through a frame
  (README 4.15(b), (d)) the statements above are their transport to `W(ℂ)`;
* the injectivity of the map `λ_j` from `H¹(ℚ, W(ℚ̄))` to `Class(E)` for every embedding
  `j : ℚ̄ → ℂ` (README 4.16(d)): besides `E`, it needs the group `H¹(ℚ, W(ℚ̄))` of locally constant
  cocycles and the restriction of automorphisms of `ℂ` to the image of `j`, constructions that the
  README states and the pins lack.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.EllipticCurveTorsorPoints

/-- The complex points `W(ℂ)` of a Weierstrass curve `W` over `ℚ`: Mathlib's group of
nonsingular points of `W` over `ℂ`, the point at infinity included (README 4.15(d)). -/
abbrev ComplexPoint (W : WeierstrassCurve ℚ) : Type :=
  (WeierstrassCurve.Affine.baseChange W.toAffine ℂ).Point

/-- The action of a field automorphism `g` of `ℂ` on `W(ℂ)`: the additive map applying `g` to the
coordinates (README 4.15(d)). -/
def autAct (W : WeierstrassCurve ℚ) (g : ℂ ≃+* ℂ) : ComplexPoint W →+ ComplexPoint W :=
  WeierstrassCurve.Affine.Point.map (W' := W.toAffine) (S := ℚ)
    (RingHom.toRatAlgHom (g : ℂ →+* ℂ))

/-- A point of `W(ℂ)` is algebraic if it is the point at infinity or both of its coordinates are
algebraic over `ℚ` (README 4.15(d)). -/
def IsAlgebraicPoint {W : WeierstrassCurve ℚ} : ComplexPoint W → Prop
  | .zero => True
  | .some x y _ => IsAlgebraic ℚ x ∧ IsAlgebraic ℚ y

/-- A twist of `W(ℂ)` (README 4.15(d), after README 3.6(a)): a cocycle `c` on the field
automorphisms of `ℂ` for their action on `W(ℂ)`, with algebraic values and vanishing on the
automorphisms fixing some number field; for every prime `p` and every field isomorphism
`e : ℂ ≃ ℂ_p` a centre `ctr p e` satisfying the first law `g·ctr(e ∘ g) + c(g) = ctr(e)` for every
`g` and the second law `g·ctr(e) + c(g) = ctr(e)` for every `g` fixing the copy `e⁻¹(ℚ_p)` of
`ℚ_p` in `ℂ`; and the condition that some real point exists. Here `h.trans g` is `g ∘ h`. -/
structure Twist (W : WeierstrassCurve ℚ) where
  /-- The cocycle `c`. -/
  coc : (ℂ ≃+* ℂ) → ComplexPoint W
  /-- The cocycle law `c(g ∘ h) = c(g) + g·c(h)`. -/
  coc_trans : ∀ g h : ℂ ≃+* ℂ, coc (h.trans g) = coc g + autAct W g (coc h)
  /-- The values of the cocycle are algebraic points. -/
  isAlgebraicPoint_coc : ∀ g : ℂ ≃+* ℂ, IsAlgebraicPoint (coc g)
  /-- The cocycle vanishes on the automorphisms fixing some number field `K_T ⊆ ℂ`. -/
  exists_numberField : ∃ K : IntermediateField ℚ ℂ, FiniteDimensional ℚ K ∧
    ∀ g : ℂ ≃+* ℂ, (∀ z ∈ K, g z = z) → coc g = 0
  /-- The centre at a field isomorphism `e : ℂ ≃ ℂ_p`. -/
  ctr : ∀ (p : ℕ) [Fact p.Prime], (ℂ ≃+* ℂ_[p]) → ComplexPoint W
  /-- The first law of the centres: `g·ctr(e ∘ g) + c(g) = ctr(e)`. -/
  ctr_trans : ∀ (p : ℕ) [Fact p.Prime] (e : ℂ ≃+* ℂ_[p]) (g : ℂ ≃+* ℂ),
    autAct W g (ctr p (g.trans e)) + coc g = ctr p e
  /-- The second law of the centres: `g·ctr(e) + c(g) = ctr(e)` when `g` fixes `e⁻¹(ℚ_p)`. -/
  ctr_fixed : ∀ (p : ℕ) [Fact p.Prime] (e : ℂ ≃+* ℂ_[p]) (g : ℂ ≃+* ℂ),
    (∀ x : ℚ_[p], g (e.symm (algebraMap ℚ_[p] ℂ_[p] x)) = e.symm (algebraMap ℚ_[p] ℂ_[p] x)) →
    autAct W g (ctr p e) + coc g = ctr p e
  /-- Some real point exists: `g·P + c(g) = P` for every `g` fixing `ℝ` pointwise. -/
  exists_realPoint : ∃ P : ComplexPoint W, ∀ g : ℂ ≃+* ℂ, (∀ r : ℝ, g r = r) →
    autAct W g P + coc g = P

/-- The boundary `∂Q : g ↦ g·Q − Q` of a point `Q` of `W(ℂ)`, as an additive map into the maps
from the automorphisms of `ℂ` to `W(ℂ)` (README 4.15(d)). -/
def boundary (W : WeierstrassCurve ℚ) : ComplexPoint W →+ ((ℂ ≃+* ℂ) → ComplexPoint W) where
  toFun Q g := autAct W g Q - Q
  map_zero' := by funext g; simp
  map_add' P Q := by funext g; simp only [map_add, Pi.add_apply]; abel

/-- The group `Class(W)` of all maps from the automorphisms of `ℂ` to `W(ℂ)` modulo boundaries
(README 4.15(d), after README 4.14(a)). -/
abbrev TwistClassGroup (W : WeierstrassCurve ℚ) : Type :=
  ((ℂ ≃+* ℂ) → ComplexPoint W) ⧸ (boundary W).range

/-- The class of a twist: the class of its cocycle in `Class(W)` (README 4.15(d)). -/
def Twist.cls {W : WeierstrassCurve ℚ} (T : Twist W) : TwistClassGroup W :=
  QuotientAddGroup.mk T.coc

/-- A twist is killed by `m` if `m • c(g) = 0` for every automorphism `g` (README 4.15(d)). -/
def Twist.KilledBy {W : WeierstrassCurve ℚ} (T : Twist W) (m : ℕ) : Prop :=
  ∀ g : ℂ ≃+* ℂ, m • T.coc g = 0

/-- The action is a left action, the convention of the cocycle law: `autAct` along `g ∘ h` is
`autAct` along `g` after `autAct` along `h`. -/
example (W : WeierstrassCurve ℚ) (g h : ℂ ≃+* ℂ) (P : ComplexPoint W) :
    autAct W (h.trans g) P = autAct W g (autAct W h P) := by
  cases P <;> rfl

/-- Twists exist: the trivial twist, with cocycle `0`, all centres `0` and the real point `0`. -/
example (W : WeierstrassCurve ℚ) : Nonempty (Twist W) :=
  ⟨{ coc := 0
     coc_trans := fun g h => by simp
     isAlgebraicPoint_coc := fun g => trivial
     exists_numberField := ⟨⊥, inferInstance, fun g _ => rfl⟩
     ctr := fun _ _ _ => 0
     ctr_trans := fun p _ e g => by simp
     ctr_fixed := fun p _ e g _ => by simp
     exists_realPoint := ⟨0, fun g _ => by simp⟩ }⟩

/-- **Ш inside classes of twists** (README 4.16(i)). For a Weierstrass curve `W` over `ℚ` with
nonzero discriminant, there is an injective additive map from Tau Ceti's Tate–Shafarevich group
`WeierstrassCurve.sha W` to the group `Class(W)` whose image is the set of classes of twists of
`W(ℂ)`; so that set is a subgroup, isomorphic to `WeierstrassCurve.sha W` as a group. Route: a
frame of `W` on a metrized theta model (README 4.15(b)), the injective additive map from
`Ш_loc(W/ℚ)` onto the classes of twists of the model (README 4.16(c), (d), (f)), the group
isomorphism of classes along the frame (README 4.15(d)) and the group isomorphism of
`WeierstrassCurve.sha W` with `Ш_loc(W/ℚ)` (README 4.16(g)). -/
theorem exists_addMonoidHom_sha_twistClasses (W : WeierstrassCurve ℚ) [W.IsElliptic] :
    ∃ f : W.sha →+ TwistClassGroup W,
      Function.Injective f ∧ Set.range f = Set.range (Twist.cls (W := W)) := sorry

/-- **Bounded periods** (README 4.17(e)). For a Weierstrass curve `W` over `ℚ` with nonzero
discriminant and `m ≥ 1`, the classes `x` of twists of `W(ℂ)` with `m • x = 0` are finitely many.
Route: README 4.17(c) on a metrized theta model carrying a frame of `W`, through README 4.15(d). -/
theorem finite_twistClasses_nsmul_eq_zero (W : WeierstrassCurve ℚ) [W.IsElliptic] {m : ℕ}
    (hm : 1 ≤ m) :
    {x : TwistClassGroup W | x ∈ Set.range (Twist.cls (W := W)) ∧ m • x = 0}.Finite := sorry

/-- **Reduction to unbounded periods** (README 4.17(e)). For a Weierstrass curve `W` over `ℚ` with
nonzero discriminant: if there is `N` such that for every `m ≥ N` no twist of `W(ℂ)` whose class
has additive order `m` is killed by `m`, then Tau Ceti's Tate–Shafarevich group
`WeierstrassCurve.sha W` is finite. Route: README 4.14(d), 4.17(c) and 4.16(d), (g), through a
frame (README 4.15(b), (d)). -/
theorem finite_sha_of_not_killedBy_period (W : WeierstrassCurve ℚ) [W.IsElliptic]
    (h : ∃ N : ℕ, ∀ m ≥ N, ∀ T : Twist W, addOrderOf T.cls = m → ¬ T.KilledBy m) :
    Finite W.sha := sorry

end TauCetiRoadmap.EllipticCurveTorsorPoints
