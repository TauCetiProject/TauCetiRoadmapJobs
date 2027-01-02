module

public import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
public import Mathlib.Data.Matrix.Block
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.UniformOn
public import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
public import TauCeti.InformationTheory.LabelEntropy

/-!
# Arithmetic Gaussian geometries: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* pure subspaces form a continuous rank lattice (1.2(a)):
  `IsClosedSystem.exists_orderIso_pureSubspace`;
* existence and uniqueness of a saturated realisation from generators (2.2(a)):
  `existsUnique_isSaturatedRealisation`;
* local data: asymptotic steps (3.2), two-column tests at a normal represented model (4.2), the
  saturated realisation of the local data and its uniqueness (5.1(a)), its commuting with the
  renaming group (5.1(b)), and two step subspaces (5.3):
  `Alphabet.IsColumnRealisation.exists_isAsymptoticStep`,
  `Alphabet.IsNormalRepresentedModel.apply_twoColumn_eq`,
  `Alphabet.IsNormalRepresentedModel.existsUnique_isLocalData`,
  `Alphabet.IsLocalData.act_apply_eq_apply_action` and `Alphabet.IsLocalData.apply_sup_step`;
* the prime defect bound (6.3(b)):
  `Alphabet.IsNormalRepresentedModel.exists_sum_log_mul_rel_le_allocationEntropy`.

Conventions of the formal statements:

* Real-valued and continuous rank lattices, L² filtrations, the distance of filtrations, the
  matrix action, submodule systems, measured and finite-mass systems, generated families and rank
  density are those of ContinuousRankLatticesAndFiltrations (1.1, 3.1, 5.1, Conventions, 9.1, 9.4,
  10.1, 12.5); sup-convolution, constant filtrations and dilations those of
  ContinuousRankLatticesAndFiltrations 3.2, 3.3 and 7.1; morphisms of submodule systems and
  rank-preserving actions those of ContinuousRankLatticesAndFiltrations 9.3 and 12.1; column spans
  that of RealisationOfMatrixRankFunctionals 1.3; lattice and closed systems, purity, local rank
  and rate those of LatticeSystemsWithRealScalingAndPlaces (3.1, 4.1, 4.2); coordinate alphabets,
  paths, column functionals, the axiom packages, row allocations, representing pairs and
  represented Gaussian models those of EntropyProfilesAndGaussianModels (1.1–9.1) and
  EntropyProfilesAndGaussianModelsPartII (3.1, 9.1); lattice words and dense generation those of
  RealisationOfMatrixRankFunctionals (2.1, 3.4); morphisms of closed systems that of
  RealisationOfMatrixRankFunctionalsPartII 3.1; and closed realisations of a column functional
  that of EntropyProfilesAndGaussianModelsPartII 6.4. They are restated here, since this file
  cannot import another roadmap. Those that a supplier's companion file declares keep its body:
  the companion file of the roadmap that states them, or that of
  EntropyProfilesAndGaussianModelsPartII, which formalises several of its suppliers' prose notions
  (`IsRankPreservingAction` among them). Seven are stated by their suppliers in prose only, have no
  companion definition to agree with, and are formalised here from that prose: `LatticeWord` and
  `LatticeWord.wordValue` (RealisationOfMatrixRankFunctionals 2.1), `IsDenselyGenerating`
  (RealisationOfMatrixRankFunctionals 3.4), `oneCoordScale`
  (RealisationOfMatrixRankFunctionalsPartII, Conventions), `IsClosedSystemHom` and
  `IsClosedSystemIso` (RealisationOfMatrixRankFunctionalsPartII 3.1), and
  `Alphabet.IsColumnRealisation` (EntropyProfilesAndGaussianModelsPartII 6.4).
* The pure subspaces in `ι` coordinates are a subtype of the submodules of `W^ι`. Their joins are
  saturations of sums, not sums, so the lattice of README 1.2 is stated through a bounded lattice
  `P` with an order isomorphism onto the pure subspaces; the order fixes the lattice structure.
* A saturated realisation (`IsSaturatedRealisation`) takes the finite-mass system over a
  commutative `A`-algebra `K`, read over `A` (LatticeSystemsWithRealScalingAndPlaces 4.5): matrices
  over `A` act on it through `A → K`. The case `K = A` is README 2.1; Layer 5 uses `A = ℤ`,
  `K = ℚ`. A realisation is a family of total maps whose axioms are required on distinguished
  subspaces, and uniqueness is equality on distinguished subspaces.
* The condition (g3) of README 2.2 is written with the rate: `lr(sat S) = rate(S)` for every
  closed `S ⊆ o^ι` (LatticeSystemsWithRealScalingAndPlaces 5.4(a)).
* Asymptotic steps are given by a predicate (`IsAsymptoticStep`, a greatest closed lower bound),
  never by choice. The norm `‖x‖` of a filtration `x` on `I` is `⟨x, x⟩_I^(1/2)`.
* The sum over all primes in README 6.3 is the `[0, ∞]`-valued sum over `Nat.Primes`; the bound
  by the maximum of `E` is stated as the existence of one allocation, a maximiser, that bounds it.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology Set
open scoped ENNReal NNReal

universe u v w

namespace TauCetiRoadmap.ArithmeticGaussianGeometries

/-! ## Definitions of the supplier roadmaps -/

/-- ContinuousRankLatticesAndFiltrations 1.1: a real-valued lattice is a lattice with a function
`val : L → ℝ` that is modular, strictly monotone, and has limits along monotone sequences on which
it is bounded: an increasing sequence with `val` bounded above has an upper bound `b` with
`val (u n) → val b`, and dually. -/
structure IsRealValuedLattice {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val
  upper_limit : ∀ u : ℕ → L, Monotone u → BddAbove (range (val ∘ u)) →
    ∃ b, (∀ n, u n ≤ b) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))
  lower_limit : ∀ u : ℕ → L, Antitone u → BddBelow (range (val ∘ u)) →
    ∃ b, (∀ n, b ≤ u n) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))

/-- ContinuousRankLatticesAndFiltrations 1.1: a continuous rank lattice is a bounded real-valued
lattice with `val ⊥ = 0`. -/
structure IsContinuousRankLattice {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) : Prop
    extends IsRealValuedLattice val where
  val_bot : val ⊥ = 0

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

/-- LatticeSystemsWithRealScalingAndPlaces 3.1: the log index `ind(A) = rel(A, o^ι) − rel(o^ι, A)`.
-/
def latticeLogIndex {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (ι : Type) (A : Submodule R (ι → W)) : ℝ :=
  (rel ι A (coordPower o ι)).toReal - (rel ι (coordPower o ι) A).toReal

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

/-- LatticeSystemsWithRealScalingAndPlaces 4.2: the rate `rate(S) = rel(S, scale_1 S)` of a closed
subspace `S`. -/
def scalingRate {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (ι : Type) (S : Submodule R (ι → W)) : ℝ :=
  (rel ι S (scale ι 1 S)).toReal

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

/-- EntropyProfilesAndGaussianModels 4.2: the path `zero`, equal to `⊥` for `t ≤ 0` and to `⊤`
for `t > 0`. -/
def zeroPath (A : Alphabet.{u}) : ℝ → Setoid A.Space :=
  fun t => if t ≤ 0 then ⊥ else ⊤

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

/-- EntropyProfilesAndGaussianModels 5.3: the profile distance
`d_I(x, x') = (∫_0^(H(I)) (q_x − q_x')² dh)^(1/2)`. -/
def profileDist (A : Alphabet.{u}) (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space) : ℝ :=
  Real.sqrt (∫ h in Ioc 0 (A.fullEntropy I),
    (A.profileQuantile I x h - A.profileQuantile I x' h) ^ 2)

/-- EntropyProfilesAndGaussianModels 8.5: the closure conditions on a predicate `Q` on paths:
`Q(x)` implies that `x` is finitely supported; `Q` is stable under dilations `D_ξ` for `ξ > 0`
and under transport by renamings; `Q(zero)`; and `Q(x)`, `Q(x')` for filtrations on disjoint sets
imply `Q(x + x')`. -/
structure IsStablePathPredicate (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop) : Prop where
  exists_filtration : ∀ x, Q x → ∃ I, A.IsPartitionFiltration I x
  dilation : ∀ x (ξ : ℝ), 0 < ξ → Q x → Q (A.pathDilation ξ x)
  transport : ∀ x (I : Finset A.Coord) (g : Equiv.Perm A.Space), A.IsRenamingOn I g → Q x →
    Q fun t => (x t).comap g.symm
  zeroPath : Q A.zeroPath
  sum : ∀ x x' (I I' : Finset A.Coord), Disjoint I I' → A.IsPartitionFiltration I x →
    A.IsPartitionFiltration I' x' → Q x → Q x' → Q (A.pathSum x x')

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

/-- EntropyProfilesAndGaussianModels, Conventions: an integer `ρ × κ` matrix has the unit-column
condition if every unit vector `e_j`, `j ∈ ρ`, is one of its columns. -/
def HasUnitColumns {ρ κ : Type*} [DecidableEq ρ] (v : Matrix ρ κ ℤ) : Prop :=
  ∀ j, ∃ i, (fun k => v k i) = Pi.single j 1

/-- EntropyProfilesAndGaussianModels 9.1: the integrated column rank
`icr(v, U, β) = ∫ (rank v[(U_i(b − β_i))_i] − card(ρ) · 1_(b < 0)) db` of an integer `ρ × κ`
matrix `v`, families `U_i` of one-coordinate subspaces indexed by the level, and shifts `β`; the
Bochner integral gives `0` when the integrand is not integrable. -/
def colRankIntegral {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {ρ κ : Type}
    [Fintype ρ] (v : Matrix ρ κ ℤ) (U : κ → ℝ → Submodule R W) (β : κ → ℝ) : ℝ :=
  ∫ b, ((rel ρ (colSpan (fun i => U i (b - β i)) (v.map (Int.cast : ℤ → R))) ⊥).toReal -
    (Fintype.card ρ : ℝ) * (Iio (0 : ℝ)).indicator (fun _ => (1 : ℝ)) b)

/-- EntropyProfilesAndGaussianModels 8.4: `G(d, ϑ) = E max(dZ − ϑ, 0)` for a standard normal
variable `Z`. -/
def gaussianExcess (d ϑ : ℝ) : ℝ :=
  ∫ z, max (d * z - ϑ) 0 ∂(gaussianReal 0 1)

namespace Alphabet

/-- EntropyProfilesAndGaussianModels 1.1: the mixed alphabet, with coordinates `ℕ × ℕ` and
`a + 2` letters at the coordinate `(a, b)`. -/
def mixed : Alphabet.{0} where
  Coord := ℕ × ℕ
  card n := n.1 + 2
  two_le_card n := by omega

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

/-- EntropyProfilesAndGaussianModels 8.1: a column functional, a real function of column systems
`s = (v, x, β)` of every finite shape, here of shape `Fin m × Fin n`: an integer matrix `v`,
labels `x_i` and shifts `β_i`. -/
abbrev ColumnMap (A : Alphabet.{u}) : Type u :=
  ∀ m n : ℕ, Matrix (Fin m) (Fin n) ℤ → (Fin n → ℝ → Setoid A.Space) → (Fin n → ℝ) → ℝ

/-- EntropyProfilesAndGaussianModels 8.1: a column system is `Q`-admissible if its matrix has the
unit-column condition and all its labels satisfy `Q`. -/
def IsAdmissibleSystem (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop) {m n : ℕ}
    (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space) : Prop :=
  HasUnitColumns v ∧ ∀ i, Q (x i)

end Alphabet

/-- EntropyProfilesAndGaussianModels 8.1: the block matrix `[v u; 0 v']`, indexed by
`Fin (m + m') × Fin (n + n')`; `[v 0; 0 v']` is the matrix of `s ⊕ s'`. -/
def upperBlockMatrix {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (u : Matrix (Fin m) (Fin n') ℤ) (v' : Matrix (Fin m') (Fin n') ℤ) :
    Matrix (Fin (m + m')) (Fin (n + n')) ℤ :=
  Matrix.reindex finSumFinEquiv finSumFinEquiv (Matrix.fromBlocks v u 0 v')

/-- EntropyProfilesAndGaussianModels 8.1: the matrix `v` with its column `i` multiplied by `q`. -/
def columnScaled {m n : ℕ} (v : Matrix (Fin m) (Fin n) ℤ) (i : Fin n) (q : ℤ) :
    Matrix (Fin m) (Fin n) ℤ :=
  fun k j => if j = i then q * v k j else v k j

/-- EntropyProfilesAndGaussianModels 8.3: the column axioms `CA(Q, f)`: additivity on `s ⊕ s'`,
the diagonal value `f(Id(x, β)) = Σ_j β_j`, monotonicity under `s' = p·s·q` with `p` invertible
over `ℤ` and `q` matching labels and lowering shifts, the triangular inequality
`f(s ⊕ s') ≤ f([s u; 0 s'])`, invariance under `𝒢`, invariance under adding a label on a disjoint
set, and the raise law `f(s with shifts β + c) = f(s) + card(ρ)·c`; the systems `s`, `s'` are
`Q`-admissible, and so is the block system of the triangular inequality. -/
structure Alphabet.SatisfiesColumnAxioms (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (f : A.ColumnMap) : Prop where
  add_upperBlock : ∀ {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (v' : Matrix (Fin m') (Fin n') ℤ)
    (x' : Fin n' → ℝ → Setoid A.Space) (β' : Fin n' → ℝ),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q v' x' →
      f (m + m') (n + n') (upperBlockMatrix v 0 v') (Fin.append x x') (Fin.append β β') =
        f m n v x β + f m' n' v' x' β'
  identity_eq_sum : ∀ (m : ℕ) (x : Fin m → ℝ → Setoid A.Space) (β : Fin m → ℝ),
    (∀ j, Q (x j)) → f m m 1 x β = ∑ j, β j
  le_of_eq_mul_mul : ∀ {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (v' : Matrix (Fin m') (Fin n') ℤ)
    (x' : Fin n' → ℝ → Setoid A.Space) (β' : Fin n' → ℝ) (p : Matrix (Fin m') (Fin m) ℤ)
    (p' : Matrix (Fin m) (Fin m') ℤ) (q : Matrix (Fin n) (Fin n') ℤ),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q v' x' → p * p' = 1 → p' * p = 1 →
    v' = p * v * q → (∀ i i', q i i' ≠ 0 → x i = x' i' ∧ β' i' ≤ β i) →
      f m' n' v' x' β' ≤ f m n v x β
  le_upperBlock : ∀ {m n m' n' : ℕ} (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (v' : Matrix (Fin m') (Fin n') ℤ)
    (x' : Fin n' → ℝ → Setoid A.Space) (β' : Fin n' → ℝ) (u : Matrix (Fin m) (Fin n') ℤ),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q v' x' →
    HasUnitColumns (upperBlockMatrix v u v') →
      f (m + m') (n + n') (upperBlockMatrix v 0 v') (Fin.append x x') (Fin.append β β') ≤
        f (m + m') (n + n') (upperBlockMatrix v u v') (Fin.append x x') (Fin.append β β')
  transport_eq : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
    (β : Fin n → ℝ) (g : Equiv.Perm A.Space), A.IsFiniteRenaming g →
    A.IsAdmissibleSystem Q v x → f m n v (fun i => A.pathTransport g (x i)) β = f m n v x β
  pathSum_eq : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
    (β : Fin n → ℝ) (I I' : Finset A.Coord) (x' : ℝ → Setoid A.Space),
    A.IsAdmissibleSystem Q v x → (∀ i, A.IsPartitionFiltration I (x i)) → Q x' →
    A.IsPartitionFiltration I' x' → Disjoint I I' →
      f m n v (fun i => A.pathSum (x i) x') β = f m n v x β
  shift_add_const : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (c : ℝ), A.IsAdmissibleSystem Q v x →
      f m n v x (fun i => β i + c) = f m n v x β + m * c

/-- EntropyProfilesAndGaussianModels 8.4, the axiom pair: if `Q(x)`, `Q(x')` and `x, x'` are
filtrations on `I` on a common chain over `I`, then `J(T(x, x', ϑ)) = ϑ + G(d_I(x, x'), ϑ)`, where
`T(x, x', ϑ)` is the two-column test with matrix `(1 1)`, labels `x, x'` and shifts `0, ϑ`. -/
def Alphabet.SatisfiesPair (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) : Prop :=
  ∀ (I : Finset A.Coord) (x x' : ℝ → Setoid A.Space), Q x → Q x' →
    A.IsPartitionFiltration I x → A.IsPartitionFiltration I x' → A.IsOnCommonChain I x x' →
    ∀ ϑ : ℝ, J 1 2 !![1, 1] ![x, x'] ![0, ϑ] = ϑ + gaussianExcess (A.profileDist I x x') ϑ

/-- EntropyProfilesAndGaussianModels 8.4, the axiom scale: `J(D_ξ s) = ξ·J(s)` for `ξ > 0` and
`Q`-admissible `s`, where `D_ξ s` has its labels dilated and its shifts multiplied by `ξ`. -/
def Alphabet.SatisfiesScale (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) : Prop :=
  ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ)
    (ξ : ℝ), 0 < ξ → A.IsAdmissibleSystem Q v x →
      J m n v (fun i => A.pathDilation ξ (x i)) (fun i => ξ * β i) = ξ * J m n v x β

/-- EntropyProfilesAndGaussianModels 8.4, the axiom unit: `J` does not change when one column of a
`Q`-admissible system is multiplied by a nonzero integer and the result is `Q`-admissible. -/
def Alphabet.SatisfiesUnit (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) : Prop :=
  ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ)
    (i : Fin n) (q : ℤ), q ≠ 0 → A.IsAdmissibleSystem Q v x →
    A.IsAdmissibleSystem Q (columnScaled v i q) x → J m n (columnScaled v i q) x β = J m n v x β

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

/-- EntropyProfilesAndGaussianModels 8.4: the prime-defect axioms `PD(Q, J, Δ)`, required at every
prime `ℓ`: `CA(Q, Δ_ℓ)`; `Δ_ℓ` is unchanged when a column is multiplied by `ℓ` and its shift raised
by `1`; `Δ_ℓ ≤ J`; and the star axiom: for every `Q`-admissible `s`, finite set `P` of primes and
`ε > 0` there are a shift subgradient `sh` of `J` at `s` and a row allocation `w` of `(s.v, sh)`
with `Σ_(ℓ ∈ P) log ℓ · (J(s) − Δ_ℓ(s)) ≤ E(s.v, w) + ε`. -/
structure Alphabet.SatisfiesPrimeDefect (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) (Δ : ℕ → A.ColumnMap) : Prop where
  columnAxioms : ∀ ℓ : ℕ, ℓ.Prime → A.SatisfiesColumnAxioms Q (Δ ℓ)
  mul_prime_col : ∀ ℓ : ℕ, ℓ.Prime → ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ) (i : Fin n),
    A.IsAdmissibleSystem Q v x → A.IsAdmissibleSystem Q (columnScaled v i ℓ) x →
      Δ ℓ m n (columnScaled v i ℓ) x (Function.update β i (β i + 1)) = Δ ℓ m n v x β
  le_functional : ∀ ℓ : ℕ, ℓ.Prime → ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
      Δ ℓ m n v x β ≤ J m n v x β
  defect_le_entropy : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
    ∀ P : Finset ℕ, (∀ ℓ ∈ P, ℓ.Prime) → ∀ ε > 0, ∃ sh : Fin n → ℝ,
      (∀ β' : Fin n → ℝ, J m n v x β + ∑ i, sh i * (β' i - β i) ≤ J m n v x β') ∧
      ∃ w : Matrix (Fin m) (Fin n) ℝ, IsRowAllocationOf v sh w ∧
        ∑ ℓ ∈ P, Real.log ℓ * (J m n v x β - Δ ℓ m n v x β) ≤ allocationEntropy v w + ε

/-- EntropyProfilesAndGaussianModels 8.4: the Gaussian functional axioms `GF(Q, J, Δ)`:
`CA(Q, J)`, `PD(Q, J, Δ)`, unit, scale, convexity of `β ↦ J(s with shifts β)` on `Q`-admissible
systems, and pair. -/
structure Alphabet.SatisfiesGaussianAxioms (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) (Δ : ℕ → A.ColumnMap) : Prop where
  columnAxioms : A.SatisfiesColumnAxioms Q J
  primeDefect : A.SatisfiesPrimeDefect Q J Δ
  unit_invariant : A.SatisfiesUnit Q J
  scale_homogeneous : A.SatisfiesScale Q J
  convexOn_shifts : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space),
    A.IsAdmissibleSystem Q v x → ConvexOn ℝ univ (J m n v x)
  pair_formula : A.SatisfiesPair Q J

/-- EntropyProfilesAndGaussianModels 9.1: the integrated column rank `icr_F` of a map `F` from
paths to filtrations of `L ≃o Sub(1)`, as a column functional:
`icr_F(v, x, β) = icr(v, (F x_i)_i, β)`. -/
def Alphabet.colRankMap (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) :
    A.ColumnMap :=
  fun _ _ v x β => colRankIntegral rel v (fun i b => e (F (x i) b)) β

/-- EntropyProfilesAndGaussianModels 10.2: two filtrations have Gaussian quadrant ranks if there
are reals `p, q, r` with `rank(y_a ⊓ y'_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for all `a, b`. -/
def HasGaussianQuadrants {L : Type*} [Lattice L] (val : L → ℝ) (y y' : ℝ → L) : Prop :=
  ∃ p q r : ℝ, ∀ a b, val (y a ⊓ y' b) =
    ((gaussianReal 0 1).prod (gaussianReal 0 1)).real {w | a ≤ p * w.1 ∧ b ≤ q * w.1 + r * w.2}

/-- EntropyProfilesAndGaussianModelsPartII 3.1 and Conventions: `(M, F)` represents the column
functional `J` for `Q`: `M` is a mass-one system over `ℚ` (a finite-mass system with
`rel(W, 0) = 1`), `F` maps every path to an L² filtration of `M`, `F(zero) = const_0`, and
`icr_F(s) = J(s)` for every `Q`-admissible `s`. -/
structure Alphabet.IsRepresentation (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (J : A.ColumnMap) {W : Type v} [AddCommGroup W] [Module ℚ W]
    (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop where
  finiteMass : IsFiniteMassSystem D rel
  mass_eq_one : rel Unit ⊤ ⊥ = 1
  sqIntegrable : ∀ x, IsSquareIntegrableFiltration (fun S => oneCoordRank rel (e S)) (F x)
  apply_zeroPath : F A.zeroPath = constFiltration 0
  colRankMap_eq : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
    (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x → A.colRankMap rel e F m n v x β = J m n v x β

/-- EntropyProfilesAndGaussianModelsPartII, Conventions: the steps `(F x)_a`, `Q(x)`, `a ∈ ℝ`, of a
map `F` from paths to filtrations of `L ≃o Sub(1)`, as one-coordinate subspaces of `W`; the step
family of `(M, F, Q)` is the family they generate. -/
def Alphabet.stepSet (A : Alphabet.{u}) {R : Type*} {W : Type*} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))} {L : Type*} [CompleteLattice L]
    (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L)
    (Q : (ℝ → Setoid A.Space) → Prop) : Set (Submodule R W) :=
  {U | ∃ x a, Q x ∧ U = e (F x a)}

/-- EntropyProfilesAndGaussianModelsPartII 9.1: a represented Gaussian model `(J, Δ, M, F)`: for the
finitely supported filtrations, `GF(finitely supported, J, Δ)` holds, `(M, F)` represents `J`, `M`
is generated by its steps up to closure, the steps of filtrations on disjoint sets are independent
(prod), and `F` satisfies (add), (lift) and (dist lift) as in 5.1. -/
structure Alphabet.IsRepresentedModel (A : Alphabet.{u}) (J : A.ColumnMap) (Δ : ℕ → A.ColumnMap)
    {W : Type v} [AddCommGroup W] [Module ℚ W] (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop where
  gaussianAxioms : A.SatisfiesGaussianAxioms A.IsFinitelySupported J Δ
  representation : A.IsRepresentation A.IsFinitelySupported J D rel e F
  rankDense : IsRankDense D rel (A.stepSet e F A.IsFinitelySupported)
  independent_steps : ∀ I I' : Finset A.Coord, Disjoint I I' →
    AreIndependentClasses rel (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I)))
      (generatedFamily (A.stepSet e F (A.IsPartitionFiltration I')))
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

/-- RealisationOfMatrixRankFunctionalsPartII, Conventions: the scaling flow on one-coordinate
subspaces. `oneCoordScale scale t V` is the submodule of `W` whose power in one coordinate is
`scale_t(V^1)`. -/
def oneCoordScale {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W] [Module R W]
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (t : ℝ)
    (V : Submodule R W) : Submodule R W :=
  (scale Unit t (coordPower V Unit)).comap (LinearMap.pi fun _ : Unit => LinearMap.id)

/-- RealisationOfMatrixRankFunctionals 2.1: lattice words over a type `Λ` of generators, with
matrices over `R`. A word comes with a finite type of coordinates: each generator is a word in one
coordinate; `e ⊕ e'` is a word in `ι ⊕ κ` coordinates for words `e` in `ι` and `e'` in `κ`
coordinates; `t·e` is a word in `κ` coordinates for a word `e` in `ι` coordinates and a
right-invertible `κ × ι` matrix `t`; and `e ∩ t⁻¹e'` is a word in `ι` coordinates for words `e`
in `ι` and `e'` in `κ` coordinates and any `κ × ι` matrix `t`. -/
inductive LatticeWord (R : Type u) [CommRing R] (Λ : Type v) : Type → Type (max u v 1) where
  | atom (g : Λ) : LatticeWord R Λ Unit
  | sumWord {ι κ : Type} : LatticeWord R Λ ι → LatticeWord R Λ κ → LatticeWord R Λ (ι ⊕ κ)
  | mapWord {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ] (t : Matrix κ ι R)
      (ht : ∃ s : Matrix ι κ R, t * s = 1) : LatticeWord R Λ ι → LatticeWord R Λ κ
  | meetComapWord {ι κ : Type} [Fintype ι] (t : Matrix κ ι R) :
      LatticeWord R Λ ι → LatticeWord R Λ κ → LatticeWord R Λ ι

/-- RealisationOfMatrixRankFunctionals 2.1: the value `e(U) ⊆ W^ι` of a lattice word `e` at a
family `U` of one-coordinate subspaces, by induction on the word: `U_g^1` for a generator, the
direct sum, the image under the matrix, and `e(U) ∩ t⁻¹e'(U)`. -/
def LatticeWord.wordValue {R : Type u} [CommRing R] {Λ : Type v} {W : Type w} [AddCommGroup W]
    [Module R W] (U : Λ → Submodule R W) : {ι : Type} → LatticeWord R Λ ι → Submodule R (ι → W)
  | _, .atom g => coordPower (U g) Unit
  | _, .sumWord e e' => coordSum (LatticeWord.wordValue U e) (LatticeWord.wordValue U e')
  | _, @LatticeWord.mapWord _ _ _ _ _ _ _ _ t _ e =>
      (LatticeWord.wordValue U e).map (matrixAct t)
  | _, @LatticeWord.meetComapWord _ _ _ _ _ _ t e e' =>
      LatticeWord.wordValue U e ⊓ (LatticeWord.wordValue U e').comap (matrixAct t)

/-- RealisationOfMatrixRankFunctionals 3.4: a family `U` of one-coordinate subspaces generates a
family `𝓛` of distinguished subspaces densely if every `U_g^1` lies in `𝓛(1)` and, for every
finite `ι`, every `S ∈ 𝓛(ι)` and every `ε > 0`, some lattice word `e` in `ι` coordinates has
`rel(S, e(U)) + rel(e(U), S) < ε`. -/
def IsDenselyGenerating {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (𝓛 : (ι : Type) → Set (Submodule R (ι → W))) {Λ : Type w} (U : Λ → Submodule R W) : Prop :=
  (∀ g, coordPower (U g) Unit ∈ 𝓛 Unit) ∧
    ∀ (ι : Type) [Finite ι], ∀ S ∈ 𝓛 ι, ∀ ε : ℝ≥0∞, 0 < ε →
      ∃ e : LatticeWord R Λ ι,
        rel ι S (LatticeWord.wordValue U e) + rel ι (LatticeWord.wordValue U e) S < ε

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

/-- EntropyProfilesAndGaussianModelsPartII 6.4: a closed realisation of a column functional `f`
for a predicate `Q` on paths: a closed system over `ℤ` and a map `U` from paths to one-coordinate
subspaces with `U(zero) = o`, such that `U(x)` is closed whenever `Q(x)`; the subspaces
`scale_β(U(x))`, over the `x` with `Q(x)` and `β ∈ ℝ`, generate the lattices densely (so each of
them is a lattice); and for every `Q`-admissible column system `s = (v, x, β)` the column span
`U[s] = Σ_i v_i · scale_(−β_i)(U(x_i))` is a lattice of log index `f(s)`. -/
structure Alphabet.IsColumnRealisation (A : Alphabet.{u}) (Q : (ℝ → Setoid A.Space) → Prop)
    (f : A.ColumnMap) {W : Type v} [AddCommGroup W]
    (D : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞)
    (o : Submodule ℤ W) (L : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W))
    (C : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W))
    (U : (ℝ → Setoid A.Space) → Submodule ℤ W) : Prop where
  isClosedSystem : IsClosedSystem D rel o L shift C scale
  apply_zeroPath : U A.zeroPath = o
  closed_mem : ∀ x, Q x → coordPower (U x) Unit ∈ C Unit
  isDenselyGenerating :
    IsDenselyGenerating rel L fun p : {x // Q x} × ℝ => oneCoordScale scale p.2 (U p.1)
  colSpan_mem_lattices : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
      colSpan (fun i => oneCoordScale scale (-β i) (U (x i))) v ∈ L (Fin m)
  latticeLogIndex_colSpan : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ)
    (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
      latticeLogIndex rel o (Fin m) (colSpan (fun i => oneCoordScale scale (-β i) (U (x i))) v) =
        f m n v x β

/-! ## Layer 1: Rank lattices of pure subspaces -/

/-- README 1.2(a): in a closed system over a commutative ring `R`, the pure subspaces in `ι`
coordinates, ordered by inclusion, form a lattice with meet `S ∩ S'`, join `sat(S + S')`, least
element `0` and greatest element `o^ι`, and with the local rank `lr` as rank it is a continuous
rank lattice of total rank `card ι`. Stated through a bounded lattice `P` with an order isomorphism
`e` onto the pure subspaces: such a `P` exists, its meets are intersections, `lr ∘ e` is a
continuous rank, and `lr(e ⊤) = card ι`; the joins of `P` are then the least pure upper bounds,
the saturations of sums (LatticeSystemsWithRealScalingAndPlaces 5.4(a)). -/
theorem IsClosedSystem.exists_orderIso_pureSubspace {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) (ι : Type) [Fintype ι] :
    ∃ (P : Type v) (_ : Lattice P) (_ : BoundedOrder P)
      (e : P ≃o {S : Submodule R (ι → W) // IsPureSubspace C o scale ι S}),
      (∀ a b : P, ((e (a ⊓ b) : Submodule R (ι → W))) =
        (e a : Submodule R (ι → W)) ⊓ (e b : Submodule R (ι → W))) ∧
      IsContinuousRankLattice (fun a : P => closedLocalRank rel o scale ι (e a)) ∧
      closedLocalRank rel o scale ι (e ⊤) = Fintype.card ι := by
  sorry

/-! ## Layer 2: Saturated realisations -/

/-- README 2.1: a saturated realisation of a finite-mass system `M` over a commutative `A`-algebra
`K`, read over `A`, in a closed system `T` over `A`: maps `r ι` from the submodules of `V^ι` to
those of `W^ι` that are monotone on distinguished subspaces and satisfy, for distinguished `S`,
`S'`, `S''` and every matrix `t` over `A` (acting on `M` through `A → K`): (R1) `r S` is pure with
`lr(r S) = rank S`; (R2) `r (S ⊕ S') = r S ⊕ r S'`; (R3) `r (S ∩ t⁻¹S'') = r S ∩ t⁻¹(r S'')`;
(R4) `t · r S ⊆ r (t S)`. For `K = A` this is a saturated realisation of `M` in `T`. -/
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

/-- README 2.2(a): let `M` be a finite-mass system of mass `1` and `T` a closed system, both over a
commutative ring `A`. Let `U_a` (`a ∈ 𝒜`) be one-coordinate distinguished subspaces of `M` whose
generated family is dense for the rank distance (g1), and `Y_a` one-coordinate pure subspaces of
`T`, with `U_(a₀) = W` and `Y_(a₀) = o` for some `a₀` (g2), such that
`rate(Σ_i v_i·Y_(α_i)) = rank(Σ_i v_i·U_(α_i))`, that is `lr(sat(Σ_i v_i·Y_(α_i)))`, for every
matrix `v` over `A` and every `α` (g3). Then exactly one saturated realisation `r` of `M` in `T`
has `r(U_a) = Y_a` for every `a`; uniqueness is equality on distinguished subspaces. -/
theorem existsUnique_isSaturatedRealisation {A : Type u} [CommRing A] {V : Type w}
    [AddCommGroup V] [Module A V] {DM : (ι : Type) → Set (Submodule A (ι → V))}
    {relM : (ι : Type) → Submodule A (ι → V) → Submodule A (ι → V) → ℝ≥0∞}
    (hM : IsFiniteMassSystem DM relM) (hmass : relM Unit ⊤ ⊥ = 1) {W : Type v}
    [AddCommGroup W] [Module A W] {D : (ι : Type) → Set (Submodule A (ι → W))}
    {rel : (ι : Type) → Submodule A (ι → W) → Submodule A (ι → W) → ℝ≥0∞}
    {o : Submodule A W} {L : (ι : Type) → Set (Submodule A (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule A (ι → W) → Submodule A (ι → W)}
    {C : (ι : Type) → Set (Submodule A (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule A (ι → W) → Submodule A (ι → W)}
    (hT : IsClosedSystem D rel o L shift C scale) {𝒜 : Type*} (U : 𝒜 → Submodule A V)
    (Y : 𝒜 → Submodule A W) (hU : ∀ a, coordPower (U a) Unit ∈ DM Unit)
    (hdense : IsRankDense DM relM (range U))
    (hY : ∀ a, IsPureSubspace C o scale Unit (coordPower (Y a) Unit))
    (ha₀ : ∃ a₀, U a₀ = ⊤ ∧ Y a₀ = o)
    (hrank : ∀ (ρ κ : Type) [Fintype ρ] [Fintype κ] (v : Matrix ρ κ A) (α : κ → 𝒜),
      scalingRate rel scale ρ (colSpan (Y ∘ α) v) = (relM ρ (colSpan (U ∘ α) v) ⊥).toReal) :
    ∃ r, IsSaturatedRealisation DM relM C rel o scale r ∧
      (∀ a, r Unit (coordPower (U a) Unit) = coordPower (Y a) Unit) ∧
      ∀ r', IsSaturatedRealisation DM relM C rel o scale r' →
        (∀ a, r' Unit (coordPower (U a) Unit) = coordPower (Y a) Unit) →
        ∀ (ι : Type) [Finite ι], ∀ S ∈ DM ι, r' ι S = r ι S := by
  sorry

/-! ## Layer 3: Asymptotic steps of a closed realisation -/

/-- README 3.2: the approximant `V_t(x, β) = o ∩ scale_(e^t β)(U(D_(e^t) x))` of a map `U` from
paths to one-coordinate subspaces of a closed system, in one coordinate. -/
def stepApproximant {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W] [Module R W]
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (A : Alphabet.{w}) (U : (ℝ → Setoid A.Space) → Submodule R W) (x : ℝ → Setoid A.Space)
    (β t : ℝ) : Submodule R (Unit → W) :=
  coordPower o Unit ⊓
    scale Unit (Real.exp t * β) (coordPower (U (A.pathDilation (Real.exp t) x)) Unit)

/-- README 3.2(b): `S` is the asymptotic step `A_β(x)`: the greatest closed lower bound of the
approximants `V_t(x, β)`, `t ∈ ℝ`. -/
def IsAsymptoticStep {R : Type u} [CommRing R] {W : Type v} [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W))) (o : Submodule R W)
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (A : Alphabet.{w}) (U : (ℝ → Setoid A.Space) → Submodule R W) (x : ℝ → Setoid A.Space)
    (β : ℝ) (S : Submodule R (Unit → W)) : Prop :=
  IsGreatest {S' | S' ∈ C Unit ∧ ∀ t : ℝ, S' ≤ stepApproximant o scale A U x β t} S

/-- README 3.2(b), with (a): let `Q` satisfy the closure conditions, `f` a column functional with
the column axioms and pair for `Q`, and `(T, U)` a closed realisation of `f` for `Q`. For `Q(x)`
with `x` a filtration on `I` and every real `β`, the approximants `V_t(x, β)` decrease in `t`, and
their greatest closed lower bound, the asymptotic step `A_β(x)`, exists, is pure, has local rank
`P(‖x‖Z ≥ β)` for a standard normal `Z`, and `rel(V_t(x, β), trunc_φ A_β(x)) → 0` as `t → ∞` for
every `φ`. -/
theorem Alphabet.IsColumnRealisation.exists_isAsymptoticStep {A : Alphabet.{u}}
    {Q : (ℝ → Setoid A.Space) → Prop} (hQ : A.IsStablePathPredicate Q) {f : A.ColumnMap}
    (hf : A.SatisfiesColumnAxioms Q f) (hpair : A.SatisfiesPair Q f) {W : Type v}
    [AddCommGroup W] {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {U : (ℝ → Setoid A.Space) → Submodule ℤ W}
    (hU : A.IsColumnRealisation Q f D rel o L shift C scale U) {I : Finset A.Coord}
    {x : ℝ → Setoid A.Space} (hQx : Q x) (hx : A.IsPartitionFiltration I x) (β : ℝ) :
    Antitone (stepApproximant o scale A U x β) ∧
      ∃ S, IsAsymptoticStep C o scale A U x β S ∧ IsPureSubspace C o scale Unit S ∧
        closedLocalRank rel o scale Unit S =
          (gaussianReal 0 1).real {z | β ≤ Real.sqrt (A.profilePairing I x x) * z} ∧
        ∀ φ : ℝ, Tendsto (fun t => rel Unit (stepApproximant o scale A U x β t)
          (S ⊔ scale Unit φ (coordPower o Unit))) atTop (𝓝 0) := by
  sorry

/-! ## Layer 4: Functionals below J at a normal represented model -/

/-- README 4.1: a normal represented model: a represented Gaussian model `(J, Δ, M, F)` that
satisfies (normal) for all pairs of finitely supported filtrations: for all such `x, x'` there are
reals `p, q, r` with `rank((F x)_a ∩ (F x')_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b)` for all `a, b`. -/
structure Alphabet.IsNormalRepresentedModel (A : Alphabet.{u}) (J : A.ColumnMap)
    (Δ : ℕ → A.ColumnMap) {W : Type v} [AddCommGroup W] [Module ℚ W]
    (D : (ι : Type) → Set (Submodule ℚ (ι → W)))
    (rel : (ι : Type) → Submodule ℚ (ι → W) → Submodule ℚ (ι → W) → ℝ≥0∞) {L : Type*}
    [CompleteLattice L] (e : L ≃o DistOneCoord D) (F : (ℝ → Setoid A.Space) → ℝ → L) : Prop
    extends A.IsRepresentedModel J Δ D rel e F where
  gaussianQuadrants : ∀ x x' : ℝ → Setoid A.Space, A.IsFinitelySupported x →
    A.IsFinitelySupported x' → HasGaussianQuadrants (fun S => oneCoordRank rel (e S)) (F x) (F x')

/-- README 4.1: a column functional `f` is `J`-dominated with bounded defect for `Q`: it satisfies
the column axioms for `Q`, `f(s) ≤ J(s)` for every `Q`-admissible `s`, and for every integer matrix
`v` with the unit-column condition there is `B(v)` with `J(s) − f(s) ≤ B(v)` for every
`Q`-admissible `s` with matrix `v`. -/
structure Alphabet.IsDominatedWithBoundedDefect (A : Alphabet.{u})
    (Q : (ℝ → Setoid A.Space) → Prop) (J f : A.ColumnMap) : Prop where
  columnAxioms : A.SatisfiesColumnAxioms Q f
  le_dominant : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ) (x : Fin n → ℝ → Setoid A.Space)
    (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x → f m n v x β ≤ J m n v x β
  exists_defect_bound : ∀ (m n : ℕ) (v : Matrix (Fin m) (Fin n) ℤ), HasUnitColumns v →
    ∃ B : ℝ, ∀ (x : Fin n → ℝ → Setoid A.Space) (β : Fin n → ℝ), A.IsAdmissibleSystem Q v x →
      J m n v x β - f m n v x β ≤ B

/-- README 4.2: let `(J, Δ, M, F)` be a normal represented model on the mixed alphabet and `f` a
column functional that is `J`-dominated with bounded defect for the finitely supported filtrations
(such as `J` and every `Δ_ℓ`). Then on every two-column test `T(x, x', ϑ)`, with matrix `(1 1)`,
labels `x, x'` and shifts `0, ϑ`, `f(T(x, x', ϑ)) = J(T(x, x', ϑ)) = ϑ + G(d(F x, F x'), ϑ)`. -/
theorem Alphabet.IsNormalRepresentedModel.apply_twoColumn_eq {J : Alphabet.mixed.ColumnMap}
    {Δ : ℕ → Alphabet.mixed.ColumnMap} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏}
    (hP : Alphabet.mixed.IsNormalRepresentedModel J Δ DM relM e F) {f : Alphabet.mixed.ColumnMap}
    (hf : Alphabet.mixed.IsDominatedWithBoundedDefect Alphabet.mixed.IsFinitelySupported J f)
    {x x' : ℝ → Setoid Alphabet.mixed.Space} (hx : Alphabet.mixed.IsFinitelySupported x)
    (hx' : Alphabet.mixed.IsFinitelySupported x') (ϑ : ℝ) :
    f 1 2 !![1, 1] ![x, x'] ![0, ϑ] = J 1 2 !![1, 1] ![x, x'] ![0, ϑ] ∧
      J 1 2 !![1, 1] ![x, x'] ![0, ϑ] =
        ϑ + gaussianExcess (filtrationDist (fun S => oneCoordRank relM (e S)) (F x) (F x')) ϑ := by
  sorry

/-! ## Layer 5: Local data -/

/-- README 5.1: local data `(T, U, a, r)` of a column functional `f`, relative to a mass-one system
`M` over `ℚ` and a map `F` from paths to its L² filtrations: `(T, U)` is a closed realisation of
`f` for the finitely supported filtrations; `a` is an action of the renaming group `𝒢` on `T` by
automorphisms with `a_g(U x) = U(g·x)`; and `r` is a saturated realisation of `M`, read over `ℤ`,
in `T` that sends every step `(F x)_b` to the asymptotic step `A_b(x)`. -/
structure Alphabet.IsLocalData (A : Alphabet.{u}) {V : Type v} [AddCommGroup V] [Module ℚ V]
    (DM : (ι : Type) → Set (Submodule ℚ (ι → V)))
    (relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞) {𝔏 : Type*}
    [CompleteLattice 𝔏] (e : 𝔏 ≃o DistOneCoord DM) (F : (ℝ → Setoid A.Space) → ℝ → 𝔏)
    (f : A.ColumnMap) {W : Type w} [AddCommGroup W] (D : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞)
    (o : Submodule ℤ W) (L : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W))
    (C : (ι : Type) → Set (Submodule ℤ (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W))
    (U : (ℝ → Setoid A.Space) → Submodule ℤ W)
    (act : Equiv.Perm A.Space → (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W))
    (r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)) : Prop where
  isColumnRealisation : A.IsColumnRealisation A.IsFinitelySupported f D rel o L shift C scale U
  isClosedSystemIso_act : ∀ g, A.IsFiniteRenaming g →
    IsClosedSystemIso C rel o scale C rel o scale (act g)
  act_apply : ∀ g x, A.IsFiniteRenaming g → A.IsFinitelySupported x →
    act g Unit (coordPower (U x) Unit) = coordPower (U (A.pathTransport g x)) Unit
  act_one : ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι, act 1 ι S = S
  act_mul : ∀ g h, A.IsFiniteRenaming g → A.IsFiniteRenaming h → ∀ (ι : Type) [Finite ι],
    ∀ S ∈ C ι, act (g * h) ι S = act g ι (act h ι S)
  isSaturatedRealisation : IsSaturatedRealisation DM relM C rel o scale r
  apply_step : ∀ x b, A.IsFinitelySupported x →
    IsAsymptoticStep C o scale A U x b (r Unit (coordPower (e (F x b) : Submodule ℚ V) Unit))

/-- README 5.1(a): let `(J, Δ, M, F)` be a normal represented model on the mixed alphabet and `f`
`J`-dominated with bounded defect for the finitely supported filtrations. For every closed
realisation `(T, U)` of `f` (one exists by README 4.1(e)) there are an action `a` and a saturated
realisation `r` making `(T, U, a, r)` local data of `f`, and they are unique: every other such
pair agrees with them on closed, respectively distinguished, subspaces. -/
theorem Alphabet.IsNormalRepresentedModel.existsUnique_isLocalData
    {J : Alphabet.mixed.ColumnMap} {Δ : ℕ → Alphabet.mixed.ColumnMap} {V : Type v}
    [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏}
    (hP : Alphabet.mixed.IsNormalRepresentedModel J Δ DM relM e F) {f : Alphabet.mixed.ColumnMap}
    (hf : Alphabet.mixed.IsDominatedWithBoundedDefect Alphabet.mixed.IsFinitelySupported J f)
    {W : Type w} [AddCommGroup W] {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {U : (ℝ → Setoid Alphabet.mixed.Space) → Submodule ℤ W}
    (hU : Alphabet.mixed.IsColumnRealisation Alphabet.mixed.IsFinitelySupported f D rel o L shift
      C scale U) :
    ∃ act r, Alphabet.mixed.IsLocalData DM relM e F f D rel o L shift C scale U act r ∧
      ∀ act' r', Alphabet.mixed.IsLocalData DM relM e F f D rel o L shift C scale U act' r' →
        (∀ g, Alphabet.mixed.IsFiniteRenaming g → ∀ (ι : Type) [Finite ι], ∀ S ∈ C ι,
          act' g ι S = act g ι S) ∧
        ∀ (ι : Type) [Finite ι], ∀ S ∈ DM ι, r' ι S = r ι S := by
  sorry

/-- README 5.1(b): in the setting of README 5.1, let `(T, U, a, r)` be local data of `f` and `φ` an
action of the renaming group `𝒢` on `M` by rank-preserving morphisms that moves the steps as
`φ_g((F x)_b) = (F(g·x))_b` for finitely supported `x`, such as the action of
EntropyProfilesAndGaussianModelsPartII 8.5. Then the saturated realisation commutes with the
renaming group: `a_g(r(S)) = r(φ_g(S))` for every `g ∈ 𝒢` and every distinguished `S` in every
finite set of coordinates. -/
theorem Alphabet.IsLocalData.act_apply_eq_apply_action {J : Alphabet.mixed.ColumnMap}
    {Δ : ℕ → Alphabet.mixed.ColumnMap} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏}
    (hP : Alphabet.mixed.IsNormalRepresentedModel J Δ DM relM e F) {f : Alphabet.mixed.ColumnMap}
    (hf : Alphabet.mixed.IsDominatedWithBoundedDefect Alphabet.mixed.IsFinitelySupported J f)
    {W : Type w} [AddCommGroup W] {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {U : (ℝ → Setoid Alphabet.mixed.Space) → Submodule ℤ W}
    {act : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℤ (ι → W) →
      Submodule ℤ (ι → W)} {r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)}
    (hloc : Alphabet.mixed.IsLocalData DM relM e F f D rel o L shift C scale U act r)
    {φ : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℚ (ι → V) →
      Submodule ℚ (ι → V)}
    (hφ : IsRankPreservingAction Alphabet.mixed.IsFiniteRenaming DM relM φ)
    (hstep : ∀ g x b, Alphabet.mixed.IsFiniteRenaming g → Alphabet.mixed.IsFinitelySupported x →
      φ g Unit (coordPower (e (F x b) : Submodule ℚ V) Unit) =
        coordPower (e (F (Alphabet.mixed.pathTransport g x) b) : Submodule ℚ V) Unit)
    {g : Equiv.Perm Alphabet.mixed.Space} (hg : Alphabet.mixed.IsFiniteRenaming g) (ι : Type)
    [Finite ι] {S : Submodule ℚ (ι → V)} (hS : S ∈ DM ι) :
    act g ι (r ι S) = r ι (φ g ι S) := by
  sorry

/-- README 5.3: in the setting of README 5.1, for local data `(T, U, a, r)` of `f`, finitely
supported `x, x'` and reals `b, b'`, the saturated realisation is additive on two step subspaces:
`r((F x)_b + (F x')_(b')) = r((F x)_b) + r((F x')_(b'))`, which is `A_b(x) + A_(b')(x')`. -/
theorem Alphabet.IsLocalData.apply_sup_step {J : Alphabet.mixed.ColumnMap}
    {Δ : ℕ → Alphabet.mixed.ColumnMap} {V : Type v} [AddCommGroup V] [Module ℚ V]
    {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏}
    (hP : Alphabet.mixed.IsNormalRepresentedModel J Δ DM relM e F) {f : Alphabet.mixed.ColumnMap}
    (hf : Alphabet.mixed.IsDominatedWithBoundedDefect Alphabet.mixed.IsFinitelySupported J f)
    {W : Type w} [AddCommGroup W] {D : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {rel : (ι : Type) → Submodule ℤ (ι → W) → Submodule ℤ (ι → W) → ℝ≥0∞}
    {o : Submodule ℤ W} {L : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {C : (ι : Type) → Set (Submodule ℤ (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule ℤ (ι → W) → Submodule ℤ (ι → W)}
    {U : (ℝ → Setoid Alphabet.mixed.Space) → Submodule ℤ W}
    {act : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℤ (ι → W) →
      Submodule ℤ (ι → W)} {r : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W)}
    (hloc : Alphabet.mixed.IsLocalData DM relM e F f D rel o L shift C scale U act r)
    {x x' : ℝ → Setoid Alphabet.mixed.Space} (hx : Alphabet.mixed.IsFinitelySupported x)
    (hx' : Alphabet.mixed.IsFinitelySupported x') (b b' : ℝ) :
    r Unit (coordPower ((e (F x b) : Submodule ℚ V) ⊔ (e (F x' b') : Submodule ℚ V)) Unit) =
      r Unit (coordPower (e (F x b) : Submodule ℚ V) Unit) ⊔
        r Unit (coordPower (e (F x' b') : Submodule ℚ V) Unit) := by
  sorry

/-! ## Layer 6: The prime defect bound -/

/-- README 6.3(a), (b): let `(J, Δ, M, F)` be a normal represented model on the mixed alphabet and,
for every prime `ℓ`, `(T_ℓ, U^ℓ, a_ℓ, r_ℓ)` local data of `Δ_ℓ`, with unit lattice `o_ℓ` and
relative size `rel_ℓ`. Let `U_j = (F x_j)_(b_j)` (`j < m`) be step subspaces with `x_j` finitely
supported, `v` an integer `m × n` matrix with columns `v_i`, and `S_0, …, S_n` distinguished
subspaces of `M` in `m` coordinates with `S_0 = ∏_j U_j`, `S_(i+1) = S_i + v_i·W` and
`S_n = W^m`. Then some row allocation `w` of `[1 | v]`, with column sum `rank U_j` on the identity
column `j` and `rank S_(i+1) − rank S_i` on the column `i` of `v`, satisfies
`Σ_ℓ log ℓ · Σ_i rel_ℓ(r_ℓ(S_(i+1)), r_ℓ(S_i) + v_i·o_ℓ) ≤ E([1 | v], w)`, the sum running over
all primes. -/
theorem Alphabet.IsNormalRepresentedModel.exists_sum_log_mul_rel_le_allocationEntropy
    {J : Alphabet.mixed.ColumnMap} {Δ : ℕ → Alphabet.mixed.ColumnMap} {V : Type v}
    [AddCommGroup V] [Module ℚ V] {DM : (ι : Type) → Set (Submodule ℚ (ι → V))}
    {relM : (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V) → ℝ≥0∞} {𝔏 : Type*}
    [CompleteLattice 𝔏] {e : 𝔏 ≃o DistOneCoord DM}
    {F : (ℝ → Setoid Alphabet.mixed.Space) → ℝ → 𝔏}
    (hP : Alphabet.mixed.IsNormalRepresentedModel J Δ DM relM e F) {W : ℕ → Type w}
    [∀ ℓ, AddCommGroup (W ℓ)] {D : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {rel : (ℓ : ℕ) → (ι : Type) → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ) → ℝ≥0∞}
    {o : (ℓ : ℕ) → Submodule ℤ (W ℓ)} {L : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {shift : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {C : (ℓ : ℕ) → (ι : Type) → Set (Submodule ℤ (ι → W ℓ))}
    {scale : (ℓ : ℕ) → (ι : Type) → ℝ → Submodule ℤ (ι → W ℓ) → Submodule ℤ (ι → W ℓ)}
    {U : (ℓ : ℕ) → (ℝ → Setoid Alphabet.mixed.Space) → Submodule ℤ (W ℓ)}
    {act : (ℓ : ℕ) → Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℤ (ι → W ℓ) →
      Submodule ℤ (ι → W ℓ)}
    {r : (ℓ : ℕ) → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℤ (ι → W ℓ)}
    (hloc : ∀ ℓ, ℓ.Prime → Alphabet.mixed.IsLocalData DM relM e F (Δ ℓ) (D ℓ) (rel ℓ) (o ℓ)
      (L ℓ) (shift ℓ) (C ℓ) (scale ℓ) (U ℓ) (act ℓ) (r ℓ))
    {m n : ℕ} (x : Fin m → ℝ → Setoid Alphabet.mixed.Space)
    (hx : ∀ j, Alphabet.mixed.IsFinitelySupported (x j)) (b : Fin m → ℝ)
    (v : Matrix (Fin m) (Fin n) ℤ) (S : Fin (n + 1) → Submodule ℚ (Fin m → V))
    (hS₀ : S 0 = Submodule.pi Set.univ fun j => (e (F (x j) (b j)) : Submodule ℚ V))
    (hS : ∀ i : Fin n, S i.succ = S i.castSucc ⊔
      colSpan (fun _ : Unit => (⊤ : Submodule ℚ V)) (Matrix.of fun k (_ : Unit) => (v k i : ℚ)))
    (hSn : S (Fin.last n) = ⊤) :
    ∃ w : Matrix (Fin m) (Fin (m + n)) ℝ,
      IsRowAllocationOf
        ((Matrix.fromCols (1 : Matrix (Fin m) (Fin m) ℤ) v).reindex (Equiv.refl _)
          finSumFinEquiv)
        (Fin.append (fun j => oneCoordRank relM (e (F (x j) (b j)))) fun i =>
          (relM (Fin m) (S i.succ) ⊥).toReal - (relM (Fin m) (S i.castSucc) ⊥).toReal) w ∧
      ∑' ℓ : Nat.Primes, ENNReal.ofReal (Real.log ((ℓ : ℕ) : ℝ)) *
          ∑ i : Fin n, rel ℓ (Fin m) (r ℓ (Fin m) (S i.succ))
            (r ℓ (Fin m) (S i.castSucc) ⊔
              colSpan (fun _ : Unit => o ℓ) (Matrix.of fun k (_ : Unit) => v k i)) ≤
        ENNReal.ofReal (allocationEntropy
          ((Matrix.fromCols (1 : Matrix (Fin m) (Fin m) ℤ) v).reindex (Equiv.refl _)
            finSumFinEquiv) w) := by
  sorry

end TauCetiRoadmap.ArithmeticGaussianGeometries
