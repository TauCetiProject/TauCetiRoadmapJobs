# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~4

This round repairs the design after the review REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~3, which raised one finding and one small correction and no format notes. Edited: `packages/RestrictionToSynchronizedIntervalsPartVIII/design/README.md` and `design/plan.json`. `sources.toml` is unchanged, because every source the new text cites was already cited. Supplier texts were read as they are now: the board designs on the board's main branch, and the open roadmap heads through `roadmaps show`. The review's adversarial table labels its row for this finding "R01"; the finding itself is F01.

## F01 (P2) — applied

2.5 Check: "For h = the swap … the run of id is not the swap" → at x = 1 (dim S.V(1) = 1) the sides at (u, 0) are 0 and u; at the width 0, S.V(0) = 0 and the swap is the run of id. The plan test likewise; 1.3's Check and test qualified X ≠ 0.

Verified. Section 2.5 quantifies over widths x of M, and 0 is a width (RestrictionSpacesOfStationsPartII §1.1(c), "0 is a width", at the open head). The showpiece gives the pages of every plates_b(v, r) (InterpolationAtRetainedPlacesPartIII §3.11(b)). These pages include the section page (RestrictionSpacesOfStationsPartII §3.16(a)), whose clause (2) reads dim V(x) = unit·res x for widths x (§3.8). The chassis has unit 1 at solo (InterpolationAtRetainedPlacesPartIII §1.2(c)). So dim S.V(0) = res 0 = 0. In a length category, dim takes values in R and dim U = 0 holds if and only if U = ⊥ (HyperfiniteLengthCategoriesPartIII §3.9(c), with dim X = dim ⊤). So ⊤ = ⊥ in Sub S.V(0): every element is 0, both listen maps are 0 and the swap of S.V(0) × S.V(0) equals the identity. The reviewer's instance holds. These two supplier sections are not on the Needs line of 2.5, so the Check says it uses them alone; the Needs line is unchanged.

1.3, first Check (the same request in the review). The variant patches (id + id) × id and 2·(id × id) differ by 0 × (−id_X), which is nonzero exactly when X ≠ 0. The adversarial pass showed that the old sentence also asked more of the run: "its run of 2·id would not be 2·id_x" needs that run to be nonzero. By 1.2(c), that run sends ⊤ to h_P.send(e_P(0 × X)), whose dimension agrees with dim X up to a tiny error at G (1.2(a); e_P is bijective). The run is therefore nonzero when val dim X is not tiny at G. It need not be nonzero for a nonzero X of tiny dimension, for instance an object of dimension res_(EjS_50)(1/Ej_20) sent down to EjS_17. The Check now says: not additive for X ≠ 0; the run differs from 2·id_x when val dim X is not tiny at G; on X = 0 the variant is additive. The plan test reads the same.

## C01 — applied

4.17(c): "the clauses of (a)" → "the rate and compiler clauses of (a)". The plan statement of 4.17 gains the same words in its list of the fields of the trial ask, which had left out the rate clause.

Verified against RestrictionToSynchronizedIntervals §5.16(a) on the board's main branch. An ask holds "val(rate(z)) ≺_v(h) 1" and a compiler pairing "whose cold compiler's A has 1 ≺_v(L) A". It has no field bounding log|L|ₕ. The bound on the lanes is used by the history in 4.18(e), which cites "(a) of 4.17".

## Pattern search

I searched all 63 plan tests and all 63 README Checks for a claimed failure, difference or "not" that disappears on a zero object, ⊥, or a cost of 0. Two places beyond those the review named had this pattern, and both are repaired:

- 3.9, Check "A nonzero lock changes the yield". With lock = id the yield is ⊥. The old text said "not the pegs", but the two agree at any κ with pegs(high, κ) = ⊥. The Check now says the yields differ wherever pegs(high, κ) ≠ ⊥. It names a key where they do: κ = cube 1 in a roost, whose peg is H.v(1) (Signed, clause 1). H.v(1) ≠ ⊥ because dim H.V(1) = 1 (3.11(a), marked as quoted for this Check only). The plan test "lock = 0 needed" says only that the kernel and the yield are ⊥, which is true unconditionally, and is unchanged.
- 3.10, Check "The bid is scaled by the chorus", and plan test "bid scaled by the chorus". The test said that a bid without the factor Ej_12 approximates "costCart_H, not costCart_M", which fails at a cart of cost 0. The variant bid is guess = bid/Ej_12. It differs from val costCart_M by (1 − 1/Ej_12)·val costCart_M, up to an element ≺_(Ej_12) 1. So the two agree up to such an element exactly when val costCart_M ≺_(Ej_12) 1. The Check and the test now say this, and add that the two bids agree at a cart of cost 0.

These Checks and tests were reread and are unaffected. 1.2's knot Check and 1.23's one-sided-inverse Check already carry the zero-object case. 1.3's inverse Check says "for x ≠ 0", and x ≠ 0 forces X ≠ 0: on X = 0, id_X = 0_X gives id_x = run(id) = run(0) = 0. 3.15's doubling Check says "on a nonzero space". 2.8's toll Check says "differ by the factor Ej_12", a relation that holds at cost 0 too. 3.12's leakage Check and 4.16's room Check are conditional statements.

## Checks run

- *Plan validator* (`design.validate_plan` of the worker): `[]`. Summary: "5 layers, 22 targets, 63 tests, 2 gaps (2 for suppliers)", the same counts as before. `plan.json` round-trips through `json.dumps(…, indent=1, ensure_ascii=False)` exactly.
- *Dependency check* (the brief's command): no UPWARD and no CYCLE line.

```
candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 171 roadmaps, 1026 edges, 0 problem(s)
```

  The edge count was 978 last round; it rose because main and the open heads have changed since. This repair changed no Needs line.
- *Section check* (the brief's command): 82 UNRESOLVED lines and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line ("sections: 82 finding(s) against c946745ed779"). The review's run had 117 UNRESOLVED lines. The 35 that are gone are the citations of RestrictionToSynchronizedIntervals, RestrictionToSynchronizedIntervalsPartIII and VerticalFluxReductionPartII, which the check now reads at the heads of their open pull requests. Every remaining line names a board design or a design submission outside the check's search: HyperfiniteLengthCategories and its Parts II, III, V and VI, VerticalFluxReduction and its Part III, RestrictionToSynchronizedIntervalsPartII, PartIV and PartVII, SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV. These are the review's lines for those roadmaps, at the same README line numbers, because the repair added no line. The review resolved each of them by hand. The new citations sit in Checks, so they are not read as needs and add no line. The full output is at the end of this report.
- *Report checks of the fix lane*: `replies.coverage_problems`, `additions.gap_left_unanswered` with design=True, `intake.stuck_findings`, and `board.file_problems` on `design/README.md`, `design/plan.json` and this report. All return `[]`.
- *Lean*: this design has no `Suggested.lean`, because the Conventions plan a file that states no theorem. Nothing was elaborated and no `#check` was run.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.5 Check, swap at x = 1 | two-element chorus, S.V(1) with dim res 1 = 1, element (u, 0), u ≠ 0 | listen_0(swap(u, 0)) = listen_0(0, u) = 0; id(listen_0(u, 0)) = u; run(id) = id ≠ swap since swap(u, 0) = (0, u) ≠ (u, 0) | the swap fails the hypothesis of (d) | qualified to x = 1 (F01) |
| 2.5 Check, swap at x = 0 | width 0: dim S.V(0) = res 0 = 0 | ⊤ = ⊥ in Sub S.V(0); listen_0 = listen_1 = 0; listen_i∘swap = 0 = id∘listen_i; run(id) = id = swap | the hypotheses of (d) hold and Runs(ρ(0), ρ(0), id, swap) holds | boundary case written (F01) |
| 1.3 Check, variant patch, X a line | trivial zoom, plain cable, X = k over ℚ, E = [2], element (0, 1) | (2id × id)(0, 1) = (0, 1); 2·(id × id)(0, 1) = (0, 2); difference (0, −1) = (0 × −id)(0, 1); dim e_P(0 × X) = 1, sent exactly on the trivial zoom, so the run of the difference has an image of dim 1 ≠ 0 | not additive; the variant's run of 2·id is not 2·id_x | qualified (F01) |
| 1.3 Check, X = 0 | zero object | both patches 0 × 0 = 0; run' (id + id) = 0 = run'(id) + run'(id) | variant additive | boundary case written (F01) |
| 1.3 Check, X ≠ 0 of tiny dimension | X with val dim X = 1/Ej_20 at G′ = EjS_50, G = EjS_17 | patches differ (0 × −id_X ≠ 0); the dimension of the run's image agrees with 1/Ej_20 up to an error tiny at EjS_17, which allows 0 | the run claim needs "val dim X not tiny at G" | hypothesis added to the run claim |
| 3.9 Check, lock = id | ker(U, id) = ⊥, yield out(⊥) = ⊥; κ = cube 1 in a roost | peg(high, cube 1) = H.v(1) (Signed, clause 1); dim H.V(1) = 1 ≠ 0 gives H.v(1) ≠ ⊥, and fst(⊥) = ⊥ gives pegs ≠ ⊥ | yield ⊥ differs from pegs at cube 1 | qualified to pegs ≠ ⊥ |
| 3.9 Check, pegs = ⊥ | any κ with pegs(high, κ) = ⊥ | lock = 0: yield = pegs = ⊥; lock = id: yield ⊥ | the yields agree | boundary case written |
| 3.10 Check, variant bid | toy values Ej_12 → 4, val costCart_H = 3: costCart_M ≈ 12, bid = 12, variant 3; then val costCart_H = 0 | 12 − 3 = 9 = (1 − 1/4)·12; at cost 0 both bids are 0 | the gap is (1 − 1/Ej_12)·costCart_M, zero at cost 0 | qualified |
| 3.10 Check, the "exactly when" | variant − costCart_M = (bid − costCart_M)/Ej_12 − (1 − 1/Ej_12)·costCart_M | the first term is ≺_(Ej_12) 1; 1 − 1/Ej_12 ∈ [1/2, 1], and ≺_(Ej_12) 1 is stable under doubling | variant =ₐ_(Ej_12) costCart_M if and only if val costCart_M ≺_(Ej_12) 1 | wording as computed |
| 4.17(c), fields of the trial ask | RestrictionToSynchronizedIntervals §5.16(a) field list | fields: g, Pages, Total, W/top/Bounded, unit > 0, rate ≺_v(h) 1, L < G, thin/low, compiler with 1 ≺_v(L) A, menu; 4.17(a) has lane, compiler and rate clauses | two of the three clauses are fields | wording corrected (C01) |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | RestrictionSpacesOfStationsPartII §3.8 | yes: 3.8 The section page (open roadmap head) | yes: clause (2), dim V(x) = unit·res x for widths x | new, in the Check only |
| 2.5 | RestrictionSpacesOfStationsPartII §1.1 | yes: 1.1 Widths and live slots (open roadmap head) | yes: (c) "0 is a width" | named in this report only; the README already cites it at 3.14 |
| 2.5 | InterpolationAtRetainedPlacesPartIII §1.2 | yes: 1.2 Racks, the gauge and the chassis of a playhouse (open roadmap head) | yes: (c) unit 1 at solo and res(Ej_12) at big | already on the Needs line of 2.5 |
| 2.5 | InterpolationAtRetainedPlacesPartIII §3.11 | yes: 3.11 Showpieces and the target (open roadmap head) | yes: (b) a showpiece gives Pages and PlusPage of every plates_b(v, r) | already on the Needs line of 2.5 |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes: 3.9 Objects, elements and subobjects (accepted board design) | yes: (c) dim U = 0 if and only if U = ⊥; dim X = dim ⊤ | new, in the Check only |
| 3.9 | InterpolationAtRetainedPlacesPartIII §3.11 | yes (open roadmap head) | yes: (c) peg = fst(pegs); (d) Signed, clause 1, v_solo(x) = peg(v, cube x) | already on the Needs line of 3.9 |
| 4.17 | RestrictionToSynchronizedIntervals §5.16 | yes: 5.16 Asks and outcomes (board design; open head read by the section check) | yes: (a) the rate field and the compiler field, and no lane field | citation unchanged |

## For the maintainer

- No name changed, and no section was added, moved or renumbered. No Needs line, Dependencies paragraph or supplier contract changed. The gaps entries (`approximate-improvement-paths`, `link-calculus`) are unchanged.
- Every change is in Checks or plan tests, apart from the wording of the list in 4.17(c), and no statement of a target changed. Other roadmaps cite no name that changed.
- Ownership against open pull requests: the repair adds no construction. The citations it adds are of sections that the README already cites elsewhere.

## Beyond the filed text

The boundary cases written into the Checks of 1.3, 2.5, 3.9 and 3.10, and the matching plan tests: the zero object, the width 0, pegs equal to ⊥, a cart of cost 0. Also the condition "val dim X not tiny at G" in the run claim of 1.3's Check. All of these are Checks, which the filed text does not carry.

## Filed text

| filed section | where | disposition |
| --- | --- | --- |
| 3 (relays) | 1.3 | reworded, as before; the statement is unchanged, and only a Check and its plan test were qualified (F01) |
| 5 (links between the high solo and the middle chorus) | 2.5 | reworded, as before; the statement is unchanged, and only a Check and its plan test were qualified (F01) |
| 9 (the regime and the pool) | 3.9 | reworded, as before; the statement is unchanged, and only a Check was qualified (pattern of F01) |
| 10 (bids and saturated carts) | 3.10 | reworded, as before; the statement is unchanged, and only a Check and its plan test were qualified (pattern of F01) |
| 17 (the ask) | 4.17 | corrected: C01. Filed (c) lists "(a)" among the fields of the ask; now "the rate and compiler clauses of (a)", because the ask of RestrictionToSynchronizedIntervals §5.16(a) has no field for the lane bound of (a) |

## Section check output

Each line of the check reads `UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:<line>: <citation>: no roadmap has that name`. The 82 lines, grouped by README line:

| README line | citations reported `UNRESOLVED … no roadmap has that name` |
| --- | --- |
| 127 | HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategoriesPartIII §2.5; HyperfiniteLengthCategoriesPartIII §2.6; HyperfiniteLengthCategoriesPartIII §4.15; HyperfiniteLengthCategoriesPartIII §4.17 |
| 152 | HyperfiniteLengthCategoriesPartIII §3.10; HyperfiniteLengthCategoriesPartIII §3.11; HyperfiniteLengthCategoriesPartIII §3.12; HyperfiniteLengthCategoriesPartIII §3.9; VerticalFluxReduction §2.3 |
| 188 | HyperfiniteLengthCategoriesPartIII §2.4; HyperfiniteLengthCategoriesPartIII §3.10; HyperfiniteLengthCategoriesPartIII §3.13; HyperfiniteLengthCategoriesPartIII §4.17; VerticalFluxReduction §2.3 |
| 214 | HyperfiniteLengthCategoriesPartIII §3.12; HyperfiniteLengthCategoriesPartIII §3.13; HyperfiniteLengthCategoriesPartIII §4.15; HyperfiniteLengthCategoriesPartIII §4.16 |
| 254 | HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §5.14; RestrictionToSynchronizedIntervalsPartIV §2.4; RestrictionToSynchronizedIntervalsPartIV §4.11; RestrictionToSynchronizedIntervalsPartIV §4.12; RestrictionToSynchronizedIntervalsPartIV §5.15; RestrictionToSynchronizedIntervalsPartIV §5.16 |
| 285 | HyperfiniteLengthCategoriesPartIII §4.15; RestrictionToSynchronizedIntervalsPartIV §1.1 |
| 305 | RestrictionToSynchronizedIntervalsPartIV §1.1; RestrictionToSynchronizedIntervalsPartIV §4.11; RestrictionToSynchronizedIntervalsPartIV §4.14 |
| 330 | HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.6 |
| 360 | HyperfiniteLengthCategoriesPartII §1.2; RestrictionToSynchronizedIntervalsPartIV §4.14 |
| 397 | HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §5.14 |
| 427 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategories §4.12; HyperfiniteLengthCategoriesPartII §5.14; RestrictionToSynchronizedIntervalsPartVII §4.21 |
| 456 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartIII §4.17 |
| 490 | HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartIII §3.9; RestrictionToSynchronizedIntervalsPartIV §4.11; RestrictionToSynchronizedIntervalsPartIV §4.13; RestrictionToSynchronizedIntervalsPartIV §4.14; RestrictionToSynchronizedIntervalsPartVII §4.22 |
| 508 | RestrictionToSynchronizedIntervalsPartIV §1.1; VerticalFluxReduction §2.3 |
| 536 | HyperfiniteLengthCategoriesPartIII §4.17 |
| 562 | HyperfiniteLengthCategoriesPartII §5.14; RestrictionToSynchronizedIntervalsPartIV §1.1 |
| 601 | HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartIII §2.7; HyperfiniteLengthCategoriesPartVI §4.14 |
| 625 | HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartV §1.1; RestrictionToSynchronizedIntervalsPartIV §5.16 |
| 658 | RestrictionToSynchronizedIntervalsPartII §3.11; RestrictionToSynchronizedIntervalsPartII §4.12; RestrictionToSynchronizedIntervalsPartII §4.14; RestrictionToSynchronizedIntervalsPartVII §4.24 |
| 688 | RestrictionToSynchronizedIntervalsPartII §4.12; RestrictionToSynchronizedIntervalsPartVII §5.25 |
| 707 | RestrictionToSynchronizedIntervalsPartII §3.10; RestrictionToSynchronizedIntervalsPartII §3.11; RestrictionToSynchronizedIntervalsPartII §3.8; RestrictionToSynchronizedIntervalsPartII §4.13; RestrictionToSynchronizedIntervalsPartII §4.14 |
| 736 | GlobalAndLocalRegistersPartV §6.16; HyperfiniteLengthCategoriesPartV §1.2; SimultaneousArithmeticRealization §3.15; SimultaneousArithmeticRealization §4.16; SimultaneousArithmeticRealization §4.17; VerticalFluxReduction §3.7; VerticalFluxReductionPartIII §4.18 |

The check's last line: `sections: 82 finding(s) against c946745ed779 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
