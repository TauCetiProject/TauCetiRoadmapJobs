# PKG-EllipticCurveEnvironmentsPartIII

The package writes out the accepted design of EllipticCurveEnvironmentsPartIII (REV-DESIGN~4, accepted, 0 findings, no notes left to apply) as `packages/EllipticCurveEnvironmentsPartIII/README.md`, with `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as for EllipticCurves and EllipticCurveEnvironments), `additions.json` (`{"additions": []}`) and an unchanged `sources.toml`. Every layer, section, clause, Check and worked example of the design is kept under its id; `design/plan.json` is unchanged (its `gaps` list is empty).

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| The local parameter and the separation of torsion over a nonarchimedean field: t = x/y has absolute value ρ(P) on ρ(P) < 1; the defect of additivity is at most r⁵ on the disc of radius r < 1; ρ(nP) = v(n)·ρ(P) when ρ(P)⁴ < v(n); nonzero torsion has v(p) ≤ ρ(P)⁴ for a prime p with v(p) < 1 | 1.1a (a), (b), (d) first claim, (f) second claim | `abs_localParam_eq_discRadius`, `abs_localParam_add_sub_le`, `discRadius_nsmul_eq`, `abs_prime_le_discRadius_pow_four`, with the definitions `discRadius` and `localParam` | stated |
| The same laws on a theta model at a place of ℂ over a prime | 1.1 | none | not statable: theta models (EllipticCurveEnvironments §3.10(c)) and the disc function of a theta model (EllipticCurveEnvironmentsPartII §2.7) are not carriers of Mathlib or Tau Ceti; the statement is the case K = ℂ of 1.1a, through the isomorphism of the torus with the complex points, and the docstring says so |
| Sampling: a theta section bounded by R times the weight at more than max(d, 0) well-separated points is bounded by R·(s_w³L)^max(d, 0) times the weight everywhere | 1.2(b) | none | not statable: metrized theta models (EllipticCurveEnvironments §4.11(c)), theta sections S(d, z) (EllipticCurveEnvironments §2.5), weights and slack (EllipticCurveEnvironmentsPartII §§4.14–4.15) |
| Coefficients at every place of ℂ: a bound A for a polynomial with distinct exponents on the circle of radius v(x) bounds every v(c_i x^(p_i)) by A | 1.4(a) | `norm_coeff_mul_pow_le_of_complexAut` (archimedean place, an automorphism g of ℂ), `norm_coeff_mul_pow_le_of_padicComplex` (place over p, a field isomorphism g : ℂ → ℂ_p) | stated |
| Environments for every elliptic curve over ℚ, given the existence statement | 4.17(c) | none | not statable: Hamel projections, environments, angles and the existence statement (EllipticCurveEnvironments §§1.3(a), 4.13(c), 4.14(a), 4.14(d)) are not carriers at the pins |

## What changed from the accepted design

No statement is changed, added or dropped, and no id moves. The edits:

- **Summary.** The second sentence now names the roadmaps through which the Tate–Shafarevich end goal is reached, EllipticCurveTorsorPoints and its Parts III–V (the downstream consumers of the design, and the Summary of the EllipticCurveTorsorPoints design, which serves TateShafarevichFiniteness through its Parts IV and V resting on Part III). The first headline and the paragraph "How it sits in Tau Ceti" are shortened, so that the overview is 526 words.
- **1.1a.** The curve is named as Tau Ceti `WeierstrassCurve.shortCurve` a b (the carrier of the Lean statements), ρ and t carry the Lean names `discRadius` and `localParam`, and one sentence names the four headline theorems that state clause (a), clause (b), the first claim of (d) and the second claim of (f). Its *Needs:* line gains Tau Ceti `WeierstrassCurve.shortCurve`.
- **1.4(a).** One sentence names the two headline theorems at the two kinds of place (EllipticCurveEnvironments §4.11(a)). New Check, *the field must contain the roots of unity*: over ℚ_p itself, f = X^p − X is at most 1/p on the unit circle of ℚ_p (Fermat) while its coefficients have absolute value 1, whereas over ℂ_p a unit whose residue lies outside 𝔽_p gives absolute value 1. It is the negative control that the place, not ℚ_p, is the right field.

**Citation form for the two board-only suppliers, kept from the design.** EllipticCurveEnvironmentsPartII (an accepted design, no package) and LocalDifferentsThroughEmbeddings (an accepted package) have no folder on content main and no open roadmap pull request (`roadmaps list`, index of 2026-12-27T09:48:02Z). As in the accepted design, each *Needs:* line of Layers 1 and 2 names them and refers to its layer's Dependencies paragraph, where every section of them is cited by id with its sign, section by section. This is the disposition of N04 in FIX-DESIGN~4, which REV-DESIGN~4 called settled: a signed id of either on a *Needs:* line gives `UNRESOLVED: … no roadmap has that name`, as FIX-DESIGN~4 probed. The ids move onto the *Needs:* lines when those two suppliers have roadmap pull requests (at the port, or in a repair once they do).

## What the README could not support

Nothing: every target, Check and worked example of the design stands in the README.

## Notions moved down from later roadmaps

None. Every supplier is earlier in the merge order (EllipticCurveEnvironmentsPartIII is at ORDER line 639, after LocalDifferentsThroughEmbeddings, its last supplier).

## Duplication sweep and removals

No removal. The objects were searched by object in main, the 551 open roadmap pull requests (`roadmaps grep`) and the pins:

- the elementary point bound 0 < #W(K) ≤ 2·#K + 1 for every Weierstrass curve (3.14(e)): no roadmap states it; Tau Ceti has the Hasse bound (`WeierstrassCurve.hasse_bound`) and point-count identities (`WeierstrassCurve.pointCount_eq_card_point_add_card_singular`, `pointCount_le_degree_oneSubFrobeniusIsogeny`), none of them this bound for a singular curve;
- the local parameter x/y, its defect and the exact scaling ρ(nP) = v(n)ρ(P) (1.1, 1.1a): no roadmap states them; Tau Ceti's `WeierstrassCurve.formalPointFiltration` describes the filtration by the valuation of x over a completion (compared in 1.1a, as in the design);
- the coefficient bound by averaging over roots of unity (1.4(a)): Tau Ceti `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq` bounds the coefficient of a *homogeneous term* by a bound on that term over a polycircle in ℂ, and `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm` attains a Gauss norm at roots of unity over a complete ultrametric field; neither is the statement at a place for the whole polynomial (kept, compared, as in the design); no roadmap states it;
- the nonvanishing of local factors on Re s ≥ 1 and Re s > 1/2 for every Weierstrass curve over ℚ (4.16): RankAndOrderOfVanishing §2.1 has Re s > 3/2 for elliptic curves inside its Euler product, and EllipticCurvePeriodsAndModularParametrizations §3.2 uses nonvanishing inside a route (both compared, as in the design);
- stable subfields of ℂ whose fixing subgroup has finite index (2.9(a)): LocalDifferentsThroughEmbeddings §1.2(c) gives the index [K : ℚ] for a number field K, and §1.2(e) Galois-ness of a stable number field; neither derives "number field" from finite index, which is 2.9(a); the degree and closure clauses cite those sections;
- the library forms (3.10, 3.11, 3.13, 3.14(a)–(d), (f)) are stated as the collection's forms of cited Mathlib and Tau Ceti declarations, as the filed text and the design have them (see the filed-text rows).

## Ownership against open pull requests

Checked with `roadmaps grep` over every open roadmap pull request and main (above), and with the overlap report: no other open pull request changes this roadmap; no id it cites is dropped; the closest roadmap, EllipticCurveEnvironments (#9292), is a supplier whose cited sections (§§1.1, 1.3, 2.5–2.7, 3.8–3.10, 4.11–4.14) were read at its head and state what is used. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap (the names live in `TauCetiRoadmap.EllipticCurveEnvironmentsPartIII`; EllipticCurveEnvironments' own `Suggested.lean` uses other names, `ComplexPlace`, `ThetaModel`, `shortWeierstrass`).

**Only an open revision defines:** DeligneWeightsAndPurity §0.20 (its clause (vii), the fixed field of the automorphisms of an algebraically closed field over a subfield), named in the route of 2.9(a), in Scope and ownership and in the supplier contracts. It is defined at the head of pull request #9167 (DeligneWeightsAndPurity revision with GlobalAndLocalRegisters, head 6b5bb27), where `### 0.20. The cardinality of ℂ_p, isomorphisms extending two embeddings, and fixed fields of automorphism groups` stands; main does not have it. The mathematical input of 2.9 is Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, on its *Needs:* line. The merge-order paragraph should name #9167.

## Supplier additions

None. The plan's `gaps` list is empty, and no statement was found missing from a supplier at this stage. `additions.json` is `{"additions": []}` and `additions/` is not created.

## Suggested.lean

- **Elaboration** (`lake env lean` on the package file, from the content checkout): exit 0, exactly 6 warnings, all `declaration uses 'sorry'` (lines 79, 86, 94, 102, 115, 124), and no other message.
- **Binder check.** A scratch copy with `#check @name` for all eight declarations was elaborated; every elaborated type carries the binders its README statement needs: the theorems on `discRadius` take `[Field K] [DecidableEq K]` (the second is Mathlib's requirement for the group law of points), the absolute value `v`, `IsNonarchimedean ⇑v`, `v a ≤ 1`, `v b ≤ 1`, and their own hypotheses; the definitions carry only `[Field K]`. No change was needed after the check (the first draft had no `DecidableEq`, which failed to elaborate the group law, and was fixed before the check).
- **Imports.** From `#min_imports`: `Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point`, `Mathlib.NumberTheory.Padics.Complex`, `TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass`; the draft's `Mathlib.Analysis.SpecialFunctions.Pow.Real` was dropped as unused (ρ is written with `Real.sqrt`). First line `module`, `@[expose] public section`, no `set_option`, no sorry'd data; the two definitions have real bodies.
- The README names every declaration of the file in backticks (8 of 8), and the gate's `readme-ids-missing` is 0.

## Adversarial pass

Absolute values are written v(·) in the cells. ρ is the disc function, t = x/y.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1a(a) `abs_localParam_eq_discRadius` | y² = x³ − 2, Q = (3, 5), multiples nQ at p = 2, 3, 5, 7, 383; trivial absolute value; point at infinity | at 2: ρ(2Q), ρ(4Q), ρ(8Q) = 1/2, 1/4, 1/8 and v(t) the same; at 5: ρ(2Q) = 1/5 = v(t(2Q)); at 383: ρ(4Q) = 1/383 = v(t(4Q)); at 3 every ρ = 1 while v(t) = 1/3 (hypothesis ρ < 1 fails, not read); trivial value: ρ < 1 only at 0, where v(t(0)) = 0 = ρ(0) | holds | none |
| 1.1a(a), coefficient hypothesis | ℚ_p, y² = x³ + p⁻⁶, x = 1/p (design Check) | v(y) = p³, v(t) = p⁻², ρ = p^(−1/2) | fails when v(b) > 1, so v(a), v(b) ≤ 1 is needed | none |
| 1.1a(b) `abs_localParam_add_sub_le` | pairs (2Q, 2Q), (2Q, 4Q), (4Q, 4Q), (2Q, 6Q) at p = 2; key identity on y² = x³ + 17, y² = x³ − 2, y² = x³ − 7x + 10 | defects 2⁻⁹, 2⁻⁹, 2⁻¹⁶, 2⁻¹⁰ against r⁵ = 2⁻⁵, 2⁻⁵, 2⁻¹⁰, 2⁻⁵; both sides of the key identity equal (−51 and −51; 28976689/487350 twice; 0 and 0; 12 and 12) | holds | none |
| 1.1a(b), the 0/0 case | ℚ₅, y² = x³ + 3x, P = (0, 0), Q = (1, 2) (design Check) | P + Q = (3, −6), y(P) = 0; defect 1; all ρ = 1 | quotient form not read there; (b) needs r < 1, excluded | none |
| 1.1a(d) `discRadius_nsmul_eq` | P = 2Q at p = 2, n = 1, 2, 3, 4; P = 4Q at 383 with n = 2; n = 0; P = 0; characteristic 2 | ρ(nP) = 1/2, 1/4, 1/2, 1/8 = v(n)ρ(P) each; at 383 ρ(8Q) = 1/383 = v(2)ρ(4Q); n = 0: v(0) = 0, hypothesis ρ⁴ < 0 false; P = 0: 0 = v(n)·0; char 2: v(2) = 0, hypothesis false | holds | none |
| 1.1a(f) `abs_prime_le_discRadius_pow_four` | y² = x³ + 1 over ℚ₂, P = (2, 3) of order 6; 𝔽₂((u)), y² = x³, P = (u⁻², u⁻³) | ℚ₂: ρ(P) = 1, ρ⁴ = 1 ≥ v(2) = 1/2; 𝔽₂((u)): 2P = 0, ρ = 1/2, ρ⁴ = 1/16 ≥ v(2) = 0, while the bound 1/p = 1/2 would fail | holds; the general form must use v(p), not 1/p | none |
| `discRadius`, `localParam` (definitions) | point at infinity; affine point with y = 0 | ρ(0) = 0, t(0) = 0; at (x₀, 0), v(x₀) ≤ 1 forces ρ = 1 and t = x₀/0 = 0 (junk, never read since every theorem needs ρ < 1 or reads ρ only) | the junk value is unread | none |
| 1.1 (theta model) | specialisation of 1.1a at a place over p, v(p) = 1/p | 1.1(f) reads 1/p ≤ ρ⁴; 1.1(g) over p: n·ρ < 1 gives ρ⁴ ≤ ρ < 1/n ≤ v(n), so 0 = ρ(nP) = v(n)ρ(P), P = 0 | holds | none |
| 1.2 sampling | K = I with P_i = X_i; d = 0; G₁ | δ(X_i − P_i) = 0, so #K < #I is needed; d = 0 gives B = R(s³L)⁰ = R; G₁ = {0}, d < 1 forces d ≤ 0 | holds | none |
| 1.3 Schwarz lemma and rim | f = σ, d = 1, z = 0 at a standard place; r = 1 and r > 1 | σ/W = δ = ρ on D, bound B = r attained: ρ ≤ r·ρ/r; at r > 1 the rim is the trivial filter, so r ≤ 1 is needed | holds | none |
| 1.4(a) `norm_coeff_mul_pow_le_of_complexAut`, `norm_coeff_mul_pow_le_of_padicComplex` | f = 1 + X, x = 1 over ℂ; cube roots at a place over 2; repeated exponent; x = 0; s empty; A < 0; ℚ_p in place of ℂ_p | max of 1 + z on the unit circle is 2 ≥ 1; over 2: sum over k < 3 of ζ^(−k)f(ζ^k) = 3 = 3·c₁ with v(3) = 1; p₀ = p₁ = 0, c = (1, −1) sums to 0 while v(c₀) = 1; x = 0: only c_i with p_i = 0 is read, the others give 0 ≤ A; s empty: vacuous; A < 0: hypothesis at z = x fails; ℚ₃, f = X³ − X: v(f(1)) = 0, v(f(2)) = v(6) = 1/3, v(f(4)) = v(60) = 1/3, all ≤ 1/3, coefficients of value 1 | holds; injectivity and the large field are needed (new Check) | new Check in 1.4 |
| 1.4(b) | d = 0; limit R to s⁴ | I₀ = {0}, m = 1, W = 1: c₀ bounded by s²A; s²A(s⁴)^d = s^(4d+2)A | holds | none |
| 2.5 allowances | 1/2 at level log 2; 1/p for p outside 𝔅 | archimedean 1/2 ≤ 2; over 2 (in 𝔅): 2 ≤ 2; over p ∉ 𝔅: v(1/p) = p > A = 1 | holds | none |
| 2.6 coins | ℓ = 11, k = 100; k = 99 | log d = 239.79 ≤ 10⁴; log N = 7676.73 ≤ 10⁶; 100k³ = k⁴ at 100, 97029900 > 96059601 at 99 | holds; k ≥ 100 needed | none |
| 2.7 heights | ν(P) = 1, ν(Q) = 2 collinear; n = −2; torsion | h(P + Q) + h(P − Q) = 9 + 1 = 10 = 2(1 + 4); h(−2P) = 4h(P); torsion has ν = 0 | holds | none |
| 2.8 coefficient field | d = 5, weights 0, 2, 3, 4, 5 | (d − i) + 2a(i) + 3b(i) = 5 for each; d + 1 = 6 samples | holds | none |
| 2.9 fixed fields | ℚ(i); ℚ(2^(1/3)); sign S₃ → C₂; √2 with n = 2 | index 2 and degree 2; index 3, not stable, not Galois; kernel index 2 divides 2; index 2 divides 1·2¹ | holds | none |
| 3.10 short curve | y² = x³ + 1 over 𝔽₅ and 𝔽₃ | Δ = −432; 𝔽₅: 6 points; 𝔽₃: 4 with all solutions, 3 nonsingular (the solution (2, 0) is singular) | holds; smoothness needed for (b) | none |
| 3.11 changes of variables | c = (2, 0, 0, 0), E: y² = x³ − 16x + 16 | c·E has a₄ = −1, a₆ = 1/4; (0, 1/2) maps to (0, 4), and 16 = 16 | direction c·E to E confirmed | none |
| 3.12 chords | 191 random curves over ℚ with general a₁, a₂, a₃; y² = x³ + 17 | second chord equation, symmetry, P + Q on the curve and (x(P) − x(Q))(x(P) − x(P + Q)) = ∂_x(P) − m∂_y(P) hold exactly in all 191; the example gives 6 = 12 − 6 | holds | none |
| 3.13 transport | ℚ to ℂ and conjugation on y² = x³ + 1 | (2, 3): 9 = 8 + 1; (−2^(1/3), i): −1 = −2 + 1, conjugate (−2^(1/3), −i) | holds | none |
| 3.14(e) | all 32, 243 and 3125 Weierstrass curves over 𝔽₂, 𝔽₃, 𝔽₅; y² = x³ over 𝔽₅ | maximal nonsingular counts 5, 7, 10 against bounds 5, 7, 11; attained by y² + y = x³ + x (5) and y² = x³ + 2x + 1 (7); cusp: 6 with all solutions, 5 nonsingular | holds | none |
| 3.14(a)–(d), (f) | y² = x³ + p, p ≥ 5; scaling u = p⁻¹ | v(Δ) = 2 < 12, minimal; scaling gives v(Δ) = 14, not minimal | holds | none |
| 4.15 local factor | y² = x³ + 1 at 5 and 7 | counts 6 and 12, a = 0 and −4; L₅(1) = 5/6, L₇(1) = 7/12 | holds | none |
| 4.16(a), (c) | grid search of 1 − az + pz² over v(z) ≤ 1/p, all a with abs(a) ≤ p, p = 2, 3, 5; p = 5, s = 1/2 + iπ/(2 log 5) | no zero found; den(5, s) = 1 + 5·5^(−2s) = 0 (numerically −1.2·10⁻¹⁶ i) | holds; 1/2 cannot be lowered | none |
| 4.17(b), (d) | W: y² = x³ + 1 at 3 and 5 | tr_W(5) = 0, lp(5) = 1 + 5X²; tr_W(3) = 4 − 3 = 1 while lp(3) = 1 (additive), so 3 is an exception; Δ(W) = −432 has primes 2, 3 | holds | none |
| 4.17(c) | r = 0; r ≥ 1 | r = 0 needs no untwisting; r ≥ 1 forces r = r_e and ρ = 1 (EllipticCurveEnvironments §4.14(b)) | holds | none |
| Summary headlines | the four, against 1.1/1.1a, 1.2(b), 1.4(a), 4.17(c) | hypotheses as in the sections; the general-field torsion bound uses v(p), not 1/p | agree | Summary shortened |

## Dependency check

```text
depcheck: 176 roadmaps, 1045 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against 60f25446edf7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Gate and worker checks

The full gate on a scratch copy of the three files:

```text
gate EllipticCurveEnvironmentsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

`git=1` is an artefact of the scratch copy, which is not a repository. The worker's `additions.package_problems` and `board.file_problems` return no problem for every deliverable.

**Citations.** `roadmaps resolve` on the package README lists two leads, the same as for the design: `LocalDifferentsThroughEmbeddings §4.10` and `EllipticCurveEnvironmentsPartII §2.7` ("no roadmap … on main or in an open pull request"). Both are board-only suppliers whose cited sections were read in their board texts: LocalDifferentsThroughEmbeddings §§1.1, 1.2 and 4.10 in its accepted package, EllipticCurveEnvironmentsPartII §§1.1, 1.3, 1.6, 2.7, 2.7a, 2.8, 3.11, 4.14 and 4.15 in its accepted design; each states what the sections citing it use. The resolver did not check library names on this host, so all 98 backticked Mathlib and Tau Ceti names were checked by hand against the pins (each has a declaration there).

## Sources

No source was fetched and `sources.toml` is unchanged: its three entries (OAI26BSD, OAI26TSF, OAI26lib) are the works the README cites. The classical facts the README uses are cited to Mathlib and Tau Ceti declarations and to the sections of other roadmaps (Galois theory, the Weierstrass group law, minimal models, the Hasse bound, Cauchy-type coefficient bounds), not to the collection. The machine-written collection is the only entry of `## References`; the statements I take to be new with it are the metric statements on theta models and their jobs: 1.1 in its theta-model form, 1.2, 1.3, 1.4(b), 2.5–2.8, the local factor of 4.15(c), 4.16(a)–(b) and 4.17(a)–(c) in the collection's form; 1.1a, 3.14(f), 4.16(c) and 4.17(d) are argued in the README itself.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| §1 The local parameter and the separation of torsion | 1.1, with 1.1a | corrected: F02 (REV-DESIGN-EllipticCurveEnvironmentsPartIII, repaired in FIX-DESIGN~2). Filed: "so t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(yvY)"; now: "Hence, when y, v and Y are all nonzero, t(P) + t(Q) − t(P + Q) = −(2amτ − 3bm²)/(yvY)", the nonvanishing proved inside (b). Statements (a)–(g) reworded only |
| §2 Sampling | 1.2 | same (s_w = 1 at a place over a prime read as "standard place") |
| §3 The rim and a Schwarz lemma | 1.3 | reworded; density cited to Mathlib and Tau Ceti, the filed argument kept as a Check |
| §4 Coefficients | 1.4 | same; the comparison with RestrictedPowerSeries §§1.2 and 2.4 kept; the filed comparison citation of LinearFormsInLogarithms §1.4 (a roadmap this lane may never cite as a supplier) is absent from the accepted design, which keeps its mathematics, Cauchy's inequality, through Mathlib's maximum modulus principle; not restored here |
| §5 Relief and allowances | 2.5 | same |
| §6 Coins and the full grid | 2.6 | same |
| §7 Heights of seed points | 2.7 | same |
| §8 The field of coefficients of a job | 2.8 | same |
| §9 Fields fixed by subgroups of finite index | 2.9 | same; the filed "GlobalAndLocalRegisters Part I §1, item (vii) added to DeligneWeightsAndPurity §0.5" follows the text to DeligneWeightsAndPurity §0.20, where that pull request placed it |
| §10 Mathlib's short curve | 3.10 | reworded; (a) cited: Mathlib `WeierstrassCurve.Δ_of_isShortNF` with Tau Ceti `WeierstrassCurve.shortCurve` |
| §11 Changes of variables | 3.11 | cited: Tau Ceti `WeierstrassCurve.Affine.variableChange_equation`, `WeierstrassCurve.Affine.variableChange_nonsingular`, `WeierstrassCurve.Affine.Point.equivVariableChange`, `WeierstrassCurve.Affine.Point.addEquivVariableChange` (stated for every Weierstrass curve, more general than the filed elliptic form) |
| §12 Points and chords | 3.12 | same; the chord predicate defined here, the rest the coordinate form of Mathlib's group law (cited) |
| §13 Transport | 3.13 | cited: Tau Ceti `WeierstrassCurve.Affine.Point.mapAlong` and its lemmas, `WeierstrassCurve.pointEquivVariableChange` with its naturality (no ellipticity needed there) |
| §14 Reduction and point counts | 3.14 (a)–(e) | (a)–(d) cited: Tau Ceti MinimalModel/Basic declarations, `WeierstrassCurve.variableChange_pointCount`, `WeierstrassCurve.Affine.Point.mapAlongAddEquiv`; (e) same |
| §15 Arithmetic predicates | 4.15 | reworded; the predicates cited to RankAndOrderOfVanishing §§2.1, 2.2, 5.1–5.3 and ZerosOfEllipticLFunctions §§1.3, 2.1, 2.2; the local factor defined here |
| §16 Local factors | 4.16 (a), (b) | same |
| §17 Short models and environments | 4.17 (a)–(c) | same, (c) with the existence statement as its hypothesis and its status "T1 given the existence statement"; (a) cited: Tau Ceti `WeierstrassCurve.exists_minimalPairModel` |
| §18 What the manuscripts state | Relation to the manuscripts | reworded, all eight differences and the closing exclusion |

The filed end goal (the zeros, rank and Tate–Shafarevich results, through the roadmaps named) is the end goal the Summary names.

## Beyond the filed text

- 1.1a, the local parameter over every field with a nonarchimedean absolute value (the filed §1 is its case K = ℂ); 3.14(f), reduction without inverting 2 and 3; 4.16(c), local factors on Re s > 1/2 and niceness at the Frobenius angle at every good prime; 4.17(d), the local polynomial at every prime not dividing Δ(W). All four are from the design.
- The Checks and witnesses of the design, and one new Check in 1.4 (the field must contain the roots of unity).
- The supplier contracts, the comparison paragraphs and the downstream consumers of the design.
- `Suggested.lean` with the two definitions `discRadius`, `localParam` and the six headline statements listed above.

## Doubts about the filed text

- The filed statuses say that each theorem of §§1–17 restates a declaration of the collection's files "proved … by a closed term". I did not build the collection's Lean; the accepting design review read the cited declarations at commit 25d68c0. The statuses are carried as filed.
- No filed statement is believed false. The one wording trap of the family is not in the filed text: the bound 1/p ≤ ρ⁴ of §1(f) holds at places of ℂ over p, where v(p) = 1/p; over a general nonarchimedean field (1.1a, beyond the filed text) the bound is v(p) ≤ ρ⁴, and the README and `Suggested.lean` say so.
