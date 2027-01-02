# Roadmap: deck descent for local Galois cohomology

**Summary.** The result this roadmap serves is the formula of Birch and Swinnerton-Dyer for
abelian varieties over number fields: for each such abelian variety the order of vanishing of its
L-function at `s = 1` is the rank of its group of rational points, and the leading coefficient is
the predicted one, as LeadingTermsOfLFunctionsOfAbelianVarieties states it given named inputs. It is
reached through the local comparison of that proof at the primes away from the coefficients, carried
out by LocalComparisonAndStableLengths, LocalComparisonAndStableLengthsPartVII and
CohomologyOfDiagramsAndExactnessInALength; this roadmap states the descent step of that comparison.

Let `D` and `G` be compact groups with continuous homomorphisms `ι : D → G` and `deg : D → Ẑ`,
and let `M` be a Hausdorff continuous representation of `D` over a commutative ring `R`. The source
is the complex `C(G; D, M)` of continuous cochains on `G` equivariant under `D`; when `ι` is a closed
embedding into a profinite group it computes the continuous cohomology of `D`. For an open normal
subgroup `F` of `G` (a *level*) the *cover complex* asks equivariance only under the subgroup
`K_F = ker(deg) ∩ ι⁻¹(F)`, and `D` acts on it through a finite inertia group and a Frobenius element.
Source conditions on the cover complexes come in an *integral mode* (the covers are acyclic) and a
*Laurent mode* (their first cohomology is `M`, and its classes die on a finer cover).

The headline theorems:

- *Deck comparison.* Let `Φ` be an exact functor from `R`-modules to an abelian category, `X` a
  complex there vanishing in negative degrees, `eval : Φ(C(G; D, M)) → X` a chain map and `N` an
  integer. If `deg` is surjective, a group `W` maps onto `deg⁻¹(ℤ)`, the source conditions hold in a
  mode, and a system of lifts of `X` to termwise coinduced complexes on covers exists for that mode
  and `N`, then `Hⁱ(eval)` is an isomorphism for every `i ≤ N`. For a closed embedding into a
  profinite group the source is then `Φ` of the continuous cohomology `Hⁱ(D, M)`.
- *Integral mode.* For `D = Ẑ`, `deg` the identity, `ι : Ẑ → G` injective into a profinite group and
  `M` finite and discrete, the source conditions hold in the integral mode.
- *Laurent mode.* For the absolute Galois group `D` of a nonarchimedean local field of residue
  characteristic `p`, `deg` the unramified degree, `ι` injective into a profinite group and `M` finite
  and discrete of order prime to `p`, the source conditions hold in the Laurent mode. On the way,
  every closed subgroup of its inertia group has `ℓ`-cohomological dimension at most one for `ℓ ≠ p`.

The roadmap builds on ProfiniteCohomology (the continuous-cohomology carrier, coinduced modules and
cohomological dimension, with Tau Ceti's declarations for them), on CohomologyOfGroups, to which it
adds coinduction by a finite group in an abelian category, on SpectralSequencesAndConvergencePartII,
to which it adds the comparison of total complexes in a range of degrees, and on PadicPeriodRings for
the first cohomology of a procyclic group.

## How to read the build

Layer 1 below defines continuous cochains relative to a group action on a space and compares them
with continuous cohomology. Layer 2 defines the cover complexes, the deck action and the source
conditions. Layer 3 is homological algebra: descent data for a finite group in an abelian category
and descent of a comparison in a range of degrees. Layer 4 defines termwise coinduced complexes,
lifts and systems of lifts. Layer 5 builds the descent data of source and target. Layer 6 proves the
comparison on a cover and the deck comparison theorem. Layers 7 and 8 verify the source conditions in
the integral mode for embedded profinite integers and in the Laurent mode for local Galois groups.

## Conventions

- **Groups and maps.** Maps are composed from right to left (`gf` is `f` followed by `g`); groups act
  on the left, `ρ(xy) = ρ(x)ρ(y)`. In Lean the same actions are written with composition in diagram
  order; Mathlib's `CategoryTheory.End` multiplies as functions do.
- **Complexes.** Complexes are cochain complexes indexed by `ℤ`, with cohomology `Hⁿ` and cocycles
  `Zⁿ`; a functor is applied to a complex term by term (Mathlib
  `CategoryTheory.Functor.mapHomologicalComplex`). "Vanishes in negative degrees" means that every
  term of negative degree is a zero object.
- **Profinite integers.** `Ẑ` is Tau Ceti's `TauCeti.zHat`, written additively here with topological
  generator `1` (Tau Ceti writes it multiplicatively with generator `TauCeti.zHat.gen`). `ℤ ⊂ Ẑ`
  through `TauCeti.zHat.ofInt_injective`, with dense image by `TauCeti.zHat.denseRange_zpow_gen`;
  reduction modulo `n` is `TauCeti.zHat.toZMod`, continuous by `TauCeti.zHat.continuous_toZMod`. The
  formal source writes `Ẑ` as compatible families of residues (OAI26lib, BSD/ZHat.lean); these are
  identified with `TauCeti.zHat` by `TauCeti.zHat.existsUnique_forall_toZMod_eq` and compactness.
- **Continuous representations.** `R` is a commutative ring with the discrete topology. A continuous
  representation `M` of a topological group `D` over `R` is an object of Mathlib's `TopRep` for `D`
  over `R` whose action `(d, a) ↦ ρ(d)a` is jointly continuous on `D × M`. Mathlib's `TopRep` asks
  only that each `ρ(d)` be a continuous linear map, so the joint continuity is an extra hypothesis
  wherever it is used. These are the continuous representations of the formal source (OAI26lib,
  BSD/Common/Rep.lean): with `R` discrete, continuity of the scalar multiplication `R × M → M` is
  continuity of each multiplication by a fixed scalar.
- **Relative cochains.** `C(S; K, M)` is the complex of Layer 1; `C(G; D, M)` is the case `S = G`
  with `D` acting on the right through `ι`, `x·d = xι(d)`.
- **Levels.** A *level* is an open normal subgroup `F` of `G`; `F′ ≤ F` means `F′ ⊆ F`.
- **Modes.** A *mode* is one of the two labels *integral* and *Laurent*; the source conditions
  (§2.5), the lifts (§4.2) and the theorem (§6.3) take a mode as a parameter. In Lean a mode is an
  element of a two-element inductive type, not a proposition.
- **Statuses.** *Definitions*: the section only defines. *T1*: the route written is complete from
  the inputs on the section's lines of needs and earlier sections, and the formal source OAI26lib
  carries it out; the file named at the end of a section locates its definitions and proofs there.
  General statements (§§1.1–1.5, 7.1, 8.1, 8.2 and the sections added to other roadmaps), the
  consequences a section draws and the general forms stated beside a filed statement have their
  routes written here and are not attributed to the formal source.
- **Witnesses.** The sign of the differential is pinned in §1.1 (`δf(x₀, x₁) = f(x₁) − f(x₀)`), the
  direction of the deck action in §2.3 (a left action, checked on `S₃`), and the sign of the first
  cohomology in §1.4 (checked on `ℤ/3`).
- **Citations of other roadmaps.** A section of another roadmap is cited by its full name and its
  sign (`CohomologyOfGroups §1.4`). The sections this roadmap adds to CohomologyOfGroups and
  SpectralSequencesAndConvergencePartII are stated under Exact supplier contracts below; the lines
  of needs cite them by their layer and title, and the Dependencies paragraphs by their number.
- **Universes.** Statements are universe polymorphic in `D`, `G`, `W`, the coefficients and the
  abelian category; the formal source works in `Type` and `ModuleCat.{0} R`.

## Layer 1: continuous cochains relative to a group action

This layer is general: a group `K` carrying a topology acts on the right on a topological space `S`,
and the continuous `K`-equivariant cochains on `S` form a complex. When `S` retracts equivariantly
onto `K` they compute the continuous cohomology of `K`; in degree zero they compute the invariants
with no hypothesis at all. The cover complexes of Layer 2 are instances, and Layer 8 reads their
cohomology through §§1.3 and 1.4.

### 1.1 Relative homogeneous cochains

Let `K` be a group carrying a topology, `S` a topological space with a right action of `K`, and `M`
an object of Mathlib's `TopRep` for `K` over `R`. No continuity of the group operations of `K` or of
the action on `S` is assumed in this section. Define the complex `C(S; K, M)`: it is zero in negative
degrees, and in degree `n ≥ 0` it is the `R`-module of continuous maps `f : Sⁿ⁺¹ → M` with
`f(x·k) = ρ(k)⁻¹ f(x)` for all `k ∈ K`, where `x·k = (x₀k, …, xₙk)`; the differential is
`δf = Σ_(j=0..n+1) (−1)ʲ f ∘ ∂ⱼ`, where `∂ⱼ` omits the coordinate `j`. Prove that `δ` preserves the
equivariance and that `δδ = 0`. (OAI26lib, BSD/Common/CRep/Ambient.lean; P3/Deck/Defs.lean.)

- *Functoriality.* A continuous `K`-equivariant map `a : S → S′` induces a chain map
  `a* : C(S′; K, M) → C(S; K, M)`, `f ↦ f ∘ aⁿ⁺¹`, with `(ab)* = b*a*` and `id* = id`. For a subgroup
  `K′ ≤ K`, with the restricted action on `S` and on `M`, `C(S; K, M)` is a subcomplex of
  `C(S; K′, M)`. A `K`-equivariant continuous `R`-linear map `M → M′` induces a chain map.
- *Degree zero.* For every nonempty `S`, the `0`-cocycles are the constant functions with value in
  `M^K`, so `H⁰(C(S; K, M)) ≅ M^K` (the complex vanishing in negative degrees). A `0`-cocycle has
  `f(x₁) = f(x₀)`, so is constant, and a constant `c` is equivariant exactly when `K` fixes `c`. For
  `S = K` with the discrete topology, Mathlib's `groupCohomology.H0Iso` is the corresponding
  statement on inhomogeneous cochains.

Status: definitions; the degree-zero clause is drawn here.

*Needs:* Mathlib `TopRep`, `Subgroup`, `ContinuousMap`.

**Checks.**

- *The sign of the differential.* In degree `0`, `δf(x₀, x₁) = f(x₁) − f(x₀)`: the term `j = 0` omits
  `x₀`. The opposite convention `f(x₀) − f(x₁)` changes every cocycle condition of §1.4 by a sign.
- *Nonemptiness is needed in degree zero.* For `S` empty every term is the zero module (there is one
  map out of the empty set), so `H⁰ = 0`, while `M^K = M ≠ 0` for trivial `K` and `M = ℤ`.
- *Right, not left, equivariance.* Let `S = S₃` with the right action of `H = {e, (12)}` by
  multiplication and `M = ℤ` with trivial action. The indicator of the left coset
  `(13)H = {(13), (123)}` is a `0`-cochain. The left-equivariant variant `f(h·x) = f(x)` would ask
  constancy on the right coset `H(13) = {(13), (132)}`, which this indicator violates.

### 1.2 Homotopy invariance along a retraction

Let `K`, `S`, `S′` and `M` be as in §1.1, and `a, b : S → S′` continuous `K`-equivariant maps. For
`f ∈ C(S′; K, M)` of degree `n ≥ 1` put
`(hf)(x₀, …, xₙ₋₁) = Σ_(j=0..n−1) (−1)ʲ f(a x₀, …, a xⱼ, b xⱼ, …, b xₙ₋₁)` and `h = 0` in degree `0`.
Prove that `h` maps `C(S′; K, M)` into `C(S; K, M)` (equivariance of `a` and `b`) and that
`δh + hδ = b* − a*`. Deduce: if `i : S → S′` and `r : S′ → S` are continuous `K`-equivariant maps with
`ri = id`, then `i*` is a chain homotopy equivalence with homotopy inverse `r*`, since `i*r* = id`
and the prism for `a = ir`, `b = id` is a homotopy from `r*i*` to the identity. The filed form is the
case `S = K`, with `K` acting on itself by right multiplication, for `K` a topological group and `M`
with jointly continuous action: given continuous equivariant `i : K → S′` and `r : S′ → K` with
`ri = id`, `i*` is a chain homotopy equivalence with inverse `r*`. The prism is Tau Ceti's
`TauCeti.AlexanderSpanier.prism` on all functions on tuples, restricted here to continuous
equivariant cochains.

Status: drawn here (general statement).

*Needs:* §1.1; Tau Ceti `TauCeti.AlexanderSpanier.prism`.

**Checks.**

- *Degree one.* For `f` of degree `1`, `(hf)(x₀) = f(ax₀, bx₀)`, and a direct expansion gives
  `(δhf + hδf)(x₀, x₁) = f(bx₀, bx₁) − f(ax₀, ax₁)`; the six cross terms cancel in pairs.
- *The retraction is needed.* For `S′` a point with `K = ℤ/2` acting trivially there is no
  equivariant `r : S′ → K` (it would need `r(pt) = r(pt)k` for every `k`). The complex
  `C(pt; ℤ/2, 𝔽₂)` is `𝔽₂ →0 𝔽₂ →1 𝔽₂ →0 ⋯`, with `H¹ = 0`, while `H¹(ℤ/2, 𝔽₂) = 𝔽₂`.

### 1.3 Comparison with continuous cohomology

Let `K` be a locally compact topological group, `M` a continuous representation of `K` over `R` (joint
continuity as in Conventions), and `S` a right `K`-space with continuous equivariant maps
`i : K → S` and `r : S → K` with `ri = id`. Prove that for every `n` the cohomology
`Hⁿ(C(S; K, M))` is isomorphic to the underlying `R`-module of Mathlib's
`continuousCohomology n M`, naturally in `M`. Route: §1.2 identifies `Hⁿ(C(S; K, M))` with
`Hⁿ(C(K; K, M))` through `i*`; inverting coordinates, `F(x) = f(x⁻¹)`, identifies `C(K; K, M)` with the
continuous left-homogeneous cochains `F(kx) = ρ(k)F(x)` on `Kⁿ⁺¹`; their values at partial products
`(1, g₁, g₁g₂, …)` are the continuous inhomogeneous cochains on `Kⁿ`, and for locally compact `K`
Tau Ceti's `TopRep.homogeneousCochainsLinearEquiv`, `TopRep.continuousInhomogeneousCochainsIso` and
`TopRep.continuousInhomogeneousCochainsHomologyIso` identify these with Mathlib's
`TopRep.homogeneousCochains` and their cohomology (the exponential law of Fust2022, Lemma 2.1).
Instances:

- *Closed subgroups of profinite groups.* For `K` a closed subgroup of a profinite group `S` and `i`
  the inclusion, a retraction is `r(g) = w(g⁻¹)⁻¹`, where `w` is the continuous cocycle of Tau Ceti's
  `TauCeti.exists_continuous_rightCosetFactorization` (so `r(gk) = r(g)k` and `r(1) = 1`).
- *Closed embeddings.* For a compact group `D`, a continuous injective homomorphism `ι : D → G` into
  a profinite group and a continuous representation `M` of `D`, `Hⁿ(C(G; D, M)) ≅ Hⁿ(D, M)` in every
  degree: `ι` is a closed embedding and the previous instance applies to `ι(D)`.

Two constructions in the library and in other roadmaps are special cases, cited here for comparison
and not used by the route. For `K` closed in a profinite `S` and `M` smooth and discrete,
`F(x)(h) = f((hx)⁻¹)` identifies `C(S; K, M)` with the homogeneous cochains of `S` valued in the module
coinduced from `K`, and turns `i*` followed by the inversion of coordinates into the Shapiro map, so
that the isomorphism is Shapiro's lemma in every degree (ProfiniteCohomology §10.4, Tau Ceti
`TauCeti.ContinuousCohomology.quasiIso_shapiroCochainMapTopRep`); for a locally compact group `S`
Tau Ceti's `TauCeti.ContinuousCohomology.coindShapiroHomotopyEquivOfEquivariantMap` is the homotopy
equivalence on coinduced-valued cochains. IntegralIwasawaTheory §2.4a constructs the complex
`C(G; H, A)`, with the action of lifts, for a closed normal subgroup `H` with quotient `ℤ_ℓ` and
discrete `ℓ`-primary `A`. The statement here adds topological coefficients, coefficients that need not
extend to `S`, arbitrary spaces with a retraction, the homotopy inverse and the action of §1.5.

Status: drawn here (general statement).

*Needs:* §§1.1 and 1.2; Mathlib `continuousCohomology`, `TopRep.homogeneousCochains`; Tau Ceti
`TopRep.homogeneousCochainsLinearEquiv`, `TopRep.continuousInhomogeneousCochainsIso`,
`TopRep.continuousInhomogeneousCochainsHomologyIso`,
`TauCeti.exists_continuous_rightCosetFactorization`.

**Checks.**

- For `K = S = Ẑ` and `M = ℤ/m` with trivial action, `H¹(C(Ẑ; Ẑ, ℤ/m))` consists of the classes of
  `f(x₀, x₁) = χ(x₁ − x₀)` for continuous `χ : Ẑ → ℤ/m`, a group `ℤ/m`, which is
  `Hom_cont(Ẑ, ℤ/m) = H¹(Ẑ, ℤ/m)`; the point example of §1.2 shows that without the retraction the
  cochains on `S` compute something else.
- For `K = S` with `i = r = id` the isomorphism is the identification of homogeneous cochains with
  Mathlib's, with no homotopy needed.

### 1.4 First cohomology by crossed homomorphisms

Let `K` be a topological group, `M` a continuous representation of `K` over `R`, and `S` a right
`K`-space with continuous equivariant maps `i : K → S` and `r : S → K`, `ri = id` (local compactness is
not needed here). Prove: a `1`-cocycle `f ∈ C(S; K, M)` gives the continuous
crossed homomorphism `c_f(k) = f(i(1), i(k⁻¹))`, with `c_f(kl) = c_f(k) + ρ(k)c_f(l)`; coboundaries give
the principal ones `k ↦ ρ(k)m − m`; and `f ↦ c_f` induces an isomorphism from `H¹(C(S; K, M))` to
continuous crossed homomorphisms modulo principal ones. When `K` acts trivially on `M`, `c_f` is a
continuous homomorphism and `k ↦ f(i(1), i(k))` is its negative, which identifies
`H¹(C(S; K, M))` with `Hom_cont(K, M)`. For discrete `M` and `S = K` this agrees with the degree-one
comparison of ProfiniteCohomology §3.2 (Tau Ceti `TauCeti.ContCohomology.cochainEquiv1` and
`TauCeti.ContCohomology.explicitH1AddEquivContinuousCohomology`). Route: apply the cocycle identity
to `(1, k⁻¹, l⁻¹k⁻¹)` and equivariance to `f(k⁻¹, l⁻¹k⁻¹) = ρ(k)f(1, l⁻¹)`; on `S = K` a cocycle with
`c_f = 0` is `δ` of the `0`-cochain `x ↦ f(1, x)`, and a continuous crossed homomorphism `c` is `c_f` for
`f(x₀, x₁) = ρ(x₀)⁻¹c(x₀x₁⁻¹)`, continuous by joint continuity; §1.2 transports both to `S`.

Status: drawn here (general statement); Layer 8 uses it for trivial action.

*Needs:* §§1.1–1.3; ProfiniteCohomology §3.2; Tau Ceti `TauCeti.ContCohomology.cochainEquiv1`,
`TauCeti.ContCohomology.explicitH1AddEquivContinuousCohomology`.

**Checks.**

- *The sign.* For `K = S = ℤ/3`, `M = 𝔽₃` trivial and `f(x₀, x₁) = x₁ − x₀`, the homomorphism
  `k ↦ f(0, k)` sends `1` to `1`, while the crossed homomorphism `c_f(k) = f(0, −k)` sends `1` to `2`;
  a convention without the inverse would identify the class with its negative.
- For `K` trivial every crossed homomorphism is zero, matching `H¹ = 0` from §1.3 (`S` retracts onto a
  point).

### 1.5 The action of the normalizer

Let `S` be a topological group, `K` a subgroup with `i` the inclusion, `r : S → K` as in §1.3, and
`L` a subgroup of the normalizer of `K` in `S` containing `K`, with the action of `K` on `M`
extended to an action of `L` by continuous linear maps. For `d ∈ L` the map
`(d·f)(x) = ρ(d)f(x·d)` is a chain endomorphism of `C(S; K, M)`; `d·(e·f) = (de)·f`; and `d ∈ K` acts as
the identity (equivariance). Prove that, under the isomorphism of §1.3 (for `K` locally compact),
`d·` corresponds on `Hⁿ(K, M)` to conjugation by `d` with coefficient action, the map
`ContinuousCohomology.resMap` of the compatible pair `k ↦ d⁻¹kd`, `m ↦ ρ(d)m` (on cochains of `K`,
`g ↦ ρ(d)g(d⁻¹(−)d)` coordinatewise; Mathlib `ContinuousCohomology.cochainsResMap`), so that the action
on cohomology factors through `L/K`. Route: apply `ρ(d)` to the prism of §1.2 for the two maps
`k ↦ kd` and `k ↦ d⁻¹kd` from `K` to `S`, both equivariant when `K` acts on the target through
`u ↦ d⁻¹ud`; for `d ∈ K` with `S = K` and `i = id` the prism relates the identity to conjugation by
`d`, which is the identity on cohomology (Tau Ceti `TauCeti.ContinuousCohomology.map_eq_id_of_inner`).

Status: drawn here (general statement).

*Needs:* §§1.1–1.3; Mathlib `ContinuousCohomology.cochainsResMap`, `ContinuousCohomology.resMap`;
Tau Ceti `TauCeti.ContinuousCohomology.map_eq_id_of_inner`.

**Checks.**

- For `S = L = S₃`, `K = A₃` and `M = 𝔽₃` with trivial action, a transposition `d` acts on
  `H¹ ≅ Hom(A₃, 𝔽₃) ≅ 𝔽₃` by `−1`, since `d⁻¹σd = σ⁻¹` for a generator `σ` of `A₃`; this is the
  action CohomologyOfGroups records for `S₃` and `A₃`. An action that forgot the conjugation would
  be trivial.

### Examples

For `K = S = Ẑ` and trivial `ℤ/m`, §§1.3 and 1.4 give `H⁰ = H¹ = ℤ/m` and `Hⁿ = 0` for `n ≥ 2` (the
last by Tau Ceti's `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` in degree
`2` and `TauCeti.zHat.cohomologicalDimensionAt_eq_one` above).

### Dependencies

1.1 needs Mathlib only; 1.2 needs 1.1 and Tau Ceti's prism; 1.3 needs 1.1, 1.2, Mathlib's continuous
cohomology and Tau Ceti's inhomogeneous comparison and continuous sections; 1.4 needs 1.1–1.3 and
ProfiniteCohomology §3.2; 1.5 needs 1.1–1.3 and Tau Ceti's inner conjugation.

## Layer 2: cover cochains, the deck action and the source conditions

In Layers 2 to 6, `D` and `G` are topological groups, `ι : D → G` and `deg : D → Ẑ` are continuous
homomorphisms, and `M` is a continuous representation of `D` over `R`. Sections 2.1, 2.2 and 2.4 use
only that `D` and `G` are groups carrying topologies, with §1.1 read in that generality; continuity of
the group operations is first used for the deck action (§2.3).

### 2.1 Levels, the subgroups K_F and coefficients factoring through a level

For a level `F` put `K_F = ker(deg) ∩ ι⁻¹(F)`. Prove that `K_F` is a normal subgroup of `D` and that
`K_(F′) ⊆ K_F` for `F′ ≤ F`. Say that `M` *factors through the quotient at* `F` if `ρ(d) = 1` whenever
`ι(d) ∈ F`, that is `ι⁻¹(F) ⊆ ker ρ`. Prove that then `ρ` descends to `D/ι⁻¹(F)` (Mathlib
`QuotientGroup.lift`) and is the inflation of the descended representation, that every smaller level
has the same property, and that `K_F` acts trivially on `M`. (OAI26lib, P3/Deck/Defs.lean.)

Status: definitions; T1 for the normality and monotonicity of `K_F` and the monotonicity of the
factoring property; the descent of `ρ` is drawn here.

*Needs:* Mathlib `QuotientGroup.lift`, `Subgroup.Normal`, `OpenNormalSubgroup`.

**Checks.**

- For `D = G = C₂`, `ι = id`, `deg` trivial (every continuous homomorphism from a finite group to `Ẑ`
  is trivial) and `M = ℤ` with the sign action, the level `F = C₂` gives `K_F = C₂`, and `M` does not
  factor through the quotient at `F`; the level `F = 1` gives `K_F = 1` and `M` factors.

### 2.2 Cover cochains, inclusion and restriction

For a level `F`, the *cover complex* is `Cov_F = C(G; K_F, M)`, for the restrictions of `ι` and of `M`
to `K_F`. The inclusions `C(G; D, M) ⊆ Cov_F` and `Cov_F ⊆ Cov_(F′)` for `F′ ≤ F` (§1.1, restriction of
equivariance) are chain maps, written `inc` and `res`. Prove `res ∘ inc = inc`, `res ∘ res = res` and
that `Cov_F` vanishes in negative degrees. (OAI26lib, P3/Deck/Defs.lean.)

Status: definitions.

*Needs:* §§1.1 and 2.1.

### 2.3 The deck action

Assume now that `D` and `G` are topological groups. The *deck action* of `d ∈ D` on `Cov_F` is
`(d·f)(x) = ρ(d)f(x·ι(d))`. Prove:

- `d·` maps `Cov_F` to itself: for `k ∈ K_F`, normality gives
  `(d·f)(x·ι(k)) = ρ(d)f(x·ι(d)·ι(d⁻¹kd)) = ρ(k)⁻¹(d·f)(x)`;
- each `d·` is an `R`-linear chain endomorphism, `(de)·f = d·(e·f)`, `1·f = f`, and the action commutes
  with `res`;
- with `V` the module of continuous maps `Gⁿ⁺¹ → M` under the same formula, `Cov_Fⁿ = V^(K_F)` and
  `C(G; D, M)ⁿ = V^D`; so `K_F` acts trivially on `Cov_F`, `D` acts through `D/K_F`, and the
  `D`-fixed cochains of `Cov_F` are exactly the image of `inc` (transitivity of invariants for the
  normal subgroup `K_F`: Tau Ceti `FixedPoints.subgroup_quotient_map_subtype`, Mathlib
  `Rep.quotientToInvariants`).

(OAI26lib, P3/Deck/Defs.lean; P3/Deck/Source.lean, the closing step of the source lemma, which needs
neither compactness of `D` nor Hausdorffness of `M`.) Status: definitions; T1 for the action laws and
for the `D`-fixed cochains; the identifications with `V^(K_F)` and `V^D` and the commutation with
`res` are drawn here.

*Needs:* §2.2; Tau Ceti `FixedPoints.subgroup_quotient_map_subtype`; Mathlib `Rep.quotientToInvariants`.

**Checks.**

- *A left action.* Take `D = G = S₃`, `ι = id`, `deg` trivial, `M = ℤ` trivial and `F = 1`, so
  `Cov_F⁰` is all functions `S₃ → ℤ`. With `d = (12)` and `e = (23)`, `e·δ₁ = δ_(e⁻¹)` and
  `d·(e·δ₁) = δ_((de)⁻¹) = (de)·δ₁`, with `de = (123)`. The variant `(d·f)(x) = f(x·ι(d)⁻¹)` sends
  `δ₁` under `d·(e·−)` to `δ_(ed)`, not `δ_(de)`, so it is a right action.

### 2.4 Constants and the zeroth cohomology of covers

Let `M` factor through the quotient at `F`. Define `const : M → Cov_F⁰`, sending `a` to the constant
function with value `a` (equivariant because `K_F` acts trivially, §2.1). Prove: `const` is `R`-linear;
`res ∘ const = const`; `d·const(a) = const(a)` whenever `ρ(d) = 1`; and `const` is an isomorphism of
`M` onto `Z⁰(Cov_F) = H⁰(Cov_F)`, by the degree-zero clause of §1.1 with `S = G` and `K = K_F` (`G` is
nonempty). (OAI26lib, P3/Deck/Compare.lean, the lemmas on constants.) Status: definitions; T1.

*Needs:* §§1.1, 2.1 and 2.2.

**Checks.**

- In the example of §2.1 with `F = C₂`, `H⁰(Cov_F) = M^(C₂) = 0` for the sign action, while `M = ℤ`:
  without the factoring hypothesis `const` is not even defined.

### 2.5 The source conditions in the two modes

In the setting of §2.3 and for a mode, the *source conditions* hold if, for every level `F` through
whose quotient `M` factors:

- **(S1)** `Hⁿ(Cov_F) = 0` for all `n ≥ 1` in the integral mode, and for all `n ≥ 2` in the Laurent
  mode;
- **(S2)** in the Laurent mode, there are an `R`-linear map `z : M → Z¹(Cov_F)` inducing an isomorphism
  of `M` onto `H¹(Cov_F)`, a level `F′ ≤ F`, an `R`-linear map `y : M → Cov_(F′)⁰` and an element
  `k ∈ K_F` such that, for all `a ∈ M`, `δ(y(a)) = res(z(a))` and `k·y(a) − y(a) = const(a)` in
  `Cov_(F′)⁰`;
- **(S3)** for every `φ ∈ D` with `deg φ = 1`, every `n ≥ 0` and every `x ∈ Cov_Fⁿ` fixed by `ker(deg)`,
  there is `y ∈ Cov_Fⁿ` fixed by `ker(deg)` with `φ·y − y = x`.

(S2) and (S3) are conditions on cochains, not only on classes: (S2) says that the classes of
`H¹(Cov_F)` die on a finer cover, with primitives that one element of `K_F` translates by the
constants. In the integral mode nothing is asked beyond (S1) and (S3). (OAI26lib, P3/Deck/Defs.lean,
the structure of source conditions.) Status: definitions.

*Needs:* §§2.2–2.4.

**Checks.**

- *The two modes differ.* For the absolute Galois group `D` of `ℚ_p`, `deg` the unramified degree,
  `ι` injective into a profinite group and `M = ℤ/ℓ` with `ℓ ≠ p`, §§1.3 and 1.4 give
  `H¹(Cov_F) ≅ Hom_cont(K_F, ℤ/ℓ) ≅ ℤ/ℓ` (§8.3), so (S1) of the integral mode fails at `n = 1`, while
  the Laurent mode holds (§8.4).
- For `M = 0` every condition holds with `z = 0`, `y = 0` and any `k`.

### Examples

For `D = Ẑ`, `deg` the identity and `ι` injective, `K_F` is trivial for every level, `Cov_F` is the
complex of all continuous cochains on `G`, and the deck action is right translation twisted by `ρ`.

### Dependencies

2.1 needs Mathlib; 2.2 needs 1.1 and 2.1; 2.3 needs 2.2 and the invariants declarations; 2.4 needs
1.1, 2.1 and 2.2; 2.5 needs 2.2–2.4.

## Layer 3: descent data for a finite group in an abelian category

This layer is homological algebra and uses nothing from Layers 1 and 2. Start with a group `J` and
a category `𝒜`.

### 3.1 Descent data, cuts and stages

*Descent data* on an object `A` over an object `B` are an action `ρ` of `J` on `A`, an endomorphism
`φ` of `A` such that for every `j ∈ J` there is `k ∈ J` with `ρ(j)φ = φρ(k)`, and a map `i : B → A`. A
map `f : T → A` is *fixed* if `ρ(j)f = f` for all `j`; then `φf` is fixed. An additive functor carries
descent data to descent data, and a complex of descent data (all maps chain maps) gives descent data
in each degree.

From here on `J` is finite and `𝒜` is abelian. A *cut* is an endomorphism `t` of `A` with
`Σ_j ρ(j)tρ(j)⁻¹ = 1` and `tρ(j)t = 0` for `j ≠ 1`; by CohomologyOfGroups §1.6 it is idempotent and
exhibits `A` as coinduced from `im t` at the trivial subgroup, with `t` the projection onto the summand
at `1`. A *stage* for a cut `t` is a fixed monomorphism `a : U → A` with a map `p : A → U` such that
`ap = (Σ_j ρ(j))t`. Prove: every cut has a stage (the image of the norm `Σ_j ρ(j)`, with `p` induced by
the norm after `t`); in any stage `apf = f` for every fixed `f`, so `U` represents the fixed maps
(the fixed part `A^J`) and `pa = 1`. (OAI26lib, P3/Datum.lean.) Status: definitions; T1.

*Needs:* CohomologyOfGroups Layer 1 (its section on split coinduction in an abelian category);
Mathlib `CategoryTheory.Limits.image`, `CategoryTheory.Preadditive`.

**Checks.**

- For `J = C₂` swapping the summands of `A = B ⊕ B`, the projection `t` onto the first summand is a
  cut: `t + σtσ⁻¹ = 1` and `tσt = 0`. The stage is the diagonal, the image of `1 + σ`.
- For `J = C₂` acting trivially on `A ≠ 0` there is no cut: the identities give `2t = 1` and `t² = 0`,
  so `1 = 4t² = 0`. A cut therefore forces coinduction from the trivial subgroup.

### 3.2 Good data and the criterion for goodness

The data are *good* if `i` is fixed and there is a stage `(U, a, p)` with
`0 → B → U → U → 0` short exact through `pi` and `pφa − 1`. Prove the criterion: if a cut exists, `i`
is a fixed monomorphism with `φi = i`, every fixed `f : T → A` is `φg − g` for some fixed `g : T → A`,
and every fixed `f : T → A` with `φf = f` factors through `i`, then the data are good. Route: `pi` is
monic as `a(pi) = i`; the composite vanishes as `φi = i`; factoring makes `pi` a kernel of
`pφa − 1` (Mathlib `CategoryTheory.Limits.KernelFork.IsLimit.ofι`); solving `a = φg − g` gives a
section `pg` of `pφa − 1` (Mathlib `CategoryTheory.SplitEpi`), so the sequence is short exact (Mathlib
`CategoryTheory.ShortComplex.ShortExact`). For modules it suffices to solve and factor on fixed
elements. An additive functor between abelian categories that preserves finite limits and finite
colimits (Mathlib `CategoryTheory.Limits.PreservesFiniteLimits`,
`CategoryTheory.Limits.PreservesFiniteColimits`) carries good data to good data: it keeps the cut
identities, monomorphisms and short exact sequences (Mathlib
`CategoryTheory.ShortComplex.ShortExact.map`). Data with `A = 0` and `B = 0` are good (the zero cut).
(OAI26lib, P3/Datum.lean.) Status: definitions; T1.

*Needs:* §3.1; Mathlib `CategoryTheory.Limits.KernelFork.IsLimit.ofι`, `CategoryTheory.SplitEpi`,
`CategoryTheory.ShortComplex.ShortExact`, `CategoryTheory.ShortComplex.ShortExact.map`,
`CategoryTheory.Limits.PreservesFiniteLimits`, `CategoryTheory.Limits.PreservesFiniteColimits`.

**Checks.**

- For `J` trivial, `A = ∏_ℤ B` with `φ` the shift `(φg)ₙ = gₙ₊₁` and `i` the diagonal, the data are good:
  `φ − 1` is onto, with section `σ(h)ₙ = Σ_(0≤m<n) hₘ` for `n ≥ 0` and `−Σ_(n≤m<0) hₘ` for `n < 0`, and
  kernel the diagonal. For `A = ∏_(ℤ/n) B` with the cyclic shift the image of `φ − 1` is the tuples
  with sum zero, so the data are not good: the infinite cyclic quotient of §5.4 matters.

### 3.3 Descent in a range of degrees

Let `X` and `Y` be complexes in `𝒜` vanishing in negative degrees, with descent data `(ρ, φ, i)` on `X`
over a complex `A` and `(ρ′, φ′, i′)` on `Y` over a complex `B`, all maps chain maps, good in every
degree. Let `f : X → Y` and `g : A → B` be chain maps with `fρ(j) = ρ′(j)f` for all `j`, `fφ = φ′f` and
`fi = i′g`, and let `N` be an integer. Prove: if `Hⁿ(f)` is an isomorphism for all `n ≤ N`, then
`Hⁿ(g)` is an isomorphism for all `n ≤ N`. Route: in each degree take the fixed part from a stage given
by goodness, and restrict the differentials, `i`, `φ − 1` and `f`: this gives complexes `X^J`, `Y^J`
vanishing in negative degrees, chain maps `A → X^J` and `X^J → X^J` forming a short exact sequence in
each degree, likewise for `Y`, and `f^J` compatible with both. The `J`-cochain double complexes of `X`
and `Y` (CohomologyOfGroups §1.6, whose module case is the bicomplex of CohomologyOfGroups §2.1) have
rows that are finite products of copies of `X` and `Y`, indexed by `J^q`, so `f` induces isomorphisms
on row cohomology through `N`; by split coinduction their columns resolve `X^J` and `Y^J`; the
comparison in a range (SpectralSequencesAndConvergencePartII §1.6) gives `Hⁿ(f^J)` through `N`.
Compare again the two-row double complexes of the differences `φ − 1`, which resolve `A` and `B` by
goodness, with rows and columns exchanged; this gives `g`. (OAI26lib, P3/Datum/Descent.lean,
P3/Datum/Nerve.lean, P3/Total/Total.lean, P3/Pair/Pair.lean.) Status: T1, resting on the two sections
added to CohomologyOfGroups and SpectralSequencesAndConvergencePartII.

*Needs:* §§3.1 and 3.2; CohomologyOfGroups Layer 1 (its section on split coinduction in an abelian
category); SpectralSequencesAndConvergencePartII Layer 1 (its section on comparison of totals in a
range of degrees); Mathlib `HomologicalComplex₂.total`.

**Checks.**

- *The range cannot be extended.* In `R`-modules, take `J` trivial, `X = ∏_ℤ A` and `Y = ∏_ℤ B`
  termwise with the shift and the diagonals (good by §3.2), and `f` the product of copies of a chain
  map `g : A → B` that is an isomorphism on `Hⁿ` exactly for `n ≤ N`. Products are exact, so
  `Hⁿ(f) = ∏ Hⁿ(g)` is an isomorphism exactly for `n ≤ N`, and no conclusion in degree `N + 1` is
  possible.
- For `N < 0` the statement is empty of content: every term in negative degrees is zero on both
  sides.

### Examples

The data of §5.3 and §5.4 are the instances: `J` is the finite inertia group `J_F`, `φ` a Frobenius
element, `X = Φ(Cov_F)` over `Φ(C(G; D, M))` and `Y` over the target `X` of a lift.

### Dependencies

3.1 needs CohomologyOfGroups §1.6; 3.2 needs 3.1 and the Mathlib exactness declarations; 3.3 needs
3.1, 3.2, CohomologyOfGroups §1.6 and SpectralSequencesAndConvergencePartII §1.6.

## Layer 4: termwise coinduced complexes, lifts and systems of lifts

### 4.1 Coinduction coordinates

Let `W` be a group, `H ≤ W`, `u : A → Y` a map in a category, and `ρ(x)`, `x ∈ W`, endomorphisms of `Y`.
*Coinduction coordinates* for these data are a map `p : Y → A` with `pu = 1` such that the maps
`c_x = pρ(x)` are jointly monic and every family `z_x : T → A` with `z_(kx) = z_x` for `k ∈ H` has the
form `c_x g` for some `g : T → Y`. Prove: when `ρ` is an action trivial on `H`, `c_(kx) = c_x` for
`k ∈ H` and `c_x ρ(y) = c_(xy)`, and the condition says that the `c_x`, one per coset `Hx`, are the
projections of a product of copies of `A` indexed by `H∖W` (Mathlib
`CategoryTheory.Limits.Fan.IsLimit.mk`), `W` acting by right translation of the index; so `Y` is
coinduced from the trivial `H`-object `A` (for modules Mathlib's `Representation.coind`, a product over
right cosets by Tau Ceti's `TauCeti.Rep.coindSubtypeEquivPi`). If moreover `ρ(x)u = u` for all `x`,
then `u` is the diagonal, since `c_x u = pu = 1`. In an abelian category `A = 0` forces `Y = 0`.
(OAI26lib, P3/Deck/Defs.lean.) Status: definitions; the consequences are drawn here.

*Needs:* Mathlib `CategoryTheory.Limits.Fan.IsLimit.mk`, `Representation.coind`; Tau Ceti
`TauCeti.Rep.coindSubtypeEquivPi`.

**Checks.**

- For `W = ℤ`, `H = 0` and `Y = ∏_ℤ A` with `ρ(1)` the shift, `p` the projection at `0` gives
  coordinates and `u` the diagonal. For `H = W` and `ρ` trivial the only coordinate is `p`, which is
  then monic with `pu = 1`, so `u` is an isomorphism.

### 4.2 Lifts at a level

In the setting of §2.3, let also be given a group `W` with a homomorphism `w : W → D`, an abelian
category `𝒜` with an additive functor `Φ` from `R`-modules to `𝒜`, a mode, an integer `N`, a complex `X`
in `𝒜` and a chain map `eval : Φ(C(G; D, M)) → X`. Let `F` be a level through whose quotient `M`
factors. A *lift at* `F` consists of a complex `Y` in `𝒜` with an action `ρ` of `W` by chain maps,
trivial on `w⁻¹(K_F)`, and chain maps `u : X → Y` and `c : Φ(Cov_F) → Y`, such that:

- **(L1)** `ρ(x)u = u` for all `x ∈ W`, and in every degree `n` the maps `uⁿ` and `ρ(x)ⁿ` admit
  coinduction coordinates (§4.1) for `H = w⁻¹(K_F)`;
- **(L2)** `cΦ(inc) = u ∘ eval`, and `cΦ(w(x)·) = ρ(x)c` for all `x ∈ W`;
- **(L3)** `c⁰Φ(const) : Φ(M) → Y⁰` is an isomorphism of `Φ(M)` onto `Z⁰(Y)` followed by the inclusion;
- **(L4)** `Hⁿ(Y) = 0` for `1 ≤ n ≤ N`, except `n = 1` in the Laurent mode;
- **(L5)** in the Laurent mode with `N ≥ 1`, every monomorphism `Φ(M) → H¹(Y)` is an isomorphism.

Prove the length form of (L5): it holds when `Φ(M)` has finite length and `length H¹(Y) ≤ length Φ(M)`,
since for a monomorphism `e` Tau Ceti's `CategoryTheory.length_eq_add_length_cokernel` gives
`length H¹(Y) = length Φ(M) + length coker e`, so the lengths are equal and finite, and
`CategoryTheory.isIso_of_mono_of_length_eq` makes `e` an isomorphism. By (L1) and §4.1, `Y` vanishes
in every degree where `X` does. (OAI26lib, P3/Deck/Defs.lean; P3/Deck/Compare.lean.) Status:
definitions; the length form and the vanishing are drawn here.

*Needs:* §§2.2–2.4 and 4.1; Tau Ceti `CategoryTheory.length`,
`CategoryTheory.length_eq_add_length_cokernel`, `CategoryTheory.isIso_of_mono_of_length_eq`.

**Checks.**

- *The length bound is needed.* A monomorphism `ℤ/ℓ → (ℤ/ℓ)²` is not an isomorphism: with
  `length H¹(Y) = 2 > 1 = length Φ(M)` the length form does not apply, and (L5) would fail.

### 4.3 Refinements and systems of lifts

A lift `L = (Y, ρ, u, c)` at `F` *has refinements* if for every level `F′ ≤ F` there are a lift
`L′ = (Y′, ρ′, u′, c′)` at `F′` and a chain map `r : Y → Y′` with `rρ(x) = ρ′(x)r` for all `x ∈ W` and
`rc = c′Φ(res)`. A *system of lifts* (for the mode and `N`) is a level through whose quotient `M`
factors together with a lift at it that has refinements. No compatibility of `r` with `u` is asked.
(OAI26lib, P3/Deck/Defs.lean; P3/Deck/Compare.lean.) Status: definitions.

*Needs:* §§2.2 and 4.2.

### Examples

§6.3 ends with a system of lifts for `D = G = Ẑ`, trivial finite `M` and the two-term complex
`X = (M →0 M)`: `Yⁿ = ∏_ℤ Xⁿ` with differential `(yₙ) ↦ (yₙ₊₁ − yₙ)` in degree `0`.

### Dependencies

4.1 needs Mathlib and Tau Ceti's coinduction; 4.2 needs 2.2–2.4, 4.1 and Tau Ceti's length; 4.3 needs
2.2 and 4.2.

## Layer 5: the finite inertia quotient and the descent data of source and target

In the setting of §2.3 let `W` be a group with a homomorphism `w : W → D`, and `F` a level. In §§5.1
and 5.2, `D` and `G` need only be groups with topologies and `ι`, `deg` continuous homomorphisms.

### 5.1 The finite inertia quotient and the choices

Let `J_F` be the image of `ker(deg)` in `G/F` under `d ↦ ι(d)F`. Assume that `deg` is surjective and
that `w(W) = {d ∈ D : deg d ∈ ℤ}`. Prove: `ker(deg) ⊆ w(W)`; every `x ∈ W` has a degree `s(x) ∈ ℤ` with
`deg w(x) = s(x)`, unique because `ℤ → Ẑ` is injective (Tau Ceti `TauCeti.zHat.ofInt_injective`), and
`s` is a homomorphism; and there are `φ ∈ W` with `s(φ) = 1` and, for every `j ∈ J_F`, an element
`r_j ∈ W` with `s(r_j) = 0` and `ι(w(r_j))F = j`. As a consequence drawn here, the image of `w(W)` in
`D/K_F`, the deck group at `F` (OAI26SAC2, Definition 22.3, p. 152), is by the degree an extension of
`ℤ` by `ker(deg)/K_F`, and `d ↦ ι(d)F` maps `ker(deg)/K_F` isomorphically onto `J_F`. If `G` is compact,
`J_F` is finite, since `G/F` is (Mathlib `Subgroup.quotient_finite_of_isOpen`). (OAI26lib,
P3/Deck/Group.lean.) Status: T1.

*Needs:* §2.1; Tau Ceti `TauCeti.zHat.ofInt_injective`; Mathlib `Subgroup.quotient_finite_of_isOpen`.

**Checks.**

- For `D = G = Ẑ × ℤ/3`, `ι = id`, `deg` the projection, `F = Ẑ × 0` and `W = ℤ × ℤ/3`: `K_F` is trivial,
  `J_F ≅ ℤ/3`, and the deck group `ℤ × ℤ/3` is an extension of `ℤ` by `J_F`.
- Without surjectivity of `deg` there may be no `φ`: for `deg` with image `2Ẑ`, `s(W) ⊆ 2ℤ`.

### 5.2 Descent data induced by an action of W

Use the choices of §5.1, requiring only the stated properties of `s`, `φ` and `r_j` and
`ker(deg) ⊆ w(W)`. Let `W` act by `ρ` on an object `A` of a category, trivially on `w⁻¹(K_F)`, and let
`i : B → A`. Prove: the homomorphism `x ↦ (s(x), ι(w(x))F)` into `ℤ × G/F` has kernel `w⁻¹(K_F)` (Mathlib
`MonoidHom.ker_prod`); so `ρ(x)` depends only on `s(x)` and the class of `ι(w(x))` (Mathlib
`QuotientGroup.lift`, `QuotientGroup.quotientKerEquivRange`), every `ρ(x)` with `s(x) = 0` is some
`ρ(r_j)`, and `(j ↦ ρ(r_j), ρ(φ), i)` are descent data for `J_F` on `A` over `B` (§3.1): `ρ(r₁) = 1`,
`ρ(r_(jk)) = ρ(r_j)ρ(r_k)`, and `ρ(r_j)ρ(φ) = ρ(φ)ρ(r_k)` for `k` the class of `ι(w(φ⁻¹r_jφ))`.
(OAI26lib, P3/Deck/Group.lean.) Status: T1.

*Needs:* §§3.1 and 5.1; Mathlib `MonoidHom.ker_prod`, `QuotientGroup.lift`,
`QuotientGroup.quotientKerEquivRange`.

### 5.3 Goodness on the source

Let `D` be compact, `M` Hausdorff, `F` a level through whose quotient `M` factors, and let the source
conditions of §2.5 hold (only (S3) at `F` is used). Prove that the descent data induced by the deck
action of `W` through `w` on `Cov_F` over `C(G; D, M)`, with `i = inc`, are good in every degree, and
so are their images under every additive functor `Φ` from `R`-modules to an abelian category that
preserves finite limits and finite colimits. Route, by the criterion of §3.2 in each degree: mark one
element of `G/F` in each coset `qJ_F`; the cut keeps `f(x)` when `x₀F` is marked and is `0` otherwise
(the test is clopen and `K_F`-invariant, and translation by `ι(w(r_j))` multiplies `x₀F` by `j` on the
right, so the conjugate cuts pick disjoint pieces covering all tuples); a cochain is fixed by all `r_j`
exactly when `ker(deg)` fixes it (§5.2); `inc` is injective with `D`-fixed image (§2.3); solving is
(S3); if `ker(deg)` and `w(φ)` fix `f`, its stabilizer `S` in `D` is closed (joint continuity, `M`
Hausdorff), so `deg(S)` is compact and contains `ℤ`, which is dense (Tau Ceti
`TauCeti.zHat.denseRange_zpow_gen`), hence `S = D` and `f` lies in the image of `inc`; negative degrees
are zero. For `Φ` apply §3.2. (OAI26lib, P3/Deck/Source.lean.) Status: T1.

*Needs:* §§2.3, 2.5, 3.2 and 5.2; Tau Ceti `TauCeti.zHat.denseRange_zpow_gen`.

**Checks.**

- *Degenerate inertia.* When `J_F` is trivial (for instance `D = Ẑ`, `deg` the identity) every element
  of `G/F` is marked, the cut is the identity and the fixed part is all of `Cov_F`; goodness is then
  (S3) together with the identification of the cochains fixed by `w(φ)` with the image of `inc`.
- *The factoring step needs the closure of the stabilizer.* For `D = G = Ẑ`, `deg = id`, trivial `M`
  and a `0`-cochain `f` with `f(v + 1) = f(v)`, the stabilizer contains `ℤ`; it is closed, so it is `Ẑ`
  and `f` is constant, that is, in the image of `inc`. A discontinuous `f` constant on `ℤ` and not on
  `Ẑ` is excluded only because cochains are continuous.

### 5.4 Goodness on the target

For a lift at `F` (§4.2) and the choices of §5.1, prove that the descent data induced by `ρ` on `Y`
over `X`, with `i = u`, are good in every degree. Route: in degree `n`, by (L1) and §4.1, `Yⁿ` is a
product of copies of `Xⁿ` indexed by `Q = W/w⁻¹(K_F) ≅ w(W)/K_F`, with diagonal `uⁿ`; `J = ker(deg)/K_F ≅
J_F` is finite and normal in `Q` with `Q/J ≅ ℤ` by `s`, generated by the class of `φ`; so the section
added to CohomologyOfGroups on coinduced objects over an infinite cyclic quotient (CohomologyOfGroups
§1.7) applies: the projection onto the factors indexed by a set of coset representatives is a cut,
the `J`-fixed part is the product over `Q/J`, and `ρ(φ) − 1` on it is a split epimorphism with kernel the
diagonal. This gives solving and factoring for §3.2; `u` is a fixed monomorphism by (L1). For modules
the fixed part is Tau Ceti's `Rep.quotientToInvariantsCoindBotIso`. (OAI26lib, P3/Deck/Target.lean.)
Status: T1.

*Needs:* §§3.2, 4.1, 4.2 and 5.2; CohomologyOfGroups Layer 1 (its section on coinduced objects over an
infinite cyclic quotient); Tau Ceti `Rep.quotientToInvariantsCoindBotIso`.

### Examples

In the worked example of §6.3, `J_F` is trivial, `Q = ℤ`, and the target data are the shift on
`∏_ℤ Xⁿ` with the diagonal, good by the first Check of §3.2.

### Dependencies

5.1 needs 2.1; 5.2 needs 3.1 and 5.1; 5.3 needs 2.3, 2.5, 3.2 and 5.2; 5.4 needs 3.2, 4.1, 4.2, 5.2 and
CohomologyOfGroups §1.7.

## Layer 6: comparison on covers and the deck comparison theorem

Use the setting of §4.2.

### 6.1 Detection of degree-one classes on a finer cover

Let `L′ = (Y′, ρ′, u′, c′)` be a lift at a level `F′` through whose quotient `M` factors, `y : M → Cov_(F′)⁰`
an `R`-linear map and `x ∈ W` such that `w(x)` acts trivially on `M` and `w(x)·y(a) − y(a) = const(a)`
for all `a`. Prove: if `g : T → Φ(M)` and `v : T → Y′⁰` are maps in `𝒜` with `d(c′Φ(y)g) = dv` and
`ρ′(x)v = v`, then `g = 0`. Route: `q = c′⁰Φ(const)` is a monomorphism onto `Z⁰(Y′)` by (L3); by (L2),
`ρ′(x)q = q` and `ρ′(x)c′Φ(y) = c′Φ(y) + q`; `d` kills `c′Φ(y)g − v`, which is therefore `qb`, and applying
`ρ′(x)` gives `qg = 0`, so `g = 0`. (OAI26lib, P3/Deck/Compare.lean.) Status: T1.

*Needs:* §§2.3, 2.4 and 4.2.

### 6.2 Comparison on a cover

Suppose `Φ` preserves finite limits and finite colimits, `X⁻¹ = 0` and the source conditions hold. Let
`L = (Y, ρ, u, c)` be a lift at a level `F` through whose quotient `M` factors that has refinements,
and take the choices of §5.1 at `F` (used only in degree `1`, through `ker(deg) ⊆ w(W)`). Prove that
`Hⁱ(c) : Hⁱ(Φ(Cov_F)) → Hⁱ(Y)` is an isomorphism for all `0 ≤ i ≤ N`. Route: `Φ` commutes with cohomology
(Mathlib `CategoryTheory.ShortComplex.mapHomologyIso`). Degree `0`: `Y⁻¹ = 0` by §4.1,
`H⁰(Cov_F) = M` by §2.4, and (L3). Degrees `1 ≤ i ≤ N`, except `i = 1` in the Laurent mode: both sides
vanish by (S1) and (L4). Degree `1` in the Laurent mode with `N ≥ 1`: take `z`, `F′`, `y`, `k` from
(S2) and `x ∈ W` with `w(x) = k`, so `ρ(x) = 1` on `Y` and `k` fixes `M`; `c¹Φ(z)` factors through
`Z¹(Y)` and induces `ζ : Φ(M) → H¹(Y)`; `H¹(c)` is an isomorphism if `ζ` is, and by (L5) it suffices
that `ζ` is monic. Form the pullback `T` of `c¹Φ(z) : Φ(M) → Z¹(Y)` and `d : Y⁰ → Z¹(Y)`, with
projections `g`, `v`; `ker ζ` is the image of `g` (Mathlib
`CategoryTheory.ShortComplex.exact_iff_exact_up_to_refinements`). For a refinement `(L′, r)` at `F′`,
`d(c′Φ(y)g) = c′Φ(res z)g = r c¹Φ(z) g = d(rv)` and `ρ′(x)rv = rv`, so `g = 0` by §6.1. (OAI26lib,
P3/Deck/Compare.lean.) Status: T1.

*Needs:* §§2.4, 2.5, 4.2, 4.3, 5.1 and 6.1; Mathlib `CategoryTheory.ShortComplex.mapHomologyIso`,
`CategoryTheory.ShortComplex.exact_iff_exact_up_to_refinements`.

### 6.3 The deck comparison theorem

Let `D` and `G` be compact topological groups, `ι : D → G` and `deg : D → Ẑ` continuous homomorphisms,
and `M` a Hausdorff continuous representation of `D` over `R`. Let `W` be a group with a homomorphism
`w : W → D`, `𝒜` an abelian category, `Φ` an additive functor from `R`-modules to `𝒜` preserving finite
limits and finite colimits, `N` an integer, `X` a complex in `𝒜` with `Xⁱ = 0` for `i < 0`, and
`eval : Φ(C(G; D, M)) → X` a chain map. Fix a mode and assume:

1. `deg` is surjective;
2. `w(W) = {d ∈ D : deg d ∈ ℤ}`;
3. the source conditions of §2.5 hold;
4. there is a system of lifts (§4.3).

Then `Hⁱ(eval) : Hⁱ(Φ(C(G; D, M))) → Hⁱ(X)` is an isomorphism for every `i ≤ N`. `G` need not be
Hausdorff or totally disconnected, and `ι` need not be injective. (OAI26lib, P3/Deck/Compare.lean,
theorem compare.) Status: T1.

Route: take `F` and the lift from (4) and the choices from (1) and (2) (§5.1). The descent data for
`J_F` on `Φ(Cov_F)` over `Φ(C(G; D, M))` and on `Y` over `X` are good (§§5.3, 5.4), and both complexes
vanish in negative degrees (§4.1). By (L2), `c` commutes with `ρ(r_j)` and `ρ(φ)` and
`cΦ(inc) = u ∘ eval`. `Hⁱ(c)` is an isomorphism for `i < 0` trivially and for `0 ≤ i ≤ N` by §6.2.
Apply §3.3 with `f = c` and `g = eval`.

Consequences drawn here: `Hⁱ(Φ(C(G; D, M))) ≅ Φ(Hⁱ(C(G; D, M)))` canonically, `Φ` being exact (Mathlib
`CategoryTheory.ShortComplex.mapHomologyIso` in each degree); for `N < 0` both sides vanish in the
range; in the Laurent mode with `N ≤ 0` the route does not use (L5), which enters only in degree `1`.

*Needs:* §§3.3, 5.1, 5.3, 5.4 and 6.2; Mathlib `CategoryTheory.ShortComplex.mapHomologyIso`.

**Checks.**

- *The hypotheses can be met: the integral mode for `Ẑ`.* Take `D = G = Ẑ`, `ι = deg = id`, `M` finite
  with trivial action, `W = ℤ`, `Φ` the identity of `R`-modules, and `X = (M →0 M)` in degrees `0` and
  `1`, with `eval` given by `f ↦ f(0)` in degree `0` and `f ↦ f(0, 1)` in degree `1`. It is a chain map
  inducing `H⁰ = M` and `H¹ = Hom_cont(Ẑ, M) ≅ M` (evaluation at the generator), and `H² = 0` on both
  sides. Every `K_F` is trivial. At any level, `Yⁿ = ∏_ℤ Xⁿ` with `ℤ` acting by translation,
  differential `(yₙ) ↦ (yₙ₊₁ − yₙ)` from degree `0` to `1`, `u` the diagonal,
  `c⁰(f) = (f(n))_n` and `c¹(f) = (f(n, n + 1))_n`, is a lift: (L1) and (L2) are direct, `Z⁰(Y)` is the
  diagonal (L3), and `H¹(Y) = 0` by the section of the shift minus one in the Check of §3.2 (L4);
  it is its own refinement. The source
  conditions hold by §7.3, and the theorem returns the isomorphism `Hⁱ(eval)` for all `i ≤ N`, as it
  should.
- For `M = 0` every hypothesis holds with zero lifts and both sides vanish.

### 6.4 The continuous-cohomology form

Assume the hypotheses of §6.3 and that `ι` is injective and `G` profinite. Prove that for every
`0 ≤ i ≤ N` there is an isomorphism from `Φ` of the underlying `R`-module of
`continuousCohomology i M` (Mathlib) to `Hⁱ(X)`: compose the inverse of the isomorphism of §1.3
(closed embeddings) under `Φ`, `CategoryTheory.ShortComplex.mapHomologyIso`, and `Hⁱ(eval)` from
§6.3. This is the form in which a consumer reads the theorem. Status: drawn here (the filed text
records it as a consequence of §6.3).

*Needs:* §§1.3 and 6.3; Mathlib `continuousCohomology`, `CategoryTheory.ShortComplex.mapHomologyIso`.

### Examples

In the Check of §6.3, §6.4 gives `Φ(Hⁱ(Ẑ, M)) ≅ Hⁱ(X)`, that is `M`, `M`, `0` in degrees `0`, `1`, `2`.

### Dependencies

6.1 needs 2.3, 2.4 and 4.2; 6.2 needs 2.4, 2.5, 4.2, 4.3, 5.1 and 6.1; 6.3 needs 3.3, 5.1, 5.3, 5.4 and
6.2; 6.4 needs 1.3 and 6.3.

## Layer 7: the integral mode: embedded profinite integers

In Layers 7 and 8, outside the general §§7.1, 8.1 and 8.2, `G` is a profinite group (compact,
Hausdorff and totally disconnected) and `M` is finite with the discrete topology. The formal source
also assumes `G` second countable; Tau Ceti's continuous sections need no such hypothesis, and the
filed forms with it are stated beside the general ones.

### 7.1 Continuous coinduction on a trivialized free space

Let `D` be a profinite group, `K` a closed normal subgroup, `M` a discrete torsion `D`-module and `S` a
right `D`-space with an equivariant homeomorphism `S ≅ U × D`, where `U` is compact Hausdorff and `D`
multiplies the second factor on the right. Prove that `f ↦ ((u, dK) ↦ ρ(d)f(u, d))` is an isomorphism of
`D`-modules from the continuous `f : S → M` with `f(sk) = ρ(k)⁻¹f(s)` for `k ∈ K`, under
`(e·f)(s) = ρ(e)f(se)`, onto the module coinduced from the trivial subgroup of `D/K` with coefficients
the discrete torsion group `C(U, M)`. Hence, if `D/K ≅ Ẑ`, `γ − 1` is surjective on it for every `γ ∈ D`
whose image generates `D/K` topologically: the coinduced module has `H¹ = 0` (ProfiniteCohomology
§7.4) and `H¹` of a procyclic group is the coinvariants (PadicPeriodRings §0.1). The nearest library
objects are Tau Ceti's `TauCeti.coindTopRep` and `TauCeti.zHat.h1AddEquivCoinvariants`. This section
belongs next to ProfiniteCohomology Layer 7; it is stated here because its route uses
PadicPeriodRings §0.1, which consumes ProfiniteCohomology. Status: drawn here (general statement).

*Needs:* ProfiniteCohomology §7.4; PadicPeriodRings §0.1; Tau Ceti
`TauCeti.ContCohomology.subsingleton_H1_discreteCoind_bot`.

**Checks.**

- For `U` a point, `K` trivial and `D = Ẑ`, the statement is `C(Ẑ, M) ≅ Coind_1^(Ẑ) M` with `γ − 1`
  onto; for `M = ℤ/2` and `x = 1` a preimage is `y(v) = v mod 2`.
- `C(U, M)` is discrete because `U` is compact: a continuous map to a discrete space takes finitely
  many values on finitely many clopen pieces.

### 7.2 Frobenius differences

Let `D` be a compact topological group, `ι : D → G` an injective continuous homomorphism, `deg : D → Ẑ`
a continuous homomorphism and `M` a finite discrete continuous representation of `D` over `R`. Prove
that (S3) of §2.5 holds at every level `F`. The filed form, with `G` also second countable, is a
special case. As a consequence drawn here, when `deg` is onto, (S3) is also an instance of §7.1, with
`S = Gⁿ⁺¹` under `v·d = v·ι(d)` trivialized as in the route, `K = ker(deg)`, `D/K ≅ Ẑ` by `deg`, and `D`
profinite, being embedded by `ι` as a closed subgroup of `G`.

Route. Fix `φ` with `deg φ = 1` (if there is none, (S3) is empty; otherwise `deg` is onto, its image
being compact and containing the dense `ℤ`). By §1.3 take a continuous `s : G → D` with `s(1) = 1` and
`s(g·ι(d)) = s(g)d`. Let `x ∈ Cov_Fⁿ` be fixed by `ker(deg)`. It has an open stabilizer in `D` (a tube
lemma, `M` discrete and finite), so `φᵏ·x = x` for some `k ≥ 1` by compactness of `D`. With `m = |M|`
put `fⱼ = Σ_(i=1..j) φ⁻ⁱ·x`: each `fⱼ` is fixed by `ker(deg)` (normality), `φ·fⱼ₊₁ = fⱼ + x`, and
`fⱼ₊ₖₘ = fⱼ`. With `e(v) = deg s(v₀)` reduced modulo `km` (Tau Ceti `TauCeti.zHat.toZMod`), the cochain
`y(v) = f_(e(v))(v)` is continuous, fixed by `ker(deg)` (as `e(v·ι(d)) = e(v)` for `d ∈ ker(deg)`), hence
in `Cov_Fⁿ`, and `e(v·ι(φ)) = e(v) + 1` gives `φ·y = y + x`. (OAI26lib, P3/SourceImpl/Cover.lean,
P3/SourceImpl/Rows.lean, P3/SourceImpl/Impl.lean, BSD/Common/Slice.lean.) Status: T1.

*Needs:* §§1.3, 2.3 and 2.5; Tau Ceti `TauCeti.exists_continuous_rightCosetFactorization`,
`TauCeti.zHat.toZMod`, `TauCeti.zHat.continuous_toZMod`.

**Checks.**

- For `D = G = Ẑ`, `ι = deg = id`, `M = ℤ/2` trivial, `F = G` and `x = 1` in degree `0`: `m = 2`, `k = 1`,
  `fⱼ = j`, and `y(v) = v mod 2` satisfies `y(v + 1) − y(v) = 1`.
- *Finiteness of `M` is used.* For `M = ℤ` (discrete, trivial action) and `x = 1` there is no
  solution: a continuous `y : Ẑ → ℤ` is bounded, `Ẑ` being compact, while `y(v + k) = y(v) + k` for every
  integer `k`. The period `km` of the route needs `m·M = 0`.

### 7.3 The integral mode for the profinite integers

Let `M` be a finite discrete continuous representation of `Ẑ` over `R` and `ι : Ẑ → G` an injective
continuous homomorphism.

- **(a)** For `D = Ẑ` and `deg` the identity, the source conditions hold in the integral mode.
- **(b)** The filed form: the same with `G` also second countable; it follows from (a).

Route: `deg` is injective, so every `K_F` is trivial and `Cov_F` is the complex of all continuous
cochains on `G`. (S1) is the acyclicity of the augmented complex `M → Cov_F`: the point `1` splits
`G → pt`, giving an extra degeneracy (Mathlib `CategoryTheory.Arrow.AugmentedCechNerve.extraDegeneracy`),
hence an extra codegeneracy on continuous `M`-valued cochains, so that augmentation by the constants
is a homotopy equivalence (Tau Ceti
`CategoryTheory.CosimplicialObject.Augmented.ExtraCodegeneracy.homotopyEquiv`; Fust2022, Lemma 2.3).
(S2) is empty, and (S3) is §7.2. (OAI26lib, P3/API.lean, theorem sourceGood_disc; P3/SourceImpl.)
Status: (b) T1; (a) drawn here.

*Needs:* §§1.1, 2.4, 2.5 and 7.2; Mathlib `CategoryTheory.Arrow.AugmentedCechNerve.extraDegeneracy`;
Tau Ceti `CategoryTheory.CosimplicialObject.Augmented.ExtraCodegeneracy.homotopyEquiv`.

**Checks.**

- The contraction in degree `1`: `h(f)(x₀) = f(1, x₀)`, and `δh + hδ = 1` on cochains of positive
  degree: `(δhf + hδf)(x₀, x₁) = f(1, x₁) − f(1, x₀) + f(x₀, x₁) − f(1, x₁) + f(1, x₀) = f(x₀, x₁)`.
- The integral mode is special to trivial `K_F`: for the Galois group of `ℚ_p` it fails (§2.5, first
  Check).

### Examples

The Check of §6.3 is the integral mode for `G = Ẑ` in the deck comparison theorem.

### Dependencies

7.1 needs ProfiniteCohomology §7.4 and PadicPeriodRings §0.1; 7.2 needs 1.3, 2.3 and 2.5; 7.3 needs 1.1,
2.4, 2.5 and 7.2.

## Layer 8: the Laurent mode: local Galois groups away from the residue characteristic

Let `K` be a nonarchimedean local field (Mathlib `IsNonarchimedeanLocalField`) of residue
characteristic `p`, `D = Field.absoluteGaloisGroup K`, `I` its inertia group (Tau Ceti
`TauCeti.inertiaSubgroup`), `P ⊆ I` the wild inertia group (Tau Ceti `TauCeti.wildInertiaSubgroup`), and
`deg : D → Ẑ` the unramified degree, Tau Ceti's `TauCeti.unramifiedZHatHom`: the continuous surjection
(`TauCeti.unramifiedZHatHom_surjective`) with kernel `I` (`TauCeti.ker_unramifiedZHatHom`) whose value
is `1` exactly on the arithmetic Frobenius elements (`TauCeti.unramifiedZHatHom_eq_gen_iff`). `P` is
pro-`p` (`TauCeti.isProP_wildInertiaSubgroup`) and `I/P` is topologically isomorphic to the product of
the `ℤ_ℓ` over the primes `ℓ ≠ p` (`TauCeti.nonempty_continuousMulEquiv_piPadicInt`; Stacks, Tag 0BUB).

### 8.1 Open subgroups of products of ℓ-adic integers

For a set `S` of primes, prove that every open subgroup of `∏_(ℓ∈S) ℤ_ℓ` equals `∏_(ℓ∈S) ℓ^(a_ℓ) ℤ_ℓ` for
integers `a_ℓ ≥ 0`, all but finitely many zero, and is therefore topologically isomorphic to
`∏_(ℓ∈S) ℤ_ℓ` (multiplication by `ℓ^(a_ℓ)` in each factor). Route: an open subgroup has finite index `n`;
the product is procyclic, so its subgroup of index `n` is `n` times the product; the primes of `n` lie
in `S`, and `nℤ_ℓ = ℓ^(v_ℓ(n)) ℤ_ℓ` (for one prime, Mathlib `PadicInt.ideal_eq_span_pow_p`). This
section belongs with ProfiniteProPGroups, beside its Layer 1 on supernatural orders and indices; that
roadmap is completed, so the statement is made here. Status: drawn here (general statement).

*Needs:* Mathlib `PadicInt.ideal_eq_span_pow_p`, `Subgroup.quotient_finite_of_isOpen`.

**Checks.**

- For `S = {2, 3}` the subgroup of index `6` is `2ℤ₂ × 3ℤ₃`. For `S` infinite, `∏_(ℓ∈S) ℓℤ_ℓ` is closed of
  infinite index, not open: the finiteness of the set of nonzero `a_ℓ` is needed.
- For `S` empty the product is trivial and its only open subgroup is itself.

### 8.2 Prime-to-p cohomological dimension of inertia

Prove: every closed subgroup `H` of `I` has `ℓ`-cohomological dimension at most one (Tau Ceti
`TauCeti.cohomologicalDimensionAt`) for each prime `ℓ ≠ p`, so `Hⁱ(H, M) = 0` for `i ≥ 2` and every
discrete torsion `H`-module `M` whose elements have order prime to `p`. Route: `H ∩ P` is closed and
normal in `H` and pro-`p`, so its cohomology with `ℓ`-primary coefficients vanishes in positive
degrees (the finite-quotient colimit, Tau Ceti `TauCeti.ContCohomology.continuousFiniteQuotientColimit`,
and annihilation by the order of the finite quotients, `TopRep.natCard_nsmul_continuousCohomology_eq_zero`);
`H/(H ∩ P)` is a closed subgroup of `I/P`, hence of `Ẑ`, and has `cd_ℓ ≤ 1`
(`TauCeti.cohomologicalDimensionAt_le_of_isClosed`, `TauCeti.cohomologicalDimensionAt_le_of_continuousMulEquiv`,
`TauCeti.zHat.ringEquivPiPadicInt`, `TauCeti.zHat.cohomologicalDimensionAt_eq_one`); and
`cd_ℓ H ≤ cd_ℓ(H ∩ P) + cd_ℓ(H/(H ∩ P))` (`TauCeti.cohomologicalDimensionAt_le_add_quotient`). For `M` as
stated and `i ≥ 2`, the `ℓ`-primary component of `Hⁱ(H, M)` vanishes for every `ℓ ≠ p`
(`TauCeti.cohomologicalDimensionAt_le_iff_torsion`), multiplication by `p` is bijective on `M` and hence
on `Hⁱ(H, M)`, and `Hⁱ(H, M)` is torsion (`TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`),
so it is zero. This section belongs with LocalGaloisGroups, beside its Layer 1 on local cohomology;
that roadmap is completed, so the statement is made here. Status: drawn here (general statement).

*Needs:* Tau Ceti `TauCeti.isProP_wildInertiaSubgroup`, `TauCeti.nonempty_continuousMulEquiv_piPadicInt`,
`TauCeti.ContCohomology.continuousFiniteQuotientColimit`, `TopRep.natCard_nsmul_continuousCohomology_eq_zero`,
`TauCeti.cohomologicalDimensionAt_le_of_isClosed`, `TauCeti.cohomologicalDimensionAt_le_of_continuousMulEquiv`,
`TauCeti.zHat.ringEquivPiPadicInt`, `TauCeti.zHat.cohomologicalDimensionAt_eq_one`,
`TauCeti.cohomologicalDimensionAt_le_add_quotient`, `TauCeti.cohomologicalDimensionAt_le_iff_torsion`,
`TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`.

**Checks.**

- *The bound is attained.* `H¹(I, ℤ/ℓ) = Hom_cont(I/P, ℤ/ℓ) ≅ ℤ/ℓ ≠ 0` for `ℓ ≠ p`, so `cd_ℓ I = 1`.
- For `H = P`, `cd_ℓ P = 0`: a pro-`p` group has no positive-degree cohomology with `ℓ`-primary
  coefficients.

### 8.3 The tame character and the first cohomology of covers

Let `M` be a finite discrete continuous representation of `D` over `R` with `p ∤ |M|`, `m = |M|`,
`ι : D → G` an injective continuous homomorphism, and `F` a level through whose quotient `M` factors,
so `K_F = I ∩ ι⁻¹(F)` is an open subgroup of `I` acting trivially on `M`. Prove:

- **(a)** `K_F ∩ P` is pro-`p`, and `T = K_F/(K_F ∩ P)`, an open subgroup of `I/P`, is topologically
  isomorphic to `∏_(ℓ≠p) ℤ_ℓ` (§8.1); every continuous homomorphism `K_F → M` kills `K_F ∩ P`; and for
  every `τ ∈ K_F` whose image generates `T` topologically, `f ↦ f(1, ι(τ))` is an isomorphism
  `H¹(Cov_F) → M` (through §§1.3 and 1.4, `H¹(Cov_F) ≅ Hom_cont(K_F, M) = Hom_cont(T, M)`, and evaluation
  at a topological generator of the procyclic `T` is bijective onto `M` when `p ∤ m`); the same
  evaluation with target `ℤ/m` is an isomorphism onto `ℤ/m`, and `χ : K_F → ℤ/m` denotes the preimage
  of `1`. Such `τ` exist: lift the tuple of ones.
- **(b)** For every such pair `(τ, χ)` and every continuous `s : G → K_F` with `s(g·ι(k)) = s(g)k`
  (§1.3, `ι(K_F)` being closed), put `h(g) = χ(s(g)) − χ(s(1)) ∈ ℤ/m`, so `h(g·ι(k)) = h(g) + χ(k)` for
  `k ∈ K_F`, and let `F′ ≤ F` be a level on whose cosets `h` is constant (Tau Ceti
  `TauCeti.ContCohomology.exists_openNormalSubgroup_descendContinuous`). Then (S2) holds with
  `z(a)(g₀, g₁) = (h(g₁) − h(g₀))·a`, `y(a)(g₀) = h(g₀)·a` and `k = τ`.

Route for (b): `z(a)` is continuous and invariant under `x ↦ x·ι(k)` for `k ∈ K_F`, which acts trivially
on `M`, so `z(a) ∈ Cov_F¹`; it is `δ` of `g₀ ↦ h(g₀)·a`, hence a cocycle, with value `χ(τ)·a = a` at
`(1, ι(τ))`, so `z` inverts the evaluation of (a); `y(a) ∈ Cov_(F′)⁰` as `h` is constant on the cosets of
`F′`; `δ(y(a)) = res(z(a))`; and `(τ·y(a))(g) − y(a)(g) = h(g·ι(τ))·a − h(g)·a = a`. The description of
`Hom_cont(K_F, M)` in (a) and the quantification over every choice in (b) are drawn here; the formal
source proves (S2) as an existence statement, for one `τ`, a character from a tower of roots of a
uniformizer (built with Tau Ceti's tame character, `TauCeti.coe_proj_inertiaTameCharacter_apply`,
`TauCeti.proj_inertiaTameCharacter_surjective` and
`TauCeti.apply_eq_self_of_mem_inertiaSubgroup_of_pow_eq_one`), and one `h` with
`h(g·ι(k)) = h(g) + χ(k)`. (OAI26lib, P3/SourceImpl/Tame.lean, P3/SourceImpl/Tower/Means.lean,
P3/SourceImpl/Impl.lean, BSD/Modular/TameRoot.lean.) Status: T1.

*Needs:* §§1.3, 1.4, 2.4, 2.5 and 8.1; Tau Ceti `TauCeti.isProP_wildInertiaSubgroup`,
`TauCeti.nonempty_continuousMulEquiv_piPadicInt`, `TauCeti.exists_continuous_rightCosetFactorization`,
`TauCeti.ContCohomology.exists_openNormalSubgroup_descendContinuous`.

**Checks.**

- *Order prime to `p` is needed.* For `M = 𝔽_p` every continuous homomorphism `T → 𝔽_p` is zero, as
  `∏_(ℓ≠p) ℤ_ℓ` has no quotient of order `p`, so evaluation at `τ` is not onto `M`.
- For `m = 1`, `χ = 0` and `z = y = 0`; (S2) holds trivially.
- For `K = ℚ_p` and `M = ℤ/ℓ`, `ℓ ≠ p`: `H¹(Cov_F) ≅ ℤ/ℓ` through `f ↦ f(1, ι(τ))`, and `z(1)` has value
  `1` at `(1, ι(τ))`.

### 8.4 The Laurent mode for local Galois groups

Let `M` be a finite discrete continuous representation of `D` over `R` with `p ∤ |M|`, and
`ι : D → G` an injective continuous homomorphism.

- **(a)** The source conditions hold in the Laurent mode.
- **(b)** The filed form: for `K = ℚ_p` and `G` also second countable, the source conditions hold in
  the Laurent mode; it follows from (a), `ℚ_p` being a nonarchimedean local field (Mathlib
  `IsNonarchimedeanLocalField`).

Route: at a level `F` through whose quotient `M` factors, (S1) is the instance `H = K_F` of §8.2 through
§1.3 (with the change of coefficient ring of Tau Ceti's `TauCeti.ContCohomology.restrictScalarsIntIso`);
(S2) is §8.3; (S3) is §7.2, with `ker(deg) = I`. The formal source derives (S1) instead from the
procyclic Hochschild–Serre sequences of IntegralIwasawaTheory §2.4a for the projections of `K_F` onto
its `ℓ`-adic quotients, summed over `ℓ`; the route through §8.2 is the one stated here. (OAI26lib,
P3/API.lean, theorem sourceGood_laur; BSD/LocalDegree.lean.) Status: (b) T1, resting on §1.3; (a) drawn
here.

*Needs:* §§1.3, 7.2, 8.2 and 8.3; Tau Ceti `TauCeti.unramifiedZHatHom`,
`TauCeti.unramifiedZHatHom_surjective`, `TauCeti.ker_unramifiedZHatHom`,
`TauCeti.unramifiedZHatHom_eq_gen_iff`, `TauCeti.ContCohomology.restrictScalarsIntIso`.

**Checks.**

- For `M = ℤ/ℓ` with `ℓ ≠ p`, (S1) and (S2) hold with `H¹(Cov_F) ≅ ℤ/ℓ` and `Hⁿ(Cov_F) = 0` for `n ≥ 2`,
  and the integral mode fails (§2.5).
- For `M = 𝔽_p` the statement is not asserted, and §8.3 fails (its first Check).

### Examples

For `K = ℚ_p` and `M = ℤ/ℓ` with trivial action, `ℓ ≠ p`, §§8.3–8.4 give `H⁰(Cov_F) = H¹(Cov_F) = ℤ/ℓ`, the
class dying on a finer cover `F′` on which the character `χ` mod `ℓ` is constant on cosets.

### Dependencies

8.1 needs Mathlib; 8.2 needs Tau Ceti's inertia and cohomological-dimension declarations; 8.3 needs
1.3, 1.4, 2.4, 2.5 and 8.1; 8.4 needs 1.3, 7.2, 8.2 and 8.3.

## Downstream consumers

- LocalComparisonAndStableLengths and LocalComparisonAndStableLengthsPartVII build the lifts of §4.2
  from the synthetic complexes of the manuscript S2 and apply §§6.3, 6.4, 7.3 and 8.4 to the local
  comparison at a prime `p`, with `D` the decomposition group (Laurent mode) or its unramified quotient
  (integral mode).
- CohomologyOfDiagramsAndExactnessInALength uses the descent of §3.3 and the length form of (L5).
- LeadingTermsOfLFunctionsOfAbelianVarieties states the end goal through these roadmaps.

## Scope and ownership

This roadmap owns Layers 1 to 8 above: continuous cochains relative to a group action on a space
with their comparison with continuous cohomology (§§1.1–1.5), cover complexes and the deck action
(§§2.1–2.4), the source conditions (§2.5), descent data for a finite group in an abelian category and
descent in a range of degrees (§§3.1–3.3), termwise coinduced complexes, lifts and systems of lifts
(§§4.1–4.3), the descent data of source and target (§§5.1–5.4), the comparison on covers and the deck
comparison theorem (§§6.1–6.4), continuous coinduction on a trivialized free space and the integral
mode (§§7.1–7.3), and open subgroups of products of `ℓ`-adic integers, the prime-to-`p` cohomological
dimension of inertia and the Laurent mode (§§8.1–8.4). It adds two sections to CohomologyOfGroups and
one to SpectralSequencesAndConvergencePartII, stated under Exact supplier contracts below. Sections
8.1 and 8.2 belong with the completed roadmaps ProfiniteProPGroups and LocalGaloisGroups and are made
here; §7.1 belongs next to ProfiniteCohomology Layer 7 and is made here because its route uses
PadicPeriodRings §0.1.

It leaves to named roadmaps:

- The continuous-cohomology carrier, Shapiro's lemma, coinduced discrete modules and cohomological
  dimension: ProfiniteCohomology §§3.2, 7.1–7.4 and 10.4 and ProfiniteCohomology Layer 11, with the Tau Ceti declarations
  named above.
- Shapiro's lemma for modules and group cohomology with coefficients in a complex: CohomologyOfGroups
  §§1.4 and 2.1.
- Total complexes and their comparison in all degrees: SpectralSequencesAndConvergencePartII §1.4.
- The first cohomology of a procyclic group: PadicPeriodRings §0.1.
- The procyclic Hochschild–Serre sequence, compared in §§1.3 and 8.4: IntegralIwasawaTheory §2.4a.
- The structure of inertia, wild inertia and tame inertia and the unramified degree of a local field:
  Tau Ceti's local field declarations named in Layer 8.

This roadmap does not treat the construction of the target complex `X` and its lifts from the
synthetic complexes of the manuscript, nor the manuscript's omission of a vertex and its local
comparison with reference axes (OAI26SAC2, Lemma 22.2 and Corollary 22.6, pp. 151 and 156).

**Comparison with the manuscript.** The manuscript's local comparison (OAI26SAC2, §22, pp. 151–156)
states, for a finite continuous module of order prime to `p` on a nominal rectangle with `n ≥ 8` axes,
an isomorphism in degrees `0 ≤ j ≤ n − 3` (Theorem 22.1, p. 151), with the local decomposition group in
the Laurent system and its unramified quotient in the integral system. §6.3 is abstract: any compact
`D` and `G`, any Hausdorff continuous representation over a commutative ring, any exact `Φ` and the
hypotheses (1)–(4); the manuscript fixes the Galois groups and its functor. In the integral mode the
source conditions hold for finite discrete `M` of any order (§7.3), while Theorem 22.1 assumes order
prime to `p` for both systems; the Laurent mode keeps it (§8.4). The deck group of Definition 22.3
(p. 152) is the inverse image of `ℤ` in the decomposition group modulo `K_F`; here `W` is any group
mapping onto `deg⁻¹(ℤ)` and acting through actions trivial on `K_F`. Lemma 22.4 (p. 152) identifies the
base with deck invariants and the coarse complex with invariants on the finer cover; (L1) gives the
first by product coordinates, and §4.3 asks only equivariance and compatibility with the cover
comparison. Lemma 22.5 (p. 154) is split into (S1), (S2) with the cocycles and primitives of §8.3,
the length form of (L5) and the detection of §6.1. The two steps of §3.3 and the truncation in a range
are the end of the proof of Theorem 22.1 (p. 155). The bound `N` of §6.3 is free; the manuscript's
range `0 ≤ j ≤ n − 3` is the case `N = n − 3`. Surjectivity of Frobenius minus one: the manuscript raises
the level until the residue degree is divisible enough and sums around cycles; §7.2 uses a continuous
equivariant retraction of `G` onto `D`, a period of the cochain and the degree modulo period times
`|M|`. For the tame quotient the manuscript quotes the product of the `ℤ_λ`, `λ ≠ p`, and a two-term
resolution; §8.2 uses cohomological dimension and §8.3 the structure of tame inertia.

## Exact supplier contracts

### From Mathlib

`TopRep` (topological representations: each group element acts by a continuous linear map),
`TopRep.homogeneousCochains` and `continuousCohomology` (the homogeneous iterated-function-space
cochains and their cohomology, valued in `TopModuleCat`), `ContinuousCohomology.cochainsResMap` and
`ContinuousCohomology.resMap` (the maps of compatible pairs; the name `ContinuousCohomology.cochainsMap`
is a deprecated alias at the pin), `groupCohomology.H0Iso` and `groupCohomology.coindIso` (compared),
`Representation.coind`, `Rep.quotientToInvariants`, `QuotientGroup.lift`,
`QuotientGroup.quotientKerEquivRange`, `MonoidHom.ker_prod`, `Subgroup.quotient_finite_of_isOpen`,
`OpenNormalSubgroup`, `PadicInt.ideal_eq_span_pow_p`, `Field.absoluteGaloisGroup`,
`IsNonarchimedeanLocalField` (with the instance for `ℚ_p`), `CategoryTheory.Limits.Fan.IsLimit.mk`,
`CategoryTheory.Limits.KernelFork.IsLimit.ofι`, `CategoryTheory.SplitEpi`,
`CategoryTheory.ShortComplex.ShortExact` and `CategoryTheory.ShortComplex.ShortExact.map`,
`CategoryTheory.Limits.PreservesFiniteLimits`, `CategoryTheory.Limits.PreservesFiniteColimits`,
`CategoryTheory.ShortComplex.mapHomologyIso` (an exact functor commutes with homology),
`CategoryTheory.ShortComplex.exact_iff_exact_up_to_refinements`, `HomologicalComplex₂.total`,
`CategoryTheory.Arrow.AugmentedCechNerve.extraDegeneracy`, `CategoryTheory.Functor.mapHomologicalComplex`.

### From Tau Ceti

- Profinite integers: `TauCeti.zHat`, `TauCeti.zHat.gen`, `TauCeti.zHat.ofInt_injective`,
  `TauCeti.zHat.denseRange_zpow_gen`, `TauCeti.zHat.toZMod`, `TauCeti.zHat.continuous_toZMod`,
  `TauCeti.zHat.existsUnique_forall_toZMod_eq`,
  `TauCeti.zHat.ringEquivPiPadicInt`, `TauCeti.zHat.h1AddEquivCoinvariants` (compared),
  `TauCeti.zHat.cohomologicalDimensionAt_eq_one`,
  `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`.
- Continuous sections: `TauCeti.exists_continuous_section`,
  `TauCeti.exists_continuous_rightCosetFactorization` (for closed `H` in a profinite group, continuous
  `w : G → H`, `r` with `w(g)r(g) = g`, `w(hg) = h w(g)`, `r(hg) = r(g)`, `w(1) = 1`; no second
  countability).
- Continuous cohomology: `TopRep.homogeneousCochainsLinearEquiv`,
  `TopRep.continuousInhomogeneousCochainsIso`, `TopRep.continuousInhomogeneousCochainsHomologyIso`
  (locally compact group, jointly continuous action), `TauCeti.ContCohomology.cochainEquiv1`,
  `TauCeti.ContCohomology.explicitH1AddEquivContinuousCohomology`,
  `TauCeti.ContinuousCohomology.map_eq_id_of_inner`,
  `TauCeti.ContinuousCohomology.quasiIso_shapiroCochainMapTopRep` and
  `TauCeti.ContinuousCohomology.coindShapiroHomotopyEquivOfEquivariantMap` (compared),
  `TauCeti.ContCohomology.continuousFiniteQuotientColimit`, `TopRep.natCard_nsmul_continuousCohomology_eq_zero`,
  `TauCeti.ContCohomology.exists_openNormalSubgroup_descendContinuous`,
  `TauCeti.ContCohomology.subsingleton_H1_discreteCoind_bot`, `TauCeti.coindTopRep` (compared),
  `TauCeti.ContCohomology.restrictScalarsIntIso`, `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`.
- Cohomological dimension: `TauCeti.cohomologicalDimensionAt`, `TauCeti.cohomologicalDimensionAt_le_of_isClosed`,
  `TauCeti.cohomologicalDimensionAt_le_of_continuousMulEquiv`, `TauCeti.cohomologicalDimensionAt_le_add_quotient`
  (closed normal subgroup of a profinite group), `TauCeti.cohomologicalDimensionAt_le_iff_torsion`
  (compact group).
- Local fields: `TauCeti.inertiaSubgroup`, `TauCeti.wildInertiaSubgroup`,
  `TauCeti.isProP_wildInertiaSubgroup`, `TauCeti.nonempty_continuousMulEquiv_piPadicInt`,
  `TauCeti.coe_proj_inertiaTameCharacter_apply`, `TauCeti.proj_inertiaTameCharacter_surjective`,
  `TauCeti.apply_eq_self_of_mem_inertiaSubgroup_of_pow_eq_one`, `TauCeti.unramifiedZHatHom`,
  `TauCeti.unramifiedZHatHom_surjective`, `TauCeti.ker_unramifiedZHatHom`,
  `TauCeti.unramifiedZHatHom_eq_gen_iff`, for every field with `IsNonarchimedeanLocalField`.
- Algebra and categories: `TauCeti.Rep.coindSubtypeEquivPi`, `Rep.quotientToInvariantsCoindBotIso`,
  `FixedPoints.subgroup_quotient_map_subtype`, `CategoryTheory.length`,
  `CategoryTheory.length_eq_add_length_cokernel`, `CategoryTheory.isIso_of_mono_of_length_eq`,
  `HomologicalComplex₂.quasiIso_total_map_of_finite_antidiagonals`,
  `HomologicalComplex₂.quasiIso_totalCoaugmentation`,
  `CategoryTheory.CosimplicialObject.Augmented.ExtraCodegeneracy.homotopyEquiv`,
  `TauCeti.AlexanderSpanier.prism`.

### From TauCetiRoadmap.ProfiniteCohomology

§3.2 (the degree-one comparison, used in §1.4), §7.4 (acyclicity of coinduction from the trivial
subgroup, §7.1), §10.4 (all-degree Shapiro, compared in §1.3) and Layer 11 (cohomological dimension,
whose declarations §8.2 uses).

### From TauCetiRoadmap.PadicPeriodRings

§0.1: for `Γ ≅ Ẑ` with topological generator `σ` and a discrete torsion `Γ`-module `C`, evaluation at
`σ` gives `H¹(Γ, C) ≅ C/(σ − 1)C`; used in §7.1.

### From TauCetiRoadmap.CohomologyOfGroups

§2.1 (the hypercohomology bicomplex, the module case of the double complex of §3.3). This roadmap adds
two sections at the end of CohomologyOfGroups Layer 1:

- **§1.6 Split coinduction in an abelian category.** Let `J` be a finite group acting by `ρ` on an
  object `A` of an abelian category. Define the cochain complex `C(J, A)`, with `q`-th term the product
  of copies of `A` indexed by `J^q` and the inhomogeneous differential (the homogeneous description by
  `J`-fixed maps on `J^(q+1)` is isomorphic), natural in equivariant maps, so that a complex of such
  objects gives a first-quadrant double complex. Call `t : A → A` a cut if `Σ_j ρ(j)tρ(j)⁻¹ = 1` and
  `tρ(j)t = 0` for `j ≠ 1`. Prove: `t² = t`; the conjugates `ρ(j)tρ(j)⁻¹` are orthogonal idempotents
  summing to `1`, so `A` is the product of copies of `im t` indexed by `J` with `J` permuting the factors
  by left translation, that is, coinduced from `im t` at the trivial subgroup, `t` being the projection
  onto the factor at `1`; the fixed part of `A` (the kernel of all `ρ(j) − 1`) is the image of the norm
  `Σ_j ρ(j)`; `H⁰(J, A)` is that fixed part; and the complex `C(J, A)` augmented by the fixed part is
  contractible. Route: multiply the trace identity by `t` to get `t² = t`; on homogeneous cochains the
  projection at `1` has the inverse sending an `im t`-valued `b` to `x ↦ Σ_j ρ(j)b(j⁻¹x)`, respecting
  deletions and constants, and inserting `1` first contracts. For modules use
  `groupCohomology.coindIso` and `groupCohomology.H0Iso`. (OAI26lib, P3/Datum/Nerve.lean, which states
  the exactness of the augmented complex in degree zero and in positive degrees.)
- **§1.7 Coinduced objects over an infinite cyclic quotient.** Let `Q` be a group, `J` a finite normal
  subgroup with `Q/J` infinite cyclic generated by the class of `φ`, and `P` a product of copies of an
  object `A` of an abelian category indexed by `Q`, with `Q` acting by right translation of the index
  (`(ρ(y)f)_x = f_(xy)`). Prove: the projection onto the factors indexed by a set of representatives of
  the cosets `xJ` is a cut for `J` (§1.6); the `J`-fixed part of `P` is the product of copies of `A`
  indexed by `Q/J`; on it `ρ(φ) − 1` is a split epimorphism whose kernel is the diagonal `A`. For modules
  the fixed part is Tau Ceti's `Rep.quotientToInvariantsCoindBotIso`. Route: a map into `P` is `J`-fixed
  exactly when its coordinates are constant on the cosets of `J`; in coordinates indexed by `ℤ`,
  `ρ(φ) − 1` is `(gₙ) ↦ (gₙ₊₁ − gₙ)`, with section `σ(h)ₙ = Σ_(0≤m<n) hₘ` for `n ≥ 0` and
  `−Σ_(n≤m<0) hₘ` for `n < 0`, and kernel the constant sequences. (OAI26lib, P3/Deck/Target.lean.)

### From TauCetiRoadmap.SpectralSequencesAndConvergencePartII

§1.4 (comparison of totals, in its finite-antidiagonal case, inside the added section). This roadmap
adds one section at the end of SpectralSequencesAndConvergencePartII Layer 1:

- **§1.6 Comparison of totals in a range of degrees.** A map of first-quadrant double cochain complexes
  in an abelian category that induces isomorphisms on cohomology in degrees `≤ N` on each row induces
  isomorphisms on the cohomology of the totals in degrees `≤ N`. If moreover the columns of the two
  double complexes are exact resolutions of complexes `A` and `B`, with augmentations commuting with
  the horizontal differentials, and a chain map `g : A → B` commutes with the augmentations and the
  comparison, then `g` induces isomorphisms on cohomology in degrees `≤ N`. Both statements hold with
  rows and columns exchanged, by transposing the indices. Route: apply §1.4 in its finite-antidiagonal
  case (Tau Ceti `HomologicalComplex₂.quasiIso_total_map_of_finite_antidiagonals`) to the row
  truncations `τ≤N` (Mathlib `HomologicalComplex.quasiIso_truncLEMap_iff`,
  `HomologicalComplex.shortComplexTruncLE_shortExact`) and to the quasi-isomorphisms from the quotients
  to the truncations `τ≥N+1` (Mathlib `CochainComplex.shortComplexTruncLEX₃ToTruncGE`), whose totals
  vanish through `N`; the long exact sequence (Mathlib `CategoryTheory.ShortComplex.ShortExact.δ`,
  `CategoryTheory.ShortComplex.ShortExact.homology_exact₁`, `homology_exact₂`, `homology_exact₃`; finite
  sums on antidiagonals preserve exactness) makes the lower inclusions isomorphisms through `N`; the
  augmentations are quasi-isomorphisms by Stacks, Tag 0133 (Tau Ceti
  `HomologicalComplex₂.quasiIso_totalCoaugmentation` for the `ℕ`-indexed form). (OAI26lib,
  P3/Total/Total.lean.) Check: a single term `ℤ` in bidegree `(N + 1, 0)` mapping to `0` is an
  isomorphism on row cohomology through `N` and not on `H^(N+1)` of the totals.

## References

- **OAI26lib** OpenAI, formal library accompanying the OpenAI Math Release preprints, folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer of the authors' repository openai/math (2026); cited by file
  and declaration under BSD/P3/Deck and BSD/Common. Machine-written and not refereed.
- **OAI26SAC2** OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, preprint,
  December 25, 2026 edition; §22, pp. 151–156. Compared only.
- **Fust2022** P. Fust, *Continuous group cohomology and Ext-groups*, Münster J. Math. 15 (2022),
  279–304; arXiv:2106.04473v2, Lemmas 2.1 and 2.3 (arXiv numbering).
- **stacks-0BUB** The Stacks Project Authors, *The Stacks Project*, Fundamental Groups of Schemes,
  §58.13, Tag 0BUB (Lemma 58.13.6: for a discrete valuation ring and a separable closure of its fraction
  field, wild inertia is pro-`p` and tame inertia is the limit of the roots of unity of order prime to
  `p`).
- **stacks-012X** The Stacks Project Authors, *The Stacks Project*, Homological Algebra, §12.25,
  Tags 012X and 0133 (Lemma 12.25.4: for a double complex with finite antidiagonals whose columns
  resolve a complex, the augmentation is a quasi-isomorphism).
