module

public import Mathlib.Order.Lattice.Congruence
public import Mathlib.Algebra.Order.Group.Defs

/-!
# Vertical flux reduction: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the README that are statable at the
pins.

Stated here: the lattice form of what a strictification identifies (README 0.14). For a map `φ`
between lattices that keeps meets and carries a modular function `ℓ` to a modular, strictly
increasing function `w` (both with values in a linearly ordered abelian group), `φ a ≤ φ b`
holds exactly when `ℓ (a ⊓ b) = ℓ a` (`meetMap_le_iff`), `φ` keeps joins (`meetMap_map_sup`),
`φ a = φ b` holds exactly when `2 • ℓ (a ⊔ b) - ℓ a - ℓ b = 0` (`meetMap_eq_iff`), and `φ` is a
lattice homomorphism whose kernel congruence relates exactly the pairs at rank distance zero
(`exists_latticeHom_ker_iff`).

Not statable at the pins (each needs carriers that neither Mathlib nor Tau Ceti has):

* *The strictification theorem* (README 3.7(c), proved in 5.13(c)): every plate on an object of
  a length category at a scale has a strictification. It lacks the bounded universe, transfer,
  probes and legality (HyperfiniteLengthCategories), scales and the residue fields `R_D`
  (HyperfiniteLengthCategoriesPartII), length categories at a scale with their signatures,
  zones, cuts and hyperfinite products (HyperfiniteLengthCategoriesPartIII), and powers of
  objects (ExtractionOfGaussianFlags); plates and strictifications are structures over these.
* *What a strictification identifies* (README 3.7(d)), in its form for tight cuts and zones:
  the same carriers; its lattice form is stated here.
* *The prices of a plate form a motor whose model is a strictification* (README 4.12 and
  5.13(c)): besides the carriers above, it lacks the alphabets, budgets, markets, layouts,
  motors, cards and the model of a motor (GlobalAndLocalRegistersPartII).
* *The action of moderate hyperintegers and integer matrices* (README 1.1): it lacks the
  moderate hyperintegers at a scale, hyperfinite sums and the maps of a length category.
* *Length functions on a strict calculus* (README 0.15): it lacks the strict submodule calculi
  of DimensionModulesAndDefinableSubspaces.
-/

@[expose] public section

namespace TauCetiRoadmap.VerticalFluxReduction

universe u v w

/-! ## Layer 0: meet-preserving maps of valued lattices -/

/-- README 0.14(b): let `φ : L → M` keep meets, and let `w : M → Γ` be strictly increasing with
`w ∘ φ = ℓ`, for a linearly ordered abelian group `Γ`. Then `φ a ≤ φ b` holds exactly when
`ℓ (a ⊓ b) = ℓ a`. Written here; the case of tight cuts and zones is the route of OAI26lib,
ER/PlateBuild/Distance.lean (`zone_le`). -/
theorem meetMap_le_iff {L : Type u} {M : Type v} {Γ : Type w} [Lattice L] [Lattice M]
    [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]
    (ℓ : L → Γ) (w : M → Γ) (φ : InfHom L M) (hw : StrictMono w)
    (hφ : ∀ a, w (φ a) = ℓ a) (a b : L) :
    φ a ≤ φ b ↔ ℓ (a ⊓ b) = ℓ a := by
  sorry

/-- README 0.14(c): let `ℓ : L → Γ` satisfy the modular law, let `w : M → Γ` be modular and
strictly increasing, and let `φ : L → M` keep meets with `w ∘ φ = ℓ`. Then `φ` keeps joins. -/
theorem meetMap_map_sup {L : Type u} {M : Type v} {Γ : Type w} [Lattice L] [Lattice M]
    [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]
    (ℓ : L → Γ) (w : M → Γ) (φ : InfHom L M)
    (hℓ : ∀ a b, ℓ (a ⊔ b) + ℓ (a ⊓ b) = ℓ a + ℓ b)
    (hwmod : ∀ x y, w (x ⊔ y) + w (x ⊓ y) = w x + w y) (hw : StrictMono w)
    (hφ : ∀ a, w (φ a) = ℓ a) (a b : L) :
    φ (a ⊔ b) = φ a ⊔ φ b := by
  sorry

/-- README 0.14(d): let `ℓ : L → Γ` satisfy the modular law, let `w : M → Γ` be strictly
increasing, and let `φ : L → M` keep meets with `w ∘ φ = ℓ`. Then `φ a = φ b` holds exactly when
`2ℓ(a ⊔ b) − ℓ(a) − ℓ(b) = 0`, the form in which README 3.7(d) states what a strictification
identifies. -/
theorem meetMap_eq_iff {L : Type u} {M : Type v} {Γ : Type w} [Lattice L] [Lattice M]
    [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]
    (ℓ : L → Γ) (w : M → Γ) (φ : InfHom L M)
    (hℓ : ∀ a b, ℓ (a ⊔ b) + ℓ (a ⊓ b) = ℓ a + ℓ b) (hw : StrictMono w)
    (hφ : ∀ a, w (φ a) = ℓ a) (a b : L) :
    φ a = φ b ↔ 2 • ℓ (a ⊔ b) - ℓ a - ℓ b = 0 := by
  sorry

/-- README 0.14(e): under the hypotheses of `meetMap_map_sup`, `φ` is a lattice homomorphism,
and its kernel congruence (Mathlib `LatticeCon.ker`) relates exactly the pairs `a, b` at rank
distance zero, `ℓ (a ⊔ b) - ℓ (a ⊓ b) = 0`. -/
theorem exists_latticeHom_ker_iff {L : Type u} {M : Type v} {Γ : Type w} [Lattice L]
    [Lattice M] [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]
    (ℓ : L → Γ) (w : M → Γ) (φ : InfHom L M)
    (hℓ : ∀ a b, ℓ (a ⊔ b) + ℓ (a ⊓ b) = ℓ a + ℓ b)
    (hwmod : ∀ x y, w (x ⊔ y) + w (x ⊓ y) = w x + w y) (hw : StrictMono w)
    (hφ : ∀ a, w (φ a) = ℓ a) :
    ∃ f : LatticeHom L M, ⇑f = ⇑φ ∧
      ∀ a b, (LatticeCon.ker f).r a b ↔ ℓ (a ⊔ b) - ℓ (a ⊓ b) = 0 := by
  sorry

end TauCetiRoadmap.VerticalFluxReduction
