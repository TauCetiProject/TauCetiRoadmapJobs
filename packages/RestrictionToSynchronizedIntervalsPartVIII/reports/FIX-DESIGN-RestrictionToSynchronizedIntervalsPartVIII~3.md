# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~3

Repair of the design after the review REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~2 (two findings, one small correction, no format notes). Edited: `packages/RestrictionToSynchronizedIntervalsPartVIII/design/README.md` and `design/plan.json`; `sources.toml` is unchanged (every source now cited was already cited). Each claim was checked against the OAI26lib files it names (cached extractions of openai/math at 25d68c0) and the supplier texts as they are now (board main for the board designs, the open roadmap heads through `roadmaps show`).

## F01 (P2) — applied

3.14(a): "ev(s, x) links op(x) to op(μ_s) for s live or a plus slot" → "for s live or a plus slot and widths x and μ_s, ev(s, x) links op(x) to op(μ_s)"; the live consequence cites RestrictionSpacesOfStationsPartII §1.1(c). New Check: the non-roomy plus slot (1, 2, loft). Plan statement, prerequisites and test follow.

Verified: OAI26lib ER/Arrow/Jam.lean, field `ev` (Jam.lean extraction lines 26–27) takes `hx : z.Width x` and `hy : z.Width s.mu` separately, and `live_ev` (lines 38–40) gets the second from liveness. The review's instance is right: RestrictionSpacesOfStations §1.6 gives μ_s = t·ℓ = loft·log 2; RestrictionSpacesOfStationsPartII §5.19(a) makes the slot plus; §1.1(b) and its Check say loft is not moderate at basic, so with d = basic μ_s is no width.

Same pattern, repaired: 2.5(e) (ρ(μ_s) at a plus slot), the recipe of 3.13 (the canvas at μ_s) and the route of 3.15(d) (ev at plus slots inside guards and tubes) now say that μ_s is a width because the roost's marquee gives it (RestrictionToSynchronizedIntervalsPartIV §1.1(a)), as the source does (Desk/Connection.lean `link_ev`, line 140: `z.lit.matinee hs`; Desk/Curtain.lean `velvetEv`, line 41, and Desk/Style.lean line 67: `z.upper.matinee hs`). The Needs lines of 2.5 and 3.15 gain RestrictionToSynchronizedIntervalsPartIV §1.1, 3.14's gains RestrictionSpacesOfStationsPartII §1.1 and RestrictionSpacesOfStations §1.6 (third Check); the Layer 2 and Layer 3 Dependencies and the supplier contracts of RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII and RestrictionToSynchronizedIntervalsPartIV follow. 2.6(a) uses ρ(μ_s) through 2.5(e) and needs no edit.

## F02 (P2) — applied

plan.json, 1.3 test "inverse needs f∘f′ = id": "Runs(P, P, 0, id) fails since run(0) = 0" → the same "on a target x ≠ 0 (the identity relay on the line over ℚ)", the sides at 1 being 0 and 1, then "On the zero object 0 = id and Runs(P, P, 0, id) holds".

The README Check of 1.3 already said "false for x ≠ 0" and is unchanged. No other plan test asserts the failure of a law on an unspecified object (all 19 non-example tests of the plan read).

## C01 — applied

Route of 1.1(a): "images of zones keep ⊥ and ⊔ (HyperfiniteLengthCategoriesPartIII §§2.5(e) and 2.6(b))" → "keep ⊥ (§2.6(e)) and ⊔ (the joins of §2.6(b) with the additive action of §2.5(a))". HyperfiniteLengthCategoriesPartIII §2.5 has clauses (a)–(d) only; f(⊥) = ⊥ is §2.6(e). The Needs line already cites §§2.5 and 2.6; no other citation of §2.5(e) in the README or plan.

## Checks run

- *Plan validator* (`design.validate_plan` of the worker): `[]`; summary "5 layers, 22 targets, 63 tests, 2 gaps (2 for suppliers)" (one test added under F01). The file round-trips through `json.dumps(…, indent=1, ensure_ascii=False)`.
- *Dependency check* (the brief's command): no UPWARD and no CYCLE line.

```
candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 978 edges, 0 problem(s)
```

- *Section check* (the brief's command): 117 UNRESOLVED, no CYCLE, HELD, NO-NEEDS or UNSECTIONED line ("sections: 117 finding(s) against 89980101a0af"). They are the review's 115 lines (same text; line numbers shift by the added Check) and two more, `README.md:285: RestrictionToSynchronizedIntervalsPartIV §1.1` (2.5) and `README.md:562: RestrictionToSynchronizedIntervalsPartIV §1.1` (3.15), the citations F01's pattern repair added. Every line names a supplier whose text is a board design or a design submission (HyperfiniteLengthCategories I, II, III, V, VI; VerticalFluxReduction I, II, III; RestrictionToSynchronizedIntervals I, II, III, IV, VII; SimultaneousArithmeticRealization; GlobalAndLocalRegistersPartV), outside the check's main and open-content search; the review resolved the 115 by hand and found them right, and RestrictionToSynchronizedIntervalsPartIV §1.1 (accepted board design, board main) states what both new citations use. Full output at the end of this report.

- *Report checks of the fix lane* (`replies.coverage_problems`, `additions.gap_left_unanswered` with design=True, `intake.stuck_findings`, and `board.file_problems` on `design/README.md`, `design/plan.json` and this report): all `[]`.
- *Lean*: this design has no `Suggested.lean` (the Conventions plan a file that states no theorem); nothing was elaborated and no `#check` was run.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.14(a), evaluation clause | not roomy (d = basic), slot band (1, 2), thickness loft, x = 1; live slot band (1, 2), thickness 1 | first: plus (loft ≤ loft, 1 ≤ bar², 2 ≤ slotCap), μ_s = loft·log 2 ≈ 0.6931·loft ≥ loft/2, not moderate at basic, so Width(μ_s) false while Width(1) true; second: μ_s = log 2 ≈ 0.6931 ≥ 0, below slotCap < floorWide, a width | old clause names op(μ_s) outside the family; new clause asks nothing of the first slot and applies to the second | width hypotheses added; Check added (F01) |
| 3.14(a), live consequence | live s, any width x | RestrictionSpacesOfStationsPartII §1.1(c): μ_s a width for live s, so both hypotheses of the field hold | consequence follows from the field, as `live_ev` | reason written |
| 3.14 Checks, identity and zero jams | op = id, op = 0 under the section page | id∘ev(s, x) = ev(s, x)∘id and 0∘ev = ev∘0 = 0 for every s, x; graph heights 0 and 0 | still jams: the field became weaker | none |
| 3.14(e), session jam | the field to prove now has the extra hypothesis Width(μ_s) | the route's obligation for each (s, x) is implied by the old one | route unchanged | none |
| 2.5(e), plus slots of M | roost, plus s with s.t ≤ loft; loft = 3 and loft = 1/2 | μ_s = s.t·ℓ_s < s.t ≤ loft since ℓ_s < 1; loft + 1 < loft² + 2 ≤ ports: 4 < 11 and 1.5 < 2.25; ports a width for a marquee, so 0 ≤ μ_s < ports is a width | ρ(μ_s) is defined at every plus slot of a roost | reason and citation added |
| 3.13, dress of ev | plus slot s, width x | dress = canvas at x, canvas at μ_s (width by the marquee upper), coating from card(s, x, 1) | source `velvetEv` builds the same three parts | reason added |
| 3.15(d), links at plus slots | the branch choice at (s, τ, j), plus s; the columns at live slots | plus: `j.ev (.inr hs) stage (upper.matinee hs)`; live: `j.live_ev` | each ev link has both widths | reason and citation added |
| 1.3 plan test, inverse control | identity relay on the line over ℚ; zero object | line: run(0)(1) = 0, id(1) = 1, Runs(P, P, 0, id) false, f∘f′ = 0 ≠ id; zero object: run(0) = 0 = id, Runs true, f∘f′ = 0 = id | control fails only for x ≠ 0, as the README Check says | qualification added (F02) |
| 1.1(a) route, images keep ⊥ and ⊔ | projection ℚ² → ℚ, U = ℚe₁, V = ℚe₂ | f(U ⊔ V) = ℚ = ℚ ⊔ 0 = f(U) ⊔ f(V); f(⊥) = 0; additivity f(y + z) = f(y − (−z)) = f y + f z from §2.5(a) | locators now name the clauses that hold it | locator corrected (C01) |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §§2.5, 5.13 and 5.15 | yes: 2.5 Inputs; 5.13 The mill; 5.15 Yields, zooms, chutes and deliveries (open roadmap head) | yes: the use is unchanged by this repair, and the review read these units | citation unchanged |
| 1.1 | RestrictionSpacesOfStations §§3.13 and 5.17 | yes: 3.13 Lucid and whole objects; zone images; 5.17 Reduction data and gauges (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§2.5, 2.6, 4.15 and 4.17 | yes: 2.5 Pins; 2.6 Zones and their lattice; 4.15 Hyperfinite products and meets; 4.17 Weights and the dimension of a hyperfinite product (accepted board design) | yes: §2.5(a) additivity of the action, §2.6(b) joins as add(U × V), §2.6(e) f(⊥) = ⊥ | route locators corrected (C01) |
| 1.1 | HyperfiniteLengthCategories §§4.9 and 4.11 | yes: 4.9 Spaces, laws, plots, legal elements; 4.11 Closure rules of legality (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |
| 2.5 | InterpolationAtRetainedPlacesPartII §§1.1 and 1.8 | yes: 1.1 Views, stage data and soundstages; 1.8 Playhouses (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 2.5 | InterpolationAtRetainedPlacesPartIII §§1.2, 2.6, 2.10 and 3.11 | yes: 1.2 Racks, the gauge and the chassis of a playhouse; 2.6 The hall and the booth; 2.10 The concert, the recital and the home objects; 3.11 Showpieces and the target (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 2.5 | GlobalAndLocalRegisters §5.15 | yes: 5.15 Yields, zooms, chutes and deliveries (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 2.5 | RestrictionSpacesOfStationsPartII §§1.2, 1.4 and 5.19 | yes: 1.2 Matrices at a station; 1.4 Motors, chassis and sheets; 5.19 Plus slots and air (open roadmap head) | yes: §5.19(a) defines plus slots; the rest unchanged | citation unchanged |
| 2.5 | RestrictionSpacesOfStationsPartIII §§1.3 and 2.7 | yes: 1.3 Section maps under the section page; 2.7 Grids and grid actions (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §§4.15 and 5.18 | yes: 4.15 Paddles; stability under all grid matrices; 5.18 Reach, exact length, cues and the dial theorem (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |
| 2.5 | RestrictionToSynchronizedIntervalsPartIV §1.1 | yes: 1.1 Plus slots and the port width; jingles and voices (accepted board design) | yes: §1.1(a) "for plain plates with a marquee and a plus slot s, μ_s is a width" | new citation (F01 pattern) |
| 2.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes: 4.15 Hyperfinite products and meets (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |
| 3.13 | VerticalFluxReductionPartII §2.7 | yes: 2.7 Operations on paints; coatings and canvases; approval of a family of subobjects (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |
| 3.13 | VerticalFluxReduction §2.3 | yes: 2.3 Spellings: maps written as descending arrows (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |
| 3.13 | InterpolationAtRetainedPlacesPartIII §3.11 | yes: 3.11 Showpieces and the target (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.13 | RestrictionToSynchronizedIntervalsPartIV §1.1 | yes: 1.1 Plus slots and the port width; jingles and voices (accepted board design) | yes: §1.1(a) live slots are plus slots and, with a marquee, μ_s is a width for a plus slot | sentence extended (F01 pattern) |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.3 | yes: 1.3 Section maps under the section page (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.14 | InterpolationAtRetainedPlacesPartIII §§1.2, 2.4, 2.10, 3.11 and 4.19 | yes: 1.2; 2.4 Intertwiners, repetition and restriction; 2.10; 3.11; 4.19 Sharp masks (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.14 | ObstructionToMixingPartII §1.1 | yes: 1.1 Actions of a stock on an object (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.14 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.8 and 5.19 | yes: 1.1 Widths and live slots; 1.2; 3.8 The section page; 5.19 Plus slots and air (open roadmap head) | yes: §1.1(b) 1 ≺_v(basic) loft, §1.1(c) μ_s a width for live s; §5.19(a) plus slots | §1.1 new (F01) |
| 3.14 | RestrictionSpacesOfStationsPartIII §§1.3 and 2.7 | yes: 1.3; 2.7 Grids and grid actions (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.17 | yes: 4.17 Weights and the dimension of a hyperfinite product (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |
| 3.14 | RestrictionSpacesOfStations §§5.19 and 1.6 | yes: 5.19 Heights of a gauge: grading on pairs and flat zones; 1.6 Stamps, slots and cells (open roadmap head) | yes: §1.6 μ = t·ℓ with ℓ = log(b/a) (third Check); §5.19 unchanged (first Check) | §1.6 new (F01 Check) |
| 3.15 | RestrictionToSynchronizedIntervalsPartIV §1.1 | yes: 1.1 Plus slots and the port width; jingles and voices (accepted board design) | yes: §1.1(a) μ_s a width for a plus slot of plates with a marquee | new citation (F01 pattern) |
| 3.15 | VerticalFluxReductionPartII §§1.1, 1.2 and 2.4 | yes: 1.1; 1.2 Valid requests and setups; 2.4 The calculus of charge and clean maps (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartII §1.8 | yes: 1.8 Playhouses (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartIII §§2.4, 2.6 and 3.11 | yes (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.15 | RestrictionSpacesOfStations §1.7 | yes: 1.7 Roofs and the parameters of a station (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.15 | RestrictionSpacesOfStationsPartIII §1.3 | yes (open roadmap head) | yes: the use is unchanged by this repair | citation unchanged |
| 3.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes: 5.14 The collection's sequences of scales; internal permutations (accepted board design) | yes: the use is unchanged by this repair | citation unchanged |

## For the maintainer

- No name changed and no section was added, moved or renumbered; the gaps entries (`approximate-improvement-paths`, `link-calculus`) are unchanged. The jam of 3.14 is consumed only inside this roadmap (3.15, and the later layers through it), and every use already had the widths.
- The filed text §14(a) has the same omission; it is recorded below as a correction.
- Ownership against open pull requests: the repair adds no construction; the new citations are of sections already cited elsewhere in the README (RestrictionToSynchronizedIntervalsPartIV §1.1, RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStations §1.6).

## Beyond the filed text

The new Check of 3.14 (the non-roomy plus slot whose μ_s is no width) and its plan test; the explanations, in 2.5(e), 3.13 and the route of 3.15(d), of why μ_s is a width at plus slots of a roost.

## Filed text

| filed section | where | disposition |
| --- | --- | --- |
| 1 (cables) | 1.1 | reworded; statement unchanged, only route locators corrected (C01) |
| 3 (relays) | 1.3 | reworded; README unchanged, only the plan's negative-control test qualified (F02) |
| 5 (links between the high solo and the middle chorus) | 2.5 | reworded; statement as filed ("Runs(link x, link μ_s, ev_H(s, x), ev_M(s, x)) for plus slots s of M"), with the reason that μ_s is a width in a roost added |
| 13 (paint recipes) | 3.13 | corrected: F08 (earlier round), as before; this round adds only the canvas at μ_s and its reason |
| 14 (jams and restricted actions) | 3.14 | corrected: F01. Filed: "ev(s, x) links op(x) to op(μ_s) for s live or plus"; now "for s live or a plus slot and widths x and μ_s, ev(s, x) links op(x) to op(μ_s)", the hypotheses of the source's field; the live consequence is as filed |
| 15 (the setup) | 3.15 | same; only the route of (d) gains the reason for the widths at plus slots |

## Section check output

| section-check output |
| --- |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategories §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategories §4.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:127: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:152: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:188: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:214: HyperfiniteLengthCategoriesPartIII §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervals §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:254: RestrictionToSynchronizedIntervalsPartIV §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: RestrictionToSynchronizedIntervalsPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:285: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIII §5.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIII §5.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:305: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:330: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:360: VerticalFluxReductionPartII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:397: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategories §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: RestrictionToSynchronizedIntervalsPartVII §4.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:427: VerticalFluxReductionPartII §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:456: VerticalFluxReductionPartII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartIV §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: RestrictionToSynchronizedIntervalsPartVII §4.22: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:490: VerticalFluxReductionPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:508: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:508: VerticalFluxReduction §2.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:508: VerticalFluxReductionPartII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:536: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:562: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:562: RestrictionToSynchronizedIntervalsPartIV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:562: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:562: VerticalFluxReductionPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:562: VerticalFluxReductionPartII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: HyperfiniteLengthCategoriesPartVI §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:601: VerticalFluxReductionPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: HyperfiniteLengthCategoriesPartV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: RestrictionToSynchronizedIntervals §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: RestrictionToSynchronizedIntervals §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:625: RestrictionToSynchronizedIntervalsPartIV §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervals §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervals §5.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervals §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervals §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervals §6.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:658: RestrictionToSynchronizedIntervalsPartVII §4.24: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:688: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:688: RestrictionToSynchronizedIntervalsPartVII §5.25: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervals §6.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §3.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §4.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:707: VerticalFluxReductionPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: GlobalAndLocalRegistersPartV §6.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: HyperfiniteLengthCategoriesPartV §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: SimultaneousArithmeticRealization §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: SimultaneousArithmeticRealization §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: VerticalFluxReduction §3.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:736: VerticalFluxReductionPartIII §4.18: no roadmap has that name |

The two header lines: `sections: 117 finding(s) against 89980101a0af (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
