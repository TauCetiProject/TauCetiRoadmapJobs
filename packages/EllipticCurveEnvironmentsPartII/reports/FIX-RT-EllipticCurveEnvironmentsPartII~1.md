# FIX-RT-EllipticCurveEnvironmentsPartII~1: report

Both red-team passes of round 1 accepted the roadmap with no finding (no F). Pass a has two small corrections (C01, C02), four format notes (N01–N04) and a remark on a shared id. Pass b has one small correction (C01) and five format notes (N01–N05). Overlapping items share a section below. I changed nothing for either section "For the human reviewers".

## RT-EllipticCurveEnvironmentsPartII~1a/C01 (small correction) — applied differently

Scope and ownership, end of the paragraph "This roadmap owns": added "LocalDifferentsThroughEmbeddings §4.10 states 0.17(a)–(d) and the root-of-unity clause of 0.17(e) for its worlds, which are the places of Part I 4.11(a); 0.17, earlier in the merge order, is their owner."

Two departures from the suggestion. No sentence was added to 0.17: the brief keeps "stated by roadmap X" in Scope and ownership. No Downstream consumers entry was added: at its head 233d19e, LocalDifferentsThroughEmbeddings cites EllipticCurveEnvironments §4.11 and its own 3.6, never this roadmap, so a consumer entry would be false. I read §4.10 there: (a) covers 0.17(a)–(c) and roots of unity, and (b) is the loss factor of 0.17(d). The φ, ε and μ clauses of 0.17(e) are not there, so the sentence says "0.17(a)–(d) and the root-of-unity clause" rather than "the same facts". Merge order: this roadmap is line 173 and that one line 638.

## RT-EllipticCurveEnvironmentsPartII~1a/C02 (small correction) — applied

Kept the theorem (the review's second option). Its docstring now adds: "It is the corollary of `discFunction_add_le_max`: the ball contains `0` as `ρ(0) = 0 ≤ r`, and it is closed under negation as `ρ(−P) = ρ(P)`, negation keeping `x(P)`." The module docstring and README 2.7a now also call it the corollary.

Evidence: in a scratch copy I proved the subgroup statement from `discFunction_add_le_max`. The proof has three fields, with `rintro (_ | ⟨x, y, h⟩) <;> rfl` for ρ(−P) = ρ(P), and it elaborated. Mathlib's `Point.neg` keeps x (Affine/Point.lean line 624). The statement rests on the sorried headline, not on a single library lemma, so the rule that deletes one-tactic consequences does not apply. The Summary's "Discs" headline is the subgroup form. Pass b agrees.

## RT-EllipticCurveEnvironmentsPartII~1a/N01, RT-EllipticCurveEnvironmentsPartII~1b/N04 (format note) — applied

Summary: "which this roadmap adds to HeightsRationalPointsAndObstructions" and "is added to CanonicalModelsAndGonality" → "which HeightsRationalPointsAndObstructions states" and "CanonicalModelsAndGonality states". Scope: "Written into their owners as new sections:" → "General forms stated by their owners:". Contracts: "§3.10, …, a section added … together with this roadmap (compared in 1.5)." → "§3.10 (compared in 1.5): …", and likewise for §0.36.

## RT-EllipticCurveEnvironmentsPartII~1a/N02 (format note) — applied

Filed-only siblings are now described as planned. Relation to the manuscripts: item 4 "compares" → "plans to compare", item 5 "states" → "plans to state", item 6 "compare Part III" → "compare the plan of Part III". Downstream consumers, all six entries: "uses"/"states" → "plans to use"/"to state". Same pattern in the Summary: "use" → "plan to use".

On the board these siblings exist only as filed targets: EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPointsPartIII–V and AmbientAbelianVarietiesPartIII. EllipticCurveTorsorPoints exists only as a design.

## RT-EllipticCurveEnvironmentsPartII~1a/N03, RT-EllipticCurveEnvironmentsPartII~1b/N03 (format note) — applied

`additions/cmg-base-point-free-pencil-trick.md`: `dim_eq_degree_of_genus_eq_one` → `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one` (route of (c), Needs line); `mem_riemannRochSpace_add_poles_iff` → `TauCeti.mem_riemannRochSpace_add_poles_iff`; first Check "in the range …" → "with exact constants (`hex`) and in the range …". Same pattern in `additions/hrpo-tate-limit-upper-parallelogram.md`: `tateLimit_comp` → Tau Ceti `TauCeti.tateLimit_comp`.

Evidence at the pin:
- `TauCeti/FieldTheory/FunctionField/Consequences/HighDegree.lean` line 93 is in `namespace TauCeti` → `namespace Divisor` and takes `hex`.
- `TauCeti/FieldTheory/FunctionField/RiemannRoch/Pencil.lean` line 118 is in `namespace TauCeti` and takes `hex`.
- `TauCeti/NumberTheory/Height/TateLimit.lean` line 117 is in `namespace TauCeti`.

CanonicalModelsAndGonality itself writes qualified names, for example `TauCeti.Divisor.degree_poles` in its Layer 1.

## RT-EllipticCurveEnvironmentsPartII~1a/N04, RT-EllipticCurveEnvironmentsPartII~1b/N05 (format note) — applied

2.7: dropped "; the route above is the route of 2.7a read on T²". 2.7a route: "The route of 2.7(b)–(c), on Mathlib's points." → "The argument of 2.7(b)–(c), not its statement, on Mathlib's points: there |a|, |b| ≤ 1 came from 0.17(a), here it is a hypothesis." 3.9, second Check: added "(a later section, which this Check alone uses)".

The sentence in 2.7 saying that (b) and (c) are the case K = ℂ of 2.7a stays.

## RT-EllipticCurveEnvironmentsPartII~1b/C01 (small correction) — applied

4.14, first Check: "would make (e) false whenever δ²|x|, δ² and |a|, |b| are close to their bounds" → "the route's bounds fail, and (e) itself can fail: δ = 1, x = 1 and a = b = 1 meet (c) and |a|, |b| ≤ s with s = 1, and give δ³|y| = √3 > 1 = s⁵".

## RT-EllipticCurveEnvironmentsPartII~1b/N01 (format note) — disputed

Clause 1.1(g) is a comparison that the route of 1.1(a) uses. It is not one of the Summary's four headline theorems, and `Suggested.lean` states headline theorems only. The note finds no defect and offers the addition only "if the author wants one"; pass a agrees. Adding it would widen the acceptance test. 1.1(g) stays a README target.

## RT-EllipticCurveEnvironmentsPartII~1b/N02 (format note) — not actionable in this package: the second of the two to merge renumbers

This also covers pass a's unnumbered "Remark on a shared id". The EllipticCurveTorsorPoints design only expects its id ("expected §0.36", design README line 680); its package assigns the next free id. This package's unit carries 0.36, the next free id on main, where Layer 0 ends at 0.35. This roadmap is earlier in the merge order (line 173 against 640).

## Adversarial pass (changed statements)

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 4.14 Check, slack 1 at an archimedean place | s = 1: δ = 1, x = 1, a = b = 1 | (c): Z = δ²·max(1, \|x\|) = 1 ∈ [1/s, s]; \|a\|, \|b\| = 1 ≤ s; y² = 3, δ³\|y\| = √3 ≈ 1.732 > 1 = s⁵ | (e) fails at s = 1 | Check reworded |
| same, cancelling terms (pass b) | δ = 1, x = 1, a = −1, b = 1 | y² = 1, δ³\|y\| = 1 ≤ 1 | (e) holds: "whenever" was wrong | wording no longer says "whenever" |
| same, route bounds | s = 1, 2, 3 | 3s⁴ vs s¹⁰: 3 > 1, 48 ≤ 1024, 243 ≤ 59049; 3s vs s⁴: 3 > 1, 6 ≤ 16, 9 ≤ 81; s³ + 2s⁴ at s = 2: 40 ≤ 1024 | thresholds 3^(1/6) ≈ 1.20 and 3^(1/3) ≈ 1.44, as stated | none |
| `exists_addSubgroup_carrier_discFunction_le` as a corollary | r = 0; r ≥ 1; P = 0; P = (x, y) and −P = (x, negY x y) | ρ(0) = 0 ≤ 0; ball is the whole group, as ρ ≤ 1; ρ(−P) = max(1, v(x))^(−1/2) = ρ(P) | scratch proof elaborated (`rfl` on the two cases) | docstring sentence |
| CanonicalModelsAndGonality §3.10, Check 1 with `hex` | s = 1, t = z, D = (z)_∞, deg(E − D) ≥ 2g − 1 | B(P) = D(P) + min(0, ord_P z) = 0 at poles and off them; ℓ(D + E) = deg D + deg E + 1 − g = 2(deg E + 1 − g) − (deg E − deg D + 1 − g); Tau Ceti's hypothesis is 2g − 1 ≤ deg(E − (z)₀), with deg (z)₀ = deg (z)_∞ | true with exact constants | `hex` named |
| CanonicalModelsAndGonality §3.10, Check 1 without exact constants | F = ℂ(t) over k = ℝ (constants ℂ), every place of degree 2 over ℝ | ℓ(A) = 2(deg_ℂ A + 1) = deg A + 2 for deg A ≥ 0, so ℓ(A) = deg A + 1 − g fails for every g ∈ ℕ; the identity ℓ(D + E) = 2ℓ(E) − ℓ(E − D) still holds there, the constant 2 cancelling | Riemann–Roch in the form the Check uses, and Tau Ceti's lemma it recovers, both take `hex` | `hex` named so that the Check cites them exactly |
| Scope sentence on LocalDifferentsThroughEmbeddings §4.10 | its clauses (a), (b) against 0.17(a)–(e) | (a): rationals, \|p\| = 1/p, p ∤ n ⟺ \|n\| = 1, \|n\|⁻¹ ≤ \|n\|_w ≤ \|n\|, nonarchimedean ⟺ finite, roots of unity; (b): loss_w, sums; no φ, ε, μ | 0.17(a)–(d) and the root-of-unity clause only | sentence narrowed |
| 2.7a route clause "\|a\|, \|b\| ≤ 1 from 0.17(a)" | integer a at a place over p | \|a\|_w = \|a\|_p ≤ 1 (0.17(a)) | true; 2.7a takes it as a hypothesis | none |

## Supplier citations of the changed text

No `*Needs:*` line changed. The changed sentences cite:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (on 0.17) | LocalDifferentsThroughEmbeddings §4.10 | yes, at the open head 233d19e | yes | comparison of ownership only; not a need |
| Summary, Scope, contracts (on 1.5) | CanonicalModelsAndGonality §3.10 | the unit of this package (next free id after 3.9 on main) | yes | the pencil trick and its genus-one corollary |
| Summary, Scope, contracts (on 2.8) | HeightsRationalPointsAndObstructions §0.36 | the unit of this package (next free id after 0.35 on main) | yes | the approximate upper parallelogram inequality |
| unit §0.36 | HeightsRationalPointsAndObstructions §0.18 | yes (main) | yes | `TauCeti.tateLimit_comp` gives f̂∘φ = d·f̂ |

## Checks

**Elaboration.** `lake env lean packages/EllipticCurveEnvironmentsPartII/Suggested.lean`, run from the content checkout, exited 0. Its only output was two `sorry` warnings, at lines 64 and 77.

**`#check @name`.** I checked all three declarations in one scratch copy. The elaborated types are unchanged: `{K} [Field K] [DecidableEq K] (v : AbsoluteValue K ℝ)`, `IsNonarchimedean ⇑v`, `(W) [W.IsShortNF]`, `v W.a₄ ≤ 1`, `v W.a₆ ≤ 1`, and `0 ≤ r` on the ball theorem. Each still matches README 2.7a. Only docstrings changed.

**Dependency check** (last run):

```text
depcheck: 176 roadmaps, 1052 edges, 0 problem(s)
```

**Section check** (last run):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 3fe6229f85dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citation resolver.** It finds two citations nowhere: CanonicalModelsAndGonality §3.10 and HeightsRationalPointsAndObstructions §0.36. Both are the supplier units of this package, as before. LocalDifferentsThroughEmbeddings §4.10 resolves.

**Gate failures.** The brief listed none.

## For the maintainer

- No Lean name, section id, Needs line or Dependencies paragraph changed.
- `design/plan.json`, `additions.json`, `metadata.toml`, `sources.toml` and the unit's `.lean` are untouched.
- The two unit `.md` files changed only in names and in one Check.
- LocalDifferentsThroughEmbeddings §4.10 (its open pull request) restates 0.17(a)–(d) and the root-of-unity clause of 0.17(e). The matching change, its §4.10 citing EllipticCurveEnvironmentsPartII §0.17, belongs in that pull request.
- The EllipticCurveTorsorPoints design expects its own HeightsRationalPointsAndObstructions §0.36. Its package should take the next free id after this unit.

## Beyond the filed text

Two additions: the Scope sentence naming LocalDifferentsThroughEmbeddings §4.10 as a second statement of 0.17's facts, and the computed counterexample in the 4.14 Check (δ = 1, x = a = b = 1). The other changes reword text already there.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Preamble ("Why it matters", the end goals) | Summary | reworded: "plan to use" for Part III and EllipticCurveTorsorPoints; the end goals are unchanged |
| §7 | 2.7 | same: only the closing remark on the route of 2.7a was cut, and it is not filed text |
| §9 | 3.9 | same: one Check gained a pointer note; the statement is unchanged |
| §14 | 4.14 | same: the first Check was reworded; the statement is unchanged |
| §16 | Relation to the manuscripts | reworded: "Part III §1(a)", "§1(g)" and "§§2–4" are cited as filed, in the tense of a plan |
| Filed additions to CanonicalModelsAndGonality §3.7 and HeightsRationalPointsAndObstructions §0.18 | units §3.10 and §0.36 | same: library names qualified and one Check made exact; the statements are unchanged |
