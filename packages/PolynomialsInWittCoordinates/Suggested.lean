module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Finsupp.Weight
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
public import Mathlib.RingTheory.PowerSeries.Exp
public import Mathlib.RingTheory.PowerSeries.Expand
public import Mathlib.RingTheory.PowerSeries.Substitution
public import Mathlib.RingTheory.WittVector.Basic
public import Mathlib.RingTheory.WittVector.StructurePolynomial

/-!
# Polynomials in Witt coordinates: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions their
statements need: the ring `R(dep)` of polynomials in the Witt coordinates of `∏_l W_dep(l)`, its
comultiplication, coefficient operators, translations, weights and digit degrees, the Artin–Hasse
exponential and its truncations, group-like polynomials and families, annihilators, coordinate
duality data and lift data.

The headline theorems, in README order:

* weighted homogeneity of Witt structure polynomials (1.1);
* the digit-degree law and the composition law of the coefficient operators (1.6, 1.8);
* the `p`-th powers of the invariant derivations in characteristic `p` (2.2);
* the Artin–Hasse exponential as a homomorphism over every `ℤ_(p)`-algebra (3.1(ii)), and the
  residues of its coefficients as an Artin–Hasse residue sequence (3.2(a));
* the factorisation of group-like polynomials into truncated Artin–Hasse factors (4.4);
* the existence of lift data over infinite fields of characteristic `p` (4.6);
* the duality map and the existence of coordinate duality data over every field of
  characteristic `p` (5.2, 5.3).

Every headline is statable at the pins. The form with lift data (5.4) is the conjunction of
`exists_isCoordinateDualityDatum` and `exists_isLiftDatum` for the residue sequence of
`isArtinHasseResidueSeq_residues`, and is not restated.
-/

@[expose] public section

noncomputable section

open MvPolynomial

universe u

namespace TauCetiRoadmap.PolynomialsInWittCoordinates

variable (p : ℕ) [Fact p.Prime] {ι : Type*}

/-! ## Layer 1: Weighted Witt-coordinate rings, translation and its coefficient operators -/

/-- README 1.2: the index set `Γ(dep) = {(l, j) : j < dep l}` of the Witt coordinates. -/
abbrev Coord (dep : ι → ℕ) : Type _ := (l : ι) × Fin (dep l)

/-- README Conventions: the Witt vector in the variable `l` whose coordinates are `x (l, j)` for
`j < dep l` and `0` beyond; with `x = X` it is the generic point `X_l`. -/
def wittPoint {S : Type*} [CommRing S] (dep : ι → ℕ) (x : Coord dep → S) (l : ι) :
    WittVector p S :=
  WittVector.mk p fun j => if h : j < dep l then x ⟨l, ⟨j, h⟩⟩ else 0

/-- README 1.3: the comultiplication `Δ(P) = P(X ⊕ Y)` of `R(dep)`, with the first generic point
`X` in the coefficient ring and the second, `Y`, in the outer variables. -/
def wittComul (K : Type*) [CommRing K] (dep : ι → ℕ) :
    MvPolynomial (Coord dep) K →ₐ[K] MvPolynomial (Coord dep) (MvPolynomial (Coord dep) K) :=
  aeval fun β =>
    (wittPoint p dep (S := MvPolynomial (Coord dep) (MvPolynomial (Coord dep) K))
      (fun γ => C (X γ)) β.1 + wittPoint p dep X β.1).coeff β.2

/-- README 1.4: the coefficient operator `D_I`, the coefficient of `Y^I` in `P(X ⊕ Y)`. -/
def coeffOp (K : Type*) [CommRing K] (dep : ι → ℕ) (I : Coord dep →₀ ℕ) :
    MvPolynomial (Coord dep) K →ₗ[K] MvPolynomial (Coord dep) K :=
  ((lcoeff (MvPolynomial (Coord dep) K) I).restrictScalars K) ∘ₗ (wittComul p K dep).toLinearMap

/-- README 1.4: the translation `τ_y(P) = P(y ⊕ X)` by a point `y` over `K`. -/
def wittTranslate (K : Type*) [CommRing K] (dep : ι → ℕ) (y : ι → WittVector p K) :
    MvPolynomial (Coord dep) K →ₐ[K] MvPolynomial (Coord dep) K :=
  aeval fun β =>
    (WittVector.map (algebraMap K (MvPolynomial (Coord dep) K)) (y β.1) +
      wittPoint p dep X β.1).coeff β.2

/-- README 1.2: the digit degree `d_l(a) = Σ_(j < dep l) p^j·a_(l,j)`. -/
def digitDegree (dep : ι → ℕ) (a : Coord dep →₀ ℕ) (l : ι) : ℕ :=
  ∑ j : Fin (dep l), p ^ (j : ℕ) * a ⟨l, j⟩

/-- README 1.2: the reversed digit degree `d^rev_l(a) = Σ_(j < dep l) p^(dep l − 1 − j)·a_(l,j)`. -/
def revDigitDegree (dep : ι → ℕ) (a : Coord dep →₀ ℕ) (l : ι) : ℕ :=
  ∑ j : Fin (dep l), p ^ (dep l - 1 - (j : ℕ)) * a ⟨l, j⟩

/-- README 1.2: the `ω`-weight, in which `X_(l,j)` has weight `ω_l·p^(j + 1 − dep l)`. -/
def coordWeight (dep : ι → ℕ) (ω : ι → ℝ) : (Coord dep →₀ ℕ) →+ ℝ :=
  Finsupp.weight fun β => ω β.1 * (p : ℝ) ^ ((β.2 : ℤ) + 1 - (dep β.1 : ℤ))

/-- README 1.2: the reversed `ω`-weight, in which `X_(l,j)` has weight `ω_l·p^(−j)`. -/
def revCoordWeight (dep : ι → ℕ) (ω : ι → ℝ) : (Coord dep →₀ ℕ) →+ ℝ :=
  Finsupp.weight fun β => ω β.1 * (p : ℝ) ^ (-(β.2 : ℤ))

/-- README 1.2: the height, in which `X_(l,j)` has height `j·p^(−j)`. -/
def coordHeight (dep : ι → ℕ) : (Coord dep →₀ ℕ) →+ ℝ :=
  Finsupp.weight fun β => ((β.2 : ℕ) : ℝ) * (p : ℝ) ^ (-(β.2 : ℤ))

/-- README 1.2: the space `P_<N` spanned by the monomials of `1`-weight below `N`. -/
def lowWeight (K : Type*) [CommRing K] (dep : ι → ℕ) (N : ℝ) :
    Submodule K (MvPolynomial (Coord dep) K) :=
  restrictSupport K {a | coordWeight p dep 1 a < N}

/-- README 1.4: the vanishing subspace `V_y(ω, θ)` of the `P` whose translate `τ_y(P)` has
`ω`-weight greater than `θ`. -/
def vanishingSubspace (K : Type*) [CommRing K] (dep : ι → ℕ) (y : ι → WittVector p K)
    (ω : ι → ℝ) (θ : ℝ) : Submodule K (MvPolynomial (Coord dep) K) :=
  (restrictSupport K {a | θ < coordWeight p dep ω a}).comap (wittTranslate p K dep y).toLinearMap

/-- README 1.1 (a): if `Φ ∈ ℤ[X_s]` is homogeneous of degree `m`, the `n`-th Witt structure
polynomial of `Φ` is weighted homogeneous of weight `m·p^n` when the variable `(s, i)` has
weight `p^i`. -/
theorem isWeightedHomogeneous_wittStructureInt {σ : Type*} {Φ : MvPolynomial σ ℤ} {m : ℕ}
    (hΦ : Φ.IsHomogeneous m) (n : ℕ) :
    IsWeightedHomogeneous (fun x : σ × ℕ => p ^ x.2) (wittStructureInt p Φ n) (m * p ^ n) := by
  sorry

/-- README 1.6 (d), the digit-degree law: over every commutative ring, every monomial `X^a` of
`D_I(X^b)` has `d(a) + d(I) = d(b)`. -/
theorem digitDegree_add_of_mem_support (K : Type*) [CommRing K] (dep : ι → ℕ)
    {I a b : Coord dep →₀ ℕ} (h : a ∈ (coeffOp p K dep I (monomial b 1)).support) :
    digitDegree p dep a + digitDegree p dep I = digitDegree p dep b := by
  sorry

/-- README 1.8 (f), the composition law: `D_I ∘ D_J = Σ_L n_L·D_L` over every commutative ring,
where `n_L ∈ ℤ` is the coefficient of `X^I·Y^J` in `(X ⊕ Y)^L` and vanishes unless
`d(L) = d(I) + d(J)`. -/
theorem exists_coeffOp_comp (dep : ι → ℕ) (I J : Coord dep →₀ ℕ) :
    ∃ n : (Coord dep →₀ ℕ) →₀ ℤ,
      (∀ L, n L = (coeffOp p ℤ dep J (monomial L 1)).coeff I) ∧
      (∀ L ∈ n.support, digitDegree p dep L = digitDegree p dep I + digitDegree p dep J) ∧
      ∀ (K : Type u) [CommRing K],
        coeffOp p K dep I ∘ₗ coeffOp p K dep J = ∑ L ∈ n.support, n L • coeffOp p K dep L := by
  sorry

/-! ## Layer 2: Invariant derivations, p-th powers, the weight-one embedding and twists -/

/-- README 2.2 (b): if `p·1 = 0` in `K`, the invariant derivation `∇_(l,j) = D_(ε_(l,j))`
satisfies `∇_(l,j)^p = ∇_(l,j+1)` for `j + 1 < dep l`. -/
theorem coeffOp_single_pow (K : Type*) [CommRing K] (hK : (p : K) = 0) (dep : ι → ℕ) (l : ι)
    (j : ℕ) (hj : j + 1 < dep l) :
    coeffOp p K dep (Finsupp.single ⟨l, ⟨j, by omega⟩⟩ 1) ^ p =
      coeffOp p K dep (Finsupp.single ⟨l, ⟨j + 1, hj⟩⟩ 1) := by
  sorry

/-- README 2.2 (b): if `p·1 = 0` in `K`, the invariant derivation at the top coordinate of the
variable `l` has `∇_(l, dep l − 1)^p = 0`. -/
theorem coeffOp_single_pow_eq_zero (K : Type*) [CommRing K] (hK : (p : K) = 0) (dep : ι → ℕ)
    (l : ι) (j : Fin (dep l)) (hj : (j : ℕ) + 1 = dep l) :
    coeffOp p K dep (Finsupp.single ⟨l, j⟩ 1) ^ p = 0 := by
  sorry

/-! ## Layer 3: The Artin–Hasse exponential, its residue sequences and point elements -/

/-- README 3.1: the Artin–Hasse series `E_p(X) = exp(Σ_(j ≥ 0) X^(p^j)/p^j)` over `ℚ`. -/
def artinHasseSeries : PowerSeries ℚ :=
  (PowerSeries.exp ℚ).subst
    (PowerSeries.mk fun n => Set.indicator {n : ℕ | ∃ j, n = p ^ j} (fun n => (1 / n : ℚ)) n)

/-- README 3.1: the image `num·den⁻¹` in `A` of a rational number; for `A` in which the integers
prime to `p` are units and `q` with denominator prime to `p` it is the image of `q` under the
ring map `ℤ_(p) → A`. -/
def ratImage (A : Type*) [CommRing A] (q : ℚ) : A :=
  (q.num : A) * Ring.inverse (q.den : A)

/-- README 3.1: `AH_A(ξ, t) = ∏_(k ≥ 0) E_p(ξ_k·t^(p^k))`; its coefficient of `t^m` is that of the
product of the factors with `k ≤ m`, since the `k`-th factor is `1` modulo `t^(p^k)`. -/
def artinHasse (A : Type*) [CommRing A] (ξ : WittVector p A) : PowerSeries A :=
  PowerSeries.mk fun m => PowerSeries.coeff m
    (∏ k ∈ Finset.range (m + 1),
      PowerSeries.expand (p ^ k) (pow_ne_zero k (Fact.out : p.Prime).ne_zero)
        (PowerSeries.rescale (ξ.coeff k)
          (PowerSeries.mk fun i => ratImage A (PowerSeries.coeff i (artinHasseSeries p)))))

/-- README 3.2: the truncated Artin–Hasse product
`χ_n(ξ, ν) = ∏_(k < n) Σ_(i < p^n) c_i·(ξ_k·ν^(p^k))^i`. -/
def truncArtinHasse (c : ℕ → ℕ) {S : Type*} [CommRing S] (n : ℕ) (ξ : WittVector p S) (ν : S) :
    S :=
  ∏ k ∈ Finset.range n, ∑ i ∈ Finset.range (p ^ n), (c i : S) * (ξ.coeff k * ν ^ p ^ k) ^ i

/-- README 3.2: `c` is an Artin–Hasse residue sequence: `c_0 = c_1 = 1`, and `χ_n` is
multiplicative in `ξ` over every commutative ring with `p·1 = 0`, for every `ν` with
`ν^(p^n) = 0`. -/
def IsArtinHasseResidueSeq (c : ℕ → ℕ) : Prop :=
  c 0 = 1 ∧ c 1 = 1 ∧
    ∀ (S : Type u) [CommRing S], (p : S) = 0 → ∀ (n : ℕ) (ν : S), ν ^ p ^ n = 0 →
      ∀ ξ η : WittVector p S,
        truncArtinHasse p c n (ξ + η) ν = truncArtinHasse p c n ξ ν * truncArtinHasse p c n η ν

/-- README 3.4: the point element `e_c(z) = ∏_β χ_(dep l(β))(⟨z_(l(β))⟩, X_β)`. -/
def pointElement (K : Type*) [CommRing K] [Fintype ι] (dep : ι → ℕ) (c : ℕ → ℕ) (z : ι → ℤ) :
    MvPolynomial (Coord dep) K :=
  ∏ β : Coord dep,
    truncArtinHasse p c (dep β.1) ((z β.1 : ℤ) : WittVector p (MvPolynomial (Coord dep) K)) (X β)

/-- README 3.1 (a′)(ii): for every commutative ring `A` in which the integers prime to `p` are
units, `ξ ↦ AH_A(ξ, t)` turns Witt addition into multiplication. -/
theorem artinHasse_add (A : Type*) [CommRing A] (hA : ∀ n : ℕ, n.Coprime p → IsUnit (n : A))
    (ξ η : WittVector p A) :
    artinHasse p A (ξ + η) = artinHasse p A ξ * artinHasse p A η := by
  sorry

/-- README 3.2 (a): the residues modulo `p` of the coefficients of `E_p` form an Artin–Hasse
residue sequence. -/
theorem isArtinHasseResidueSeq_residues :
    IsArtinHasseResidueSeq.{u} p
      (fun m => (ratImage (ZMod p) (PowerSeries.coeff m (artinHasseSeries p))).val) := by
  sorry

/-! ## Layer 4: Group-like families, factorisation and lift data -/

/-- README 4.1: `T` is a group-like polynomial: `T(0) = 1` and `T(X ⊕ Y) = T(X)·T(Y)`. -/
def IsGroupLikePoly {A : Type*} [CommRing A] (dep : ι → ℕ) (T : MvPolynomial (Coord dep) A) :
    Prop :=
  constantCoeff T = 1 ∧ wittComul p A dep T = C T * map C T

/-- README 4.3: the piece `A_w`, the additive subgroup generated by the coefficients `T_I` of
digit degree `d(I) = w`. -/
def gradingPiece {A : Type*} [CommRing A] (dep : ι → ℕ) (T : MvPolynomial (Coord dep) A)
    (w : ι → ℕ) : AddSubgroup A :=
  AddSubgroup.closure {x | ∃ I, digitDegree p dep I = w ∧ T.coeff I = x}

/-- README 4.5: the depth `dep⁺(β) = j(β) + 1` on the index set `Γ(dep)`. -/
def depPlus (dep : ι → ℕ) : Coord dep → ℕ := fun β => (β.2 : ℕ) + 1

/-- README 4.1: `val_t(y) = Σ_I y^I·t_I` for a finitely supported family `t` and a point `y`. -/
def familyValue (K E : Type*) [CommRing K] [Ring E] [Algebra K E] (dep : ι → ℕ)
    (t : (Coord dep →₀ ℕ) →₀ E) (y : ι → WittVector p K) : E :=
  t.sum fun I e => eval (fun β => (y β.1).coeff β.2) (monomial I (1 : K)) • e

/-- README 4.1: `t` is a group-like family: `t_0 = 1` and `val_t(y ⊕ y′) = val_t(y)·val_t(y′)`
for all points `y, y′` over `K`. -/
def IsGroupLikeFamily (K E : Type*) [CommRing K] [Ring E] [Algebra K E] (dep : ι → ℕ)
    (t : (Coord dep →₀ ℕ) →₀ E) : Prop :=
  t 0 = 1 ∧ ∀ y y' : ι → WittVector p K,
    familyValue p K E dep t (y + y') = familyValue p K E dep t y * familyValue p K E dep t y'

/-- README 4.1: `Span_t(Q)`, the `K`-span of the `t_I` whose digit degree satisfies `Q`. -/
def familySpan (K : Type*) {E : Type*} [CommRing K] [Ring E] [Algebra K E] (dep : ι → ℕ)
    (t : (Coord dep →₀ ℕ) →₀ E) (Q : (ι → ℕ) → Prop) : Submodule K E :=
  Submodule.span K {x | ∃ I, Q (digitDegree p dep I) ∧ t I = x}

/-- README 4.5: `(s₀, t, e, ϱ, ν)` is a lift datum; the four conjuncts are the clauses 1 to 4 of
4.5, with `Sp(s) = Span_t(d_β = p^s₀·s_β for all β)`. -/
def IsLiftDatum [Fintype ι] [DecidableEq ι] (K E : Type*) [CommRing K] [Ring E] [Algebra K E]
    (dep : ι → ℕ) (s₀ : ℕ) (t : (Coord (depPlus dep) →₀ ℕ) →₀ E)
    (e : (ι → ℤ) → MvPolynomial (Coord dep) K) (ϱ : MvPolynomial (Coord dep) K →ₐ[K] E)
    (ν : Coord dep → E) : Prop :=
  (∀ β, ν β ∈ familySpan p K (depPlus dep) t
      fun d => ∀ β', d β' = p ^ s₀ * Finsupp.single β 1 β') ∧
  (∀ (a : Coord dep →₀ ℕ) (L : List (Coord dep)), L.Nodup → (∀ β, β ∈ L) →
    ϱ (monomial a 1) - (L.map fun β => ν β ^ a β).prod ∈
      ⨆ (s : Coord dep →₀ ℕ)
        (_ : (∀ l, revCoordWeight p dep (Pi.single l 1) s =
            revCoordWeight p dep (Pi.single l 1) a) ∧
          coordHeight p dep a < coordHeight p dep s),
        familySpan p K (depPlus dep) t fun d => ∀ β, d β = p ^ s₀ * s β) ∧
  (∀ z : ι → ℤ, ∃ J ∈ familySpan p K (depPlus dep) t
      (fun d => ∀ β, d β ≤ 2 * p ^ (s₀ + (β.2 : ℕ))),
    ϱ (e z) - familyValue p K E (depPlus dep) t (fun β => (z β.1 : WittVector p K)) * J ∈
      familySpan p K (depPlus dep) t fun d =>
        (p : ℝ) ≤ ∑ β, (d β : ℝ) / (p : ℝ) ^ (s₀ + (β.2 : ℕ))) ∧
  (∀ β : Coord dep, ∃ J ∈ familySpan p K (depPlus dep) t
      (fun d => d β ≤ 2 * p ^ (s₀ + (β.2 : ℕ)) ∧ ∀ β' ≠ β, d β' = 0),
    ∃ f : Polynomial K, f.coeff 0 = 1 ∧
      familyValue p K E (depPlus dep) t
          (Pi.single β ((p ^ (β.2 : ℕ) : ℕ) : WittVector p K)) * J =
        Polynomial.aeval (ν β ^ p ^ (β.2 : ℕ)) f)

/-- README 4.4 (d): over a commutative ring `A` with `p·1 = 0`, a group-like polynomial whose
coefficients vanish from digit degree `p^M` on is a product
`∏_l ∏_(i < M) χ_(dep l)(F^i X_l, ν_(l,i))` of truncated Artin–Hasse factors, with `ν_(l,i)` for
`i < M` in the piece of digit degree `p^i` in `l` and `ν_(l,i)^(p^(dep l)) = 0`. -/
theorem exists_eq_prod_truncArtinHasse [Fintype ι] [DecidableEq ι] {c : ℕ → ℕ}
    (hc : IsArtinHasseResidueSeq.{u} p c) {A : Type u} [CommRing A] (hA : (p : A) = 0)
    (dep : ι → ℕ) {T : MvPolynomial (Coord dep) A} (hT : IsGroupLikePoly p dep T) (M : ℕ)
    (hM : ∀ I l, T.coeff I ≠ 0 → digitDegree p dep I l < p ^ M) :
    ∃ ν : ι → ℕ → A,
      T = ∏ l, ∏ i ∈ Finset.range M,
        truncArtinHasse p c (dep l) (wittPoint p dep (fun β => X β ^ p ^ i) l) (C (ν l i)) ∧
      ∀ l, ∀ i < M,
        ν l i ^ p ^ dep l = 0 ∧ ν l i ∈ gradingPiece p dep T (Pi.single l (p ^ i)) := by
  sorry

/-- README 4.6 (e): over an infinite field of characteristic `p`, every group-like family for
`dep⁺` with `t_I = 0` whenever `d_β(I) ≥ p^(s₀ + j(β) + 1)` for some `β` carries a lift datum
`(s₀, t, e_c, ϱ, ν)`. -/
theorem exists_isLiftDatum [Fintype ι] [DecidableEq ι] {c : ℕ → ℕ}
    (hc : IsArtinHasseResidueSeq.{u} p c) (K : Type u) [Field K] [Infinite K] [CharP K p]
    (E : Type u) [Ring E] [Algebra K E] (dep : ι → ℕ) (s₀ : ℕ)
    (t : (Coord (depPlus dep) →₀ ℕ) →₀ E) (ht : IsGroupLikeFamily p K E (depPlus dep) t)
    (hcut : ∀ I, (∃ β, p ^ (s₀ + (β.2 : ℕ) + 1) ≤ digitDegree p (depPlus dep) I β) → t I = 0) :
    ∃ ϱ ν, IsLiftDatum p K E dep s₀ t (pointElement p K dep c) ϱ ν := by
  sorry

/-! ## Layer 5: Annihilators and duality data -/

/-- README 5.1: `Ann_N(V)`, the annihilator in the dual of `P_<N` of `V ∩ P_<N`. -/
def lowWeightAnn (K : Type*) [CommRing K] (dep : ι → ℕ) (N : ℝ)
    (V : Submodule K (MvPolynomial (Coord dep) K)) :
    Submodule K (Module.Dual K (lowWeight p K dep N)) :=
  (V.comap (lowWeight p K dep N).subtype).dualAnnihilator

/-- README 5.1: `(π, e)` is a coordinate duality datum: every `e(z)` has constant term `1`, and
for every `N ≤ p` the map `π N` satisfies the clauses 1 to 4 of 5.1. -/
structure IsCoordinateDualityDatum (K : Type*) [Field K] (dep : ι → ℕ)
    (π : (N : ℝ) → MvPolynomial (Coord dep) K →ₗ[K] Module.Dual K (lowWeight p K dep N))
    (e : (ι → ℤ) → MvPolynomial (Coord dep) K) : Prop where
  /-- Each `e(z)` has constant term `1`. -/
  constantCoeff_eq : ∀ z, constantCoeff (e z) = 1
  /-- Clause 1: `π_N` is surjective. -/
  surjective : ∀ N ≤ (p : ℝ), Function.Surjective (π N)
  /-- Clause 2: the kernel of `π_N` is spanned by the monomials of reversed weight at least `N`. -/
  ker_eq : ∀ N ≤ (p : ℝ),
    LinearMap.ker (π N) = restrictSupport K {a | N ≤ revCoordWeight p dep 1 a}
  /-- Clause 3: multiplication by `e(z)` turns monomial spans into annihilators of vanishing
  subspaces at the integer point `⟨z⟩`. -/
  map_mul_eq : ∀ N ≤ (p : ℝ), ∀ (z : ι → ℤ) (T : Set ι) (θ : ℝ),
    ((restrictSupport K {a | revCoordWeight p dep (T.indicator 1) a ≤ θ}).map
        (LinearMap.mulLeft K (e z))).map (π N) =
      lowWeightAnn p K dep N
        (vanishingSubspace p K dep (fun l => (z l : WittVector p K)) (T.indicator 1) θ)
  /-- Clause 4: for `ω ≥ 0`, the span of reversed `ω`-weight at least `γ` maps onto the
  annihilator of the span of `ω`-weight below `γ`. -/
  map_weight : ∀ N ≤ (p : ℝ), ∀ ω : ι → ℝ, 0 ≤ ω → ∀ γ : ℝ,
    (restrictSupport K {a | γ ≤ revCoordWeight p dep ω a}).map (π N) =
      lowWeightAnn p K dep N (restrictSupport K {b | coordWeight p dep ω b < γ})

/-- README 5.2 (a): over a field of characteristic `p` and for `N ≤ p` there is a linear map
`π : R(dep) → (P_<N)*` carrying the span of the monomials with `Q(d^rev(a))` onto the annihilator
of the span of the monomials with `¬ Q(d(b))`, and turning multiplication by `e_c(z)` into the
translation by `⟨z⟩`. -/
theorem exists_dualityMap [Fintype ι] (K : Type u) [Field K] [CharP K p] {c : ℕ → ℕ}
    (hc : IsArtinHasseResidueSeq.{u} p c) (dep : ι → ℕ) {N : ℝ} (hN : N ≤ p) :
    ∃ π : MvPolynomial (Coord dep) K →ₗ[K] Module.Dual K (lowWeight p K dep N),
      (∀ Q : (ι → ℕ) → Prop,
        (restrictSupport K {a | Q (revDigitDegree p dep a)}).map π =
          lowWeightAnn p K dep N (restrictSupport K {b | ¬ Q (digitDegree p dep b)})) ∧
      ∀ (z : ι → ℤ) (𝔅 𝔐 : Submodule K (MvPolynomial (Coord dep) K)),
        𝔅.map π = lowWeightAnn p K dep N 𝔐 →
          (𝔅.map (LinearMap.mulLeft K (pointElement p K dep c z))).map π =
            lowWeightAnn p K dep N
              (𝔐.comap (wittTranslate p K dep fun l => (z l : WittVector p K)).toLinearMap) := by
  sorry

/-- README 5.3 (b): over every field of characteristic `p`, for every Artin–Hasse residue
sequence `c`, some family `π` makes `(π, e_c)` a coordinate duality datum. -/
theorem exists_isCoordinateDualityDatum [Fintype ι] (K : Type u) [Field K] [CharP K p]
    {c : ℕ → ℕ} (hc : IsArtinHasseResidueSeq.{u} p c) (dep : ι → ℕ) :
    ∃ π, IsCoordinateDualityDatum p K dep π (pointElement p K dep c) := by
  sorry

end TauCetiRoadmap.PolynomialsInWittCoordinates
