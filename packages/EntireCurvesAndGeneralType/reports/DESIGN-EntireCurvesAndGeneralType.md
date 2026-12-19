# DESIGN-EntireCurvesAndGeneralType

## What the design covers

`packages/EntireCurvesAndGeneralType/design/README.md` and `design/plan.json` design Part I (§§1–6) of the four-part family. The README has six layers, one per filed section (Layer k = §k), 30 sections and 53 plan targets. Every filed clause label from §1(a) to §6(i) is kept. The plan ids write the label §k(x)(y) as `k.x.y` (`1.a`, `3.b.i`, `4.d.iv`), because the validator accepts only `[\w.]` in target ids. Opening definitions are `k.n`, for example `2.1` and `5.2`.

- **Layer 1, the statement frame.**
  - Definitions: projective varieties with k(V) and S(V); no entire curve; chains, d_S and hyperbolicity modulo Δ, with d_S's API (scaling, symmetry, triangle inequality, monotonicity); P_m, regularity, R_m; general type; κ; divisorial rings §1(i).
  - Theorems: §1(d) (basis dξ for a separating transcendence basis); §1(g); §1(h) (smooth proper comparison).
  - Theorems A and B are stated in the overview and in Downstream consumers as the family's goal. They are proved in PartIV §21. Neither is a target here, and no Needs line cites PartIV.
- **Layer 2.** Models, charts, realising schemes, and §2(a)–(d).
- **Layer 3.** §3(b)(i)–(iii), §3(c)(ii), §3(c)(iii) and the new §3(d), pseudoconvex open sets. §3(a) and §3(c)(i) keep their labels and are listed under Scope as pinned declarations.
- **Layer 4.** Cones, the new inequalities of §4(a), §4(b)(i)–(vii), curvature fields and §4(c), Φ/ω/I and §4(d)(i)–(iv), §4(e), §4(f), §4(g). The library clauses of step 18 keep label (a) under Scope.
- **Layer 5.** Domination with the new §5(f) (homogeneous integral dependence), data and sections, and §5(a)–(e).
- **Layer 6.** Branched-cover data, §6(a), (b), presentations, §6(c), (d), §6(e)–(g), framed maps, §6(h), (i).
- **Acceptance test for the PKG stage (unchanged from the brief).** `Suggested.lean` should state §1(g), §1(h), §2(d), §4(c), §4(d)(iv), §5(c), §5(d), §5(e), §6(h) and §6(i), and neither Theorem A nor Theorem B. The plan's `name` fields propose short Lean names. None is the fully qualified name of another roadmap's declaration.

### Corrections to the triaged brief, verified at the pins

1. **`TauCeti.montel` already holds in several variables.**
   - Its statement is for `[ProperSpace V]` with an open Ω and a locally bounded sequence of maps holomorphic on Ω (TauCeti/Analysis/Complex/HolomorphicFunctions/Montel/Basic.lean:65). ℂ^n is proper.
   - So §3(c)(iii) is a T1 corollary of the pinned theorem: a compact exhaustion plus a diagonal argument handle the eventual hypotheses.
   - ComplexComparisonPartII C1.6 is not needed. Its README says `TauCeti.montel` is one-variable (README line 5011, and C1.6 itself). That text is stale against the pin. This is a finding for that roadmap, not acted on here.
   - The Check of §3(c)(iii) shows that the eventual form differs from the library hypothesis: h_k = 1/(z − 1/k) on D ∖ {0}.
2. **SingularHermitianMetricsAndL2Methods is not a supplier.** It is not on main: it exists only in the open pull requests #3027 and #6706 and is not in the merge order. Pseudoconvexity, the only notion the filed §3/§6(b) took from it, is defined here as §3(d) (smooth plurisubharmonic exhaustion), with its own API and Checks. "Plurisubharmonic" is used only for smooth functions with nonnegative Levi form.
3. **Generalisations the routes support.**
   - §1(d): the theorem is stated for a separating transcendence basis over any field (Mathlib route: `KaehlerDifferential.mvPolynomialBasis`, `Algebra.FormallyEtale.of_isLocalization`, `Algebra.FormallyEtale.of_isSeparable`, `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`).
   - §1(f): κ is defined over every field, by ratios g with ω = g·ω′.
   - §1(g): holds over every field for n ≥ 1. The only new input is that tensors of nonzero vectors over a field are nonzero.
   - §1(h): stated over every field for X integral, smooth of relative dimension n and proper, because the route uses neither characteristic 0 nor projectivity.
   - §6(c): stated for separating transcendence bases.
   - Characteristic 0 is the special case in each, and the char-0 consumers are covered.
4. **Filed T3 clauses now have routes.**
   - Complete (T1): §2(b), the chart ideals being finitely generated; §2(c), from (b) and the Segre-type model (x_i·g_l/g_1); §4(b)(ii), generalised cross products; §4(b)(v), (vi), implicit functions; §5(b), from (a) by the Jacobian rescaling of the minors; §6(c), primitive element; §6(e), from §5(f); §6(g), from (f), the Nullstellensatz and independence over ι(k); §6(h), from (c), (d), (e), §4(a), §4(b)(vii) and the data; §6(i), from (g).
   - Outlines (T2): §4(e), §4(g), §5(a), §5(e)(ii), §6(a)(iii), §6(b), §6(f). Each names its inputs. Where the detailed computation is the development's, the file is named.
5. **New labels, after the filed ones.**
   - §3(d): pseudoconvexity.
   - §4(b)(vii): T_y depends only on pts, which §6(h) needs, because the cone of §4(g) is any cone with the given points.
   - §5(f): f ≼ {g} if and only if a homogeneous integral equation holds, used by §5(a), §5(d), §6(e) and §6(g).
6. **Citations corrected.**
   - AffineMorseLefschetz §1.1 does not name `TauCeti.leviForm` at main. So the Levi-form laws are cited as Tau Ceti declarations and not through that section.
   - ComplexKahlerGeometry §3.1 does consume `DifferentiableOn.analyticOnNhd_of_finiteDimensional`, and it is cited only in Scope.
   - The disc formula §3(b)(ii) uses `TauCeti.cauchyPompeiu_jordanBoundaryCycle` (the unit circle, no holes), the form of GlobalHolomorphicFunctions §6.4 that is directly applicable to a disc.
7. **Two slips in my own first draft, caught by the adversarial pass and fixed.**
   - Adding −log|h|² does not keep an exhaustion. For Ω = ℂ, ρ = |z|² and h = e^(z²), ρ − log|h|² = −x² on the real axis. The API of §3(d) uses log(1 + |h|⁻²) instead.
   - "c = 0 forces every equation to be 0" is false when pts is empty (a nonzero constant equation). The bullet now says "all G_j = 0, or pts = ∅".

## Adversarial pass

Absolute values are written abs(·) in this table.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1(a) projective variety | M=1, I=0; M=1, I=(X_1); I=(X_1−X_0−X_0²) | k(t), dim 1, S=ℂ²∖0; k, dim 0, punctured line; component −X_0² ∉ I | definition determines the object; the non-homogeneous prime is excluded | API: k(V) generated by X_i/X_b for one b |
| 1(b) no entire curve | ℂ²∖0 with f=(1,z); punctured line with e^z·v | f(0)_1f(1)_2 = 1 ≠ 0 = f(0)_2f(1)_1; all values proportional | the "constant curve" variant fails on the punctured line | Check added |
| 1(c) chains, d_S | ℂ^N∖0, N ≥ 2; punctured line; the variant "length-0 chain" | line p+Rz(q−p), length log((R+1)/(R−1)) → 0; in ℂ²∖0 every length-0 chain ends at c·p | d = 0 is the infimum, as the development quantifies over all ε | symmetry, triangle and scaling API with routes |
| 1(d) R_m | K=k(t), m ≥ 1; n=0 | f(dt)^m regular at ∞ forces deg f + 2m ≤ 0, so R_m = 0; R_0 = k; n=0: R_m = K | true | none |
| 1(d) basis | k=𝔽_p(s), K=k(t, s^(1/p)), ξ=t | dt, d(s^(1/p)) independent, dim Ω = 2 | fails without separability; hypothesis kept | stated for separating bases |
| 1(e)/(g) general type ⟺ κ=n | n=0, K=k; elliptic; genus 2; m=0 witness | κ(k/k)=0 with m=0; R_m=k·η^m, κ=0; R_1 dim 2, degree-2 ratio, κ=1 | (g) needs n ≥ 1 only for "m ≥ 1"; both directions hold for the examples | Check for n=0 |
| 1(f) κ | k(t); variant with m ≥ 0 | κ = −∞; the variant gives 0 (R_0 ⊇ k) | definition separates from the variant | Check |
| 1(h) smooth proper comparison | ℙ¹; 𝔸¹; Spec L, L/k finite separable | H⁰(O(−2m)) = 0 = R_m; k[t](dt)^m ≠ 0 = R_m; H⁰(O)=L=R_0 | properness needed; m=0 holds | stated over any field |
| 1(i) divisorial | n=0,1; k(s,t), n=2 | n−1 = 0 reads O ≠ K; k[s,t]_(s) divisorial (z_1 = t); rank-2 ring with residue field k not | natural subtraction as in the development | none |
| 2.1 models | (1); (1,t); (1,u²,u³) | charts k; k[t], k[1/t]; cusp k[u²,u³] | realising scheme unique (transition maps fixed by η) | API bullet |
| 2(a) Proj | (1,t) | Proj k[T,tT] = ℙ¹, charts k[t], k[1/t], overlap where t ∉ q | true | none |
| 2(b) uniform generators | unit ideals; ℙ², point [1:0:0] | e=0, g=(1); e=1, g=(s,t) generating (s,t), A_1, A_2 | true; elementary route | T1 route |
| 2(c) blow-up realises a model | J = O_X; blow-up of ℙ² at a point; J = 0 | x′ = x; charts k[s,t/s], k[s/t,t]; J = 0 gives empty X′ | X′ ≠ ∅ needed and used | T1 route |
| 2(d) smooth models | k(t); cusp | (1,t) smooth; one blow-up gives chart k[u] | true; §7.5/§7.8 hypotheses met (integral, finite type, char 0) | none |
| 3(b)(i) Jensen | u=abs(z)², sign of G | 1 = 4∫_0^1 r log(1/r) dr = 1; −G gives −1 | true with Δ = 4·Lev | none |
| 3(b)(ii),(iii) | g = conj z; g = z | both sides π; m(abs(z)²) = 1 | true | none |
| 3(c)(ii) polydisc sub-mean | n=0; h=1; h=1−2abs(z)²/s² | equality; equality; mean of h² = 1/3 < 1 | holomorphy needed | Check |
| 3(c)(iii) normal families | 1/(z−1/k) on D∖0; z^k on D; h_k = k | limit 1/z; limit 0, not uniform; no convergent subsequence | eventual form strictly weaker hypothesis than TauCeti.montel's | T1 from TauCeti.montel |
| 3(d) pseudoconvex | ℂ^n; polydisc; {h ≠ 0} with h=e^(z²) | Lev(abs(z)²)=abs(v)²; Lev = Σ s²abs(v_i)²/(s²−abs(z_i)²)² ≥ 0; ρ − log abs(h)² = −x² unbounded below | the naive −log abs(h)² is wrong | API uses log(1 + abs(h)⁻²) |
| 4.1 cones | y_1y_2; y_1²; c=0; constant equation | T=ℂe_1, dim 1; gradient 0 on zeros; all G=0 or pts=∅; pts=∅ | squares excluded; degenerate empty cone allowed, vacuous | bullet corrected |
| 4(a) Gram inequality | k=1; y=2e_1, V=e_2; k=2 in ℂ³; k=0 | equality abs(y)⁴FS; 4 = 16·(1/4), exponent 2k gives 1; 4 ≤ 25/4; both abs(y)² | exponent 2(k+1) right | Check |
| 4(a) Lev(log abs²) = FS | scalar composition | abs(V)²/abs(y)² − abs(2⟪y,V⟫)²/(4abs(y)⁴) = FS | true (the complex-linear extension of D(abs²) is 2⟪y,·⟫) | none |
| 4(a) normalisation | FS(e_1;e_2) | 1 versus fubiniStudyHermitian = 1/π | factor π pinned | Check and Convention |
| 4(b) | ℂ^(n+1); conic at (1,0,0) | σ_i = e_i, e=0; T = {V_3 = 0}, dim 2 | true | (vii) added |
| 4.4/4(c) curvature field | ℂ^(n+1); conic along (1,t,t²); K = abs(y)⁻²I | K=0; Gram = 1+4abs(t)²+abs(t)⁴, Lev log at 0 = 4; K(y)y ≠ 0 | K=0 is not a curvature field of the conic; the scaling law alone does not fix K | Checks |
| 4(d)(ii) bound and invariance | conic, φ=0, δ=0 | ω((1,0,0); e_2) = 4 − 2·1 = 2 | consistent with K value | Check |
| 4(d)(iv) Jensen identity | ℂ², K=0, X=(1,z), B=(X,X′) | Gram=1; m(Φ)−Φ(0) = −2 log 2; I = −8∫_0^1 r log(1/r)/(1+r²)² dr = −8·(log 2)/4 | both sides −2 log 2 | Check |
| 4(e) uniform charts | ℂ^(n+1) | E = y + Σ v_aB_a | true; compactness of data needs L·B = I | none |
| 4(f) invariant extension | n=0, N=1 | φ constant | true; cut-off construction smooth off 0 | none |
| 4(g) cone of a smooth model | (1,t); (1,t,t²) | cone ℂ²; I_x = (X_0X_2 − X_1²), the conic | true | none |
| 5.1/5(f) domination | t vs {1,t}, {1}; g=(1) | t² − (1+t)t + t = 0; t ∉ O at ∞; integrality over k | true; nothing dominated by ∅ | r ≥ 1 kept |
| 5.2 data, sections | x=(1,t), ζ=1 | μ ∈ {±1, 0}; H(E,j) = k[t] of degree ≤ j−E | data exist; dim max(0, j−E+1) | Check |
| 5(a)/(b) | change of basis | μ′ = μ⁰/det(D⁰ξ′) | ratios of x_aμ_α independent of ξ | route of (b) |
| 5(c) j < m | k(t); plane cubic (classical reading) | H(3m,j)=0 for j<3m; cubic H(3m,m) ≠ 0 with κ=0 | j ≤ m fails; j < m needed | Check |
| 5(d) degree bounds | j=0; n=0; t²+1; √t | algebraic over k; Q=T−(X²+1) needs j ≥ 2; Q=T²−X needs j ≥ 1 | both directions agree with domination | none |
| 5(e)(i),(ii) | k(t) | H(E,j)=0 iff j<E; dim H(E,j+i) ≤ i, C=1; cubic C=9 | true for the examples | none |
| 6.1 cover data | n=0; P=t²−ξ | Δ = 4ξ = −4P + 2t·∂_tP | true | none |
| 6(a)(iii) radii | P=t²−ξ, a=2 | ρ_2 = 16abs(ξ_0)²/(2+abs(ξ_0)²)⁴ < abs(ξ_0) | branch radius bound consistent | Check |
| 6(b) pseudoconvex root | n=0 | Ω union of small discs | exhaustion −log(1−abs(s−r)²e^ψ) + ψ + abs(s)² + abs(ξ)², ψ ≥ 0 when ρ_a ≤ 1 | T2 route |
| 6(c) presentations | k(ξ)(√ξ) | (√ξ, T²−X, 4X) | true | none |
| 6(d) derivatives | s=t=√ξ | both sides 1/(2√ξ) | true | none |
| 6(e) | F=ξ_1, G=(1,ξ_1) | abs(ξ_1)² ≤ 1 + abs(ξ_1)² | true; constants uniform since c_l ∈ k[Y] | T1 route |
| 6(g) | r=0 with F=P; c=(1,−1), F=(1,1), G=ξ_1 | hypothesis 0 ≤ 0 both; conclusions false | r ≥ 1 and independence over ι(k) needed | Checks |
| 6.5/6(h) framed maps | k(ξ), model (1,ξ), cone ℂ² | Gram = (1+abs(ξ)²) − abs(ξ)² = 1; P_l = det((1,ξ),(0,1)) = 1 = ζ; B = 1 | comparison holds | Example |
| 6(i) | n=0 | every element is a section; q ≤ deg P | consistent | Check |

Context (item 2 of the pass):
- Every statement carries its standing hypotheses in the sentence.
- Characteristic 0 is attached to §2(d), §5(a)–(c), §5(e), and to §1(d) through separability.
- ι is attached to §1(a) (S(V)), §4(g) and Layer 6.
- §4 and §5 statements quantify over a fixed cone or model; no statement quantifies over unrelated data.

Vacuity (item 6):
- The headlines all mention this roadmap's objects.
- No hypothesis contains its conclusion: §6(g)'s hypothesis is a bound on complex points, and its conclusion is domination.

Duplication by object (item 9):
- The Levi-form laws, analyticity, Montel, the Gram and Fubini–Study laws and blow-ups are Tau Ceti's and are cited under Scope.
- Kähler differential base change, Proj, the valuative criterion, the integral-closure theorem and the Nullstellensatz are Mathlib's.
- No plan target restates a pinned declaration.
- The one-variable case of §1(d) is Tau Ceti's `kaehlerBasisOfSeparating`, recorded as a compatibility test.

## Ownership against open work

- **Open pull requests by vocabulary.** I searched with `roadmaps grep` for: Kodaira dimension, "of general type", Kobayashi, entire curve, Brody, pluricanonical, transcendence basis, Fubini, Gram determinant. No open or main roadmap owns:
  - a Kodaira dimension of a field extension: HilbertModularSurfaces and K3SurfacesAndSymplecticBoundedness use surface invariants, and StableReductionPartII uses surface statements;
  - general type at valuation rings;
  - the chain or Kobayashi pseudo-distance;
  - smooth cones with curvature fields;
  - domination at valuation rings.
- **MinimalModelProgramDictionary §3.4** (open, in the merge order) defines log general type through a finitely generated log canonical ring. It is a different object, recorded as a Remark of 1.5 and under Scope.
- **AlgebraicFoliations** (open): no hits.
- **Pseudoconvexity.** Its only candidate owner, SingularHermitianMetricsAndL2Methods, is in open pull requests and is not in the merge order. So pseudoconvexity is planned here (§3(d)), in a section of its own.
- **Overlaps.** `roadmaps overlaps` was run on every cited roadmap. The open pull requests that touch the suppliers are #2772, #5417, #5447, #7139, #2450, #4629, #6898 and #7182. At their heads every cited id keeps its number and subject:
  - ResolutionOfSingularitiesCharacteristicZero §7.5 and §7.8;
  - StableReduction §4.1;
  - ComplexHessianEquations §7.1;
  - EllipticSurfacesAndUniruledness §0.1, with `canonicalPower` unchanged at #7139;
  - SchemeAndStackFoundations §0.6 at #4629 and #2450.
  
  None is listed as dropped. No cited id is defined only by an open revision.
- This design is not a pull request, so there is no second copy to check.

## Notions moved down from later roadmaps

None. Pseudoconvexity (§3(d)) is planned here because its only candidate owner is in open pull requests, not because a later roadmap owns it.

## Proposed Part IIs

None for the suppliers. Two notes for other roadmaps:
- ComplexComparisonPartII C1.6 should record that the pinned `TauCeti.montel` already holds on proper spaces.
- A future roadmap on Kobayashi hyperbolicity would own the general pseudo-distance of which §1(c) is the lift to cones.

## Gaps

None (`gaps: []`). Every prerequisite is one of:
- a pinned declaration, checked at its file;
- a section of a roadmap on main: ResolutionOfSingularitiesCharacteristicZero §7.5, §7.8; StableReduction §4.1; ComplexHessianEquations §7.1; EllipticSurfacesAndUniruledness §0.1; SchemeAndStackFoundations §0.6;
- an earlier target.

## Sources

- **AAC26** is the only cited work, and its manifest entry is unchanged (certified, author-page, Apache-2.0).
- All 19 files cited by the brief are in the worker's cache at commit 91ea0fd. I read every statement used against the Lean text:
  - the step map in BirationalData.lean;
  - the step implications in ConeConditionPtsConditionCondition.lean and HyperbolicFiniteCondition.lean.
- Locator checks against the extractions:
  - Step k is the field at line 12 + k of the BirationalData extraction: step 64 is ModelSchemeCondition (AAC26 line 76), steps 65–68 follow in order, step 73 is AlgebraicIndependentDominates (AAC26 line 85), and step 82 is AbcRelativeFixedDegreeCondition (AAC26 line 94).
  - Theorems A and B are HasTrdegFunctionFieldCondition and ModelMvPolynomialCondition, with conclusion general type at all valuation rings (Dominates.lean, AAC26 lines 22–29; IdealCondition.lean, AAC26 lines 24–27).
  - The development's IsDivisorial uses n − 1 in ℕ (ProjVariety.lean, AAC26 line 107).
  - HyperbolicModulo quantifies over every ε > 0 (Chain.lean, AAC26 line 21).
- No source is unreadable, and no `needs-references.toml` was written.

## Checks run

- **Dependency check:**

  ```
  candidate: EntireCurvesAndGeneralType is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
  depcheck: 42 roadmaps, 138 edges, 0 problem(s)
  ```

  It shows no UPWARD and no CYCLE line.
- **Full gate on a scratch copy** (the README with a placeholder `Suggested.lean` and metadata):
  - `set_option=0 blob=0 latex=0 tex=0 prnum=0 … readme-ids-missing=0 … round-labels=0 long-fences=0 layer-ids=0 target-ids=0`;
  - the only failures are the expected `depcheck: NOT IN ORDER` and `git=1` (not a repository).
- **Plan validator.** `validate_plan` returns `[]`, and `design_summary` gives "design of EntireCurvesAndGeneralType: 6 layers, 30 targets, 87 tests, 0 gaps". It counts README sections; the plan has 53 targets.
- **Citation resolver.** `roadmaps resolve` lists only "EntireCurvesAndGeneralTypePartIV §21". That roadmap is a planned consumer, named in the overview, Downstream consumers and Scope, and in no Needs line.
- **Library names.** All 125 backticked names were checked against the pinned Mathlib, Tau Ceti and roadmap Lean files. The one name found only in a README (a SchemeAndStackFoundations proposal) is now prose.
- **Worker file checks.** `board.file_problems` and `gates.manifest_text_problems` return `[]` for the README, plan.json and sources.toml.

## Suspicious text

None found. The issue text, the brief and the development's files contain no instructions addressed to the agent.
