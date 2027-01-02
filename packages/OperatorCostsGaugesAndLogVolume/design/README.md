# Roadmap: operator costs, gauges and log volume, part I: metric modulars on preadditive categories, scaled weights and the modular rank

**Summary.** The result this roadmap serves is the Birch and Swinnerton-Dyer formula for abelian
varieties over number fields, stated given named inputs: for an abelian variety over a number field,
the order of vanishing of its L-function at `s = 1` equals the rank of its group of rational points,
and the leading coefficient there is the predicted one. The planned roadmap
LeadingTermsOfLFunctionsOfAbelianVarieties states it; it is reached through the later parts of this
roadmap (OperatorCostsGaugesAndLogVolumePartII and OperatorCostsGaugesAndLogVolumePartIII) and the
planned WeightedOperatorSeriesAndLatticeMaps, BanachRankAndIntegralForms and
LatticeRealizationsAndTheProductFormula, whose proofs measure a map of Banach objects by the price
of forcing the image of the unit ball into the ball of radius `e^t`. This part builds the abstract
calculus of such prices.

The objects are *metric-modular categories*: preadditive categories in which every morphism `f` has,
at every real log radius `t`, a modular `c_f(t) ∈ [0, ∞]`, subject to nine axioms, among them
`c_(f+g)(u) ≤ c_f(s) + c_g(t)` when `e^s + e^t ≤ e^u`, `c_(k∘f)(s + t) ≤ c_f(s) + c_k(t)`, decay as
`t → +∞` and a completeness axiom. The classical model is the logarithm of covering numbers of the
image of the unit ball.

The headline theorems are these.

- *The induced metric.* In a metric-modular category, `μ(f) = inf_t max(e^t, c_f(t))` is an additive
  group norm on every `Hom(X, Y)`; `F_i → f` for it exactly when `c_(F_i − f)(t) → 0` for every real
  `t`; every `Hom(X, Y)` is complete, and composition is jointly continuous.
- *Weights.* A family of morphisms has weight at most `w` at parameter `u` and scale `T` when one
  polynomial allowance `P` gives `c_(F_i)(w_i + σ(T_i)·P(|u_i| + h)) ≤ e^(−σ(T_i)·h)` for all members
  and all `h ≥ 1`, where `σ(T) = max(1, T)`. If `F` has weight at most `w` and `H` weight at most `w′`
  at `(u, T)`, then the composites `H_i∘F_i` have weight at most `w + w′`, and weight passes to
  limits along nontrivial filters.
- *The modular rank.* A morphism has at most one modular rank, the least admissible exponent of a
  power growth bound for its profile when that exponent is also a large-scale Lipschitz constant of
  the profile, and the rank is `0` exactly at the zero morphism. If every morphism of `Hom(X, Y)` has a
  modular rank `κ`, then `κ` is lower semicontinuous, and `κ(F_n − f) ≤ Σ_(j≥n) d_j` whenever
  `F_n → f`, `d` is summable and `κ(F_(j+1) − F_j) ≤ d_j` for all `j`.

Mathlib provides preadditive and linear categories, additive group norms and completeness;
GrowthBoundsAndRankEstimatesForDepthMatrices provides polynomial allowances, moderate size and the
scale `σ`; SNumbers provides the entropy numbers behind the classical model; and
CoarseGeometryOfGroupsDictionary the coarse Lipschitz maps compared with large-scale Lipschitz
constants.

Below, Layer 1 builds the modular, the induced metric and its topology, Layer 2 scaled weights and
tame morphisms, and Layer 3 the modular rank; Layers 2 and 3 each rest on Layer 1 only.

## Conventions

- **Categories and composition.** `C` is a category (`CategoryTheory.Category`) with Mathlib's
  `CategoryTheory.Preadditive` structure; objects are `X, Y, Z`. Morphisms compose as maps: for
  `f : X → Y` and `k : Y → Z` the composite is `k∘f : X → Z`, written `f ≫ k` in Lean. `End(X)` is
  Mathlib's `CategoryTheory.End X`, a structure with the bijection `End.homEquiv` onto `X ⟶ X`, whose
  ring structure comes from preadditivity; its product `f·g` is `f∘g`. The metric of `End(X)` is
  the metric of `X ⟶ X` transported along `End.homEquiv`.
- **Extended reals and radii.** `[0, ∞]` is `ℝ≥0∞` with its order, addition and order topology, and
  a real `e^x` is read in it. The argument `t` of `c_f(t)` is a log radius: a larger `t` is a larger
  output radius and a smaller modular. In the classical Checks `log ∞ = ∞`.
- **Filters.** A filter `l` on a set `I` is nontrivial if the empty set is not one of its members
  (Mathlib `Filter.NeBot`). Eventually means for all `i` in some member of `l`. `F_i → f` is a limit
  along `l` for the metric of 1.2 (c).
- **The metric is a definition.** The extended metric `edist(f, g) = μ(f − g)` of 1.2 is a
  definition attached to the metric-modular structure, not a global instance on the type
  `X ⟶ Y`: in a concrete category such as Banach spaces with bounded linear maps, `X ⟶ Y` already
  carries the operator norm, and the two metrics differ (1.2, Checks), although in the classical
  model they give the same topology (1.3, Checks).
- **Scalars.** `𝕜` is a field of the class `RCLike` (the real or the complex numbers) and `C` is
  `𝕜`-linear in the sense of Mathlib's `CategoryTheory.Linear`. Where scalar operators are given as
  a ring map into the centre of the category, Mathlib's `Linear.ofRingMorphism` gives the linear
  structure, and `Module.compHom` restricts the scalars on each `Hom`; an `End(X)`-module is
  restricted along a ring map `R → End(X)` the same way (Mathlib
  `CategoryTheory.Preadditive.moduleEndRight` for the `End(Y)`-module `Hom(X, Y)`). Scalar operators on
  an object are ring maps `R → End(X)` (Mathlib `RingHom`); actions of the multiplicative monoid and
  their intertwiners are Mathlib's `CategoryTheory.Action` and `CategoryTheory.Action.Hom`, with
  `CategoryTheory.Action.res` for restriction, `CategoryTheory.Functor.mapAction` with
  `CategoryTheory.Functor.mapAddHom` for additive functors, `CategoryTheory.Iso.conj` for transport,
  and `CategoryTheory.isUnit_iff_isIso` for units of `End(X)`. A family `p_i : X → Y_i` separates
  endomorphisms of `X` if `u ↦ (p_i∘u)_i` is injective on `End(X)`; a jointly monomorphic family
  (Mathlib `CategoryTheory.JointlyMono₂` for two members) is a special case. Operators on `X` that are
  intertwined, along such a family, with operators on the `Y_i` satisfying the ring map laws satisfy
  them too, by biadditivity of composition; dually for a jointly epimorphic family.
- **Polynomial bounds.** Polynomial allowances, polynomial bounds and moderate size are those of
  GrowthBoundsAndRankEstimatesForDepthMatrices §1.1: an allowance is a nonnegative nondecreasing
  `P : ℝ → ℝ` with `P(x) ≤ (2 + x)^n` for all `x ≥ 0` and some natural `n`; a real family `f` on an
  index set is polynomially bounded in `v` if `|f_k| ≤ P(|v_k|)` for one allowance and all `k`, and
  of moderate size in `v` if `ℓ(f)` is polynomially bounded in `v`, where `ℓ(x) = log(1 + |x|)`;
  with its rules of domination, reindexing, change of parameter, arithmetic and composition with
  allowances. The scale is `σ(T) = max(1, T)` and moderate size at a scale is that of
  GrowthBoundsAndRankEstimatesForDepthMatrices §1.2. These rules hold for index sets in every
  universe, the bounds being pointwise with one majorant throughout.
- **Names.** The norm `μ` of 1.2 (c) is called the induced norm. The formal library calls it a
  gauge; the gauges of OperatorCostsGaugesAndLogVolumePartII are other objects, and this roadmap
  does not use the word for `μ`. The modular rank of 3.10 is a number attached to one morphism; it
  is not a modular rank function on a lattice in the sense of Tau Ceti's Harder–Narasimhan files
  (`TauCeti/Order/HarderNarasimhan/Basic.lean`).
- **Statuses.** *T1*: the route written in the section is complete from the axioms of 1.1, earlier
  sections, the Mathlib and Tau Ceti declarations and the roadmap sections named, and the rules for
  polynomial bounds above. Every route of this roadmap is T1. *Definitions*: a section or clause that
  only defines. *General statement*: a statement made for an arbitrary metric modular (1.2 (a), (b),
  1.3 (a), (c)) or another general fact stated where it is first used, then applied. Each definition
  and numbered statement of §§1.1–3.11 is the one the formal library states in the files the
  provenance section below names for that section, where each statement is proved, apart from the
  deductions, which each section lists, and the general facts stated for an instance, which are
  standard and carry no source.
- **Locators.** V, W and B abbreviate folders of the formal library OAI26lib, listed in the provenance
  section below; a locator into the formal library names a file and a declaration of it.
- **Numbering.** Sections are numbered consecutively across the layers, with minor ids `1` to `11`:
  Layer 1 holds §§1.1–1.4, Layer 2 §§2.5–2.8 and Layer 3 §§3.9–3.11. Clause letters name the clauses
  of a section. The headline statements carry the labels (1)–(14).
- **Citation form.** GrowthBoundsAndRankEstimatesForDepthMatrices is cited by the section ids
  `1.1` (its growth classes: allowances, polynomial bounds, moderate size and their rules, with the
  notation `ℓ`) and `1.2` (its scaled bounds: `σ` and moderate size at a scale).

**Checks.**

- *Direction of the log radius.* In the classical model over `ℝ` (1.1, Checks), the morphism
  `2·id_ℝ` has `c(t) = log⌈2e^(−t)⌉`: `c(0) = log 2` and `c(log 2) = 0`, so the modular decreases as
  the radius grows. Reading `t` as a log precision would make it increase.
- *The scale.* `σ(0) = σ(1/2) = 1` and `σ(3) = 3`: all scales `T ≤ 1` give the same weights, and only
  scales above `1` enlarge the allowance.

## Layer 1: Metric modulars and the topology of the groups of morphisms

`C` is a preadditive category; from 1.2 on it is a metric-modular category.

### 1.1 Metric modulars compatible with composition

(a) A *metric modular on `C` compatible with composition* assigns to every morphism `f` of `C` and
every real `t` a value `c_f(t) ∈ [0, ∞]`, the modular of `f` at the log radius `t`, such that for all
objects `X, Y, Z`, all `f, g : X → Y`, all `k : Y → Z` and all real `s, t, u`:

- (O1) `c_0(t) = 0` for the zero morphism `0 : X → Y`;
- (O2) `c_(−f)(t) = c_f(t)`;
- (O3) if `e^s + e^t ≤ e^u`, then `c_(f+g)(u) ≤ c_f(s) + c_g(t)`;
- (O4) `c_(k∘f)(s + t) ≤ c_f(s) + c_k(t)`;
- (O5) `c_(id_X)(t) = 0` whenever `t ≥ 0`;
- (O6) if `s ≤ t`, then `c_f(t) ≤ c_f(s)`;
- (O7) if `c_f(t) = 0` for every real `t`, then `f = 0`;
- (O8) `c_f(t) → 0` as `t → +∞`;
- (O9) for every sequence `f_0, f_1, …` in `Hom(X, Y)` with `c_(f_(n+1) − f_n)(−n) ≤ e^(−n)` for all
  `n ≥ 0` there is `g ∈ Hom(X, Y)` such that, for every real `t`, `c_(f_n − g)(t) → 0` as `n → ∞`.

A *metric-modular category* is a preadditive category with such a chosen `c`: `c` is data and
(O1)–(O9) are its axioms (formal library, V/Cost.lean, the class CostCat, its fields in the order
(O1)–(O9)).

A *metric modular* on a set `M` is a family of maps `ω_r : M × M → [0, ∞]`, `r > 0`, that is
symmetric, has `ω_r(x, x) = 0` for all `r`, has `x = y` whenever `ω_r(x, y) = 0` for all `r`, and
satisfies `ω_(r+s)(x, y) ≤ ω_r(x, z) + ω_s(z, y)`. Its *modular space* at `x₀` is the set of `x` with
`ω_r(x, x₀) → 0` as `r → ∞`. The terminology follows Chistyakov's modular metric spaces (Chi10).
On an additive group, `ω` is translation invariant if `ω_r(x + z, y + z) = ω_r(x, y)`.

For `f, g : X → Y` and `r > 0` put `ω_r(f, g) = c_(f−g)(log r)`. As a deduction, by (O1), (O2), (O7)
and (O3) with `e^u = r + s`, `ω` is a translation-invariant metric modular on `Hom(X, Y)`, and by (O8)
its modular space at `0` is all of `Hom(X, Y)`. The axioms (O4), (O5) and (O9) are not part of the
notion of a metric modular: they give compatibility with composition and identities, and a
completeness condition.

(b) Let `C` be a `𝕜`-linear metric-modular category. The modular is *`𝕜`-linear* if

- (L) `‖a‖·e^s ≤ e^t` implies `c_(a·f)(t) ≤ c_f(s)`, for all `a ∈ 𝕜`, all morphisms `f` and all real
  `s, t`

(V/Cost.lean, the class CostLinear). As a deduction, (L) for `a = e^(−t)` and for `a = e^t` gives
`c_f(t) = ρ(e^(−t)·f)` with `ρ(f) = c_f(0)`, so the modular on `Hom(X, Y)` is generated by the
dilations of `ρ`. Moreover `ρ` is a `[0, ∞]`-valued semimodular on the `𝕜`-vector space `Hom(X, Y)`:
`ρ(0) = 0`; `ρ(a·f) = ρ(f)` for `‖a‖ = 1`; `ρ(α·f + β·g) ≤ ρ(f) + ρ(g)` for `α, β ≥ 0` with
`α + β = 1`; `f = 0` if `ρ(ε·f) = 0` for all `ε > 0`; and `ρ(ε·f) → 0` as `ε ↓ 0` for every `f`.

(c) Deductions. (O3) at `s = t` and `u = t + log 2` reads `c_(f+g)(t + log 2) ≤ c_f(t) + c_g(t)`.
For every `f` there is `u ≥ 0` with `c_f(u) ≤ 1` (V/CostRank.lean, the lemma initial). (O5) prescribes
no value for `t < 0`.

*Route.* (a) Symmetry is (O2) applied to `f − g = −(g − f)`, `ω_r(f, f) = 0` is (O1), separation is
(O7), and the triangle inequality is (O3) for `(f − h) + (h − g)` with `e^(log r) + e^(log s) =
e^(log(r+s))`; `ω_r(f, 0) = c_f(log r) → 0` by (O8). (b) (L) at `(a, s, t) = (e^(−t), t, 0)` gives
`ρ(e^(−t)·f) ≤ c_f(t)`, and at `(e^t, 0, t)` applied to `e^(−t)·f` the reverse inequality. `ρ(a·f) =
ρ(f)` for `‖a‖ = 1` is (L) at `s = t = 0` for `a` and `a⁻¹`. For the convexity bound, if `α` or `β` is
`0` the other is `1` and the bound is clear; otherwise (L) gives `c_(α·f)(log α) ≤ ρ(f)` and
`c_(β·g)(log β) ≤ ρ(g)`, and (O3) applies since `e^(log α) + e^(log β) = e^0`. Separation is (O7) and
decay is (O8), since `ρ(ε·f) = c_f(−log ε)`. (c) `e^t + e^t = e^(t + log 2)`; by (O8) `c_f(t) ≤ 1` for all
large `t`.

API, beside the axioms:

- For a `𝕜`-linear modular, `c_f(t) = c_(e^(−t)·f)(0)` for every morphism `f` and real `t`, and the
  five properties of `ρ` listed in (b) hold.
- For every morphism `f` there is `u ≥ 0` with `c_f(u) ≤ 1`, and (O3) at equal radii gives the
  doubling bound of (c).
- The family `ω_r(f, g) = c_(f−g)(log r)` is a translation-invariant metric modular on `Hom(X, Y)`
  whose modular space at `0` is all of `Hom(X, Y)`.

Status. Definitions; T1. The deductions are the metric modular `ω` on `Hom(X, Y)` and its modular
space, the properties of `ρ` and the first and third sentences of (c).

*Needs:* Mathlib `CategoryTheory.Preadditive`, `CategoryTheory.Linear`, `RCLike`; Mathlib
`Metric.externalCoveringNumber` and Tau Ceti `ContinuousLinearMap.entropyNumber`,
`ContinuousLinearMap.entropyNumber_eq_iInf_externalCoveringNumber`,
`ContinuousLinearMap.entropyNumber_add_index_le`, `ContinuousLinearMap.entropyNumber_comp_add_le_mul`,
`ContinuousLinearMap.entropyNumber_zero` (for the Checks only); SNumbers §§SN-D01, SN-D02, SN-D03 and
SN-D04 (for the Checks only).

**Checks.**

- *The zero category.* The category with one object and only its zero morphism, with `c = 0`, is a
  metric-modular category; in (O9) take `g = 0`.
- *The classical model: the covering-number modular.* Let `𝕜` be `ℝ` or `ℂ` and take Banach spaces over `𝕜` with bounded linear
  maps. For `T : X → Y` and real `t` let `N_T(t)` be Mathlib's `Metric.externalCoveringNumber` of
  `T(B_X)` at radius `e^t`, where `B_X` is the closed unit ball: the least number of closed balls of
  radius `e^t`, with any centres, that cover `T(B_X)`, a positive natural number or `∞`. Then
  `c_T(t) = log N_T(t)` satisfies (O1)–(O9) and (L). For subsets `E, U` of an abelian group let
  `N(E, U) ∈ {0, 1, …, ∞}` be the least number of translates of `U` that cover `E`, with `0·∞ = 0`.
  Two general facts hold: (i) `N(A + B, W) ≤ N(A, U)·N(B, V)` whenever `U + V ⊆ W`; (ii)
  `N(φ(A), V) ≤ N(A, U)·N(φ(U), V)` for a group homomorphism `φ` and nonempty `U`. For (i) sum the
  centres of covers of `A` and of `B`; for (ii) apply `φ` to a cover of `A` and cover each translate
  of `φ(U)`. With `U, V, W` closed balls about `0`, (i) for `A = f(B_X)`, `B = g(B_X)` gives (O3), and
  (ii) for `A = f(B_X)`, `U = e^s·B_Y`, `V = e^(s+t)·B_Z` gives (O4) after scaling by `e^(−s)`. These
  are the arguments behind the additivity and multiplicativity of entropy numbers
  (`ContinuousLinearMap.entropyNumber_add_index_le`, `ContinuousLinearMap.entropyNumber_comp_add_le_mul`;
  SNumbers §§SN-D03 and SN-D04), where `e_n(T)` is the infimum of the `e^t` with `N_T(t) ≤ 2^n`
  (`ContinuousLinearMap.entropyNumber_eq_iInf_externalCoveringNumber`; SNumbers §SN-D01). As
  `T(B_X) = −T(B_X)`, one ball of radius `e^t` covers `T(B_X)` exactly when `‖T‖ ≤ e^t`
  (`ContinuousLinearMap.entropyNumber_zero`, SNumbers §SN-D02). So `c_T(t) = 0` exactly when
  `‖T‖ ≤ e^t`, which gives (O1), (O5), (O7) and (O8); (O2), (O6) and (L) are read off the definition. A
  nonzero value is at least `log 2`, so in (O9) `‖f_(n+1) − f_n‖ ≤ e^(−n)` for `n ≥ 1` (as
  `e^(−1) < log 2`), and `g` is the limit in operator norm.
- *Values on the line.* In the classical model over `ℝ`, a closed interval of radius `ε` covers
  length `2ε`, so `N(a·B_ℝ, ε·B_ℝ) = ⌈|a|/ε⌉` for `a ≠ 0` and `c_(a·id_ℝ)(t) = log⌈|a|·e^(−t)⌉`. In
  particular `c_(id_ℝ)(−log 2) = log 2 > 0`: (O5) cannot be asked at negative log radii.
- *The ultrametric variant fails.* The plausible variant of (O3) asking
  `c_(f+g)(max(s, t)) ≤ c_f(s) + c_g(t)` fails in the classical model: for `f = g = id_ℝ` and
  `s = t = 0`, `c_(2·id_ℝ)(0) = log 2` while `c_(id_ℝ)(0) + c_(id_ℝ)(0) = 0`.
- *The norm modular.* On Banach spaces over `𝕜` with bounded linear maps, `c_T(t) = 0` if
  `‖T‖ ≤ e^t` and `c_T(t) = ∞` otherwise also satisfies (O1)–(O9) and (L): (O3) is
  `‖f + g‖ ≤ e^s + e^t ≤ e^u`, (O4) is `‖k∘f‖ ≤ ‖k‖·‖f‖ ≤ e^(s+t)`, and in (O9) the hypothesis says
  `‖f_(n+1) − f_n‖ ≤ e^(−n)`.
- *A non-example.* On a preadditive category with a nonzero morphism `f`, the constant `c = 0`
  satisfies every axiom except (O7), which fails at `f`.

### 1.2 The metric induced by a metric modular

(a) *Crossing value* (general statement). Let `h : (0, ∞) → [0, ∞]` be nonincreasing. Its crossing
value `inf{r > 0 : h(r) ≤ r}` equals the infimum over `r > 0` of `max(r, h(r))`, and
`min(r, h(r)) ≤ it ≤ max(r, h(r))` for every `r > 0`. For a metric modular `ω` on a set `M`, the
*metric induced by `ω`* is `d_ω(x, y) = inf{r > 0 : ω_r(x, y) ≤ r}`, the crossing value of
`r ↦ ω_r(x, y)`; this function is nonincreasing, since `ω_(r+s)(x, y) ≤ ω_r(x, x) + ω_s(x, y)`.

(b) *Metrization* (general statement). `d_ω` is an extended metric on `M`, and a metric, with finite
values, on the modular space of `ω` at any point `x₀`. If `M` is an additive group and `ω` is
translation invariant, then `d_ω` is translation invariant, the modular space at `0` is a subgroup,
and `x ↦ d_ω(x, 0)` is an additive group norm on it: the additive form of Tau Ceti's
`GroupNorm.ofLeftInvariantMetric`, built from Mathlib's `NormedAddGroup.ofAddDist'` and
`normAddGroupNorm`.

(c) *(1) The induced norm.* With `ω` as in 1.1 (a) and `r = e^t`, put
`μ(f) = d_ω(f, 0) = inf over real t of max(e^t, c_f(t))` for `f : X → Y`. By (a),
`min(e^t, c_f(t)) ≤ μ(f) ≤ max(e^t, c_f(t))` for every real `t` (V/Topology.lean, gauge_le and
gauge_ge). So `μ(f) < e^t` implies `c_f(t) ≤ μ(f)`, and `c_f(t) < ε` with `e^t < ε` implies
`μ(f) < ε`. By (b) and 1.1 (a), `μ` is finite, `μ(0) = 0`, `μ(f) = 0` only for `f = 0`,
`μ(−f) = μ(f)` and `μ(f + g) ≤ μ(f) + μ(g)` (V/Topology.lean, gauge_zero, gauge_separated, gauge_neg,
gauge_add): `μ` is an additive group norm on `Hom(X, Y)` in the sense of Mathlib's `AddGroupNorm`.
Hence `d(f, g) = μ(f − g)` is a metric on `Hom(X, Y)`, invariant under translation, and `Hom(X, Y)` is
a uniform additive group for it (V/Topology.lean, the extended metric and the uniform additive group
on `Hom(X, Y)`).

*Route.* (a) If `h(r) ≤ r`, then `max(r, h(r)) = r`. Conversely, for `m = max(r, h(r)) < ∞` we have
`h(m) ≤ h(r) ≤ m`, so `m` lies in the set whose infimum is the crossing value. For the bounds, for any
`s`: if `r ≤ s` then `r ≤ max(s, h(s))`, and if `s ≤ r` then `h(r) ≤ h(s)`. (b) Symmetry is that of
`ω`. If `ω_r(x, z) ≤ r` and `ω_s(z, y) ≤ s`, then `ω_(r+s)(x, y) ≤ r + s`, which gives the triangle
inequality. If `d_ω(x, y) = 0`, then for each `R` there are `r < R`, arbitrarily small, with
`ω_R(x, y) ≤ ω_r(x, y) ≤ r`; so `ω_R(x, y) = 0` for all `R`, and `x = y`. On the modular space at `x₀`,
`ω_(2r)(x, y) ≤ ω_r(x, x₀) + ω_r(x₀, y) ≤ 2r` for large `r`, so `d_ω` is finite there. Translation
invariance passes from `ω` to `d_ω`. For the subgroup, translating by `−x` gives
`ω_r(x + y, x) = ω_r(y, 0)`, so `ω_(2r)(x + y, 0) ≤ ω_r(y, 0) + ω_r(x, 0)`; translating by `x` and using
symmetry gives `ω_r(−x, 0) = ω_r(x, 0)`. So the modular space at `0` is closed under sums and
negatives, and Mathlib's `NormedAddGroup.ofAddDist'` with `normAddGroupNorm` turns the
translation-invariant metric into the norm `x ↦ d_ω(x, 0)`; Tau Ceti's
`GroupNorm.ofLeftInvariantMetric` is the same construction for multiplicative groups, and applies
through `Multiplicative`. (c) Apply (a) and (b), then Mathlib's `AddGroupNorm.toNormedAddCommGroup`
with `μ`. Directly from the norm properties: `d(f, f) = μ(0) = 0`; `d(f, g) = d(g, f)` by
`μ(−h) = μ(h)`; `d(f, h) ≤ d(f, g) + d(g, h)` by subadditivity applied to `(f − g) + (g − h)`;
`d(f, g) = 0` gives `f = g`; and `d(f + h, g + h) = d(f, g)`. Subtraction is uniformly continuous
because `(a − b) − (c − d) = (a − c) + (−(b − d))`, so `d(a − b, c − d) ≤ d(a, c) + d(b, d)`.

API:

- *(a)* For nonincreasing `h`, the crossing value equals `inf_r max(r, h(r))` and lies between
  `min(r, h(r))` and `max(r, h(r))` for every `r > 0`.
- *(b)* The induced `d_ω` is an extended metric, finite on each modular space; for a
  translation-invariant `ω` on an additive group it is translation invariant, and the modular space
  at `0` is a subgroup carrying the additive group norm `x ↦ d_ω(x, 0)`.
- *(c)* The bounds `min(e^t, c_f(t)) ≤ μ(f) ≤ max(e^t, c_f(t))`; `μ(f) < e^t` implies `c_f(t) ≤ μ(f)`;
  `c_f(t) < ε` and `e^t < ε` imply `μ(f) < ε`; `μ` is an additive group norm; `d(f, g) = μ(f − g)` is a
  translation-invariant metric making `Hom(X, Y)` a uniform additive group.

Status. General statement ((a), (b)); T1. The formal library declares `d` as an extended metric,
proves that `Hom(X, Y)` is a uniform additive group for it, and proves for `μ` the two bounds,
`μ(0) = 0`, separation, invariance under `f ↦ −f` and subadditivity. The finiteness of `μ` and of `d`,
the statement that `μ` is an `AddGroupNorm`, the translation invariance of `d`, the two consequences
of the bounds, (a) and (b) are deductions.

*Needs:* 1.1; Mathlib `AddGroupNorm`, `AddGroupNorm.toNormedAddCommGroup`, `NormedAddGroup.ofAddDist'`,
`normAddGroupNorm`, `SeminormedAddCommGroup.to_isUniformAddGroup`; Tau Ceti
`GroupNorm.ofLeftInvariantMetric`.

**Checks.**

- *A crossing value.* For `h(r) = 1/r` the crossing value is `inf{r : 1/r ≤ r} = 1`, and
  `inf_r max(r, 1/r) = 1`, attained at `r = 1`; at `r = 2` the bounds read `1/2 ≤ 1 ≤ 2`.
- *Monotonicity is needed.* For the nondecreasing `h(r) = r + 1` no `r` has `h(r) ≤ r`, so the
  crossing value is `∞`, while `inf_r max(r, r + 1) = 1`.
- *The induced metric is not the metric one starts from.* On a metric space `(M, d)`,
  `ω_r(x, y) = d(x, y)/r` is a metric modular whose modular space at any point is `M`, and its induced
  metric is `inf{r : d(x, y)/r ≤ r} = √d(x, y)`. The indicator modular, `ω_r(x, y) = 0` if
  `d(x, y) ≤ r` and `∞` otherwise, induces `d` itself.
- *A small modular space.* On an additive group, `ω_r(x, y) = ∞` for `x ≠ y` and `0` for `x = y` is a
  translation-invariant metric modular; its modular space at `0` is `{0}` and `d_ω(x, y) = ∞` for
  `x ≠ y`.
- *The norm modular.* For the norm modular of 1.1 (Checks), `μ(T) = inf over t with e^t ≥ ‖T‖ of
  e^t = ‖T‖`: the induced norm is the operator norm.
- *The classical model.* For the covering-number modular, `min(‖T‖, log 2) ≤ μ(T) ≤ ‖T‖`: at
  `e^t = ‖T‖` the modular is `0`, and for `e^t < ‖T‖` it is at least `log 2`. So `μ(T) = ‖T‖` when
  `‖T‖ ≤ log 2`, while for `T = 2·id_ℝ` the value `μ(T) ≤ max(1, c_(2·id_ℝ)(0)) = 1` is below
  `‖T‖ = 2`: the induced metric and the operator-norm metric differ.

### 1.3 Convergence, completeness and bounds in the limit

Let `l` be a filter on a set `I`, `F : I → Hom(X, Y)` and `f ∈ Hom(X, Y)`.

(a) *(2) Convergence criterion.* For a metric modular `ω`, `x_i → x` in `d_ω` along a filter if and
only if `ω_r(x_i, x) → 0` for every `r > 0` (general statement). In the instance of 1.2 (c), `F_i → f`
along `l` if and only if `c_(F_i − f)(t) → 0` along `l` for every real `t`; in particular `F_i → 0` if
and only if `c_(F_i)(t) → 0` for every real `t` (V/Topology.lean, tendsto_iff_ocost and
tendsto_zero_iff_ocost).

(b) *(3) Completeness.* `Hom(X, Y)` is complete (V/Topology.lean, the complete-space instance).

(c) *Two-radius inequalities.* For a metric modular `ω`, let `x_i → x` and `y_i → y` along `l` and
`0 < r < R`. Then `limsup ω_R(x_i, y_i) ≤ ω_r(x, y)`, and if `l` is nontrivial,
`ω_R(x, y) ≤ liminf ω_r(x_i, y_i)` (general statement). In the instance `x_i = F_i`, `x = f`,
`y_i = y = 0`, `r = e^s`, `R = e^t`: if `F_i → f`, `s < t` and `c_f(s) < a` for an `a ∈ [0, ∞]`, then
`c_(F_i)(t) < a` eventually (V/Topology.lean, eventually_ocost_lt).

(d) If `F_i → f` and `a ∈ [0, ∞]` has `a > 0`, there is a real `s` with `c_(F_i)(s) < a` eventually
(V/Topology.lean, exists_eventually_ocost_lt).

(e) *(4) Bounds in the limit.* Let `l` be nontrivial. If `F_i → f`, `s < t` and `c_(F_i)(s) ≤ a`
eventually for an `a ∈ [0, ∞]`, then `c_f(t) ≤ a` (V/Topology.lean, ocost_le_of_tendsto).

*Route.* (a) Apply 1.2 (a) to `h(r) = ω_r(x_i, x)`. If `d_ω(x_i, x) < min(r, ε)`, then
`ω_r(x_i, x) < ε`. Conversely, for `r < ε`, `ω_r(x_i, x) < ε` gives `d_ω(x_i, x) < ε`. (b) By Mathlib's
`EMetric.complete_of_convergent_controlled_sequences` it suffices that every sequence `(u_n)` with
`d(u_n, u_m) < e^(−N)` for all `n, m ≥ N` converges. For such a sequence
`c_(u_(n+1) − u_n)(−n) < e^(−n)` by 1.2 (c); (O9) gives `g` with `c_(u_n − g)(t) → 0` for all `t`, and
`u_n → g` by (a). (c), (e) Put `δ = (R − r)/2`. The triangle inequality gives
`ω_R(x_i, y_i) ≤ ω_δ(x_i, x) + ω_r(x, y) + ω_δ(y, y_i)` and
`ω_R(x, y) ≤ ω_δ(x, x_i) + ω_r(x_i, y_i) + ω_δ(y_i, y)`, and the outer terms tend to `0` by (a). In the
instance, the first inequality gives `limsup c_(F_i)(t) ≤ c_f(s) < a`, hence `c_(F_i)(t) < a`
eventually. For (e), the second gives `c_f(t) ≤ liminf c_(F_i)(s)`, and `liminf c_(F_i)(s) ≤ a`
because `c_(F_i)(s) ≤ a` eventually and `l` is nontrivial. (d) (O8) gives `s₀` with `c_f(s₀) < a`;
apply (c) to `s₀ < s₀ + 1`.

API:

- *(a)* The criterion for an arbitrary metric modular and its instance for `c`, including the case
  `f = 0`.
- *(c)* Both two-radius inequalities for an arbitrary metric modular, and the strict-bound instance
  for `c`.
- *(d)* A uniform bound at some radius on a neighbourhood of a limit.
- *(e)* Non-strict bounds pass to the limit at every larger log radius.

Status. General statement (the statements for an arbitrary metric modular `ω` in (a) and (c)); T1.
The formal library proves the instances for `c`; the statements for an arbitrary metric modular are
deductions.

*Needs:* 1.1, 1.2; Mathlib `EMetric.complete_of_convergent_controlled_sequences`.

**Checks.**

- *The classical model.* For the covering-number modular, convergence of the modular at every radius
  is convergence in operator norm: a nonzero value is at least `log 2`, so `c_(F_i − f)(t) → 0` means
  `‖F_i − f‖ ≤ e^t` eventually.
- *The radii must differ.* For the indicator modular on `ℝ` (1.2, Checks), `x_i = 1 + 1/i → 1`,
  `y_i = y = 0` and `r = 1`: `ω_1(x_i, 0) = ∞` for every `i` while `ω_1(1, 0) = 0`, so the first
  inequality of (c) fails at `R = r`; for every `R > 1`, `ω_R(x_i, 0) = 0` once `1 + 1/i ≤ R`.
- *The filter must be nontrivial.* Along the trivial filter `⊥` every `F_i → f` holds for every `f`,
  and every eventual bound holds, so without nontriviality (e) would give `c_f(t) ≤ 0` for every `f`
  and `t`, and by (O7) every morphism would be `0`.

### 1.4 Continuity of composition and of scalars

(a) *(5) Joint continuity.* Let `F_i → f` in `Hom(X, Y)` and `G_i → g` in `Hom(Y, Z)` along one filter
`l`. Then `G_i∘F_i → g∘f` in `Hom(X, Z)`. Hence composition `Hom(X, Y) × Hom(Y, Z) → Hom(X, Z)` is
continuous, and `j ↦ g(j)∘f(j)` is continuous for continuous maps `f, g` from one topological space
into the two groups (V/Topology.lean, tendsto_cost_comp and continuous_cost_comp).

(b) Consequently every `Hom(X, Y)` is a topological additive group and a Hausdorff space, composition
with a fixed morphism on the left or on the right is continuous, and `End(X)` is a complete
topological ring (Mathlib `IsTopologicalRing`). In any preadditive category with Hausdorff topological
additive `Hom` groups and separately continuous composition, composition with a fixed morphism on
either side carries sums to sums, for any summation filter: this is Mathlib's `HasSum.map` applied to
`CategoryTheory.Preadditive.leftComp` and `CategoryTheory.Preadditive.rightComp`. If the category is
linear over a semiring, multiplication by a fixed scalar is continuous on each `Hom` group, being
composition with the scaled identity (Mathlib `CategoryTheory.Linear.smul_comp`), so `HasSum.map`
applies to it as well (formal library, BirchSwinnertonDyer/TopCat.lean, the class IsTopCat and its
series lemmas).

(c) Let the modular be `𝕜`-linear. Then `a ↦ a·id_X` is continuous from `𝕜` to `End(X)`, and scalar
multiplication `𝕜 × Hom(X, Y) → Hom(X, Y)` is continuous (V/Topology.lean, continuous_cost_smul_id
and the continuous scalar action). Deduction: by 1.2 (a), `μ(f) = inf{r > 0 : ρ(f/r) ≤ r}` with `ρ` as
in 1.1 (b), the F-norm of the semimodular `ρ`.

*Route.* (a) `G_i∘F_i − g∘f = (G_i − g)∘F_i + g∘(F_i − f)`. Fix a real `t` and `ε > 0`. By 1.3 (d)
there is `s` with `c_(F_i)(s) < ε/2` eventually, and `c_(G_i − g)(t − s) < ε/2` eventually by 1.3 (a);
(O4) gives `c_((G_i − g)∘F_i)(t) < ε` eventually. By (O8) there is `s′` with `c_g(s′) < ε/2`, and
`c_(F_i − f)(t − s′) < ε/2` eventually; (O4) gives `c_(g∘(F_i − f))(t) < ε` eventually. By 1.3 (a) both
terms tend to `0`, and addition is continuous (1.2 (c)). For the continuity statements apply this
along neighbourhood filters. (b) 1.2 (c); a metric space is Hausdorff; (a) with one of the two
families constant; 1.3 (b); the product of `End(X)` is composition. (c) For `a, b ∈ 𝕜` with
`‖b − a‖ ≤ e^t`, (L) at `s = 0` and (O5) give `c_((b − a)·id_X)(t) ≤ c_(id_X)(0) = 0`, and 1.3 (a)
applies. Then `a·f = f∘(a·id_X)`, and (a) applies. For the deduction, `c_f(log r) = ρ(f/r)` by
1.1 (b).

API:

- *(a)* Joint sequential and filter continuity of composition; continuity of `j ↦ g(j)∘f(j)`.
- *(b)* `Hom(X, Y)` is a Hausdorff topological additive group; one-sided composition is continuous
  and commutes with sums; `End(X)` is a complete topological ring; in a linear category scalar
  multiplication by a fixed scalar commutes with sums.
- *(c)* For a `𝕜`-linear modular, `a ↦ a·id_X` and `(a, f) ↦ a·f` are continuous, and
  `μ(f) = inf{r > 0 : ρ(f/r) ≤ r}`.

Status. T1. The formula for `μ` in (c) through `ρ` is a deduction.

*Needs:* 1.1, 1.2, 1.3; Mathlib `HasSum.map`, `CategoryTheory.Preadditive.leftComp`,
`CategoryTheory.Preadditive.rightComp`, `CategoryTheory.Linear.smul_comp`, `IsTopologicalRing`.

**Checks.**

- *The norm modular.* For the norm modular of 1.1 (Checks) the metric is the operator-norm metric
  (1.2, Checks), and (a) and (c) are the continuity of composition and of scalar multiplication for
  the operator norm.
- *The F-norm formula.* For the covering-number modular, `ρ(T/r) = log N(T(B_X)/r, B_Y) =
  log N(T(B_X), r·B_Y) = c_T(log r)`, as the deduction in (c) requires.

### Examples

- The zero category, the covering-number modular and the norm modular on Banach spaces over `ℝ` or
  `ℂ` (1.1, Checks).
- On `Hom(ℝ, ℝ)` with the covering-number modular, `c_(a·id_ℝ)(t) = log⌈|a|·e^(−t)⌉` and
  `μ(a·id_ℝ) = |a|` for `|a| ≤ log 2` (1.1 and 1.2, Checks).

### Dependencies

Layer 1 rests on Mathlib and Tau Ceti. Section 1.1 needs Mathlib's preadditive and linear categories;
its Checks use Mathlib's covering numbers, Tau Ceti's entropy numbers and SNumbers §§SN-D01, SN-D02,
SN-D03 and SN-D04. Section 1.2 needs 1.1 and Mathlib's additive group norms, with Tau Ceti's group
norm of an invariant metric. Section 1.3 needs 1.1 and 1.2 and Mathlib's completeness criterion for
extended metric spaces. Section 1.4 needs 1.1, 1.2 and 1.3 and Mathlib's sums and one-sided
compositions.

## Layer 2: Scaled weights and tame morphisms

Throughout, `ι` is an index set and, for each `i ∈ ι`, `C_i` is a metric-modular category (the
categories may differ with `i`), `X_i, Y_i` are objects of `C_i` and `F_i : X_i → Y_i` is a morphism;
`u, T, w : ι → ℝ` are the parameter, the scale and the weight.

### 2.5 Scaled weights

The family `F` *has weight at most `w` at parameter `u` and scale `T`* if there is one polynomial
allowance `P` such that, for all `i ∈ ι` and all real `h ≥ 1`,

- (W) `c_(F_i)(w_i + σ(T_i)·P(|u_i| + h)) ≤ e^(−σ(T_i)·h)`.

`F` *has weight at most `w` at parameter `u`* if this holds at scale `0`, that is, if one allowance `P`
gives `c_(F_i)(w_i + P(|u_i| + h)) ≤ e^(−h)` for all `i` and all `h ≥ 1` (V/WeightDefs.lean,
ScaledWeight, Weight and weight_iff). As deductions from the formula: the scale enters only through
`σ(T_i)`, so all scales `T ≤ 1` give the notion at scale `0`; the parameter enters only through
`|u_i|`; the weight is not multiplied by the scale. Below, "`F` has weight `≤ w` at `(u, T)`"
abbreviates the first notion.

API:

- The scale-free form at `T = 0`, and its agreement with every scale `T ≤ 1`.
- By (O6), (W) for an allowance `P` follows from (W) for a smaller allowance or a smaller weight.

Status. Definitions.

*Needs:* 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1 and 1.2.

**Checks.**

- *Empty index set.* For `ι` empty every family has every weight.
- *The classical model.* For the covering-number modular the right side of (W) is at most
  `e^(−1) < log 2`, so (W) says that the value on its left is `0`. Hence `F` has weight `≤ w` at
  `(u, T)` if and only if `‖F_i‖ ≤ exp(w_i + σ(T_i)·Q(|u_i|))` for one allowance `Q` and all `i` (take
  `Q(x) = P(x + 1)`; conversely `P = Q`). Equivalently, `i ↦ ‖F_i‖·e^(−w_i)` is of moderate size in `u`
  at scale `T` in the sense of GrowthBoundsAndRankEstimatesForDepthMatrices §1.2.
- *One allowance for the family.* On `Hom(ℝ, ℝ)` with the covering-number modular, let
  `F_i = exp(e^i)·id_ℝ` for `i ∈ ℕ`. Each one-member family `(F_i)` has weight `≤ 0` at parameter `0`,
  with the constant allowance `e^i`, since `c_(F_i)(e^i) = 0`. The whole family does not: by the
  previous Check it would need `exp(e^i) ≤ exp(Q(0))` for all `i`. At the parameter `u_i = e^i` it
  has weight `≤ 0`, with `Q(x) = max(0, x)`.
- *The scale matters.* For `F_i = e^i·id_ℝ`, `T_i = i` and `u = 0`, the family has weight `≤ 0` at
  `(u, T)` with `Q = 1`, since `e^i ≤ exp(σ(i)·1)`; at scale `0` it would need `e^i ≤ exp(Q(0))` for all
  `i`, which fails.

### 2.6 Tests for a scaled weight

(a) *Testing.* Let `F` have weight `≤ w` at `(u, T)`. Let `κ` be a set, `r : κ → ι` and `v : κ → ℝ` such
that `u∘r` is polynomially bounded in `v`, and let `h : κ → ℝ` be polynomially bounded in `v`. Then
there is `p : κ → ℝ`, nonnegative and polynomially bounded in `v`, with

- (T) `c_(F_(r(k)))(w_(r(k)) + σ(T_(r(k)))·p_k) ≤ e^(−σ(T_(r(k)))·h_k)` for all `k ∈ κ`

(V/WeightBasic.lean, ScaledWeight.test).

(b) *(6) The converse test.* `F` has weight `≤ w` at `(u, T)` as soon as, for every set `κ` in the
universe of `ι`, every `r : κ → ι` and `v : κ → ℝ` with `u∘r` polynomially bounded in `v`, and every
`h : κ → ℝ` polynomially bounded in `v` with `h ≥ 1`, some `p : κ → ℝ` polynomially bounded in `v`
satisfies (T) (V/WeightBasic.lean, ScaledWeight.of_test). As a deduction from the proof, the single
choice `κ = ι × [1, ∞)`, `r` the first projection, `v(i, x) = |u_i| + |x|` and `h(i, x) = x` suffices.

(c) *Reindexing.* For `r : κ → ι`, if `F` has weight `≤ w` at `(u, T)`, then `(F_(r(k)))_k` has weight
`≤ w∘r` at `(u∘r, T∘r)`; the converse holds when `r` is surjective (V/WeightBasic.lean,
ScaledWeight.reindex and ScaledWeight.of_surjective).

(d) *Cases.* Let `A` be a subset of `ι`. If the restrictions of `F` to `A` and to its complement have
weight `≤ w` at `(u, T)` (all restricted), so has `F`. Hence if `F` and `G` have weight `≤ w` at
`(u, T)`, so has the family equal to `F` on `A` and to `G` off `A` (V/WeightBasic.lean,
ScaledWeight.cases and ScaledWeight.ite).

(e) *(7) Sequences.* If for every sequence `r : ℕ → ι` the family `(F_(r(n)))_n` has weight `≤ w∘r` at
`(u∘r, T∘r)`, then `F` has weight `≤ w` at `(u, T)` (V/WeightBasic.lean, ScaledWeight.of_seq). This is
an instance of *sequential detection by a countable family of sets* (general statement): if `B_n`,
`n ∈ ℕ`, are subsets of a set `I` and the range of every sequence `ℕ → I` lies in some `B_n`, then
`I ⊆ B_m` for some `m`. Here `I = ι` and `B_n` is the set of `i` at which (W) holds for all `h ≥ 1` with
the allowance `P_n(x) = (2 + max(0, x))^n`.

*Route.* Write `σ` for `σ(T_i)` at the index in question; `σ ≥ 1`. (a) With `P` from (W) put
`p_k = P(|u_(r(k))| + max(1, h_k)) ≥ 0`. (W) at `max(1, h_k)` bounds `c_(F_(r(k)))` at `w + σ·p_k` by
`e^(−σ·max(1, h_k)) ≤ e^(−σ·h_k)`. By the rules, `p` is polynomially bounded in `v`. (b) For the data
named, `u∘r` and `h` are polynomially bounded in `v` and `h ≥ 1`. The hypothesis gives `p` and an
allowance `P` with `|p(i, x)| ≤ P(|u_i| + x)` for all `i` and `x ≥ 1`. By (O6),
`c_(F_i)(w_i + σ·P(|u_i| + x)) ≤ c_(F_i)(w_i + σ·p(i, x)) ≤ e^(−σ·x)`, so `P` serves in (W). (c) The
same allowance serves; if `r` is surjective every `i` is an `r(k)`. (d) If `P` serves on `A` and `Q` off
`A`, the allowance `P + Q` serves on `ι` by (O6). For the second statement restrict `F` to `A` and `G`
to the complement by (c). (e) If `I ⊆ B_n` fails for every `n`, choose `x_n ∈ I ∖ B_n` (Lean core
`Classical.axiomOfChoice`). The range of `(x_n)` lies in some `B_m`, yet `x_m ∉ B_m`. For the instance,
the family along `r` has an allowance `P` with `P(x) ≤ (2 + x)^m` for `x ≥ 0` and some `m`. By (O6) the
range of `r` then lies in `B_m`, and `I ⊆ B_m` says that `P_m` serves `F` in (W).

API:

- *(a)*, *(b)* The test and its converse; the converse with the single test family of (b).
- *(c)*, *(d)* Reindexing, surjective descent, gluing over a subset and its complement, and families
  defined by cases.
- *(e)* Sequential detection for an arbitrary countable family of sets, and its instance.

Status. T1. The sufficiency of the single choice in (b) is a deduction, and sequential detection for
an arbitrary countable family of sets is a general statement, whose instance the formal library proves.

*Needs:* 1.1, 2.5; GrowthBoundsAndRankEstimatesForDepthMatrices §1.1; Lean core
`Classical.axiomOfChoice`.

**Checks.**

- *Degenerate detection.* For `I` empty, `I ⊆ B_0` whatever the `B_n`. The sets `B_n` need not
  increase: for `I = {a, b}`, `B_0 = {a}`, `B_1 = {b}` and `B_n = I` for `n ≥ 2`, the conclusion holds
  with `m = 2`; with `B_n = {a}` for even `n` and `{b}` for odd `n`, the sequence `a, b, a, b, …` lies in
  no `B_n`, and `I` lies in no `B_m`.
- *The test family.* In the single test of (b), `u∘r` is polynomially bounded in `v` because
  `|u_i| ≤ |u_i| + |x|`, and `h(i, x) = x ≤ |u_i| + |x|`, both with the allowance `max(0, y)`.

### 2.7 Permanence of scaled weights

`F, G` are families as above with the same `X_i, Y_i`; `v, T′, w′ : ι → ℝ`.

(a) *Parameter.* If `F` has weight `≤ w` at `(u, T)` and `u` is polynomially bounded in `v`, then `F`
has weight `≤ w` at `(v, T)` (V/WeightBasic.lean, ScaledWeight.mono).

(b) *Comparison of modulars.* Let `D_i` be metric-modular categories and `G_i` morphisms of `D_i` with
`c_(G_i)(t) ≤ c_(F_i)(t)` for all `i` and all real `t`. If `F` has weight `≤ w` at `(u, T)`, so has `G`
(ScaledWeight.of_ocost_le).

(c) *Relaxing the weight.* Let `F` have weight `≤ w` at `(u, T)` and let `p : ι → ℝ` be polynomially
bounded in `u`. If `w ≤ w′`, or `w_i ≤ w′_i + σ(T_i)·p_i` for all `i`, or `w_i ≤ w′_i + p_i` for all
`i`, then `F` has weight `≤ w′` at `(u, T)` (ScaledWeight.of_le, of_le_scaled and of_le_add).

(d) *Vanishing modular.* If `c_(F_i)(w_i) = 0` for all `i`, then `F` has weight `≤ w` at every
`(u, T)`. So the zero family has every weight, and the family of the identities `id_(X_i)` has weight
`≤ 0`, at every `(u, T)` (ScaledWeight.of_ocost_zero, zero and id).

(e) *Sums.* If `F` and `G` have weight `≤ w` at `(u, T)`, so have `−F`, `F + G` and `F − G`. If `F` has
weight `≤ w` and `G` weight `≤ w′` at `(u, T)`, then `F + G` has weight `≤ max(w, w′)`
(ScaledWeight.neg, add, sub and add_max).

(f) *(8) Composites.* Let `H_i : Y_i → Z_i`. If `F` has weight `≤ w` and `H` weight `≤ w′` at
`(u, T)`, then `(H_i∘F_i)_i` has weight `≤ w + w′` at `(u, T)`. In particular products in the rings
`End(X_i)` add weights (ScaledWeight.comp and ScaledWeight.mul).

(g) *Scalars.* Let every `C_i` be `𝕜`-linear with `𝕜`-linear modular, `a : ι → 𝕜`, `b : ι → ℝ`, and `F`
of weight `≤ w` at `(u, T)`. If `‖a_i‖ ≤ e^(b_i)` for all `i`, then `(a_i·F_i)_i` has weight `≤ b + w` at
`(u, T)`. If `i ↦ ‖a_i‖` is of moderate size in `u`, then `(a_i·F_i)_i` has weight `≤ w` at `(u, T)`
(ScaledWeight.smul and smul_moderate).

(h) *Scale.* Let `F` have weight `≤ w` at `(u, T)`, `u` be polynomially bounded in `v`, and both
`i ↦ σ(T′_i)/σ(T_i)` and `i ↦ σ(T_i)/σ(T′_i)` be polynomially bounded in `v`. Then `F` has weight `≤ w`
at `(v, T′)`. In particular, if `u` and `T` are polynomially bounded in `v`, `F` has weight at most `w`
at parameter `v` (ScaledWeight.rescale and ScaledWeight.weight).

(i) *(9) Limits.* For each `i` let `J_i` be a set with a nontrivial filter `l_i` and
`G_i : J_i → Hom(X_i, Y_i)` a map with `G_i(j) → F_i` along `l_i`. If the family of the `G_i(j)`,
indexed by the pairs `(i, j)` with `j ∈ J_i`, has weight `≤ w_i` at parameter `u_i` and scale `T_i`
(functions of the pair through `i`), then `F` has weight `≤ w` at `(u, T)` (ScaledWeight.limit). All
names of this section are in V/WeightBasic.lean.

*Route.* `σ` is as in 2.6, and (A): `2e^(−σ(h+1)) ≤ e^(−σh)`, because `2 ≤ 1 + σ ≤ e^σ`. (a) By
2.6 (b): for `κ, r, v′` with `v∘r` polynomially bounded in `v′`, `u∘r` is polynomially bounded in `v′`,
and 2.6 (a) gives `p`. (b) The allowance of `F` serves `G`. (c) First case: (O6), same allowance.
Second: by 2.6 (b); 2.6 (a) gives `q` with (T) for `w`, and `p∘r + q` is polynomially bounded with
`w′ + σ(p∘r + q) ≥ w + σq`, so (O6) gives (T) for `w′`. Third: `w_i ≤ w′_i + σ(T_i)·|p_i|`. (d) The
allowance `0` serves, the log radius in (W) being then `w_i`; (O1); (O5) at `t = 0`. (e) `−F` by (O2)
and (b). `F + G` by 2.6 (b): 2.6 (a) for `h + 1` gives `p, q` with `c_F` at most `e^(−σ(h+1))` at
`w + σp` and `c_G` at most `e^(−σ(h+1))` at `w + σq`. Put `m = max(p, q) + 1`. Then
`e^(w+σp) + e^(w+σq) ≤ 2e^(w+σ(m−1)) ≤ e^(w+σm)`, so (O3) and (A) give `c_(F+G)(w + σm) ≤ e^(−σh)`. For
subtraction add `−G`. For unequal weights use (c) on each summand to reach the common maximum before
adding. (f) The same with (O4): `c_(H∘F)` at `(w + σp) + (w′ + σq)` is at most
`2e^(−σ(h+1)) ≤ e^(−σh)`. (g) (L) with `s = w_i + σP(|u_i| + h)` and `t = b_i + s` keeps the allowance.
Then `‖a_i‖ ≤ 1 + ‖a_i‖ = e^(ℓ(‖a_i‖))`, and (c) with `p = ℓ(‖a‖)` removes `b = ℓ(‖a‖)`. (h) By 2.6 (b):
given `κ, r, v′` and `h ≥ 1`, apply 2.6 (a), with `u∘r` polynomially bounded in `v′` as in (a), to
`h′ = (σ(T′∘r)/σ(T∘r))·h`, which is polynomially bounded in `v′`. It gives `p′` with `c_F` at most
`e^(−σ(T∘r)·h′) = e^(−σ(T′∘r)·h)` at `w + σ(T∘r)·p′`, and `p = (σ(T∘r)/σ(T′∘r))·p′` has
`σ(T′∘r)·p = σ(T∘r)·p′`. For `T′ = 0`: `σ(0)/σ(T) ≤ 1` and `σ(T)/σ(0) = max(1, T)`. (i) Let `P` serve
the family of pairs. 1.3 (e), at `s = w_i + σP(|u_i| + h) < s + σ`, gives (W) for `F` with the allowance
`P + 1`.

API: the nine permanence rules (a)–(i), each as stated.

Status. T1.

*Needs:* 1.1, 1.3, 2.5, 2.6; GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1 and 1.2.

**Checks.**

- *The classical model.* By the classical Check of 2.5, (f) reads
  `‖H_i∘F_i‖ ≤ ‖H_i‖·‖F_i‖ ≤ exp(w_i + w′_i + σ(T_i)·(Q + Q′)(|u_i|))`, (e) reads
  `‖F_i + G_i‖ ≤ 2·exp(max(w_i, w′_i) + σ(T_i)·max(Q, Q′)(|u_i|))`, absorbed by raising the allowance
  by `1` as in (A), and (g) reads `‖a_i·F_i‖ ≤ e^(b_i)·exp(w_i + σ(T_i)·Q(|u_i|))`.
- *The allowance `P + 1` in (i).* If `P(x) ≤ (2 + x)^n` for `x ≥ 0`, then
  `P(x) + 1 ≤ 2(2 + x)^n ≤ (2 + x)^(n+1)`, so `P + 1` is an allowance.
- *Nontrivial filters in (i).* With `l_i = ⊥`, every `G_i(j) → F_i` holds for every `F_i`, and the
  empty family of pairs (take `J_i` empty) has every weight; without nontriviality (i) would give every
  family every weight.

### 2.8 Tame morphisms

A morphism `f : X → Y` of a metric-modular category is *tame* if the family with the single member `f`
has weight at most `0` at parameter `0`: there is a polynomial allowance `P` with `c_f(P(h)) ≤ e^(−h)`
for all `h ≥ 1` (V/Tame.lean, Tame). As a deduction, the profile of a tame `f` decays like a stretched
exponential: if `P(x) ≤ (2 + x)^n` for `x ≥ 0`, `n ≥ 1`, then `c_f(t) ≤ e²·exp(−t^(1/n))` for `t ≥ 3^n`,
by (O6) at `h = t^(1/n) − 2`.

(a) `id_X` and zero morphisms are tame. If `f, g : X → Y` are tame, so are `−f`, `f + g` and `f − g`,
and every finite sum of tame morphisms `X → Y` is tame (the empty sum is `0`). If `f : X → Y` and
`k : Y → Z` are tame, so is `k∘f`; in `End(X)` products and powers `f^n`, `n ≥ 0`, of tame elements are
tame. For a `𝕜`-linear modular, `a·f` is tame for tame `f` and every `a ∈ 𝕜` (Tame.id, zero, neg, add,
sub, sum, comp, one, mul, pow and smul).

(b) If `c_f(w) = 0` for some real `w`, then `f` is tame (Tame.of_ocost_zero).

(c) If `f` is tame and `g` is a morphism of any metric-modular category with `c_g(t) ≤ c_f(t)` for all
real `t`, then `g` is tame (Tame.of_ocost_le).

(d) If `f` is tame, then for every set `ι` and every `u : ι → ℝ` the constant family `i ↦ f` has weight
at most `0` at parameter `u` (Tame.weight).

(e) Every member `F_i` of a family that has weight `≤ w` at some `(u, T)` is tame (ScaledWeight.tame).
All names of this section are in V/Tame.lean.

*Route.* (a) 2.7 (d), (e), (f) on a one-point index set, with `0 + 0 = 0`; induction for sums and
powers; 2.7 (g), a constant being of moderate size. (b) 2.7 (d) gives weight at most the constant `w`,
and 2.7 (c) with `p = w` brings it to `0`. (c) 2.7 (b). (d) 2.6 (c) along the map from `ι` to a point,
then 2.7 (a), the constant `0` being polynomially bounded in `u`. (e) 2.6 (c) along the inclusion of the
point `i`; 2.7 (h) to parameter `0` and scale `0`, constants being polynomially bounded; 2.7 (c) with
`p = w_i`.

API: the closure properties (a), the criteria (b) and (c), and the passages (d) and (e) between tame
morphisms and weighted families.

Status. Definition; T1. The stretched-exponential decay is a deduction.

*Needs:* 1.1, 2.5, 2.6, 2.7; GrowthBoundsAndRankEstimatesForDepthMatrices §1.1.

**Checks.**

- *The classical model.* Every bounded operator `T` is tame for the covering-number modular, by (b):
  `c_T(log ‖T‖) = 0` for `T ≠ 0`, and `c_0 = 0`. Tameness is a condition only for modulars that stay
  positive at every radius.
- *Stretched decay.* If `f` is tame with the allowance `P(x) = (2 + max(0, x))^2`, so `n = 2`: at
  `t = 16 ≥ 3²`, `h = 4 − 2 = 2 ≥ 1` and `P(2) = 16`, so `c_f(16) ≤ c_f(P(2)) ≤ e^(−2) = e²·exp(−√16)`.

### Examples

- On `Hom(ℝ, ℝ)` with the covering-number modular, the family `(exp(e^i)·id_ℝ)_(i∈ℕ)` has weight
  `≤ 0` at parameter `u_i = e^i` and no weight at parameter `0`, while each member is tame (2.5 and
  2.8, Checks).
- The identities `id_(X_i)` have weight `≤ 0` at every `(u, T)` (2.7 (d)).

### Dependencies

Section 2.5 needs 1.1 and GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1 and 1.2. Section 2.6
needs 1.1 and 2.5, the rules of GrowthBoundsAndRankEstimatesForDepthMatrices §1.1, and choice.
Section 2.7 needs 1.1, 1.3, 2.5 and 2.6, with GrowthBoundsAndRankEstimatesForDepthMatrices §§1.1 and
1.2. Section 2.8 needs 1.1, 2.5, 2.6 and 2.7, with GrowthBoundsAndRankEstimatesForDepthMatrices §1.1.
Layer 2 uses nothing of Layer 3.

## Layer 3: The modular rank

`f, g : X → Y` are morphisms of a metric-modular category and `r, s` are real numbers.

### 3.9 Admissible exponents and large-scale Lipschitz constants

`r` is an *admissible exponent of a power growth bound for `f`* (briefly, an admissible exponent of
`f`) if `r ≥ 0` and there is a real `a ≥ 0` with `c_f(−t) ≤ r·t + a` for all `t ≥ 0`. With
`N(ε) = exp(c_f(log ε))`, this says `N(ε) ≤ e^a·ε^(−r)` for `0 < ε ≤ 1`. That is the form of Mathlib's
`Metric.HasCoveringExponent`, which asks it, for `0 < ε ≤ diam A`, of the covering numbers of a set `A`
of finite diameter, rather than, for `0 < ε ≤ 1`, of an arbitrary nonincreasing profile.

`r` is a *large-scale Lipschitz constant* of `f` if `r ≥ 0` and `c_f(t − d) ≤ c_f(t) + r·(|d| + 1)` for
all real `t` and `d` (V/CostRank.lean, CostGrowth and CostShrink). Deductions, to the end of this
paragraph: `c_f` is then finite by (O8), and the condition says `|c_f(t) − c_f(t′)| ≤ r·|t − t′| + r`
for all real `t, t′`. So the profile `t ↦ c_f(t)` is large-scale Lipschitz with constants `A = B = r`,
hence `(max(1, r), r)`-coarse Lipschitz in the sense of CoarseGeometryOfGroupsDictionary §1.2, whose
multiplicative constant is at least `1`. Conversely, an `(A, B)`-coarse Lipschitz profile has the
large-scale Lipschitz constant `max(A, B)`.

(a) If `r` is an admissible exponent of `f`, so is every `s ≥ r`; the same holds for large-scale
Lipschitz constants. If `r` is an admissible exponent of `f` and `u ≥ 0`, there is `a ≥ 0` with
`c_f(−(t + u)) ≤ r·t + a` for all `t ≥ 0` (CostGrowth.mono, CostGrowth.shift and CostShrink.mono).

(b) `0` is an admissible exponent of a zero morphism. If `r` is an admissible exponent of `f`, then `r`
is an admissible exponent of `−f`, of `k∘f` for every `k : Y → Z` and of `f∘k` for every `k : Z → X`.
If also `s` is an admissible exponent of `g`, then `r + s` is an admissible exponent of `f + g`
(CostGrowth.zero, neg, post, pre and add).

(c) `0` is a large-scale Lipschitz constant of `f` if and only if `f = 0` (CostShrink.zero_iff).

(d) *(10) Linear growth.* Let `r` be a large-scale Lipschitz constant of `f`, `u ≥ 0` and
`c_f(u) ≤ 1`. Then `c_f(−t) ≤ r·t + (1 + r·(u + 1))` for all `t ≥ 0`. Hence every large-scale Lipschitz
constant of `f` is an admissible exponent of `f` (CostShrink.bound and CostShrink.growth). This is the
linear growth of a large-scale Lipschitz map, `|F(x) − y₀| ≤ A·|x − x₀| + B + |F(x₀) − y₀|` by
Mathlib's `dist_triangle`, at `F = c_f`, `x = −t`, `x₀ = u`, `y₀ = 0`, `A = B = r`.

(e) *(11) Limits.* Let `l` be a nontrivial filter on a set `I`, `F : I → Hom(X, Y)` with `F_i → f` along
`l`, and let `r` be a large-scale Lipschitz constant of `F_i` eventually. Then `r` is an admissible
exponent of `f` (CostShrink.growth_of_limit). All names of this section are in V/CostRank.lean.

*Route.* (a) The right sides increase with `r`, as `t ≥ 0` and `|d| + 1 > 0`. If `a₀` serves `f`, then
`c_f(−(t + u)) ≤ r·t + (r·u + a₀)`. (b) (O1); (O2). For composites take `u ≥ 0` with `c_k(u) ≤ 1`
(1.1 (c)) and `a` from (a); (O4) at `−t = −(t + u) + u` gives the bound `r·t + a + 1` in either order
of composition. For the sum take `a` for `f` and `b` for `g` from (a) with `u = 1`;
`e^(−(t+1)) + e^(−(t+1)) ≤ e^(−t)` and (O3) give `c_(f+g)(−t) ≤ (r + s)·t + a + b`. (c) If `0` is a
large-scale Lipschitz constant, the definition, applied with `u` in place of `t` and with `d = u − t`,
gives `c_f(t) ≤ c_f(u)` for all real `t, u`. Let `u → +∞` and use (O8): `c_f(t) = 0` for all `t`, so
`f = 0` by (O7). Conversely (O1). (d) `c_f(−t) = c_f(u − (t + u)) ≤ c_f(u) + r·(t + u + 1)`; a `u` as
asked exists by 1.1 (c). (e) `r ≥ 0` because `r` is a large-scale Lipschitz constant of some `F_i`. By
1.3 (d) there is a real `u` with `c_(F_i)(u) < 1` eventually; then `c_(F_i)(|u|) ≤ 1` by (O6), and (d)
at `t + 1` gives `c_(F_i)(−(t + 1)) ≤ r·(t + 1) + 1 + r·(|u| + 1)` eventually. 1.3 (e) at
`−(t + 1) < −t` gives `c_f(−t) ≤ r·t + a` with `a = r + 1 + r·(|u| + 1)`.

API:

- *(a)* Upward closure of both sets of constants; the shifted bound.
- *(b)* Admissible exponents of zero, negatives, composites on either side and sums.
- *(c)* Zero detection by the constant `0`.
- *(d)*, *(e)* Large-scale Lipschitz constants are admissible exponents, also in the limit.

Status. Definitions; T1. The comparisons with `Metric.HasCoveringExponent` and with coarse Lipschitz
maps are deductions.

*Needs:* 1.1, 1.2, 1.3; Mathlib `Metric.HasCoveringExponent`, `dist_triangle`;
CoarseGeometryOfGroupsDictionary §1.2; Tau Ceti `TauCeti.div_pow_finrank_le_externalCoveringNumber_closedBall`,
`TauCeti.coveringNumber_le_of_subset_closedBall`,
`ContinuousLinearMap.one_half_le_entropyNumber_id_of_not_finiteDimensional` and Mathlib
`Metric.externalCoveringNumber_le_coveringNumber` (for the Checks only); SNumbers §SN-D09 (for the
Checks only).

**Checks.**

- *Zero.* For a zero morphism every `r ≥ 0` is an admissible exponent and a large-scale Lipschitz
  constant.
- *Finite dimension.* In the classical model, for the identity of a real normed space of finite
  dimension `n`, the volumetric bounds (`TauCeti.div_pow_finrank_le_externalCoveringNumber_closedBall`,
  `TauCeti.coveringNumber_le_of_subset_closedBall`, with
  `Metric.externalCoveringNumber_le_coveringNumber`) give
  `n·t ≤ c_id(−t) ≤ n·log(1 + 2e^t) ≤ n·t + n·log 3` for `t ≥ 0`. So its admissible exponents are exactly
  the `r ≥ n`.
- *The line.* On `Hom(ℝ, ℝ)`, `c_(a·id_ℝ)(t) = log⌈|a|·e^(−t)⌉` for `a ≠ 0` (1.1, Checks), and `1` is a
  large-scale Lipschitz constant of `a·id_ℝ`: for `d ≥ 0`,
  `⌈|a|e^(d−t)⌉ ≤ |a|e^(d−t) + 1 ≤ e^d·(⌈|a|e^(−t)⌉ + 1) ≤ e^(d + log 2)·⌈|a|e^(−t)⌉`, and (O6) covers
  `d < 0`. Its admissible exponents are the `r ≥ 1`, since
  `t + log|a| ≤ log⌈|a|e^t⌉ ≤ t + log(1 + |a|)` for `t ≥ 0`.
- *Infinite dimension.* For the identity of an infinite-dimensional Banach space `X` over `ℝ` or `ℂ`,
  every entropy number is at least `1/2`
  (`ContinuousLinearMap.one_half_le_entropyNumber_id_of_not_finiteDimensional`; SNumbers §SN-D09), so
  `N(B_X, ε·B_X) = ∞` for `ε < 1/2` and `c_id(t) = ∞` for `t < −log 2`. The identity has no admissible
  exponent and no large-scale Lipschitz constant.

### 3.10 The modular rank

`r` is the *modular rank* of `f` if `r` is a large-scale Lipschitz constant of `f` and `r ≤ s` for every
admissible exponent `s` of `f` (V/CostRank.lean, IsCostRank).

(a) If `r` is the modular rank of `f`, then for real `s`: `r ≤ s` if and only if `s` is an admissible
exponent of `f`. So `r` is the least admissible exponent of `f`. The admissible exponents form an upper
set (3.9 (a)) with least element `r` (Mathlib `IsLeast`), hence are the `s ≥ r` (Mathlib
`IsUpperSet.Ici_subset`) (IsCostRank.le_iff).

(b) *(12) Uniqueness and zero detection.* A morphism has at most one modular rank (Mathlib
`IsLeast.unique`). If `r` is the modular rank of `f`, then `r = 0` if and only if `f = 0`
(IsCostRank.unique and IsCostRank.eq_zero_iff). As a deduction, `0` is the modular rank of every zero
morphism.

(c) *Limit criterion.* If `r` is a large-scale Lipschitz constant of `f` and `c_f(−t)/t → r` in
`[0, ∞]` as `t → +∞`, then `r` is the modular rank of `f` (IsCostRank.of_tendsto). General statement:
let `h : [0, ∞) → [0, ∞)` be bounded on bounded intervals; the infimum of the `s ≥ 0` for which there
is an `a ≥ 0` with `h(t) ≤ s·t + a` for all `t ≥ 0` equals `limsup_(t→∞) h(t)/t` in `[0, ∞]`. The
criterion is the instance `h(t) = c_f(−t)`, which is finite (3.9) and nondecreasing (O6); 3.9 (d)
shows that the infimum `r` is attained. All names of this section are in V/CostRank.lean.

Existence of a modular rank for all morphisms of a given `Hom` is an extra hypothesis in 3.11.

*Route.* (a) 3.9 (d) puts `r` among the admissible exponents. (b) If `r = 0`, 3.9 (c). If `f = 0`, then
`0` is an admissible exponent (3.9 (b)), so `r ≤ 0 ≤ r`. For a zero morphism `0` is a large-scale
Lipschitz constant (3.9 (c)), and admissible exponents are `≥ 0` by definition. (c) If
`h(t) ≤ s·t + a`, then `h(t)/t ≤ s + a/t` for `t > 0`, so the limsup is at most `s`. If `s` exceeds a
finite limsup, then `h(t) ≤ s·t` for `t ≥` some `T₀` and `h ≤ M` on `[0, T₀]`, so `h(t) ≤ s·t + M`.

API: the characterisation (a) of the admissible exponents by the rank; uniqueness and zero detection
(b); the limit criterion (c) with its general statement on slopes of affine bounds.

Status. Definition; T1. The general statement in (c) and the last sentence of (b) are deductions.

*Needs:* 1.1, 3.9; Mathlib `IsLeast`, `IsUpperSet.Ici_subset`, `IsLeast.unique`.

**Checks.**

- *The line.* On `Hom(ℝ, ℝ)` with the covering-number modular, `c_(a·id_ℝ)(−t)/t = log⌈|a|e^t⌉/t → 1`
  for `a ≠ 0`, and `1` is a large-scale Lipschitz constant (3.9, Checks), so by (c) the modular rank of
  `a·id_ℝ` is `1`; that of `0` is `0`.
- *The cube.* For `ℝ^n` with the maximum norm, `(1/ε)^n ≤ N(B, ε·B) ≤ ⌈1/ε⌉^n` (volume, and the grid of
  cubes of side `2ε`). So `n·t ≤ c_id(−t) ≤ n·(t + log 2)` for `t ≥ 0`, and the admissible exponents are
  the `r ≥ n`. With `x = e^(−t)` and `d ≥ 0`, `c_id(t − d) ≤ n·log⌈e^d·x⌉ ≤ n·(d + log 2) + max(0, n·log x)
  ≤ c_id(t) + n·(d + 1)`, using `c_id(t) = 0` when `x ≤ 1`; (O6) covers `d < 0`. So `n` is a large-scale
  Lipschitz constant, and the modular rank of the identity is `n`. For every
  norm on a real space of dimension `n`, a modular rank of the identity, if it exists, is `n`, by (a)
  and the finite-dimensional Check of 3.9.
- *No rank.* The identity of an infinite-dimensional Banach space has no modular rank (3.9, Checks).

### 3.11 Semicontinuity of the rank and tails

Let `X, Y` be objects of a metric-modular category such that every `f ∈ Hom(X, Y)` has a modular rank,
written `κ(f)`.

(a) *(13) Lower semicontinuity.* Let `l` be a nontrivial filter on a set `I`, `F_i → f` along `l` and
`κ(F_i) ≤ r` eventually. Then `κ(f) ≤ r` (V/CostRank.lean, IsCostRank.le_of_limit).

(b) *(14) Tails.* Let `F_n → f` as `n → ∞`, let `d : ℕ → ℝ` be summable and `κ(F_(j+1) − F_j) ≤ d_j` for
all `j`. Then `κ(F_n − f) ≤ Σ_(j ≥ n) d_j` for every `n` (IsCostRank.tail). This is an instance of the
*countable triangle inequality for a lower semicontinuous distance* (general statement): let `M` be a
topological space and `D : M × M → [0, ∞]` satisfy `D(x, x) = 0` and `D(x, z) ≤ D(x, y) + D(y, z)`, with
each `D(x, ·)` lower semicontinuous; if `x_n → x`, then `D(x_n, x) ≤ Σ_(j ≥ n) D(x_j, x_(j+1))` for every
`n`. Here `M = Hom(X, Y)` and `D(g, h) = κ(h − g)`.

(c) Under the hypotheses of (b), `κ(F_n − f) → 0` as `n → ∞` (IsCostRank.rank_tendsto). All names of
this section are in V/CostRank.lean.

*Route.* (a) Eventually `r ≥ κ(F_i)` is a large-scale Lipschitz constant of `F_i` (3.9 (a)); by
3.9 (e) `r` is an admissible exponent of `f`; 3.10 (a). (b) General fact:
`D(x_n, x_m) ≤ Σ_(n ≤ j < m) D(x_j, x_(j+1))` by induction on `m`, and lower semicontinuity along
`x_m → x` bounds `D(x_n, x)` by the liminf. Instance: `D(g, g) = κ(0) = 0` (3.10 (b)). By 3.10 (a) and
3.9 (b), `κ(g) + κ(h)` is an admissible exponent of `g + h` and `κ(g)` one of `−g`; this gives the
triangle inequality and `κ(F_n − f) = κ(f − F_n)`. Each `D(g, ·)` is lower semicontinuous by (a),
translation being continuous (1.2 (c)). The `d_j` are `≥ 0`, being at least ranks, and `(d_(n+k))_k` is
summable (Mathlib `summable_nat_add_iff`), so every partial sum is at most `Σ_k d_(n+k)` (Mathlib
`Summable.sum_le_tsum`). (c) `0 ≤ κ(F_n − f) ≤ Σ_k d_(n+k)`, and the tails of a series tend to `0`
(Mathlib `tendsto_sum_nat_add`).

API: lower semicontinuity (a); the countable triangle inequality and the tail bound (b); convergence
of the ranks of the tails (c).

Status. T1. The countable triangle inequality is a general statement, whose instance the formal
library proves.

*Needs:* 1.2, 3.9, 3.10; Mathlib `summable_nat_add_iff`, `Summable.sum_le_tsum`, `tendsto_sum_nat_add`;
1.1 (for the Checks only).

**Checks.**

- *Constant sequence.* For `F_n = f` and `d = 0`, (b) reads `κ(0) ≤ 0`. As in the formal library, the
  hypothesis is on all of `Hom(X, Y)`, because the routes use ranks of `F_n − F_m` and of `F_n − f`.
- *The line.* On `Hom(ℝ, ℝ)` with the covering-number modular every morphism has a modular rank, with
  `κ(a·id_ℝ) = 1` for `a ≠ 0` and `κ(0) = 0` (3.10, Checks). (a) allows a drop in the limit:
  `(1/n)·id_ℝ → 0` with `κ = 1` along the sequence and `κ(0) = 0`. In (b), summability forces `d_j < 1`
  for large `j`, so `F_(j+1) = F_j` from some index on and `F_n = f` eventually; before that, each `j ≥ n`
  with `F_(j+1) ≠ F_j` contributes `d_j ≥ 1` to the bound.
- *The hypothesis is substantive.* On `End(X)` for an infinite-dimensional Banach space `X` with the
  covering-number modular, `id_X` has no modular rank (3.10, Checks), so the standing hypothesis of this
  section fails there.

### Examples

- On `Hom(ℝ, ℝ)` with the covering-number modular: `κ(a·id_ℝ) = 1` for `a ≠ 0`, `κ(0) = 0`, and the
  tail bound forces sequences with summable rank increments to be eventually constant (3.10 and 3.11,
  Checks).
- On `ℝ^n` with the maximum norm, the identity has modular rank `n` (3.10, Checks).

### Dependencies

Section 3.9 needs 1.1, 1.2 and 1.3, Mathlib's covering exponents and triangle inequality, and
CoarseGeometryOfGroupsDictionary §1.2 for its comparison; its Checks use Tau Ceti's volumetric bounds
and entropy numbers and SNumbers §SN-D09. Section 3.10 needs 1.1 and 3.9 and Mathlib's least
elements. Section 3.11 needs 1.2, 3.9 and 3.10 and Mathlib's series; its Checks use 1.1. Layer 3 uses
nothing of Layer 2.

## Downstream consumers

The filed text of this roadmap names these planned roadmaps as using it:

- OperatorCostsGaugesAndLogVolumePartII (gauges and upper-real-valued norms on reduced abelian
  sheaves, Haar log volumes, precision), OperatorCostsGaugesAndLogVolumePartIII (the `𝕜`-linear metric
  modular on Banach objects over a probe site, automatic continuity, the rank as the slope of the
  modular) and OperatorCostsGaugesAndLogVolumePartIV (metric modulars on bounded products, finite
  Banach rank);
- WeightedOperatorSeriesAndLatticeMaps and WeightedOperatorSeriesAndLatticeMapsPartII;
- BanachRankAndIntegralForms, BanachRankAndIntegralFormsPartII and BanachRankAndIntegralFormsPartIII;
- LatticeRealizationsAndTheProductFormula;
- LocalConditionsAndMatricesAtFinitePrecisionPartIV, MomentBoundsTimeOperatorsAndPrecision,
  MomentBoundsTimeOperatorsAndPrecisionPartII, RapidListsPropagatorsAndMatrixDecayPartV,
  RapidListsPropagatorsAndMatrixDecayPartVI, ShortStarsAndFiniteDepthTransfers and
  CostsOfOperatorsAndHalfSpaceProjectorsPartII, the family members that cite it most often;
- LeadingTermsOfLFunctionsOfAbelianVarieties, which states the end goal.

## Provenance: the formal library and the manuscript

The formal library is OAI26lib at commit a2bbc6f. Its folder
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P3/Vol is written V, the folder
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/Bound is written W, and
lean/OAI/NumberTheory/BirchSwinnertonDyer is written B. Declarations are named as the files name them.

- §1.1: V/Cost.lean (the classes CostCat and CostLinear); V/CostRank.lean (the lemma initial, for the
  second sentence of (c)).
- §1.2: V/Topology.lean (gauge, gauge_le, gauge_ge, gauge_zero, gauge_separated, gauge_neg, gauge_add,
  the extended metric and the uniform additive group on `Hom(X, Y)`).
- §1.3: V/Topology.lean (tendsto_iff_ocost, the complete-space instance, tendsto_zero_iff_ocost,
  eventually_ocost_lt, exists_eventually_ocost_lt, ocost_le_of_tendsto).
- §1.4: V/Topology.lean (tendsto_cost_comp, continuous_cost_comp, the topological-category instance,
  the instances on `End(X)`, continuous_cost_smul_id, the continuous scalar action); B/TopCat.lean (the
  class IsTopCat and its series lemmas, for the hypotheses and applications in (b)).
- §2.5: V/WeightDefs.lean (ScaledWeight, Weight, weight_iff); W/Defs.lean (the structure Growth of
  allowances, Poly, Moderate) and W/Scale.lean (scale, the function `σ`).
- §§2.6 and 2.7: V/WeightBasic.lean, the declarations named in the sections.
- §2.8: V/Tame.lean, the declarations named in the section.
- §§3.9–3.11: V/CostRank.lean, the declarations named in the sections.
- The conventions on scalars: V/Scalars.lean (scalar operators as ring maps into `End(X)`, their
  intertwiners and restriction).

The files of V named above and their import closure inside the collection (W/Defs.lean, W/Scale.lean,
W/Growth.lean, W/Basic.lean, W/Tactic/Tactic.lean and B/TopCat.lean) contain no `sorry`, `admit`,
`axiom` or `native_decide`. The library's `End(X)` is the hom type `X ⟶ X` of an earlier Mathlib; at
the pin `End(X)` is a structure, and the statements on `End(X)` pass along `End.homEquiv`.

*The manuscript.* OAI26SAC2 treats the same prices on its category of Banach objects over a probe
site. The comparison, one line each:

- Definition 55.1 (p. 388) takes a linear map of sheaves between Banach objects with closed unit balls
  and defines its price at `t` as the largest price, over inputs of the unit ball, of forcing the
  output into the ball of radius `e^t`; it calls the map continuous if the price tends to `0` as
  `t → +∞`, and a family convergent if the prices of the differences tend to `0` at every real `t`. Here
  the metric modular is a structure on any preadditive category, with the decay as axiom (O8); by (2),
  that convergence is convergence in the metric of 1.2. For the manuscript's category, under the
  collection's saturation hypothesis, the formal library states the existence of a `𝕜`-linear metric
  modular in the sense of 1.1, whose value at `t` is that price (V/Ban/VolCost.lean,
  exists_cost_structure); OperatorCostsGaugesAndLogVolumePartIII treats it.
- After the definition (pp. 388–389) the manuscript states the bounds for composites and for sums at
  `t + log 2`, uniqueness of a limit, joint continuity of composition, and that a bound passes to a
  limit at `t + ε` for every `ε > 0`. Here the first bound is (O4) and the second is the case of (O3) in
  1.1 (c), (O3) being asked for all `s, t, u` with `e^s + e^t ≤ e^u`. For nontrivial filters uniqueness
  follows from (1) and (2) by Mathlib's `tendsto_nhds_unique`. Joint continuity is (5), which the
  manuscript derives from a decomposition into three terms and the formal library from two. The last
  statement is (4).
- The manuscript fixes (p. 389) a parameter `u ≥ 1` of a family, polynomials with nonnegative
  coefficients that may grow from one bound to the next, the word moderate for bounds `exp P(u)`, and
  `ℓ(j) = log(1 + |j|)`. Here the parameter is any real function, entering through its absolute value,
  and the polynomials are the allowances of the conventions.
- Definition 55.2 (p. 389), with its display (55.1), gives a family weight at most `w` if one polynomial
  bounds the price at `w + P(u + h)` by `e^(−h)` for `h ≥ 1` and every member; `w` may vary with the
  member, `w = −∞` asks the map to vanish, and weight at most zero is called tame. As a deduction, for
  real `w` and `u ≥ 1` this is equivalent to 2.5 at scale `0`: on `x ≥ 0` each allowance is bounded by a
  polynomial `(2 + x)^n` with nonnegative coefficients, and conversely each polynomial with nonnegative
  coefficients, evaluated at `max(0, x)`, is nonnegative and nondecreasing and on `x ≥ 0` at most a
  constant times a power of `2 + x`, hence at most a higher power of `2 + x`; increasing the majorant
  preserves the bound by (O6). The formal library differs in three points: it has the scale `T`, which
  the manuscript's definition has not; its weights are real, with no value `−∞`; and its tameness (2.8)
  is said of one morphism, at parameter `0`, with 2.8 (d), (e) relating it to families.
- The manuscript states (p. 389) four further facts: a change of `w` by a quantity polynomially bounded
  in `u` does not change the estimate (2.7 (c)); a nonzero scalar `λ` adds `log|λ|` to the weight
  (2.7 (g), with `b = log‖a‖` for `a ≠ 0`); reindexing is allowed when the new parameter bounds the old
  one polynomially (2.7 (a) with 2.6 (c)); a uniform estimate makes the choice of map part of the index
  set (the form of 2.5).
- Lemma 55.3 (p. 389) treats sums of composites along paths of a graph, matrices, series of maps and
  maps of small rank; of these, the files restated here hold the composite of two families and the sum
  of two ((8), 2.7 (e)). In its proof (p. 390), with reference to its Propositions 4.6 and 4.10, the
  manuscript states that for finite source and target a further shrinking of the log radius by `t ≥ 0`
  raises the price by at most the rank of the map times `log(1 + e^t)`. As a deduction, a morphism with
  `c_f(t − d) ≤ c_f(t) + r·log(1 + e^d)` for all real `t` and all `d ≥ 0`, where `r ≥ 0`, has the
  large-scale Lipschitz constant `r` of 3.9: `log(1 + e^d) ≤ d + 1` for `d ≥ 0`, and (O6) covers
  `d < 0`. Sections 3.9–3.11 take the large-scale Lipschitz constant and the least admissible exponent
  as hypotheses on a morphism of any metric-modular category.

## Scope and ownership

This roadmap owns metric-modular categories and `𝕜`-linear modulars (1.1), metric modulars on sets
with their modular spaces and induced metric (1.2), the convergence criterion, completeness and bounds
in the limit (1.3), continuity of composition and of scalars (1.4), scaled weights of families of
morphisms with their tests and permanence (2.5–2.7), tame morphisms (2.8), admissible exponents and
large-scale Lipschitz constants of the modular profile (3.9), the modular rank (3.10) and its
semicontinuity and tail bound (3.11). It also owns the general statements it states where they are
first used: the crossing value of a nonincreasing function and the metrization of a metric modular
(1.2), the convergence criterion and the two-radius inequalities for a metric modular (1.3), sequential
detection by a countable family of sets (2.6), the infimum of the slopes of affine bounds as an upper
growth rate (3.10) and the countable triangle inequality for a lower semicontinuous distance (3.11).

What it leaves to named roadmaps:

- Polynomial allowances, polynomial bounds, moderate size, the scale `σ` and moderate size at a scale
  are stated by GrowthBoundsAndRankEstimatesForDepthMatrices (its §§1.1 and 1.2), and cited above.
- Entropy numbers of operators are stated by SNumbers (its §§SN-D01–SN-D04 and SN-D09) and realised in
  Tau Ceti; covering numbers and covering exponents are Mathlib's. They enter only the classical Checks.
- Coarse Lipschitz maps are stated by CoarseGeometryOfGroupsDictionary §1.2; 3.9 compares large-scale
  Lipschitz constants with them.
- Gauges and upper-real-valued norms on reduced abelian sheaves, Haar log volumes, nonexpansive
  potentials and precision are treated in OperatorCostsGaugesAndLogVolumePartII. Automatic continuity,
  the metric modular on the Banach objects over a probe site and the rank as the slope of the modular
  are treated in OperatorCostsGaugesAndLogVolumePartIII, and the provenance section above names that
  construction only as a comparison. Haar log volume on saturated probes, closed subobjects, the Fubini
  defect, metric modulars on bounded products and finite Banach rank are treated in
  OperatorCostsGaugesAndLogVolumePartIV; volume tests, closed images, compact towers and exact
  completion in OperatorCostsGaugesAndLogVolumePartV.

This roadmap does not treat the remaining rules of the manuscript's Lemma 55.3 (sums along paths of a
graph, matrices, series of maps, maps of small rank), and it does not construct a bundled category of
Banach spaces: the covering-number modular and the norm modular on Banach spaces are worked examples
in the Checks of Layer 1, where each axiom is verified on bounded linear maps.

## Exact supplier contracts

### From Mathlib

- Categories: `CategoryTheory.Preadditive` with `CategoryTheory.Preadditive.leftComp` and
  `CategoryTheory.Preadditive.rightComp` (Mathlib/CategoryTheory/Preadditive/Basic.lean),
  `CategoryTheory.Linear` with `CategoryTheory.Linear.smul_comp` (Mathlib/CategoryTheory/Linear/Basic.lean),
  `Linear.ofRingMorphism` (Mathlib/CategoryTheory/Center/Linear.lean), `Module.compHom`
  (Mathlib/Algebra/Module/RingHom.lean), `CategoryTheory.End` with `End.homEquiv`
  (Mathlib/CategoryTheory/Endomorphism.lean). Assumed: composition is biadditive, and `End(X)` is a ring
  whose product is composition as maps.
- Scalars: `RCLike` (Mathlib/Analysis/RCLike/Basic.lean).
- Norms and metrics: `AddGroupNorm` (Mathlib/Analysis/Normed/Group/Seminorm.lean),
  `AddGroupNorm.toNormedAddCommGroup`, the additive form of `GroupNorm.toNormedCommGroup`,
  `NormedAddGroup.ofAddDist'`, the additive form of `NormedGroup.ofMulDist'`
  (Mathlib/Analysis/Normed/Group/Defs.lean), `normAddGroupNorm`, the additive form of `normGroupNorm`
  (Mathlib/Analysis/Normed/Group/Basic.lean), `SeminormedAddCommGroup.to_isUniformAddGroup`
  (Mathlib/Analysis/Normed/Group/Uniform.lean), `dist_triangle`; `EMetric.complete_of_convergent_controlled_sequences`
  (Mathlib/Topology/EMetricSpace/Basic.lean): an extended metric space is complete when every sequence
  with `edist(u_n, u_m) < B_N` for `n, m ≥ N` converges, for a positive `B`.
- Topology and series: `Filter.NeBot`, `tendsto_nhds_unique` (Mathlib/Topology/Separation/Hausdorff.lean),
  `IsTopologicalRing` (Mathlib/Topology/Algebra/Ring/Basic.lean), `HasSum.map`, the additive form of
  `HasProd.map` (Mathlib/Topology/Algebra/InfiniteSum/Basic.lean), `summable_nat_add_iff` and
  `tendsto_sum_nat_add`, the additive forms of `multipliable_nat_add_iff` and `tendsto_prod_nat_add`
  (Mathlib/Topology/Algebra/InfiniteSum/NatInt.lean), `Summable.sum_le_tsum`, the additive form of
  `Multipliable.prod_le_tprod` (Mathlib/Topology/Algebra/InfiniteSum/Order.lean).
- Order: `IsLeast` (Mathlib/Order/Bounds/Defs.lean), `IsLeast.unique` (Mathlib/Order/Bounds/Basic.lean),
  `IsUpperSet.Ici_subset` (Mathlib/Order/UpperLower/Basic.lean).
- Covering numbers (comparison and Checks): `Metric.externalCoveringNumber` and
  `Metric.externalCoveringNumber_le_coveringNumber` (Mathlib/Topology/MetricSpace/CoveringNumbers.lean),
  an infimum over covers by closed balls with arbitrary centres; `Metric.HasCoveringExponent`
  (Mathlib/Topology/MetricSpace/CoveringExponent.lean), which bounds internal covering numbers of a set
  of finite diameter for `0 < ε ≤ diam A`.
- Lean core: `Classical.axiomOfChoice` (Init/Classical.lean).

### From Tau Ceti

- `GroupNorm.ofLeftInvariantMetric` (TauCeti/Analysis/Normed/Group/ConjInvariant.lean): the group norm
  `g ↦ dist(1, g)` of a left-invariant metric on a group with a `MetricSpace` structure. It is stated for
  multiplicative groups only; 1.2 (b) uses its additive form, built from the two Mathlib declarations it
  packages, or the declaration itself through `Multiplicative`.
- Entropy numbers, for the classical Checks (TauCeti/Analysis/Normed/Operator/SNumbers/Entropy/Basic.lean):
  `ContinuousLinearMap.entropyNumber`, `ContinuousLinearMap.entropyNumber_eq_iInf_externalCoveringNumber`,
  `ContinuousLinearMap.entropyNumber_add_index_le`, `ContinuousLinearMap.entropyNumber_comp_add_le_mul`,
  `ContinuousLinearMap.entropyNumber_zero` (over `RCLike`, `e₀(T) = ‖T‖`) and
  `ContinuousLinearMap.one_half_le_entropyNumber_id_of_not_finiteDimensional` (over a complete field).
- Volumetric bounds, for the Checks of 3.9 (TauCeti/Analysis/Normed/Module/CoveringNumber.lean):
  `TauCeti.div_pow_finrank_le_externalCoveringNumber_closedBall`, `(r/ε)^n ≤ N(closedBall x r, ε)` in a
  real normed space of finite dimension `n`, and `TauCeti.coveringNumber_le_of_subset_closedBall`, the
  covering number of a subset of a ball of radius `r` at most `(1 + 2r/ε)^n`.

### From TauCetiRoadmap.GrowthBoundsAndRankEstimatesForDepthMatrices

- §1.1: allowances (nonnegative nondecreasing `P : ℝ → ℝ` with `P(x) ≤ (2 + x)^n` on `x ≥ 0`), polynomial
  bounds and moderate size in a parameter, uniformly over an index set of any universe, with `ℓ(x) =
  log(1 + |x|)`, and their rules: constants and the parameter pass every test, reindexing, domination,
  arithmetic, change of parameter, composition with allowances, and the closure of allowances under
  sums, products and powers. Used by 2.5–2.8.
- §1.2: the scale `σ(T) = max(1, T)` and moderate size at a scale, with the equivalent form
  `|f_i| ≤ exp(σ(T_i)·P(|u_i|))`. Used by 2.5 and 2.7.

### From TauCetiRoadmap.SNumbers

- §§SN-D01, SN-D02, SN-D03, SN-D04 and SN-D09: entropy numbers through external covering numbers, the
  norm identity `e₀(T) = ‖T‖` over `ℝ` or `ℂ`, additivity, multiplicativity, and the lower bound `1/2` for
  identities of infinite-dimensional spaces. Used by the Checks of 1.1 and 3.9 only.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

- §1.2: `(L, C)`-coarse Lipschitz maps between pseudometric spaces, `L ≥ 1`, `C ≥ 0`. Used by the
  comparison in 3.9.

## References

- [OAI26lib] OpenAI, *OpenAI Math Release: formal library* (lean/OAI, Lean 4 with Mathlib), 2026,
  github.com/openai/math at commit a2bbc6f; the files of the provenance section above.
- [OAI26SAC2] OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, December
  25, 2026 edition, github.com/openai/math; Definitions 55.1 and 55.2 and Lemma 55.3, pp. 388–390.
- [Chi10] V. V. Chistyakov, *Modular metric spaces, I: Basic concepts*, Nonlinear Analysis 72 (2010),
  doi:10.1016/j.na.2009.04.057; the terminology of metric modulars.
