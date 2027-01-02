# DESIGN-GlobalAndLocalRegistersPartIV

## What the design covers

`packages/GlobalAndLocalRegistersPartIV/design/README.md` (6 layers, 20 sections, Checks on every section) and `design/plan.json` (21 targets: one per section and 3.10d, 51 tests, 0 gaps; `validate_plan` returns `[]`, `design_summary` reports "6 layers, 20 targets, 51 tests, 0 gaps"). `sources.toml` keeps its two keys (OAI26TSF, OAI26lib), with `cited_for` moved to README ids and shortened version notes; `sources check` gives 0 problems.

- **Ids.** Filed §N is section k.N, as the triage recommends (C1) and as GlobalAndLocalRegistersPartV's design (board pull request, head c267291) already cites: 1.1–1.2, 2.3–2.5, 3.6–3.10, 4.11–4.12, 5.13–5.17, 6.18–6.20. Clause letters kept. New clause 3.10(d), the general form G1 of the triage. Filed §21 is the closing section "Relation to the manuscript" with its differences (1)–(6). Every id Part V cites (1.1(b), 2.3(b), 3.9, 3.9(c), 3.10, 3.10(c), 4.11(a)–(c), 4.12, 4.12(d), 5.15, 5.16(b)–(c), 6.18(a)–(c), 6.19, 6.19(b), 6.20(b)–(c)) exists.
- **Summary.** Opens with the end goal of the filed "Why it matters": the rank identity of RankAndOrderOfVanishing first, with ZerosOfEllipticLFunctions and TateShafarevichFiniteness, reached through the delivery class of GlobalAndLocalRegisters constructed in GlobalAndLocalRegistersPartV. Headlines: the free maximum (2.5(c)), markets and motors of labs with the averaged form (3.10), a scene determines its zone (5.16), smelting (6.20(c)). The overview is about 540 words, above the 500 the brief suggests for a long roadmap; this roadmap has twenty filed sections.
- **Suppliers and citation form.** Signed on the *Needs:* lines (content pull requests, read at their heads by the section check): GlobalAndLocalRegisters (#9167), SimultaneousFeasibilityOfPrices (#8975), PressureLawsAndTaggedPackets (#7656), PressureLawsAndTaggedPacketsPartIV (#8422), RestrictionSpacesOfStations (#9131). The suppliers with no roadmap text anywhere (GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII: triage only, not in the merge order; HyperfiniteLengthCategories and its Parts II, III and V: board designs in the merge order, no pull request) are cited with the section sign, per section, in each layer's `### Dependencies`, and each *Needs:* line ends with a clause naming exactly those roadmaps ("the sections of A and B that the Dependencies of this layer list for this section"). This is the form GlobalAndLocalRegistersPartV's design repair used. A scratch scan checks, section by section, that the pointer clause names exactly the no-PR roadmaps of that section's Dependencies sentence, and that the signed suppliers on the Needs line are those of the Dependencies sentence (Check-only needs included). The ids of Parts II and III are those of their triages' recommended schemes (Part II: 1.1–1.3, 2.4–2.7, 3.8–3.9, 4.10–4.13, 5.14–5.16; Part III: 1.1–1.4, 2.5–2.8, 3.9–3.13, 4.14–4.16). Each cited clause was checked in their filed texts.
- **Statuses.** As filed (C7): T1 for §§6–8 and 10(a); definitions or constructions whose fields are T1 elsewhere. 3.10(d) is T1 and written here. All 24 files of FG were read in the sources cache at commit 25d68c0; none contains sorry, axiom or native_decide (scratch grep over 2702 lines). Every named declaration of the filed Source lines was found in its file, and each restated clause was compared with its Lean statement (below).
- **Acceptance test (C8).** The design writes no `Suggested.lean`; the package does. Statable at the pins from Mathlib alone: the rendering calculus of 1.2(a)–(b), with keys of a type carrying a tag map, expressions as `DFinsupp`, assignments as families of `AddMonoidHom`, and amp abstract. The rest needs the internal universe, length categories, observers (HyperfiniteLengthCategories and its Parts), SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets with Part IV, RestrictionSpacesOfStations and Parts I–III of this family, none on main. So, as Part I's triage (C8) records, those statements are not statable at the pins. When they are, the headlines are 2.5(c), 3.6(c), 3.7(c), 3.8(b)–(c), 3.10(b)–(d), 4.11(b)–(c), 4.12(c)–(d), 5.16(c), 6.19(b) and 6.20(c). Constructions are stated as theorems ("there is a market on the stock with price cost_L"), with no sorried data.
- **README names.** No own Lean name is backticked. The README backticks only Mathlib declarations, each checked at the pin: `DFinsupp`, `DFinsupp.single`, `DFinsupp.induction` (Data/DFinsupp/Defs.lean); `DFinsupp.sumAddHom`, `DFinsupp.sumAddHom_single` (Data/DFinsupp/BigOperators.lean); `AddMonoidHom` (Algebra/Group/Hom/Defs.lean); `AddMonoidHom.prod`, `AddMonoidHom.prodMap` (Algebra/Group/Prod.lean, by to_additive); `LinearMap.proj`, `LinearMap.pi` (Algebra/Module/Pi.lean); `Pi.evalAddMonoidHom` (Algebra/Group/Pi/Hom.lean, by to_additive); `Pi.single` (Algebra/Notation/Pi/Basic.lean, the additive form of `Pi.mulSingle`); `Finset.sum`. OAI26lib names are unbackticked, in parentheses.

## Ownership and duplication

Searched by object with `roadmaps grep --readme-only` over main and the 524 open roadmap pull requests. Queries: free firings, firing free on, free on the roots; molten zone, smelting; depicts a plan, scene depicts, depicting scene; market of a lab, motor of a lab; charge of a guard; printOut, rawShoot, cold depiction. The only hits are "smelted kimberlites" (DiamondsAndVStacksPartII, another object) and an OAI26lib locator list in ActivationOfProjectedProductsPartIV (AX/Chorus/Dial.lean), another development. The board's packages show the same: the mentions of this roadmap in ExistenceOfInitialSquares, HyperfiniteLengthCategoriesPartV, SimultaneousFeasibilityOfPrices and ArithmeticTensorProductFormulaPartIV are homonym notes. The objects this roadmap restates are owned here. What other roadmaps own is cited: markets, layouts, motors, cards and the model of GlobalAndLocalRegistersPartII; beds, links and prices of GlobalAndLocalRegistersPartIII; inputs, registers, namings and commands of GlobalAndLocalRegisters. The pinned Mathlib and Tau Ceti have none of these objects; the Mathlib pieces used are named above. `roadmaps overlaps GlobalAndLocalRegistersPartIV` answers that no such roadmap is on main or in an open pull request, so there is no overlap list. Ownership against the open pull requests was checked with the grep tool above.

## Notions moved down from later roadmaps

None. No section needs a roadmap later in the merge order; Part V is named only under Downstream consumers and in the Summary.

## Proposed Part IIs

None.

## Gaps

None: `plan.json` has an empty `gaps` list. Every prerequisite is a pinned Mathlib declaration, an earlier section, or a section of a supplier that the merge order allows (GlobalAndLocalRegisters and its Parts II–III, HyperfiniteLengthCategories and its Parts II, III and V, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets and its Part IV, RestrictionSpacesOfStations). The filing asks no addition of another roadmap, and none is needed. Parts II and III have no roadmap text yet: their ids are the triages' and must be rechecked when their designs exist. GlobalAndLocalRegistersPartV's review raised the same point there (F02), as a hold of the merge order rather than a defect of the citing text.

## Sources

- OAI26TSF and OAI26lib are in the manifest and the cache. The manuscript's locators were checked in the extraction: Theorem 10.14 (OAI26TSF line 13949, running head 280); Definitions 10.18 and 10.19 (lines 14061 and 14078, p. 282); Section 10.2.3 with deleting an input and substitution (lines 14107–14123, p. 283); the identity arrow and "Realizing positive primitive formulas" (lines 14157 and 14173, p. 284); Definition 10.21 (line 14185, p. 285); "Graphs and substitutions" (line 14248, p. 286). The 24 FG files were read in the cache; each README locator names its file and declarations.
- No text is missing; there is no `needs-references.toml`.
- **Classical literature.** The objects of this roadmap (the alphabet of a frame, firings, charges, labs, plans, molds, scenes, batches, smelting) are the collection's own, and its only references are the collection's manuscript and formal library. All statements of 1.1–6.20 are new with that collection; 3.10(d) is new here. The comparisons with entropy cite EntropyAndSourceCoding (Conventions, line 66 of its README on main: the empty family has entropy 0; §1.1: monotonicity) and ProbabilisticAndMetricNumberTheory §5.1a (`labelEntropy_pair_of_indepFun`), both on main and both read.

## Dependency-check output

Section check (final README):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStations (#9131 at 6d21986)
    sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Direction check:

    candidate: GlobalAndLocalRegistersPartIV is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
    depcheck: 152 roadmaps, 792 edges, 0 problem(s)

No UPWARD or CYCLE line. The worker's `depgraph.supplier_edges` was run on the README with the merge order, main and the family's names known. It returns exactly the eleven suppliers: GlobalAndLocalRegisters, its Parts II and III, HyperfiniteLengthCategories with Parts II, III and V, PressureLawsAndTaggedPackets with Part IV, RestrictionSpacesOfStations and SimultaneousFeasibilityOfPrices. It finds no edge to RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, TateShafarevichFiniteness, GlobalAndLocalRegistersPartV, EntropyAndSourceCoding or ProbabilisticAndMetricNumberTheory, so the Summary, the comparisons and the consumer list make no false edge. GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII are not in the merge order; they must be placed before this roadmap when their designs are accepted.

`roadmaps resolve` lists only the citations of the six suppliers that have no roadmap text on main or in a pull request (GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII, HyperfiniteLengthCategories and its Parts II, III and V), as expected. It finds no Lean name missing.

## Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) ping shift | cold; hot with D = 2, s(i) = ex(0, id), d = 1, e = 3 | cold: ex(1, fst) = ex(1, fst) shifted by 0; hot: ping(s, 4) = ex(6, snd) = ex(3, snd) shifted by 3 | holds; with δ_cold = id the cold side would be ex(1 + e, fst) ≠ ex(1, fst) | convention witness added |
| 1.1(b) monotone | d = 1 ≤ e = 3 at hot, D = 2 | ex(3, snd) ≤ ex(5, snd) (ex(d, f) ≤ ex(e, f) for d ≤ e); cold: equal | holds | none |
| 1.1(c) bound | cold; hot D = 2, d = 1; wrong hurdle 1 at a place | cold depth 1 = 1 + 0; hot depth 3 = 2 + 1; wrong variant gives bound 2 < 3 | holds; wrong hurdle refuted | Check |
| 1.1(c) wire | f = 0, Label(a) ≠ 0 | LHS ex(1, constant) ≤ every test; reverse ex(1, fst) ≤ ex(1, constant) false | one-sided, as stated | Check |
| 1.1(d) additive dawn | seed with starts d | reveals(d)∘cast = Σ ex(d, coordinate∘cast), coordinates additive | additive | none |
| 1.2(a) inner∘outer | key j with store off range i, p(j) ≠ 0 | inner(outer(p, i, d), i, d)(j) = outer(p, i, d)(ren(i, d)j) = p(j) for every j; outer(inner(p, i, d), i, d)(j) = 0 ≠ p(j) | only right inverse | Check |
| 1.2(b) peek | x = single(ren(i,0)k, c), p = id at k, i(i(σ)) ≠ σ | outer: amp(c) ≠ 0; inner: amp(c)∘p(ren(i,0)²k) = 0 | outer, not inner | Check |
| 1.2(c) union | g = h = {c} | probe(c) vs probe(c) + probe(c): unequal multisets, each ≤ the other | ≈, not = | Check |
| 1.2(c) shift at cold | δ_cold = 0 | panel(shift(g, d)) ≈ panel(g) shifted by 0 | holds | none |
| 2.3 faithful | I empty; I = {0, 1} with W = (a, a) | empty: Label(empty) = 0, v = 0 vacuously; pair: eval_0∘φ = eval_1∘φ = 0 ⇒ φ = 0 | holds | Check (empty) |
| 2.3 sources | tag of volume Γ | Γ not moderate ⇒ not a register ⇒ no key open | holds | Check |
| 2.4(a) gap | d = −3 at both modes | |0| ≤ 3, |−3| ≤ 3; gap(hot, −3) = −3 < 0 | sign clause needs d ≥ 0 | Check |
| 2.4(b) bound | g = ∅ | panel 0, bound 0 | holds | Check |
| 2.5(c) free maximum | q = zero firing of a ready bed | panel(0, g) ≈ 0, price 0 ≤ charge(v, g) | admissible ≠ attaining | Check, convention witness |
| 2.5(d) | ⊥ ⊆ g | charge(⊥) = price(0) = 0 ≤ charge(g) | charges ≥ 0 | Check |
| 3.6(c) move | d = 0; v = cold | move(g, i, 0) = plug(i) ▷ g, charge equal (plug law of GlobalAndLocalRegistersPartII §2.5(c)); cold: gap 0, late(x, 0) = x | consistent | Checks |
| 3.7(a) three inputs | q = r; q = p | p − q + r = p, resp. r; both 2.5(c) | consistent | Check |
| 3.7(c) shear, f = i, d = 0 | g = {⟨s, 0, x⟩}, x on range i | (1 − cut)g = {⟨s, 0, 0⟩}, charge price(0) = 0 ≤ charge(g); (1 + cut)g = {⟨s, 0, 2x⟩} ≤ by the additive rule | consistent; apartness not needed | Check |
| 3.8(b)–(c) | g on Uᶜ, h on U; g = h on U with charge c ≠ 0 | triangle: charge g + charge h ≤ charge(g ⊔ h), separation: =; g ⊔ g = g gives c ≠ 2c | separation needs complementary regions | Checks |
| 3.9(a) testable modes | H ≥ 2, |places| ≤ H^n; H = 1, one place | H^(n+1) − H^n − 1 = H^n(H − 1) − 1 ≥ 0; at H = 1: 2 > 1 | needs H ≥ 2 (std(2) < horizonN) | Check |
| 3.9(b) apply | φ = c constant, two places of weight 1/2; φ = 1 at cold only | apply(all, c) = res(1)·c = c (unweighted: 2c); apply(all) = 0, apply(single cold) = 1 | weights, not counts | Checks |
| 3.10(a) close | tiny d = ±ε, both modes | e = gap(v, |d|) ∈ {0, ε} ≥ 0 tiny; d + |d| ∈ {0, 2ε} ≥ 0 | holds; with (5), equality for d ≤ 0 | Check |
| 3.10(b) laws | (3) x = 0; (4) x − y; (11) f = 0 | (3) claim test a constant pull-back ≤ panel; (4) additive ping: t∘(φ − ψ) ≤ panel; (11) ex(e, 0̄∘pr) constant | each law has its witness | none |
| 3.10(d) averaging | μ = δ_v; μ = image of cloud; law (7) | ∫ M(g) + ∫ M(cut ▷ h) = ∫ (M(g) + M(cut ▷ h)) ≤ ∫ M(g ⊔ h) by additivity and monotonicity on legal integrands | holds on legal integrands; "legal integrands" added to the Dirac identity | wording fixed |
| 4.11(c) either, pre, nil | E = F; d = 0; nil | zone(E) ⊔ zone(E) = zone(E); pull(U, 0, V) = U ⊓ V = U ⊓ (V ⊔ ker(0, U ⊔ V)), ker(0, ·) = ⊥; dim zone(nil) = cost({⟨seeAll, 0, 0⟩}) − 0 ∈ [0, 0] | consistent | Checks |
| 4.12(c)–(d) | L = single(ω, v); constant local length c; ⊥ ≤ W ≠ ⊥ | (c) = (b); ambient dim = res(Σ wt)·c; leak(⊥, W) = 0, leak(W, ⊥) = dim W > 0 | direction of leak fixed | Checks |
| 5.13(b)–(c) | i = id; i = j | print(id, s) = s, inside = outside = p; for i = j the stitch is outside(p, i) on both prints | apartness needed | Checks |
| 5.14(a) ~ | ker(m, 0); lock vs ker(id) | test + ex(h, constant)∘out ≈ test, so ker(m, 0) ~ m; lock(m) = block of ker(m, id) | consistent | Checks |
| 5.14(b) printOut | coefficient (id, cast), (0, cast), naming ℤ/2 by ℤ | amp = (cast n, cast n), resp. (0, cast n); printOut cold 0, hot cast n for the second | channel of the mode | Check |
| 5.15(c) | nil, rack on ∅ | foot = ∅; shoot = (empty context, 0, output 0) depicts nil | consistent | Check |
| 5.16(a)–(c) | scene of nil; two lines of K² | invoice reads dim ⊥ = 0; dims 1 = 1 but dim(U ⊔ W) = 2 ≠ 1 = dim(W ⊔ W) | equal lengths do not identify zones, the sum does | Checks |
| 5.17(b) | k ⊆ g; k = ∅ | panel(k) ≤ panel(g), so K_o(g, k), matching the subguard rule of K_o | consistent | Checks |
| 6.18(a) | naming of ℤ/2 by ℤ; cold vs hot hear of the eye | render(spark)(rod)(code u) = (u, u) although code(1 + 1) = 0 ≠ 2; cold ex(1, id) for all d, hot ex(D + δ(d), id) | holds | Checks |
| 6.18(c) | g = ⊥; lost at tick d | hear(∅) = 0, glass(x, v, 0) = scene; lost has offset −d, hear ex(hurdle − δ(d), id) = after | consistent | Check |
| 6.19(a)–(b) | E = nil; m = 2 equal claims; m = 0 | input/query empty products, probe = read = 0, scene ~ glass(∅, cold, 0); ex(1, e) + ex(1, e) ≈ ex(1, (e, e)) ≈ ex(1, e); empty sum ≈ ex(1, constant) ≈ 0 | consistent | Checks |
| 6.20(c) | t = 0; d = 0; cold mode | line(x, 0) has charge price(0) = 0 at hot(i), K_⊤ by (c), dim molten(0) = dim zone(rawPlan) − 0, so molten(0) = zone(rawPlan); wait(t, 0) = t, pull(U, 0, V) = U ⊓ V; at cold the claim test is ex(1, ·) for every t | consistent; molten is a hot-mode notion | Checks |
| Context of the statements | every section | each statement carries its standing hypotheses: input z, eye ω, mode v, admissible guards, moderate or tiny offsets, ticks, valid commands, singing batches | hypotheses in scope | none |
| Generality | 3.10 | filed (b)–(c) for the two methods; G1 general form for every measure of moderate mass on the modes, stated beside, as the triage asks | general form added, filed kept | 3.10(d) |

Every statement was also compared with its Lean declaration in the FG files: hypotheses and conclusion agree. In particular, the shear inequalities need d ≥ 0 (shear_plus, shear_minus) while admissibility of the sheared guards needs only moderate d (ok_plus, ok_minus); `compare` asks the panel inequality for every bed and firing; `plus_inf` asks knowledge of g only, not of k; `Mold.Same` is proved reflexive and transitive.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement, Scope paragraph | Summary, Conventions (Numbering), Scope and ownership | reworded; the end goal of "Why it matters" leads the Summary |
| "What the statuses mean" | Conventions (Sources and statuses) | reworded |
| "Owned elsewhere and not restated" | Conventions (Suppliers' numbering table), Scope and ownership, Exact supplier contracts | reworded; citations translated to README ids (C3); Parts II–III at their triage ids |
| "Notation and conventions" | Conventions (The input and the universe, Tests, Modes, Names) | reworded; the calculus of tests with its owners as filed; "T ≤ T shifted by e ≥ 0" cited to PressureLawsAndTaggedPacketsPartIV §1.1(o), which states it, beside PressureLawsAndTaggedPackets §1.6, from whose definition the filing derives it |
| §1 | 1.1 (a)–(d) | reworded |
| §2 | 1.2 (a)–(c) | reworded |
| §3 | 2.3 (a)–(c) | reworded; construction, fields T1 |
| §4 | 2.4 (a)–(c) | reworded |
| §5 | 2.5 (a)–(d) | reworded |
| §6 | 3.6 (a)–(c) | reworded |
| §7 | 3.7 (a)–(c) | reworded |
| §8 | 3.8 (a)–(c) | reworded |
| §9 | 3.9 (a)–(c) | reworded |
| §10 | 3.10 (a)–(c), with the comparison with entropy | reworded; 3.10(d) added beside (G1) |
| §11 | 4.11 (a)–(c) | reworded |
| §12 | 4.12 (a)–(d) | reworded; the leakage written leak(U, V) (C6) |
| §13 | 5.13 (a)–(c) | reworded |
| §14 | 5.14 (a)–(d) | reworded; the reindexing written (α, β) |
| §15 | 5.15 (a)–(c) | reworded |
| §16 | 5.16 (a)–(c) | reworded |
| §17 | 5.17 (a)–(b) | reworded |
| §18 | 6.18 (a)–(c) | reworded |
| §19 | 6.19 (a)–(b) | reworded; probe(E) called the query map (C6) |
| §20 | 6.20 (a)–(c) | reworded |
| §21 | "Relation to the manuscript", differences 1–6 | reworded; manuscript cited by printed number and page, not by lines of build/main.tex |
| Why it matters | Summary, Downstream consumers | reworded; RankAndOrderOfVanishing named first, as the filing does |
| Known sources | References, sources.toml | reworded; the locators of build/main.tex replaced by printed numbers and pages |

## Beyond the filed text

- 3.10(d): the general form of the market and motor of a lab, for jointly legal families of markets averaged by internal finite-support measures of moderate mass on the modes (the triage's G1), with the filed 3.10(b)–(c) as its instance.
- The Checks of every section, the Examples paragraphs, and the "Conventions with witnesses".
- The supplier-numbering table and the homonym list of the Conventions (C3, C6).
- The proofs of 1.1(d)'s additivity and 2.4(a)'s moderateness spell out the closure rules used (PressureLawsAndTaggedPacketsPartIV §1.1(o); the definition of moderate elements, HyperfiniteLengthCategoriesPartII §1.2(d)), where the filing says "hence additive" and "so is gap".
- The Downstream consumers section lists the ids GlobalAndLocalRegistersPartV's design cites.

## Doubts about the filed text

None that changes a statement. Notes:

- The filing writes "0 ≤ D ≤ l ≤ L" for inputs; GlobalAndLocalRegisters §2.5 has the stronger 0 ≤ D ≤ B ≤ l, and the README cites that section.
- 5.14(a) claims ~ reflexive and transitive, as filed and as the library proves. It is also symmetric (reindexings invert, SimultaneousFeasibilityOfPrices §2.9(a)); this is neither stated nor needed.
- The named development was opened at the filed commit; the filed statuses are borne out (closed terms, no sorry, axiom or native_decide in the 24 files).
- GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII have no roadmap text. The ids cited are their triages', checked against their filed texts. If their designs number otherwise, the citations here follow them.
