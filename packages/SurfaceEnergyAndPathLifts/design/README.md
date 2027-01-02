# Roadmap: surface energy and path lifts — charges, the Dirichlet charge and comparison of energies

**Summary.** This roadmap serves a statement about abelian varieties over number fields: that,
given the inputs it names, the order of vanishing at s = 1 of the L-function equals the rank of
the group of rational points and the leading coefficient is the predicted one, the end goal of
LeadingTermsOfLFunctionsOfAbelianVarieties. It reaches that goal through its Part II,
SurfaceEnergyAndPathLiftsPartII, and through GermsChannelsAndTheCentralGermPartVI,
JetInterpolationAndCouplingOnTowersPartII, JetInterpolationAndCouplingOnTowersPartIII,
JetInterpolationAndCouplingOnTowersPartIV and LocalConditionsAndMatricesAtFinitePrecisionPartIV,
which take statements of this one. It builds the energy of a map from a Riemann surface into a metric
space as a measure on the surface, and the Taylor coefficients of holomorphic functions with their
Cauchy bound.

A *surface* is a charted space over ℂ with holomorphic coordinate changes, not necessarily
Hausdorff; a *patch* is a biholomorphism between open subsets of two surfaces. A *charge* on a
pseudometric space M assigns to every map f : X → M from a second countable surface, with no
regularity assumed, a Borel measure on X that vanishes off the set where f is locally Lipschitz
in charts and is natural under patches. The headline theorems are these.

- A rule giving each map ℂ → M a Borel measure, null off the locally Lipschitz locus and natural
  under patches of the plane, extends to exactly one charge.
- For f : ℂ → M and z ∈ ℂ, let σ_z(v) be the right derivative of t ↦ d(f(z + tv), f(z)) at
  0, and let D_f(z) be the largest value of (σ_z(v)² + σ_z(iv)²)/2 over unit vectors v. On
  every metric space there is exactly one charge, the Dirichlet charge dir, with
  dir_f(s) = ∫ over s ∩ Lip(f) of D_f dA for plane maps. It is natural because D_(f∘p)(z) = |a|² D_f(p(z))
  whenever p has complex derivative a at z and f is metrically differentiable at p(z).
- If the target satisfies Reshetnyak's quadruple inequality, for instance a CAT(0) space, then
  D_f(z) = (σ_z(1)² + σ_z(i)²)/2 at every point of metric differentiability; for the plane with the
  norm |x| + |y| this fails.
- Let s be a measurable subset of a second countable surface, g : X → N locally Lipschitz in
  charts at every point of s, f : X → M arbitrary and k ≥ 0. If d(f(y), f(x)) ≤ k d(g(y), g(x))
  for y ∈ s near each x ∈ s, then dir_f(s) ≤ k² dir_g(s).

It builds on QuasiregularMaps (maps locally Lipschitz in charts), GeometricCurrents (the metric
differential), GeometricMeasureTheory (metric differentiation), HarmonicMapsDictionary (the
infinitesimal parallelogram law, conformal energy measures and the Korevaar–Schoen energy),
ClassicalArithmeticCompletion (Taylor series) and the pinned Tau Ceti (gluing of measures, the
holomorphic change of variables, Reshetnyak's inequality).

Layer 1 defines surfaces, patches, charges and their determination by plane laws. Layer 2 builds the
Dirichlet density of plane maps, its conformal change and the half-trace formula. Layer 3 constructs the Dirichlet charge and its bounds. Layer 4 introduces costs,
their frame tests and the two comparison theorems. Layer 5 treats Taylor coefficients.

## Conventions

- **The plane.** ℂ is also the real plane, with the norm |·|, Lebesgue measure A (Mathlib's
  `volume` on ℂ, so A(B(0, 1)) = π, Mathlib `Complex.volume_ball`), open disks B(z, r) and closed
  disks B̄(z, r). "Near x" means on some neighbourhood of x; "near s" means near each point of
  s.
- **Surfaces.** A surface is a topological space X with `ChartedSpace ℂ X` and
  `IsManifold 𝓘(ℂ) ω X`. The groupoids `contDiffGroupoid m 𝓘(ℂ)` coincide for all m ≠ 0 (Tau Ceti
  `TauCeti.contDiffGroupoid_eq_of_ne_zero`), so this is the same as `HasGroupoid X` for
  `contDiffGroupoid ∞ 𝓘(ℂ)`: the coordinate changes are holomorphic. No separation axiom is assumed;
  with `T2Space X` these are the Riemann surfaces of BelyiMaps §8.1. A surface carries its Borel
  σ-algebra (`MeasurableSpace X`, `BorelSpace X`) except where Layer 4 says otherwise, and second
  countability (`SecondCountableTopology X`) is assumed where stated. All surfaces range over the
  types of one fixed universe; a charge quantifies over them, so it lives one universe higher.
- **Patches and charts.** A patch from X to Y is an `OpenPartialHomeomorph X Y` p such that
  p is `ContMDiffOn 𝓘(ℂ) 𝓘(ℂ) ω` on its source dom p and its inverse is so on its target im p:
  the data of Mathlib's `PartialDiffeomorph 𝓘(ℂ) 𝓘(ℂ) X Y ω`. Both p and its inverse are total
  functions, so f ∘ p is a map on all of X. A chart of X is a patch from ℂ to X; inverse
  images under a chart are taken inside its domain. The inverses of the members of the maximal atlas
  of X are charts, and translation gives a chart of ℂ centred at every point. A map p : X → Y is
  a local biholomorphism at x when it agrees near x with a patch whose domain contains x
  (Mathlib `IsLocalDiffeomorphAt 𝓘(ℂ) 𝓘(ℂ) ω p x`).
- **Lipschitz loci.** For a map f between pseudometric spaces, Lip(f) is the set of points near
  which f is Lipschitz (∃ K, ∃ t ∈ 𝓝 x, LipschitzOnWith K f t); it is open, and Mathlib's
  `LocallyLipschitz f` says Lip(f) is everything. For f : X → M from a surface, Reg(f) is the
  set of x such that f ∘ c is Lipschitz near c⁻¹(x) for every chart c with x ∈ im c.
- **Speeds.** For a real normed space E, f : E → M and x, v ∈ E, the speed σ(f, x, v) = σ_x(v)
  is the limit of d(f(x + tv), f(x))/t as t → 0+ when it exists, and otherwise one fixed real
  number κ, the same for all f, x, v, of which nothing else is known (in the formal library, the value
  `limUnder` takes on a filter with no limit). No statement of this roadmap depends on the value of
  κ. Metric differentiability is that of GeometricCurrents (Layer G3, its section on the metric
  differential); at such a point σ_x is the metric differential.
- **Targets.** M and N are metric spaces from Layer 2 on; charges are defined on pseudometric
  spaces. (Q) is Reshetnyak's quadruple inequality: for all x₁, x₂, x₃, x₄ ∈ M,
  d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2 d(x₁, x₂) d(x₃, x₄). It holds in every CAT(0)
  space (Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, CATZeroSpaces §1.3), and it
  implies the quadrilateral inequality of CATZeroSpaces §1.3 by 2ab ≤ a² + b².
- **Integrals and real masses.** Integrals of nonnegative functions are taken in [0, ∞] with
  0 · ∞ = 0, as lower integrals where the integrand is only almost everywhere measurable. The real
  mass of a measure μ on s is μ.real s, which reads an infinite measure as 0; the Bochner
  integral reads a non-integrable function as 0.
- **Normalisation of the energy.** D_f is the energy density ½|df|² of a differentiable map, not
  the Korevaar–Schoen density |df|². Witnesses: the identity of ℂ has σ_z(v) = |v|, D = 1 and
  Dirichlet charge A; for the real function Re z, D = ½ while the integrand ‖grad φ‖² of Tau
  Ceti `TauCeti.Manifold.dirichletEnergy` is 1; for the identity of ℝ², the density ½|du|² of
  HarmonicMapsDictionary §1.1 is 1 and the Korevaar–Schoen energy density of its §1.2 is 2.
- **The frame.** The frame at a unit vector v is (v, iv), multiplication by i being the
  rotation by +π/2. At points of metric differentiability σ_z is even, so the orientation of the
  frame plays no role: the frame (v̄, −iv̄) has the same mean as (v̄, iv̄).

## Layer 1: charges on surfaces

This layer defines the regular locus of a map from a surface, proves the locality statements for
measures that every later gluing argument uses, defines charges and proves that a charge is
determined by, and can be built from, its values on maps of the plane.

### 1.1 Surfaces, patches and the regular locus

With the conventions above, prove that patches compose, invert and restrict to open subsets of their
domains; that the inverse of a member of the maximal atlas of a surface is a chart, and conversely the
inverse of a chart lies in the maximal atlas; that translation w ↦ z + w is a chart of ℂ centred at
z; and that a patch carries Borel subsets of its domain to Borel sets (Tau Ceti
`OpenPartialHomeomorph.measurableSet_image_of_subset_source`).

Prove the chart calculus of the regular locus for maps f : X → M from a surface into a
pseudometric space, as the case of the chart calculus of QuasiregularMaps Layer 2 (its section on the
chart calculus of local Lipschitzness) for the groupoid `contDiffGroupoid ∞ 𝓘(ℂ)`, whose members are
locally bi-Lipschitz because they are holomorphic with holomorphic inverses (Mathlib
`ContDiffAt.exists_lipschitzOnWith`):

- **(R1)** a single chart suffices: for a chart c and z ∈ dom c, c(z) ∈ Reg(f) if and only if
  z ∈ Lip(f ∘ c); and Reg(f) is open;
- **(R2)** if p : X → Y is a local biholomorphism at x and g : Y → M, then p(x) ∈ Reg(g) if and
  only if x ∈ Reg(g ∘ p); membership in Reg(f) depends only on the germ of f at x;
- **(R3)** on ℂ, Reg(f) = Lip(f);
- **(R4)** if x ∈ Reg(f) and d(g(a), g(b)) ≤ C d(f(a), f(b)) for (a, b) near (x, x), with C
  real, then x ∈ Reg(g).

*Route.* The groupoid members are C¹ over ℂ at every point of their sources, so locally Lipschitz
there, and so are their inverses; the general chart calculus then applies word for word. The pattern
of the formal library is its class Surface with its structure Patch and its predicates ÉtAt and
NiceAt (OAI26SAClib, RS/RSCore.lean), an atlas of maps from ℂ with analytic transitions, with the
chart calculus in Lip.lean (lemmas niceAt_chart, isOpen_niceAt, ÉtAt.niceAt_comp_iff,
niceAt_iff_lipAt and NiceAt.of_dist_le); it translates into the conventions above by taking the atlas
to be the inverses of the maximal atlas.

**Checks.**

- For a constant map, Reg(f) = X; for M a point every map is constant.
- For f(z) = |z|^(1/2) on ℂ, Reg(f) = ℂ ∖ {0}: near 0, |z|^(1/2) ≤ K|z| fails as z → 0.
- The plane with a doubled origin (two copies of ℂ glued along ℂ ∖ {0} by the identity) is a
  second countable surface that is not Hausdorff; every statement of this layer applies to it.

*Needs:* QuasiregularMaps Layer 2 (its section on the chart calculus of local Lipschitzness); Mathlib
`ContDiffAt.exists_lipschitzOnWith`, `contDiffGroupoid`, `StructureGroupoid`, `HasGroupoid`,
`OpenPartialHomeomorph`, `IsLocalDiffeomorphAt`; Tau Ceti `TauCeti.contDiffGroupoid_eq_of_ne_zero`,
`OpenPartialHomeomorph.measurableSet_image_of_subset_source`.

### 1.2 Locality of measurable properties and Borel images

These statements hold in the generality written; the later layers use the forms for surfaces.

- **(a) Measurable spaces.** Let W be a measurable space, S ⊆ W measurable and P a property of
  subsets of W such that P(∅) holds and P(S) holds whenever S is the union of pairwise disjoint
  measurable sets u₀, u₁, … with P(uₙ) for every n. If S is covered by countably many measurable
  sets Uₙ such that P(v) holds for every measurable v ⊆ S ∩ Uₙ, then P(S). For measures μ, ν
  on W the properties μ(v) ≤ ν(v) and μ(v) = ν(v) qualify; so domination, or equality, on the
  measurable subsets of each S ∩ Uₙ gives domination, or equality, of the restrictions of μ and ν
  to S, with no topology and no finiteness assumed.
- **(b) Second countable spaces.** If W is a second countable topological space whose open sets are
  measurable, the cover in (a) may be replaced by: every x ∈ S has a neighbourhood t with P(v) for
  all measurable v ⊆ S ∩ t.
- **(c) Surfaces.** If W is a second countable surface, the cover in (a) may be replaced by: P(c(t))
  holds for every chart c and every measurable t ⊆ dom c with c(t) ⊆ S.
- **(d) Borel images.** Let X, Y be topological spaces with their Borel σ-algebras, f : X → Y, and
  S ⊆ X Borel and covered by countably many open sets Uₙ, each carried by f homeomorphically onto
  an open subset of Y. Then f(S) is Borel. Such a cover exists when every point of S has such a
  neighbourhood and S is Lindelöf, for instance when X is second countable, and when X is
  Lindelöf and f is a local homeomorphism (Tau Ceti `IsLocalHomeomorph.measurableSet_image`).
- **(e) Local biholomorphisms.** Let X, Y be surfaces with X second countable, s ⊆ X measurable
  and p : X → Y a local biholomorphism at every point of s. Then p(s) is measurable. If moreover
  p is injective on s, its restriction to s is a measurable embedding, and for all measures μ on
  X and ν on Y: if every x ∈ s has a neighbourhood t with ν(p(v)) = μ(v) for all measurable
  v ⊆ s ∩ t, then ν(p(s)) = μ(s).

(OAI26SAClib, RS/ChargeBasic.lean, lemmas measurable_local, measure_le_local, measure_eq_local,
measurable_chart, measure_le_chart, measure_eq_chart, ÉtOn.measurable_image and
measure_image_local.)

*Route.* (a): the sets wₙ = (S ∩ Uₙ) ∖ ⋃ over m < n of Uₘ are measurable (Mathlib
`MeasurableSet.disjointed`), pairwise disjoint, each a measurable subset of S ∩ Uₙ, with union S;
an empty cover forces S = ∅. For the measure forms use countable additivity (Mathlib
`MeasureTheory.Measure.restrict_iUnion_apply`) on S ∩ t for measurable t. (b): for S = ∅ use
P(∅); otherwise S is Lindelöf and Tau Ceti `TauCeti.exists_disjoint_measurableSet_cover_of_mem_nhds`
applied to the interiors of the neighbourhoods gives the cover; the equality case is also Tau Ceti
`TauCeti.restrict_eq_restrict_of_forall_nhds`. (c): chart images are open neighbourhoods, and a
measurable v ⊆ S ∩ im c is c(c⁻¹(v)). (d): S ∩ Uₙ is a Borel subset of Uₙ, carried to a Borel
subset of the open set f(Uₙ), hence of Y. (e): a patch agreeing with p near x carries an open
neighbourhood of x homeomorphically onto an open set, so (d) applies; under injectivity the
restriction of p to s is continuous and carries measurable sets to measurable sets, and the last
statement is Tau Ceti `TauCeti.measure_image_eq_of_locally_eq`.

**Checks.**

- For S = ∅ every form uses P(∅) and the mass statements read 0 = 0.
- Countability in (a) is needed: cover ℝ by its singletons, with μ Lebesgue measure and ν = 0.
  Every measurable subset of a singleton has μ-measure 0 ≤ ν, yet μ(ℝ) = ∞ > 0 = ν(ℝ). In (b) the
  singletons are not neighbourhoods, so (b) does not apply.

*Needs:* §1.1 (for (c) and (e)); Mathlib `MeasurableSet.disjointed`,
`MeasureTheory.Measure.restrict_iUnion_apply`, `MeasureTheory.Measure.restrict_iUnion_congr`; Tau Ceti
`TauCeti.exists_disjoint_measurableSet_cover_of_mem_nhds`, `TauCeti.restrict_eq_restrict_of_forall_nhds`,
`IsLocalHomeomorph.measurableSet_image`, `TauCeti.measure_image_eq_of_locally_eq`.

### 1.3 Charges

Let M be a pseudometric space. A charge c on M assigns to every second countable surface X and
every map f : X → M, with no regularity assumed, a Borel measure c_f on X such that

- **(C1)** c_f(X ∖ Reg(f)) = 0;
- **(C2)** for all second countable surfaces X, Y, every patch p from X to Y, all f : X → M,
  g : Y → M and every measurable s ⊆ dom p such that f = g ∘ p near s: c_g(p(s)) = c_f(s)

(OAI26SAClib, RS/ChargeCore.lean, structure Charge). The rule f ↦ 0 is a charge. Prove, for a charge
c, second countable surfaces X, Y and a measurable s ⊆ X:

- **(i)** if f, g : X → M agree near s, then c_f(s) = c_g(s), and the restrictions of c_f and
  c_g to s are equal;
- **(ii)** for a patch p from X to Y with s ⊆ dom p and f : Y → M, c_f(p(s)) = c_(f∘p)(s);
- **(iii)** if p : X → Y is a local biholomorphism at every point of s and injective on s, then
  p(s) is measurable, c_f(p(s)) = c_(f∘p)(s) for every f : Y → M, and the image under p of the
  restriction of c_(f∘p) to s is the restriction of c_f to p(s);
- **(iv)** c_f-almost every point lies in Reg(f).

(OAI26SAClib, RS/ChargeCore.lean, lemmas congr and patch; RS/ChargeBasic.lean, lemmas ae_nice, ét,
map_restrict and restrict_congr.)

API:

- Extensionality: two charges are equal if they assign the same measure to every map from every second
  countable surface.
- Sums and nonnegative multiples: if c and c′ are charges and a ∈ [0, ∞], then f ↦ c_f + c′_f
  and f ↦ a · c_f are charges, since (C1) and (C2) are linear conditions.

*Route.* (i) is (C2) for the identity patch, applied to s and to t ∩ s for measurable t. (ii) is
(C2) with f ∘ p and f. (iii): each x ∈ s has an open neighbourhood U on which p agrees with a
patch b, U ⊆ dom b; for measurable v ⊆ s ∩ U, c_f(p(v)) = c_f(b(v)) = c_(f∘b)(v) = c_(f∘p)(v) by
(ii) and (i), and §1.2(e) gives the first two claims. For measurable t ⊆ Y, s ∩ p⁻¹(t) is
measurable, p being continuous on s, and c_(f∘p)(s ∩ p⁻¹(t)) = c_f(p(s) ∩ t). (iv) is (C1).

**Checks.**

- For M a point, Reg(f) = X and (C1) says nothing.
- For s = ∅ every statement reads 0 = 0.
- Injectivity in (iii) is needed; with the Dirichlet charge of Layer 3 and p(z) = z² on the annulus
  1 < |z| < 2 the two sides are 15π and 30π (§3.3, Checks).

*Needs:* §§1.1 and 1.2; Mathlib `MeasureTheory.Measure.map`, `MeasureTheory.Measure.restrict`.

### 1.4 Charges from plane laws

A plane law on a pseudometric space M assigns to every map f : ℂ → M a Borel measure m(f) on ℂ
such that

- **(L1)** m(f)(ℂ ∖ Lip(f)) = 0;
- **(L2)** for every patch p from ℂ to ℂ, all f, g : ℂ → M and every measurable s ⊆ dom p with
  f = g ∘ p near s: m(g)(p(s)) = m(f)(s).

Prove:

- **(a) Uniqueness.** Two charges on M that assign the same measure to every map ℂ → M are equal.
- **(b) Existence.** For every plane law m on M there is exactly one charge c on M with c_f = m(f)
  for every f : ℂ → M. For a second countable surface X, f : X → M, a chart c′ of X and a
  measurable t ⊆ dom c′, it satisfies c_f(c′(t)) = m(f ∘ c′)(t).

(OAI26SAClib, RS/ChargeBasic.lean, lemma ext_plane, structure Law and lemma exists_charge.)

*Route.* (a): on a countable subcover by chart images apply Mathlib
`MeasureTheory.Measure.ext_iff_of_iUnion_eq_univ`; on im c′ both charges are determined by
§1.3(ii) and their values on f ∘ c′. (b): for a chart c′ let π_c′ be the image under c′
(continuous on dom c′) of m(f ∘ c′) restricted to dom c′, so π_c′(s) = m(f ∘ c′)(c′⁻¹(s)) for
measurable s ⊆ im c′. For charts c′, d′ and measurable t ⊆ im c′ ∩ im d′, q = d′⁻¹ ∘ c′ is a
patch of ℂ with q(c′⁻¹(t)) = d′⁻¹(t) and (f ∘ d′) ∘ q = f ∘ c′ near c′⁻¹(t), so
π_c′(t) = π_d′(t) by (L2). Chart images are open and countably many cover X, so Tau Ceti
`TauCeti.existsUnique_restrict_eq` gives exactly one measure c_f whose restriction to each im c′ is
that of π_c′; this is the chart formula (✱). (C1): by §1.2(c) for equality with the zero measure on
the open complement of Reg(f), it suffices that c_f(c′(t)) = 0 when c′(t) misses Reg(f); then
t ⊆ ℂ ∖ Lip(f ∘ c′) by (R1), and (✱) and (L1) apply. (C2): by §1.2(e) it suffices to treat a
measurable t ⊆ s ∩ im q′ for a chart q′ of X; with u = q′⁻¹(t), (✱) for q′ and for the chart
p ∘ q′ of Y gives c_f(t) = m(f ∘ q′)(u) and c_g(p(t)) = m(g ∘ p ∘ q′)(u), equal by (L2) for the
identity patch, since f ∘ q′ = g ∘ p ∘ q′ near u. On the plane, (✱) for the identity chart gives
c_f = m(f); uniqueness is (a).

**Checks.**

- The zero law gives the zero charge.
- (L2) has content: the rule f ↦ A restricted to Lip(f) satisfies (L1) but not (L2). For g
  constant, p(z) = 2z and f = g ∘ p, with s = B(0, 1), the two sides of (L2) are
  A(B(0, 2)) = 4π and A(B(0, 1)) = π. Area is not conformally invariant; the Dirichlet law of
  §3.1 carries the factor |p′|² in its density.

*Needs:* §§1.1–1.3; Mathlib `MeasureTheory.Measure.ext_iff_of_iUnion_eq_univ`,
`MeasureTheory.Measure.map`; Tau Ceti `TauCeti.existsUnique_restrict_eq`.

### Examples

- The zero charge, on every pseudometric space.
- The Dirichlet charge of §3.1, built from its plane law by §1.4(b).
- The conformal energy measures of HarmonicMapsDictionary Layer 1 (its section on conformal energy
  measures), one charge for each admissible integrand (§3.6).

### Dependencies

§1.1 needs QuasiregularMaps Layer 2 (its section on the chart calculus of local Lipschitzness) and
Mathlib's charted spaces. §1.2 needs §1.1 for its forms on surfaces and otherwise Mathlib and Tau
Ceti's covers and gluing. §1.3 needs §§1.1 and 1.2. §1.4 needs §§1.1–1.3 and Tau Ceti
`TauCeti.existsUnique_restrict_eq`.

## Layer 2: metric differentials and the Dirichlet density

This layer records the facts about metric differentials of plane maps that the Dirichlet charge uses,
defines the frame mean and the Dirichlet density, proves the conformal change law, and proves that the
density is half a trace when the target satisfies (Q).

### 2.1 Metric differentials of maps from finite-dimensional spaces

This section records the cases used of two general theorems, with their deduction.

- **(a)** Let E be a real normed space, f : E → M and x ∈ E. The speed σ_x = σ(f, x, ·) and
  metric differentiability at x depend only on the germ of f at x, the speed even where the limit
  fails. If f is metrically differentiable at x, then σ_x is its metric differential: a
  continuous seminorm, with σ_x(v) ≤ K‖v‖ when d(f(y), f(x)) ≤ K‖y − x‖ near x, and σ_x(v) is
  the value `TauCeti.metricDerivative (fun t ↦ f (x + t • v)) 0` read in ℝ, the two one-sided limits
  agreeing because σ_x(−v) = σ_x(v) (Tau Ceti `TauCeti.metricDerivative_eq_of_tendsto`). If
  g : E → F has Fréchet derivative L at x and f : F → M is metrically differentiable at g(x),
  then f ∘ g is metrically differentiable at x with σ(f ∘ g, x, v) = σ(f, g(x), Lv), and g itself
  is metrically differentiable at x with σ(g, x, v) = ‖Lv‖.
- **(b)** Let E be finite-dimensional with an additive Haar measure μ. Every map f : E → M is
  metrically differentiable at μ-almost every point of Lip(f). For every set s ⊆ Lip(f) and every
  v ∈ E, x ↦ σ_x(v) is almost everywhere measurable for the restriction of μ to s.

(OAI26SAClib, RS/DirCore.lean, defs speed and HasSpeed; Speed.lean, lemmas speed_congr,
HasSpeed.congr, HasSpeed.seminorm, HasSpeed.bound and HasSpeed.comp_eq;
RS/MetricDifferentiability/SpeedProof.lean, theorem main; RS/SpeedAE.lean, lemmas ae_hasSpeed,
ae_hasSpeed_of_lip and aemeasurable_speed.)

*Route.* (a) is the section on the metric differential of GeometricCurrents Layer G3, read with the
default κ where the limit fails. First sentence of (b): cover Lip(f) by countably many open sets
W on each of which f is Lipschitz and apply the metric differentiation theorem of
GeometricMeasureTheory Layer 1 (its section on metric differentiation) with A = W. At a good
x ∈ W, for U → u, V → v and small t > 0, the points x + tU and x + tV lie in W, the error
divided by t tends to 0 and τ_x(U − V) → τ_x(u − v), seminorms on finite-dimensional spaces being
continuous; so f is metrically differentiable at x with σ_x = τ_x. Second sentence: U = Lip(f)
is open and f is continuous on it, so for t > 0 the function equal to d(f(x + tv), f(x))/t on
U ∩ (U − tv) and to 0 elsewhere is Borel; at almost every x ∈ U these converge to σ_x(v) along
t = 1/n. Apply Mathlib `aemeasurable_of_tendsto_metrizable_ae` for μ restricted to U, then
domination of measures for s ⊆ U.

**Checks.**

- The identity of ℂ has σ_z(v) = |v|; a constant has σ_z = 0.
- The identity of ℂ into ℝ² with the norm |x| + |y| has σ_z(v) = |Re v| + |Im v|, a norm that
  does not come from an inner product.
- The map f(z) = |Re z| into ℝ has speed σ_0(v) = |Re v| at 0 but is not metrically
  differentiable there: for u = 1, v = −1 and U = u, V = v, the quotients
  d(f(t), f(−t))/t are 0, while σ_0(u − v) = 2.
- At 0 the map z ↦ |z|^(1/2) has no speed in any direction (the quotients are t^(−1/2)|v|^(1/2)),
  so σ_0 is the constant κ: off Lip(f) speeds are default values, which is why only Lip(f) is
  integrated over.

*Needs:* GeometricCurrents Layer G3 (its section on the metric differential); GeometricMeasureTheory
Layer 1 (its section on metric differentiation); Tau Ceti `TauCeti.metricDerivative`,
`TauCeti.metricDerivative_eq_of_tendsto`; Mathlib `aemeasurable_of_tendsto_metrizable_ae`.

### 2.2 The frame mean and the Dirichlet density

Let f : ℂ → M and z ∈ ℂ, with σ_z = σ(f, z, ·). The frame mean of f at z in the direction
v ∈ ℂ is F_z(v) = (σ_z(v)² + σ_z(iv)²)/2. The Dirichlet density D_f(z) is the supremum of F_z(v)
over |v| = 1 if these numbers are bounded above, and 0 otherwise (OAI26SAClib, RS/DirCore.lean, def
dirDensity; RS/Density.lean, def frameSq). Prove:

- **(a)** D_f(z) ≥ 0; D_f(z) ≤ a whenever F_z(v) ≤ a for all |v| = 1; D_f(z) = D_g(z) if f = g
  near z.
- **(b)** Let f be metrically differentiable at z. Then F_z is continuous, F_z(av) = a² F_z(v) for
  real a, and F_z(v₀) = D_f(z) for some |v₀| = 1. Also F_z(v) ≤ |v|² D_f(z) and
  σ_z(v)² ≤ 2|v|² D_f(z) for all v. Finally D_f(z) ≤ K² if d(f(w), f(z)) ≤ K|w − z| for w near z,
  K real; in particular if f is K-Lipschitz near z.
- **(c)** If z ∈ Lip(f), with no differentiability assumed, then σ_z(v)² ≤ 2 D_f(z) for every
  |v| = 1.
- **(e)** For every set s ⊆ Lip(f), D_f is almost everywhere measurable for the restriction of A
  to s.

(OAI26SAClib, RS/Density.lean, lemmas dirDensity_nonneg, dirDensity_le, dirDensity_congr,
HasSpeed.continuous_frameSq, HasSpeed.frame_unit_le, HasSpeed.exists_frame, HasSpeed.frame_smul, HasSpeed.frame_le,
HasSpeed.sq_le, HasSpeed.dir_bound, HasSpeed.dir_bound_lip, LipAt.speed_sq_le and
aemeasurable_dirDensity.) The conformal change, item (d) of the density's theory, is §2.3.

*Route.* (a): the numbers F_z(v) are nonnegative and the unit circle is not empty; speeds depend on
germs (§2.1(a)). (b): σ_z is a continuous seminorm (§2.1(a)), so F_z is continuous and homogeneous
of degree 2 and attains its maximum on the compact circle; for v ≠ 0 apply this to v/|v|; also
σ_z(v)² ≤ 2F_z(v). Under the bound, 0 ≤ σ_z(v) ≤ K for |v| = 1, so F_z ≤ K² there. (c): let f
be K-Lipschitz near z and C = max(K, |κ|). For |w| = 1 the quotients d(f(z + tw), f(z))/t lie
in [0, K] for small t > 0, so σ_z(w) ∈ [0, K] if the limit exists and σ_z(w) = κ otherwise. So
F_z ≤ C² on the circle, D_f(z) is a true supremum and σ_z(v)² ≤ 2F_z(v) ≤ 2D_f(z). (e): for a
dense sequence (dₙ) of the unit circle each z ↦ F_z(dₙ) is almost everywhere measurable on s
(§2.1(b)), hence so is their supremum (Mathlib `AEMeasurable.iSup`); at the points of metric
differentiability, almost all of s, it equals D_f(z) by continuity of F_z.

**Checks.**

- A constant has D = 0; the identity of ℂ has F_z = 1 and D = 1; Re z into ℝ has
  F_z(e^(iθ)) = (cos²θ + sin²θ)/2 and D = ½.
- The linear map x + iy ↦ 2x + iy of ℂ has σ(e^(iθ))² = 4cos²θ + sin²θ, so F = 5/2 in every
  direction and D = 5/2, while the supremum of σ² over the circle is 4: the density is not the
  squared operator norm.
- For the identity of ℂ into ℝ² with the norm |x| + |y|, F_z(e^(iθ)) = 1 + |sin 2θ|, so D = 2
  is reached only at the diagonal frames while F_z(1) = 1: the maximum over frames is not the value
  at a fixed frame. The bound of (b) is sharp here, the map being √2-Lipschitz.

*Needs:* §2.1; Mathlib `AEMeasurable.iSup`, `IsCompact.exists_isMaxOn`.

### 2.3 Conformal change

Prove the conformal covariance of isotropic homogeneous integrands. Let E be a finite-dimensional real
inner product space, G a subgroup of its orthogonal group, α > 0 real and I a function on the
continuous seminorms of E with values in [0, ∞) such that I(λτ) = λ^α I(τ) for λ ≥ 0 and
I(τ ∘ R) = I(τ) for R ∈ G. Let h : E → E be Fréchet differentiable at x with derivative λR,
λ ≥ 0, R ∈ G, and let g : E → M be metrically differentiable at h(x). Then g ∘ h is metrically
differentiable at x and I(σ(g ∘ h, x, ·)) = λ^α I(σ(g, h(x), ·)).

Prove the case of the plane. Let I(τ) be the maximum over |v| = 1 of (τ(v)² + τ(iv)²)/2; it is
homogeneous of degree 2 and invariant under the whole orthogonal group of the plane, and
I(σ_z) = D_f(z) at points of metric differentiability (§2.2(b)). So:

- if p : ℂ → ℂ is real Fréchet differentiable at z with derivative λR, λ ≥ 0 and R orthogonal,
  and f is metrically differentiable at p(z), then f ∘ p is metrically differentiable at z and
  D_(f∘p)(z) = λ² D_f(p(z));
- in particular, if p has complex derivative a at z and f is metrically differentiable at p(z),
  then f ∘ p is metrically differentiable at z and

  D_(f∘p)(z) = |a|² D_f(p(z)); (2)
- if f is metrically differentiable at z̄, then f ∘ conj is metrically differentiable at z and
  D_(f∘conj)(z) = D_f(z̄).

(OAI26SAClib, RS/Density.lean, lemmas HasSpeed.dir_comp and HasSpeed.conj, which prove the last two
items directly.)

*Route.* General statement: by the chain rule of §2.1(a), `σ(g ∘ h, x, v) = σ(g, h(x), λRv) =
λ σ(g, h(x), Rv); apply homogeneity and invariance. Plane: a rotation v ↦ ωv, |ω| = 1`, carries the
frame (v, iv) to (ωv, iωv); conjugation carries it to (v̄, −iv̄), whose mean is that at v̄ since
seminorms are even. Both permute the unit circle, and with conjugation the rotations make up the
orthogonal group. As a real map, a complex derivative a is |a| times the rotation by a/|a| (the
identity if a = 0), and conjugation is its own derivative.

**Checks.**

- For f the identity and p(z) = az, both sides of (2) are |a|²; for a = 0 both are 0.
- For p(z) = 2z̄ and f the identity, λ = 2 and D_p = 4.
- No law of the form (2) holds for non-conformal p: for p(x + iy) = 2x + iy and f the identity,
  D_(f∘p) = 5/2 (§2.2, Checks), which is neither |det| D_f = 2 nor ‖Dp‖² D_f = 4.

*Needs:* §§2.1 and 2.2; GeometricCurrents Layer G3 (its section on the metric differential).

### 2.4 The density is half a trace under the quadruple inequality

Let M satisfy (Q), for instance a CAT(0) space, and let f : ℂ → M be metrically differentiable at
z. Then F_z(v) = |v|² F_z(1) for every v ∈ ℂ, and

D_f(z) = (σ_z(1)² + σ_z(i)²)/2. (3)
(OAI26SAClib, RS/Trace.lean, lemmas HasSpeed.frame and HasSpeed.trace, proved there under a stronger
hypothesis on M from which the library derives (Q) and nothing else; Bus.lean, theorem quad.)

*Route.* (Q) gives the quadrilateral inequality by 2ab ≤ a² + b². By the infinitesimal
parallelogram law of HarmonicMapsDictionary Layer 1 (its section on the infinitesimal parallelogram
law), q = σ_z² satisfies q(a + bi) = a² q(1) + b² q(i) + ab β for real a, b, with
β = q(1 + i) − q(1) − q(i). For v = a + bi, iv = −b + ai, so q(v) + q(iv) = (a² + b²)(q(1) + q(i)).
So F_z is constant on the unit circle and (3) follows from §2.2(a) and (b).

**Checks.**

- The identity of ℂ, a CAT(0) space: both sides of (3) are 1.
- f(z) = |Re z| into ℝ at a point with Re z ≠ 0: both sides are ½.
- Without (Q) (3) fails: for the identity of ℂ into ℝ² with the norm |x| + |y|, the left side
  is 2 and the right side is (1 + 1)/2 = 1 (§2.2, Checks).

*Needs:* §§2.1 and 2.2; HarmonicMapsDictionary Layer 1 (its section on the infinitesimal
parallelogram law); CATZeroSpaces §1.3; Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`.

### Examples

- Linear maps ℂ → ℝⁿ: D = ½‖L‖²_F, constant in the frame (§3.6).
- The identity into (ℝ², |x| + |y|): D = 2, frame mean between 1 and 2.

### Dependencies

§2.1 needs GeometricCurrents Layer G3 (its section on the metric differential) and
GeometricMeasureTheory Layer 1 (its section on metric differentiation). §2.2 needs §2.1. §2.3 needs
§§2.1 and 2.2. §2.4 needs §§2.1 and 2.2, HarmonicMapsDictionary Layer 1 (its section on the
infinitesimal parallelogram law) and CATZeroSpaces §1.3.

## Layer 3: the Dirichlet charge

This layer constructs the Dirichlet charge from its plane law, proves its formulas and bounds on the
plane and on surfaces, its form under (Q), and compares it with the other normalisations of the
energy.

### 3.1 Existence and uniqueness

Prove that on every metric space M there is exactly one charge dir = dir^M, the Dirichlet charge,
such that for every f : ℂ → M and every measurable s ⊆ ℂ

dir_f(s) = ∫ over s ∩ Lip(f) of D_f dA. (4)
(OAI26SAClib, RS/DirCore.lean, defs dirLaw and dir; RS/DirBasic.lean, lemmas dir_law and
dir_mass_eq. The library takes dir by choice among the charges with this property; by §1.4(a) there
is only one.)

*Route.* By §1.4(b) it suffices that m(f), the measure s ↦ ∫ over s ∩ Lip(f) of D_f dA, is a plane law; its
integrand is almost everywhere measurable on Lip(f) (§2.2(e)). (L1) is clear. (L2): let p, f, g,
s be as there and s′ = s ∩ Lip(f). For z ∈ s, p(z) ∈ Lip(g) if and only if z ∈ Lip(f) (§1.1,
(R2) and (R3)), so p(s) ∩ Lip(g) = p(s′). On dom p, p is injective and holomorphic, so Tau Ceti
`TauCeti.lintegral_image_eq_lintegral_enorm_deriv_sq_mul` gives
∫ over p(s′) of D_g dA = ∫ over s′ of |p′(z)|² D_g(p(z)) dA(z). At almost every z ∈ s′, f is metrically
differentiable (§2.1(b)); hence so is g ∘ p, and so is g at p(z) (§2.1(a) with the local inverse
of p). Then D_f(z) = D_(g∘p)(z) = |p′(z)|² D_g(p(z)) by §2.2(a) and (2).

**Checks.**

- The identity of ℂ has dir = A, so dir_id(B(0, 1)) = π.
- A constant map has dir = 0.

*Needs:* §§1.1, 1.2, 1.4, 2.1, 2.2 and 2.3; Tau Ceti `TauCeti.lintegral_image_eq_lintegral_enorm_deriv_sq_mul`;
Mathlib `MeasureTheory.Measure.withDensity`.

### 3.2 Formulas and bounds on the plane

Let f : ℂ → M and let s ⊆ ℂ be measurable. Prove:

- dir_f is absolutely continuous with respect to A;
- if s ⊆ Lip(f), then dir_f(s) = ∫ over s of D_f dA;
- if moreover dir_f(s) < ∞, then D_f and, for each v ∈ ℂ, z ↦ σ_z(v)² are integrable on s;
- independently of finiteness, if s ⊆ Lip(f) and every z ∈ s has d(f(w), f(z)) ≤ K|w − z| for w
  near z, K real, then dir_f(s) ≤ K² A(s);
- if f is K-Lipschitz on a set that is a neighbourhood of every point of s, then
  dir_f(s) ≤ K² A(s);
- as real numbers, for s ⊆ Lip(f), dir_f.real s = ∫ over s of D_f dA (Bochner integral), an infinite measure
  and the integral of a non-integrable function both being read as 0.

(OAI26SAClib, RS/DirBasic.lean, lemmas dir_ac, dir_mass, dir_mass_real, integrable_dirDensity,
integrable_speed_sq, dir_mass_bound and dir_mass_bound_lip.)

*Route.* Absolute continuity and the formula follow from (4) by Mathlib
`MeasureTheory.withDensity_apply` and restriction. The real version uses
`MeasureTheory.Measure.real` and `MeasureTheory.integral_eq_lintegral_of_nonneg_ae` with §2.2(a) and (e).
Integrability: D_f ≥ 0 is almost everywhere measurable on s with finite integral, and
σ_z(v)² ≤ 2|v|² D_f(z) almost everywhere on s (§§2.1(b) and 2.2(b)), the left side being almost
everywhere measurable. Bounds: D_f ≤ K² at the points of metric differentiability of s
(§2.2(b)); in the last bound s ⊆ Lip(f).

**Checks.**

- For the identity into (ℝ², |x| + |y|), which is √2-Lipschitz, dir_f(s) = 2A(s): the Lipschitz
  bound is attained.
- For the identity of ℂ and s = ℂ, dir_f(ℂ) = ∞, its real mass is 0, and ∫_ℂ 1 dA is 0 as a
  Bochner integral of a non-integrable function: the real formula holds with both sides 0.

*Needs:* §§2.1, 2.2 and 3.1; Mathlib `MeasureTheory.withDensity_apply`, `MeasureTheory.Measure.real`,
`MeasureTheory.integral_eq_lintegral_of_nonneg_ae`.

### 3.3 The Dirichlet charge on surfaces

Let X be a second countable surface and f : X → M. Prove: if x ∈ Reg(f), then dir_f is finite
on a neighbourhood of x; dir_f(s) < ∞ for every compact s ⊆ Reg(f); dir_f = 0 if f is constant;
dir_f({x}) = 0 for every x ∈ X (OAI26SAClib, RS/DirBasic.lean, lemmas NiceAt.dir_finite,
dir_mass_lt_top, dir_const and the instance dir_nullSingletonClass).

*Route.* Take a chart c with c(0) = x; by (R1) f ∘ c is K-Lipschitz on some B(0, r) ⊆ dom c.
Then dir_f(c(B(0, r))) = dir_(f∘c)(B(0, r)) ≤ K² A(B(0, r)) by §1.3(ii) and §3.2, and c(B(0, r)) is a
neighbourhood of x. A compact set is covered by finitely many such neighbourhoods. Constants: by
§1.2(c) and §1.3(ii) it suffices to treat plane maps, where §3.2 applies with K = 0. Points:
dir_f({x}) = dir_(f∘c)({0}) = 0 by absolute continuity.

**Checks.**

- Regularity in the compact bound is needed: for f(z) = log|z| (and f(0) = 0) into ℝ,
  Reg(f) = ℂ ∖ {0}, D_f(z) = 1/(2|z|²) and dir_f(B̄(0, 1)) = π ∫ from 0 to 1 of dr/r = ∞.
- Injectivity in §1.3(iii) is needed: for p(z) = z² on s = {1 < |z| < 2}, a local biholomorphism at
  every point of s and two-to-one, dir_id(p(s)) = A({1 < |w| < 4}) = 15π while
  dir_p(s) = ∫ over s of 4|z|² dA = 30π.

*Needs:* §§1.1–1.3, 3.1 and 3.2.

### 3.4 The Dirichlet charge under the quadruple inequality

If M satisfies (Q), f : ℂ → M and s ⊆ Lip(f) is measurable, prove that the real mass satisfies
dir_f.real s = ∫ over s of (σ_z(1)² + σ_z(i)²)/2 dA(z), and that the same equality holds in [0, ∞] with
dir_f(s) and the lower integral of the same function (OAI26SAClib, RS/Trace.lean, lemma
dir_mass_real_trace, proved there under the stronger hypothesis on M of §2.4).

*Route.* At almost every point of s the map is metrically differentiable (§2.1(b)), and there (3)
gives D_f as half the trace; integrate by §3.2.

**Checks.**

- Without (Q) the formula fails: for the identity into (ℝ², |x| + |y|) the right side is A(s) and
  dir_f(s) = 2A(s).

*Needs:* §§2.1, 2.4 and 3.2.

### 3.5 The symmetric derivative at a point

Define the symmetric derivative of a measure μ on ℂ at z, with respect to area and with closed
disks: it is a ∈ ℝ when a ≥ 0 and μ(B̄(z, r))/A(B̄(z, r)) → a as r → 0+ (OAI26SAClib,
RS/DirCore.lean, structure HasDensityAt). Mathlib `Besicovitch.ae_tendsto_rnDeriv` gives the
convergence of such ratios: for every locally finite measure μ on ℂ, for A-almost every z,
μ(B̄(z, r))/A(B̄(z, r)) tends as r → 0+ to the Radon–Nikodym derivative of μ with respect to A,
a value in [0, ∞]; this is the case of ℂ of the statement for two locally finite measures on a
second countable metric space with the Besicovitch covering property. The symmetric derivative at z
asks in addition that the limit exist at that point and be a finite real number.

Prove: if f : ℂ → M is locally Lipschitz, then at A-almost every z the symmetric derivative of
dir_f exists and equals D_f(z).

*Route.* dir_f is locally finite (§3.3) and equals A with density D_f (§3.2), so its
Radon–Nikodym derivative is D_f almost everywhere (Mathlib
`MeasureTheory.Measure.rnDeriv_withDensity₀`), a finite real number; apply
`Besicovitch.ae_tendsto_rnDeriv`.

**Checks.**

- For μ = A the symmetric derivative is 1 at every point.
- The Dirac mass at 0 has no symmetric derivative at 0: the ratios are 1/(πr²) → ∞.

*Needs:* §§3.2 and 3.3; Mathlib `Besicovitch.ae_tendsto_rnDeriv`,
`MeasureTheory.Measure.rnDeriv_withDensity₀`.

### 3.6 Comparison with other normalisations of the energy

Prove:

- **Smooth maps.** If f : ℂ → F has Fréchet derivative L at z, F a real inner product space, then
  D_f(z) = ½‖L‖²_F, the squared Frobenius norm of L; so D_f agrees with Tau Ceti
  `TauCeti.mapDirichletEnergyDensity` for maps of the plane into Euclidean targets, and for a real
  function D_f is half the integrand of Tau Ceti `TauCeti.Manifold.dirichletEnergy`. The identity of
  ℂ has Dirichlet charge A.
- **Conformal energy measures.** Let Φ(τ) be the maximum over |v| = 1 of (τ(v)² + τ(iv)²)/2 on the
  continuous seminorms of ℂ. It is Borel for the topology of pointwise convergence (a supremum over a
  countable dense set of directions), monotone for the pointwise order, and Φ(τ(a·)) = |a|² Φ(τ) for
  complex a (rotation of the circle and real scaling). The conformal energy measure E_Φ of
  HarmonicMapsDictionary Layer 1 (its section on conformal energy measures) is dir, the two densities
  agreeing in every chart almost everywhere on the locally Lipschitz locus, and the comparison stated
  there for this Φ is the inequality (6) of §4.6.
- **Korevaar–Schoen energy.** Let Ω ⊆ ℂ be open with the flat metric, a second countable surface,
  X a complete metric space and f : Ω → X locally Lipschitz. Then f lies in W^(1,2)_loc(Ω, X) of
  HarmonicMapsDictionary §1.2, its energy density there is z ↦ (1/π)∫ from 0 to 2π of σ_z(e^(iθ))² dθ, twice the
  circle average of the frame mean F_z, and for every open U ⊆ Ω its energy satisfies
  E(f; U) = ∫ over U of (1/2π)∫ from 0 to 2π of F_z(e^(iθ)) dθ dA(z) ≤ dir_f(U), with equality when X satisfies (Q).

*Route.* Smooth maps: σ_z(v) = ‖Lv‖ (§2.1(a)), and for |v| = 1 the pair (v, iv) is an orthonormal
basis, so F_z(v) = ½‖L‖²_F by Tau Ceti `TauCeti.UnitarilyInvariantSeminorm.sq_frobenius_apply`,
constant in v; Tau Ceti `TauCeti.mapDirichletEnergyDensity_eq_sum` is the same sum. Conformal energy
measures: both are charges (§3.1 and the section cited) with densities D_(f∘c) and Φ(σ(f ∘ c, z, ·))
in each chart, equal at points of metric differentiability by §2.2(b), so almost everywhere on
Lip(f ∘ c) by §2.1(b); apply §1.4(a). Korevaar–Schoen: the flat exponential map is (z, w) ↦ z + w
and c₂ = 1/π, so for z in the support of φ ∈ C_c(Ω) and small ε the approximate density is
(1/π)∫ from 0 to 2π of d(f(z), f(z + εe^(iθ)))²/ε² dθ. A compact set has a neighbourhood on which f is
Lipschitz, so f is locally L² and these densities are bounded on it uniformly in small ε; at
almost every z the integrand tends to σ_z(e^(iθ))² for every θ (§2.1(b)), and dominated convergence
in θ and in z gives the density; the supremum over φ is the integral over U by monotone
convergence. The substitution θ ↦ θ + π/2 shows
(1/2π)∫ σ_z(e^(iθ))² dθ = (1/2π)∫ F_z(e^(iθ)) dθ ≤ D_f(z), with equality under (Q) by §2.4.

**Checks.**

- The map x + iy ↦ (2x, y) into ℝ² has ‖L‖²_F = 5 and D = 5/2, as in HarmonicMapsDictionary's
  witness |A|² = 5.
- For the identity into (ℝ², |x| + |y|), half the Korevaar–Schoen density is the circle average
  (1/2π)∫ from 0 to 2π of (1 + |sin 2θ|) dθ = 1 + 2/π, strictly less than D = 2.
- For the identity of ℂ, the Korevaar–Schoen energy density of HarmonicMapsDictionary §1.2 is 2, the
  density ½|du|² of its §1.1 is 1, and D = 1.

*Needs:* §§1.4, 2.1, 2.2, 2.4, 3.1 and 3.2; HarmonicMapsDictionary §§1.1 and 1.2; HarmonicMapsDictionary Layer 1
(its section on conformal energy measures); Tau Ceti
`TauCeti.UnitarilyInvariantSeminorm.sq_frobenius_apply`, `TauCeti.mapDirichletEnergyDensity_eq_sum`,
`TauCeti.Manifold.dirichletEnergy`; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`.

### Examples

- The identity of ℂ: dir = A.
- A C¹ map of a plane domain into ℝⁿ: dir_f(s) = ∫ over s of ½‖Df‖²_F dA.
- The identity into (ℝ², |x| + |y|): dir = 2A, while the Korevaar–Schoen energy is (1 + 2/π)A.

### Dependencies

§3.1 needs Layer 1 (§§1.1, 1.2 and 1.4) and §§2.1–2.3. §3.2 needs §§2.1, 2.2 and 3.1. §3.3 needs
§§1.1–1.3, 3.1 and 3.2. §3.4 needs §§2.1, 2.4 and 3.2. §3.5 needs §§3.2 and 3.3. §3.6 needs §§1.4,
2.1, 2.2, 2.4, 3.1 and 3.2, HarmonicMapsDictionary §§1.1 and 1.2 and HarmonicMapsDictionary Layer 1 (its section
on conformal energy measures).

## Layer 4: costs and comparison

In §4.1 a cost and its operations use any measurable space X of the chosen universe. Frame tests and
their calculus (§§4.1 and 4.2) use a surface X with any measurable structure, measures being evaluated
by outer measure on arbitrary sets. Costs of maps and the comparisons (§§4.3–4.6) use second countable
surfaces with the Borel structure.

### 4.1 Costs and frame tests

A cost on X is a pair e = (δ, μ) of a function δ : X × X → ℝ, of which no symmetry, sign or
regularity is assumed, and a measure μ on X. Costs are added componentwise, k · e = (kδ, kμ) for
real k ≥ 0, and 0 = (0, 0). The cost of a map f : X → M is
cost(f) = ((x, y) ↦ d(f(x), f(y))², dir_f) (OAI26SAClib, RS/Compare.lean, structure Cost and def cost).

Let s ⊆ X be any set and 𝒫 a property of pairs (a, φ) of a real number and a function φ : ℂ → ℝ.
The cost e = (δ, μ) has frame data with 𝒫 on s if for every chart c of X and every measurable
u ⊆ dom c with c(u) ⊆ s there is a function m : ℂ → ℝ, almost everywhere measurable for the
restriction of A to u, such that μ(c(u)) = ∫ over u of max(m, 0) dA and such that for almost every z ∈ u:
m(z) ≥ 0, and there is q : ℂ → ℝ with

- **(i)** δ(c(z + r g(r)), c(z))/r² → q(v) as r → 0+, for every v ∈ ℂ and every function g : ℝ → ℂ
  with g(r) → v as r → 0+;
- **(ii)** q̄(v) ≤ m(z) for every |v| = 1, where q̄(v) = (q(v) + q(iv))/2;
- **(iii)** 𝒫(m(z), q̄).

The cost e is frame-bounded on s if this holds with 𝒫 always true; frame-attained on s if it
holds with 𝒫(a, φ): φ(v) = a for some |v| = 1; frame-exact on s if it holds with 𝒫(a, φ):
φ(v) = a for all |v| = 1 (OAI26SAClib, RS/Compare.lean, defs Has, Ready, Attained and Exact).

**Checks.**

- On s = ∅ every cost is frame-exact.
- On a one-point set {x} a cost (δ, μ) is frame-exact if μ({x}) = 0 and is not frame-bounded
  otherwise, whatever δ is: the sets u are ∅ and points, of area 0.
- The function q in (i) is determined by δ, c and z (take g constant), so frame data test δ
  and not only μ.

*Needs:* §§1.1 and 3.1 (for the cost of a map); Mathlib `MeasureTheory.Measure`, `AEMeasurable`.

### 4.2 The calculus of frame tests

Prove: frame data with 𝒫 give frame data with any predicate implied by 𝒫, with the same witnesses.
Frame-exact implies frame-attained, which implies frame-bounded; 0 is frame-exact on every s. If e
has frame data with 𝒫 and e′ with 𝒫′ on s, and 𝒫(a, φ) and 𝒫′(a′, φ′) together imply
𝒫″(a + a′, φ + φ′), then e + e′ has frame data with 𝒫″ on s; so a sum of frame-bounded costs is
frame-bounded, a sum of frame-exact costs is frame-exact, and the sum of a frame-attained and a
frame-exact cost, in either order, is frame-attained. If e has frame data with 𝒫 on s and
𝒫(a, φ) implies 𝒫′(ka, kφ) for all a, φ at a fixed k ≥ 0, then k · e has frame data with 𝒫′
on s; so the three classes are stable under k ·, k ≥ 0 (OAI26SAClib, RS/Compare.lean, lemmas
Has.imp, Exact.attained, Attained.ready, exact_zero, Has.add, Ready.add, Attained.add,
Exact.add_attained, Exact.add, Has.smul and the three smul lemmas).

*Route.* Frame-exact gives frame-attained at v = 1. For zero take m = q = 0. For the sum take, for
the same c and u, the functions m + m′ and q + q′: the measures add since m, m′ ≥ 0 almost
everywhere on u, the limits (i) add, (ii) adds, and the mean of q + q′ is q̄ + q̄′. For k · e take
km and kq.

**Checks.**

- The sum of two frame-attained costs need not be frame-attained, which is why only the three sums
  above are stated. Let f be the identity of ℂ into ℝ² with the norm |x| + |y| and ρ the
  rotation z ↦ e^(iπ/4) z. By §4.3 cost(f) and cost(f ∘ ρ) are frame-attained on ℂ; in the
  identity chart their functions are m = m′ = 2, q̄(e^(iθ)) = 1 + |sin 2θ| and
  q̄′(e^(iθ)) = 1 + |cos 2θ|. For the sum the function m is forced to be 4 almost everywhere by its
  measure 4A, and the limits (i) force the sum q̄ + q̄′, whose largest value on the unit circle is
  2 + √2 < 4, reached at θ = π/8. So the sum is frame-bounded and not frame-attained.

*Needs:* §4.1.

### 4.3 Costs of maps

Let f : X → M and s ⊆ Reg(f). Prove that any predicate holding for (D_h(z), F_z) at every point of
metric differentiability of every h : ℂ → M gives frame data for cost(f) on s. In particular
cost(f) is frame-attained on s, with m = D_(f∘c) and q = σ(f ∘ c, z, ·)² in each chart c; and if
M satisfies (Q), cost(f) is frame-exact on s (OAI26SAClib, RS/Compare.lean, lemmas
attained_cost, ready_cost and exact_cost, the last under the stronger hypothesis on M of §2.4).

*Route.* Let c, u be as in §4.1; u ⊆ Lip(f ∘ c) by (R1). dir_f(c(u)) = dir_(f∘c)(u) = ∫ over u of D_(f∘c) dA
by §1.3(ii) and §3.2, and D_(f∘c) ≥ 0 is almost everywhere measurable on u (§2.2). At almost every
z ∈ u, f ∘ c is metrically differentiable (§2.1(b)): (i) is the square of the joint limit of
metric differentiability with U = g(r) and V = 0; (ii) is F_z ≤ D on the unit circle (§2.2(b));
(iii) for a general predicate is its assumed validity at (D_h(z), F_z) with h = f ∘ c; the maximum
is attained (§2.2(b)); under (Q), F_z = D on the unit circle (§2.4).

**Checks.**

- For the identity f of ℂ into ℝ² with the norm |x| + |y|, take the identity chart and
  u = B(0, 1). The limits (i) force q(v) = (|Re v| + |Im v|)²; since q(iv) = q(v), q̄ = q runs
  from 1 to 2 on the unit circle, so no value m(z) equals all its values. So cost(f) is not
  frame-exact on ℂ, while it is frame-attained on ℂ.

*Needs:* §§1.1, 1.3, 2.1, 2.2, 2.4, 3.2, 4.1 and 4.2.

### 4.4 The tangent cone of a measurable set at almost every point

Let E be a finite-dimensional real normed space with an additive Haar measure μ, and u ⊆ E
measurable. Prove that at μ-almost every z ∈ u the adjacent tangent cone of u is the whole space:
every v ∈ E is the limit as r → 0+ of points g(r) with z + r g(r) ∈ u for all sufficiently small
r > 0 (OAI26SAClib, RS/Compare.lean, the private lemma tangent, for E = ℂ).

*Route.* Almost every point of u is a density point of u (Mathlib
`Besicovitch.ae_tendsto_measure_inter_div`). At a density point z, u meets z + r t for all small
r > 0, for every measurable t of positive measure (Mathlib
`MeasureTheory.Measure.eventually_nonempty_inter_smul_of_density_one`). Take t = B(v, 1/n) and radii
rₙ ≤ 1/n, decreasing, below which the intersection is nonempty. For r ∈ [rₙ₊₁, rₙ) pick
g(r) ∈ B(v, 1/n) with z + r g(r) ∈ u, and put g(r) = 0 for other r. The library's route for
E = ℂ instead differentiates the distance to u, which is 1-Lipschitz (Mathlib
`Metric.lipschitz_infDist_pt`), has a local minimum with derivative zero at almost every point of u
(`IsLocalMin.fderiv_eq_zero`), and chooses points of u within that distance plus r².

**Checks.**

- For u = {Re z ≥ 0} in ℂ, at the boundary point 0 the adjacent tangent cone is the half-plane
  {Re v ≥ 0}, not ℂ; the boundary is null, so this does not contradict the statement.
- For u a product C × C of fat Cantor sets, of positive area and empty interior, the statement holds
  at almost every point although no point of u is interior.

*Needs:* Mathlib `Besicovitch.ae_tendsto_measure_inter_div`,
`MeasureTheory.Measure.eventually_nonempty_inter_smul_of_density_one`.

### 4.5 Comparison of costs

Let X be second countable, s ⊆ X measurable, e = (δ, μ) frame-attained on s and e′ = (δ′, μ′)
frame-bounded on s, and let every x ∈ s have a neighbourhood W with δ(y, x) ≤ δ′(y, x) for all
y ∈ s ∩ W. Prove

μ(s) ≤ μ′(s). (5)
This holds in particular if δ(x, y) ≤ δ′(x, y) for all x, y ∈ s (OAI26SAClib, RS/Compare.lean,
lemmas Attained.le_local and Attained.le).

*Route.* By §1.2(c) for ≤ it suffices to prove μ(c(u)) ≤ μ′(c(u)) for c, u as in §4.1. Take m,
m′ there. At almost every z ∈ u there are q, q′ as in §4.1, a unit v₀ with q̄(v₀) = m(z), and
§4.4 holds at z. For w ∈ ℂ take g from §4.4. The points c(z + r g(r)) eventually lie in
c(u) ⊆ s and tend to c(z) ∈ s, so δ ≤ δ′ at (c(z + r g(r)), c(z)) for small r; dividing by r²,
(i) gives q(w) ≤ q′(w). So m(z) = q̄(v₀) ≤ q̄′(v₀) ≤ m′(z); integrate over u.

**Checks.**

- For e = e′ frame-attained, (5) is an equality.
- Attainment of the smaller cost is needed. On X = ℂ the cost e = (0, A) is frame-bounded (in a
  chart c take m = |c′|², by Tau Ceti `TauCeti.lintegral_image_eq_lintegral_enorm_deriv_sq_mul`, and
  q = 0) but not frame-attained (q̄ = 0 < |c′|² = m), and e′ = 0 is frame-exact with δ = δ′ = 0;
  on s = B(0, 1), μ(s) = π > 0 = μ′(s).

*Needs:* §§1.2, 4.1 and 4.4.

### 4.6 Comparison of Dirichlet charges

Let X be second countable and s ⊆ X measurable. Prove:

- **(a)** Let f : X → M be any map, g : X → N with s ⊆ Reg(g), k ≥ 0 real, and let every x ∈ s
  have a neighbourhood W with d(f(y), f(x)) ≤ k d(g(y), g(x)) for all y ∈ s ∩ W. Then

  dir_f(s) ≤ k² dir_g(s). (6)
  No regularity of f is assumed, and the points y are taken in s only. In particular (6) holds if
  d(f(x), f(y)) ≤ k d(g(x), g(y)) for all x, y ∈ s.
- **(b)** If s ⊆ Reg(f) ∩ Reg(g) and d(f(x), f(y)) = d(g(x), g(y)) for all x, y ∈ s, then
  dir_f(s) = dir_g(s). In particular dir_f(s) = dir_f′(s) if f, f′ : X → M agree on s and
  s ⊆ Reg(f) ∩ Reg(f′).
- **(c)** If d(f(x), f(y)) = d(g(x), g(y)) for all x, y ∈ X, then dir_f = dir_g, with no regularity
  assumed.

(OAI26SAClib, RS/Compare.lean, lemmas dir_le_local, dir_le, dir_le', dir_eq, dir_congr and
dir_eq_of_dist_eq.)

*Route.* (a): let t = s ∩ Reg(f), measurable with dir_f(s) = dir_f(t) by (C1). On t, cost(f) is
frame-attained and k² · cost(g) is frame-bounded (§§4.2 and 4.3), and
d(f(y), f(x))² ≤ k² d(g(y), g(x))² for y ∈ t near x ∈ t. By (5),
dir_f(t) ≤ k² dir_g(t) ≤ k² dir_g(s). (b): (6) twice with k = 1. (c): Reg(f) = Reg(g) by (R4) with
C = 1; for measurable s both measures of s are those of s ∩ Reg(f) by (C1), where (b) applies.

**Checks.**

- For f = g and k = 1, (6) reads dir_f(s) ≤ dir_f(s).
- For k = 0 the hypothesis says that f is locally constant along s, and (6) reads dir_f(s) = 0,
  also when dir_g(s) = ∞: for f(z) = max(Re z, 0) and g the identity of ℂ on the half-plane
  s = {Re z ≤ 0}, dir_g(s) = A(s) = ∞ and dir_f(s) = 0.
- Regularity of the dominating map is needed. Let N be ℂ with the metric |a − b|^(1/2), g the
  identity of ℂ into N and f the identity of ℂ. For |y − x| ≤ 1,
  d(f(y), f(x)) ≤ d(g(y), g(x)), but g is nowhere locally Lipschitz, so Reg(g) = ∅ and dir_g = 0
  by (C1), while dir_f(B(0, 1)) = π.

*Needs:* §§1.1, 1.3, 3.1, 4.2, 4.3 and 4.5.

### Examples

- The cost of the identity of ℂ into (ℝ², |x| + |y|): frame-attained, not frame-exact.
- The cost (0, A) on ℂ: frame-bounded, not frame-attained.
- Isometric maps f, g in the sense of (c): equal Dirichlet charges.

### Dependencies

§4.1 needs §§1.1 and 3.1. §4.2 needs §4.1. §4.3 needs §§1.1, 1.3, 2.1, 2.2, 2.4, 3.2, 4.1 and 4.2. §4.4
needs only Mathlib. §4.5 needs §§1.2, 4.1 and 4.4. §4.6 needs §§1.1, 1.3, 3.1, 4.2, 4.3 and 4.5.

## Layer 5: Taylor coefficients

This layer is independent of the others. It records Taylor series at a point as formal power series,
their order and the Cauchy bound for their coefficients.

### 5.1 The Taylor series at a point

For f : ℂ → ℂ and z ∈ ℂ let T_z f be the Taylor series at 0 of ClassicalArithmeticCompletion
§2.5 applied to w ↦ f(z + w). Prove that its n-th coefficient is f⁽ⁿ⁾(z)/n!, where f⁽ⁿ⁾ is
Mathlib's `iteratedDeriv` (each differentiation gives 0 at points where the function is not
differentiable), by Mathlib `iteratedDeriv_comp_const_add`; that T_z f depends only on the germ of f
at z (Mathlib `Filter.EventuallyEq.iteratedDeriv_eq`); that its constant term is f(z); and that for
f, g and a finite family (fᵢ) of functions analytic at z and every n ∈ ℕ,
T_z(f + g) = T_z f + T_z g, T_z(Σᵢ fᵢ) = Σᵢ T_z fᵢ, T_z(f g) = T_z f · T_z g and T_z(fⁿ) = (T_z f)ⁿ;
a constant function with value a has series a, and T_z id = z + X. For f analytic at z,
T_z f = TauCeti.taylorSeries f z, the two having the coefficients f⁽ⁿ⁾(z)/n! (Tau Ceti
`AnalyticAt.coeff_taylorSeries_eq_iteratedDeriv_div`); Tau Ceti's series is defined through iterated
divided differences for every f. (OAI26SAClib, BSD/P4/Interp/Taylor.lean, def taylor, which
takes the coefficients f⁽ⁿ⁾(z)/n! directly, and lemmas coeff_taylor, constantCoeff_taylor,
taylor_congr, taylor_const, taylor_add, taylor_mul, taylor_pow, taylor_sum and taylor_id.)

*Route.* Translation preserves sums, products and analyticity at corresponding points, so the laws of
ClassicalArithmeticCompletion §2.5 at 0 give those at z; finite sums and powers follow by induction.
The same laws are Tau Ceti `TauCeti.taylorSeries_add`, `TauCeti.taylorSeries_mul`,
`TauCeti.taylorSeries_sum`, `TauCeti.taylorSeries_pow`, `TauCeti.taylorSeries_const`,
`TauCeti.taylorSeries_congr` and `TauCeti.constantCoeff_taylorSeries` through the identification.

**Checks.**

- T_1(w ↦ w²) = (1 + X)² = 1 + 2X + X², with coefficients f(1) = 1, f′(1)/1! = 2, f″(1)/2! = 1;
  without the division by n! the last coefficient would be 2.
- T_z id = z + X, and at z = 0 it is ClassicalArithmeticCompletion's T(id) = X.

*Needs:* ClassicalArithmeticCompletion §2.5; Mathlib `iteratedDeriv`, `iteratedDeriv_comp_const_add`,
`Filter.EventuallyEq.iteratedDeriv_eq`; Tau Ceti `TauCeti.taylorSeries`,
`AnalyticAt.coeff_taylorSeries_eq_iteratedDeriv_div`.

### 5.2 Order and the Cauchy bound

Prove:

- **(a) Order.** If f is analytic at z, the order of the power series T_z f (Mathlib's
  `PowerSeries.order`) equals the order of vanishing `analyticOrderAt f z`, in ℕ ∪ {∞}.
- **(b) Cauchy bound.** Let r > 0, let f be analytic at every point of B̄(z, r) and |f| ≤ B on
  B̄(z, r). Then the n-th coefficient of T_z f has absolute value at most B/rⁿ, for every n.
- **(b′) Open disks.** More generally, if f is complex differentiable on B(z, r), r > 0, and
  |f| ≤ B there, then the n-th coefficient of T_z f has absolute value at most B/rⁿ; (b) is the
  case of a function analytic on a neighbourhood of the closed disk.

(OAI26SAClib, BSD/P4/Interp/Taylor.lean, lemmas order_taylor and norm_coeff_taylor. The bound (b) is the
form in which OAI26SAC3 uses Cauchy's inequality for jet bounds on disks, in the proofs of Theorem 12.2,
p. 89, and Lemma 15.2, p. 104.)

*Route.* (a): for every n, n ≤ order(T_z f) if and only if the coefficients of index below n
vanish (Mathlib `PowerSeries.nat_le_order_iff`), if and only if f⁽ⁱ⁾(z) = 0 for i < n, if and only if
n ≤ analyticOrderAt f z (Mathlib `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`); two
elements of ℕ ∪ {∞} with the same natural lower bounds are equal. (b′): f is analytic at z,
so T_z f = TauCeti.taylorSeries f z (§5.1), and the bound is Tau Ceti
`DifferentiableOn.norm_coeff_taylorSeries_le_of_forall_mem_ball_norm_le` for that series; equivalently,
`DifferentiableOn.norm_iteratedDeriv_le_of_forall_mem_ball_norm_le` gives |f⁽ⁿ⁾(z)| ≤ n! B/rⁿ, divided by
n!. (b) follows from (b′); it is also Mathlib `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`
with the bound on the circle.

**Checks.**

- f(w) = (w − 1)³: T_1 f = X³ has order 3 = analyticOrderAt f 1, and T_0 f = (X − 1)³ has order 0.
- The Cauchy bound is sharp: f(w) = wⁿ at z = 0 with r = 1 and B = 1 has n-th coefficient 1.
- For n = 0 the bound is |f(z)| ≤ B.

*Needs:* §5.1; Mathlib `PowerSeries.nat_le_order_iff`, `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`,
`Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`; Tau Ceti
`DifferentiableOn.norm_coeff_taylorSeries_le_of_forall_mem_ball_norm_le`,
`DifferentiableOn.norm_iteratedDeriv_le_of_forall_mem_ball_norm_le`.

### Examples

- Polynomials: T_z P is the expansion of P in powers of w − z.
- 1/(1 − w) at 0 with r = 1/2: coefficients 1 ≤ 2 · 2ⁿ.

### Dependencies

§5.1 needs ClassicalArithmeticCompletion §2.5 and Mathlib. §5.2 needs §5.1, Mathlib and Tau Ceti's
Cauchy estimate.

## Downstream consumers

- SurfaceEnergyAndPathLiftsPartII calls the real mass of the Dirichlet charge of a real function its
  energy. It takes the formulas and bounds of §§3.2 and 3.3, the comparison with the squared gradient
  of §3.6 and the equalities of §4.6(b) and (c), for its flux identity, the identification of a form
  with an energy, an orthogonality test and its bound on doubled disks. The Taylor bounds of §5.2
  control its jet readings on smaller disks.
- GermsChannelsAndTheCentralGermPartVI, JetInterpolationAndCouplingOnTowersPartII,
  JetInterpolationAndCouplingOnTowersPartIII, JetInterpolationAndCouplingOnTowersPartIV and
  LocalConditionsAndMatricesAtFinitePrecisionPartIV take statements of this roadmap.

## Scope and ownership

This roadmap owns: surfaces as charted spaces with its conventions on patches and charts (§1.1), the
locality statements of §1.2, charges and plane laws (§§1.3 and 1.4), the frame mean and the Dirichlet
density with its conformal change and half-trace formula (§§2.2–2.4), the Dirichlet charge and its
properties (Layer 3), costs, frame tests and the comparisons (5) and (6) (Layer 4), the tangent cone of
a measurable set at almost every point (§4.4), and the Taylor series at a point of Layer 5 with its order
and Cauchy bound.

It leaves to other roadmaps, and cites:

- the chart calculus of local Lipschitzness for charted spaces with locally bi-Lipschitz transitions to
  QuasiregularMaps (a section the package adds at the end of its Layer 2), of which §1.1 is the case of
  surfaces;
- the metric differential of a map from a real normed space into a metric space to GeometricCurrents
  (a section the package adds at the end of its Layer G3), of which §2.1(a) records the cases used;
- the metric differentiation theorem to GeometricMeasureTheory (a section the package adds at the end of
  its Layer 1), of which §2.1(b) is a case;
- the infinitesimal parallelogram law and the conformal energy measures of metric-valued maps to
  HarmonicMapsDictionary (two sections the package adds at the end of its Layer 1); §2.4 uses the
  first, and §3.6 identifies the Dirichlet charge with one of the second;
- the Korevaar–Schoen energy to HarmonicMapsDictionary §1.2, compared in §3.6;
- Reshetnyak's quadruple inequality and the quadrilateral inequality in CAT(0) spaces to CATZeroSpaces
  §1.3 and the pinned Tau Ceti;
- the Taylor series at 0 of a complex function to ClassicalArithmeticCompletion §2.5, and Tau Ceti's
  Taylor series with its ring laws and Cauchy estimate to the pinned library;
- the Riemann-surface carrier with Hausdorff separation to BelyiMaps §8.1.

The doubled disks, path flags and lifts of weighted samples of the same family are
SurfaceEnergyAndPathLiftsPartII's. Energies on Riemannian domains, harmonic maps, the tension field and
the Hopf differential are HarmonicMapsDictionary's.

## Exact supplier contracts

### From Mathlib

- Charted spaces and maps: `ChartedSpace`, `StructureGroupoid`, `contDiffGroupoid`, `HasGroupoid`,
  `IsManifold`, `OpenPartialHomeomorph`, `PartialDiffeomorph`, `IsLocalDiffeomorphAt`, `ContMDiffOn`;
  used as the carriers of surfaces and patches, with no Hausdorff assumption.
- Lipschitz maps: `LipschitzOnWith`, `LocallyLipschitz`, `ContDiffAt.exists_lipschitzOnWith` (a C¹
  map over ℂ is Lipschitz near each point), `LipschitzOnWith.extend_real`,
  `Metric.lipschitz_infDist_pt`, `TopologicalSpace.denseSeq`.
- Measures: `MeasurableSet.disjointed`, `MeasureTheory.Measure.restrict_iUnion_apply`,
  `MeasureTheory.Measure.restrict_iUnion_congr`, `MeasureTheory.Measure.ext_iff_of_iUnion_eq_univ`,
  `MeasureTheory.Measure.withDensity`, `MeasureTheory.withDensity_apply`, `MeasureTheory.Measure.real`,
  `MeasureTheory.integral_eq_lintegral_of_nonneg_ae`, `MeasureTheory.Measure.rnDeriv_withDensity₀`,
  `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Complex.volume_ball`.
- Differentiation and density: `LipschitzWith.ae_differentiableAt`,
  `LipschitzOnWith.ae_differentiableWithinAt`, `IsUnifLocDoublingMeasure.ae_tendsto_average`,
  `Besicovitch.ae_tendsto_rnDeriv`, `Besicovitch.ae_tendsto_measure_inter_div`,
  `MeasureTheory.Measure.eventually_nonempty_inter_smul_of_density_one`, `IsLocalMin.fderiv_eq_zero`,
  `hasDerivAt_integral_of_dominated_loc_of_lip`, `exists_hasDerivAt_eq_slope`; each as stated at the pin,
  for finite-dimensional real normed spaces with an additive Haar measure where the statement says so.
- Measurability: `aemeasurable_of_tendsto_metrizable_ae`, `AEMeasurable.iSup`.
- Inner products: `InnerProductSpace.ofNorm` (an inner product from a norm satisfying the parallelogram
  law).
- Power series and derivatives: `iteratedDeriv`, `iteratedDeriv_comp_const_add`,
  `Filter.EventuallyEq.iteratedDeriv_eq`, `PowerSeries.order`, `PowerSeries.nat_le_order_iff`,
  `analyticOrderAt`, `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`,
  `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`.

### From Tau Ceti

- `TauCeti.contDiffGroupoid_eq_of_ne_zero` (`TauCeti/Geometry/Manifold/Complex/Analytic.lean`): the
  C^m groupoids of a boundaryless finite-dimensional complex model coincide for m ≠ 0.
- `TauCeti.existsUnique_restrict_eq`, `TauCeti.restrict_eq_restrict_of_forall_nhds` and
  `TauCeti.measure_image_eq_of_locally_eq` (`TauCeti/MeasureTheory/Measure/Glue.lean`): gluing of
  compatible measures over a family with a countable subcover; equality of restrictions from local
  equality on a hereditarily Lindelöf space; image measures from local equalities, the restriction to
  the set being a measurable embedding.
- `TauCeti.exists_disjoint_measurableSet_cover_of_mem_nhds`
  (`TauCeti/MeasureTheory/Covering/DisjointCover.lean`): a countable disjoint measurable cover of a
  nonempty Lindelöf set subordinate to measurable neighbourhoods.
- `IsLocalHomeomorph.measurableSet_image` and
  `OpenPartialHomeomorph.measurableSet_image_of_subset_source`
  (`TauCeti/MeasureTheory/Constructions/BorelSpace/Basic.lean`): Borel images under a local
  homeomorphism out of a Lindelöf space, and under one open partial homeomorphism.
- `TauCeti.metricDerivative` and `TauCeti.metricDerivative_eq_of_tendsto`
  (`TauCeti/MeasureTheory/Function/MetricDerivative/Basic.lean`): the metric derivative of a curve as
  an upper limit in [0, ∞], equal to the limit of the quotients when they converge.
- `TauCeti.lintegral_image_eq_lintegral_enorm_deriv_sq_mul`
  (`TauCeti/Analysis/Complex/Conformal/Area.lean`): for f complex differentiable at every point of a
  measurable s and injective on s, ∫ over f(s) of g = ∫ over s of |f′|² · g ∘ f in [0, ∞].
- `TauCeti.IsCATZeroSpace` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
  (`TauCeti/Topology/MetricSpace/CATZero.lean`): Reshetnyak's quadruple inequality in CAT(0)
  pseudometric spaces.
- `TauCeti.UnitarilyInvariantSeminorm.sq_frobenius_apply` and
  `LinearMap.sum_norm_apply_sq_eq_sum_norm_apply_sq`
  (`TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/Frobenius/Basic.lean`): the squared
  Frobenius norm in any orthonormal basis, and its basis independence.
- `TauCeti.mapDirichletEnergyDensity` and `TauCeti.mapDirichletEnergyDensity_eq_sum`
  (`TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`), `TauCeti.Manifold.dirichletEnergy`
  (`TauCeti/Geometry/Manifold/Riemannian/DirichletEnergy/Basic.lean`): the comparison energies of §3.6.
- `TauCeti.taylorSeries`, `TauCeti.taylorSeries_add`, `TauCeti.taylorSeries_mul`,
  `TauCeti.taylorSeries_sum`, `TauCeti.taylorSeries_pow`, `TauCeti.taylorSeries_const`,
  `TauCeti.taylorSeries_congr`, `TauCeti.constantCoeff_taylorSeries` and
  `AnalyticAt.coeff_taylorSeries_eq_iteratedDeriv_div` (`TauCeti/Analysis/Analytic/TaylorSeries.lean`);
  `DifferentiableOn.norm_iteratedDeriv_le_of_forall_mem_ball_norm_le` and
  `DifferentiableOn.norm_coeff_taylorSeries_le_of_forall_mem_ball_norm_le`
  (`TauCeti/Analysis/Complex/Taylor/CauchyEstimate.lean`): the Taylor series at a point and Cauchy's
  estimate on an open disk, |f⁽ⁿ⁾(c)| ≤ n! C/Rⁿ and |coefficient n of TauCeti.taylorSeries f c| ≤ C/Rⁿ
  for f complex differentiable and bounded by C on B(c, R).

### From TauCetiRoadmap.QuasiregularMaps

**A section the package adds at the end of QuasiregularMaps Layer 2: the chart calculus of local
Lipschitzness.** Let E be a real normed space, G a structure groupoid on E each member of which is
locally Lipschitz on its source and has a locally Lipschitz inverse on its target, X a charted space
over E with `HasGroupoid X G`, and M a pseudometric space. Call f : X → M locally Lipschitz in
charts at x if f ∘ φ⁻¹ is Lipschitz near φ(x) for every chart φ of the maximal atlas of G with
x in its source, and let Reg(f) be the set of such x. Prove: (R1) one chart of the maximal atlas
at x suffices to test membership, and Reg(f) is open; (R2) if h : X → Y agrees near x with an
open partial homeomorphism whose chart representatives lie in the groupoid, and g : Y → M, then
h(x) ∈ Reg(g) if and only if x ∈ Reg(g ∘ h); (R3) if a pseudometric inducing the topology of X
makes the charts of some atlas covering X locally bi-Lipschitz, then Reg(f) = Lip(f), in particular
for X = E with its own chart; (R4) if x ∈ Reg(f) and d(g(a), g(b)) ≤ C d(f(a), f(b)) for (a, b)
near (x, x), C real, then x ∈ Reg(g). The groupoids `contDiffGroupoid n 𝓘(𝕜, E)` for n ≥ 1 and
𝕜 = ℝ or ℂ satisfy the hypothesis (Mathlib `ContDiffAt.exists_lipschitzOnWith`). Route: compose
Lipschitz bounds on smaller neighbourhoods; for openness, a ball on which f ∘ φ⁻¹ is Lipschitz is a
neighbourhood of each of its points; (R2) and (R3) are the same argument applied to the map and its
local inverse; for (R4) multiply a chart bound for f by |C|. Checks: the map x ↦ |x|^(1/2) of
ℝ has Reg = ℝ ∖ {0}; for the groupoid of all homeomorphisms of ℝ the chart x ↦ x³ at 0 makes
the identity map fail the test while the identity chart passes it, so the bi-Lipschitz hypothesis on
G is needed for (R1). It complements §2.8, whose maps go between Riemannian manifolds and are
continuous by definition. (OAI26SAClib, Lip.lean and RS/RSCore.lean, def NiceAt and class GoodMetric.)
*Needs:* Mathlib `StructureGroupoid`, `StructureGroupoid.maximalAtlas`, `HasGroupoid`,
`LipschitzOnWith`, `ContDiffAt.exists_lipschitzOnWith`.

Consumed: (R1)–(R4) for G = contDiffGroupoid ∞ 𝓘(ℂ) (§1.1).

### From TauCetiRoadmap.GeometricCurrents

**A section the package adds at the end of GeometricCurrents Layer G3, after G3c: the metric
differential.** Let E and F be real normed spaces, M a metric space, f : E → M and x ∈ E. Call
f metrically differentiable at x if there is τ : E → ℝ such that for all u, v ∈ E,
d(f(x + tU), f(x + tV))/t → τ(u − v) as t → 0+, U → u and V → v jointly. Then τ is unique,
τ(w) is the limit of d(f(x + tw), f(x))/t as t → 0+, and τ is the metric differential of f at
x. Prove: metric differentiability and the metric differential depend only on the germ of f at x;
the metric differential is a continuous seminorm, bounded by K‖v‖ when d(f(y), f(x)) ≤ K‖y − x‖ near
x; its value at v is `TauCeti.metricDerivative (fun t ↦ f (x + t • v)) 0` read in ℝ; if g : E → F
has Fréchet derivative L at x and f : F → M is metrically differentiable at g(x), then f ∘ g is
metrically differentiable at x with metric differential v ↦ τ(Lv); and a map g : E → F with
Fréchet derivative L at x is metrically differentiable there with metric differential v ↦ ‖Lv‖.
Route: setting V = 0 identifies τ with the speeds; symmetry, the triangle inequality through
x + tv and positive rescaling of t give evenness, subadditivity and absolute homogeneity; for
continuity the joint estimate near (0+, v, 0) passes to the limit for each nearby velocity; divide a
local bound along a ray by t; for the chain rule insert the inner difference quotients, which tend to
Lu and Lv by Fréchet differentiability; apply this to the identity of F for the last formula; the
comparison with `TauCeti.metricDerivative` holds because v and −v give equal one-sided limits
(`TauCeti.metricDerivative_eq_of_tendsto`). Checks: the identity of ℂ into ℝ² with the norm
|x| + |y| has metric differential |Re v| + |Im v|; z ↦ |Re z| into ℝ has directional limits at 0
but is not metrically differentiable there. G3a's area discussion names the metric differential as the
integrand of the metric area formula; this section supplies the object. (OAI26SAClib,
RS/DirCore.lean, defs speed and HasSpeed; Speed.lean, lemmas HasSpeed.nonneg, HasSpeed.neg,
HasSpeed.add_le, HasSpeed.smul, HasSpeed.seminorm, HasSpeed.continuous, HasSpeed.bound,
HasSpeed.comp_eq and hasSpeed_id.) *Needs:*
Tau Ceti `TauCeti.metricDerivative`, `TauCeti.metricDerivative_eq_of_tendsto`; Mathlib `HasFDerivAt`,
`Seminorm`.

Consumed: the definition and every fact listed (§§2.1, 2.3 and 3.1).

### From TauCetiRoadmap.GeometricMeasureTheory

**A section the package adds at the end of GeometricMeasureTheory Layer 1: metric differentiation.**
Let E be a finite-dimensional real normed space with an additive Haar measure μ, A ⊆ E measurable,
M a metric space and f : E → M Lipschitz on A. Then at μ-almost every x ∈ A there is a
seminorm τ_x on E with d(f(y), f(z)) − τ_x(y − z) = o(‖y − x‖ + ‖z − x‖) as y, z → x in A. If A
is a neighbourhood of x this is equivalent, by compactness of the unit sphere of E, to the
convergence of d(f(x + tU), f(x + tV))/t to τ_x(u − v) as t → 0+, U → u and V → v jointly, for
all u, v ∈ E. For finite-dimensional normed targets one may take τ_x(w) = ‖Lw‖, with L a derivative
of f within A at x (Mathlib `LipschitzOnWith.ae_differentiableWithinAt`). Route: for A empty
there is nothing to prove. Otherwise take a dense sequence (aₙ) of A (Mathlib
`TopologicalSpace.denseSeq`) and extend each probe y ↦ d(f(y), f(aₙ)) from A to E with the same
Lipschitz constant L (Mathlib `LipschitzOnWith.extend_real`), obtaining gₙ : E → ℝ with
d(f(y), f(z)) = supₙ |gₙ(y) − gₙ(z)| for y, z ∈ A, by density and continuity of f on A. Each gₙ is
differentiable almost everywhere (Mathlib `LipschitzWith.ae_differentiableAt`); put
τ_x(w) = supₙ |Dgₙ(x) w|, a seminorm bounded by L‖w‖. The derivatives give the lower bound for the
quotients. The upper bound follows from averages of x ↦ supₙ Dgₙ(x) w over small balls (Mathlib
`hasDerivAt_integral_of_dominated_loc_of_lip`, `exists_hasDerivAt_eq_slope`) and the density theorem
(Mathlib `IsUnifLocDoublingMeasure.ae_tendsto_average`), for w in a countable dense set of directions,
and then for all w by the Lipschitz bound in w. This gives the statement for the family (gₙ) at
almost every point of E, hence for f at almost every point of A. The one-dimensional case is the
metric speed of curves of §1.1. Checks: for E = ℝ and A an interval, τ_x(w) = |w| times the metric
speed of f at x; for the identity of ℂ into (ℝ², |x| + |y|), τ_x(w) = |Re w| + |Im w| at every
point; A of measure zero makes the statement empty. (OAI26SAClib,
RS/MetricDifferentiability/SpeedProof.lean, lemmas via_probes and of_lip, which prove the case of the
interior points of A in the joint form, and theorem main.) *Needs:* Mathlib
`TopologicalSpace.denseSeq`, `LipschitzOnWith.extend_real`, `LipschitzWith.ae_differentiableAt`,
`LipschitzOnWith.ae_differentiableWithinAt`, `IsUnifLocDoublingMeasure.ae_tendsto_average`,
`hasDerivAt_integral_of_dominated_loc_of_lip`, `exists_hasDerivAt_eq_slope`.

Consumed: the joint form at almost every point of an open set on which f is Lipschitz (§2.1(b)).

### From TauCetiRoadmap.HarmonicMapsDictionary

- §1.1: the energy density ½|du|² of a differentiable map, for the normalisation (Conventions, §3.6).
- §1.2: the Korevaar–Schoen approximate densities e_ε with c₂ = 1/π, the energy E(u; U) and the
  energy density of a map in W^(1,2)_loc(Ω, X), as stated there (§3.6).

**A section the package adds at the end of HarmonicMapsDictionary Layer 1: the infinitesimal
parallelogram law.** Let E be a real normed space and M a metric space satisfying the quadrilateral
inequality d(w, y)² + d(x, z)² ≤ d(w, x)² + d(x, y)² + d(y, z)² + d(z, w)² for all w, x, y, z
(CATZeroSpaces §1.3). If f : E → M is metrically differentiable at x (GeometricCurrents Layer G3, its
section on the metric differential), then the square q of its metric differential is a continuous
nonnegative quadratic form: q(u + v) + q(u − v) = 2q(u) + 2q(v) and
q(au + bv) = a² q(u) + b² q(v) + ab (q(u + v) − q(u) − q(v)) for real a, b. If E is a
finite-dimensional real inner product space, Σᵢ q(eᵢ) is the same for every orthonormal basis (eᵢ).
Route: apply the quadrilateral inequality to the images f(x + t a) of four displacements, divide by t²
and pass to the limit; the displacement lists (u + v, u, 0, v) and (u, v, −u, −v) give the two
directions of the parallelogram law, using τ(−w) = τ(w) and τ(2w) = 2τ(w); polarise on E/ker τ with
the norm τ (Mathlib `InnerProductSpace.ofNorm`) and pull back along the quotient map; for the trace
apply Tau Ceti `LinearMap.sum_norm_apply_sq_eq_sum_norm_apply_sq` to that map. Checks: in a real inner
product space q(v) = ‖Lv‖² for the derivative L; for the identity of ℂ into (ℝ², |x| + |y|),
which violates the quadrilateral inequality, q(1 + i) + q(1 − i) = 8 ≠ 4 = 2q(1) + 2q(i). It gives a
quadratic form where §1.2 has directional energies. (OAI26SAClib, RS/Trace.lean, lemmas
HasSpeed.parallelogram, HasSpeed.cross_add, HasSpeed.cross_smul and HasSpeed.combo, proved there under
a stronger hypothesis on M.) *Needs:* GeometricCurrents Layer G3 (its section on the metric
differential); CATZeroSpaces §1.3; Mathlib `InnerProductSpace.ofNorm`; Tau Ceti
`LinearMap.sum_norm_apply_sq_eq_sum_norm_apply_sq`.

**A section the package adds at the end of HarmonicMapsDictionary Layer 1: conformal energy measures
of metric-valued maps.** A surface is a charted space over ℂ with holomorphic coordinate changes,
second countable and not necessarily Hausdorff, and charts are the open partial homeomorphisms from ℂ
holomorphic both ways. Let Φ be a Borel function from the continuous seminorms on ℂ, with the
topology of pointwise convergence, to [0, ∞) such that Φ(τ(a·)) = |a|² Φ(τ) for every complex a.
Prove: for every metric space M, surface X and map f : X → M there is exactly one Borel measure
E_Φ(f) on X such that E_Φ(f)(c(t)) = ∫ over t ∩ Lip(f∘c) of Φ(σ(f ∘ c, z, ·)) dA(z) for every chart c and
measurable t ⊆ dom c, the integrand being 0 where f ∘ c is not metrically differentiable; it
vanishes off the set where f is locally Lipschitz in charts (QuasiregularMaps Layer 2, its section on
the chart calculus of local Lipschitzness); it is natural under biholomorphisms: E_Φ(g)(p(s)) = E_Φ(f)(s)
for every patch p from X to Y, measurable s ⊆ dom p and f = g ∘ p near s; and constants have
zero mass. If moreover Φ is monotone for the pointwise order, then E_Φ(f) is finite on compact
subsets of the locally Lipschitz locus of f, and for a measurable s ⊆ X, a map g : X → N into a
metric space locally Lipschitz in charts at every point of s and k ≥ 0, the bounds
d(f(y), f(x)) ≤ k d(g(y), g(x)) for y ∈ s near each x ∈ s imply E_Φ(f)(s) ≤ k² E_Φ(g)(s). Route: on
each open set where f ∘ c is Lipschitz, the metric differentiation theorem (GeometricMeasureTheory
Layer 1, its section on metric differentiation) gives metric differentiability almost everywhere and
the difference quotients along t = 1/n give measurability of z ↦ σ(f ∘ c, z, v) (Mathlib
`aemeasurable_of_tendsto_metrizable_ae`), hence of z ↦ Φ(σ(f ∘ c, z, ·)); the chain rule of the metric
differential in both directions on a chart overlap gives the factor |p′|² almost everywhere for a
coordinate change p; the change of variables for holomorphic injections (Tau Ceti
`TauCeti.lintegral_image_eq_lintegral_enorm_deriv_sq_mul`) and gluing (Tau Ceti
`TauCeti.existsUnique_restrict_eq`) give existence, uniqueness and naturality. For the comparison restrict
s to the locally Lipschitz locus of f; in a chart, at almost every remaining z the distance to the
restricted set is differentiable with derivative zero (Mathlib `LipschitzWith.ae_differentiableAt`,
`Metric.lipschitz_infDist_pt`, `IsLocalMin.fderiv_eq_zero`); approximating z + tv by points of the set
to within that distance plus t², the joint limits give σ_f(v) ≤ k σ_g(v) in all directions at once;
apply monotonicity and homogeneity, integrate and refine to a countable disjoint chart cover. For
monotone Φ a chart Lipschitz bound K bounds the density by K² Φ(|·|), giving the compact bounds.
Constants have zero mass since their metric differential is 0 and Φ(0) = 0 by homogeneity with
a = 0. Checks: for the identity of ℂ and Φ the largest frame mean max_{|v|=1} (τ(v)² + τ(iv)²)/2, the
measure is area; Φ(τ) = τ(1)² + τ(i)² is not admissible, since for τ(v) = |Re v| + |Im v| and
a = e^(iπ/4), Φ(τ(a·)) = 4 ≠ 2 = Φ(τ); Φ(τ) = max_{|v|=1} τ(v)², which is Borel, monotone and homogeneous, gives
for the map x + iy ↦ (2x, y) the density 4, different from the frame maximum 5/2. (OAI26SAClib,
RS/ChargeBasic.lean and RS/Compare.lean, whose arguments give the case of the frame maximum.) *Needs:*
QuasiregularMaps Layer 2 (its section on the chart calculus of local Lipschitzness); GeometricCurrents
Layer G3 (its section on the metric differential); GeometricMeasureTheory Layer 1 (its section on metric
differentiation); Tau Ceti `TauCeti.existsUnique_restrict_eq`,
`TauCeti.lintegral_image_eq_lintegral_enorm_deriv_sq_mul`; Mathlib `aemeasurable_of_tendsto_metrizable_ae`,
`LipschitzWith.ae_differentiableAt`, `Metric.lipschitz_infDist_pt`, `IsLocalMin.fderiv_eq_zero`.

Consumed: the infinitesimal parallelogram law for E = ℂ (§2.4); the conformal energy measures for the
frame maximum (§3.6).

### From TauCetiRoadmap.CATZeroSpaces

- §1.3: Reshetnyak's quadruple inequality in CAT(0) pseudometric spaces (Tau Ceti
  `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) and, from it, the quadrilateral inequality; used for
  (Q) and in §2.4.

### From TauCetiRoadmap.ClassicalArithmeticCompletion

- §2.5: the Taylor series at 0 of a function ℂ → ℂ, Σ f⁽ⁿ⁾(0)/n! Xⁿ with Mathlib's `iteratedDeriv`,
  and its laws on functions analytic at 0 (sums, products, constants, T(id) = X); used in §5.1.

### From TauCetiRoadmap.BelyiMaps

- §8.1: the Riemann-surface hypothesis stack `ChartedSpace ℂ X`, `IsManifold 𝓘(ℂ) ω X`, `T2Space X`;
  the surfaces here drop `T2Space X` (Conventions).

## References

- [OAI26SAClib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder `lean/OAI/NumberTheory/BirchSwinnertonDyer` (Lean 4 with Mathlib), 2026; "RS"
  abbreviates BSD/Ad/RS. Cited by file and declaration name.
- [OAI26SAC3] OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*, OpenAI
  Math Release preprint, edition of December 25, 2026: Theorem 12.2, p. 89, and Lemma 15.2, p. 104,
  whose proofs use Cauchy's inequality for jet bounds on disks (§5.2).
