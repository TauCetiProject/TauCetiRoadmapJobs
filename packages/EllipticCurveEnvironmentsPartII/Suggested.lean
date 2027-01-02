module

public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.AlgebraicGeometry.EllipticCurve.NormalForms
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Elliptic curve environments, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and with `sorry`, the headline theorems of the roadmap that can be stated at these
pins, together with the one definition they need, which has a real body.

Stated here:

* the ultrametric disc law over a nonarchimedean valued field (README 2.7a): for a field `K` with
  a nonarchimedean absolute value and a Weierstrass curve `y² = x³ + ax + b` over `K` with
  `|a|, |b| ≤ 1`, the disc function `ρ(0) = 0`, `ρ(P) = max(1, |x(P)|)^(−1/2)` on Mathlib's group
  of points satisfies `ρ(P + Q) ≤ max(ρ(P), ρ(Q))` (`discFunction_add_le_max`), so that every
  closed ball `{ρ ≤ r}` with `r ≥ 0` is a subgroup (its corollary,
  `exists_addSubgroup_carrier_discFunction_le`).
  No condition on the discriminant, the characteristic or completeness is imposed.

Not statable at these pins: the other headline theorems of the roadmap are statements about the
theta data, theta sections, theta models and metrized theta models of EllipticCurveEnvironments
(Part I), and those carriers are declared only in that roadmap's own target file, not in Mathlib
or Tau Ceti at the pins. Neither library has theta data on `ℝ²` with their theta function `σ`,
the spaces `S(d, z)` of theta sections, theta models with their action of the automorphisms of
`ℂ`, the places of `ℂ` as isomorphisms `ℂ ≅ ℂ` or `ℂ ≅ ℂ_p`, or metrized theta models. In detail:

* the existence of the metric datum (README 3.13: every theta model underlies a metrized theta
  model) and the uniqueness of its distances and quadratic functions (README 3.9(e), 4.14(g))
  lack theta models, places of `ℂ` and metrized theta models;
* the addition law `σ(u + v)σ(u − v) = σ(u)²σ(v)²(x([v]) − x([u]))` with the sections
  `X = σ²x` and `Y = σ³y` (README 1.1) lacks the theta function `σ` of theta data and the spaces
  of theta sections;
* the dimension `d` of `S(d, z)`, the Weierstrass basis of `S(d, 0)` and the pencil trick for
  theta sections (README 1.4(c), 1.6(b), 1.5) lack the spaces of theta sections.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.EllipticCurveEnvironmentsPartII

/-! ## Layer 2: discs and quadratic functions -/

/-- README 2.7a. The **disc function** of a Weierstrass curve `W` over a field `K` with an
absolute value `v`: `ρ(0) = 0` at the point at infinity and `ρ(P) = max(1, v(x(P)))^(−1/2)` at an
affine point `P`. It takes values in `(0, 1]` off `0`, and it is `1` exactly at the affine points
with `v(x(P)) ≤ 1`. -/
def discFunction {K : Type*} [Field K] (v : AbsoluteValue K ℝ) (W : WeierstrassCurve K) :
    W.toAffine.Point → ℝ
  | .zero => 0
  | .some x _ _ => max 1 (v x) ^ (-(1 / 2 : ℝ))

/-- README 2.7a(i): the **ultrametric disc law**. Let `v` be a nonarchimedean absolute value on a
field `K` and `W` the Weierstrass curve `y² = x³ + ax + b` over `K` (short normal form,
`a = a₄`, `b = a₆`) with `v(a) ≤ 1` and `v(b) ≤ 1`. Then the disc function of two points bounds
that of their sum: `ρ(P + Q) ≤ max(ρ(P), ρ(Q))`. No condition on the discriminant, on the
characteristic of `K` or on completeness is imposed. The route is the chord identity
`(X − x₁)(X − x₂)(X − x₃) = X³ + aX + b − (mX + t)²` with the ultrametric inequality. -/
theorem discFunction_add_le_max {K : Type*} [Field K] [DecidableEq K] (v : AbsoluteValue K ℝ)
    (hv : IsNonarchimedean v) (W : WeierstrassCurve K) [W.IsShortNF] (ha : v W.a₄ ≤ 1)
    (hb : v W.a₆ ≤ 1) (P Q : W.toAffine.Point) :
    discFunction v W (P + Q) ≤ max (discFunction v W P) (discFunction v W Q) := by
  sorry

/-- README 2.7a(i): under the hypotheses of `discFunction_add_le_max`, for every real `r ≥ 0` the
closed ball `{P : ρ(P) ≤ r}` of the disc function is a subgroup of the group of points of `W`
over `K`. It is the corollary of `discFunction_add_le_max`: the ball contains `0` as
`ρ(0) = 0 ≤ r`, and it is closed under negation as `ρ(−P) = ρ(P)`, negation keeping `x(P)`.
For `r ≥ 1` it is the whole group; for complete discretely valued `K` with
uniformiser `π`, `k ≥ 1` and `r = |π|^k` it is the set of points that are `0` or have
`|x(P)| ≥ |π|^(−2k)`. -/
theorem exists_addSubgroup_carrier_discFunction_le {K : Type*} [Field K] [DecidableEq K]
    (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) (W : WeierstrassCurve K) [W.IsShortNF]
    (ha : v W.a₄ ≤ 1) (hb : v W.a₆ ≤ 1) {r : ℝ} (hr : 0 ≤ r) :
    ∃ H : AddSubgroup W.toAffine.Point,
      (H : Set W.toAffine.Point) = {P | discFunction v W P ≤ r} := by
  sorry

end TauCetiRoadmap.EllipticCurveEnvironmentsPartII
