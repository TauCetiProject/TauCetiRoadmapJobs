module

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Perfect
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TauCeti.Algebra.Polynomial.Homogenize.Substitution
public import TauCeti.InformationTheory.LabelEntropy

/-!
# Heights of filtered binary forms: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Headline theorems stated here:

* interpolation at distinct points (1.4) and the rank of the sections (4.3(b)):
  `range_stackedJetMatrix_eq_top_and_ker_eq`, `PointData.rank_sections_add`;
* the slope inequality for data at points, with equality at the saturated filtration of the data
  (6.7(a), (c)): `PointData.totalJetPairing_sub_integratedDegree_le`,
  `PointData.totalJetPairing_sub_integratedDegree_saturatedFiltration`;
* its consequences, the distance bound and the value at two points (6.8(a), (c)):
  `PointData.filtrationDist_saturatedFiltration_le`,
  `PointData.fibreFiltration_saturatedFiltration_eq_supConv`;
* Frobenius limits: existence, the Lipschitz bound, superadditivity and the values at one and two
  points (7.3(1), (4), 7.4(5), (8)): `exists_tendsto_frobeniusApprox`,
  `filtrationDist_le_of_tendsto_frobeniusApprox`,
  `sum_filtrationPairing_le_of_tendsto_frobeniusApprox`,
  `tendsto_frobeniusApprox_singleton_and_pair`;
* lower bounds for the degrees of sections over an arithmetic Gaussian geometry and the rank jump
  under reduction (8.2(c), 8.3(A) at the trivial change, 8.3(B), 8.4):
  `IntegralData.master_le_deg_sections`, `IntegralData.neg_ninety_le_deg_sections`,
  `IntegralData.neg_ninety_le_deg_sections_of_le`, `IntegralData.rank_reduce_sections_sub_le`.

Not statable at the pins: the master inequality 8.2 and the bound 8.3(A) for a nontrivial change
of integral structure `ν`. Both are about the changed degree
`deg_ν(S) = deg S + Σ_(ℓ ∈ supp ν) log ℓ · h_(r_ℓ)(S, n_ℓ)` of a subspace, and the local heights
`h_(r_ℓ)(S, n)` (ArakelovDegreesOnArithmeticGaussianGeometriesPartII 3.2, from
LatticeSystemsWithRealScalingAndPlaces Layer 13) have no carrier in the pinned Mathlib and Tau
Ceti or in the companion files of the supplier roadmaps. Both are stated here at the trivial
change (8.2(c), and 8.3(A) with `ν` trivial), the form in which the README's summary names the
headline.

Conventions of the formal statements:

* The definitions of the supplier roadmaps are restated with the bodies they have in the companion
  files of those roadmaps, since this file cannot import another roadmap: finite-mass systems, L²
  filtrations, their distance, sup-convolution and reparametrisations
  (ContinuousRankLatticesAndFiltrations), the pairing of the cone of filtrations
  (ContinuousRankLatticesAndFiltrationsPartII 7.2), one-coordinate subspaces and coordinate
  alphabets (EntropyProfilesAndGaussianModels), arithmetic Gaussian geometries with their residue
  data (ArithmeticGaussianGeometriesPartII), image defects and Arakelov degrees
  (ArakelovDegreesOnArithmeticGaussianGeometries), and grids, finitely step-generated filtrations
  and filtration heights (ArakelovDegreesOnArithmeticGaussianGeometriesPartII). Each names the
  section it comes from.
* `Sub(1)` is carried by a complete lattice `𝔏` with an order isomorphism `eo` onto the
  distinguished one-coordinate subspaces, as in ArakelovDegreesOnArithmeticGaussianGeometriesPartII;
  a filtration of `Sub(1)` is a map `ℝ → 𝔏`, and the rank of `S ∈ 𝔏` is `rel((eo S)^1, 0)`.
* `Form_e` is `Fin e → W`, the coordinate `f_i` being the coefficient of `X^i·Y^(e−1−i)`. A
  `K`-valued form is written through its dehomogenisation in `K[X]`, its degree being given
  separately; the linear form `αX + βY` is `αx + β`. The local coefficients at `g` are the
  coordinates of `f∘g⁻¹`; for an integer matrix of determinant `1` the same matrix is `f∘adj(m)`.
* A join in `Sub(1)` is a supremum in `𝔏` (the fibre `fibre`). The rank of the meet of the jets of a
  family with a product of levels is the supremum over degrees (2.3(f)), so no join in `Sub(q)` is
  formed.
* Jet pairings are written in their integer-step form (6.2(b), 6.4(a)); the slope inequality uses
  them only at the filtrations of the data, which have integer steps.
* The Frobenius limit is not given a name: 7.3 and 7.4 are stated as the convergence of the
  approximants `frobeniusApprox` in the L² distance, and as properties of their limits.
* Points of `P¹(K)` are the points of `OnePoint K`, with the standard matrices `stdMatrix` and the
  representatives `stdPoint`; the Frobenius `x ↦ x^p` acts through `OnePoint.map`.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal Polynomial

universe u v w

namespace TauCetiRoadmap.HeightsOfFilteredBinaryForms

/-! ## Definitions of the supplier roadmaps -/

/-- ContinuousRankLatticesAndFiltrations, Conventions: the relative rank
`rel(a, b) = val(a) − val(a ⊓ b)`. -/
def relRank {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val a - val (a ⊓ b)

/-- ContinuousRankLatticesAndFiltrations 3.1: an L² filtration of a continuous rank lattice `L`,
taken with its complete-lattice structure, is a decreasing, left-continuous map `x : ℝ → L` with
join `⊤` and meet `⊥` such that `a ↦ a · val (x a)` is integrable on `(0, ∞)` and
`a ↦ a · (val ⊤ − val (x a))` on `(−∞, 0)`. -/
structure IsSquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ)
    (x : ℝ → L) : Prop where
  antitone : Antitone x
  eq_iInf_lt : ∀ a, x a = ⨅ b ∈ Iio a, x b
  iSup_eq_top : ⨆ a, x a = ⊤
  iInf_eq_bot : ⨅ a, x a = ⊥
  integrableOn_Ioi : IntegrableOn (fun a => a * val (x a)) (Ioi 0)
  integrableOn_Iio : IntegrableOn (fun a => a * (val ⊤ - val (x a))) (Iio 0)

/-- ContinuousRankLatticesAndFiltrations 5.1: the L² distance
`d(x, y) = (2 ∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2)`, where
`I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`. -/
def filtrationDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((∫ a, relRank val (x a) (y (a - r))) + ∫ a, relRank val (y a) (x (a - r))))

/-- ContinuousRankLatticesAndFiltrations, Conventions: a `κ × ι` matrix `t` over `R` acts on
`W^ι` by `(t · x)_k = Σ_i t_(k i) • x_i`. -/
def matrixAct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    [Fintype ι] (t : Matrix κ ι R) : (ι → W) →ₗ[R] (κ → W) :=
  LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i

/-- ContinuousRankLatticesAndFiltrations 9.1: a family `D ι` of submodules of `W^ι`, one for each
finite type `ι`, is a submodule system if it contains `0` and is closed under intersections, sums,
and images and preimages under matrices over `R`. -/
structure IsSubmoduleSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Prop where
  zero_mem : ∀ (ι : Type) [Finite ι], ⊥ ∈ D ι
  inf_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊓ B ∈ D ι
  sup_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊔ B ∈ D ι
  image_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → A.map (matrixAct t) ∈ D κ
  preimage_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → B.comap (matrixAct t) ∈ D ι

/-- ContinuousRankLatticesAndFiltrations 10.1: a relative size `rel` on a submodule system `D`, with
values in `[0, ∞]`, makes it a measured system if `rel(A, B) = 0` for `A ⊆ B`,
`rel(A, A ∩ B) = rel(A, B)`, `rel(A, C) = rel(A, B) + rel(B, C)` for `C ⊆ B ⊆ A`, and
`rel(tA + E, E) = rel(A, t⁻¹E)` for every matrix `t`. -/
structure IsMeasuredSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsSubmoduleSystem D where
  rel_of_le : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ≤ B → rel ι A B = 0
  rel_inf_right : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A (A ⊓ B) = rel ι A B
  rel_chain : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι → C ≤ B → B ≤ A →
    rel ι A C = rel ι A B + rel ι B C
  rel_image_sup : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A E}, A ∈ D ι →
    E ∈ D κ → rel κ (A.map (matrixAct t) ⊔ E) E = rel ι A (E.comap (matrixAct t))

/-- ContinuousRankLatticesAndFiltrations 10.1: a finite-mass system is a measured system that is
complete (increasing sequences of bounded relative size have a distinguished upper limit, and
dually), strict (`rel(A, B) = 0` forces `A ⊆ B`), and of finite mass (`rel(W, 0) < ∞` in one
coordinate). -/
structure IsFiniteMassSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsMeasuredSystem D rel where
  complete_up : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Monotone A → (⨆ n, rel ι (A n) (A 0)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι (A n) B = 0) ∧ Tendsto (fun n => rel ι B (A n)) atTop (𝓝 0)
  complete_down : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Antitone A → (⨆ n, rel ι (A 0) (A n)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι B (A n) = 0) ∧ Tendsto (fun n => rel ι (A n) B) atTop (𝓝 0)
  strict : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A B = 0 → A ≤ B
  mass_lt_top : rel Unit ⊤ ⊥ < ∞

/-- ContinuousRankLatticesAndFiltrations 10.1: a measured system is complete (increasing sequences
of bounded relative size have a distinguished upper limit, and dually) and strict
(`rel(A, B) = 0` forces `A ⊆ B`); its mass may be infinite. -/
structure IsStrictCompleteSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsMeasuredSystem D rel where
  complete_up : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Monotone A → (⨆ n, rel ι (A n) (A 0)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι (A n) B = 0) ∧ Tendsto (fun n => rel ι B (A n)) atTop (𝓝 0)
  complete_down : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Antitone A → (⨆ n, rel ι (A 0) (A n)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι B (A n) = 0) ∧ Tendsto (fun n => rel ι (A n) B) atTop (𝓝 0)
  strict : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A B = 0 → A ≤ B

/-- ContinuousRankLatticesAndFiltrations 7.1: the sup-convolution
`(x ∗ y)_c = ⨅_(c' < c) ⨆_b (x_b ⊓ y_(c' − b))`. -/
def supConv {L : Type*} [CompleteLattice L] (x y : ℝ → L) : ℝ → L :=
  fun c => ⨅ c' ∈ Iio c, ⨆ b, x b ⊓ y (c' - b)

/-- ContinuousRankLatticesAndFiltrations 3.2: the constant filtration `const_c`, which is `⊤` for
`a ≤ c` and `⊥` for `a > c`. -/
def constFiltration {L : Type*} [Lattice L] [BoundedOrder L] (c : ℝ) : ℝ → L :=
  fun a => if a ≤ c then ⊤ else ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the dilation `t·x`, with `(t·x)_a = x_(a/t)` for
`t > 0` and `0·x = const_0`. -/
def filtrationDilation {L : Type*} [Lattice L] [BoundedOrder L] (t : ℝ≥0) (x : ℝ → L) : ℝ → L :=
  fun a => if t = 0 then constFiltration 0 a else x (a / t)

/-- RealisationOfMatrixRankFunctionals 1.3: the column span `v[U] = Σ_i v_i · U_i ⊆ W^κ` of a
family `U` of submodules of `W` under a `κ × ι` matrix `v`, where
`v_i · U_i = {(v_(k i) • w)_k : w ∈ U_i}` is the column image of `U_i` under the `i`-th column of
`v`. -/
def colSpan {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (U : ι → Submodule R W) (v : Matrix κ ι R) : Submodule R (κ → W) :=
  ⨆ i, (U i).map (LinearMap.pi fun k => v k i • LinearMap.id)

/-- ContinuousRankLatticesAndFiltrations 9.4: the family generated by a set `𝒰` of
one-coordinate subspaces: the least family that contains `U^1` for every `U ∈ 𝒰` and `0`, and is
closed under intersections, sums, images and preimages. -/
def generatedFamily {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (𝒰 : Set (Submodule R W)) (ι : Type) : Set (Submodule R (ι → W)) :=
  {S | ∀ 𝒲 : (κ : Type) → Set (Submodule R (κ → W)), IsSubmoduleSystem 𝒲 →
    (∀ U ∈ 𝒰, Submodule.pi Set.univ (fun _ : Unit => U) ∈ 𝒲 Unit) → S ∈ 𝒲 ι}

/-- ContinuousRankLatticesAndFiltrations 12.5: the family generated by `𝒰` is dense in the system
for the rank distance `rel(S, T) + rel(T, S)`: every distinguished subspace of every `W^ι` is a
rank-distance limit of members of the family. -/
def IsRankDense {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (𝒰 : Set (Submodule R W)) : Prop :=
  ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι, ∀ ε : ℝ≥0∞, 0 < ε →
    ∃ T ∈ generatedFamily 𝒰 ι, rel ι S T + rel ι T S < ε

/-- ContinuousRankLatticesAndFiltrations 9.3: a family of maps `φ ι` from submodules of `W^ι` to
submodules of `W'^ι` is a morphism of the submodule systems `D → D'` if it maps distinguished
subspaces to distinguished subspaces, is a bounded-lattice homomorphism on them, and commutes with
images and preimages under matrices. -/
structure IsSystemHom {R : Type u} {W : Type v} {W' : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] [AddCommGroup W'] [Module R W'] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (D' : (ι : Type) → Set (Submodule R (ι → W')))
    (φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop where
  mapsTo : ∀ {ι : Type} [Finite ι] {A}, A ∈ D ι → φ ι A ∈ D' ι
  map_bot : ∀ (ι : Type) [Finite ι], φ ι ⊥ = ⊥
  map_top : ∀ (ι : Type) [Finite ι], φ ι ⊤ = ⊤
  map_inf : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊓ B) = φ ι A ⊓ φ ι B
  map_sup : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → φ ι (A ⊔ B) = φ ι A ⊔ φ ι B
  map_image : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → φ κ (A.map (matrixAct t)) = (φ ι A).map (matrixAct t)
  map_preimage : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → φ ι (B.comap (matrixAct t)) = (φ κ B).comap (matrixAct t)

/-- ContinuousRankLatticesAndFiltrations 12.1: an action of the group `{g | P g}` on a finite-mass
system by rank-preserving morphisms: each `φ g` is a morphism of the system to itself that
preserves rank, `φ 1` is the identity and `φ (g h) = φ g ∘ φ h` on distinguished subspaces. -/
structure IsRankPreservingAction {G : Type*} [Group G] (P : G → Prop) {R : Type u} {W : Type v}
    [CommRing R] [AddCommGroup W] [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (φ : G → (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W)) : Prop where
  isSystemHom : ∀ g, P g → IsSystemHom D D (φ g)
  rel_bot_eq : ∀ g, P g → ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι, rel ι (φ g ι S) ⊥ = rel ι S ⊥
  map_one : ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι, φ 1 ι S = S
  map_mul : ∀ g h, P g → P h → ∀ (ι : Type) [Finite ι], ∀ S ∈ D ι,
    φ (g * h) ι S = φ g ι (φ h ι S)

/-- LatticeSystemsWithRealScalingAndPlaces Conventions and ContinuousRankLatticesAndFiltrations 9.2:
the power `o^ι = {x ∈ W^ι : x_i ∈ o for every i}` of a submodule `o` of `W`. -/
def coordPower {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (o : Submodule R W) (ι : Type) : Submodule R (ι → W) :=
  Submodule.pi Set.univ fun _ => o

/-- LatticeSystemsWithRealScalingAndPlaces Conventions and ContinuousRankLatticesAndFiltrations 9.2:
the direct sum `A ⊕ B ⊆ W^(ι ⊕ κ)` of `A ⊆ W^ι` and `B ⊆ W^κ`. -/
def coordSum {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type}
    (A : Submodule R (ι → W)) (B : Submodule R (κ → W)) : Submodule R (ι ⊕ κ → W) :=
  A.comap (LinearMap.funLeft R W Sum.inl) ⊓ B.comap (LinearMap.funLeft R W Sum.inr)

/-- LatticeSystemsWithRealScalingAndPlaces 3.1: a lattice system over `R` is a complete strict
measured submodule system with the unit lattice `o` (axiom (L1): `o^1` is a lattice, hence
distinguished), sublattices `L ι` of lattices containing `o^ι` at finite relative size from it (L2),
closed under the operations of (L3) and under limits (L4), and a flow `shift` of order automorphisms
of each `L ι` preserving `rel` (L5), with `o^ι ⊆ shift_s(o^ι)` of relative size `s · card ι` for
`s ≥ 0` (L6), commuting with the operations (L7). -/
structure IsLatticeSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsStrictCompleteSystem D rel where
  lattices_subset : ∀ (ι : Type) [Finite ι], L ι ⊆ D ι
  coordPower_mem : ∀ (ι : Type) [Finite ι], coordPower o ι ∈ L ι
  inf_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊓ B ∈ L ι
  sup_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊔ B ∈ L ι
  rel_coordPower_lt_top : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι A (coordPower o ι) < ∞
  rel_coordPower_lt_top' : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι (coordPower o ι) A < ∞
  inf_comap_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A ⊓ B.comap (matrixAct t) ∈ L ι
  map_sup_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A.map (matrixAct t) ⊔ B ∈ L κ
  coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {A B}, A ∈ L ι → B ∈ L κ →
    coordSum A B ∈ L (ι ⊕ κ)
  map_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.map (matrixAct t) ∈ L κ
  comap_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.comap (matrixAct s) ∈ L κ
  mem_of_tendsto : ∀ {ι : Type} [Finite ι] {B} (A : ℕ → Submodule R (ι → W)), B ∈ D ι →
    (∀ n, A n ∈ L ι) → Tendsto (fun n => rel ι (A n) B + rel ι B (A n)) atTop (𝓝 0) → B ∈ L ι
  shift_mem : ∀ {ι : Type} [Finite ι] (s : ℝ) {A}, A ∈ L ι → shift ι s A ∈ L ι
  shift_zero : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → shift ι 0 A = A
  shift_add_apply : ∀ {ι : Type} [Finite ι] (s t : ℝ) {A}, A ∈ L ι →
    shift ι (s + t) A = shift ι s (shift ι t A)
  shift_le_shift_iff : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    (shift ι s A ≤ shift ι s B ↔ A ≤ B)
  rel_shift : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    rel ι (shift ι s A) (shift ι s B) = rel ι A B
  coordPower_le_shift : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    coordPower o ι ≤ shift ι s (coordPower o ι)
  rel_shift_coordPower : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    rel ι (shift ι s (coordPower o ι)) (coordPower o ι) = ENNReal.ofReal (s * Nat.card ι)
  shift_map_sup_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift κ u (A.map (matrixAct t) ⊔ B) = (shift ι u A).map (matrixAct t) ⊔ shift κ u B
  shift_inf_comap_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift ι u (A ⊓ B.comap (matrixAct t)) = shift ι u A ⊓ (shift κ u B).comap (matrixAct t)
  shift_map_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.map (matrixAct t)) = (shift ι u A).map (matrixAct t)
  shift_comap_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.comap (matrixAct s)) = (shift ι u A).comap (matrixAct s)
  shift_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] (u : ℝ) {A B}, A ∈ L ι → B ∈ L κ →
    shift (ι ⊕ κ) u (coordSum A B) = coordSum (shift ι u A) (shift κ u B)

/-- LatticeSystemsWithRealScalingAndPlaces 4.1: a closed system over `R` is a lattice system with
sublattices `C ι` of closed subspaces containing the lattices and `0`, closed under images, under
`S ∩ t⁻¹B` for closed `B` and under direct sums (C1), and a scaling flow `scale` preserving closed
subspaces, equal to `shift (−t)` on lattices and shrinking closed subspaces for `t ≥ 0` (C2), with
the identities of (C3), lattice truncations (C4), relative sizes computed by truncations (C5),
gluing of compatible truncations (C6) and the convergence of lattices to `o^ι` under the flow (C7).
-/
structure IsClosedSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsLatticeSystem D rel o L shift where
  closed_subset : ∀ (ι : Type) [Finite ι], C ι ⊆ D ι
  lattices_subset_closed : ∀ (ι : Type) [Finite ι], L ι ⊆ C ι
  bot_mem_closed : ∀ (ι : Type) [Finite ι], ⊥ ∈ C ι
  closed_inf_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊓ S' ∈ C ι
  closed_sup_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊔ S' ∈ C ι
  closed_map_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S}, S ∈ C ι →
    S.map (matrixAct t) ∈ C κ
  closed_inf_comap_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S B},
    S ∈ C ι → B ∈ C κ → S ⊓ B.comap (matrixAct t) ∈ C ι
  closed_coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S B}, S ∈ C ι → B ∈ C κ →
    coordSum S B ∈ C (ι ⊕ κ)
  scale_mem : ∀ {ι : Type} [Finite ι] (t : ℝ) {S}, S ∈ C ι → scale ι t S ∈ C ι
  scale_eq_shift : ∀ {ι : Type} [Finite ι] (t : ℝ) {A}, A ∈ L ι → scale ι t A = shift ι (-t) A
  scale_le_self : ∀ {ι : Type} [Finite ι] {t : ℝ} {S}, 0 ≤ t → S ∈ C ι → scale ι t S ≤ S
  scale_sup_scale_coordPower : ∀ {ι : Type} [Finite ι] (t φ : ℝ) {S}, S ∈ C ι →
    scale ι t S ⊔ scale ι φ (coordPower o ι) = scale ι t (S ⊔ scale ι (φ - t) (coordPower o ι))
  trunc_mem : ∀ {ι : Type} [Finite ι] (φ : ℝ) {S}, S ∈ C ι →
    S ⊔ scale ι φ (coordPower o ι) ∈ L ι
  rel_eq_iSup : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    rel ι S S' = ⨆ n : ℕ, rel ι (S ⊔ S' ⊔ scale ι n (coordPower o ι))
      (S' ⊔ scale ι n (coordPower o ι))
  exists_trunc_eq : ∀ {ι : Type} [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ L ι) →
    (∀ n : ℕ, A n = A (n + 1) ⊔ scale ι n (coordPower o ι)) →
      ∃ S ∈ C ι, ∀ n : ℕ, S ⊔ scale ι n (coordPower o ι) = A n
  tendsto_rel_scale : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι →
    Tendsto (fun φ : ℝ => rel ι A (scale ι (-φ) (coordPower o ι)) +
      rel ι (scale ι φ (coordPower o ι)) A) atTop (𝓝 0)

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: `S` is pure if it is closed, `S ⊆ o^ι`, and
`S ∩ scale_t(o^ι) = scale_t(S)` for every `t ≥ 0`. -/
def IsPureSubspace {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W))) (o : Submodule R W)
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (ι : Type)
    (S : Submodule R (ι → W)) : Prop :=
  S ∈ C ι ∧ S ≤ coordPower o ι ∧ ∀ t : ℝ, 0 ≤ t → S ⊓ scale ι t (coordPower o ι) = scale ι t S

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: the local rank `lr(S) = rel(S, scale_1(o^ι))` of a
closed `S ⊆ o^ι`. -/
def closedLocalRank {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (ι : Type) (S : Submodule R (ι → W)) : ℝ :=
  (rel ι S (scale ι 1 (coordPower o ι))).toReal

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: the `v`-scalar condition: `v` is additive on nonzero
integers, and `q · S = scale_(v(q))(S)` for every closed `S` and every integer `q ≠ 0`, acting
through `ℤ → R`. -/
def IsScalarCondition {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (v : ℤ → ℝ) : Prop :=
  (∀ q q' : ℤ, q ≠ 0 → q' ≠ 0 → v (q * q') = v q + v q') ∧
    ∀ (ι : Type) [Finite ι] (q : ℤ), q ≠ 0 → ∀ S ∈ C ι,
      S.map ((q : R) • (LinearMap.id : (ι → W) →ₗ[R] (ι → W))) = scale ι (v q) S

/-- EntropyProfilesAndGaussianModels 1.1: a coordinate alphabet: a type of coordinates with an
alphabet `Fin (card n)` of at least two letters at each coordinate `n`. -/
structure Alphabet where
  /-- The coordinates. -/
  Coord : Type u
  /-- The number of letters at each coordinate. -/
  card : Coord → ℕ
  two_le_card : ∀ n, 2 ≤ card n

namespace Alphabet

/-- EntropyProfilesAndGaussianModels 1.1: every coordinate has the letter `0`. -/
instance (A : Alphabet.{u}) (n : A.Coord) : NeZero (A.card n) :=
  ⟨by have := A.two_le_card n; omega⟩

/-- EntropyProfilesAndGaussianModels 1.1: the sample space `Ω = ∏_n Fin (card n)`. -/
abbrev Space (A : Alphabet.{u}) : Type u :=
  (n : A.Coord) → Fin (A.card n)

/-- EntropyProfilesAndGaussianModels 1.1: the finite product `Ω_I = ∏_(n ∈ I) Fin (card n)`. -/
abbrev Block (A : Alphabet.{u}) (I : Finset A.Coord) : Type u :=
  (n : I) → Fin (A.card n)

/-- EntropyProfilesAndGaussianModels 1.1: the extension by zero `ext : Ω_I → Ω`, equal to `a` on
`I` and to `0` off `I`. -/
def zeroExtend (A : Alphabet.{u}) (I : Finset A.Coord) (a : A.Block I) : A.Space := by
  classical
  exact fun n => if h : n ∈ I then a ⟨n, h⟩ else 0

/-- EntropyProfilesAndGaussianModels 1.2: the coordinate partition `π_I`: two points are related
when they agree on `I`. -/
def agreeOn (A : Alphabet.{u}) (I : Finset A.Coord) : Setoid A.Space :=
  Setoid.ker fun (ω : A.Space) (n : I) => ω n

/-- EntropyProfilesAndGaussianModels 1.2: the partition `π^I`: two points are related when they
agree off `I`. -/
def agreeOff (A : Alphabet.{u}) (I : Finset A.Coord) : Setoid A.Space :=
  Setoid.ker fun (ω : A.Space) (n : {n // n ∉ I}) => ω n

/-- EntropyProfilesAndGaussianModels 3.1: `H(I) = Σ_(n ∈ I) log card(n)`, in nats. -/
def fullEntropy (A : Alphabet.{u}) (I : Finset A.Coord) : ℝ :=
  ∑ n ∈ I, Real.log (A.card n)

/-- EntropyProfilesAndGaussianModels 3.1: the entropy `H_I(Y)` of a partition on `I`: the entropy,
under the uniform law of `Ω_I`, of the label sending `a` to its class in the trace of `Y` on the
slice, the partition of `Ω_I` pulled back along the extension by zero. -/
def traceEntropy (A : Alphabet.{u}) (I : Finset A.Coord) (Y : Setoid A.Space) : ℝ := by
  classical
  exact TauCeti.labelEntropy (uniformOn (Set.univ : Set (A.Block I)))
    (fun a => Quotient.mk (Y.comap (A.zeroExtend I)) a)

/-- EntropyProfilesAndGaussianModels 4.1: a path `x : ℝ → Setoid Ω` is a filtration on `I` if it
is increasing, has finitely many values, is constant on an interval `(t − ε, t]` to the left of
every `t`, takes the values `⊥` and `⊤`, is supported on `I` at positive times, and at times
`t ≤ 0` equals its restriction `x_t ⊔ π_I` met with `π^I`. -/
structure IsPartitionFiltration (A : Alphabet.{u}) (I : Finset A.Coord)
    (x : ℝ → Setoid A.Space) : Prop where
  monotone : Monotone x
  finite_range : (range x).Finite
  locally_const_left : ∀ t, ∃ ε > 0, ∀ s ∈ Ioc (t - ε) t, x s = x t
  exists_eq_bot : ∃ t, x t = ⊥
  exists_eq_top : ∃ t, x t = ⊤
  agreeOn_le : ∀ t, 0 < t → A.agreeOn I ≤ x t
  eq_inf_agreeOff : ∀ t, t ≤ 0 → x t = (x t ⊔ A.agreeOn I) ⊓ A.agreeOff I

/-- EntropyProfilesAndGaussianModels 4.1: two paths are on a common chain over `I` if every
restricted level `x_s ⊔ π_I` is comparable with every restricted level `x'_t ⊔ π_I`. -/
def IsOnCommonChain (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : Prop :=
  ∀ s t, x s ⊔ A.agreeOn I ≤ x' t ⊔ A.agreeOn I ∨ x' t ⊔ A.agreeOn I ≤ x s ⊔ A.agreeOn I

/-- EntropyProfilesAndGaussianModels 4.2: the dilation `D_ξ x : t ↦ x_(t/ξ)`. -/
def pathDilation (A : Alphabet.{u}) (ξ : ℝ) (x : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => x (t / ξ)

/-- EntropyProfilesAndGaussianModels 4.2: the sum of two paths: their join at times `t ≤ 0` and
their meet at times `t > 0`. -/
def pathSum (A : Alphabet.{u}) (x x' : ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then x t ⊔ x' t else x t ⊓ x' t

/-- EntropyProfilesAndGaussianModels 2.1: a renaming on `I`: a permutation of `Ω` that fixes the
coordinates off `I` and maps points that agree on `I` to points that agree on `I`. -/
def IsRenamingOn (A : Alphabet.{u}) (I : Finset A.Coord) (g : Equiv.Perm A.Space) : Prop :=
  (∀ ω n, n ∉ I → g ω n = ω n) ∧ ∀ ω ω', (∀ n ∈ I, ω n = ω' n) → ∀ n ∈ I, g ω n = g ω' n

/-- EntropyProfilesAndGaussianModels 5.1: the entropy quantile
`q_x(h) = sup {t : H_I(x_t ⊔ π_I) ≥ h}`. -/
def profileQuantile (A : Alphabet.{u}) (I : Finset A.Coord) (x : ℝ → Setoid A.Space) (h : ℝ) :
    ℝ :=
  sSup {t | h ≤ A.traceEntropy I (x t ⊔ A.agreeOn I)}

/-- EntropyProfilesAndGaussianModels 5.3: the profile pairing
`⟨x, x'⟩_I = ∫_0^(H(I)) q_x q_x' dh`. -/
def profilePairing (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : ℝ :=
  ∫ h in Ioc 0 (A.fullEntropy I), A.profileQuantile I x h * A.profileQuantile I x' h

end Alphabet

/-- EntropyProfilesAndGaussianModels, Conventions: the distinguished one-coordinate subspaces of a
submodule system, the submodules `V` of `W` whose power `V^1` is distinguished, ordered by
inclusion. -/
abbrev DistOneCoord {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Type v :=
  {V : Submodule R W // Submodule.pi Set.univ (fun _ : Unit => V) ∈ D Unit}

/-- EntropyProfilesAndGaussianModels, Conventions: the rank `rel(V^1, 0)` of a one-coordinate
subspace `V`, as a real number. -/
def oneCoordRank {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) (V : Submodule R W) :
    ℝ :=
  (rel Unit (Submodule.pi Set.univ fun _ : Unit => V) ⊥).toReal

/-- EntropyProfilesAndGaussianModels 7.1 (with ContinuousRankLatticesAndFiltrations 9.2): the
rectangle product `S ⊠ T ⊆ W^(ι × κ)` of `S ⊆ W^ι` and `T ⊆ W^κ`, the arrays all of whose columns
lie in `S` and all of whose rows lie in `T`. -/
def rectangleProduct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    (S : Submodule R (ι → W)) (T : Submodule R (κ → W)) : Submodule R (ι × κ → W) :=
  (⨅ k, S.comap (LinearMap.pi fun i => LinearMap.proj (R := R) (φ := fun _ : ι × κ => W) (i, k))) ⊓
    ⨅ i, T.comap (LinearMap.pi fun k => LinearMap.proj (R := R) (φ := fun _ : ι × κ => W) (i, k))

/-- EntropyProfilesAndGaussianModels 7.1: two families are independent if
`rank(S ⊠ T) = rank(S) · rank(T)` for all finite `ι, κ`, all `S ∈ 𝒲(ι)` and all `T ∈ 𝒲'(κ)`. -/
def AreIndependentClasses {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (𝒲 𝒲' : (ι : Type) → Set (Submodule R (ι → W))) : Prop :=
  ∀ (ι κ : Type) [Finite ι] [Finite κ], ∀ S ∈ 𝒲 ι, ∀ T ∈ 𝒲' κ,
    rel (ι × κ) (rectangleProduct S T) ⊥ = rel ι S ⊥ * rel κ T ⊥

/-- EntropyProfilesAndGaussianModels 10.1: a map `F` from paths to filtrations of a lattice with
rank `val` has the Gaussian chain law for `Q` if, for all `x, x'` with `Q(x)`, `Q(x')` that are
filtrations on `I` on a common chain over `I`, and all reals `p, q, r` with `p² = ⟨x, x⟩_I`,
`pq = ⟨x, x'⟩_I` and `q² + r² = ⟨x', x'⟩_I`, the joint step ranks are the Gaussian quadrant
probabilities `rank((F x)_a ⊓ (F x')_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for independent standard
normal `Z₁, Z₂`. -/
def Alphabet.IsGaussianOnChains (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    {L : Type*} [Lattice L] (val : L → ℝ) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop :=
  ∀ (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Q x → Q x' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I x' → A.IsOnCommonChain I x x' →
    ∀ p q r : ℝ, p ^ 2 = A.profilePairing I x x → p * q = A.profilePairing I x x' →
      q ^ 2 + r ^ 2 = A.profilePairing I x' x' → ∀ a b,
        val (F x a ⊓ F x' b) =
          ((gaussianReal 0 1).prod (gaussianReal 0 1)).real
            {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

namespace Alphabet

/-- EntropyProfilesAndGaussianModels 2.1 and 4.2: the transport `g·x` of a path by a permutation
`g` of `Ω`, levelwise `g·Y = Y.comap g⁻¹`. -/
def pathTransport (A : Alphabet.{u}) (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => (x t).comap g.symm

/-- EntropyProfilesAndGaussianModels 2.1: membership in the renaming group `𝒢`, the permutations
of `Ω` that are renamings on some finite set of coordinates. -/
def IsFiniteRenaming (A : Alphabet.{u}) (g : Equiv.Perm A.Space) : Prop :=
  ∃ I, A.IsRenamingOn I g

/-- EntropyProfilesAndGaussianModels 4.1: a path is finitely supported if it is a filtration on
some finite set of coordinates. -/
def IsFinitelySupported (A : Alphabet.{u}) (x : ℝ → Setoid A.Space) : Prop :=
  ∃ I, A.IsPartitionFiltration I x

/-- EntropyProfilesAndGaussianModels 4.2: the one-step path `F(Y)`, equal to `⊥` for `t ≤ 0`, to
`Y` for `0 < t ≤ 1` and to `⊤` for `t > 1`. -/
def oneStepPath (A : Alphabet.{u}) (Y : Setoid A.Space) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⊥ else if t ≤ 1 then Y else ⊤

/-- EntropyProfilesAndGaussianModels 4.2: the lift `L^I_ϱ x`, equal to `x^I_(t−ϱ) ⊓ π^I` for
`t ≤ 0` and to `x^I_(t−ϱ)` for `t > 0`, where `x^I_s = x_s ⊔ π_I`. -/
def pathLift (A : Alphabet.{u}) (I : Finset A.Coord) (ϱ : ℝ) (x : ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then (x (t - ϱ) ⊔ A.agreeOn I) ⊓ A.agreeOff I else x (t - ϱ) ⊔ A.agreeOn I

/-- EntropyProfilesAndGaussianModels 4.2: the sum `Σ_j x_j` of a family of paths: the join of the
`x_j(t)` for `t ≤ 0` and their meet for `t > 0`; for the empty family it is `zero`. -/
def pathFamilySum (A : Alphabet.{u}) {ι : Type*} (x : ι → ℝ → Setoid A.Space) :
    ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⨆ j, x j t else ⨅ j, x j t

/-- EntropyProfilesAndGaussianModels 4.6: a block-copy datum with `numBlocks = m` blocks: pairwise
disjoint finite sets `I_0, …, I_(m−1)`, integers `q_j ≥ 1`, and for each `j` and `k < q_j` an
element `g_jk ∈ 𝒢` and a finite set `I'_jk` with `g_jk·π_(I_j) = π_(I'_jk)` and
`g_jk·π^(I_j) = π^(I'_jk)`, the `I'_jk` pairwise disjoint over all pairs `(j, k)`. -/
structure BlockCopyDatum (A : Alphabet.{u}) where
  /-- The number `m` of blocks. -/
  numBlocks : ℕ
  /-- The blocks `I_j`. -/
  blockSet : Fin numBlocks → Finset A.Coord
  pairwiseDisjoint_blockSet : Pairwise fun j j' => Disjoint (blockSet j) (blockSet j')
  /-- The multiplicities `q_j`. -/
  blockMult : Fin numBlocks → ℕ
  one_le_blockMult : ∀ j, 1 ≤ blockMult j
  /-- The transports `g_jk`. -/
  transportPerm : (j : Fin numBlocks) → Fin (blockMult j) → Equiv.Perm A.Space
  isFiniteRenaming : ∀ j k, A.IsFiniteRenaming (transportPerm j k)
  /-- The copies `I'_jk`. -/
  copySet : (j : Fin numBlocks) → Fin (blockMult j) → Finset A.Coord
  transport_agreeOn : ∀ j k, (A.agreeOn (blockSet j)).comap (transportPerm j k).symm =
    A.agreeOn (copySet j k)
  transport_agreeOff : ∀ j k, (A.agreeOff (blockSet j)).comap (transportPerm j k).symm =
    A.agreeOff (copySet j k)
  pairwiseDisjoint_copySet : Pairwise fun p p' : (Σ j, Fin (blockMult j)) =>
    Disjoint (copySet p.1 p.2) (copySet p'.1 p'.2)

/-- EntropyProfilesAndGaussianModels 4.6: the block power
`pow_c(x) = Σ_j D_(1/√q_j)(Σ_k g_jk·x_j)` of paths `x_0, …, x_(m−1)`. -/
def BlockCopyDatum.blockPower {A : Alphabet.{u}} (c : A.BlockCopyDatum)
    (x : Fin c.numBlocks → ℝ → Setoid A.Space) : ℝ → Setoid A.Space :=
  A.pathFamilySum fun j => A.pathDilation (1 / Real.sqrt (c.blockMult j))
    (A.pathFamilySum fun k : Fin (c.blockMult j) => A.pathTransport (c.transportPerm j k) (x j))

end Alphabet

/-- EntropyProfilesAndGaussianModels 8.2: a row allocation of `(v, sh)`: a real matrix `w ≥ 0`
vanishing where `v` does, with all row sums `1` and column sums `sh_i`. -/
def IsRowAllocationOf {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℤ) (sh : Fin n → ℝ)
    (w : Matrix (Fin m) (Fin n) ℝ) : Prop :=
  (∀ j i, 0 ≤ w j i) ∧ (∀ j i, v j i = 0 → w j i = 0) ∧ (∀ j, ∑ i, w j i = 1) ∧
    ∀ i, ∑ j, w j i = sh i

/-- EntropyProfilesAndGaussianModels 8.2: `E(v, w) = Σ_(j,i) (w_ji log abs(v_ji) + negMulLog(w_ji))`
over the entries with `v_ji ≠ 0`. -/
def allocationEntropy {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℤ) (w : Matrix (Fin m) (Fin n) ℝ) :
    ℝ :=
  ∑ j, ∑ i, if v j i = 0 then 0 else w j i * Real.log |(v j i : ℝ)| + Real.negMulLog (w j i)

/-- EntropyProfilesAndGaussianModels 10.2: two filtrations have Gaussian quadrant ranks if there
are reals `p, q, r` with `rank(y_a ⊓ y'_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for all `a, b`. -/
def HasGaussianQuadrants {L : Type*} [Lattice L] (val : L → ℝ) (y y' : ℝ → L) : Prop :=
  ∃ p q r : ℝ, ∀ a b, val (y a ⊓ y' b) =
    ((gaussianReal 0 1).prod (gaussianReal 0 1)).real {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

/-- EntropyProfilesAndGaussianModelsPartII, Conventions: the steps `(F x)_a`, `Q(x)`, `a ∈ ℝ`, of a
map `F` from paths to filtrations of `L ≃o Sub(1)`, as one-coordinate subspaces of `W`; the step
family of `(M, F, Q)` is the family they generate. -/
def Alphabet.stepSet (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))} {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (Q : (ℝ → Setoid A.Space) → Prop) : Set (Submodule R W) :=
  {U | ∃ x a, Q x ∧ U = e (F x a)}

/-- EntropyProfilesAndGaussianModelsPartII 5.1: a Gaussian geometry over a commutative ring `R`: a
finite-mass system `M` over `R` of mass `1`, a map `F` from paths to L² filtrations of `M`, and an
action `g ↦ φ_g` of `𝒢` on `M` by rank-preserving morphisms, such that for finitely supported
filtrations: (equivariance) `φ_g((F x)_a) = (F(g·x))_a`; (chain) the Gaussian chain law; (normal)
Gaussian quadrant ranks for every pair; (scale) `F(D_ξ x) = ξ·F x` for `ξ > 0`; (add)
`F(x + x') = F x ∗ F x'` on disjoint sets; (lift) `F(L^I_ϱ x) = ϱ·F(F(π_I)) ∗ F x` and (dist lift)
`d(F(L^I_ϱ x), F(L^I_ϱ x')) = d(F x, F x')` for `ϱ ≥ 0` and `x, x'` on `I`; and (power)
`rank Σ_i v_i·(F(pow_c(x_i)))_(a_i) = rank Σ_i v_i·(F(Σ_j x_ij))_(a_i)` for every block-copy datum
`c`, every matrix `v` over `R`, labels `x_ij` on the blocks and levels `a_i`. It is stated, as in
that companion file, on every coordinate alphabet `A`: EntropyProfilesAndGaussianModelsPartII
states 5.1 on the mixed alphabet, and ArithmeticGaussianGeometriesPartII (Conventions) reads its
clauses on every coordinate alphabet. -/
structure Alphabet.IsGaussianGeometry (A : Alphabet.{u}) {R : Type w} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W)) :
    Prop where
  finiteMass : IsFiniteMassSystem D rel
  mass_eq_one : rel Unit ⊤ ⊥ = 1
  sqIntegrable : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x)
  rankPreservingAction : IsRankPreservingAction A.IsFiniteRenaming D rel φ
  equivariant : ∀ (g : Equiv.Perm A.Space) (x : ℝ → Setoid A.Space) (a : ℝ),
    A.IsFiniteRenaming g → A.IsFinitelySupported x →
      φ g Unit (Submodule.pi Set.univ fun _ : Unit => (e (F x a) : Submodule R W)) =
        Submodule.pi Set.univ fun _ : Unit => (e (F (A.pathTransport g x) a) : Submodule R W)
  gaussianOnChains :
    A.IsGaussianOnChains A.IsFinitelySupported (fun S => oneCoordRank rel (e S)) F
  gaussianQuadrants : ∀ x x' : ℝ → Setoid A.Space, A.IsFinitelySupported x →
    A.IsFinitelySupported x' → HasGaussianQuadrants (fun S => oneCoordRank rel (e S)) (F x) (F x')
  apply_pathDilation : ∀ (x : ℝ → Setoid A.Space) (ξ : ℝ≥0), 0 < ξ → A.IsFinitelySupported x →
    F (A.pathDilation ξ x) = filtrationDilation ξ (F x)
  apply_pathSum : ∀ (I I' : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Disjoint I I' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I' x' →
      F (A.pathSum x x') = supConv (F x) (F x')
  apply_pathLift : ∀ (I : Finset A.Coord) (x : ℝ → Setoid A.Space) (ϱ : ℝ≥0),
    A.IsPartitionFiltration I x →
      F (A.pathLift I ϱ x) = supConv (filtrationDilation ϱ (F (A.oneStepPath (A.agreeOn I)))) (F x)
  dist_pathLift : ∀ (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) (ϱ : ℝ≥0),
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I x' →
      filtrationDist (fun S => oneCoordRank rel (e S)) (F (A.pathLift I ϱ x))
          (F (A.pathLift I ϱ x')) =
        filtrationDist (fun S => oneCoordRank rel (e S)) (F x) (F x')
  rank_colSpan_blockPower : ∀ (c : A.BlockCopyDatum) (m n : ℕ) (v : Matrix (Fin m) (Fin n) R)
    (x : Fin n → Fin c.numBlocks → ℝ → Setoid A.Space),
    (∀ i j, A.IsPartitionFiltration (c.blockSet j) (x i j)) → ∀ a : Fin n → ℝ,
      rel (Fin m) (colSpan (fun i => (e (F (c.blockPower (x i)) (a i)) : Submodule R W)) v) ⊥ =
        rel (Fin m) (colSpan (fun i => (e (F (A.pathFamilySum (x i)) (a i)) : Submodule R W)) v) ⊥

/-- RealisationOfMatrixRankFunctionalsPartII 3.1: a morphism `Φ : C → C'` of closed systems over
`R`: maps `Φ ι` that send closed subspaces to closed subspaces, preserve `rel` and send `o^ι` to
`o'^ι`, and commute with `+`, with images `S ↦ tS` under matrices over `R`, with
`(S, B) ↦ S ∩ t⁻¹B`, with direct sums and with every `scale_t`, all on closed subspaces. -/
structure IsClosedSystemHom {R : Type u} [CommRing R] {W : Type v} {W' : Type w}
    [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C' : (ι : Type) → Set (Submodule R (ι → W')))
    (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
    (o' : Submodule R W')
    (scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
    (Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop where
  mapsTo : ∀ (ι : Type) [Finite ι], Set.MapsTo (Φ ι) (C ι) (C' ι)
  rel_apply : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    rel' ι (Φ ι S) (Φ ι S') = rel ι S S'
  apply_coordPower : ∀ (ι : Type) [Finite ι], Φ ι (coordPower o ι) = coordPower o' ι
  apply_sup : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    Φ ι (S ⊔ S') = Φ ι S ⊔ Φ ι S'
  apply_map : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S}, S ∈ C ι →
    Φ κ (S.map (matrixAct t)) = (Φ ι S).map (matrixAct t)
  apply_inf_comap : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S B}, S ∈ C ι →
    B ∈ C κ → Φ ι (S ⊓ B.comap (matrixAct t)) = Φ ι S ⊓ (Φ κ B).comap (matrixAct t)
  apply_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S B}, S ∈ C ι → B ∈ C κ →
    Φ (ι ⊕ κ) (coordSum S B) = coordSum (Φ ι S) (Φ κ B)
  apply_scale : ∀ {ι : Type} [Finite ι] (t : ℝ) {S}, S ∈ C ι →
    Φ ι (scale ι t S) = scale' ι t (Φ ι S)

/-- RealisationOfMatrixRankFunctionalsPartII 3.1: an isomorphism of closed systems: a morphism that
is a bijection from the closed subspaces of `C` onto those of `C'` in every finite set of
coordinates. -/
def IsClosedSystemIso {R : Type u} [CommRing R] {W : Type v} {W' : Type w}
    [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C' : (ι : Type) → Set (Submodule R (ι → W')))
    (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
    (o' : Submodule R W')
    (scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
    (Φ : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')) : Prop :=
  IsClosedSystemHom C rel o scale C' rel' o' scale' Φ ∧
    ∀ (ι : Type) [Finite ι], Set.BijOn (Φ ι) (C ι) (C' ι)

/-- ArithmeticGaussianGeometries 2.1: a saturated realisation of a finite-mass system `M` over a
commutative `A`-algebra `K`, read over `A`, in a closed system `T` over `A`: maps `r ι` from the
submodules of `V^ι` to those of `W^ι` that are monotone on distinguished subspaces and satisfy, for
distinguished `S`, `S'`, `S''` and every matrix `t` over `A` (acting on `M` through `A → K`): (R1)
`r S` is pure with `lr(r S) = rank S`; (R2) `r (S ⊕ S') = r S ⊕ r S'`; (R3)
`r (S ∩ t⁻¹S'') = r S ∩ t⁻¹(r S'')`; (R4) `t · r S ⊆ r (t S)`. For `K = A` this is a saturated
realisation of `M` in `T`. -/
structure IsSaturatedRealisation {A : Type u} {K : Type w} [CommRing A] [CommRing K]
    [Algebra A K] {V : Type*} [AddCommGroup V] [Module K V] {W : Type v} [AddCommGroup W]
    [Module A W] (DM : (ι : Type) → Set (Submodule K (ι → V)))
    (relM : (ι : Type) → Submodule K (ι → V) → Submodule K (ι → V) → ℝ≥0∞)
    (C : (ι : Type) → Set (Submodule A (ι → W)))
    (rel : (ι : Type) → Submodule A (ι → W) → Submodule A (ι → W) → ℝ≥0∞)
    (o : Submodule A W) (scale : (ι : Type) → ℝ → Submodule A (ι → W) → Submodule A (ι → W))
    (r : (ι : Type) → Submodule K (ι → V) → Submodule A (ι → W)) : Prop where
  apply_mono : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ DM ι → S' ∈ DM ι → S ≤ S' → r ι S ≤ r ι S'
  isPure : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι → IsPureSubspace C o scale ι (r ι S)
  closedLocalRank_eq : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι →
    closedLocalRank rel o scale ι (r ι S) = (relM ι S ⊥).toReal
  apply_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S S'}, S ∈ DM ι → S' ∈ DM κ →
    r (ι ⊕ κ) (coordSum S S') = coordSum (r ι S) (r κ S')
  apply_inf_comap : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι A) {S S''},
    S ∈ DM ι → S'' ∈ DM κ →
      r ι (S ⊓ S''.comap (matrixAct (t.map (algebraMap A K)))) =
        r ι S ⊓ (r κ S'').comap (matrixAct t)
  map_le_apply_map : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι A) {S}, S ∈ DM ι →
    (r ι S).map (matrixAct t) ≤ r κ (S.map (matrixAct (t.map (algebraMap A K))))

/-- ArithmeticGaussianGeometriesPartII 4.1: residue data `(N, Φ, φN; red)` over a field `k` of a
Gaussian geometry `(M, F, φ)` over `ℚ` and a saturated realisation `r` of `M`, read over `ℤ`, in a
closed system `T` over `ℤ` with relative size `rel`: a Gaussian geometry `(N, Φ, φN)` over `k` and
maps `red ι` from the submodules of `V^ι` to those of `V'^ι`, sending distinguished subspaces to
distinguished ones and monotone on them, such that for distinguished `S`, `S'`, finitely supported
`x`, real `a`, `g` in the renaming group and integer matrices `t` (acting through `ℤ → ℚ` on `M`,
through `ℤ → k` on `N`): (N1) `rank(red S) = rank S`; (N2) `red((F x)_a) = (Φ x)_a`; (N3)
`red(φ_g S) = φN_g(red S)`; (N4) `red(S ⊕ S') = red S ⊕ red S'`; (N5) `t̄ · red S ⊆ red(t S)` and
`rel_N(red(t S), t̄ · red S) ≤ rel_T(r(t S), t · r S)`, the image defect of `r` at `(t, S)`. -/
structure Alphabet.IsResidueData (A : Alphabet.{u}) {V : Type v} [AddCommGroup V] [Module ℚ V]
    (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V))
    {W : Type w} [AddCommGroup W]
    (rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞)
    (r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)) {k : Type*} [Field k]
    {V' : Type*} [AddCommGroup V'] [Module k V'] (DN : (ι : Type) → Set (Submodule k (ι → V')))
    (relN : (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V') → ℝ≥0∞) {𝔏' : Type*}
    [CompleteLattice 𝔏'] (eN : 𝔏' ≃o DistOneCoord DN) (Φ : (ℝ → Setoid A.Space) → ℝ → 𝔏')
    (φN : Equiv.Perm A.Space → (ι : Type) → Submodule k (ι → V') → Submodule k (ι → V'))
    (red : (ι : Type) → Submodule ℚ (ι → V) → Submodule k (ι → V')) : Prop where
  isGaussianGeometry : A.IsGaussianGeometry DN relN eN Φ φN
  mapsTo : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι → red ι S ∈ DN ι
  apply_mono : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ DM ι → S' ∈ DM ι → S ≤ S' →
    red ι S ≤ red ι S'
  rel_bot_eq : ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι → relN ι (red ι S) ⊥ = relM ι S ⊥
  apply_step : ∀ (x : ℝ → Setoid A.Space) (a : ℝ), A.IsFinitelySupported x →
    red Unit (coordPower (e (F x a) : Submodule ℚ V) Unit) =
      coordPower (eN (Φ x a) : Submodule k V') Unit
  apply_act : ∀ g, A.IsFiniteRenaming g → ∀ {ι : Type} [Finite ι] {S}, S ∈ DM ι →
    red ι (φ g ι S) = φN g ι (red ι S)
  apply_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S S'}, S ∈ DM ι → S' ∈ DM κ →
    red (ι ⊕ κ) (coordSum S S') = coordSum (red ι S) (red κ S')
  map_le_apply_map : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι ℤ) {S}, S ∈ DM ι →
    (red ι S).map (matrixAct (t.map (algebraMap ℤ k))) ≤
      red κ (S.map (matrixAct (t.map (algebraMap ℤ ℚ))))
  rel_apply_map_le : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι ℤ) {S}, S ∈ DM ι →
    relN κ (red κ (S.map (matrixAct (t.map (algebraMap ℤ ℚ)))))
        ((red ι S).map (matrixAct (t.map (algebraMap ℤ k)))) ≤
      rel κ (r κ (S.map (matrixAct (t.map (algebraMap ℤ ℚ))))) ((r ι S).map (matrixAct t))

/-- ArithmeticGaussianGeometriesPartII 5.1: an arithmetic Gaussian geometry: a Gaussian geometry
`(M, F, φ)` over `ℚ` such that (A1) the step families of finitely supported filtrations on disjoint
finite sets of coordinates are independent and (A2) the step family is dense for the rank distance;
at every prime `ℓ`, a closed system `T_ℓ` over `ℤ` (A3) with the scalar condition at `ℓ`, `v_ℓ` the
`ℓ`-adic valuation (A5), a saturated realisation `r_ℓ` of `M`, read over `ℤ`, in `T_ℓ` ((A6)–(A11)),
and an action `a^ℓ` of the renaming group on `T_ℓ` by automorphisms ((A12)) with
`a^ℓ_g(r_ℓ S) = r_ℓ(φ_g S)` ((A13)); the prime defect bound (A14): for step subspaces
`U_j = (F x_j)_(b_j)`, an integer `m × n` matrix `v` and `S_0 = ∏_j U_j`, `S_(i+1) = S_i + v_i·W`
with `S_n = W^m`, some row allocation `w` of `[1 | v]` with column sums `rank U_j` and
`rank S_(i+1) − rank S_i` has
`Σ_ℓ log ℓ · Σ_i rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w)`; and at every prime `P`,
residue data of `(M, F, φ; T_P, r_P)` over an algebraic closure `k_P` of `F_P` ((A15)–(A21)). The
place at `ℓ` of (A3), (A4), (A7) is the place of the one-coordinate part of `r_ℓ` with `B = X` and
`Λ = n` (LatticeSystemsWithRealScalingAndPlaces 12.2(a)); it is determined by `T_ℓ` and `r_ℓ` and is
not carried as data. The rank identity and the pairing bound apply at `P` to the residue data
`isResidueData P`: they ask for `CharP (k P) P`, which holds because `k P` is a field and a
`ZMod P`-algebra (`charP_of_injective_algebraMap`). -/
structure Alphabet.IsArithmeticGaussianGeometry (A : Alphabet.{u}) {V : Type v}
    [AddCommGroup V] [Module ℚ V] (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V))
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    (D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (o : (ℓ : ℕ) → Submodule ℤ (W ℓ)) (L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
    (shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
    (C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ)))
    (scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ))
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
    (act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ))
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    (DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P)))
    (relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞)
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    (eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P))
    (Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P)
    (φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P))
    (red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)) :
    Prop where
  isGaussianGeometry : A.IsGaussianGeometry DM relM e F φ
  independent_steps : ∀ I I' : Finset A.Coord, Disjoint I I' →
    AreIndependentClasses relM (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I)))
      (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I')))
  rankDense : IsRankDense DM relM (A.stepSet e F A.IsFinitelySupported)
  isClosedSystem : ∀ ℓ : ℕ, ℓ.Prime →
    IsClosedSystem (D ℓ) (rel ℓ) (o ℓ) (L ℓ) (shift ℓ) (C ℓ) (scale ℓ)
  isScalarCondition : ∀ ℓ : ℕ, ℓ.Prime →
    IsScalarCondition (C ℓ) (scale ℓ) fun q => (padicValInt ℓ q : ℝ)
  isSaturatedRealisation : ∀ ℓ : ℕ, ℓ.Prime →
    IsSaturatedRealisation DM relM (C ℓ) (rel ℓ) (o ℓ) (scale ℓ) (r ℓ)
  isClosedSystemIso_act : ∀ ℓ : ℕ, ℓ.Prime → ∀ g, A.IsFiniteRenaming g →
    IsClosedSystemIso (C ℓ) (rel ℓ) (o ℓ) (scale ℓ) (C ℓ) (rel ℓ) (o ℓ) (scale ℓ) (act ℓ g)
  act_one : ∀ ℓ : ℕ, ℓ.Prime → ∀ (ι : Type) [Finite ι], ∀ S ∈ C ℓ ι, act ℓ 1 ι S = S
  act_mul : ∀ ℓ : ℕ, ℓ.Prime → ∀ g h, A.IsFiniteRenaming g → A.IsFiniteRenaming h →
    ∀ (ι : Type) [Finite ι], ∀ S ∈ C ℓ ι, act ℓ (g * h) ι S = act ℓ g ι (act ℓ h ι S)
  act_realisation : ∀ ℓ : ℕ, ℓ.Prime → ∀ g, A.IsFiniteRenaming g → ∀ (ι : Type) [Finite ι],
    ∀ S ∈ DM ι, act ℓ g ι (r ℓ ι S) = r ℓ ι (φ g ι S)
  primeDefect : ∀ (m n : ℕ) (x : Fin m → ℝ → Setoid A.Space),
    (∀ j, A.IsFinitelySupported (x j)) → ∀ (b : Fin m → ℝ) (v : Matrix (Fin m) (Fin n) ℤ)
    (S : Fin (n + 1) → Submodule ℚ (Fin m → V)),
    S 0 = Submodule.pi Set.univ (fun j => (e (F (x j) (b j)) : Submodule ℚ V)) →
    (∀ i : Fin n, S i.succ = S i.castSucc ⊔
      colSpan (fun _ : Unit => (⊤ : Submodule ℚ V)) (Matrix.of fun q (_ : Unit) => (v q i : ℚ))) →
    S (Fin.last n) = ⊤ →
    ∃ w : Matrix (Fin m) (Fin (m + n)) ℝ,
      IsRowAllocationOf
        ((Matrix.fromCols (1 : Matrix (Fin m) (Fin m) ℤ) v).reindex (Equiv.refl _)
          finSumFinEquiv)
        (Fin.append (fun j => oneCoordRank relM (e (F (x j) (b j)))) fun i =>
          (relM (Fin m) (S i.succ) ⊥).toReal - (relM (Fin m) (S i.castSucc) ⊥).toReal) w ∧
      ∑' ℓ : Nat.Primes, ENNReal.ofReal (Real.log ((ℓ : ℕ) : ℝ)) *
          ∑ i : Fin n, rel ℓ (Fin m) (r ℓ (Fin m) (S i.succ))
            (r ℓ (Fin m) (S i.castSucc) ⊔
              colSpan (fun _ : Unit => o ℓ) (Matrix.of fun q (_ : Unit) => v q i)) ≤
        ENNReal.ofReal (allocationEntropy
          ((Matrix.fromCols (1 : Matrix (Fin m) (Fin m) ℤ) v).reindex (Equiv.refl _)
            finSumFinEquiv) w)
  isAlgClosed : ∀ P, IsAlgClosed (k P)
  isAlgebraic : ∀ P : Nat.Primes, Algebra.IsAlgebraic (ZMod P) (k P)
  isResidueData : ∀ P : Nat.Primes,
    A.IsResidueData DM relM e F φ (rel P) (r P) (DN P) (relN P) (eN P) (Φ P) (φN P) (red P)

/-- ArakelovDegreesOnArithmeticGaussianGeometries Layer 1 (ArithmeticGaussianGeometriesPartII
Layer 3): the image defect `ldef_r(t, S) = rel_T(r(tS), t · r S)` of a `κ × ι` matrix `t` over a
commutative ring `R` on a subspace `S` of `V^ι`, for maps `r` from the subspaces of `V^ι`, over an
`R`-algebra `K`, to those of `W^ι`, over `R`, and the relative size `rel` of the target; `t` acts on
`V^ι` through `R → K`. -/
def imageDefect {R : Type u} {K : Type w} [CommRing R] [CommRing K] [Algebra R K] {V : Type*}
    [AddCommGroup V] [Module K V] {W : Type v} [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (r : (ι : Type) → Submodule K (ι → V) → Submodule R (ι → W)) {ι κ : Type} [Fintype ι]
    (t : Matrix κ ι R) (S : Submodule K (ι → V)) : ℝ≥0∞ :=
  rel κ (r κ (S.map (matrixAct (t.map (algebraMap R K))))) ((r ι S).map (matrixAct t))

/-- ArithmeticGaussianGeometriesPartII 5.1: the global image defect
`gdef(t, S) = Σ_ℓ log ℓ · ldef_ℓ(t, S)` of an integer matrix `t` on a subspace `S` of `V^ι`, the
sum over all primes `ℓ`, taken in `[0, ∞]`, of the image defects of the realisations `r ℓ` in the
systems with relative sizes `rel ℓ`; `t` acts on `V^ι` through `ℤ → ℚ`. -/
def totalImageDefect {V : Type v} [AddCommGroup V] [Module ℚ V] {W : ℕ → Type w}
    [∀ ℓ, AddCommGroup (W ℓ)]
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)) {ι κ : Type}
    [Fintype ι] (t : Matrix κ ι ℤ) (S : Submodule ℚ (ι → V)) : ℝ≥0∞ :=
  ∑' ℓ : Nat.Primes, ENNReal.ofReal (Real.log ((ℓ : ℕ) : ℝ)) * imageDefect (rel ℓ) (r ℓ) t S

/-- ArakelovDegreesOnArithmeticGaussianGeometries 2.1: an Arakelov degree on the data of an
arithmetic Gaussian geometry: a family `deg ι` of real functions on the subspaces of `V^ι` such
that, for all finite `ι`, `κ`, all step-generated `S ⊆ V^ι` and `S' ⊆ V^κ` (members of the family
generated by the steps `(F x)_a`, `x` finitely supported) and every step subspace `U`:
(D1) `gdef(t, S) < ∞` for every integer matrix `t` with `ι` columns; (D2) `deg S ≤ 0`;
(D3) `deg(S ⊕ S') = deg S + deg S'`; (D4) `deg(e · S) = deg S` for every bijection `e : ι ≃ κ`,
where `e · S = {y | y ∘ e ∈ S}`; (D5) `deg(g · S) = deg S` for `g` in the renaming group;
(D6) `deg U ≥ −h(rank U)`, `h` the binary entropy; (D7) for an integer `κ × ι` matrix `g`
injective on integer vectors,
`deg(gS) ≥ deg S + gdef(g, S) − rank S · log max(g) − cost(g)`, with `max(g)` the largest absolute
entry and `cost(g) = Σ_k log(1 + n_k(g))`, `n_k(g)` the number of nonzero entries of row `k`; (D8)
for step-generated `S ⊆ V^(ι ⊕ κ)`,
`deg(pr S) + deg(flat S) ≥ deg S + gdef(pr, S) − card(ι ⊕ κ) · log 2`, where `pr` is the projection
onto the `ι` coordinates and `flat S = {y | (0, y) ∈ S}`. Nothing is asked off the step-generated
subspaces. -/
structure Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree (A : Alphabet.{u})
    {V : Type v} [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V))
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ))
    (deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ) : Prop where
  totalImageDefect_ne_top : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι ℤ) {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι → totalImageDefect rel r t S ≠ ⊤
  deg_nonpos : ∀ {ι : Type} [Finite ι] {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι → deg ι S ≤ 0
  deg_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S S'},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι →
    S' ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) κ →
      deg (ι ⊕ κ) (coordSum S S') = deg ι S + deg κ S'
  deg_relabel : ∀ {ι κ : Type} [Finite ι] [Finite κ] (σ : ι ≃ κ) {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι →
      deg κ (S.comap (LinearMap.funLeft ℚ V σ)) = deg ι S
  deg_act : ∀ g, A.IsFiniteRenaming g → ∀ {ι : Type} [Finite ι] {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι → deg ι (φ g ι S) = deg ι S
  neg_binEntropy_le_deg : ∀ (x : ℝ → Setoid A.Space) (a : ℝ), A.IsFinitelySupported x →
    -Real.binEntropy (oneCoordRank relM (e (F x a))) ≤
      deg Unit (coordPower (e (F x a) : Submodule ℚ V) Unit)
  deg_map_ge : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (g : Matrix κ ι ℤ),
    Function.Injective g.mulVec → ∀ {S},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) ι →
      deg ι S + (totalImageDefect rel r g S).toReal -
          (relM ι S ⊥).toReal *
            Real.log ((Finset.univ.sup fun p : κ × ι => (g p.1 p.2).natAbs : ℕ) : ℝ) -
          ∑ k, Real.log (1 + ((Finset.univ.filter fun i => g k i ≠ 0).card : ℝ)) ≤
        deg κ (S.map (matrixAct (g.map (algebraMap ℤ ℚ))))
  deg_cut : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    {S : Submodule ℚ (ι ⊕ κ → V)},
    S ∈ generatedFamily (A.stepSet e F A.IsFinitelySupported) (ι ⊕ κ) →
      deg (ι ⊕ κ) S + (totalImageDefect rel r (Matrix.fromCols (1 : Matrix ι ι ℤ) 0) S).toReal -
          (Fintype.card (ι ⊕ κ) : ℝ) * Real.log 2 ≤
        deg ι (S.map (matrixAct (Matrix.fromCols (1 : Matrix ι ι ℚ) 0))) +
          deg κ (S.comap (matrixAct (Matrix.fromRows (0 : Matrix ι κ ℚ) 1)))

/-- ContinuousRankLatticesAndFiltrations 4.3: the first moment
`m(y) = ∫_(a>0) val(y_a) da − ∫_(a≤0) (val(⊤) − val(y_a)) da` of a filtration `y` of a
lattice with rank `val`, the mean of its rank measure. -/
def firstMoment {𝔏 : Type*} [CompleteLattice 𝔏] (val : 𝔏 → ℝ) (y : ℝ → 𝔏) : ℝ :=
  (∫ a in Ioi 0, val (y a)) - ∫ a in Iic 0, (val ⊤ - val (y a))

/-- ArakelovDegreesOnArithmeticGaussianGeometriesPartII, Conventions, fsg filtrations
(ArithmeticGaussianGeometriesPartII 5.1): an L² filtration
`y` of `Sub(1)`, carried by `𝔏 ≃o Sub(1)`, is finitely step-generated if it has finitely many
values and every value is step-generated, that is, its power `(y_a)^1` lies in the family generated
by the steps `(F x)_b` of finitely supported `x`. -/
def IsFinitelyStepGenerated (A : Alphabet.{u}) {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (y : ℝ → 𝔏) : Prop :=
  IsSquareIntegrableFiltration (fun S => oneCoordRank relM (e S)) y ∧ (range y).Finite ∧
    ∀ a, coordPower (e (y a) : Submodule ℚ V) Unit ∈
      generatedFamily (A.stepSet e F A.IsFinitelySupported) Unit

/-- ArakelovDegreesOnArithmeticGaussianGeometriesPartII, Conventions, grids: a filtration `y`
is on the grid `(δ, R)` if `y_a = y_(δ⌈a/δ⌉)` for
every `a`, `y_(−R) = ⊤` and `y_a = ⊥` for every `a > R`. For `R ∈ ℕ`, being on the grid `(1, R)`
is having integer steps within `R`. -/
def IsOnGrid {𝔏 : Type*} [CompleteLattice 𝔏] (δ R : ℝ) (y : ℝ → 𝔏) : Prop :=
  (∀ a, y a = y (δ * ⌈a / δ⌉)) ∧ y (-R) = ⊤ ∧ ∀ a, R < a → y a = ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the truncation `trunc_τ(y)` at `τ ≥ 0`, equal to
`⊤` for `a ≤ −τ`, to `y_a` for `−τ < a ≤ τ` and to `⊥` for `a > τ`. -/
def filtrationTrunc {𝔏 : Type*} [CompleteLattice 𝔏] (τ : ℝ) (y : ℝ → 𝔏) : ℝ → 𝔏 :=
  fun a => if a ≤ -τ then ⊤ else if a ≤ τ then y a else ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the discretisation `disc_(δ,θ)(y)` with mesh
`δ > 0` and offset `θ`, with value `y_(θ + δ⌈(a − θ)/δ⌉)` at `a`. -/
def filtrationDisc {𝔏 : Type*} (δ θ : ℝ) (y : ℝ → 𝔏) : ℝ → 𝔏 :=
  fun a => y (θ + δ * ⌈(a - θ) / δ⌉)

/-- ArakelovDegreesOnArithmeticGaussianGeometriesPartII 3.1: the filtration height
`D(y) = −∫ deg(y_a) da` of a filtration `y` of `Sub(1)`,
carried by `𝔏 ≃o Sub(1)`, for a degree `deg` on the subspaces of `V^1`. -/
def filtrationHeight {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))} (deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ)
    {𝔏 : Type*} [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (y : ℝ → 𝔏) : ℝ :=
  -∫ a, deg Unit (coordPower (e (y a) : Submodule ℚ V) Unit)

/-- ContinuousRankLatticesAndFiltrationsPartII 7.2: the pairing of the cone of L² filtrations,
`⟨x, y⟩ = (d(x, const_0)² + d(y, const_0)² − d(x, y)²)/2`. -/
def filtrationPairing {L : Type*} [CompleteLattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  (filtrationDist val x (constFiltration 0) ^ 2 + filtrationDist val y (constFiltration 0) ^ 2 -
    filtrationDist val x y ^ 2) / 2

/-! ## Layer 1: Binary forms with coefficients in a submodule system -/

/-- README 1.1, multiplication: a `K`-valued form `u` of degree `m`, written through its
dehomogenisation `u(x, 1)`, acts from `Form_e = W^e` to `Form_e'`, `e' = e + m`, by the matrix with
entry `u_(i − j)` at `(i, j)` for `j ≤ i` and `0` otherwise. The coordinate `f_i` of `f ∈ Form_e` is
the coefficient of `X^i·Y^(e−1−i)`. -/
def formMul {K : Type*} [CommRing K] (u : K[X]) (e e' : ℕ) : Matrix (Fin e') (Fin e) K :=
  Matrix.of fun i j => if (j : ℕ) ≤ i then u.coeff (i - j) else 0

/-- README 1.1, substitution: the matrix of `f ↦ f∘γ` on `Form_e`, where
`(f∘γ)(X, Y) = f(γ₀₀X + γ₀₁Y, γ₁₀X + γ₁₁Y)`. Its column `j` holds the coefficients of
`(γ₀₀X + γ₀₁Y)^j·(γ₁₀X + γ₁₁Y)^(e−1−j)`, which is Tau Ceti's homogeneous substitution
`Polynomial.homogSubst` of `x^j` at formal degree `e − 1`. -/
def formSubst {K : Type*} [CommRing K] (γ : Matrix (Fin 2) (Fin 2) K) (e : ℕ) :
    Matrix (Fin e) (Fin e) K :=
  Matrix.of fun i j => ((Polynomial.X ^ (j : ℕ) : K[X]).homogSubst (e - 1) γ).coeff i

/-- README 1.1, evaluation: `ev_p(f) = Σ_i f_i·p₁^i·p₂^(e−1−i)` at `p = (p₁, p₂) ∈ K²`, as a matrix
with one row. -/
def formEval {K : Type*} [CommRing K] (p : Fin 2 → K) (e : ℕ) : Matrix Unit (Fin e) K :=
  Matrix.of fun _ i => p 0 ^ (i : ℕ) * p 1 ^ (e - 1 - i)

/-- README 1.2: the first `q` rows of the matrix of `f ↦ f∘γ` on `Form_e`, with zero rows from
`e` on. For an invertible matrix `g` over a field and `γ = g⁻¹`, these rows are the local
coefficients `c^g_0, …, c^g_(q−1)`, so the matrix is the jet `jet^g_q`. For an integer matrix `m` of
determinant `1`, `γ = adj m` gives the same matrix over `ℤ`. -/
def jetMatrix {K : Type*} [CommRing K] (γ : Matrix (Fin 2) (Fin 2) K) (q e : ℕ) :
    Matrix (Fin q) (Fin e) K :=
  Matrix.of fun j i => if h : (j : ℕ) < e then formSubst γ e ⟨j, h⟩ i else 0

/-- README 1.4: the stacked jet map `f ↦ (jet^(g_v)_(q_v)(f))_v` from `Form_e` to `∏_v W^(q_v)`,
given by the matrices `γ_v = g_v⁻¹` of 1.2. -/
def stackedJetMatrix {K : Type*} [CommRing K] {ι : Type*} (γ : ι → Matrix (Fin 2) (Fin 2) K)
    (q : ι → ℕ) (e : ℕ) : Matrix (Σ v, Fin (q v)) (Fin e) K :=
  Matrix.of fun vj i => jetMatrix (γ vj.1) (q vj.1) e vj.2 i

/-- README 1.4, interpolation at distinct points: let `g_v` (`v` in a finite type) be invertible
`2 × 2` matrices over a field `K` whose first rows are pairwise non-proportional, `q_v ∈ ℕ`,
`Q = Σ_v q_v` and `V_q = ∏_v λ_(g_v)^(q_v)` with `λ_g = g₀₀X + g₀₁Y`. For every `K`-module `W` and
every `e`, the stacked jet map `Form_(e+Q) → ∏_v W^(q_v)` is onto, and its kernel is
`V_q·Form_e`. -/
theorem range_stackedJetMatrix_eq_top_and_ker_eq {K W : Type*} [Field K] [AddCommGroup W]
    [Module K W] {ι : Type*} [Fintype ι] (g : ι → Matrix (Fin 2) (Fin 2) K)
    (hdet : ∀ v, (g v).det ≠ 0)
    (hrows : ∀ v w, v ≠ w → g v 0 0 * g w 0 1 - g v 0 1 * g w 0 0 ≠ 0) (q : ι → ℕ) (e : ℕ) :
    LinearMap.range (matrixAct (W := W) (stackedJetMatrix (fun v => (g v)⁻¹) q (e + ∑ v, q v))) =
        ⊤ ∧
      LinearMap.ker (matrixAct (W := W) (stackedJetMatrix (fun v => (g v)⁻¹) q (e + ∑ v, q v))) =
        LinearMap.range (matrixAct (W := W)
          (formMul (∏ v, (Polynomial.C (g v 0 0) * Polynomial.X + Polynomial.C (g v 0 1)) ^ q v) e
            (e + ∑ v, q v))) := by
  sorry

/-! ## Layer 2: Saturated families of forms -/

/-- README 2.1: a graded family `𝔟(e) ⊆ Form_e = W^e` is saturated if every `𝔟(e)` is
distinguished and `{f ∈ Form_e : l·f ∈ 𝔟(e + 1)} = 𝔟(e)` for every `e` and every nonzero linear
form `l = αX + βY`, written through its dehomogenisation `αx + β`. -/
def IsSaturatedFamily {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    (D : (ι : Type) → Set (Submodule K (ι → W))) (𝔟 : (n : ℕ) → Submodule K (Fin n → W)) :
    Prop :=
  (∀ n, 𝔟 n ∈ D (Fin n)) ∧ ∀ (n : ℕ) (α β : K), (α ≠ 0 ∨ β ≠ 0) →
    (𝔟 (n + 1)).comap
      (matrixAct (formMul (Polynomial.C α * Polynomial.X + Polynomial.C β) n (n + 1))) = 𝔟 n

/-- README 2.2: the rank `rank 𝔟 = sup_e (rank 𝔟(e + 1) − rank 𝔟(e))` of a graded family, where
`rank S = rel(S, 0)`. -/
def familyRank {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    (rel : (ι : Type) → Submodule K (ι → W) → Submodule K (ι → W) → ℝ≥0∞)
    (𝔟 : (n : ℕ) → Submodule K (Fin n → W)) : ℝ :=
  ⨆ n : ℕ, ((rel (Fin (n + 1)) (𝔟 (n + 1)) ⊥).toReal - (rel (Fin n) (𝔟 n) ⊥).toReal)

/-- README 2.2: the degree `degree(𝔟) = sup_e (e·rank 𝔟 − rank 𝔟(e))` of a graded family, used
where these numbers are bounded above (finite degree). -/
def familyDegree {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    (rel : (ι : Type) → Submodule K (ι → W) → Submodule K (ι → W) → ℝ≥0∞)
    (𝔟 : (n : ℕ) → Submodule K (Fin n → W)) : ℝ :=
  ⨆ n : ℕ, ((n : ℝ) * familyRank rel 𝔟 - (rel (Fin n) (𝔟 n) ⊥).toReal)

/-- README 2.2: the fibre `fibre_p(𝔟) = ⋁_e ev_p(𝔟(e))` of a graded family at `p ∈ K²`, the join
taken in `Sub(1)`, which is carried by `𝔏` through `eo`: the supremum of the elements of `𝔏` whose
subspace is one of the `ev_p(𝔟(e))`. When every `𝔟(e)` is distinguished, every `ev_p(𝔟(e))` is the
subspace of exactly one element of `𝔏`. -/
def fibre {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (ι : Type) → Set (Submodule K (ι → W))} {𝔏 : Type*} [CompleteLattice 𝔏]
    (eo : 𝔏 ≃o DistOneCoord D) (p : Fin 2 → K) (𝔟 : (n : ℕ) → Submodule K (Fin n → W)) : 𝔏 :=
  sSup {x | ∃ n, coordPower (eo x : Submodule K W) Unit = (𝔟 n).map (matrixAct (formEval p n))}

/-- README 2.6: a saturated filtration of forms: a map `a ↦ c_a` from `ℝ` to saturated families of
finite degree that is decreasing, has finitely many values, is constant on some `(a − ε, a]` for
every `a`, and takes the values `const W` (every `c_a(n)` is `W^n`) and `const 0`. -/
structure IsSaturatedFiltration {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    (D : (ι : Type) → Set (Submodule K (ι → W)))
    (rel : (ι : Type) → Submodule K (ι → W) → Submodule K (ι → W) → ℝ≥0∞)
    (c : ℝ → (n : ℕ) → Submodule K (Fin n → W)) : Prop where
  isSaturatedFamily : ∀ a, IsSaturatedFamily D (c a)
  bddAbove_degree : ∀ a, BddAbove (range fun n : ℕ =>
    (n : ℝ) * familyRank rel (c a) - (rel (Fin n) (c a n) ⊥).toReal)
  antitone : ∀ a b, a ≤ b → ∀ n, c b n ≤ c a n
  finite_range : (range c).Finite
  locally_const_left : ∀ a, ∃ ε > 0, ∀ b ∈ Ioc (a - ε) a, c b = c a
  exists_eq_top : ∃ a, ∀ n, c a n = ⊤
  exists_eq_bot : ∃ a, ∀ n, c a n = ⊥

/-- README 2.6: the integrated degree `∫degree c = ∫ degree(c_a) da` of a saturated filtration of
forms. -/
def integratedDegree {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    (rel : (ι : Type) → Submodule K (ι → W) → Submodule K (ι → W) → ℝ≥0∞)
    (c : ℝ → (n : ℕ) → Submodule K (Fin n → W)) : ℝ :=
  ∫ a, familyDegree rel (c a)

/-- README 2.6: the fibre `c(p) = (a ↦ fibre_p(c_a))` of a saturated filtration of forms at
`p ∈ K²`, a filtration of `Sub(1)`. -/
def fibreFiltration {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (ι : Type) → Set (Submodule K (ι → W))} {𝔏 : Type*} [CompleteLattice 𝔏]
    (eo : 𝔏 ≃o DistOneCoord D) (p : Fin 2 → K) (c : ℝ → (n : ℕ) → Submodule K (Fin n → W)) :
    ℝ → 𝔏 :=
  fun a => fibre eo p (c a)

/-! ## Layer 4: Data at points and their sections -/

/-- README 4.1: data at points: for each index `v`, a `2 × 2` matrix `g_v` over `K`, a filtration
`z_v` of `Sub(1)`, carried by `𝔏`, and a radius `R_v ∈ ℕ`. The conditions of 4.1 are
`PointData.IsValid`. -/
structure PointData (K : Type*) (𝔏 : Type*) (ι : Type*) where
  /-- The matrices `g_v`. -/
  mat : ι → Matrix (Fin 2) (Fin 2) K
  /-- The filtrations `z_v`. -/
  filt : ι → ℝ → 𝔏
  /-- The radii `R_v`. -/
  radius : ι → ℕ

/-- README 4.1: the conditions on data at points: every `g_v` is invertible, the first rows of `g_v`
and `g_w` are non-proportional for `v ≠ w`, and every `z_v` is decreasing with integer steps within
`R_v` (`(z_v)_a = (z_v)_⌈a⌉`, `(z_v)_(−R_v) = ⊤` and `(z_v)_a = ⊥` for `a > R_v`), hence an L²
filtration of `Sub(1)`. -/
structure PointData.IsValid {K 𝔏 ι : Type*} [Field K] [CompleteLattice 𝔏]
    (E : PointData K 𝔏 ι) : Prop where
  det_ne_zero : ∀ v, (E.mat v).det ≠ 0
  rows : ∀ v w, v ≠ w → E.mat v 0 0 * E.mat w 0 1 - E.mat v 0 1 * E.mat w 0 0 ≠ 0
  antitone : ∀ v, Antitone (E.filt v)
  onGrid : ∀ v, IsOnGrid 1 (E.radius v) (E.filt v)

/-- README 4.1: the sections `S(e) = {f ∈ Form_e : c^v_j(f) ∈ (z_v)_(R_v − j) for all v and j < e}`,
where the local coefficients `c^v_j(f)` at `g_v` are the coordinates of `f∘g_v⁻¹`. -/
def PointData.sections {K W 𝔏 ι : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))} [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    (E : PointData K 𝔏 ι) (e : ℕ) : Submodule K (Fin e → W) :=
  ⨅ v, (Submodule.pi Set.univ fun j : Fin e =>
    (eo (E.filt v ((E.radius v : ℝ) - j)) : Submodule K W)).comap
      (matrixAct (formSubst (E.mat v)⁻¹ e))

/-- README 4.5: the generated sections `G(e, e') = Σ_μ μ·S(e) ⊆ Form_(e')`, the sum over the
monomials `μ = X^i·Y^(e'−e−i)` of degree `e' − e`; used for `e ≤ e'`. -/
def PointData.generatedSections {K W 𝔏 ι : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))} [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    (E : PointData K 𝔏 ι) (e e' : ℕ) : Submodule K (Fin e' → W) :=
  ⨆ i : Fin (e' - e + 1),
    (E.sections eo e).map (matrixAct (formMul (Polynomial.X ^ (i : ℕ)) e e'))

/-! ## Layer 5: Hull families and the saturated filtration -/

/-- README 5.1: the hull family `H_e`, with `H_e(e') = {f ∈ Form_(e') : V·f ∈ G(ẽ, e' + 2ΣR)}`,
where `ẽ = min(e, 2ΣR + 1)`, `ΣR = Σ_v R_v` and `V = ∏_v λ_v^(2R_v)`, `λ_v = (g_v)₀₀X + (g_v)₀₁Y`.
`H_e(0) = 0`, as `Form_0 = 0`. -/
def PointData.hull {K W 𝔏 ι : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))} [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    [Fintype ι] (E : PointData K 𝔏 ι) (e : ℕ) : (n : ℕ) → Submodule K (Fin n → W) :=
  fun n => (E.generatedSections eo (min e (2 * ∑ v, E.radius v + 1))
      (n + 2 * ∑ v, E.radius v)).comap
    (matrixAct (formMul (∏ v, (Polynomial.C (E.mat v 0 0) * Polynomial.X +
      Polynomial.C (E.mat v 0 1)) ^ (2 * E.radius v)) n (n + 2 * ∑ v, E.radius v)))

/-- README 5.4: the saturated filtration `h_E : a ↦ H_(n(a))` of the data, with the level index
`n(a) = max(ΣR − ⌈a⌉ + 1, 0)`. Its fibre at `p` is `h_E(p)`. -/
def PointData.saturatedFiltration {K W 𝔏 ι : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))} [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    [Fintype ι] (E : PointData K 𝔏 ι) : ℝ → (n : ℕ) → Submodule K (Fin n → W) :=
  fun a => E.hull eo (((∑ v, E.radius v : ℕ) : ℤ) - ⌈a⌉ + 1).toNat

/-- README 4.3(b), the rank of the sections: let `M` be a finite-mass system over a field `K` and
`E` data at finitely many points. For every `e`,
`rank S(e + 2ΣR) = e·mass + Σ_v (m(z_v) + R_v·mass)`, where `m` is the first moment. -/
theorem PointData.rank_sections_add {K W 𝔏 ι : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D) [Fintype ι]
    (E : PointData K 𝔏 ι) (hE : E.IsValid) (e : ℕ) :
    (rel (Fin (e + 2 * ∑ v, E.radius v)) (E.sections eo (e + 2 * ∑ v, E.radius v)) ⊥).toReal =
      e * (rel Unit ⊤ ⊥).toReal + ∑ v, (firstMoment (fun S => oneCoordRank rel (eo S)) (E.filt v) +
        E.radius v * (rel Unit ⊤ ⊥).toReal) := by
  sorry

/-! ## Layer 6: Jet pairings and the slope inequality -/

/-- README 6.2: the jet pairing `j_g(𝔟; z, R) = rank(jets^g_(2R)(𝔟) ∩ ∏_(i<2R) z_(R−i)) − R·rank 𝔟`
of a graded family `𝔟` at `P_g` with a filtration `z` with integer steps within `R`. The rank of the
meet with the jets is the supremum over `e` of the ranks of
`jet^g_(2R)(𝔟(e)) ∩ ∏_(i<2R) z_(R−i)` (2.3(f)). -/
def familyJetPairing {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (ι : Type) → Set (Submodule K (ι → W))}
    (rel : (ι : Type) → Submodule K (ι → W) → Submodule K (ι → W) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D) (g : Matrix (Fin 2) (Fin 2) K)
    (𝔟 : (n : ℕ) → Submodule K (Fin n → W)) (z : ℝ → 𝔏) (R : ℕ) : ℝ :=
  (⨆ n : ℕ, (rel (Fin (2 * R)) ((𝔟 n).map (matrixAct (jetMatrix g⁻¹ (2 * R) n)) ⊓
      Submodule.pi Set.univ fun i : Fin (2 * R) => (eo (z ((R : ℝ) - i)) : Submodule K W))
      ⊥).toReal) - R * familyRank rel 𝔟

/-- README 6.4(a): the jet pairing `J_g(c; z) = ∫ (j_g(c_a; z, R) − [a < 0]·m(z)) da` of a
saturated filtration `c` of forms at `P_g` with a filtration `z` with integer steps within `R`. -/
def jetPairing {K W : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (ι : Type) → Set (Submodule K (ι → W))}
    (rel : (ι : Type) → Submodule K (ι → W) → Submodule K (ι → W) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D) (g : Matrix (Fin 2) (Fin 2) K)
    (c : ℝ → (n : ℕ) → Submodule K (Fin n → W)) (z : ℝ → 𝔏) (R : ℕ) : ℝ :=
  ∫ a, (familyJetPairing rel eo g (c a) z R -
    if a < 0 then firstMoment (fun S => oneCoordRank rel (eo S)) z else 0)

/-- README 6.5(c): the total jet pairing `Σ_v J_(g_v)(c; z_v)` of a saturated filtration `c` of
forms with data `E`. The slope functional is `T_E(c) = Σ_v J_(g_v)(c; z_v) − ∫degree c`. -/
def PointData.totalJetPairing {K W 𝔏 ι : Type*} [Field K] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))}
    (rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞) [CompleteLattice 𝔏]
    (eo : 𝔏 ≃o DistOneCoord D) [Fintype ι] (E : PointData K 𝔏 ι)
    (c : ℝ → (n : ℕ) → Submodule K (Fin n → W)) : ℝ :=
  ∑ v, jetPairing rel eo (E.mat v) c (E.filt v) (E.radius v)

/-- README 6.7(a), the slope inequality for data at points: let `K` be an infinite field, `M` a
finite-mass system over `K`, `E` data at finitely many points and `c` a saturated filtration of
forms. For every nonzero `p ∈ K²`, `T_E(c) = Σ_v J_(g_v)(c; z_v) − ∫degree c ≤ ⟨c(p), h_E(p)⟩`. -/
theorem PointData.totalJetPairing_sub_integratedDegree_le {K W 𝔏 ι : Type*} [Field K]
    [Infinite K] [AddCommGroup W] [Module K W] {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D) [Fintype ι]
    (E : PointData K 𝔏 ι) (hE : E.IsValid) (c : ℝ → (n : ℕ) → Submodule K (Fin n → W))
    (hc : IsSaturatedFiltration D rel c) (p : Fin 2 → K) (hp : p ≠ 0) :
    E.totalJetPairing rel eo c - integratedDegree rel c ≤
      filtrationPairing (fun S => oneCoordRank rel (eo S)) (fibreFiltration eo p c)
        (fibreFiltration eo p (E.saturatedFiltration eo)) := by
  sorry

/-- README 6.7(c), equality in the slope inequality: under the hypotheses of 6.7, `h_E` is a
saturated filtration of forms, and `T_E(h_E) = ‖h_E(p)‖²` for every nonzero `p ∈ K²`. -/
theorem PointData.totalJetPairing_sub_integratedDegree_saturatedFiltration {K W 𝔏 ι : Type*}
    [Field K] [Infinite K] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D) [Fintype ι]
    (E : PointData K 𝔏 ι) (hE : E.IsValid) (p : Fin 2 → K) (hp : p ≠ 0) :
    IsSaturatedFiltration D rel (E.saturatedFiltration eo) ∧
      E.totalJetPairing rel eo (E.saturatedFiltration eo) -
          integratedDegree rel (E.saturatedFiltration eo) =
        filtrationPairing (fun S => oneCoordRank rel (eo S))
          (fibreFiltration eo p (E.saturatedFiltration eo))
          (fibreFiltration eo p (E.saturatedFiltration eo)) := by
  sorry

/-- README 6.8(a), the distance bound: let `K` be infinite and `E`, `E'` data with the same
matrices over a finite-mass system. For every nonzero `p ∈ K²`,
`d(h_E(p), h_(E')(p)) ≤ Σ_v d(z_v, z'_v)`. -/
theorem PointData.filtrationDist_saturatedFiltration_le {K W 𝔏 ι : Type*} [Field K] [Infinite K]
    [AddCommGroup W] [Module K W] {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D) [Fintype ι]
    (E E' : PointData K 𝔏 ι) (hE : E.IsValid) (hE' : E'.IsValid) (hmat : E'.mat = E.mat)
    (p : Fin 2 → K) (hp : p ≠ 0) :
    filtrationDist (fun S => oneCoordRank rel (eo S))
        (fibreFiltration eo p (E.saturatedFiltration eo))
        (fibreFiltration eo p (E'.saturatedFiltration eo)) ≤
      ∑ v, filtrationDist (fun S => oneCoordRank rel (eo S)) (E.filt v) (E'.filt v) := by
  sorry

/-- README 6.8(c), two points: let `K` be infinite and `E` data at two points over a finite-mass
system. For every nonzero `p ∈ K²`, `h_E(p) = z_0 ⊞ z_1`, the sup-convolution of the two
filtrations. -/
theorem PointData.fibreFiltration_saturatedFiltration_eq_supConv {K W 𝔏 : Type*} [Field K]
    [Infinite K] [AddCommGroup W] [Module K W] {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    (E : PointData K 𝔏 (Fin 2)) (hE : E.IsValid) (p : Fin 2 → K) (hp : p ≠ 0) :
    fibreFiltration eo p (E.saturatedFiltration eo) = supConv (E.filt 0) (E.filt 1) := by
  sorry

/-! ## Layer 7: Frobenius limits of placed filtrations -/

/-- README Layer 7: the standard matrix of a point of `P¹(K) = OnePoint K`: `[[1, −a], [0, 1]]`,
with zero `a`, for `a ∈ K`, and `[[0, 1], [−1, 0]]`, with zero `∞`. Both have determinant `1`. -/
def stdMatrix {K : Type*} [CommRing K] (s : OnePoint K) : Matrix (Fin 2) (Fin 2) K :=
  s.elim !![0, 1; -1, 0] fun a => !![1, -a; 0, 1]

/-- README Conventions, points: the homogeneous representative of a point of `P¹(K)`: `(a, 1)` for
`a ∈ K`, and `(1, 0)` for `∞`. -/
def stdPoint {K : Type*} [CommRing K] (s : OnePoint K) : Fin 2 → K :=
  s.elim ![1, 0] fun a => ![a, 1]

/-- README 7.2: the Frobenius approximant
`Fr_f(N, z, s) = p^(−f)·Fib(φ^(−f)N, v ↦ p^f·z(φ^f v), f·p^f, φ^(−f)s)` of placed data `(N, z)` over
a perfect field `K` of characteristic `p`, where `φ(x) = x^p` acts on `P¹(K)` coordinatewise. It is
the fibre, at the representative of `φ^(−f)s`, of the saturated filtration of the data with the
standard matrices at the points `φ^(−f)v` (`v ∈ N`), the filtrations
`disc_(1,0)(trunc_(f·p^f)(p^f·z_v))` and all radii `f·p^f`, dilated by `p^(−f)`. -/
def frobeniusApprox {K W 𝔏 : Type*} [Field K] (p : ℕ) [ExpChar K p] [PerfectRing K p]
    [AddCommGroup W] [Module K W] {D : (κ : Type) → Set (Submodule K (κ → W))}
    [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D) (N : Finset (OnePoint K))
    (z : OnePoint K → ℝ → 𝔏) (s : OnePoint K) (f : ℕ) : ℝ → 𝔏 :=
  filtrationDilation ((p : ℝ≥0) ^ f)⁻¹ (fibreFiltration eo
    (stdPoint ((OnePoint.map (frobeniusEquiv K p).symm)^[f] s))
    (PointData.saturatedFiltration eo
      ({ mat := fun v : N => stdMatrix ((OnePoint.map (frobeniusEquiv K p).symm)^[f] v)
         filt := fun v => filtrationDisc 1 0
           (filtrationTrunc ((f : ℝ) * p ^ f) (filtrationDilation ((p : ℝ≥0) ^ f) (z v)))
         radius := fun _ => f * p ^ f } : PointData K 𝔏 N)))

/-- README 7.3(1), existence of Frobenius limits: let `K` be an infinite perfect field of prime
characteristic `p`, `M` a finite-mass system over `K`, `N` a finite set of points of `P¹(K)` and
`z_v` (`v ∈ N`) L² filtrations of `Sub(1)`. For every point `s`, the approximants `Fr_f(N, z, s)`
converge in the L² distance to an L² filtration, the Frobenius limit `FL(N, z, s)`. -/
theorem exists_tendsto_frobeniusApprox {K W 𝔏 : Type*} [Field K] [Infinite K] (p : ℕ)
    [Fact p.Prime] [CharP K p] [PerfectRing K p] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    (N : Finset (OnePoint K)) (z : OnePoint K → ℝ → 𝔏)
    (hz : ∀ v ∈ N, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) (z v))
    (s : OnePoint K) :
    ∃ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) x ∧
      Tendsto (fun f => filtrationDist (fun S => oneCoordRank rel (eo S))
        (frobeniusApprox p eo N z s f) x) atTop (𝓝 0) := by
  sorry

/-- README 7.3(4), Frobenius limits are `1`-Lipschitz: in the setting of 7.3, if `x` and `x'` are
the Frobenius limits of `(N, z, s)` and `(N, z', s)`, then `d(x, x') ≤ Σ_(v∈N) d(z_v, z'_v)`. -/
theorem filtrationDist_le_of_tendsto_frobeniusApprox {K W 𝔏 : Type*} [Field K] [Infinite K]
    (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectRing K p] [AddCommGroup W] [Module K W]
    {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    (N : Finset (OnePoint K)) (z z' : OnePoint K → ℝ → 𝔏)
    (hz : ∀ v ∈ N, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) (z v))
    (hz' : ∀ v ∈ N, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) (z' v))
    (s : OnePoint K) {x x' : ℝ → 𝔏}
    (hx : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) x)
    (hx' : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) x')
    (hlim : Tendsto (fun f => filtrationDist (fun S => oneCoordRank rel (eo S))
      (frobeniusApprox p eo N z s f) x) atTop (𝓝 0))
    (hlim' : Tendsto (fun f => filtrationDist (fun S => oneCoordRank rel (eo S))
      (frobeniusApprox p eo N z' s f) x') atTop (𝓝 0)) :
    filtrationDist (fun S => oneCoordRank rel (eo S)) x x' ≤
      ∑ v ∈ N, filtrationDist (fun S => oneCoordRank rel (eo S)) (z v) (z' v) := by
  sorry

/-- README 7.4(5), superadditivity of Frobenius limits: in the setting of 7.3, if `x` is the
Frobenius limit of `(N, z, s)`, then `Σ_(v∈N) ⟨z_v, u⟩ ≤ ⟨x, u⟩` for every L² filtration `u`. -/
theorem sum_filtrationPairing_le_of_tendsto_frobeniusApprox {K W 𝔏 : Type*} [Field K]
    [Infinite K] (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectRing K p] [AddCommGroup W]
    [Module K W] {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    (N : Finset (OnePoint K)) (z : OnePoint K → ℝ → 𝔏)
    (hz : ∀ v ∈ N, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) (z v))
    (s : OnePoint K) {x : ℝ → 𝔏}
    (hx : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) x)
    (hlim : Tendsto (fun f => filtrationDist (fun S => oneCoordRank rel (eo S))
      (frobeniusApprox p eo N z s f) x) atTop (𝓝 0))
    {u : ℝ → 𝔏} (hu : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) u) :
    ∑ v ∈ N, filtrationPairing (fun S => oneCoordRank rel (eo S)) (z v) u ≤
      filtrationPairing (fun S => oneCoordRank rel (eo S)) x u := by
  sorry

/-- README 7.4(8), Frobenius limits at one and two points: in the setting of 7.3, for every point
`s`, `FL({a}, z, s) = z_a`, and `FL({a, b}, z, s) = z_a ⊞ z_b` for `a ≠ b`: the approximants
converge to `z_a` and to the sup-convolution `z_a ∗ z_b`. -/
theorem tendsto_frobeniusApprox_singleton_and_pair {K W 𝔏 : Type*} [Field K] [Infinite K]
    [DecidableEq (OnePoint K)] (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectRing K p] [AddCommGroup W]
    [Module K W] {D : (κ : Type) → Set (Submodule K (κ → W))}
    {rel : (κ : Type) → Submodule K (κ → W) → Submodule K (κ → W) → ℝ≥0∞}
    (hM : IsFiniteMassSystem D rel) [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord D)
    (z : OnePoint K → ℝ → 𝔏) (a b : OnePoint K) (hab : a ≠ b)
    (ha : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) (z a))
    (hb : IsSquareIntegrableFiltration (fun S => oneCoordRank rel (eo S)) (z b))
    (s : OnePoint K) :
    Tendsto (fun f => filtrationDist (fun S => oneCoordRank rel (eo S))
        (frobeniusApprox p eo {a} z s f) (z a)) atTop (𝓝 0) ∧
      Tendsto (fun f => filtrationDist (fun S => oneCoordRank rel (eo S))
        (frobeniusApprox p eo {a, b} z s f) (supConv (z a) (z b))) atTop (𝓝 0) := by
  sorry

/-! ## Layer 8: Sections over an arithmetic Gaussian geometry -/

/-- README 8.1: integral data at points: for each `v` in a type `ι`, an integer `2 × 2` matrix
`m_v`, a filtration `z_v` of `Sub(1)` of the Gaussian geometry, carried by `𝔏`, and a radius `R_v`.
The conditions are `IntegralData.IsValid`. -/
structure IntegralData (𝔏 : Type*) (ι : Type) where
  /-- The integer matrices `m_v`. -/
  mat : ι → Matrix (Fin 2) (Fin 2) ℤ
  /-- The filtrations `z_v`. -/
  filt : ι → ℝ → 𝔏
  /-- The radii `R_v`. -/
  radius : ι → ℕ

/-- README 8.1: integral data are valid if every `m_v` has determinant `1`, the first rows of `m_v`
and `m_w` are non-proportional for `v ≠ w`, and every `z_v` is finitely step-generated with integer
steps within `R_v`. -/
structure IntegralData.IsValid (A : Alphabet.{u}) {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (eo : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    {ι : Type} (E : IntegralData 𝔏 ι) : Prop where
  det_eq_one : ∀ v, (E.mat v).det = 1
  rows : ∀ v w, v ≠ w → E.mat v 0 0 * E.mat w 0 1 - E.mat v 0 1 * E.mat w 0 0 ≠ 0
  finitelyStepGenerated : ∀ v, IsFinitelyStepGenerated A relM eo F (E.filt v)
  onGrid : ∀ v, IsOnGrid 1 (E.radius v) (E.filt v)

/-- README 8.1: integral data read as data over `ℚ`, with the matrices `m_v` over `ℚ`. -/
def IntegralData.toPointData {𝔏 : Type*} {ι : Type} (E : IntegralData 𝔏 ι) : PointData ℚ 𝔏 ι :=
  { mat := fun v => (E.mat v).map (Int.castRingHom ℚ)
    filt := E.filt
    radius := E.radius }

/-- README 8.1: the height `H` of integral data, the largest absolute value of an entry of the
matrices `m_v` (`0` for data with no points). -/
def IntegralData.height {𝔏 : Type*} {ι : Type} [Fintype ι] (E : IntegralData 𝔏 ι) : ℕ :=
  Finset.univ.sup fun x : ι × Fin 2 × Fin 2 => (E.mat x.1 x.2.1 x.2.2).natAbs

/-- README 4.1 and 8.1(b): the stacked jet map `co_e : Form_e → W^κ`, `κ = ⊔_v {0, …, 2R_v − 1}`,
of integral data, an integer matrix: its rows are the local coefficients `c^v_j` (`j < 2R_v`), the
coefficients of `f∘m_v⁻¹ = f∘adj(m_v)`. -/
def IntegralData.jetMap {𝔏 : Type*} {ι : Type} (E : IntegralData 𝔏 ι) (e : ℕ) :
    Matrix (Σ v, Fin (2 * E.radius v)) (Fin e) ℤ :=
  stackedJetMatrix (fun v => (E.mat v).adjugate) (fun v => 2 * E.radius v) e

/-- README 4.1: the jet levels `Λ_E = ∏_v ∏_(j<2R_v) (z_v)_(R_v−j) ⊆ W^κ`. -/
def IntegralData.jetLevels {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))} {𝔏 : Type*} [CompleteLattice 𝔏]
    (eo : 𝔏 ≃o DistOneCoord DM) {ι : Type} (E : IntegralData 𝔏 ι) :
    Submodule ℚ ((Σ v, Fin (2 * E.radius v)) → V) :=
  Submodule.pi Set.univ fun vj => (eo (E.filt vj.1 ((E.radius vj.1 : ℝ) - vj.2)) : Submodule ℚ V)

/-- README 8.2: the image defect `δ_P(e) = ldef_P([co_e | −1], W^e ⊕ Λ_E)` of integral data at a
prime `P`, for the realisation `r_P` with relative size `rel_P`, as a real number. -/
def IntegralData.jetDefect {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))} {𝔏 : Type*} [CompleteLattice 𝔏]
    (eo : 𝔏 ≃o DistOneCoord DM) {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    (rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞)
    (r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)) {ι : Type}
    [Fintype ι] [DecidableEq ι] (E : IntegralData 𝔏 ι) (P e : ℕ) : ℝ :=
  (imageDefect (rel P) (r P) (Matrix.fromCols (E.jetMap e) (-1))
    (coordSum (⊤ : Submodule ℚ (Fin e → V)) (E.jetLevels eo))).toReal

/-- README 8.1: the reduction `red_P∘z` of a filtration `z` of `Sub(1)` at a prime, carried by `𝔏'`
through `eN`: at `a`, the element of `𝔏'` whose subspace is `red_P(z_a)`. -/
def reducedFiltration {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))} {𝔏 : Type*} [CompleteLattice 𝔏]
    (eo : 𝔏 ≃o DistOneCoord DM) {k : Type*} [Field k] {V' : Type*} [AddCommGroup V']
    [Module k V'] {DN : (ι : Type) → Set (Submodule k (ι → V'))} {𝔏' : Type*}
    [CompleteLattice 𝔏'] (eN : 𝔏' ≃o DistOneCoord DN)
    (red : (ι : Type) → Submodule ℚ (ι → V) → Submodule k (ι → V')) (z : ℝ → 𝔏) : ℝ → 𝔏' :=
  fun a => sSup {x | coordPower (eN x : Submodule k V') Unit =
    red Unit (coordPower (eo (z a) : Submodule ℚ V) Unit)}

/-- README 8.1: the reduced data of integral data at a prime, over the residue field `k`: the
reduced matrices `m̄_v`, the filtrations `red_P∘z_v` and the radii `R_v`. -/
def IntegralData.reduce {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))} {𝔏 : Type*} [CompleteLattice 𝔏]
    (eo : 𝔏 ≃o DistOneCoord DM) {k : Type*} [Field k] {V' : Type*} [AddCommGroup V']
    [Module k V'] {DN : (ι : Type) → Set (Submodule k (ι → V'))} {𝔏' : Type*}
    [CompleteLattice 𝔏'] (eN : 𝔏' ≃o DistOneCoord DN)
    (red : (ι : Type) → Submodule ℚ (ι → V) → Submodule k (ι → V')) {ι : Type}
    (E : IntegralData 𝔏 ι) : PointData k 𝔏' ι :=
  { mat := fun v => (E.mat v).map (Int.castRingHom k)
    filt := fun v => reducedFiltration eo eN red (E.filt v)
    radius := E.radius }

/-- README 8.2 at the trivial change of integral structure, the master inequality: let `deg` be an
Arakelov degree on an arithmetic Gaussian geometry and `E` integral data at `k ≥ 1` points. For
every `e ≥ 1` and every finite set `s` of primes,
`−Σ_v D(z_v) − deg(co_e·W^e + Λ_E) + Σ_(P∈s) log P·δ_P(e) − 2ΣR·(e − 1)·log(2H) − 3λ(e + 4ΣR)
≤ deg(S(e))`, where `D` is the filtration height and `λ(m) = m·log(2m)`. -/
theorem IntegralData.master_le_deg_sections
    {A : Alphabet.{u}} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {eo : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    {DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P))}
    {relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞}
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    {eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P)}
    {Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P}
    {φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P)}
    {red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)}
    (h : A.IsArithmeticGaussianGeometry DM relM eo F φ D rel o L shift C scale r act DN relN eN Φ
      φN red)
    {deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ}
    (hdeg : Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree A relM eo F φ rel r deg)
    {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] (E : IntegralData 𝔏 ι)
    (hE : E.IsValid A relM eo F)
    {e : ℕ} (he : 1 ≤ e) (s : Finset Nat.Primes) :
    -(∑ v, filtrationHeight deg eo (E.filt v)) -
          deg _ ((⊤ : Submodule ℚ (Fin e → V)).map
            (matrixAct ((E.jetMap e).map (Int.castRingHom ℚ))) ⊔ E.jetLevels eo) +
          ∑ P ∈ s, Real.log ((P : ℕ) : ℝ) * E.jetDefect eo rel r P e -
          2 * ((∑ v, E.radius v : ℕ) : ℝ) * ((e : ℝ) - 1) * Real.log (2 * E.height) -
          3 * (((e : ℝ) + 4 * (∑ v, E.radius v : ℕ)) *
            Real.log (2 * ((e : ℝ) + 4 * (∑ v, E.radius v : ℕ)))) ≤
      deg (Fin e) (E.toPointData.sections eo e) := by
  sorry

/-- README 8.3(A) at the trivial change of integral structure, the bound with the constant `90`:
for an Arakelov degree on an arithmetic Gaussian geometry, valid integral data `E` and every
`e ≥ 2ΣR`, `deg(S(e)) ≥ −Σ_v D(z_v) − 90·e²·log(2·H·e)`. -/
theorem IntegralData.neg_ninety_le_deg_sections
    {A : Alphabet.{u}} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {eo : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    {DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P))}
    {relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞}
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    {eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P)}
    {Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P}
    {φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P)}
    {red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)}
    (h : A.IsArithmeticGaussianGeometry DM relM eo F φ D rel o L shift C scale r act DN relN eN Φ
      φN red)
    {deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ}
    (hdeg : Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree A relM eo F φ rel r deg)
    {ι : Type} [Fintype ι] (E : IntegralData 𝔏 ι) (hE : E.IsValid A relM eo F) {e : ℕ}
    (he : 2 * ∑ v, E.radius v ≤ e) :
    -(∑ v, filtrationHeight deg eo (E.filt v)) - 90 * (e : ℝ) ^ 2 * Real.log (2 * E.height * e) ≤
      deg (Fin e) (E.toPointData.sections eo e) := by
  sorry

/-- README 8.3(B), the bounds with the constant `90` in low degrees: for an Arakelov degree on an
arithmetic Gaussian geometry, valid integral data `E` with `ΣR ≥ 1` and `1 ≤ e ≤ 2ΣR + 1`,
`deg(S(e)) ≥ −Σ_v D(z_v) − 90·(ΣR)²·log(2·H·ΣR)`, and
`Σ_(P∈s) δ_P(e)·log P ≤ Σ_v D(z_v) + 90·(ΣR)²·log(2·H·ΣR)` for every finite set `s` of primes. -/
theorem IntegralData.neg_ninety_le_deg_sections_of_le
    {A : Alphabet.{u}} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {eo : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    {DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P))}
    {relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞}
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    {eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P)}
    {Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P}
    {φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P)}
    {red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)}
    (h : A.IsArithmeticGaussianGeometry DM relM eo F φ D rel o L shift C scale r act DN relN eN Φ
      φN red)
    {deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ}
    (hdeg : Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree A relM eo F φ rel r deg)
    {ι : Type} [Fintype ι] [DecidableEq ι] (E : IntegralData 𝔏 ι) (hE : E.IsValid A relM eo F)
    (hR : 1 ≤ ∑ v, E.radius v) {e : ℕ} (he : 1 ≤ e) (he' : e ≤ 2 * ∑ v, E.radius v + 1) :
    -(∑ v, filtrationHeight deg eo (E.filt v)) -
          90 * ((∑ v, E.radius v : ℕ) : ℝ) ^ 2 *
            Real.log (2 * E.height * (∑ v, E.radius v : ℕ)) ≤
        deg (Fin e) (E.toPointData.sections eo e) ∧
      ∀ s : Finset Nat.Primes, ∑ P ∈ s, E.jetDefect eo rel r P e * Real.log ((P : ℕ) : ℝ) ≤
        ∑ v, filtrationHeight deg eo (E.filt v) +
          90 * ((∑ v, E.radius v : ℕ) : ℝ) ^ 2 *
            Real.log (2 * E.height * (∑ v, E.radius v : ℕ)) := by
  sorry

/-- README 8.4, reduction of sections: for an Arakelov degree on an arithmetic Gaussian geometry,
valid integral data `E` and a prime `P` that divides none of the minors
`(m_v)₀₀(m_w)₀₁ − (m_v)₀₁(m_w)₀₀` (`v ≠ w`), so that the reduced data exist, and every `e`:
`red_P(S(e))` lies in the sections of the reduced data, and
`0 ≤ rank S'(e) − rank S(e) ≤ δ_P(e)`, the first rank taken in the residue system. -/
theorem IntegralData.rank_reduce_sections_sub_le
    {A : Alphabet.{u}} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {eo : 𝔏 ≃o DistOneCoord DM} {F : (ℝ → Setoid A.Space) → ℝ → 𝔏}
    {φ : Equiv.Perm A.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
    {W : ℕ → Type w} [∀ ℓ, AddCommGroup (W ℓ)]
    {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {k : Nat.Primes → Type*} [∀ P, Field (k P)] [∀ P : Nat.Primes, Algebra (ZMod P) (k P)]
    {V' : Nat.Primes → Type*} [∀ P, AddCommGroup (V' P)] [∀ P, Module (k P) (V' P)]
    {DN : (P : Nat.Primes) → (ι : Type) → Set (Submodule (k P) (ι → V' P))}
    {relN : (P : Nat.Primes) → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P) → ℝ≥0∞}
    {𝔏' : Nat.Primes → Type*} [∀ P, CompleteLattice (𝔏' P)]
    {eN : (P : Nat.Primes) → 𝔏' P ≃o DistOneCoord (DN P)}
    {Φ : (P : Nat.Primes) → (ℝ → Setoid A.Space) → ℝ → 𝔏' P}
    {φN : (P : Nat.Primes) → Equiv.Perm A.Space → (ι : Type) → Submodule (k P) (ι → V' P) →
      Submodule (k P) (ι → V' P)}
    {red : (P : Nat.Primes) → (ι : Type) → Submodule ℚ (ι → V) → Submodule (k P) (ι → V' P)}
    (h : A.IsArithmeticGaussianGeometry DM relM eo F φ D rel o L shift C scale r act DN relN eN Φ
      φN red)
    {deg : (ι : Type) → Submodule ℚ (ι → V) → ℝ}
    (hdeg : Alphabet.IsArithmeticGaussianGeometry.IsArakelovDegree A relM eo F φ rel r deg)
    {ι : Type} [Fintype ι] [DecidableEq ι] (E : IntegralData 𝔏 ι) (hE : E.IsValid A relM eo F)
    (P : Nat.Primes)
    (hP : ∀ v w, v ≠ w →
      ¬ ((P : ℕ) : ℤ) ∣ E.mat v 0 0 * E.mat w 0 1 - E.mat v 0 1 * E.mat w 0 0) (e : ℕ) :
    red P (Fin e) (E.toPointData.sections eo e) ≤
        (E.reduce eo (eN P) (red P)).sections (eN P) e ∧
      0 ≤ (relN P (Fin e) ((E.reduce eo (eN P) (red P)).sections (eN P) e) ⊥).toReal -
          (relM (Fin e) (E.toPointData.sections eo e) ⊥).toReal ∧
      (relN P (Fin e) ((E.reduce eo (eN P) (red P)).sections (eN P) e) ⊥).toReal -
          (relM (Fin e) (E.toPointData.sections eo e) ⊥).toReal ≤ E.jetDefect eo rel r P e := by
  sorry

end TauCetiRoadmap.HeightsOfFilteredBinaryForms
