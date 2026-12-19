# PKG-HarmonicMapsDictionary

## Deliverables

The package folder is `packages/HarmonicMapsDictionary/`. It contains:

- `README.md`: the accepted design README, written out with:
  - the corrections below;
  - the non-blocking notes C01, C02, C03 and N01 of REV-DESIGN~3 applied;
  - the Lean names of `Suggested.lean` placed in Conventions, 1.1, 1.2, 2.1, 2.3, 3.1, 3.2, 5.1
    and 7.3;
  - the library carriers in Conventions, in the layer Dependencies and in the supplier contracts;
  - every citation of another roadmap's section on a `*Needs:*` line or in a Dependencies list
    written with its sign (`§`, `§§`, `Layer`), the roadmap's name repeated before each kind in
    a mixed list (see "Repairs in this run").
- `Suggested.lean`: 10 definitions and 7 theorems, 17 declarations in all. The 7 theorems carry
  `sorry`; every definition has a real body. It imports 7 Mathlib modules and 6 Tau Ceti modules,
  with no `import Mathlib`. The first line is `module`.
- `metadata.toml`: `topic = "math.DG"` and `core = true`. Harmonic maps are geometry and analysis,
  core areas under the content repository's filing rules, and the math.DG roadmaps this one
  cites (DifferentialGeometry, SingularRicciFlows, Varifolds) carry the same two keys on main.
- `sources.toml`: 13 sources, with three locators refined.
  - KS24: "§2, p. 11: (2.1)–(2.3), …, V(u); §2, p. 12: ind_E, stability" (N01).
  - HWZ26: adds "Theorem 5.7 (p. 18, local Lipschitz regularity, after KS93 Theorem 2.4.6)".
  - KS93 (uncertified, settled): adds "Theorem 2.4.6 (local Lipschitz regularity of harmonic
    maps, as HWZ26 Theorem 5.7 restates it)", and `cited_for` gains 7.3.

  No work is newly cited, and nothing is requested: no `needs-references.toml` was written.
- `design/plan.json`: unchanged.
- `additions.json`, `additions/four-point-cat-zero.md` and `additions/four-point-cat-zero.lean`:
  the plan's one gap, `four-point-cat-zero`, written as CATZeroSpaces **§6.4** "Four-point
  spaces" (see "Supplier addition" below).

## Repairs in this run

An earlier submission of this package was refused by the worker's checks. Every check of the
package lane was rerun locally against the content repository's main at `1b5808e` and the pins
(Mathlib `9a422c5b43`, Tau Ceti `f98bd9c3c2`, both unchanged):

- **Citation signs (refused, repaired).** The worker's check of supplier-line citations
  (`depgraph.sign_problems`, through `readme_sign_problems`) reported 4 citations that the content
  repository's reader drops: "RiemannianGeometry R3, R5a and R6" (4.1 *Needs*), "RiemannianGeometry
  R3, R5a and R5c" (Layer 4 Dependencies), and "RiemannianGeometry R5c and R5e" twice (5.2 *Needs*,
  Layer 5 Dependencies): lists after a bare opener with no sign. They now read
  "RiemannianGeometry §§R3, R5a and R6", "RiemannianGeometry §§R3, R5a and R5c" and
  "RiemannianGeometry §§R5c and R5e". The other supplier citations on those lines were brought into
  the same form so that no id depends on the reader's guess:
  - single ids got their sign: RiemannianGeometry §R4.6, §R5a, §R5c, §R5e, §R6;
    DifferentialGeometry §12.3, §12.4, §12.5;
  - lists with a sign on every id became `§§` lists (SobolevMapsBetweenManifolds §§4.1, 4.8, 5.4
    and 10.4; CATZeroSpaces §§1.1, 3.3 and 6.4; ContinuumRandomTrees §§1.1, 1.3 and 1.4;
    PseudoholomorphicCurveAnalysis §§1.2, 3.2 and 3.5; TeichmullerGeometry §§0.1, 0.4 and 4.5);
  - "DifferentialGeometry Layer 3 and 12.3" became "DifferentialGeometry Layer 3 and
    DifferentialGeometry §12.3" (4.3 *Needs* and Layer 4 Dependencies);
  - "ContinuumRandomTrees §1.1: …; §1.4: …" in the Layer 7 Dependencies, whose second id had no
    roadmap name, became "ContinuumRandomTrees §§1.1 and 1.4: …".

  The same sign was added to the prose citations of these sections (Conventions, 4.1, 4.2, 5.1,
  5.2, Scope). Every cited id was confirmed with the reader's own `citereader.defines_section`
  against the supplier READMEs on main (R3, R4.6, R5a, R5c, R5e, R6, DifferentialGeometry 12.3–12.5,
  MinimalSurfaces 6.3b, Surfaces 5.1, HopfRinow Layer 1, CATZeroSpaces 6.3). The check now
  reports no problem.
- **Elaboration and disk.** The state directory's disk has 31 375 507 456 bytes free, above the
  worker's 20 × 10⁹-byte threshold for the targeted build, and the object files of all six
  imported Tau Ceti modules are present at the pin. `Suggested.lean` elaborates (below).
- **Ownership sentence.** Scope's "No other roadmap defines any of these" is no longer true of
  the open roadmaps (see the duplication sweep). It now reads "These notions have their home here,
  and a roadmap that uses them cites the sections above."
- **metadata.toml** gained `core = true` (above).

No statement, hypothesis, Check or Lean declaration changed in this run.

## Headline theorems

The README's Summary has four statements. All are stated except the Steklov clause of the fourth.

1. **Tension and criticality** (Summary 1; README 2.1–2.2): **stated**.
   - `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero`: a C² map between Riemannian manifolds
     without boundary is critical for E(·; K) under every C² compactly supported variation iff
     `tensionField` vanishes.
   - `mvfderiv_coe_tensionField_sphere`: for u into the round S^k ⊂ ℝ^(k+1), the tension field
     read in ℝ^(k+1) is Δ_g u + 2e(u)·u. The round metric is Tau Ceti's
     `TauCeti.sphereRoundMetric`, through its `RiemannianBundle` instance.

   The clause "so the identity of Sⁿ is harmonic" is a README Check, not restated.
2. **Area and the Hopf differential** (Summary 2; README 3.1–3.2): **stated**, for maps from ℂ.
   - `riemannianJacobian_eq_sqrt_hopfDifferential`: Tau Ceti's `TauCeti.riemannianJacobian` is
     √(e² − 4|φ|²), with e = `TauCeti.mapDirichletEnergyDensity` and φ = `hopfDifferential`.
   - `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq`: f C¹ on an open U ⊇ s, s measurable,
     the target with a continuous metric, and energy on s finite and equal to the area on s. Then
     φ = 0 almost everywhere on s.

   Area ≤ E and "weakly conformal ⇒ equality" are Tau Ceti's
   `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn` and
   `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae`. They are cited, not restated.
3. **The Korevaar–Schoen normalisation** (Summary 3; README 1.2, 7.3): **stated**.
   - `tendsto_lintegral_ksApproxDensity`: for a C¹ map from a Riemannian manifold without boundary
     into a Riemannian manifold with its Riemannian distance (`IsRiemannianManifold`), and every
     continuous compactly supported φ ≥ 0, ∫ φ e_ε dv_g → ∫ φ·2e(u) dv_g. Here e_ε is
     `ksApproxDensity`, with the constant `ksConstant` n = 1/vol(Bⁿ).
   - `exists_harmonic_factor_of_isRegularPoint`: for a complete ℝ-tree T and a continuous u that
     is `IsEnergyMinimizing`, every `IsRegularPoint` p has an open V ∋ p with u = ι ∘ f on V. Here
     ι is an isometric embedding of an interval, f is smooth with `laplaceBeltrami` f = 0, and
     the Korevaar–Schoen density of u on V is ‖`mgradient` f‖². The ℝ-tree is Tau Ceti's
     `TauCeti.LambdaMetric ℝ T` with d = dist and `IsTree`.
4. **Free boundary** (Summary 4; README 5.1–5.2): **stated except the Steklov clause**.
   - `preimage_sphere_eq_boundary_of_freeBoundary`: M is compact and connected, modelled on the
     half-space, with a C¹ metric. u into the closed unit ball is smooth, with components harmonic
     in the interior, u(∂M) ⊆ S^k and ∂_ν u parallel to u. If u is nonconstant, then
     u⁻¹(S^k) = ∂M, and at every boundary point ⟨∂_ν u, u⟩ > 0 and ∂_ν u = ⟨∂_ν u, u⟩u. Here
     ∂_ν u is `mvfderiv u q (−TauCeti.inwardUnitNormal q)`.
   - **Not statable**: "the spectral index counts the weighted Steklov eigenvalues σ_j(|∂_ν u|)
     below 1". Neither pinned library has Steklov eigenvalues or a Dirichlet-to-Neumann operator;
     they are RiemannianGeometry R5e's. The module docstring names this clause. What the clause
     rests on, that the weight is smooth and positive, is the stated theorem.

The definitions are `energyDensity`, `energyOn`, `ksConstant`, `ksApproxDensity`, `ksEnergyOn`,
`MemW12Loc`, `tensionField`, `IsEnergyMinimizing`, `hopfDifferential` and `IsRegularPoint`. Each is
needed by a headline theorem:
- `energyOn` by 1;
- `ksEnergyOn` and `MemW12Loc` through `IsEnergyMinimizing` by 3;
- the others directly.

## What the README could not support in Lean

- Layer 1:
  - The Sobolev energy of 1.1 needs SobolevMapsBetweenManifolds' weak differentials, which are not
    pinned. `energyOn` is the energy of a map through `mfderiv`, which covers the C¹ maps of the
    headlines.
  - Equivariant energies (1.3) are not needed by a headline.
  - 1.2's directional energies need flows of C¹ fields and are not needed.
- Layer 2:
  - Weakly harmonic maps (2.2) need W^(1,2)_loc(M, N) for N ⊂ ℝ^L. They are not needed; the
    headline is about C² maps.
  - Hadamard targets (2.3) are definable (`IsEnergyMinimizing` takes any pseudometric target), and
    the ℝ-tree case is the one a headline uses.
- Layer 3: on Riemann surfaces the Hopf differential needs the complex structure of
  PseudoholomorphicCurveAnalysis §2.4, which is not pinned. The headlines are on ℂ, the case to
  which a holomorphic coordinate reduces. 3.3 and 3.4 are not headlines.
- Layer 4: second variation, energy index and stationarity need W^(1,2) ∩ L^∞ sections and are not
  headlines.
- Layer 5:
  - Steklov eigenvalues: see headline 4.
  - 5.1's general Γ ⊂ N is not needed.
  - Maps are smooth up to the boundary, as 5.1 requires.
- Layer 6: Struwe's class needs parabolic Sobolev spaces with values in N and is not a headline.
- Layer 7: two-valued sections and ℤ/2 harmonic 1-forms need the quotient bundle E/±1, which the
  pins lack. They are not headlines. The regular-point theorem needs only the factorisation.

## Notions moved down from later roadmaps

None. No roadmap later in the merge order, and no open roadmap pull request, defines an object
this roadmap uses (sweep below).

## Duplication sweep

There were no removals of targets. The sweep was redone in this run against main at `1b5808e`,
the 412 open roadmap pull requests at their heads (`roadmaps grep`, index of
2026-12-19T07:44:45Z) and the pins.

- **Pinned libraries.** Neither Mathlib nor Tau Ceti has a harmonic map, tension field,
  Korevaar–Schoen energy, Hopf differential or ℤ/2 harmonic 1-form. The grep hits for
  `tensionField` are `ExtensionField` in algebraic-geometry files, and those for `Korevaar` are
  references in `NumberTheory/LSeries`. No four-point ⇒ CAT(0) theorem exists: the files mentioning
  `IsCATZeroSpace` are `CATZero.lean`, `CATZero/Contractible.lean`, `CATZero/Geodesic.lean` and
  `CBBZero.lean`, and the Λ-tree files do not mention it.
- **Related Tau Ceti objects:**
  - `TauCeti.mapDirichletEnergyDensity` is e for maps from a Euclidean space F. `energyDensity`
    takes a Riemannian manifold as source, so it is not a duplicate; the 1.1 Check records their
    agreement on Euclidean domains.
  - `TauCeti.Manifold.dirichletEnergy` (real functions, no ½) is kept as an agreement Check.
  - The four area/energy theorems of `ParametricArea/Basic.lean` are cited, not restated
    (headline 2).
  - ℝ-trees are Tau Ceti's `TauCeti.LambdaMetric` with `TauCeti.LambdaMetric.IsTree`
    (`GroupTheory/LambdaTree/Basic.lean`) and `TauCeti.LambdaMetric.IsTree.four_point`
    (`GroupTheory/LambdaTree/GromovProduct.lean`). The Lean statements define no real-tree
    predicate; ContinuumRandomTrees §1.4 is cited for the identification with its real trees.
- **Roadmaps on main.** The harmonic-map hits are those the design settled: SingularRicciFlows §5.1
  (cited for 6.1), SobolevMapsBetweenManifolds (names a harmonic-maps roadmap as its consumer and
  excludes harmonic maps), and references in EllipticSystemsAndElasticity, PDE and
  GeometricWaveEquations. ComplexComparisonPartII's "harmonic maps" are Hodge-theoretic, and
  BelyiMaps' hits are "anharmonic maps". SemilinearWaveEquations' "Struwe" hits are wave-equation
  references. Main has not gained an owner since the design.
- **Open roadmap pull requests.** Two new roadmaps, neither in the merge order, overlap parts of
  this one. This roadmap is in the merge order (line 490), so it is the earlier one and keeps
  its sections; each of them should cite this roadmap:
  - **MinimalSurfacesInThreeManifolds** (open, a new folder): its §2.3 "Harmonic maps and the
    Hopf differential" defines weakly harmonic maps of surfaces and the Hopf differential, and its
    scope says it owns "harmonic maps of surfaces". These are 2.2 and 3.1 here (and 3.4 for branched
    minimal immersions into surfaces). It should cite HarmonicMapsDictionary §§2.2, 3.1 and 3.4 in
    place of its own definitions; its ε-regularity, Morrey regularity and the first variation over
    Teichmüller space (its §§2.3–2.4) are theorems this roadmap does not state. This roadmap
    cannot cite it (it is not earlier). The README's ownership sentence was made accurate (above).
  - **CATZeroSpacesPartII** (open, a new folder): its §3.4 proves that a real tree, as a geodesic
    four-point space (ContinuumRandomTrees §1.3), is CAT(κ) for every κ, by the angle
    characterisation. Its κ = 0 case is the addition CATZeroSpaces §6.4 restricted to metric
    spaces. CATZeroSpaces is on main and earlier, so CATZeroSpacesPartII can cite §6.4 for κ = 0
    once the addition lands; nothing changes here.
  - SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII mention the four-point condition
    for their own pseudometrics and say that CATZeroSpaces only remarks on it; neither states the
    CAT(0) theorem. CoarseGeometryOfGroupsDictionary (on main), InjectiveMetricSpacesAndTightSpans,
    HyperbolicGroups and GromovHyperbolicGroups (open) use it for δ-hyperbolicity and tight spans,
    and L1MetricsAndTheCutCone (open) leaves tree metrics out.
  - The pattern `isCATZeroSpace_of_four|CATZeroSpaces §6\.4` has no match on main or at any open
    head, so no other pull request or package adds a CATZeroSpaces §6.4.
- **The 51 sibling checkouts** of `scratch/open-pull-requests.md` are among the 412 heads the grep
  read. None of them defines an object this roadmap owns.
- **Library leads.** All 17 entries of `scratch/library-matches.md` were read. Every LeanSearch
  query timed out, and the Loogle hits are generic (`ModelWithCorners`, `mvfderiv`, the Riemannian
  bundle classes, `CovariantDerivative.IsMetricCompatible`). None of them states a target here.

## Corrections applied to the design text

### REV-DESIGN-HarmonicMapsDictionary~3/C01 (small correction) — applied

7.2 now reads: "On an oriented 3-manifold, TW20's triple (Z, I, v), with dim_H Z ≤ 1 and |v|
extending Hölder-continuously by 0, is the same notion up to regularity theorems that are cited
(TW20 p. 1)". The elementary direction is added: Hölder exponent α and |v| = 0 on Z give
∫_(B_r(x)) |v|² ≤ C r^(3+2α), which is (iii) with ε = 2α.

### REV-DESIGN-HarmonicMapsDictionary~3/C02 (small correction) — applied

"PseudoholomorphicCurveAnalysis §§1.2, 3.2 and 3.5 (the m = 2 case)" is added in three places:
- the 3.4 *Needs*;
- the Layer 3 Dependencies;
- the PseudoholomorphicCurveAnalysis contract.

The 3.4 route sentence now names the similarity principle (§3.5) and ∂̄-regularity (§3.2, with
§1.2's products).

### REV-DESIGN-HarmonicMapsDictionary~3/C03 (small correction) — applied

The Conventions now read: "π_N is the nearest-point retraction of RiemannianGeometry §R6, with the
properties SobolevMapsBetweenManifolds §9.2 proves (dπ_y = P_y on N, the Lipschitz bound)". R6 is
added:
- to the 2.2 and 4.1 *Needs*;
- to the Layer 2 and Layer 4 Dependencies;
- to the RiemannianGeometry contract.

The §9.2 contract entry names the two properties.

### REV-DESIGN-HarmonicMapsDictionary~3/N01 (small correction) — applied

The 4.1 locator is now "KS24 (2.3) and V(u), p. 11". The `sources.toml` locator is split the same
way.

### Corrections found in this package

- **2.1, criticality needs a target without boundary.** The theorem is false when N has
  boundary. The unit circle u inside the flat closed disc has τ(u) = u″ = −u ≠ 0. Any variation
  that stays in the disc has |Φ(t, x)|² ≤ 1 with equality at t = 0, so ⟨∂_tΦ(0, x), u(x)⟩ = 0.
  The first variation −∫⟨τ, ∂_tΦ⟩ = ∫⟨u, ∂_tΦ⟩ is therefore 0, and the circle is critical.
  - Lean: `[J.Boundaryless]` is added to the theorem.
  - README: the 2.1 Check now says "between manifolds without boundary", gives this
    counterexample, and gives the forward route with a chart variation and a bounded time
    parameter. The time parameter is bounded because the Lean variations are defined for all t.
- **2.1, sphere formula needs a source without boundary.** At a boundary point of M,
  t ↦ exp_x(te_i) is not defined on both sides of 0, so the acceleration in `tensionField` takes a
  junk value. `[I.Boundaryless]` is added to `mvfderiv_coe_tensionField_sphere`, and the
  docstring of `tensionField` says so.
- **5.1, the C¹ metric.** With a smooth metric binder, elaboration timed out synthesising
  `IsContMDiffRiemannianBundle (𝓡∂ (n+1)) 1`, so the theorem takes a C¹ metric, as Tau Ceti's
  `DivergenceTheorem/Boundary.lean` does. The README Check now says that a C¹ metric suffices: in
  charts Δ_g has continuous coefficients, and PDE §3.2's Hopf lemma asks only for bounded ones (it
  states "no continuity of the coefficients"). It also adds the interval case λ = 2/L.
- **7.3, the continuous representative.** A W^(1,2) map is an almost-everywhere class, and
  "u(B_r(p)) lies in a geodesic" depends on the representative. A new bullet says that harmonic
  maps into ℝ-trees are locally Lipschitz (KS93 Theorem 2.4.6, as HWZ26 Theorem 5.7, p. 18,
  restates it) and that the definition applies to the continuous representative. Summary 3 says
  "taken in its continuous representative". The Lean theorem carries `Continuous u`; the
  adversarial table shows why it is needed.
- **7.3, regular points.** The definition adds "equivalently, u maps some neighbourhood of p into
  a geodesic", which is the form of `IsRegularPoint`. A bullet gives the route of
  `exists_harmonic_factor_of_isRegularPoint`.
- **1.2, W^(1,2)_loc.** "the set of maps whose restriction … has finite energy" now reads "the set
  of locally L² maps whose …", which is HWZ26's class and `MemW12Loc`. A sentence explains why
  E(u; U) for open U is the supremum over φ supported in U (`ksEnergyOn`). Another says how
  `ksApproxDensity` parametrises S_x by the unit sphere of ℝⁿ through an orthonormal basis.
- **2.1** now says how the tension field is computed in Lean: ∇du(v, v) is the covariant
  acceleration at 0 of t ↦ u(exp_x(tv)), since ∇_(γ′)γ′ = 0 (Tau Ceti
  `CovariantDerivative.acceleration`).
- **CATZeroSpaces contract.** The design's entry ("a section this roadmap adds", the route, and
  "The Examples of CATZeroSpaces Layer 1 give this argument as a remark") is now a plain
  one-entry citation of §6.4. The route went into the addition unit. In 2.3, "(CATZeroSpaces §6.4,
  stated in the supplier contracts below)" now reads "(CATZeroSpaces §6.4)".
- **Timeless text.** Scope's "No roadmap on main or in an open roadmap pull request defines any of
  these" was first shortened to "No other roadmap defines any of these", and in this run became
  "These notions have their home here, and a roadmap that uses them cites the sections above"
  (see "Repairs in this run").
- **Conventions.** A new "ℝ-trees" bullet gives the Lean carrier (Tau Ceti Λ-trees at Λ = ℝ with
  d = dist, identified with real trees by ContinuumRandomTrees §1.4). Its witness is the tripod,
  with the circle as a non-example. "How it sits in Tau Ceti" names the new carriers: covariant
  accelerations, the round sphere metric, the area/energy of Euclidean maps, Λ-trees, and the R6
  retraction.
- **Contracts and Dependencies** now name every library declaration that `Suggested.lean` uses:
  - Mathlib: `mvfderiv`, `stdOrthonormalBasis`, `IsRiemannianManifold`.
  - Tau Ceti: `CovariantDerivative.acceleration`, `TauCeti.sphereRoundMetric`,
    `TauCeti.inwardUnitNormal`, `TauCeti.riemannianJacobian`, `TauCeti.LambdaMetric`,
    `TauCeti.LambdaMetric.IsTree`, `TauCeti.LambdaMetric.IsTree.four_point`.

## Adversarial pass

There is one row per statement written or changed. Conventions: e = ½|du|², c_n = 1/vol(Bⁿ),
and Δ_g = div grad (Tau Ceti's `laplaceBeltrami` is `divergence ∘ mgradient`, nonpositive).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `energyDensity`, `energyOn` | identity of ℝ²; identity of unit S²; (2x, y) on the unit square | Σ\|du e_i\|² = 2, e = 1; e = 1, E = 4π; \|du\|² = 4 + 1, e = E = 5/2 | ok | none |
| `ksConstant` | n = 0, 1, 2, 3 | vol B⁰ = 1 (Dirac mass), c_0 = 1; c_1 = ½; c_2 = 1/π; c_3 = 3/(4π) | ok | none |
| `ksApproxDensity` | u = Ax on ℝⁿ; n = 1, u = at | `toSphere` of volume has mass n·vol(Bⁿ) = ω_(n−1) and ∫θ_iθ_j = δ_ij ω_(n−1)/n, so e_ε = c_n(ω_(n−1)/n)\|A\|² = \|A\|²; S⁰ = {±1}, each of mass 1, e_ε = ½(a² + a²) = a² | ok | none |
| `tendsto_lintegral_ksApproxDensity` | identity of ℝ²; HWZ26 constant | limit ∫φ·2e = ∫φ·2 = ∫φ\|du\|²; with 1/ω_(n−1) it would be ∫φ\|du\|²/n | ok | none |
| `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` | dim M = 0; circle in flat closed disc; incomplete N | both sides true (empty basis, e = 0, τ = 0); τ = −u ≠ 0, ∂_tΦ(0) ⊥ u, derivative ∫⟨u, ∂_tΦ⟩ = 0: **false with boundary**; a variation u + ψ(t)χτ in a chart, ψ bounded with ψ(t) = t near 0, exists for every t ∈ ℝ | ok after fix | `[J.Boundaryless]` added |
| `mvfderiv_coe_tensionField_sphere` | identity of S²; equator of S²; u(t) = (cos t², sin t²) into S¹; k = 0 | Δx = −2x, 2e = 2, −2x + 2x = 0; u″ = −u, 2e = 1, 0; u″ + 4t²u = 2(−sin t², cos t²) = θ″·tangent with θ = t²; S⁰ discrete, u locally constant, both sides 0; at a boundary point exp_x(te_i) is undefined for t < 0 | ok after fix | `[I.Boundaryless]` added |
| `hopfDifferential` | (ax, by); z + ½z̄ into flat ℝ² | ¼(a² − b²); f_x = (3/2, 0), f_y = (0, ½), φ = ¼(9/4 − 1/4) = ½ | ok | none |
| `riemannianJacobian_eq_sqrt_hopfDifferential` | (2x, y); shear (x + y, y) | a = 4, b = 1, c = 0: e = 5/2, φ = ¾, √(25/4 − 9/4) = 2 = det; a = 1, b = 2, c = 1: e = 3/2, φ = (−1 − 2i)/4, \|φ\|² = 5/16, 9/4 − 5/4 = 1 = det² | ok | none |
| `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq` | (2x, y) on all of ℂ; on the unit square | area = energy = ∞ with φ = ¾: hE needed; area 2 < E = 5/2, hypothesis false | ok | none |
| `preimage_sphere_eq_boundary_of_freeBoundary` | identity of D²; (x, y, 0) into B³; interval [0, L]; constant in S^k; closed M | ∂_ν x = x, λ = 1; λ = 1; u affine, u(0) = −u(L), u′ = 2u(L)/L, λ = 2/L > 0; u⁻¹(S^k) = M ≠ ∂M, excluded by hnc; harmonic ⇒ constant, vacuous; C¹ metric: nondivergence coefficients continuous, PDE §3.2 needs bounded | ok | C¹ metric (README says so) |
| `IsRegularPoint` | neighbourhood vs ball | a neighbourhood contains a ball and a ball is a neighbourhood | ok | README "equivalently" |
| `exists_harmonic_factor_of_isRegularPoint` | T = ℝ; tripod at z ≠ 0 and at 0; u changed at one point q inside the same geodesic | f = u, density \|df\|²; local branch of (2/3)Re z^(3/2); 0 is not regular (hypothesis false); the changed u is still minimizing (same class) and still regular, but ι⁻¹ ∘ u jumps at q, so no smooth f: **`Continuous u` is needed** | ok with huc | continuity in README and Lean |
| `IsEnergyMinimizing`, `MemW12Loc` | interval into an ℝ-tree | constant-speed geodesics, ∫\|u′\|² ≥ d²/(t − s) with equality iff constant speed | ok | none |
| §6.4 `isCATZeroSpace_of_fourPoint` (addition) | x = 0, y = 2, m = 1, z = 3 in ℝ; a ≥ b general; {0, 1} ⊂ ℝ; unit square in ℝ² | four-point at (x, y, z, m): c + d(z, m) ≤ max(a, b) + c/2; a = 3, b = 1, c = 2: d(z, m) = 2 = 3 − 1, CN 4 ≤ 5 − 1 = 4 (equality); (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⟺ (a − c)² ≤ b²; two points: four-point holds, not geodesic; 2√2 > 2 | ok | new unit |
| C01 (7.2) | \|v(y)\| ≤ C d(y, x)^α, x ∈ Z, n = 3 | ∫_(B_r)\|v\|² ≤ C²r^(2α)·(4/3)πr³ = C′r^(3+2α) | ok | applied |
| C02 (3.4) | PHCA headings on main | §1.2 "Embeddings, products and composition", §3.2 "Interior estimates and regularity for ∂̄", §3.5 "Similarity principle and unique continuation" (isolated zeros with positive orders) | ok | applied |
| C03 (Conventions) | R6 and §9.2 on main | R6: ε-tube nearest-point retraction for closed-image Euclidean embeddings; §9.2: "dπ_z at a point of ι(N) is the orthogonal projection onto the tangent space, and the Lipschitz bound" | ok | applied |
| N01 (4.1) | KS24 p. 11 | (2.3) and V(u) stand on p. 11, ind_E on p. 12 | ok | applied |
| 7.3 locator | HWZ26 Theorem 5.7 | printed p. 18 (page markers equal printed pages in HWZ26), "[KS93, Thm. 2.4.6]", standing hypothesis u : Ω → T harmonic | ok | added |

No statement was written or changed in this run, so the table above, made when the statements
were written, stands. Its values were recomputed for three rows in this run: the tripod Check of
7.3 (the point 0.342·e^(7πi/18) is (0.1170, 0.3214), at squared distance 0.7797 + 0.1033 = 0.883
< 0.9025 from 1, in the sector (π/3, π); its distance from the vertex is
(2/3)·0.342^(3/2)·|cos(105°)| = (2/3)(0.2000)(0.2588) = 0.0345); the first 7.2 Check
(|v|² = (9/4)|z| ≤ (9/4)r on B_r(x) for x ∈ Z, so the integral is at most 3πr⁴, which is (iii)
with ε = 1); and the addition (Tau Ceti's `IsCATZeroSpace` asks the CN inequality at every
point m with d(x, m) = d(m, y) = d(x, y)/2, which is what the route proves for every such m).

## Elaboration

`lake env lean` on `packages/HarmonicMapsDictionary/Suggested.lean`, given by its absolute path and
run from the content directory, exited with code 0 and needed no build. Its complete output, with
the path shortened to the repository-relative one:

```
packages/HarmonicMapsDictionary/Suggested.lean:168:8: warning: declaration uses `sorry`
packages/HarmonicMapsDictionary/Suggested.lean:216:8: warning: declaration uses `sorry`
packages/HarmonicMapsDictionary/Suggested.lean:241:8: warning: declaration uses `sorry`
packages/HarmonicMapsDictionary/Suggested.lean:289:8: warning: declaration uses `sorry`
packages/HarmonicMapsDictionary/Suggested.lean:303:8: warning: declaration uses `sorry`
packages/HarmonicMapsDictionary/Suggested.lean:323:8: warning: declaration uses `sorry`
packages/HarmonicMapsDictionary/Suggested.lean:361:8: warning: declaration uses `sorry`
```

That is exactly 7 sorry warnings, one for each of the 7 theorems, and no other message.

**The supplier addition, elaborated the worker's way.** `additions.apply_package` applied the unit
to CATZeroSpaces as it is on main (0 problems), and `lake env lean` on that copy of the supplier's
`Suggested.lean` exited with code 0 with 21 sorry warnings and no other message; the new
declaration's warning is at line 255 of the copy. The object files of the supplier's three Tau Ceti
imports (`Topology.MetricSpace.CATZero`, `Analysis.GradientFlow.GeodesicConvex`,
`MeasureTheory.Measure.FrechetMean.Basic`) are present at the pin.

**Padding.** The worker's one-tactic probe rewrites only a `:= sorry` closing, and every theorem
here closes with `:= by` and `sorry` on the next line, so it probes nothing. The same probe was
run by hand on a scratch copy, with `first | rfl | infer_instance | (simp) | sorry` in place of
each of the 7 `sorry`s: four theorems still report `sorry`, and for three (`mvfderiv_coe_tensionField_sphere`,
`preimage_sphere_eq_boundary_of_freeBoundary`, `exists_harmonic_factor_of_isRegularPoint`) `simp`
makes progress and leaves unsolved goals. No theorem is closed by one tactic.

## `#check @` on every declaration

A scratch copy of `Suggested.lean` with `#check @TauCetiRoadmap.HarmonicMapsDictionary.<name>`
appended for all 17 declarations elaborated with exit code 0: 17 outputs, the 7 sorry warnings and
0 errors. Every binder is explicit in each declaration and there are no section variables. Compared
with the README statements:

- `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` carries `[I.Boundaryless]` and
  `[J.Boundaryless]`, `ContMDiff I J 2 u`, and quantifies over `C²` variations `ℝ × M → N` equal to
  `u` at time 0 and off a compact `K` at every time, as 2.1 states;
- `exists_harmonic_factor_of_isRegularPoint` carries `[CompleteSpace T]`, `d x y = dist x y`,
  `d.IsTree`, `IsEnergyMinimizing`, `Continuous u` and `IsRegularPoint`, as 7.3 states;
- the other five theorems and the ten definitions agree with the README and with the
  worker's `scratch/signatures.md` (0 lost section binders).

Nothing changed in this run. What the checks changed when the file was drafted:
- `IsContinuousRiemannianBundle` binders were added to `ksEnergyOn`, `MemW12Loc` and
  `IsEnergyMinimizing`, because `TauCeti.riemannianVolume` needs them.
- `< ∞` became `< ⊤`, because `∞` was ambiguous between the extended-real and `ContDiff`
  notations.
- The free-boundary theorem takes a C¹ metric binder (see the corrections).
- The free-boundary normal derivative uses `mvfderiv` (vector-space target) in place of `mfderiv`
  with ascriptions.
- `[J.Boundaryless]` and `[I.Boundaryless]` were added after the adversarial pass.

## Dependency check

```
depcheck: 49 roadmaps, 173 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

Other checks, all run on the final files:

- The full gate on a scratch copy of `README.md`, `Suggested.lean` and `metadata.toml`:

  ```
  gate HarmonicMapsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
    git: git status --short: fatal: not a git repository (or any of the parent directories): .git
  ```

  The `git=1` failure comes from the scratch copy not being a git repository; every other check
  passes.
- The citation-sign check (`depgraph.sign_problems` against the merge order and the roadmaps on
  main): no problem.
- The addition check, `additions.package_problems` (package, plan, content): no problem.
- `board.file_problems` on each of the eight deliverables, and the manifest validation of
  `sources.toml` under the worker's configuration: no problem.
- `roadmaps resolve` on `README.md` reports one lead, "CATZeroSpaces §6.4: CATZeroSpaces has no 6.4
  (checked main)". That section is the addition below. It reports no Lean names found nowhere.
  It did not check library names, so the 51 backticked Mathlib and Tau Ceti names of the README were
  grepped for their declarations in the pinned sources: all 51 are found. The less obvious ones:
  - `Bundle.ContMDiffRiemannianMetric.universalCover` (`Riemannian/Covering/Universal.lean`);
  - `TauCeti.LambdaMetric.IsTree.four_point` (`LambdaTree/GromovProduct.lean`);
  - `TauCeti.SmoothForm.exists_local_harmonic_primitive` (`Riemannian/OneForm/Harmonic.lean`);
  - `TauCeti.UniversalCover.isQuotientCoveringMap` (`UniversalCover/Action.lean`).
- `roadmaps overlaps`: no other open pull request changes this roadmap, drops an id it cites, or
  adds a CATZeroSpaces §6.4.

## Supplier citations

Main is at `1b5808e`. Since the design was written, the commits touching a cited supplier are the
`core = true` metadata lines, one added line in TeichmullerGeometry's README (a consumer entry),
progress reports, and a revision of PDE's README; PDE §3.2 was read again at `1b5808e` and still
states the classical Hopf boundary-point lemma with bounded `b` and `c` and "no continuity of the
coefficients", and the strong maximum principle. CATZeroSpaces Layer 6 still ends at `### 6.3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 2.2, 3.2, 6.2 | SobolevMapsBetweenManifolds §§4.1, 4.8, 5.1, 5.4, 10.1, 10.4 | yes | yes | vector-valued and intrinsic classes, colocal differential, operator norm, tangency |
| Conventions, 2.2, 4.1 | SobolevMapsBetweenManifolds §9.2 | yes | yes | dπ at ι(N) is the tangent projection; Lipschitz bound on the tube |
| Conventions, 2.2, 4.1 | RiemannianGeometry §R6 | yes | yes | ε-tube nearest-point retraction for closed-image Euclidean embeddings |
| Conventions | RiemannianGeometry Conventions | yes | yes | curvature sign, Δ⁺ |
| 4.1 | RiemannianGeometry §R3 | yes | yes | index form |
| 1.2, 7.2 | RiemannianGeometry §R4.6 | yes | yes | injectivity radius |
| 2.1, 4.1 | RiemannianGeometry §R5a | yes | yes | second fundamental form |
| 4.2, 5.2 | RiemannianGeometry §R5c | yes | yes | Schrödinger operators |
| 5.1, 5.2 | RiemannianGeometry §R5e | yes | yes | relatively compact smooth domains; σ_j(ρ) from σ_0 = 0 |
| 1.3, 3.4 | RiemannianGeometry/MinimalSurfaces §§6.3b–6.3d | yes | yes for m ≥ 3 | m = 2 by its route |
| 1.1 | RiemannianGeometry/Surfaces §5.1 | yes | yes | conformal invariance of the scalar energy |
| 1.2, 2.1 | Completed/HopfRinow Layers 1–2 | yes | yes | exponential map, normal neighbourhoods |
| 1.2, 4.3 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.1, 2.1, 4.3, 5.1 | DifferentialGeometry §§12.3, 12.4, 12.5 | yes | yes | Laplacian, Riemannian measure, outward normal |
| 3.1, 3.3 | TeichmullerGeometry §§0.1, 0.4, 1.2, 4.5 | yes | yes | quadratic differentials, markings, Teichmüller space, uniformization |
| Layer 3 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | Riemann surfaces |
| 3.4 | PseudoholomorphicCurveAnalysis §§1.2, 3.2, 3.5 | yes | yes | products; ∂̄-regularity; similarity principle with isolated zeros of positive order |
| 3.4 | Poincare3D §9.5 | yes | yes | branched minimal spheres in surfaces |
| 5.1 | PDE §3.2 | yes | yes | strong maximum principle; Hopf lemma with bounded coefficients (read again at `1b5808e`) |
| 6.1 | SingularRicciFlows §5.1 | yes | yes | heat flow between families of metrics |
| Conventions, 2.3, 7.3 | ContinuumRandomTrees §§1.1, 1.3 | yes | yes | real trees, segments, four-point condition |
| Conventions, 2.3, 7.3 | ContinuumRandomTrees §1.4 | yes | yes | real trees are the Λ-trees at Λ = ℝ with d = dist |
| 2.3 | CATZeroSpaces §§1.1, 3.3 | yes | yes | CN inequality; 1-Lipschitz nearest-point projection |
| 2.3, and through 2.3 7.3 | CATZeroSpaces §6.4 | addition | yes (in the addition) | four-point spaces are CAT(0) |

No supplier has an open pull request that changes a cited section (`roadmaps overlaps`).

## Supplier addition

`additions/four-point-cat-zero.md` is CATZeroSpaces **§6.4**, "Four-point spaces":
- **Placement.** It is appended after §6.3, the last unit of Layer 6 ("Layer 6: examples"), before
  that layer's `### Examples`.
- **Id.** Main has `### 6.1` to `### 6.3` and mentions no 6.4 anywhere, so 6.4 is the next free
  id.
- **Form.** It follows the supplier's units: "Prove `isCATZeroSpace_of_fourPoint`: … (Proved
  here.)", a Route, **Checks.** and `*Needs:*`.
- **Source.** It cites Sturm, Prop 3.4, p. 10, the locator the supplier's Layer 1 Examples already
  give for metric trees.
- **Route.** The route is the supplier's Layer 1 remark made a target.
- **Checks.** Four:
  - ℝ-trees through `TauCeti.LambdaMetric.IsTree.four_point`;
  - an equality case in ℝ;
  - {0, 1} ⊂ ℝ, showing that the geodesic hypothesis is needed;
  - the unit square in ℝ², showing that the converse fails.

`additions/four-point-cat-zero.lean` holds the declaration
`TauCetiRoadmap.CATZeroSpaces.isCATZeroSpace_of_fourPoint`. It takes `[PseudoMetricSpace X]`,
`[TauCeti.IsGeodesicSpace X]` and the four-point inequality, and concludes
`TauCeti.IsCATZeroSpace X`. The supplier's `Suggested.lean` already imports
`TauCeti.Topology.MetricSpace.CATZero`.

`additions.json`: `{"slug": "four-point-cat-zero", "supplier": "CATZeroSpaces", "layer": "Layer 6:
examples", "id": "6.4", "title": "four-point spaces are CAT(0)"}`.

The README cites it as CATZeroSpaces §6.4 in 2.3 (text and *Needs*), in the Layer 2 Dependencies
and in the contract.
