# Design report: DESIGN-PositiveHermiteInterpolation

Roadmap `PositiveHermiteInterpolation` (new; Part I of a two-part family whose Part II,
PositiveHermiteInterpolationPartII, has an accepted triage on the board). Deliverables:
`packages/PositiveHermiteInterpolation/design/README.md`, `packages/PositiveHermiteInterpolation/design/plan.json`,
`packages/PositiveHermiteInterpolation/sources.toml` (updated `cited_for` and locators) and this report.

## What the design covers

- **Three layers, six sections, numbered continuously** (1.1–1.4, 2.5, 3.6), so that the minor number of
  a section is the number of the filed section and the family's citations "§N(x)" land on clause (x) of
  the section with minor number N. This follows constraint C1 of the triage and the Part II brief's C2,
  which already cites the base as 1.1–1.4 with lettered clauses.
- **Layer 1 (weighted smooth spaces, sparse multiplicities, corkscrews and matching).**
  - 1.1: the spaces 𝓔_a(V) and 𝓔_a(J; V), the seminorms as `Seminorm.weightedSup`, the weighted suprema
    p_(w,k) and their rules, instances and examples; cutoffs (s_(p,q), plateaus with independent widths,
    χ_T and the tail bound); the bilateral transform (unconditional rules, derivative rule, holomorphy and
    derivative formula on the strip, family bounds, Fourier facts on the imaginary axis); limits and normal
    summability; and (f), the Fréchet structure for every real a.
  - 1.2: logarithmic sparsity, gaps, finiteness of nodes, the weighted amalgam estimate (general statement)
    and the kernel bound.
  - 1.3: the corkscrew condition on ℝ, its ball form, closure rules, banks, and (d) the general form in a
    pseudometric space.
  - 1.4: matching, its rules, offsets, sums over clusters, and (e) offsets with no decay.
- **Layer 2 (smooth majorants).** 2.5: the general statement on ℝ^d, the instance on ℝ with the weighted
  bound, and (c) the general form on a finite-dimensional real normed space with a Haar measure.
- **Layer 3 (the strip of absolute convergence).** 3.6(d): the strip as the interior of an
  exponential-moment interval. The definition of the strip is in 1.1(a) (constraint C2: filed §1(d) uses
  it). Filed §6(a)–(c) restate 1.1 items (constraint C3); 3.6 names them by letter and does not restate them.
- **Suppliers**, all on main: ProbabilisticAndMetricNumberTheoryPartII §2.5, MellinTransformOnWeightedSpaces
  §1.2, AutomorphicSpectralTheory §0.12, as the filing names them. No supplier addition, no gap.
- **Consumers**: PositiveHermiteInterpolationPartII (1.1, 1.2(b), 1.3(b), 1.4(b)–(d)) and the eight family
  parts the filing names, none of which has a board target, package or roadmap yet.

## Findings against the triage brief

- **G2 (corkscrews in a pseudometric space) as the brief states it is false in one direction.** The brief
  claims that for C ≥ 0 the definition is equivalent to the ball form in every pseudometric space. The
  forward direction holds there (triangle inequality). The converse route needs that an inclusion of
  closed balls B(u, r) ⊆ B(T, R) gives dist(u, T) ≤ R − r, which fails in spaces with few points: in ℤ,
  B(1, 0.95) = {1} ⊆ B(0, 1.9) = {−1, 0, 1} while 1 > 1.9 − 0.95. It holds in a real seminormed space
  (the point u + r(u − T)/‖u − T‖). 1.3(d) states the forward direction in pseudometric spaces and the
  equivalence in real seminormed spaces; translation is stated in seminormed additive groups.
- **G4 (majorization on a finite-dimensional space) as the brief states it does not contain the filed
  form.** The brief's bound ‖D^n h(x)‖ ≤ (∫‖D^n ρ‖)·sup|f| gives |D^α h(x)| ≤ (∫‖D^n ρ‖)·sup|f|, weaker than
  the filed ‖D^α ρ‖₁, since |D^α ρ| ≤ ‖D^n ρ‖. 2.5(c) states the directional bound
  |D^n h(x)(v_1, …, v_n)| ≤ (∫|D^n ρ(·)(v_1, …, v_n)|)·sup|f|, whose case of coordinate vectors is the filed
  bound, and the operator-norm bound beside it. The convolution formula for D^n h is Tau Ceti's
  `HasCompactSupport.iteratedFDeriv_convolution_left` (locally integrable second factor), which replaces the
  difference-quotient route of the filing.
- **σ_i made definite.** The filing fixes "σ_i ≥ 1 bounding |s^(i)|" without choosing it; 1.1(c) takes
  σ_i = max(1, sup|s^(i)|), which meets both conditions, so every constant of 1.1(c) is determined.
- **Seminorms on a vector space.** The filing says ‖f‖_(a,k) "is `Seminorm.weightedSup`" for the maps
  f ↦ f_j^(l)(x). These maps are linear only on smooth families (for f = |x| and g = x − |x| the derivatives
  at 0 are 0, 0 and 1), so 1.1(a) states it on the space 𝓔_a(J; V) of bounded families, where the
  hypothesis of `Seminorm.weightedSup_apply` also holds.

## Notions moved down from later roadmaps

None. Every supplier is on main; nothing is taken from a roadmap later in the merge order.

## Proposed Part IIs

None beyond PositiveHermiteInterpolationPartII, which is already a board target (positive Hermite
interpolation and the tools it needs beyond 1.1–1.4).

## Gaps and supplier additions

None. `plan.json` has `"gaps": []`. The filing asks no supplier for an addition.

## Ownership against open work

- `roadmaps grep -i --fixed --readme-only`, one phrase per call over main and the open heads
  (index of 2027-01-02): "corkscrew", "logarithmically sparse", "flat dilation", "matching of transform",
  "weightedSup": no match. "Positive Hermite": only ComputationalNumberTheory (positive Hermite pivots of
  lattice bases, another object). "Hermite data": SplineApproximationAndTotalPositivity (divided
  differences of polynomials). "bilateral Laplace": ZerosOfEllipticLFunctions (transforms of tents and ramp
  sums) and a source note of AnalyticNumberTheoryPartIII. "strip of absolute convergence":
  AnalyticNumberTheoryPartIII and MellinTransformOnWeightedSpaces, for Mellin transforms. "smooth
  majorant": EffectiveClassNumbers and ArithmeticStatisticsPartVI (other notions). "e^{a|x|}":
  ConjugateFunctionAndFiniteHilbertTransform and SpecialFunctionsOrthogonalPolynomialsGeneral (moments and
  Hilbert transforms, no function space). "exponential weight" (116 lines): MixedHodgeModulesAndIrregularHodgeTheory,
  KloostermanMomentsAndPotentialAutomorphy, StandardDistributions, RealVariableHarmonicAnalysis (§12.1 is the
  Kato square-root operator) and others; none defines a space of smooth functions with weight e^(a|x|).
  "amalgam": amalgamated products in group theory; the Wiener amalgam norm of TimeFrequencyAnalysis §5.5
  (recorded by the triage) is named in Scope and ownership as a comparison.
- Board packages: `grep` over `packages/*/target.md` and `packages/*/design/README.md` for corkscrew,
  logarithmically sparse, flat dilation and PositiveHermiteInterpolation finds only this roadmap and its
  Part II. The board-packages index lists no package under review.
- Pinned libraries: no space of smooth functions with weight e^(a|x|), no local-supremum majorant and no
  large-scale corkscrew condition (triage searches, rechecked for "weightedSup" users: the symbol classes of
  `Analysis/Pseudodifferential`, the weighted max norm, test-function norms, Lie Schwartz functions; all
  other objects). Tau Ceti's corkscrew lemmas are small-scale frontier conditions (comparison).
- This roadmap owns what Scope and ownership lists; no declaration name is proposed in backticks (there is
  no `Suggested.lean` at this stage), so no proposed name collides with a declaration of another roadmap.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a) ‖·‖_(a,k) | 1/cosh at a = 1 and a = 3/2; J = ∅; f = 0 | sup 2/(1 + e^(−2\|x\|)) = 2 (not attained); e^(3\|x\|/2)/cosh x → ∞; 0; 0 | holds; 1/cosh ∈ 𝓔_a iff a ≤ 1 | Check added |
| 1.1(a) seminorm = weightedSup | weights e^(−a\|x\|); f = \|x\|, g = x − \|x\| | best C in ‖f^(l)(x)‖ ≤ C e^(−a\|x\|) is sup e^(a\|x\|)‖f^(l)(x)‖; derivatives at 0: 0 + 0 ≠ 1 | linear only on smooth families | stated on 𝓔_a(J; V) |
| 1.1(a) weight e^(a\|x\|) vs e^(ax) | 1 − s(x), a = 1 | e^x(1 − s(x)) ≤ e; e^(\|x\|)(1 − s(x)) = e^(−x) → ∞ as x → −∞; transform diverges for Re z ≤ 0 | one-sided weight loses holomorphy | Check added |
| 1.1(a) von Neumann description | seminorm family indexed by k | bounded set iff sup_(j) ‖f_j‖_(a,k) < ∞ for each k (`WithSeminorms.isVonNBounded_iff_seminorm_bounded`) | holds | none |
| 1.1(b) bilinear rule | g = h = 1/cosh, w = w′ = e^(\|x\|), β = product, k = 1 | LHS sup e^(2\|x\|)\|(sech²)′\| → 8 (numerically 8.0000); RHS 2·1·2·2 = 8 | holds, sharp in the limit | none |
| 1.1(b) support-weight rule | w = 1 except w(0) = 100, w′ = 1, N = 1, g = sin | hypothesis holds off x = 0; p_(w,1)(sin) ≥ 100·\|cos 0\| = 100 > 1 = p_(w′,1)(sin) | continuity of w is needed (filed has it) | none |
| 1.1(b) affine rule | c = 0; c = 2, t = 0, w = w′ = 1, g = sin | constant g(t): order 0 only, factor 1; p(sin 2x) = 2 = 1·2·1 | holds, sharp | none |
| 1.1(b) integral bound | f = e^(−a\|x\|) | ∫ = 2/a = (2/a)·1 | equality | none |
| 1.1(b) 1/cosh recursion | n = 1, 2 at x = 0 | P_1 = −u; P_2 = 2u² − 1; (sech(ax))″(0) = −a² = a²P_2(0) | holds | none |
| 1.1(b) translation factor | e^x ∈ 𝓔_(−1), t ≤ 0 | ‖e^x‖_(−1,0) = 1; ‖τ_t e^x‖ = e^(−t) = e^(\|t\|) | factor attained | Check added |
| 1.1(b) dilation | c = 0 | x ↦ f_j(0) in 𝓔_0 with norm ‖f_j(0)‖ ≤ ‖f‖_(a,0) | holds | none |
| 1.1(c) χ_T | T = −1/2, −1, 0 | χ_(−1/2)(0) = s(1/2)² = 1/4; χ_(−1) = 0; χ_0(0) = s(1)² = 1 | holds; nonzero iff T > −1 | Check added |
| 1.1(c) difference formula | (p, q, p′, q′) = (−1/2, 1/2, −1/2, 1/2) | s_(p,q) − s_(p′,q′) = 0; plateau at 0 = 1/4 | hypothesis q ≤ p′ needed (filed has it) | Check added |
| 1.1(c) tail bound for T < 0 | b < a, T = −5 | where f − χ_T f ≠ 0, e^((b−a)\|x\|) ≤ 1 ≤ e^(−5(b−a)) = N | holds | route says so |
| 1.1(c) κ_k | k = 0 | σ_0 = 1, c(0,1) = 1, κ_0 = 2 ≥ sup\|χ_T\| = 1 and ≥ sup\|1 − χ_T\| = 1 | holds | none |
| 1.1(d) translation sign | 1_[0,1], c = 1 | (e^(2z) − e^z)/z = e^z (e^z − 1)/z | e^(cz), agrees with PMNT II §2.5 at s = −z (e^(−sc)) | witness in Conventions |
| 1.1(d) unconditional rules | f = 1 (no convergence anywhere) | τ_c f = f: both sides 0 = e^(cz)·0; conj, reflection: 0 = 0 | hold by the conventions | stated as such |
| 1.1(d) derivative rule | f = 1/cosh, z = 1/2 | ∫ e^(x/2)(−tanh x/cosh x) dx = −2.221441 (numerical); −z π/cos(πz/2) = −π/√2 = −2.221441 | sign −z confirmed | none |
| 1.1(d) family bounds | f = 1/cosh, a = 1, b = 0, z = 0 | \|f̂(0)\| = π ≤ 4; \|f̂″(0)\| = π³/4 = 7.7516 ≤ 8; 2π = 6.283 ≤ 12 | hold | Check added |
| 1.1(d) jet bound closed form | k = 2, a = 1 | ∫ x² e^(−\|x\|) dx = 4.0000 (numerical) = 2·2!/1³ | holds | closed form added |
| 1.1(d) holomorphy strip | 1/cosh at z = 1 | integrand e^x/cosh x → 2, not integrable; π/cos(πz/2) has a pole at 1 | strip is open | Check in 3.6 |
| 1.1(d) shift derivative | n = 1 | (e^(cz) f̂)′ = f̂′ e^(cz) + c f̂ e^(cz) = Σ_(k≤1) C(1,k) f̂^(k) c^(1−k) e^(cz) | holds | none |
| 1.1(d) conjugation identity | any f, F = f̂ | F_conj = conj∘F∘conj as functions; `deriv_conj_conj` is an identity of functions with no hypothesis | holds unconditionally | added beside the filed form |
| 1.1(d) Fourier normalisation | 𝓕f(w) = ∫ e^(−2πixw) f | f̂(iy) = 𝓕f(−y/(2π)); inversion for 1/cosh: (2π)⁻¹∫ π/cosh(πy/2) dy = 1.0000 (numerical) = f(0) | holds | Check added |
| 1.1(e) a ≥ 0 in the filed route | a = −1, u_n = 2^(−n) e^x | ‖u_n‖_(−1,k) = 2^(−n), summable; sup_x \|u_n^(l)\| = ∞, so `contDiff_tsum` does not apply; sum 2e^x ∈ 𝓔_(−1) | filed restriction is an artefact of the route | 1.1(f) drops it |
| 1.1(f) completeness | V not complete, constant functions v_n | Cauchy in 𝓔_0(V); a limit would be the constant lim v_n ∉ V | completeness of V needed | Check added |
| 1.2(a) sparsity | indicator of ℤ; of {1/n}; m = 0 | D = 2/log 2 = 2.885; infinitely many nodes in [0,1]; every D | as stated | Checks added |
| 1.2(b) log W(s + t) ≤ 4 log W(s) log W(t) | s = t = 0; s = t = 10 | 0.693 ≤ 1.922; 3.091 ≤ 24.70 | holds | none |
| 1.2(b) sup_[n,n+1) W^(−2) ≤ 4/W(n)² | n = 0, −1 | 1/4 ≤ 1; 1/4 ≤ 4/9 | holds | none |
| 1.2(b) κ and kernel bound | indicator of ℤ, t = 0 | κ = 16(log 2/4 + 2(−ζ′(2) − log 2/4)) = 27.2287 (numerical sum 27.2287); kernel sum 1.03987 ≤ 2κ = 54.46 | holds | Check added |
| 1.2(b) amalgam estimate | μ = 0; K = 0 | both sides 0 | holds | none |
| 1.3(a) ball form | C = 0; C = −1/2, E = {T} | C = 0: both say [T − R, T + R] ⊆ E for R ≥ 1/2; C = −1/2: radius R/0 = 0, ball form holds, definition fails | hypothesis C ≥ 0 needed (filed has it) | Check added |
| 1.3(a) manuscript example | ⋃[4^μ, 2·4^μ], T = 0 | u = 4^μ + L/2 < 4.5 L; as L → 1⁺ the ratio → 4.5 | best constant 9/2 (manuscript: 5) | Check added |
| 1.3(b) half-lines | [T, ∞), L ≥ 1 | u = T + L/2, \|u − T\| = L/2 ≤ L | constant 1 (even 1/2) | none |
| 1.3(c) banks | n = 1, T = 0; n = 2, T = 100 | right bank ⋃[16^μ, 2·16^μ], best constant 33/2 ≤ 8192; banks [68, 84] (i = 1) and [98, 99] (i = 0) at distance 14 | hold | Check, example added |
| 1.3(d) converse | ℤ, B(1, 0.95) ⊆ B(0, 1.9) | 1 > 0.95 | fails in pseudometric spaces | restricted to seminormed spaces |
| 1.4(a) matching | J = {1, 2}, m = 1_{0}, ψ = 1/cosh | (ψ, ψ) vs (0, 0): differences 0 = 0, offset π; (ψ, 0): π ≠ 0 | as stated | Check added |
| 1.4(b) real multiples | r = 0; non-convergent f | (0·f)^ = 0; `iteratedDeriv_const_mul_field` has no hypothesis | holds | none |
| 1.4(c) vs (e) | f = 1/(1 + x²) (in 𝓔_0 only) | f̂ = π e^(−\|Im z\|) on iℝ, 0 off it; f̂(conj z) = conj f̂(z); f̂(0) = π real; f̂^(k)(0) = 0 for k ≥ 1 | (e) applies, (c) does not | Check added |
| 1.4(d) evenness | m = 1 at y = 1 only; v̂(i) = f̂(i), v̂(−i) = 0 | (Re v)^(i) = (v̂(i) + conj v̂(−i))/2 = f̂(i)/2 | evenness needed (filed has it) | none |
| 2.5(a) radius 2s | f = 1_{0}, d = 1 | h(0) = 1; h(x) > 0 iff \|x\| < 2s; at x = 3s/2, f = 0 on B(x, s) | radius s would be false | Check added |
| 2.5(b) substitution | ρ(u) = r⁻¹ψ(u/r) | unit mass; support in the closed r/4-ball; ∫\|ρ^(n)\| = r^(−n)∫\|ψ^(n)\| | holds | none |
| 2.5(b) r = 0 | any bounded f | S ≡ f(0), h ≡ f(0), smooth | holds | none |
| 2.5(b) weighted bound | f = e^(−a\|x\|), N = 1 | bound e^(ar); direct e^(a\|x\|)h(x) ≤ e^(ar/2) | holds | Check added |
| 2.5(c) E = 0 | Haar = cδ_0 | ρ(0) = 1/c, h(0) = f(0); sphere of radius s > 0 empty | holds | none |
| 2.5(c) vs filed D^α bound | coordinate vectors | \|D^α h\| = \|D^n h(e_(i1), …)\| ≤ ∫\|D^α ρ\|·sup\|f\| | directional form contains the filed bound | stated so |
| 3.6(d) | 1/cosh; 1/(1 + x²); e^x/cosh 2x | (−1, 1); {0}, empty interior; (−3, 1) | holds | Checks, example added |

Context checks: every statement of 1.1 with a norm assumes "bounded in 𝓔_a" (the Conventions say a norm is
written only then); the family bounds of 1.1(d) carry a > 0 and |Re z| ≤ b < a; normal summability carries
a ≥ 0 in (e) and drops it only in (f), which assumes complete V; matching statements carry a > 0 where the
filing has it. Generality: every README statement has the generality of the plan's statement; the
manuscript's narrower hypotheses (J finite and nonempty, a > 0, E closed, C ≥ 1, discrete symmetric nodes)
are noted at the sections and are never imposed.

## Sources

- OAI26AHPI and OAI26AHPIlib (both certified, author-page, openai/math commit a2bbc6f) were read from the
  worker's cache. The thirteen library files were fetched through the sources service without the
  manifest (the manifest keeps the one key, keyed by P1/Decay.lean, as the triage recorded). Every
  declaration named at a Locator line was read in its extraction (e.g. OAI26AHPIlib P1/Sparse.lean
  extraction lines 17–20 for LogSparse, P1/Room.lean lines 18–19 for Room, P1/Interpolation/Match.lean lines
  39–52 for jet, SameJet and JetMatch, P1/InterpolationUpper.lean lines 181–185 for smoothHull and hullCost,
  P1/Window.lean lines 71–72 and 113 for cutoff and cutCost, CommonStep.lean lines 28–29 and 202–203 for
  trStep and trPlateau). The manuscript's Section 6.1 is OAI26AHPI lines 1192–1220 (p. 22; printed page =
  position).
- `sources.toml`: `cited_for` now names the design's sections; the OAI26AHPI locator adds Theorem 6.4 and
  Corollary 6.5 (p. 23), named in the scope only. `sources check`: 0 problems.
- No text is missing; no `needs-references.toml` was written.
- **Statements new with the source texts.** The two manuscripts of the collection are the only entries of
  References. The classical facts the roadmap uses are cited to Mathlib and Tau Ceti declarations (Fourier
  inversion, the Riemann–Lebesgue lemma, Hölder's inequality, integration by parts, the Leibniz rule,
  convolution with a compactly supported smooth function, differentiation under the integral) or to the
  supplier roadmaps (holomorphy and the logarithm rule for two-sided and Mellin transforms, vector
  summation), or are given complete elementary routes (the amalgam tiling estimate, the completeness of
  𝓔_a, mollification of a local supremum). The statements I take to be new with the source texts are:
  the class of families bounded in 𝓔_a in the form of Definition 6.1; logarithmically sparse multiplicities
  with (6.1); the corkscrew condition on large scales at one point, (6.2) ("room at a point"); the banks
  of 1.3(c); matching of transform derivatives with label differences at zero, its offsets and cluster
  sums (1.4); the calculus constants of the cutoffs (κ_k, c(k, r)); and the one-dimensional smooth majorant
  with its weighted bound (2.5(b)). The weighted amalgam estimate and the majorization on ℝ^d are filed as
  general statements with elementary routes; no standard text was read for them, and none is cited.

## Dependency check (gate --candidate)

    candidate: PositiveHermiteInterpolation is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1122 edges, 0 problem(s)

No UPWARD or CYCLE line. All three suppliers are on main.

## Section check (gate --sections)

    sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Negative control: a scratch copy of the README with `ProbabilisticAndMetricNumberTheoryPartII §2.97` in
place of `§2.5` on the Needs line of 1.1 gives

    UNRESOLVED: TauCetiRoadmap/PositiveHermiteInterpolation/README.md:87: ProbabilisticAndMetricNumberTheoryPartII §2.97: not in the README
    sections: 1 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

so the supplier citations are read.

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Every
backticked Mathlib and Tau Ceti name was looked up in a declaration index of the pins (file and line);
`MeasureTheory.integral_sub_right_eq_self` and `MeasureTheory.integral_neg_eq_self` are `to_additive`
forms of `integral_mul_right_eq_self`/`integral_div_right_eq_self` and `integral_inv_eq_self`
(Mathlib MeasureTheory/Group/Integral.lean, namespace MeasureTheory), used under these names in
Mathlib (Probability/Distributions/Cauchy.lean, Analysis/Convolution.lean).

Local design-lane checks (worker python): `validate_plan` ok; process residue, LaTeX, pull-request numbers,
private paths, layer ids and target ids: no hits. The plan's target graph has no cycle (21 targets).

## Filed text

| filed section | where in the roadmap | treatment |
|---|---|---|
| Scope, Layers, T1 and status conventions, General inputs, Notation | Summary, How to read the build, Conventions | reworded; layer 3 renamed by its mathematics (C3) |
| §1(a) definitions | 1.1(a) | reworded; seminorm stated on the space 𝓔_a(J; V) (linearity); strip definition moved here from §6(d) |
| §1(b) rules, instances, examples | 1.1(b) | same statements, reworded |
| §1(c) cutoffs | 1.1(c) | reworded; σ_i made definite as max(1, sup\|s^(i)\|) |
| §1(d) transforms | 1.1(d) | reworded; holomorphy and the derivative formula on the strip carried as the citations the filing names (ProbabilisticAndMetricNumberTheoryPartII §2.5, MellinTransformOnWeightedSpaces §1.2); conjugation identity also stated with no hypothesis |
| §1(e) limits and normal summability | 1.1(e) | same, with the citation AutomorphicSpectralTheory §0.12 as filed |
| §1 Needs, Source, Status | 1.1 Needs, Locator, Status | citations as filed; file:line ranges become file and declaration names (C8); status same (definitions; T1) |
| §2(a)–(b) | 1.2(a)–(b) | same, reworded; status same (definitions; T1; amalgam estimate a general statement, instance T1) |
| §3(a)–(c) | 1.3(a)–(c) | same, reworded; status same |
| §4(a)–(d) | 1.4(a)–(d) | same, reworded; status same (definition; T1) |
| §5(a)–(b) | 2.5(a)–(b) | same, reworded; status same (general statement (a); definition and T1 (b)) |
| §6(a) cutoffs defined once | 1.1(c); named by letter in 3.6 | cited: 1.1(c) |
| §6(b) derivative rule | 1.1(b) (instances); named by letter in 3.6 | cited: 1.1(b) |
| §6(c) complex reading | 1.1(b) (linear-map instance); named by letter in 3.6 | cited: 1.1(b) |
| §6(d) strip of absolute convergence | definition in 1.1(a); characterisation in 3.6(d) | moved (definition, C2); characterisation same; status same (definitions; T1) |
| Why it matters (end goal) | Summary, first two sentences | reworded: LeadingTermsOfLFunctionsOfAbelianVarieties, reached through PositiveHermiteInterpolationPartII |
| Known sources, licence | References, sources.toml | same keys (OAI26AHPI, OAI26AHPIlib) |

Citations of other roadmaps as filed: ProbabilisticAndMetricNumberTheoryPartII §2.5,
MellinTransformOnWeightedSpaces §1.2 and AutomorphicSpectralTheory §0.12, each on main under that name and
section, each on the Needs line of 1.1. The comparison declarations the filing names
(`TauCeti.exists_contDiff_plateau`, `HasCompactSupport.norm_iteratedFDeriv_convolution_left_le`) are named as
comparisons.

## Beyond the filed text

- General forms, each beside the filed statement it contains: 1.1(f) (𝓔_a(J; V) is Fréchet for every
  real a, and normal summability without a ≥ 0); 1.3(d) (corkscrews in pseudometric spaces, the equivalence
  in seminormed spaces); 1.4(e) (offsets, and the sum and translate rules, with no decay); 2.5(c)
  (majorization on a finite-dimensional normed space with Haar measure, directional and operator-norm
  bounds).
- The conjugation identity for derivatives of transforms with no convergence hypothesis (1.1(d)).
- The closed form ∫ |x|^k e^(−a|x|) dx = 2 k! a^(−k−1) (1.1(d)).
- The space 𝓔_a(J; V) with the topology of its seminorms, on which the filed seminorm and von Neumann
  statements are made.
- Tau Ceti declarations cited in routes (constraint C4 of the triage and 2.5): `TauCeti.integral_laplace_conj`,
  `TauCeti.hasLaplace_cexp_mul_smul_iff`, the three `Real.smoothTransition` lemmas,
  `HasCompactSupport.iteratedFDeriv_convolution_left`; Mathlib `deriv_conj_conj`, `iteratedDeriv_const_mul_field`,
  `iteratedDeriv_sub`, `integral_conj`, `MeasureTheory.integral_sub_right_eq_self`,
  `MeasureTheory.integral_neg_eq_self`, `WithSeminorms.toLocallyConvexSpace`,
  `WithSeminorms.firstCountableTopology`, `UniformSpace.metrizableSpace`,
  `hasDerivAt_of_tendstoLocallyUniformlyOn`, `LowerSemicontinuous.measurable`,
  `MeasureTheory.Measure.addHaar_sphere`, `tsupport_iteratedFDeriv_subset`, `Real.closedBall_eq_Icc`.
- Checks and examples in every section (listed in the adversarial table), and the Conventions witnesses
  (the transform of 1/cosh, the sign of translation, the symmetric weight).
- Comparisons in Scope and ownership: AnalyticNumberTheoryPartIII §7.3 (pointwise two-sided inversion),
  TimeFrequencyAnalysis §5.5 (unweighted amalgam norm), Tau Ceti's small-scale corkscrew lemmas.
- Downstream consumers: PositiveHermiteInterpolationPartII by section, and the eight family parts the filing
  names.

## Doubts about the filed text

- §1(e) calls normal summability "the instance in 𝓔_a" of AutomorphicSpectralTheory §0.12, which is stated
  for quasi-complete spaces, but the filing proves no completeness of 𝓔_a. The statement and the citation
  stay as filed; 1.1(f) supplies the completeness that makes "instance" literal.
- §1(a): "‖f‖_(a,k) … is `Seminorm.weightedSup` for the maps f ↦ f_j^(l)(x)" holds only where those maps are
  linear, that is on smooth families; stated on 𝓔_a(J; V) (reworded, not changed in content).
- No plain slip was found. The filed line ranges match the declarations (checked by the triage and
  re-read here for the declarations named at the Locator lines).

## Suspicious text

None. The filed text, the briefs and the source files contain no instruction addressed to the designer.
