# FIX-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~2

Repair of the design after the review REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII (eight findings, one small correction). Edited: `packages/RestrictionToSynchronizedIntervalsPartVIII/design/README.md` and `design/plan.json`; `sources.toml` is unchanged (no new source is cited). Every finding was checked against the OAI26lib files it names (cached extractions of openai/math at 25d68c0) and against the supplier texts as they are now.

## F01 (P1) — not actionable in this package: sequencing; three of the six suppliers (RestrictionToSynchronizedIntervalsPartII, SimultaneousArithmeticRealization, GlobalAndLocalRegistersPartV) have designs only in open board pull requests, and placing this roadmap after them is the intake's merge-order decision; every cited id was checked against all six current designs and needs no edit

Since the review, three of the six suppliers have accepted designs on board main and are in the board's merge order; the other three have design submissions under review. I read every cited section of each and compared it with its use here:

| supplier | ids cited here | text read | ids present, stating what is used |
| --- | --- | --- | --- |
| RestrictionToSynchronizedIntervalsPartIV | §§1.1, 2.4, 4.11–4.14, 5.15, 5.16 | accepted design, board main 63cbc4a8c | yes: §1.1(a)–(b) live slots are plus slots, jingles; §2.4 ribbons and fitting; §4.11(a)–(d) Guards(k, N), rigs, guard maps, attuned; §4.12 guard theorem (Pages, PlusPage); §4.13(a), (c); §4.14(a)–(d) Src(c), tubes, probe law and probe at zero; §5.15(a)–(c) budgets, depth bound, winding lemma, guard trim; §5.16(b) SlackS_j low, Cloud_1 thin |
| RestrictionToSynchronizedIntervalsPartVII | §§4.21, 4.22, 4.24, 5.25 | accepted design, board main | yes: §4.21(e) mesh law; §4.22(b) gain law; §4.24(d) upgrade at G = SlackS_600000000, sharp = EjS_54, not roomy, unit 1; §5.25(a)–(c) roll(z) sound and passing the sound scan |
| VerticalFluxReductionPartIII | §4.18 | accepted design, board main | yes: strictifications and the extraction theorem give the flux theorem, clauses (P) and (A) |
| RestrictionToSynchronizedIntervalsPartII | §§3.8, 3.10, 3.11, 4.12, 4.13, 4.14 | design in open board PR #47350 (head 4fa97cb) | yes: §3.8(a) square root of −1; §3.10 filings with K0; §3.11(a), (c) docks, the camp's pocket scale; §4.12(b) the sound scan; §4.13 stage with finish(stage z) = params(z); §4.14(a)–(b) histories, Arranges with ∃k ∀z ∀p ∃d |
| SimultaneousArithmeticRealization | §§3.15, 4.16, 4.17 | design in open board PR #45010 (head 82ffd1f; #45053 and #45034 have the same headings) | yes: §3.15(e) Audience; §4.16(b) modular prices of the star scene give Hospitality; §4.17(c) under PrismAPI and WAPI, K0 ≥ 10^12 with Uniform(K0), and P(1/2) |
| GlobalAndLocalRegistersPartV | §6.16 | design in open board PR #45892 (head c267291) | yes: §6.16(d) a delivery is constructed with no hypothesis |

So the imports already resolve to the suppliers' own sections, with their filed ownership; no citation moves and nothing is planned again here (the review's own repair). What remains is that the section check cannot read a board design: its 115 UNRESOLVED lines (below) are all citations of suppliers that are not yet on content main or in a content pull request, and a clone of content main with those texts written in gives 0 findings (Checks run). Placing this roadmap after RestrictionToSynchronizedIntervalsPartII, SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV is the intake's decision once their designs are accepted; no edit of this package can make it. The review's line numbers were checked again: the README's line count did not change.

## F02 (P2) — applied

3.15(a): "For plain plates with the section page and a width x" → "For plates with the section page, plain or not, and a width x", the filed wording; plan.json statement and hypothesis likewise. The doubling Check now adds the non-plain instance ℚ²/ℚe₁ (kernel 0).

Verified: OAI26lib ER/Arrow/Activate.lean, `double` (extraction lines 23–24), takes `{plain} (a : Plates plain) [SectionPage a]`; its route uses RestrictionSpacesOfStationsPartIII §1.3(b), (e), which that design states for any plates with SectionPage. No other unit asks plainness for doubling.

## F03 (P2) — applied

3.14 Check "The identity and zero jams" → "…, under the section page": it now assumes the section page, cites RestrictionSpacesOfStationsPartII §3.8 clause (4) for height(v(x)) = 0, and says that plainness alone gives only den = ⊥. The definition of a jam is unchanged; plan.json test reworded.

Verified: OAI26lib ER/Arrow/Jam.lean, structure `Jam` (extraction lines 19–29), asks plain plates and the clean field, with no SectionPage; RestrictionSpacesOfStationsPartII §1.4(b) (plain: den = ⊥) and §3.8(4) at the open head #9230.

## F04 (P2) — applied

1.2 knot Check: bare p = q → trivial zoom, plain cable on the line k, X = x with num = ⊤ and den = ⊥, where spellings of id and 0 act as id and 0; at u = 1 the sides are 1 and 0. Added: on the zero object (id, 0) is a knot. Plan test likewise.

Verified: OAI26lib ER/Shuttle/Send.lean, `Knot` (extraction lines 94–97), quantifies the spellings existentially; ER/HX/Spell.lean, `Spell` (line 24), is an arrow that descends and induces the map (VerticalFluxReduction §2.3).

## F05 (P2) — applied differently

1.23 Check "zero map has no inverse" → one-sided-inverse control: over ℚ, f(u) = (u, 0) links a = 0 to b = diag(0, 1), h(u, w) = u + w has h∘f = id, yet h(b(0, 1)) = 1 ≠ 0 = a(h(0, 1)); on the zero object 0 = id is its own inverse. Plan test likewise.

Why not the suggested example (a = 0, b = id, f = 0, h = id): there h = 0 does link b to a (0∘id = 0∘0), so a reverse link exists and the example only shows that one arbitrary map fails, which tests nothing about (d). The replacement tests the plausible wrong variant of (d), a one-sided inverse in place of bijectivity, and keeps the review's correction of the zero-object claim.

## F06 (P2) — applied

Route of the planned PotentialGamesAndPriceOfAnarchy §1.4(c): "fewer than 2L/δ + 1 profiles" → a profile exists, so L ≥ 0; k deviations give k + 1 ≤ 2L/δ + 1 profiles (k ≥ 1 by (i), k = 0 by L ≥ 0); so a longest sequence exists, and its last profile is a δ-equilibrium.

Verified on the review's instance: one player, one strategy, Φ = 0, L = 0, δ = 1: the one-profile sequence has 1 ≤ 0 + 1 profiles. The statement of §1.4 and its gaps entry are unchanged.

## F07 (P2) — applied

2.6(b): "columnRel, center, extra and loadRel go from H.Src(c) to M.Src(c)" → columnRel from H.V(c.x)^Quota × H.V(c.y), center from H.V(μ_(c.s)), extra from H.V(cuff c), each to its M counterpart, and loadRel alone from H.Src(c) = (H.V(c.x)^Quota × H.V(c.y)) × H.V(cuff c) to M.Src(c). plan.json 2.6 statement likewise.

Verified: OAI26lib ER/Desk/Pair.lean, `columnRel`, `center`, `extra`, `loadRel` (extraction lines 84–90) and `runs_issue`, `runs_tube` (lines 98–111); RestrictionToSynchronizedIntervalsPartIV §4.14 (accepted design) defines Src(c) as that product.

## F08 (P2) — applied

3.13 roost recipes, unconditional dresses of ev, br and vx → ev(s, x) for a plus slot s and a width x (live slots are plus, RestrictionToSynchronizedIntervalsPartIV §1.1(a)); br(s, A) for live s and CheapB A; vx(x, y, A) under Pass(x, y, A), spelled by track(A) (RestrictionSpacesOfStationsPartIII §1.3(a)). Needs, Dependencies and plan gain 2.5 and those sections.

Verified: OAI26lib ER/Desk/Curtain.lean, `velvetEv` (Extra, Width; extraction lines 40–43), `velvetBr` (Live, CheapB; lines 45–48), `velvetVx` (Pass; lines 50–53); `velvetChoice`, `velvetPick` and `velvetJingle` (lines 66–89) and ER/Desk/Box.lean supply these conditions for the guards and tubes, which is why the statement "Dressed holds for every roost" stays as it is.

## C01 — applied

Conventions "Formal statements": the four planned route inequalities leave `Suggested.lean`, which states no theorem (its docstring names the headlines as not statable). Each inequality keeps a one-line reason in the README: 3.10 Check (e ≥ 3, Mathlib `pow_lt_pow_right₀`), 3.11(d) and 3.12(d) routes, 4.16 Check (Mathlib `sup_inf_assoc_of_le`); the two Mathlib contracts say where each is used.

## Checks run

- *Plan validator* (`design.validate_plan` of the worker): no problems; summary "5 layers, 22 targets, 62 tests, 2 gaps (2 for suppliers)", as before.
- *Dependency check* (the brief's command): no UPWARD and no CYCLE line.

```
candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 978 edges, 0 problem(s)
```

- *Section check* (the brief's command, against content main feeef11a0): 115 UNRESOLVED, no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Compared with the review's 114 lines: the same 114 lines (the README kept its line count) and one more, `README.md:508: RestrictionToSynchronizedIntervalsPartIV §1.1`, the citation F08 asked for on the Needs line of 3.13. Every line names a supplier whose text is a board design or a design submission (HyperfiniteLengthCategories I, II, III, V, VI; VerticalFluxReduction I, II, III; RestrictionToSynchronizedIntervals I, II, III, IV, VII; SimultaneousArithmeticRealization; GlobalAndLocalRegistersPartV): F01. The full output is the table at the end of this report.
- *Section check on a clone (proof that the README is right).* A shared clone of content main feeef11a0, with the open-roadmap heads of the 19 suppliers the section check reads (`roadmaps show`), the accepted board designs of the twelve board suppliers (board main 63cbc4a8c) and the design submissions of RestrictionToSynchronizedIntervalsPartII (#47350), SimultaneousArithmeticRealization (#45010) and GlobalAndLocalRegistersPartV (#45892) written in, and this README: `check_sections.py --roadmap RestrictionToSynchronizedIntervalsPartVIII` gave "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". Negative control: with `RestrictionToSynchronizedIntervalsPartIV §1.1` changed to `§1.97` on the Needs line of 3.13, exactly one line, "RestrictionToSynchronizedIntervalsPartIV §1.97: not in the README". The clone was deleted.
- *Report checks of the fix lane* (`replies.parse_findings`, `replies.coverage_problems`, `additions.citation_table_problems` against the README as committed, `additions.gap_left_unanswered`, `board.file_problems` on the three edited files and this report): results under "For the maintainer".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2 Check, knot control | line k, num = ⊤, den = ⊥, plain cable, u = 1; zero object (num = den) | line: q.out(ℓ(1)) = 1, up(ℓ′)(p.out 1) = 0, send(⊤) = ⊤ vs ⊥; zero object: id = 0, both sides 0 | control holds on the line, fails on the zero object as the review said | Check restated on the line, zero object named (F04) |
| 1.23 Check, (d) needs bijectivity | f(u) = (u, 0), a = 0, b = diag(0, 1), h(u, w) = u + w; review's a = 0, b = id, f = 0, h = id; zero object | f∘a = 0 = b∘f; h∘f(u) = u; h(b(0, 1)) = 1, a(h(0, 1)) = 0; review's: only h = 0 links b to a; zero object 0∘0 = id₀ | one-sided inverse does not link back; review's instance has a reverse link h = 0 | new control (F05) |
| 2.6(b) relay domains | quota size 2, components of dimension 1 | column 2·1 + 1 = 3, center 1, extra 1, load 3 + 1 = 4 = dim Src(c); emitCols : V(c.x)^Quota × V(c.y) → V(μ_s), link : V(μ_s) × V(cuff c) → V(ports), tube : Src(c) → V(1)^Ports | the three Runs statements now type-check | domains stated separately (F07) |
| 3.13 recipes | plus slot band (1/bar, 2/bar) not live; live slot band (1, 2); Pass(x, y, 1) with y < x and v(y) < v(x) | plus and not live: ev dress exists (Signed clause 2 covers plus slots); live: plus by RestrictionToSynchronizedIntervalsPartIV §1.1(a); y < x: track(1) = id does not map v(x) into v(y), so track(1) spells no map V(x) → V(y) | the conditions are those of the source's recipes, and the guard and tube constructions meet them | conditions added (F08) |
| 3.14 Check, identity and zero jams | section page (height v(x) = 0); review's model ht′ = ht + dim with dim v(x) = 1 | with the page: graph heights 0 and 0 + 0 = 0; review's model: both graphs of height 1 | Check true exactly under the page | page assumed (F03) |
| 3.15(a) doubling | ℚ²/ℚe₁ (den ≠ ⊥); characteristic 2 on k | quotient: [e₂] ↦ [2e₂], kernel 0; char 2: id + id = 0, kernel k | non-plain case true (as the source); char 2 excluded by the section page's injectivity of vx(x, x, natMat 2) | plain dropped (F02) |
| §1.4(c) route (planned addition) | one strategy, Φ = 0, L = 0, δ = 1; Φ(0) = 1, Φ(1) = −1, L = 1, δ = 1 | first: 1 profile ≤ 2·0/1 + 1 = 1 (old bound 1 < 1 false); second: path 0 → 1, k = 1, 1 < 2 = 2L, 2 profiles ≤ 3, end profile 1 has no δ-improving deviation | bound "at most" holds, longest path ends at a δ-equilibrium | route corrected (F06) |
| 3.10 Check, gap e ≥ 3 | e = 2, 3 | e = 3: 3^15 = 3·3^14 = 14 348 907 > 2·3^14 + 1 = 9 565 939; e = 2: 32 768 < 32 769 | e ≥ 3 needed and enough; then 2^(1 + 2e^14) < 2^(e^15) | reason written out (C01) |
| 3.11(d) inequality | R = 4, s = 1, c = 3, r = 2, t = 1000; R = −1, c = r = 2, s = 0 | 3 ≤ 4; 0 ≤ −1 false | R ≥ 0, s ≥ 0, c ≤ r + t/1000 needed, now stated in the route | hypotheses in the route (C01) |
| 3.12(d) inequality | x = 3, y = 2, g = −1/2; x = 2, y = 3, g = 5 | 1 = −(−1 + 1/2) + 1/2 ≤ 1/2 + 1/2; 0 ≤ abs(1 − 5) + 0 = 4 | holds for all reals by the identity given | reason written out (C01) |
| 4.16 Check, modular law | L = 0, U = k², v = ke₁, U′ = k(e₁ + e₂); review's L = ke₂ ≰ U′ | sup_inf_assoc_of_le at x = L, y = U ⊓ v, z = U′: (0 ⊔ ke₁) ⊓ U′ = 0 = 0 ⊔ (ke₁ ⊓ U′); L ≰ U′: U′ vs L | needs L ≤ U′ and U′ ≤ U (for (U ⊓ v) ⊓ U′ = U′ ⊓ v) | Mathlib use spelled out (C01) |

No other statement changed. The domains of 2.6(b) feed 2.8(b) (the probe identity for loadRel and ρ₁), whose types already were those of loadRel; no other consumer of columnRel, center or extra exists in the roadmap.

## Supplier citations of the changed sections

The worker counts as changed every unit whose text changed (1.2, 1.23, 2.6, 3.10, 3.11, 3.12, 3.13, 3.14, 3.15, 4.16); one row per unit and cited roadmap. "found" gives the headings at the text read (an open roadmap pull request, or a board design: accepted on board main, or a design submission for RestrictionToSynchronizedIntervalsPartII, SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | VerticalFluxReduction §2.3 | yes: 2.3 Spellings: maps written as descending arrows (accepted board design) | yes: a spelling is an arrow of the wire that descends and induces the map; on an object with num = ⊤ and den = ⊥ it therefore acts as the map on every pin | used by the corrected knot Check (F04) |
| 1.2 | GlobalAndLocalRegisters §5.15 | yes: 5.15 Yields, zooms, chutes and deliveries (open roadmap PR #9167) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.10, 3.11 and 3.12 | yes: 3.9 Objects, elements and subobjects; 3.10 Wire maps that descend; binary products; 3.11 Additive relations and graphs; 3.12 Maps, images and kernels (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 1.23 | InterpolationAtRetainedPlacesPartIII §2.4 | yes: 2.4 Intertwiners, repetition and restriction (open roadmap PR #9349) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 1.23 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15 and 4.16 | yes: 3.12 Maps, images and kernels; 3.13 Injective and surjective maps; isomorphisms; 4.15 Hyperfinite products and meets; 4.16 Codiagonal, hyperfinite sums and joins (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 2.6 | RestrictionToSynchronizedIntervalsPartIV §§1.1, 4.11 and 4.14 | yes: 1.1 Plus slots and the port width; jingles and voices; 4.11 The guard menu; 4.14 The probe of a quote (accepted board design) | yes: §4.14 defines Src(c) = (V(c.x)^Quota × V(c.y)) × V(cuff c) and the tube; §1.1(b) the jingles; §4.11(c) choice, pick, select and the guard maps | relay domains corrected (F07); accepted design read for F01 |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §§5.17 and 5.18 | yes: 5.17 Cursors, links and torsion-freeness; 5.18 Reach, exact length, cues and the dial theorem (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 2.6 | RestrictionSpacesOfStationsPartIII §§2.8 and 2.9 | yes: 2.8 Column masks and bills; 2.9 Quotes, clients, carts and the raw sale (open roadmap PR #9112) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.10 | RestrictionToSynchronizedIntervalsPartVII §4.21 | yes: 4.21 Nets of quotes and the mesh law (accepted board design) | yes: §4.21(e) states that mesh parameters give the mesh law | accepted design read for F01; only a Check of 3.10 changed (C01) |
| 3.10 | PotentialGamesAndPriceOfAnarchy Layer 1 (its section on approximate improvement paths, which this roadmap adds) | yes: Layer 1 "potential games" on main; the planned section is not written yet | yes, as planned: the single-potential form (b)(ii) of the section on approximate improvement paths | Layer 1 on main ends at §1.3; the section is the planned addition §1.4 (plan gaps entry approximate-improvement-paths); its route (c) corrected (F06) |
| 3.10 | RestrictionSpacesOfStations §§1.6 and 1.7 | yes: 1.6 Stamps, slots and cells; 1.7 Roofs and the parameters of a station (open roadmap PR #9131) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.10 | RestrictionSpacesOfStationsPartIII §§2.8, 2.9, 2.12 and 2.13 | yes: 2.8 Column masks and bills; 2.9 Quotes, clients, carts and the raw sale; 2.12 Rooted and watered plates, spans and rebased sheets; 2.13 Rolling families and the laws of rebasing (open roadmap PR #9112) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.10 | InterpolationAtRetainedPlaces §6.21 | yes: 6.21 Pools, paints and product ores (open roadmap PR #9373) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.10 | InterpolationAtRetainedPlacesPartIII §§1.2 and 3.11 | yes: 1.2 Racks, the gauge and the chassis of a playhouse; 3.11 Showpieces and the target (open roadmap PR #9349) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.10 | VerticalFluxReductionPartII §2.8 | yes: 2.8 The prediction of heights by a global predictor (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.10 | HyperfiniteLengthCategories §§2.5 and 4.12 | yes: 2.5 Transfer and the quotation; 4.12 Packing, quantifiers over testable types, sections, selection (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.10 | HyperfiniteLengthCategoriesPartII §5.14 | yes: 5.14 The collection's sequences of scales; internal permutations (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.11 | VerticalFluxReductionPartII §§1.1 and 2.4 | yes: 1.1 Regimes; charge, bare objects and clean maps; requests, pullbacks, prices and synchronized subobjects; 2.4 The calculus of charge and clean maps (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.11 | RestrictionSpacesOfStationsPartII §3.8 | yes: 3.8 The section page (open roadmap PR #9230) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.9 and 2.13 | yes: 2.9 Quotes, clients, carts and the raw sale; 2.13 Rolling families and the laws of rebasing (open roadmap PR #9112) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.11 | InterpolationAtRetainedPlacesPartIII §§1.2 and 2.10 | yes: 1.2 Racks, the gauge and the chassis of a playhouse; 2.10 The concert, the recital and the home objects (open roadmap PR #9349) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.11 | HyperfiniteLengthCategoriesPartII §§2.6 and 5.14 | yes: 2.6 The residue field and the residue map; 5.14 The collection's sequences of scales; internal permutations (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.11 | HyperfiniteLengthCategoriesPartIII §4.17 | yes: 4.17 Weights and the dimension of a hyperfinite product (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.12 | VerticalFluxReductionPartII §§1.1 and 1.2 | yes: 1.1 Regimes; charge, bare objects and clean maps; requests, pullbacks, prices and synchronized subobjects; 1.2 Valid requests and setups (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.12 | RestrictionToSynchronizedIntervalsPartIV §§4.11, 4.13 and 4.14 | yes: 4.11 The guard menu; 4.13 Radix synchronization; 4.14 The probe of a quote (accepted board design) | yes: §4.11(d) attuned (three clauses), §4.13(a), (c) spread mass and radix synchronization, §4.14(a), (d) surjective tubes and the probe law | accepted design read for F01 |
| 3.12 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes: 5.16 Marquees and digits (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.12 | RestrictionToSynchronizedIntervalsPartVII §4.22 | yes: 4.22 The gain law (accepted board design) | yes: §4.22(b) states the gain law 0 ≤ₐ_(Ej_12) val gain(c, f) for watered plates, Quota G-small and f filled at c | accepted design read for F01; one route sentence reworded (C01) |
| 3.12 | RestrictionSpacesOfStationsPartIII §§2.9, 2.10, 2.12 and 2.13 | yes: 2.9 Quotes, clients, carts and the raw sale; 2.10 Synchronised cuts; 2.12 Rooted and watered plates, spans and rebased sheets; 2.13 Rolling families and the laws of rebasing (open roadmap PR #9112) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.12 | HyperfiniteLengthCategoriesPartII §5.14 | yes: 5.14 The collection's sequences of scales; internal permutations (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.12 | HyperfiniteLengthCategoriesPartIII §3.9 | yes: 3.9 Objects, elements and subobjects (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.13 | VerticalFluxReductionPartII §2.7 | yes: 2.7 Operations on paints; coatings and canvases; approval of a family of subobjects (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.13 | VerticalFluxReduction §2.3 | yes: 2.3 Spellings: maps written as descending arrows (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.13 | InterpolationAtRetainedPlacesPartIII §3.11 | yes: 3.11 Showpieces and the target (open roadmap PR #9349) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.13 | RestrictionToSynchronizedIntervalsPartIV §1.1 | yes: 1.1 Plus slots and the port width; jingles and voices (accepted board design) | yes: §1.1(a) states that every live slot is a plus slot | added with the recipe conditions (F08) |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.3 | yes: 1.3 Section maps under the section page (open roadmap PR #9112) | yes: §1.3(a) Pass(x, y, A) makes track(A) descend from V(x) to V(y) with map vx(x, y, A), so track(A) spells vx(x, y, A) | added with the recipe conditions (F08) |
| 3.14 | InterpolationAtRetainedPlacesPartIII §§1.2, 2.4, 2.10, 3.11 and 4.19 | yes: 1.2 Racks, the gauge and the chassis of a playhouse; 2.4 Intertwiners, repetition and restriction; 2.10 The concert, the recital and the home objects; 3.11 Showpieces and the target; 4.19 Sharp masks (open roadmap PR #9349) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.14 | ObstructionToMixingPartII §1.1 | yes: 1.1 Actions of a stock on an object (open roadmap PR #9331) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.14 | RestrictionSpacesOfStationsPartII §§1.2, 3.8 and 5.19 | yes: 1.2 Matrices at a station; 3.8 The section page; 5.19 Plus slots and air (open roadmap PR #9230) | yes: §3.8 clause (4) gives height(v(x)) = 0 under the section page, while plainness (§1.4(b)) only makes den = ⊥ | Check restricted to the section page (F03) |
| 3.14 | RestrictionSpacesOfStationsPartIII §§1.3 and 2.7 | yes: 1.3 Section maps under the section page; 2.7 Grids and grid actions (open roadmap PR #9112) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.14 | HyperfiniteLengthCategoriesPartIII §4.17 | yes: 4.17 Weights and the dimension of a hyperfinite product (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.14 | RestrictionSpacesOfStations §5.19 (for the first Check only) | yes: 5.19 Heights of a gauge: grading on pairs and flat zones (open roadmap PR #9131) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.15 | VerticalFluxReductionPartII §§1.1, 1.2 and 2.4 | yes: 1.1 Regimes; charge, bare objects and clean maps; requests, pullbacks, prices and synchronized subobjects; 1.2 Valid requests and setups; 2.4 The calculus of charge and clean maps (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartII §1.8 | yes: 1.8 Playhouses (open roadmap PR #9347) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.15 | InterpolationAtRetainedPlacesPartIII §§2.4, 2.6 and 3.11 | yes: 2.4 Intertwiners, repetition and restriction; 2.6 The hall and the booth; 3.11 Showpieces and the target (open roadmap PR #9349) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.15 | RestrictionSpacesOfStations §1.7 | yes: 1.7 Roofs and the parameters of a station (open roadmap PR #9131) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 3.15 | RestrictionSpacesOfStationsPartIII §1.3 | yes: 1.3 Section maps under the section page (open roadmap PR #9112) | yes: §1.3 is stated for plates with SectionPage, plain or not: (b) vx(x, x, 1) = id and additivity in the matrix, (e) injectivity of vx(x, y, natMat(m)) when x + logSize(m) ≲ y | (a) no longer asks plainness (F02) |
| 3.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes: 5.14 The collection's sequences of scales; internal permutations (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 4.16 | ExtractionOfGaussianFlags §2.9 | yes: 2.9 Templates, concerts and the statement of the stackable test (open roadmap PR #9330) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 4.16 | VerticalFluxReductionPartII §1.3 | yes: 1.3 Answers to a template; the flux theorem (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 4.16 | HyperfiniteLengthCategoriesPartVI §4.14 | yes: 4.14 Sectors and induced flags (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 4.16 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes: 5.16 Marquees and digits (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 4.16 | RestrictionSpacesOfStationsPartIII §§2.10 and 2.12 | yes: 2.10 Synchronised cuts; 2.12 Rooted and watered plates, spans and rebased sheets (open roadmap PR #9112) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 4.16 | HyperfiniteLengthCategoriesPartII §5.14 | yes: 5.14 The collection's sequences of scales; internal permutations (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |
| 4.16 | HyperfiniteLengthCategoriesPartIII §2.7 | yes: 2.7 Detection, length, rank–nullity and modularity for zones (accepted board design) | yes: the use is unchanged by this repair, and the review read this unit and found it fits | citation unchanged |


## Ownership against open pull requests

This repair adds no construction and no owned statement: the one new supplier citation, RestrictionToSynchronizedIntervalsPartIV §1.1(a) (live slots are plus slots), cites an existing owner, and RestrictionSpacesOfStationsPartIII §1.3 was cited already. The two `gaps` entries are unchanged.

## Beyond the filed text

This repair adds: the negative controls of 1.2 (knot on the line, knot on the zero object) and 1.23 (one-sided inverse), the section-page form of the 3.14 Check, the non-plain instance in the 3.15 Check, the separate relay domains of 2.6(b), the recipe conditions of 3.13 with the citations RestrictionToSynchronizedIntervalsPartIV §1.1 and RestrictionSpacesOfStationsPartIII §1.3, and the corrected route of the planned §1.4(c). The one-line reasons for the elementary inequalities (3.10, 3.11(d), 3.12(d), 4.16) replace the planned Lean declarations.

## Doubts about the filed text

None new. The doubts the design listed (P(1/2) and the statuses of 5.19–5.21) are unchanged.

## For the maintainer

- *F01 is sequencing.* All 115 UNRESOLVED lines of the section check are citations of suppliers whose texts are board designs: twelve accepted on board main (RestrictionToSynchronizedIntervalsPartIV, PartVII and VerticalFluxReductionPartIII among them, in the board's merge order since the review) and three design submissions (RestrictionToSynchronizedIntervalsPartII #47350, SimultaneousArithmeticRealization #45010, #45053, #45034, GlobalAndLocalRegistersPartV #45892). The clone check gives 0 with those texts. The intake places this roadmap after the last of them once they are accepted; when they become content pull requests the lines clear with no edit here. If a supplier's design is revised before then, its cited sections should be compared again (the table under F01 lists them).
- *One definition stated twice in the family.* RestrictionToSynchronizedIntervalsPartVII §0.29(b) (accepted) states the sound scan with the sentence that it belongs in RestrictionToSynchronizedIntervalsPartII Layer 4, and the RestrictionToSynchronizedIntervalsPartII design submission states it at its §4.12(b). This roadmap keeps the filed citation RestrictionToSynchronizedIntervalsPartII §4.12(b); the two parts should settle one owner, and if Part II drops §4.12 the citations in 4.18(e), 5.19 and the contracts move to Part VII §0.29(b).
- *Suggested.lean.* After C01 the package's Lean file states no theorem: one module docstring naming the headlines of Layers 1–5 as not statable at the pins, with the carriers they lack.
- *Names other roadmaps cite.* No section id, heading or proposed name changed.
- *Report and file checks, run locally with the worker's code.* `replies.parse_findings`: the eight findings and C01 parsed; `replies.coverage_problems`: none; `additions.citation_table_problems` (against the README as committed): none; `additions.gap_left_unanswered`: none; `depgraph.sign_problems`: none; `board.file_problems` on `design/README.md`, `design/plan.json`, `sources.toml` and this report: none; the README text scans (`gates.scan_*`): no hit, as before the repair.

## Section-check output

The output of the brief's section check, one line per row.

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
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: VerticalFluxReductionPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: VerticalFluxReductionPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:561: VerticalFluxReductionPartII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: HyperfiniteLengthCategoriesPartVI §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: RestrictionToSynchronizedIntervalsPartIII §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:600: VerticalFluxReductionPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: HyperfiniteLengthCategoriesPartV §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: RestrictionToSynchronizedIntervals §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: RestrictionToSynchronizedIntervals §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:624: RestrictionToSynchronizedIntervalsPartIV §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §5.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §5.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §5.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervals §6.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:657: RestrictionToSynchronizedIntervalsPartVII §4.24: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:687: RestrictionToSynchronizedIntervalsPartII §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:687: RestrictionToSynchronizedIntervalsPartVII §5.25: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervals §6.18: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §3.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §4.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: RestrictionToSynchronizedIntervalsPartII §4.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:706: VerticalFluxReductionPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: GlobalAndLocalRegistersPartV §6.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: HyperfiniteLengthCategoriesPartV §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: RestrictionToSynchronizedIntervals §6.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: SimultaneousArithmeticRealization §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: SimultaneousArithmeticRealization §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: VerticalFluxReduction §3.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:735: VerticalFluxReductionPartIII §4.18: no roadmap has that name |
| sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ExtractionOfGaussianFlags (#9330 at 33b19a5); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlaces (#9373 at 88480e4); ObstructionToMixingPartII (#9331 at d9348c3); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); ExtractionOfGaussianFlagsPartVI (#9390 at 7a6c6d1); InterpolationAtRetainedPlacesPartV (#9376 at 71a381e); ObstructionToMixingPartIII (#9311 at d047899); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RankAndOrderOfVanishing (#7620 at 12317da); SamplingFromExpandingNetsPartII (#9109 at e04776a); SimultaneousArithmeticRealizationPartV (#9168 at 09c1f2f); SimultaneousNearMinimizers (#9204 at bb345ef) |
| sections: 115 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block) |

## Filed text

| filed section | where | disposition |
| --- | --- | --- |
| 2 (shuttles, knots) | 1.2 | reworded; statement unchanged, only the Check added by the design changed (F04) |
| 6 (guards and tubes run) | 2.6 | corrected: F07. Filed: "the relays columnRel = …, center = …, extra = … and loadRel = columnRel × extra, from H.Load(c) to M.Load(c)"; now each relay has its own domain and only loadRel goes from H.Src(c) (the library's Load) to M.Src(c), a reading the filed sentence also admits |
| 10 (bids and saturated carts) | 3.10 | reworded; only a Check changed (C01) |
| 11 (the request) | 3.11 | reworded; only a route sentence changed (C01) |
| 12 (synchronized cuts, validity) | 3.12 | reworded; only a route sentence changed (C01) |
| 13 (paint recipes) | 3.13 | corrected: F08. Filed: "the souvenirs' paints card(s, x, 1), card(s, μ_s, A) with Signed give dresses of ev and br, spellings those of vx and paddle maps"; now ev for a plus slot and a width, br for a live slot and CheapB A, vx under Pass(x, y, A); the statement "Dressed holds for every roost" is as filed |
| 14 (jams and restricted actions) | 3.14 | reworded; statement unchanged, only the design's Check changed (F03) |
| 15 (the setup) | 3.15 | same: (a) is back to the filed "plates with the section page" after F02 (the design had narrowed it to plain plates) |
| 16 (the hit and the seats) | 4.16 | reworded; only a Check changed (C01) |

The planned addition PotentialGamesAndPriceOfAnarchy §1.4 (filed §10's single-function theorem is its clause (b)) changed only in the route of (c) (F06); its statement and status are as before.
