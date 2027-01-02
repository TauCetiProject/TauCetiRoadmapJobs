# Package report: PKG-EllipticCurveTorsorPoints

The accepted design (`packages/EllipticCurveTorsorPoints/design/README.md`, accepted by REV-DESIGN~2 with 0 findings) is written out as `packages/EllipticCurveTorsorPoints/README.md` (4 layers, 17 sections, 719 lines, 17 Checks blocks), `Suggested.lean` (160 lines, 3 headline theorems, 8 definitions, 2 proved examples), `metadata.toml` (`topic = "math.NT"`, `core = true`), one supplier addition (`additions/quadratic-cauchy-schwarz.md`, `additions.json`). `design/plan.json` is unchanged: its one `gaps` entry is realised as the addition, so nothing is removed from it. `sources.toml` is unchanged: no source was added or fetched.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Ш inside classes of twists: λ_j injective for every j; for j₀, λ_(j₀) maps Ш_loc(W/ℚ) onto the classes of twists of a metrized theta model E; finite twist classes for every E imply (LE) | 4.16(d)–(f) | not statable: the metrized theta model, its torus with the action of Aut(ℂ), the places of ℂ with their metrics and Class(E) are EllipticCurveEnvironments' objects (its 3.10, 4.11), absent from Mathlib and Tau Ceti at the pins; λ_j also needs H¹(ℚ, W(ℚ̄)) with locally constant cocycles and the restriction Aut(ℂ) → Gal(ℚ̄/ℚ) along j, constructions the pins lack |
| the same on Mathlib's points: Tau Ceti's `WeierstrassCurve.sha` W is in bijection with the classes of twists of W(ℂ) | 4.16(i) | stated: `nonempty_equiv_sha_twistClasses` |
| Bounded periods: for every E and m ≥ 1, finitely many twist classes x with m·x = 0 | 4.17(c) | not statable (E, as above) |
| the same on Mathlib's points | 4.17(e), first sentence | stated: `finite_twistClasses_nsmul_eq_zero` |
| Reduction to unbounded periods: the hypothesis for every E gives (LE) | 4.17(d) | not statable (E, as above) |
| the same on Mathlib's points, per curve, with Tau Ceti's Ш as conclusion | 4.17(e), second sentence | stated: `finite_sha_of_not_killedBy_period` |

The Lean file defines, with real bodies: `ComplexPoint` (Mathlib's points of W over ℂ), `autAct` (Mathlib `WeierstrassCurve.Affine.Point.map` along g), `IsAlgebraicPoint`, `Twist` (structure: cocycle and centres as data; cocycle law, algebraic values, vanishing on the fixer of a number field, both laws of centres and existence of a real point as conditions), `boundary`, `TwistClassGroup` (all maps modulo boundaries), `Twist.cls`, `Twist.KilledBy`. Two proved examples test the definitions: `autAct` along g ∘ h is `autAct` g after `autAct` h (the left-action convention of the cocycle law), and `Twist W` is inhabited (the trivial twist), so the hypotheses of the headlines are not vacuous.

Why the transport to Mathlib's points is stated: the three filed headlines are about metrized theta models, which are not at the pins. Through a frame (4.15(b)) every statement about the twists of E is a statement about the twists of W(ℂ) and conversely, the definitions being carried by an additive equivariant bijection. I wrote this transport as the added clauses 4.15(d), 4.16(i) and 4.17(e), with routes from 4.15(a)–(b), 4.16(d), (f), (g) and 4.17(c), (d), so that README and Lean agree; the filed statements stay as filed beside them. The per-curve forms of 4.16(i) and 4.17(e) follow from the per-E routes of 4.16 and 4.17 (each uses only the model carrying the frame of the given W).

`#check @name` for all 16 declarations (including the structure fields) was elaborated in one scratch file. Every elaborated type carries its binders explicitly (`(W : WeierstrassCurve ℚ) [W.IsElliptic]` on the theorems, `{W}` on `IsAlgebraicPoint`, `Twist.cls`, `Twist.KilledBy`), no section variable is used, and each type is the README statement: the cocycle law reads `coc (h.trans g) = coc g + autAct W g (coc h)` (h.trans g is g ∘ h), the first law `autAct W g (ctr p (g.trans e)) + coc g = ctr p e` (e ∘ g), the second law quantifies over g with `g (e.symm (algebraMap ℚ_[p] ℂ_[p] x)) = e.symm (…)` for all x ∈ ℚ_p, the real point over g with `g ↑r = ↑r` for all r ∈ ℝ. Nothing changed after the check.

## Elaboration

`lake env lean packages/EllipticCurveTorsorPoints/Suggested.lean`, run from the content checkout: exit 0, exactly 3 warnings `declaration uses 'sorry'` (lines 141, 147 and 156, the three theorems), no other message. The header was chosen with `#min_imports`: its suggestion contained `Std.Internal.Order.Automation` (another package), `Mathlib.Analysis.CStarAlgebra.Classes`, `Mathlib.RingTheory.WittVector.IsPoly` and `Mathlib.Tactic.ReduceModChar`; I replaced it by the modules the file uses (`Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point`, `Mathlib.Algebra.Algebra.Hom.Rat`, `Mathlib.Analysis.Complex.Basic`, `Mathlib.FieldTheory.IntermediateField.Adjoin.Basic`, `Mathlib.NumberTheory.Padics.Complex`, `TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.NumberField`, and `import Mathlib.Tactic.Abel` for a proof) and the file elaborates with it. The Tau Ceti module's object file exists at the pin. No `set_option`, no sorry'd data, no admitted example.

Worker scans (read-only, the tool's own Python): `scan_process_residue`, `scan_private_paths`, `scan_tex_residue`, `scan_latex`, `scan_layer_ids`, `scan_long_fences`, `scan_pr_numbers`, `scan_target_ids`, `scan_blob_links`, `scan_dropped_names` (13 names), `scan_lean_imports`, `scan_lean_length`, `scan_no_imports`, `scan_lean_statement_hygiene`, `lean_text_hits` and `readme_identifiers_missing`: all empty. `additions.package_problems`: `[]`; `apply_package` places `### 0.36` directly after HRPO §0.35's Checks and before its `### Examples`, with no problem.

Library names: the 55 backticked Mathlib and Tau Ceti names of the README and the unit were checked with `#check @name` at the pins (Mathlib names in a file with `import Mathlib`, Tau Ceti names with their modules; `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff`, whose module has no object file here, read in TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.lean, line 87). Corrections:

- `tendsto_pow_atTop` (design, 1.1 route, Needs and contracts) is `Filter.tendsto_pow_atTop` at the pin (Mathlib/Order/Filter/AtTopBot/Ring.lean): renamed in all three places.
- `QuotientAddGroup` (a namespace I first wrote in 4.15) became the declaration `QuotientAddGroup.mk`.
- `WeierstrassCurve.quadraticTwist` (Words table) is Tau Ceti's, TauCeti/AlgebraicGeometry/EllipticCurve/QuadraticTwist/Basic.lean: correct as written.

## Dependency check

```text
depcheck: 173 roadmaps, 1009 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line (the baseline on the unchanged design text gave `170 roadmaps, 994 edges, 0 problem(s)`; the index of open pull requests was refreshed between the runs).

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 371c64e2a642 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The design text gave 54 `UNRESOLVED … no roadmap has that name` lines, all for the four family suppliers that are board designs only (LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII). On the `*Needs:*` lines and in the Dependencies paragraphs these four are now written with their name before every id and no section sign (`LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2`); EllipticCurveEnvironments, which has an open roadmap pull request, stays signed and is read at its head. Prose citations keep their signs. No edge is lost: in a scratch clone of the content repository with the four supplier designs, EllipticCurveEnvironments at its head and the two PressureLawsAndTaggedPackets roadmaps added, `gen_goals.Closure(...).stated_edges` gave 142 edges for the design text and 146 for the package text, the 142 identical and the four new ones exactly the new needs (4.15 → 3.6, 4.14, LocalDifferentsThroughEmbeddings 1.1; 4.17 → 4.15), with 0 unresolved in both. The citation of the addition on the Needs line of 2.4 is in layer form (`HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz for nonnegative quadratic functions)`), read as an edge into that layer; `HeightsRationalPointsAndObstructions §0.36` is written in the statement of 2.4(c), in Scope and ownership and in the contracts.

`roadmaps resolve` (main d42a74f, 551 open heads) lists only expected leads: the four board-only family names in the Conventions' numbering note (line 24) and `HeightsRationalPointsAndObstructions §0.36` (line 151), the unit this package adds (none of the four open pull requests changing HRPO, #3027, #6810, #7685, #8224, has a 0.36).

## Supplier citations, checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2, 2.3, 3.6, 3.9, 4.15(d), 4.16 | LocalDifferentsThroughEmbeddings 1.1 | yes (board design, accepted) | yes | z ∈ K iff fixed by every g fixing K; fixing a generated field; conjugates of fixers |
| 2.2, 3.6–3.9, 3.13, 4.14, 4.16, 4.17 | LocalDifferentsThroughEmbeddings 1.2 | yes | yes | number fields in ℂ, restrictions, index [K : ℚ], hull, actions with fld, orb, Stab |
| 2.5, 3.6, 3.10, 3.13, 4.16 | LocalDifferentsThroughEmbeddings 2.3 | yes | yes | padQ, padAlg, one absolute value, isometry, density |
| 3.10, 3.13 | LocalDifferentsThroughEmbeddings 2.4 | yes | yes | localDiff, inertia e fixes padQ e |
| 4.15 | LocalDifferentsThroughEmbeddings 3.5, 4.12 | yes | yes | ht = absLogHeight₁ = psum of log⁺; asum |
| 3.11, 3.12 | LocalDifferentsThroughEmbeddings 3.8 | yes | yes | adelicCost (a); statements 7 and 8 of (b), as quoted |
| 2.3, 2.5, 3.10 | LocalDifferentsThroughEmbeddings 4.10, 4.11 | yes | yes | integers at worlds; w·g, place_K, Over |
| 3.10, 3.11, 3.12 | LocalDifferentsThroughEmbeddingsPartII 1.1, 1.2, 1.3 | yes (board design, accepted) | yes | law 2, law 9; consequence "Unram(K, p) iff every element of inertia e′ fixes K, every pad e′"; 1.2(e′); the class holds |
| 2.3, 2.4, 2.5, 3.10, 3.13, 4.15 | EllipticCurveEnvironmentsPartII 2.7, 2.8, 3.11, 3.13, 4.14 | yes (board design, accepted, ORDER line 173) | yes | disc function (a)–(d); quadratic functions (a); transport ratio (a)–(b); metric datum; slack and estimates (b)–(d) |
| 3.10, 3.11, 4.15 | EllipticCurveEnvironmentsPartIII 1.1, 2.9, 3.10, 3.11, 3.13, 4.17 | yes (board design at the head 25080d5 of its board pull request) | yes | 1.1(e) ρ_w = 1 on nonzero points of G_n when \|n\|_w = 1; 2.9(d) the index lemma; short curve; changes of variables; transport (a)–(c); 4.17(a) admissible model |
| 2.2, 2.3, 2.5, 4.15 | EllipticCurveEnvironments §§1.1, 2.5, 2.6, 3.9, 3.10, 4.11 | yes (open PR #9292 at its head) | yes | grids (b); lead, μ; lead has no zero and the period law (2.6(c)); curves of type (a, b) (c)–(d); theta models (a)–(d); places, good primes, metrized models (a)–(d) |
| 4.16 | PadicPeriodRings §1.1 | yes (main) | yes | the Galois action on ℂ_p |
| 2.4 | HeightsRationalPointsAndObstructions Layer 0 (§0.36) | added by this package | yes | the unit, below |

## Supplier addition

`HeightsRationalPointsAndObstructions §0.36` *Cauchy–Schwarz for nonnegative quadratic functions* (slug `quadratic-cauchy-schwarz`, the plan's one `gaps` entry), at the end of HRPO Layer 0 (its last unit is §0.35; `additions.accepted_ids` returns `['0.36']` only). It is in the supplier's form (an `###` heading, a paragraph ending with an inline `*Needs:*`, a `**Checks.**` list) and generality (any abelian group, any nonnegative real quadratic function), with its route from Tau Ceti `TauCeti.QuadraticMap.ofParallelogram`, Mathlib `Rat.denseRange_cast` and `discrim_le_zero`, one sentence on why Mathlib `LinearMap.BilinForm.apply_sq_le_of_symm` does not apply (review note N01), and one sentence applying it to HRPO's own §§0.19–0.21. No source line: it derives its statement from the cited declarations. No `.lean`: HRPO's `Suggested.lean` states headlines only, not one signature per section. Duplication: the inequality on quadratic functions is in neither pin (the Mathlib form is for bilinear forms over an ordered ring), and `roadmaps grep` for a nonnegative quadratic function with a Cauchy–Schwarz or √q(x + y) bound finds nothing on main or at any open head.

Two adders of one id: the accepted design of EllipticCurveEnvironmentsPartII (board) plans its own HRPO §0.36 (Tate's limit under an approximate upper parallelogram inequality). The second to merge renumbers its addition and its citations.

## Review notes applied (REV-DESIGN~2)

- C01, applied: the last sentence of 3.13(c) no longer names LocalDifferentsThroughEmbeddingsPartIII §8 (a roadmap that exists on no main, head or board); it reads "It is the collection's notion Often (OAI26lib SF/Twist/Approx.lean), owned by this roadmap."
- C02, applied: 2.4(c) cites "HeightsRationalPointsAndObstructions §0.36, the section of its Layer 0 that complements the symmetric bilinear form of its §0.21", with the statement; AmbientAbelianVarietiesPartIII is no longer named.
- C03, applied: 3.6(a) makes the real point a condition ("subject to the condition that some real point exists … A real point is not part of the data"), as the filed text and the collection have it; 3.6 Checks, the Words table, Scope and ownership, 4.14(c), (e) and the route of 4.16(d) follow ("P_∞ + P is a real point of it for every real point P_∞ of T", "P_∞ = −Q′ is a real point"). The Lean structure `Twist` has the real point as an existence field.
- C04, not applicable at this stage: the package may change `plan.json` only by removing a gap already stated elsewhere; the README Needs lines, which the review found right, are the ones carried (and are the edges checked above).
- N01, applied: in the unit and in the HRPO contract entry.

## Duplication sweep and removals

- 2.4(c) no longer restates the Cauchy–Schwarz inequality as its own statement: it cites HRPO §0.36 (the addition).
- The citation of LocalDifferentsThroughEmbeddingsPartIII §8 for Often (3.13(c)) is removed; Often stays stated in 3.13(c), owned here.
- The reference to AmbientAbelianVarietiesPartIII §10 in 2.4(c) is removed.
- Checked by object and kept: the twists of the torus and their classes (3.6, 4.14; AmbientAbelianVarietiesPartV and AbelianTorsorPointsPartV are consumers, per the accepted F01 repair); rigidity of a quadratic function bounded above (2.3(d): EllipticCurveEnvironmentsPartII 2.8 states the laws of quadratic functions and, inside routes, that a bounded one is 0, not the one-sided statement); the grid field and its degree (3.9; Tau Ceti's `WeierstrassCurve.divisionField` lives in a separable closure, a comparison); inertia (3.10; Tau Ceti's inertia theorems, a comparison); the Tate–Shafarevich group (Tau Ceti `WeierstrassCurve.sha`, cited); Hermite (Mathlib, cited). The twists of W(ℂ) in 4.15(d) are the transport of this roadmap's own twists; no roadmap on main or at an open head plans twists by cocycles on Aut(ℂ) with centres at isomorphisms ℂ ≅ ℂ_p (searched by "centre … pad", "second law", "real point" in the repair round, and again here for a twist with a centre at ℂ_p or a pad). The one hit, the open revision #9248 of TateShafarevichFiniteness, records the collection's twists of ambient abelian varieties and its elliptic route, (LE) included, in a section "Provenance" that plans nothing and lists them under "Not planned here"; it cites SelmerIwasawaCohomology §2.12a for the comparison of fixed and local coefficients, which is not 4.16(g) (4.16(g) identifies two local-coefficient models, Tau Ceti's completions and separable closures against ℝ̄ and ℚ̄_p).
- Ownership against open pull requests was checked with `roadmaps grep` and `roadmaps show` (the closest roadmaps of the overlap report: EllipticCurveEnvironments #9292, TateShafarevichFiniteness #9248 and main, PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII and Part IV, EllipticCurves); no second owner. No declaration of `Suggested.lean` has the qualified name of a declaration of another roadmap (EllipticCurveEnvironments' Lean names `ThetaModel`, `MetrizedThetaModel`, `ComplexPlace` are not used).

## What the README could not support, and notes for the maintainers

- EllipticCurveEnvironmentsPartIII is cited (3.10, 3.11, 4.15) but is in neither merge order (the job's or the board's origin/main) and is a design under review (board pull request at head 25080d5, REV-DESIGN~3 needs_changes). I kept the accepted design's citations, in bare form, after confirming each cited clause at that head. Its own suppliers include LocalDifferentsThroughEmbeddings (ORDER 638), so its intake must place it before this roadmap (640). If its review renumbers 1.1(e), 2.9(d), 3.10, 3.11, 3.13 or 4.17(a), these citations must follow.
- LocalDifferentsThroughEmbeddings, its Part II and EllipticCurveEnvironmentsPartII are accepted board designs in the merge order but neither on main nor in a roadmap pull request; their citations are bare on the Needs lines and in the Dependencies, and must be signed when each opens its roadmap pull request.
- Notions moved down from later roadmaps: none.
- The Downstream consumers entry for EllipticCurveTorsorPointsPartIV now lists the ids its design (board branch DESIGN-EllipticCurveTorsorPointsPartIV) cites: 1.1, 2.2–2.5, 3.6, 3.7, 3.8(c), 3.9(b), 3.10, 3.11(b), (d), 3.12(c)–(d), 3.13 (it no longer cites 4.16(d)).
- Sources: the References hold only the source collection (OAI26TSF, the manuscript, and OAI26lib, its formal library). New with that collection, in my reading: the presentation of torsors as cocycles on all of Aut(ℂ) with centres at isomorphisms ℂ ≅ ℂ_p and a real point (3.6) and their calculus (3.7, 3.8, 3.12, 4.14); the height as an adelic sum over worlds of Green functions (2.3, 2.4); the splitting-field route to bounded periods without Selmer groups (4.17(c)) and the two reductions (4.16(e), 4.17(d)); the parameters and the approximation property (1.1, 3.13). The classical facts the README uses (Néron–Tate heights, Galois cohomology and Ш, Hermite, Serre's bound, Néron–Ogg–Shafarevich) are cited to Mathlib, Tau Ceti or roadmaps (HRPO, EllipticCurves, ExplicitNumberFields, TateShafarevichFiniteness), not to the collection. No text was requested; `needs-references.toml` was not written.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| HRPO §0.36 (unit) and 2.4(c) | ℤ, q(n) = n²; ℤ², x² + y², x² + xy + y², (x − y)² on [−3, 3]²; ℤ × ℤ/2, q(n, t) = n²; trivial group; ℤ², x² − y² | n²: b = 2xy, equality; x² + xy + y² at (1,0),(0,1): b = 3 − 2 = 1 ≤ 4; (x − y)² at (1,1),(1,0): b = 1 − 0 − 1 = 0 ≤ 0; ℤ × ℤ/2 at (1,1),(1,0): b = 4 − 1 − 1 = 2, 4 ≤ 4; trivial group 0 ≤ 0; all 2401 pairs pass for the three nonnegative forms; x² − y² at (3,3),(3,2): b = 11 − 0 − 5 = 6, 36 > 0 | holds; q ≥ 0 needed (two negative controls; one is a Check) | none |
| 3.6(a) real point as a condition (C03) | trivial twist on y² = x³ + 1 | the automorphisms fixing ℝ are 1 and conjugation, so its real points are the real points of the curve through a frame: 0, (−1, 0), (2, 3), (0, ±1), … | as data, one cocycle with its centres would give infinitely many twists; as a condition, one | 3.6(a) and its Check reworded |
| 4.14(c), (e) real points of shift and scaling | shift by P; scaling by n | g·(P_∞ + P) + c(g) − ∂P(g) = g·P_∞ + c(g) + P = P_∞ + P; g·(nP_∞) + n·c(g) = n·P_∞ | real points exist as stated | wording |
| 4.15(d) definitions | trivial twist; g = 1 in the laws; (2, 3) and a point with x = π on y² = x³ + 1 | trivial twist: all laws 0 = 0 (proved in Lean); g = 1 in the second law gives c(1) = 0, as the cocycle law does; (2, 3) algebraic, x = π not | non-vacuous, consistent, `IsAlgebraicPoint` not trivial | two Checks added |
| 4.15(d) cocycle convention | h.trans g against g ∘ h | (h.trans g) z = g (h z); `autAct` along h.trans g equals `autAct` g ∘ `autAct` h (proved in Lean); right-action law refuted by the Conventions' witness (x(ghQ) = ζ₃²∛2, x(hgQ) = ζ₃∛2) | left action, matches 3.6(a) | proved example |
| 4.15(d) transport | algebraic points under φ; boundaries | Q fixed by every g fixing alg iff x(Q), y(Q) ∈ alg iff φ(Q) ∈ E(alg); φ∘∂Q = ∂φ(Q) | bijection on twists, isomorphism on classes | none |
| 4.16(i) | class 0; the quartic y² = −(x⁴ + 1) | 0 ↦ class of the trivial twist; the quartic's class is nonzero at ℝ, so outside Ш_loc and, by (f), the class of no twist | bijection consistent with (f) and its Check | Check added |
| 4.17(e) first sentence | m = 1; m = 0 | m = 1: {0}; m = 0 would ask finiteness of all twist classes, the open statement | 1 ≤ m needed | none |
| 4.17(e) second sentence | N ≤ 1; N = 3 | N ≤ 1: hypothesis false (trivial twist, period 1, killed by 1); N = 3: periods 1, 2 divide 3! = 6 | holds | Check added |
| 4.17(e) per curve against (d) | hypothesis of (d) | for W, 4.15(b) gives E and φ, and a twist of W(ℂ) of period m killed by m gives one of E | per-curve hypothesis follows from (d)'s | stated |
| Lean `Twist` against README 3.6(a) | the eight fields | `#check` types above | same conditions, real point existential | none |
| 1.1 Needs (name) | `#check` | `tendsto_pow_atTop` unknown at the pin; `Filter.tendsto_pow_atTop` is the statement used | name corrected | renamed |
| 3.9 Check (degree 6) | x³ + x + 1 | discriminant −4 − 27 = −31; values at ±1 are 3 and −1 | irreducible, S₃, degree 6 | none |
| 4.17 Check (ten fields) | fundamental discriminants with \|d\| ≤ 13 | −11, −8, −7, −4, −3, 5, 8, 12, 13 and ℚ | ten | none |
| 3.12(d) constant | 100·7² + 8 | 4908; P⁴ = 2^(400t) > 4908 | holds | none |

The statements carried unchanged from the accepted design were checked by the design review's pass (its table, values recorded there); the Checks recomputed above are the ones whose numbers I re-derived.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| §1 Parameters | 1.1 | corrected: F01 (filed: the base parameter and horiz, edges, tags "of AbelianTorsorPointsPartV §1(a)–(b)"; now defined here by the filed formulas, constants unchanged); Mathlib name `Filter.tendsto_pow_atTop` corrected |
| §2 Points over subfields | 2.2 | reworded |
| §3 Green function and chord | 2.3 | reworded |
| §4 Canonical height | 2.4 | reworded; (c) cited: HeightsRationalPointsAndObstructions §0.36, the filed "addition to HeightsRationalPointsAndObstructions §0.21 written in AmbientAbelianVarietiesPartIII §10", written by this package as a new section at the end of HRPO Layer 0 (AmbientAbelianVarietiesPartIII is a board package in no merge order, and its triage, packages/AmbientAbelianVarietiesPartIII/target.md, says that this roadmap's 2.4(c) owns the inequality) |
| §5 Clearing the slack, depth, density | 2.5 | reworded |
| §6 Twists | 3.6 | corrected: F01 (filed: "a twist (AmbientAbelianVarietiesPartV §2(a))", laws "of AmbientAbelianVarietiesPartV §2(a)–(b)"; now the filed cocycle presentation is the definition, with the laws proved here); the real point is a condition, "for which a real point exists", as filed (C03) |
| §7 Fields of definition and orbits | 3.7 | reworded |
| §8 Hardness | 3.8 | corrected: F01 (filed: (a)–(b) "are the last clause of AmbientAbelianVarietiesPartV §2(d)"; now stated as filed with a route here) |
| §9 Division fields | 3.9 | reworded |
| §10 Inertia at good primes | 3.10 | reworded |
| §11 Ramification of division fields | 3.11 | reworded |
| §12 Splitting field of a killed cocycle | 3.12 | reworded |
| §13 The approximation property | 3.13 | reworded; (c) Often stated in full here: the filed citation "LocalDifferentsThroughEmbeddingsPartIII §8" names a roadmap that exists on no main, open head or board package, so it is recorded as a citation the checks refuse and the notion is owned here (C01) |
| §14 Classes and periods | 4.14 | corrected: F01 (filed: "those of AmbientAbelianVarietiesPartV §2(a)", "§2(c)–(d) there"; now stated as filed with routes here); real points of shift and scaling as existence (C03) |
| §15 Frames | 4.15 | same |
| §16 Ш inside classes of twists | 4.16 | same |
| §17 Bounded periods | 4.17 | same |
| §18 The manuscript | "Relation to the manuscript" | moved: its eight differences kept, after Layer 4 |

The end goal of "Why it matters for the library" (finite Ш for abelian varieties over number fields, TateShafarevichFiniteness) opens the Summary. Statuses are carried as filed (T1; §13 definitions; the hypotheses of §16(e) and §17(d) as hypotheses).

## Beyond the filed text

- From the accepted design: 3.8(d), 3.10(e), 3.12(d), 4.15(c), 4.16(f)–(h); routes for 3.6(b), 3.8(a)–(b), 4.14(b), (c), (e); Checks, convention witnesses, library comparisons and the supplier contracts.
- Added in this package: 4.15(d) (twists of Mathlib's points W(ℂ), their classes, and their transport along a frame), 4.16(i) (Tau Ceti's Ш of W in bijection with the classes of twists of W(ℂ)), 4.17(e) (bounded periods and the reduction to unbounded periods on W(ℂ), per curve); four Checks for them; the `Suggested.lean` definitions and the three theorems stating them; the section "How to read the build".
- The supplier addition HeightsRationalPointsAndObstructions §0.36 (the filed §4(c), now written).

## Doubts about the filed text

- §13 cites LocalDifferentsThroughEmbeddingsPartIII §8 for Often; no roadmap of that name exists anywhere I can read (main, the 551 open heads, the board's packages). The notion is stated here.
- §4(c) has AmbientAbelianVarietiesPartIII §10 write the Cauchy–Schwarz addition; that roadmap's own triage takes the inequality from this roadmap, and it is written here instead, as the addition to HRPO.
- The filed citations of AmbientAbelianVarietiesPartV and AbelianTorsorPointsPartV as owners (§§1, 6, 8, 14) were circular (corrected under F01 in the design repair; carried as corrected).
