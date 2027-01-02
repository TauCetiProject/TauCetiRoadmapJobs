# Repair report: FIX-PKG-EllipticCurveTorsorPointsPartIV~3

There was one review, REV-PKG-EllipticCurveTorsorPointsPartIV~2. It has two findings (F01, F02), one small correction (C01) and no format notes. Its section "For the human reviewers" covers two things: the scope of the added headline 5.21(c), and the external ownership of the general span/discriminant theorem between EllipticCurveTorsorPointsPartIII and SmallSectionsOnAmbientAbelianVarietiesPartIII. It lists no finding, so nothing was changed because of it.

## F01 (P2) — not actionable in this package: placing EllipticCurveTorsorPointsPartIII in the merge order follows the acceptance of its design (board PR #47505, open, `needs-review`); EllipticCurveEnvironmentsPartIII has been accepted and placed before this roadmap since the review

**Verification.** The finding asks for supplier intake, a merge-order placement, followed by revalidation of the same citations. It says explicitly that the owners and statements should be kept rather than copied here.

**EllipticCurveEnvironmentsPartIII: resolved by the board.**
- Its design PR #47484 merged on 2026-12-27 at 09:13 UTC.
- Board commit 89b2263a6 ("Merge order: insert EllipticCurveEnvironmentsPartIII after its last supplier", 09:14 UTC) placed it in the merge order. In the board's origin/main `merge-order/ORDER.txt` it is line 639, before this roadmap at line 642. The job branch's `ORDER.txt`, which the review and this brief's list were built from, is older and lacks it.
- I re-checked every cited section against the accepted design (`packages/EllipticCurveEnvironmentsPartIII/design/README.md` on board origin/main):
  - §1.1(a): |t(P)|_w = ρ_w(P) when ρ_w(P) < 1, used in 1.7.
  - §1.1(d): both scaling clauses, used in 1.1, 4.14 and 4.15.
  - §1.1(e): ρ_w = 1 on nonzero points of G_n with |n|_w = 1, used in 1.2, 1.6 and 4.15.
  - §1.2(d): packing, used in 3.11.
- All four are present, state what is used, and have the numbering this README's family table gives (§§1–4 → 1.1–1.4, …, §§15–17 → 4.15–4.17).

**EllipticCurveTorsorPointsPartIII: still pending.**
- Its design is in board PR #47505, which is open (head 681e4c1, label `needs-review`).
- It is absent from the merge order both on board origin/main and on the job branch.
- The sections cited here (2.1–2.10, 3.11) are present at that head; the review's table confirms what each states.

**Why no edit of this package settles the remainder.**
- The finding asks for the intake to place EllipticCurveTorsorPointsPartIII before this package. That is a merge-order placement, which the board decides when it accepts that design. The repair rules name it as outside this package.
- The review's own alternative is ruled out by the review itself ("replacing their theories by local copies would introduce duplication"). Restating EllipticCurveTorsorPointsPartIII's eleven sections here would also re-plan a planned roadmap.
- The filed text names the same supplier on the needs of §§1, 3, 4, 6, 9–11 ("Part III §…"), and the accepted design was accepted with it.

The informative dependency run against origin/main's order (below) counts the edge to EllipticCurveEnvironmentsPartIII (1080 edges against 1079) and reports 0 problems.

## F02 (P2) — applied

Old: `ρ(nP) = ρ(P) when |n| = 1` (contract of EllipticCurveEnvironmentsPartIII §1.1(d) under `## Exact supplier contracts`). New: `ρ(nP) = ρ(P) when ρ(P) < 1 and |n| = 1`, as the accepted EllipticCurveEnvironmentsPartIII §1.1(d) states. I also added a negative-control Check to 1.1, "The unit law needs a small radius": the 2-torsion point of y² = x³ − x at 5, with ρ = 1 and ρ(2P) = 0.

**Verification.**
- The accepted design's §1.1(d) reads "if ρ_w(P) < 1 and |n|_w = 1, then ρ_w(nP) = ρ_w(P)".
- The counterexample holds:
  - E: y² = x³ − x has a = −1, b = 0 and 4a³ + 27b² = −4, so 5 is good.
  - The nonzero point P with x(P) = y(P) = 0 satisfies 0 = 0³ − 0 and has order 2.
  - ρ_e(P) = max(1, |0|)^(−1/2) = 1, and |2|_e = 1.
  - 2P = 0, so ρ_e(2P) = 0 ≠ 1.
  - This agrees with §1.1(e), which gives ρ_e = 1 on nonzero points of E[2].
- The Check names P by "nonzero, x(P) = y(P) = 0", because on T² the origin also carries the junk coordinates x(0) = y(0) = 0.

**Pattern.** Every use of §1.1(d) in the README already meets one of its two hypotheses:
- 1.1(b) route: ρ_e(V) = r_p < 1, unit case.
- 1.1 Check "k ≤ p is needed": p^(−4) < 1/p, first clause.
- 4.14(c): the A_i have depth r_q^(i′+5) < 1, unit case; and r_q⁴ < |2|_e, first clause.
- 4.15 route: probes with ρ_e = ϱ < 1, unit case.

The contract line was the only place where the hypothesis was dropped.

## Small corrections

- C01 applied. In the first Check of 0.25, `F(z, i, e) = e(z)` (a value in ℂ_p) became `F(z, i, e) = z_j for the element j of Λ, a rational number read in ℂ`. This matches (d), where F is ℂ-valued in K ⊔ padQ e and e is applied to it. The computation is unchanged:
  - 16 box values fall into 8 classes modulo 8;
  - the difference ±8 has |·|_2 = 1/8;
  - 8 ≤ exp(4 log 2 + 101 + log 2).
- The same construction in 3.11(b), a ↦ F(a)(Y)·ζ^d, is already ℂ-valued and needed no change.

## Checks

- `lake env lean packages/EllipticCurveTorsorPointsPartIV/Suggested.lean`, run from the content checkout: exit 0, no output.
  - `Suggested.lean` is unchanged: no declarations, only its import and module docstring.
  - With no declarations there is no `#check @name` comparison to make, and no binder changed.
- Dependency check (job branch order), exit 0, with no UPWARD, CYCLE or moved line:

```text
depcheck: 180 roadmaps, 1079 edges, 0 problem(s)
```

- Dependency check against board origin/main's `merge-order/ORDER.txt` (informative; scratch copy), exit 0:

```text
depcheck: 180 roadmaps, 1080 edges, 0 problem(s)
```

- Section check, exit 0:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against dfa6cec7f469 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `signs README.md --own EllipticCurveTorsorPointsPartIV`: 0 problem(s).
- No source was fetched, and no `needs-references.toml` was written. `sources.toml`, `metadata.toml`, `design/plan.json` and `additions.json` are unchanged (the plan's `gaps` list is empty).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| contract of EllipticCurveEnvironmentsPartIII §1.1(d), unit clause (corrected) | y² = x³ − x, p = 5, P nonzero with x = y = 0, n = 2 | \|2\|₅ = 1; ρ(P) = 1, not < 1, so the clause does not apply; ρ(2P) = 0 | old wording false (0 = 1); corrected wording excludes P | contract corrected |
| same clause, admissible case | y² = x³ − 2, p = 5, V = 2Q = (129/100, −383/1000), n = 2 | ρ(V) = 25^(−1/2) = 1/5 < 1; \|2\|₅ = 1; 4Q has 5-adic valuation of x equal to −2, so ρ(4Q) = 1/5 = ρ(V) | holds | none |
| first clause, ρ(P)⁴ < \|n\| | same curve, p = 2, V = 2Q, n = 2 | ρ(V) = 1/2, ρ⁴ = 1/16 < 1/2 = \|2\|₂; ρ(4Q) = 1/4 = \|2\|₂·ρ(V) | holds (EllipticCurveEnvironmentsPartIII witness) | none |
| 1.1 Check "unit law needs a small radius" (new) | as the first row; also P = 0 | P ≠ 0: ρ(P) = 1, ρ(2P) = 0; P = 0: both sides 0 | negative control separates the two readings | Check added |
| 1.1(b) route, the step it guards | p = 5, k = 5, V of depth 1/5, i − j ∈ {±1, …, ±4} | \|i − j\|₅ = 1, ρ(V) = 1/5 < 1, so ρ((i − j)V) = 1/5 = r_5 | hypothesis met | none |
| 0.25 Check (d), corrected F | K = ℚ, p = 2, k = 3, μ = 4, #ι = #Λ = 1, F(z, i, e) = z_j | F additive: F(z − z′) = z_j − z′_j; F ∈ ℚ ⊆ K ⊔ padQ e; \|e(z_j)\| ≤ 1 ⇒ \|e(F)\| ≤ 1; 3 < 4; 16 > 8; ±8 has \|·\|₂ = 1/8 ≤ 2^(−3); 8 ≤ 32·e^101 | all hypotheses of (d) met, conclusion computed | notation corrected |
| 0.25 Check (d), old F = e(z) (wrong variant) | same | e(z) ∈ ℂ_p, not ℂ; (d) asks F ∈ K ⊔ padQ e ⊆ ℂ and then applies e | ill-typed against (d) | replaced |

Context: `Suggested.lean` has no declaration, so no `variable` block applies. The changed text touches no statement of this roadmap, only a supplier contract and two Checks.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 (new Check) | EllipticCurveEnvironmentsPartIII §1.1(e) | accepted design, board origin/main (`packages/EllipticCurveEnvironmentsPartIII/design/README.md`) | yes: ρ_w(P) = 1 for nonzero P ∈ G_n when \|n\|_w = 1, here n = 2 | already on the needs of 1.1 through the layer's Dependencies |
| 1.1 (existing route, rechecked) | EllipticCurveEnvironmentsPartIII §1.1(d) | same | yes: unit clause with ρ_w(P) < 1; first clause ρ_w(P)⁴ < \|n\|_w | unchanged |
| contracts | EllipticCurveEnvironmentsPartIII §§1.1(a), (d), (e) and 1.2(d) | same | yes; (d) now quoted with its hypothesis ρ(P) < 1 | F02 |

## For the maintainer

- **Stale merge order.** The job branch's `merge-order/ORDER.txt` lags board origin/main. Origin/main has EllipticCurveEnvironmentsPartIII at line 639 (and LocalDifferentsThroughEmbeddingsPartII at 640), before this roadmap at 642.
- **EllipticCurveTorsorPointsPartIII is the only supplier this roadmap cites that is still outside the permitted supply.** Its design (board PR #47505) still cites two roadmaps that are themselves outside the merge order:
  - LocalDifferentsThroughEmbeddingsPartIII, filed only as board issue #45885;
  - SmallSectionsOnAmbientAbelianVarietiesPartIII, at triage, which closes the two-roadmap ownership circuit the human-review note describes.

  Its intake therefore needs those questions settled first. Once it is accepted and placed before line 642, the citations here need no change, and a later review can confirm them against its accepted text.
- **Ids other roadmaps cite.** None changed. The edits are one contract line, one new Check in 1.1 and one Check's notation in 0.25.

## Filed text

| filed section | in the roadmap | status |
| --- | --- | --- |
| §1 | 1.1 | same statement; one Check added (the filed Check "k = 1" is kept) |

No other filed section was touched. The supplier contract and the Check of 0.25 have no filed counterpart.

## Beyond the filed text

One Check in 1.1, the negative control for the unit clause of EllipticCurveEnvironmentsPartIII §1.1(d).

## Doubts about the filed text

None.
