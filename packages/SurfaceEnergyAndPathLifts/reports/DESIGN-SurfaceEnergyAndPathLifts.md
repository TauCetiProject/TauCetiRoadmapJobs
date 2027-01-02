# DESIGN-SurfaceEnergyAndPathLifts

Design of the roadmap SurfaceEnergyAndPathLifts. Deliverables:
`packages/SurfaceEnergyAndPathLifts/design/README.md`, `packages/SurfaceEnergyAndPathLifts/design/plan.json`
and `packages/SurfaceEnergyAndPathLifts/sources.toml` (cited_for updated to README section ids).
Pins: Mathlib `3b556f815b813d7d43e156c4ffc2c07abb413ce0`, Tau Ceti `cfcbe3fbcc2f79cbc65825f61a23f7f969c61212`.

## What the design covers

A supplier roadmap towards the end goal of LeadingTermsOfLFunctionsOfAbelianVarieties, through
SurfaceEnergyAndPathLiftsPartII and the family parts the filed text names. Five layers, 22 sections,
40 plan targets.

- Layer 1 (§§1.1–1.4): surfaces as charted spaces over ℂ with holomorphic transitions (no Hausdorff
  axiom), patches and charts, the regular locus Reg(f) with (R1)–(R4) as the case of the
  QuasiregularMaps addition, the locality and Borel-image statements, charges, plane laws, and
  headline (1) (a plane law extends to exactly one charge).
- Layer 2 (§§2.1–2.4): the cases used of the metric differential and metric differentiation, the
  frame mean and Dirichlet density, conformal covariance of isotropic homogeneous integrands with
  headline (2), and headline (3) (half trace under (Q)).
- Layer 3 (§§3.1–3.6): headline (4) (the Dirichlet charge), plane formulas and bounds, bounds on
  surfaces, the form under (Q), the symmetric derivative, and the comparison with the smooth
  normalisations, the conformal energy measures and the Korevaar–Schoen energy.
- Layer 4 (§§4.1–4.6): costs, frame tests and their calculus, costs of maps, the adjacent tangent
  cone (T), headline (5) (comparison of costs) and headline (6) (comparison of Dirichlet charges)
  with its consequences.
- Layer 5 (§§5.1–5.2): Taylor series at a point as formal power series, their order and the Cauchy
  bound.
- Five supplier additions, written out in Exact supplier contracts: the chart calculus of local
  Lipschitzness (QuasiregularMaps, end of Layer 2), the metric differential (GeometricCurrents, end
  of Layer G3 after G3c), the metric differentiation theorem (GeometricMeasureTheory, end of Layer 1),
  and the infinitesimal parallelogram law and the conformal energy measures (HarmonicMapsDictionary,
  end of Layer 1).

## Adversarial pass

One row per statement (plan target, then the five additions). Every value below was computed by hand
for this design; the verdict says whether the statement survives as written.

| Statement | Instances tried | Values computed | Verdict |
|---|---|---|---|
| 1.1a patches and charts | identity of X; doubled-origin plane; translation chart | identity is a patch with source X; doubled origin: two copies of ℂ are charts, the space is second countable and not T2 | holds; no T2 needed |
| 1.1b Reg(f), (R1)–(R4) | constant map; f(z) = \|z\|^(1/2); groupoid of all homeomorphisms of ℝ with the chart x ↦ x³ | Reg(const) = X; Reg(\|z\|^(1/2)) = ℂ ∖ {0} since \|z\|^(1/2)/\|z\| → ∞; with the cube chart the identity fails at 0 (cube root not Lipschitz) while the identity chart passes | holds; the bi-Lipschitz hypothesis on the groupoid is needed for (R1) |
| 1.2a locality on measurable spaces | S = ∅; cover of ℝ by singletons, μ Lebesgue, ν = 0 | ∅: 0 = 0; singletons: each measurable subset has μ = 0 ≤ ν but μ(ℝ) = ∞ > 0 | holds; countability needed |
| 1.2b neighbourhood and chart forms | same singleton cover | singletons are not neighbourhoods in ℝ, so the form does not apply | holds |
| 1.2c Borel images, measure images | p(z) = z² on {1 < \|z\| < 2} | p(s) = {1 < \|w\| < 4}, Borel; p two-to-one, so the measure-image part (which needs injectivity) does not apply | holds |
| 1.3a charges | point target; area rule f ↦ A\|Lip(f) | point: Reg = X, (C1) empty; area rule: p(z) = 2z, g constant, s = B(0, 1): 4π vs π, so (C2) fails | holds; area is not a charge |
| 1.3b consequences (i)–(iv) | s = ∅; dir with p(z) = z² on the annulus | 0 = 0; dir_id(p s) = 15π, dir_p(s) = ∫ 4\|z\|² = 8π·15/4 = 30π | holds; injectivity in (iii) needed |
| 1.4a plane laws | zero rule; area rule | zero is a law; area: 4π ≠ π | holds |
| 1.4b uniqueness | charge zero on plane maps | forced zero by the chart formula | holds |
| 1.4c existence, headline (1) | zero law; Dirichlet law | zero charge; dir | holds |
| 2.1a speed, metric differential | identity of ℂ; ℓ¹ identity; \|Re z\| at 0; \|z\|^(1/2) at 0 | σ = \|v\|; σ = \|Re v\| + \|Im v\|; \|Re z\|: σ_0(v) = \|Re v\| but d(f(t), f(−t))/t = 0 ≠ σ_0(2) = 2; \|z\|^(1/2): quotients t^(−1/2)\|v\|^(1/2) → ∞, σ_0 ≡ κ | holds; directional limits do not give metric differentiability |
| 2.1b a.e. metric differentiability, measurability | ℓ¹ identity; \|Re z\| | everywhere; fails only on the null line Re z = 0 | holds |
| 2.2a frame mean, density | identity; constant; Re z; 2x + iy; ℓ¹ identity | F = 1, D = 1; D = 0; F = (cos²θ + sin²θ)/2, D = ½; F = (4cos²θ + sin²θ + 4sin²θ + cos²θ)/2 = 5/2, max σ² = 4; F = 1 + \|sin 2θ\|, D = 2, F(1) = 1 | holds; D is not the squared operator norm nor the value at a fixed frame |
| 2.2b properties at points of metric differentiability, (c) on Lip(f) | ℓ¹ identity, √2-Lipschitz | D = 2 = (√2)², attained only at θ = π/4 + kπ/2; for (c) with the default: C = max(K, \|κ\|) bounds F | holds; bound sharp |
| 2.2c measurability of D_f | s = ∅ | trivial | holds |
| 2.3a isotropic covariance | h = id; I(τ) = τ(e)², G trivial, h(x) = 3x | factor 1; σ(g∘h, x, e) = 3σ(g, 3x, e), factor 9 = 3² | holds |
| 2.3b conformal change, headline (2), O(2) form | f = id, p = az (a = 2, a = 0); p = 2z̄; p = 2x + iy | \|a\|² = 4, 0; λ = 2, D = 4; D_p = 5/2 vs \|det\| D = 2 and ‖Dp‖² D = 4 | holds; no law for non-conformal p |
| 2.4 half trace, headline (3) | identity of ℂ; \|Re z\| at Re z ≠ 0; ℓ¹ identity | 1 = 1; ½ = ½; D = 2 vs (1 + 1)/2 = 1 | holds under (Q); fails without it |
| 3.1 Dirichlet charge, headline (4) | identity of ℂ; constant | dir = A, dir(B(0, 1)) = π; 0 | holds |
| 3.2 plane formulas and bounds | ℓ¹ identity; identity of ℂ on s = ℂ | dir = 2A = (√2)²A, bound attained; dir(ℂ) = ∞, real mass 0, Bochner ∫_ℂ 1 = 0 | holds; both real conventions read 0 |
| 3.3 bounds on surfaces | log\|z\| with f(0) = 0; z² on the annulus | D = 1/(2\|z\|²), dir(B̄(0, 1)) = π ∫_0^1 dr/r = ∞, 0 ∉ Reg; 15π vs 30π | holds; compact set must lie in Reg(f) |
| 3.4 half trace for the charge | ℓ¹ identity | right side A(s), dir = 2A(s) | holds under (Q); fails without it |
| 3.5a symmetric derivative | A; Dirac mass at 0 | 1 everywhere; 1/(πr²) → ∞ | definition correct |
| 3.5b a.e. symmetric derivative | identity of ℂ; ℓ¹ identity | 1 = D; 2 = D everywhere | holds |
| 3.6a smooth maps | (x, y) ↦ (2x, y); Re z | ‖L‖²_F = 5, D = 5/2; D = ½ vs ‖grad‖² = 1 | holds; factor ½ against Tau Ceti `TauCeti.Manifold.dirichletEnergy` |
| 3.6b E_Φ = dir | identity of ℂ | both A | holds |
| 3.6c Korevaar–Schoen comparison | identity of ℂ; ℓ¹ identity | KS density (1/π)·2π = 2, energy density 1, D = 1; half KS density (1/2π)∫(1 + \|sin 2θ\|) = 1 + 2/π ≈ 1.637 < 2 | holds; strict without (Q) |
| 4.1a costs | constant map | cost (0, 0) | holds |
| 4.1b frame tests | s = ∅; s = {x} | exact; exact iff μ{x} = 0, else not bounded (u is ∅ or a point, area 0) | holds |
| 4.2 calculus | cost(f) + cost(f∘ρ), f the ℓ¹ identity, ρ rotation by π/4 | m = 4 forced by the measure 4A; q̄ + q̄′ = 2 + \|sin 2θ\| + \|cos 2θ\|, maximum 2 + √2 ≈ 3.414 at θ = π/8 | holds; attained + attained is not attained, so only the three stated sums |
| 4.3 costs of maps | ℓ¹ identity | q(v) = (\|Re v\| + \|Im v\|)², q̄ = q ∈ [1, 2] on the circle, m = 2 | attained, not exact |
| 4.4 tangent cone (T) | u = {Re z ≥ 0} at 0; product of fat Cantor sets | cone {Re v ≥ 0} at a null boundary point; holds a.e. with empty interior | holds |
| 4.5 comparison of costs, headline (5) | e = e′ attained; e = (0, A), e′ = 0 on B(0, 1) | equality; (0, A) bounded (m = \|c′\|², q = 0) not attained, π > 0 | holds; attainment needed |
| 4.6a comparison of Dirichlet charges, headline (6) | f = g, k = 1; f = max(Re z, 0), g = id, s = {Re z ≤ 0}, k = 0; snowflake N = (ℂ, \|a − b\|^(1/2)) | equality; 0 ≤ 0·∞ = 0; Reg(g) = ∅, dir_g = 0, dir_f(B(0, 1)) = π | holds; s ⊆ Reg(g) needed |
| 4.6b equalities | isometric image ι ∘ f | equal charges by (R4) with C = 1 both ways | holds |
| 5.1a T_z f | T_1(w²); T_z id | 1 + 2X + X² (coefficient f″(1)/2! = 1, not 2); z + X | holds |
| 5.1b ring laws, comparison with `TauCeti.taylorSeries` | T_0(w(1 + w)); T_2(1 + w + w²) | X + X²; 7 + 5X + X² | holds |
| 5.2a order | (w − 1)³; zero function | order 3 at 1, 0 at 0; ∞ = ∞ | holds |
| 5.2b Cauchy bound | wⁿ, r = 1, B = 1; n = 0 | coefficient 1 = B/rⁿ; \|f(z)\| ≤ B | holds; sharp |
| 5.2c open-disk bound | 1/(1 − w) on B(0, 1/2) | bound 2, coefficients 1 ≤ 2·2ⁿ; unbounded on B(0, 1), so no bound there | holds |
| QuasiregularMaps addition (R1)–(R4) | homeomorphism groupoid of ℝ, chart x³ | identity fails at 0 in that chart | needs the bi-Lipschitz groupoid hypothesis, as stated |
| GeometricCurrents addition | ℓ¹ identity; \|Re z\| | differential \|Re v\| + \|Im v\|; not metrically differentiable at 0 | holds |
| GeometricMeasureTheory addition | E = ℝ, A an interval; ℓ¹ identity; A null | τ = \|w\| × metric speed; τ = \|Re w\| + \|Im w\|; statement empty | holds |
| HarmonicMapsDictionary parallelogram law | ℓ¹ identity (violates the quadrilateral inequality) | q(1 + i) + q(1 − i) = 4 + 4 = 8 vs 2q(1) + 2q(i) = 4 | holds under the hypothesis; fails without |
| HarmonicMapsDictionary conformal energy measures | Φ = frame maximum, identity of ℂ; Φ = τ(1)² + τ(i)² on τ = ℓ¹ norm, a = e^(iπ/4); Φ = max τ² on (2x, y) | A; Φ(τ(a·)) = 2 + 2 = 4 ≠ 2, so not admissible; density 4 vs frame maximum 5/2 | holds; homogeneity hypothesis has content |

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

The filed text names SurfaceEnergyAndPathLiftsPartII (doubled disks, path flags, lifts); it is not
filed on the board. Beyond it, these general forms from the triage were not adopted here and are
proposed as parts of their own:

- Charges for any structure groupoid of locally bi-Lipschitz transitions on a finite-dimensional real
  normed space (the triage's G1), with headline (1) in that generality; the route of §1.4 carries
  over word for word.
- The Dirichlet charge on dianalytic surfaces, including non-orientable ones (the triage's G2(b)),
  via the O(2) form of §2.3 and the first item.
- Pseudometric targets for Layers 2–4 (the triage's G3), through the metric quotient. Not adopted
  because the filed statements take metric targets from §3 on, and the metric differential supplied
  by GeometricCurrents is stated for metric spaces.

## Gaps

All five are additions to roadmaps on main, written out under Exact supplier contracts and listed in
plan.json.

| Slug | Supplier | Placement | Needed by |
|---|---|---|---|
| chart-calculus-local-lipschitz | QuasiregularMaps | new section at the end of Layer 2 ("quasiregular maps and the outer distortion") | 1.1b |
| metric-differential | GeometricCurrents | new section at the end of layer G3, after G3c | 2.1a, 2.1b, 2.3a |
| metric-differentiation-theorem | GeometricMeasureTheory | new section at the end of Layer 1 ("rectifiable curves and arclength") | 2.1b |
| infinitesimal-parallelogram-law | HarmonicMapsDictionary | new section at the end of Layer 1 ("energies of maps") | 2.4 |
| conformal-energy-measures | HarmonicMapsDictionary | new section at the end of Layer 1 ("energies of maps") | 3.6b |

None of the four suppliers is touched by an open new-roadmap pull request (checked against the
scratch list of open heads); ownership of every notion was searched with `roadmaps grep` on main,
open heads and board packages. Cycle check: GeometricCurrents, GeometricMeasureTheory,
QuasiregularMaps, CATZeroSpaces and ClassicalArithmeticCompletion contain no mention of
HarmonicMapsDictionary or of this roadmap, so the new citations from the HarmonicMapsDictionary
additions create no cycle; the candidate gate confirms this.

## Sources that could not be read

- Kirchheim, *Rectifiable metric spaces: local structure and regularity of the Hausdorff measure*,
  Proc. Amer. Math. Soc. 121 (1994), Theorem 2 (the metric differentiation theorem). The publisher
  refused automated access (HTTP 403) by DOI and by direct link; no other legal copy was sought. It
  was sought only under the classical-citation rule, so no reference request was filed, and the
  README does not cite it. The GeometricMeasureTheory addition gives a complete route from Mathlib
  instead.

No suspicious instructions were found in any text read.

## Gate checks

Candidate gate (no UPWARD or CYCLE line):

```
candidate: SurfaceEnergyAndPathLifts is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1122 edges, 0 problem(s)
```

Sections gate (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line):

```
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Filed text

Statuses are carried in prose: "definition" sections define, "instance" sections say they record the
cases used of general statements and cite them, and every T1 route is written in its section.

| Filed section | Where it sits | Verdict |
|---|---|---|
| Preamble (i) surfaces and patches | Conventions; §1.1 | reworded |
| Preamble (ii) Lip, Reg, (R1)–(R4), chart calculus addition | Conventions; §1.1; QuasiregularMaps addition | moved: the addition is a new section at the end of QuasiregularMaps Layer 2, beside §2.8 |
| Preamble (iii) metric differential and differentiation | §2.1; GeometricCurrents and GeometricMeasureTheory additions | reworded |
| Preamble (iv) (Q) and the collection's stronger hypothesis | Conventions; §§2.4, 3.4, 4.3 locators | same |
| Preamble (v) covers, images, gluing, tools | Exact supplier contracts (From Mathlib, From Tau Ceti) | cited: Exact supplier contracts |
| Notation and conventions | Conventions | reworded |
| §1(a) charges | §1.3 | same |
| §1(b) consequences (i)–(iv) | §1.3 | same |
| §1(c) locality and Borel images | §1.2 | moved |
| §1 checks | §§1.2, 1.3 Checks | same |
| §2(a) uniqueness | §1.4(a) | same |
| §2(b) plane laws, headline (1) | §1.4(b) | same |
| §3(a) speed and metric differentiability | Conventions (Speeds); §2.1(a) | reworded |
| (A1) metric differential | GeometricCurrents addition | moved: a new section at the end of layer G3 after G3c, to which G3a's area discussion points, not text inside G3a |
| §3(b) a.e. metric differentiability, measurability | §2.1(b) | same |
| (A2) metric differentiation theorem | GeometricMeasureTheory addition | reworded (f Lipschitz on A for a map defined on E; placed at the end of Layer 1) |
| §4(a) frame mean, density | §2.2 | same |
| §4(b), (c) | §2.2(b), (c) | same |
| §4(d) conformal covariance, headline (2), conjugation | §2.3 | same |
| §4(e) measurability | §2.2(e) | same |
| §4 checks | §§2.2, 2.3 Checks | same |
| §5 half trace, headline (3) | §2.4 | same |
| (A3) infinitesimal parallelogram law | HarmonicMapsDictionary addition | moved: new section at the end of Layer 1 rather than inside §1.2 |
| §6(a) Dirichlet charge, headline (4) | §3.1 | same |
| §6(b) plane formulas | §3.2 | same |
| §6(c) on surfaces | §3.3 | same |
| §6(d) under (Q) | §3.4 | same |
| §6(e) symmetric derivative | §3.5 (definition) | same |
| §6 Relation (Frobenius, energies, E_Φ, Korevaar–Schoen) | §3.6 | reworded (stated as three theorems) |
| (A4) conformal energy measures | HarmonicMapsDictionary addition; §3.6(b) | moved: new section at the end of Layer 1; its route no longer cites this roadmap (see Doubts) |
| §7(a) costs | §4.1 | same |
| §7(b) frame tests | §4.1 | same |
| §7(c) calculus | §4.2 | same |
| §7(d) costs of maps | §4.3 | same |
| §7 checks | §§4.1, 4.3 Checks | same |
| (T) tangent cone | §4.4 | same |
| §8(a) headline (5) | §4.5 | same |
| §8(b) headline (6) | §4.6(a) | same |
| §8(c) consequences | §4.6(b), (c) | same |
| §8 checks | §4.6 Checks | same |
| §9 conventions (T_z via ClassicalArithmeticCompletion §2.5, ring laws) | §5.1 | same |
| §9(a) order | §5.2(a) | same |
| §9(b) Cauchy bound | §5.2(b) | same |
| §9 Manuscript | §5.2 locator; References | same |
| Why it matters | Summary; Downstream consumers; Scope and ownership | reworded |
| Known sources | References; sources.toml | same |

## Beyond the filed text

- §1.3 API: extensionality of charges; sums and [0, ∞]-multiples of charges are charges.
- §2.3: the O(2) form stated explicitly (real derivative λR, either orientation), the instance of
  the filed general statement with G the orthogonal group.
- §3.5(b): for locally Lipschitz f : ℂ → M, the symmetric derivative of dir_f exists and equals D_f
  almost everywhere (Besicovitch differentiation with the density of §3.2). The filed §6(e) states
  only the convention.
- §3.6(c): the Korevaar–Schoen comparison written as a theorem with the identity
  E(f; U) = ∫ over U of the circle average of F_z, and the normalisation against
  HarmonicMapsDictionary §1.1.
- §5.1: T_z f = `TauCeti.taylorSeries` f z for f analytic at z, with the Tau Ceti ring laws named.
- §5.2(b′): the open-disk Cauchy bound for T_z, read from Tau Ceti
  `DifferentiableOn.norm_coeff_taylorSeries_le_of_forall_mem_ball_norm_le`; the filed (b) follows.
- Checks added: the doubled-origin surface; Reg of |z|^(1/2); the singleton-cover counterexample;
  the area rule violating (L2); z² on the annulus (15π vs 30π); log|z| (infinite charge of the closed
  disk); the non-conformal map 2x + iy (5/2 vs 2 and 4); (0, A) against (5); the snowflake target
  against (6); the failure of attained + attained (2 + √2 < 4); the Dirac mass; the fat Cantor
  product; Taylor computations; the checks of the five additions.
- Origin of the statements: the filed statements come from the formal library (OAI26SAClib), which is
  machine-written and unrefereed, and are located there by file and declaration. The manuscript
  (OAI26SAC3) is compared only with §5.2(b). No classical reference is cited, because none could be
  read legally (Kirchheim, above) and the rest is new to the library. The general statements of
  §§1.2, 2.3 and 4.4, the targets 3.5(b), 3.6 and 5.2(b′), and the five additions have locators only
  to the library's special cases or ingredients; they are deductions, with complete routes from
  Mathlib and the pinned Tau Ceti.

## Doubts about the filed text

- **(A4) route cites this roadmap.** The filed route of (A4) uses §3(b) of this roadmap for
  measurability. HarmonicMapsDictionary comes earlier in the merge order and cannot cite this
  roadmap, so the addition as written derives almost-everywhere metric differentiability and
  measurability from the GeometricMeasureTheory and GeometricCurrents additions and proves the
  tangent fact inline.
- **(A4) duplicates (4) and (6).** For Φ the frame maximum, (A4) gives existence, uniqueness and the
  comparison of the Dirichlet charge again. The filed text keeps the concrete proofs of (4) and (6)
  as independent of (A4); both are kept. The triage proposed keeping (A4) in this roadmap (its G4);
  the filed placement in HarmonicMapsDictionary is followed.
- **Placement of (A1).** The filed text says "add to G3a". An addition cannot rewrite planned text,
  so it is a new section at the end of layer G3. The triage (C3) proposed GeometricMeasureTheory
  instead, since G3a says the metric form is not a target there; the filed supplier is followed.
- **(T) and §1(c) have no owner.** (T) would sit naturally beside the density points of
  GeometricMeasureTheory §2.1, and the locality statements of §1.2 in a measure-theory roadmap; they
  stay here, as filed.
- **Lip(f).** The filed text calls Lip(f) the locus of Mathlib's `LocallyLipschitz`; Mathlib has only
  the global condition, so the locus is defined here (Conventions).
- **Default value κ.** Off Lip(f) the speed and the density take default values (D = κ² for
  |z|^(1/2) at 0). Only Lip(f) is integrated over, so no statement depends on κ; §2.2(c) is the only
  filed statement whose proof meets the default, and its route works for every real κ.
- **Two Taylor series.** T_z f (from ClassicalArithmeticCompletion §2.5, coefficients f⁽ⁿ⁾(z)/n! for
  every f) and `TauCeti.taylorSeries` (iterated divided differences) agree for f analytic at z, which
  every filed statement assumes. The triage (C5) proposed treating §9 as Tau Ceti's; the filed
  definition is kept, with the identification as an API item and the open-disk bound cited from
  Tau Ceti. The order statement is kept as a target, because Tau Ceti states it only for
  `TauCeti.HolomorphicFunctions.order_taylorSeries` on functions holomorphic on an open set.
- **Section ids.** The triage (C1) proposed ids whose minor number is the filed § number. The
  README numbers sections consecutively within each layer (1.1–1.4, 2.1–2.4, 3.1–3.6, 4.1–4.6,
  5.1–5.2); the Filed text table above gives the map.
