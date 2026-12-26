module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Interpolation at retained places: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the two definitions they need.

Stated here:

* the counting bounds for integer boxes (README 2.7(b)): an injective map from a finite nonempty
  type `α` into `ℤ^I`, `I` finite, whose coordinates differ by less than `e^x`, has
  `log #α ≤ #I · log side(x)` with `side(x) = ⌈e^x⌉` (`side`, `log_card_le_mul_log_side`); one
  whose coordinates are at most `e^x` in absolute value, with `x ≥ 0`, has
  `log #α ≤ #I · (x + 2)` (`log_card_le_mul_add_two`);
* the separation of granules (README 2.11(a)): for `m > 0`, two integers at distance less than
  `e^b` that are congruent modulo `m` and have the same chunk `⌊n/m⌋` modulo `side(b − log m)`
  are equal (`chunk`, `eq_of_chunk_eq_of_modEq`);
* the finiteness of codes of bounded volume (README 6.20(a)): over a finite type of colours with
  positive masses, the codes (a length `n` and a colouring of `Fin n`) of volume at most `x` are
  finitely many (`finite_setOf_codeVolume_le`).

Not statable at the pins:

* the entropy ceiling of tagged trimmed signals (README 2.9(b)) and the masked cap and the coat
  (README 2.10(b)–(c));
* the direct load and the spin (README 3.12(d), 3.13(b));
* the dial of a wise restriction system, a radial view whose rank at a notch is the dimension of
  the part below it, with the rank of its slices at constant fine-length density (README
  4.15(b)–(c));
* the value of a letter, the discount and the price of a mesh coupon (README 5.18(b), 5.19,
  5.22);
* the product of a small legal family of ores (README 6.21(a)).

Each of these is about setups of desks with their flows, entropies, tags and packet estimates
(PressureLawsAndTaggedPackets and its Parts), prisms and their Witt-vector worlds
(PressureLawsAndTaggedPacketsPartIII), kits, stamps, slots and radial views
(RestrictionSpacesOfStations), lattices of a prism (RestrictionSpacesOfStationsPartIV), meshes,
lands and berths (RestrictionSpacesOfStationsPartV), length categories at a scale
(HyperfiniteLengthCategoriesPartIII), or registers and ores (GlobalAndLocalRegisters); neither
Mathlib nor Tau Ceti has these carriers at the pins, and this file imports no roadmap's file.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.InterpolationAtRetainedPlaces

/-! ## Layer 2: packet operations and entropy bounds -/

/-- README 2.7: the side `side(x) = ⌈e^x⌉ ∈ ℕ` of the integer box of width `x`, the box `X(x)`
being `{0, …, side(x) − 1} ⊆ ℤ`. It is at least `1` for every real `x`. -/
def side (x : ℝ) : ℕ := ⌈Real.exp x⌉₊

/-- README 2.7(b), first bound: if `I` is finite, `α` is finite and nonempty and `f : α → ℤ^I`
is injective with `|f(a)_i − f(b)_i| < e^x` for all `a`, `b` and `i`, then
`log #α ≤ #I · log side(x)`. Reduction modulo `side(x)` is injective on each coordinate. -/
theorem log_card_le_mul_log_side {I α : Type*} [Fintype I] [Fintype α] [Nonempty α]
    (f : α → I → ℤ) (hf : Function.Injective f) (x : ℝ)
    (hx : ∀ a b i, |((f a i - f b i : ℤ) : ℝ)| < Real.exp x) :
    Real.log (Fintype.card α) ≤ Fintype.card I * Real.log (side x) := by
  sorry

/-- README 2.7(b), second bound: if `I` is finite, `α` is finite and nonempty, `x ≥ 0` and
`f : α → ℤ^I` is injective with `|f(a)_i| ≤ e^x` for all `a` and `i`, then
`log #α ≤ #I · (x + 2)`. -/
theorem log_card_le_mul_add_two {I α : Type*} [Fintype I] [Fintype α] [Nonempty α]
    (f : α → I → ℤ) (hf : Function.Injective f) {x : ℝ} (hx₀ : 0 ≤ x)
    (hx : ∀ a i, |((f a i : ℤ) : ℝ)| ≤ Real.exp x) :
    Real.log (Fintype.card α) ≤ Fintype.card I * (x + 2) := by
  sorry

/-- README 2.11(a): the chunk `chunk(m, b, n)` of an integer `n` is `⌊n/m⌋` read in
`ℤ/side(b − log m)`; integer division by `m = 0` gives `0`. -/
def chunk (m : ℕ) (b : ℝ) (n : ℤ) : ZMod (side (b - Real.log m)) :=
  ((n / (m : ℤ) : ℤ) : ZMod (side (b - Real.log m)))

/-- README 2.11(a), separation of granules: for `m > 0`, integers `i` and `j` with
`|i − j| < e^b`, the same chunk and `i ≡ j mod m` are equal. -/
theorem eq_of_chunk_eq_of_modEq {m : ℕ} (hm : 0 < m) {b : ℝ} {i j : ℤ}
    (hdist : |((i - j : ℤ) : ℝ)| < Real.exp b) (hchunk : chunk m b i = chunk m b j)
    (hmod : i ≡ j [ZMOD (m : ℤ)]) : i = j := by
  sorry

/-! ## Layer 6: rich palettes and product ores -/

/-- README 6.20(a): over a finite type `C` of colours whose masses are all positive, the codes
(a length `n` with a colouring `Fin n → C`) whose volume, the sum of the masses of their slots, is
at most `x` are finitely many. Codes and volumes are those of a grid of
SimultaneousFeasibilityOfPrices, written out here. -/
theorem finite_setOf_codeVolume_le {C : Type*} [Finite C] (mass : C → ℝ)
    (hmass : ∀ c, 0 < mass c) (x : ℝ) :
    {code : Σ n : ℕ, Fin n → C | ∑ i, mass (code.2 i) ≤ x}.Finite := by
  sorry

end TauCetiRoadmap.InterpolationAtRetainedPlaces

