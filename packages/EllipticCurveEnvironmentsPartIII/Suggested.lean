module

public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.NumberTheory.Padics.Complex
public import TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass

/-!
# Elliptic curve environments, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the roadmap's headline theorems that are statable at the pins,
together with the two simple definitions their statements need. Every definition has a real body.

Stated here:

* the local parameter over a nonarchimedean field (README 1.1a): for a field `K` with a
  nonarchimedean absolute value `|·|`, coefficients with `|a|, |b| ≤ 1` and Mathlib's
  points of `y² = x³ + ax + b` over `K` (Tau Ceti's `WeierstrassCurve.shortCurve`), with the disc
  function `ρ(P) = max(1, |x(P)|)^(−1/2)` (`discRadius`) and the local parameter `t = x/y`
  (`localParam`):
  - `|t(P)| = ρ(P)` whenever `ρ(P) < 1` (`abs_localParam_eq_discRadius`, 1.1a(a));
  - the additivity defect `|t(P) + t(Q) − t(P + Q)| ≤ r⁵` when `ρ(P), ρ(Q) ≤ r < 1`
    (`abs_localParam_add_sub_le`, 1.1a(b));
  - the exact scaling `ρ(nP) = |n|·ρ(P)` whenever `ρ(P)⁴ < |n|` (`discRadius_nsmul_eq`, 1.1a(d));
  - the separation of torsion: for a prime `p` with `|p| < 1`, `|p| ≤ ρ(P)⁴` for every nonzero `P`
    of finite order (`abs_prime_le_discRadius_pow_four`, 1.1a(f));
* the coefficient bound at the places of `ℂ` (README 1.4(a)): if `Σ_i c_i z^(e_i)`, with exponents
  distinct on the finite index set, has absolute value at most `A` on the circle `|z|_w = |x|_w`,
  then `|c_i x^(e_i)|_w ≤ A` for every `i`, at an archimedean place (an automorphism `g` of `ℂ`,
  `norm_coeff_mul_pow_le_of_complexAut`) and at a place over a prime `p` (a field isomorphism
  `g : ℂ → ℂ_p`, `norm_coeff_mul_pow_le_of_padicComplex`).

Not statable at the pins:

* the local parameter on a theta model at a place over a prime (README 1.1): theta models
  (EllipticCurveEnvironments §3.10(c)) and the disc function of a theta model
  (EllipticCurveEnvironmentsPartII §2.7) are not carriers of Mathlib or Tau Ceti. Through the group
  isomorphism of the real torus onto the complex points of `y² = x³ + ax + b`, it is the case
  `K = ℂ`, `|·| = |·|_w` of the statements on `discRadius` and `localParam` below.
* the sampling bound (README 1.2(b)): it needs metrized theta models (EllipticCurveEnvironments
  §4.11(c)), the spaces of theta sections `S(d, z)` (EllipticCurveEnvironments §2.5) and the weights
  and slack of EllipticCurveEnvironmentsPartII §§4.14–4.15, none of which is at the pins.
* environments for every elliptic curve over `ℚ` (README 4.17(c)): it needs Hamel projections,
  environments and their angles, and the existence statement taken as its hypothesis
  (EllipticCurveEnvironments §§1.3(a), 4.13(c), 4.14(a) and 4.14(d)), none of which is at the pins.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.EllipticCurveEnvironmentsPartIII

open WeierstrassCurve

/-! ## Layer 1: local analysis at a place -/

section LocalParameter

variable {K : Type*} [Field K] [DecidableEq K]

/-- README 1.1a: the disc function of `y² = x³ + ax + b` over a field with an absolute value `v`:
`ρ(0) = 0` at the point at infinity and `ρ(P) = max(1, v(x(P)))^(−1/2)` at an affine point
(EllipticCurveEnvironmentsPartII §2.7a). -/
def discRadius (v : AbsoluteValue K ℝ) {a b : K} : (shortCurve a b).toAffine.Point → ℝ
  | .zero => 0
  | .some x _ _ => (Real.sqrt (max 1 (v x)))⁻¹

/-- README 1.1a: the local parameter `t(P) = x(P)/y(P)` of `y² = x³ + ax + b`, with `t(0) = 0` at
the point at infinity, and Mathlib's `x/0 = 0` at the affine points with `y = 0` (there `ρ = 1` for
every nonarchimedean absolute value `v` with `v(a), v(b) ≤ 1`, so no theorem below reads that
value). -/
def localParam {a b : K} : (shortCurve a b).toAffine.Point → K
  | .zero => 0
  | .some x y _ => x / y

/-- README 1.1a(a): over a field with a nonarchimedean absolute value `v` and coefficients with
`v(a), v(b) ≤ 1`, the local parameter has absolute value `ρ(P)` on the open disc `ρ(P) < 1`. -/
theorem abs_localParam_eq_discRadius (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) {a b : K}
    (ha : v a ≤ 1) (hb : v b ≤ 1) (P : (shortCurve a b).toAffine.Point)
    (hP : discRadius v P < 1) : v (localParam P) = discRadius v P := by
  sorry

/-- README 1.1a(b): the additivity defect of the local parameter. If `ρ(P) ≤ r` and `ρ(Q) ≤ r`
with `r < 1`, then `v(t(P) + t(Q) − t(P + Q)) ≤ r⁵`. -/
theorem abs_localParam_add_sub_le (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) {a b : K}
    (ha : v a ≤ 1) (hb : v b ≤ 1) {r : ℝ} (hr : r < 1) (P Q : (shortCurve a b).toAffine.Point)
    (hP : discRadius v P ≤ r) (hQ : discRadius v Q ≤ r) :
    v (localParam P + localParam Q - localParam (P + Q)) ≤ r ^ 5 := by
  sorry

/-- README 1.1a(d): the exact scaling of the disc function. For `n ∈ ℕ`, if `ρ(P)⁴ < v(n)` then
`ρ(nP) = v(n)·ρ(P)`. -/
theorem discRadius_nsmul_eq (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) {a b : K}
    (ha : v a ≤ 1) (hb : v b ≤ 1) (n : ℕ) (P : (shortCurve a b).toAffine.Point)
    (h : discRadius v P ^ 4 < v (n : K)) : discRadius v (n • P) = v (n : K) * discRadius v P := by
  sorry

/-- README 1.1a(f): the separation of torsion. For a prime `p` with `v(p) < 1`, every nonzero point
of finite order has `v(p) ≤ ρ(P)⁴`. At a place of `ℂ` over `p` this reads `1/p ≤ ρ(P)⁴`
(README 1.1(f)); in characteristic `p` it reads `0 ≤ ρ(P)⁴`. -/
theorem abs_prime_le_discRadius_pow_four (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v)
    {a b : K} (ha : v a ≤ 1) (hb : v b ≤ 1) {p : ℕ} (hp : p.Prime) (hp1 : v (p : K) < 1)
    (P : (shortCurve a b).toAffine.Point) (hP : P ≠ 0) (hfin : IsOfFinAddOrder P) :
    v (p : K) ≤ discRadius v P ^ 4 := by
  sorry

end LocalParameter

section Coefficients

/-- README 1.4(a) at an archimedean place, given by an automorphism `g` of `ℂ` with absolute value
`z ↦ ‖g z‖`: a bound `A` for `Σ_(i ∈ s) c_i z^(e_i)` on the circle `‖g z‖ = ‖g x‖`, with `e`
injective on `s`, bounds each `‖g (c_i x^(e_i))‖` by `A`. -/
theorem norm_coeff_mul_pow_le_of_complexAut (g : ℂ ≃+* ℂ) {ι : Type*} (s : Finset ι) (e : ι → ℕ)
    (he : Set.InjOn e s) (c : ι → ℂ) (x : ℂ) (A : ℝ)
    (h : ∀ z : ℂ, ‖g z‖ = ‖g x‖ → ‖g (∑ i ∈ s, c i * z ^ e i)‖ ≤ A) :
    ∀ i ∈ s, ‖g (c i * x ^ e i)‖ ≤ A := by
  sorry

/-- README 1.4(a) at a place over a prime `p`, given by a field isomorphism `g : ℂ → ℂ_p` with
absolute value `z ↦ ‖g z‖`: a bound `A` for `Σ_(i ∈ s) c_i z^(e_i)` on the circle
`‖g z‖ = ‖g x‖`, with `e` injective on `s`, bounds each `‖g (c_i x^(e_i))‖` by `A`. -/
theorem norm_coeff_mul_pow_le_of_padicComplex (p : ℕ) [Fact p.Prime] (g : ℂ ≃+* ℂ_[p])
    {ι : Type*} (s : Finset ι) (e : ι → ℕ) (he : Set.InjOn e s) (c : ι → ℂ) (x : ℂ) (A : ℝ)
    (h : ∀ z : ℂ, ‖g z‖ = ‖g x‖ → ‖g (∑ i ∈ s, c i * z ^ e i)‖ ≤ A) :
    ∀ i ∈ s, ‖g (c i * x ^ e i)‖ ≤ A := by
  sorry

end Coefficients

end TauCetiRoadmap.EllipticCurveEnvironmentsPartIII
