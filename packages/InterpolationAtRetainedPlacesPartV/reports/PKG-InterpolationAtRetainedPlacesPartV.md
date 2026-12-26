# PKG-InterpolationAtRetainedPlacesPartV

The package writes out the accepted design of InterpolationAtRetainedPlacesPartV without re-planning it. The design README already had the shape of a package README: opening overview, Conventions, five layers with numbered sections, Downstream consumers, Scope and ownership, Exact supplier contracts, References. The package keeps every section, clause, Check and worked example. It applies the three non-blocking notes of the accepting review (C01, C02, N01), shortens the opening overview, takes out the process wording that the design carried about suppliers' designs, completes one reference entry and adds one Check. It also adds `Suggested.lean`, `metadata.toml` and an empty `additions.json`, and updates `sources.toml`. The plan's `gaps` list is empty, so the package writes no supplier addition, and `design/plan.json` is unchanged.

Files: `packages/InterpolationAtRetainedPlacesPartV/README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, this report.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The sounding: under WAPI, the two alarm-fee bounds by charges of lands, for every scenery with Laws, estate, focused signal of width w ≥ 0 and land above the floor | 1.6(b) | not statable at the pins. Missing carriers: sceneries (InterpolationAtRetainedPlacesPartII), theaters (SimultaneousArithmeticRealization), cells, worlds, tests, flows, costs, WAPI, Laws (PressureLawsAndTaggedPackets), prisms (PressureLawsAndTaggedPacketsPartIII), kits, estates, sectors (PressureLawsAndTaggedPacketsPartIV), typed maps on rigs (ActivationOfProjectedProductsPartII), lengths of prism lattices (RestrictionSpacesOfStationsPartIV), atlases, scanners, lands (RestrictionSpacesOfStationsPartV), hearing (InterpolationAtRetainedPlaces) |
| The weight of a lock: lock(x, f, Fl) = ⊥; under WAPI and provisions, val dim lock(x, f, X) ≈ strings·vol(Fl, X ⊓ O^I), lock at O^I = flood | 3.14 | not statable. Also missing: runs and cable registers (InterpolationAtRetainedPlacesPartIII), OffBook and provisions (InterpolationAtRetainedPlacesPartII), internal types, scales, R_G, zones (HyperfiniteLengthCategories, Parts II and III), commands and mutes (GlobalAndLocalRegisters), volumes (RestrictionSpacesOfStationsPartV) |
| The fair boat: Fair of the boat of every coloured printing of every run with OffBook, Starry and provisions, hence Launch | 5.23(a)–(c) | not statable. Also missing: boats, buoyant data, Fair (RestrictionSpacesOfStationsPartVI), coloured printings and Launch (InterpolationAtRetainedPlacesPartIII) |
| The performance: the six hypotheses give Delivered, under PrismAPI and WAPI or with the instances PressureLawsAndTaggedPacketsPartIII gives | 5.27(c), (d) | not statable. Also missing: Delivered, Premiere, showpieces (InterpolationAtRetainedPlacesPartIII), soundstages (InterpolationAtRetainedPlacesPartII), the goal (ObstructionToMixingPartIII), Audience, Hospitality, Uniform (SimultaneousArithmeticRealization), Ready (HyperfiniteLengthCategoriesPartV), deliveries (GlobalAndLocalRegisters) |

`Suggested.lean` therefore states no theorem. Its module docstring names the four headlines and what each one lacks. It also says why the three general clauses that are statable against the pinned Mathlib are not stated: 4.20(f) (the sonar equivalence), 4.21(d) (the deep filter of a union-closed family) and 4.21(e) (the measure of a nested difference) are lemmas about arbitrary filters and finite measures, not headlines. RestrictionSpacesOfStationsPartVI, the same family's neighbour, made the same choice. The file has one import, `Mathlib.Order.Filter.AtTopBot.Defs`, the module of `Filter.atTop` and `Filter.bind`, from which the sonar is built; the gate refuses a module file with no import line.

## What the README could not support

Nothing. Every target of the design is stated. The objects named in routes marked T2 stay route-level, as the design has them (Scope, Boundaries).

## Notions moved down from later roadmaps

None. Every supplier is earlier in the merge order, or is a board design that the merge order places before this roadmap (see the dependency check).

## Duplication sweep and removals

No removal. Searches were run by object, with `roadmaps grep --readme-only`, over main and the 533 open roadmap pull requests at their heads, for: `widen(`, `sonar`, `Laden`, curtain call, `Virtuosity`, `Pays(`, `stopMass`, `taper(`, `earshot`, `dialFee`, `Baffled`, `SpanIso`, scanner panel, `Delivered`, `raft(`, `fleet(`, `Launch`, engagement, `siren(`, `Dry(`, `Safe(`, halyard, `Focus(`, aperture mass, specimen, session; also klaxon, alarm fee and deep filter. The only hits:
- `widen(` in ActivationOfProjectedProductsPartII: a widening of a test there (its 1.1 and 2.7(b)), not a land widened at a flag.
- `taper(` in RankTestsAndBlockApproximationPartII: a natural-number function of an index j, an unrelated homonym.
- `Delivered`: only in bibliography titles ("lectures delivered at …"), in ShimuraVarieties and in the shared folders of three bundled pull requests.
- `Launch` in SimultaneousFeasibilityOfPricesPartIV (its 4.16) and in a sentence of TateShafarevichFiniteness: other objects. This roadmap's Launch is the contract of InterpolationAtRetainedPlacesPartIII §5.26(b), which 5.23(b) proves and does not define.
- `Safe(` in PressureLawsAndTaggedPacketsPartXII (Safe(m, ε′, w)) and SimultaneousArithmeticRealizationPartII (safe slacks): other predicates, on other data than a stamp and a chip.
- specimen in DimerModelsAndLozengeTilings and `Session` in NoPatchRuleByDiagonalizationPartV (a host simulation): unrelated homonyms.

TateShafarevichFiniteness, which the Summary names as one of the end goals, is in an open roadmap pull request.

None of these is the object of this roadmap. In the designs of the family's other parts, and of RestrictionSpacesOfStationsPartV and PartVI and GlobalAndLocalRegisters, the alarm, its fee, the payment relation, the sonar, the deep filter, locks, rafts, engagements, curtain calls and splices are named only as this roadmap's. The overlaps report lists no roadmap on main or by results close to this one. The five open roadmaps closest in vocabulary (RestrictionSpacesOfStationsPartVI, PartV, PartIII, GlobalAndLocalRegisters, GlobalAndLocalRegistersPartIII) were read in the design round: they own boats and Fair, lands and volumes, commands and mutes. This roadmap cites each and owns none of them.

Pinned libraries: the README uses from Mathlib only `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.inter_mem`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const`, `Filter.atTop_neBot`, `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff` and `Chebyshev.tendsto_theta_div_atTop`. Each was checked at the pin (Mathlib 9a422c5):
- Mathlib/Order/Filter/Defs.lean: `inter_mem` line 117, `map` line 407, `bind` line 454.
- Mathlib/Order/Filter/AtTopBot/Defs.lean line 43: `atTop`.
- Mathlib/Order/Filter/AtTopBot/Basic.lean line 67: `atTop_neBot`, an instance.
- Mathlib/Order/Filter/Basic.lean: `eventually_const` line 671 (it needs `NeBot`), `eventually_congr` line 711.
- Mathlib/Order/Filter/Map.lean: `eventually_map` line 40, `eventually_bind` line 938.
- Mathlib/Order/Directed.lean line 173: `IsDirectedOrder`, an abbreviation for `IsDirected α (· ≤ ·)`.
- Mathlib/MeasureTheory/Measure/Real.lean line 344: `measureReal_sdiff`, with hypotheses s₂ ⊆ s₁, s₂ measurable and μ s₁ finite, exactly as 4.21(e) uses them.
- Mathlib/NumberTheory/LSeries/WeakPNT.lean line 98: `Chebyshev.tendsto_theta_div_atTop`.

Mathlib does not have 4.20(f) or 4.21(d) as single declarations. 4.21(d) is the infimum of F with the pull-back along c of the filter generated by the complements of the members of 𝒟; the README states it as a clause with its own two-line route, and the Mathlib calculus it uses is cited. Tau Ceti is not used.

## Supplier additions

None. `design/plan.json` has `"gaps": []`, and the package found no missing statement. `additions.json` is `{"additions": []}`, and `additions/` is not created.

## Review notes applied

| Note | Outcome | Where |
| --- | --- | --- |
| C01: the Conventions call the family ids "expected, not ids of an accepted text" | applied, and widened | The Conventions bullet is now "Citation form". It no longer speaks of filed texts or accepted designs (process wording): it says that the family's parts and SimultaneousArithmeticRealization number their sections k.n, as this roadmap does, and which suppliers are written without the section sign on *Needs:* lines and in Dependencies, as GlobalAndLocalRegisters words the same rule. The phrases "at the ids of its accepted design", "at the ids of their accepted designs", "the first at the section numbers of its filed text and the second at the ids of its accepted design" and "with the family's numbering of the Conventions" are removed from Exact supplier contracts. Since the review, InterpolationAtRetainedPlacesPartIII and InterpolationAtRetainedPlacesPartIV also have accepted designs: Part IV's design pull request was merged on the board after this job's checkout was taken. Every cited id was rechecked at those texts (below). |
| C02: the quantifier Check of 5.27 uses HyperfiniteLengthCategories §2.5, which 5.27 does not list | applied | `HyperfiniteLengthCategories 2.5` added to the *Needs:* line of 5.27 and to its sentence in the Dependencies of Layer 5. |
| N01: the 5.23 Check "The germ is not trivial" does not say which precision | applied | The Check now takes o to be the precision at which the nonzero pin i is an element of fleet(p). It justifies that such an i exists: a zone of nonzero dimension is not ⊥ (HyperfiniteLengthCategoriesPartIII §2.7(b)), and a zone other than ⊥ has a nonzero element at the top precision (its §2.6(a)). It concludes that deep(p, o) ≠ ⊥ for that o. The two sections are added to 5.23's *Needs:* line and Dependencies sentence, as C02 asks for Check-only uses. |

## Other changes, all small

- Opening overview: cut from 729 to 637 words. The first two sentences still name the end goal (the three results and the roadmaps through which they are reached, as the filed "Why it matters" gives them). The four headlines keep all their hypotheses. The neighbours paragraph names five roadmaps, one clause each. The layer guide is one sentence. The sounding headline now names the signal x whose entropy ent(x) it uses.
- References: the entry for OAI26TSF lacked Definition 8.13 (p. 173) and Section 8.3 (p. 184), which 1.4 cites; both added. `sources.toml`: "Summary" removed from OAI26TSF's `cited_for`, since the overview cites no source.
- 4.20 gained a Check, *Directedness is needed in (f) too*. For the two-point antichain ι = {a, b}, atTop = 𝓟{a} ⊓ 𝓟{b} = ⊥, so nonemptiness alone does not give (f). The Examples line of Layer 4 names it.

## Supplier citations

Board-only suppliers: InterpolationAtRetainedPlaces, Parts II–IV, SimultaneousArithmeticRealization, ObstructionToMixingPartIII, and HyperfiniteLengthCategories with Parts II, III and V. None of them has a content pull request (the list of open roadmap pull requests given to this job), so their citations stay without the section sign, as the design has them; signing them makes the section check report UNRESOLVED. A script extracted every citation of these roadmaps from the README and looked for each id among the headings of each design, and for each cited clause letter in that section's body:
- InterpolationAtRetainedPlaces, Parts II and III, ObstructionToMixingPartIII and the four HyperfiniteLengthCategories texts: accepted designs on the board.
- InterpolationAtRetainedPlacesPartIV: its design as merged on the board (head 9cd9df7, accepted).
- SimultaneousArithmeticRealization: all three open design submissions (82ffd1f, 0a2018a, d96a925).

Result: 61 cited sections, all found, every cited clause letter present, 0 missing.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (Zones and their lattice) | yes: (a) U ≤ V tested at ⊤, ⊥ has only 0 | Check-only use (N01) |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (Detection, length, rank–nullity …) | yes: (b) dim U = 0 iff U = ⊥ | Check-only use (N01) |
| 5.27 | HyperfiniteLengthCategories 2.5 | yes (Transfer and the quotation) | yes: transfer, so ★ is injective on ℝ | Check-only use (C02) |

Suppliers in open content pull requests are read by the section check at their heads; all resolve (output below). The ids in the sampled supplier sections are the ones the design review read: PressureLawsAndTaggedPackets §1.8, RestrictionSpacesOfStationsPartV §1.6(f), (h), RestrictionSpacesOfStationsPartVI §§1.1–1.2. The heads are unchanged since that review (GlobalAndLocalRegisters e7d3cee, RestrictionSpacesOfStationsPartVI befb4d3, RestrictionSpacesOfStationsPartV 6bc38e1).

Supplier facts that the routes and Checks rely on, re-read this round:
- InterpolationAtRetainedPlacesPartII 5.28 has fold = fader^(−10) and tix + fader^10 ≤ n·fold with fader = Ej_75, so n·fold ≥ 2. This is the margin in the route of 3.14(a).
- SimultaneousArithmeticRealization 2.9 has Z = n·E, as 2.10(a) uses.
- InterpolationAtRetainedPlaces 2.7: side(x) = ⌈e^x⌉, and log #α ≤ #I·(x + 2) for |f| ≤ e^x with x ≥ 0, as 1.4, 1.5 and 1.6 use.

Sources: the manuscript locators were checked against the cached extractions; the printed pages equal the page positions.
- OAI26TSF: Definition 8.13 at page 173 (`OAI26TSF` line 8540); Section 8.3 at page 184 (line 9139); Section 8.7 at page 219 (line 10953); Theorem 15.1 at page 399 (line 19906); Section 15.1.5 at page 402 (line 20056); Definition 15.15 at page 403 (line 20141); Section 15.2 at page 406 (line 20276); Section 15.2.2 at page 414 (line 20674).
- OAI26BSD: Definition 3.42 at page 63 (line 3067).
- OAI26lib: `perform` in Amb/Perform.lean (`OAI26lib` lines 19–28) takes `[PrismAPI] [Spectrum.WAPI]` and the six hypotheses in the order of 5.27(c). The hall it builds has the regatta, the sections, the guard and the launch, as the route of 5.27(c) says.

## Adversarial pass

The rows cover every section, the four headlines and every statement changed this round. Values were computed with a script or by hand where shown.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) taper, scanTime | one stop [−1, 1] of Axis(1), I a point, K = ℚ; T empty; bar = 3, n = 5 | taper = (1/√2)·1·1 = 0.707107; T empty: stopMass = 0, taper = 0; scanTime = 2·3·5 = 30 ≥ 0 | true | none |
| 1.1(b) charge | X = Y; Fl against O^I with I nonempty and I empty | charge(X, X) = 0; index [O^I : Fl] = q^(#I·k_A·8·beat·[K:ℚ]) > 1 for I ≠ ∅, so every term > 0; I = ∅: both lands 0, charge 0 | true | none |
| 1.1(d) payment rules | Pays(t, 0, 0); Pays(0, u, r) at y = 0; chain t, a, b | t + y + 0 = t + y; rate(u) ≤ rate(0) + r = r as rate(0) = 0 under the flow laws; rate(t+y+b) ≤ rate(t+y+a+b) ≤ rate(t+y+a) + s ≤ rate(t+y) + r + s | true; the chain needs monotonicity, from the flow laws, as stated | none |
| 1.2 slab and sector | band (1, 2), k = [−1, 1]; a_b = 0 | μ_b = 1 − 1/2 = 0.5; Λ(scope) = 0.5·0.707107 = 0.353553 = μ_b·mass (equality, the boundary being null); a_b = 0: 1/a_b undefined and {0 < p_∗ < b_b} of infinite Λ | true; 0 < a_b needed, as stated | none |
| 1.3(a) | m = 0, m = 1; μ_b = 1/2, mass = 0.707107, μ = 1 | natural subtraction: 0 − (0 − 1) = 0 − 0 = 0, so cost 0; 1 − 0 = 1, cost ≤ 0.353553 = bound | true | none |
| 1.3(b) | X = Y | all lengths 0, payment at 0, as 1.1(d) (u ≤ t) also gives | true | none |
| 1.4 fresh chambers | w = 1, w = 0, w = −1; floor in place of ceiling | w = 1: side = ⌈e⌉ = 3, ent = 0.776836 ≥ 0.707107; w = 0: side = 1, ent 0 ≥ 0; w = −1: side = 1, ent 0 ≥ −0.707107; floor: log 2/√2 = 0.490129 < 0.707107 | true; the ceiling is needed | none |
| 1.5(a) | w = 0, one coordinate | sums in {−2, …, 2}: log 5 = 1.609438 ≤ 3 = w + 3; 2 ≤ e^(w+1) = 2.718282 | true | none |
| 1.6(b) sounding (headline) | the two chains; w = 0, 1, 2.5; X = Fl | first: (w + 3)·taper − ent(y) ≤ 3·taper, slack 5·taper against 8; second: 2(w + 3) − w = w + 6, slack 2·taper; X = Fl: needs ent(x) ≤ (w + 8)·taper, and Focus gives (w + 2)·taper | true | none |
| 1.6(a) at O^I | baffled x | charge(O^I, O^I) = 0, fee ≤ 0 and ≥ 0: fee = 0 | true | none |
| 2.7 | K quadratic, a ≡ 1; p not a prime of P | 2·(1/2)·1/Z = 1/Z; earshot 0, fee 0, Bonus for all t, u | true | none |
| 2.8(b) | a = 0, d = 0 | delay(t, 0) = t; 0 ≤ 0 on both sides; time(0) the identity pen | trivial bonuses | none |
| 2.9(b) | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2 | 2 ≤ 3·log 2 = 2.079442, differences ≤ 2 < 8; 3 > 2·log 2 = 1.386294, and −2 ≡ 2 mod 4 | threshold separates | none |
| 2.9 route | e^2 against 2 | 2e^w < e^(w+2) as e² = 7.389056 > 2 | true | none |
| 2.10(a) | bar = 3, n = 5, E = 7, y = 1.3, K quadratic | 2·3·5·1.3/(7·5) = 1.114286 = 2·3·1.3/7; dial with weight 1: 2.228571 | true; the weight wt_K is needed | none |
| 2.11(b) | ω = 0 with k = 6 and k = 5 | 4 ≤ 6·log 2 = 4.158883, log(2e) = 1.693147 < 4.158883; 4 > 5·log 2 = 3.465736 | the +4 margin separates | none |
| 3.12(c)–(d) | t = 0; Bonus(t, 0) | mute(0) = flood, meter(0) ≈ 0, val 0 ≈ 0; mute(t) ≤ mute(0) = flood, as (b) | true | none |
| 3.13(b) | n = 5, p = 2, j = 3 and j = 2, w = 0 | n·fare(2, 3) = 3·log 2 = 2.079442 ≥ 2; 2·log 2 = 1.386294 < 2 | as stated | none |
| 3.14 weight of a lock (headline) | X = Fl, X = O^I; the error terms | vol(Fl, Fl) = 0 with lock = ⊥; at O^I, L ≈ F; (rangeLog(master) + 8)/n = master − fold + 8/n ≈ master; rangeLog(master) + 2 ≤ n·master iff n·fold ≥ 2, and n·fold ≥ tix + fader^10 > 2 (InterpolationAtRetainedPlacesPartII 5.28) | true | none |
| 3.15(e) | f = id; f killing a nonzero pin | SpanIso(X, id, X); dim of image < dim X by rank–nullity, no span isomorphism | true | none |
| 3.16(c)–(d) | X = Fl, X = O^L, bar = 3; d = 0 | vol(Fl, Fl ⊓ O^L) = 0, raft = ⊥; vol(Fl, O^L) ≈ 2·bar³ = 54 at bar = 3; ρ_0 = id, time(0)^*X = X: tautology | true | none |
| 4.17 | b ≤ b; prod(b, d) against b | Access(b, b, id); silence of prod at stereo(t, 0) = (b silent at t) ∧ (pin_d in its flood) | directed preorder, as stated | none |
| 4.18(a) | the command 0; silent a and u | the set of all specimens; the set given by a + u lies in both | a filter, possibly ⊥ | none |
| 4.19(a) | X = whole module; X = 0 | Same(⊤, x, y) always; Same(0, x, y) iff x = y | an equality modulo X, not a containment | none |
| 4.19(d) slacks | loud = 1 | 4·1 = 4 and 4·1 − 1 = 3 | true | none |
| 4.20(f) | ι empty; ι = {a, b} an antichain; ι = ℕ | atTop = ⊥ in both of the first two (Ici a ∩ Ici b = ∅), conclusion True ⟺ False with Q false; for ℕ, atTop proper and Q recovered | both hypotheses needed | new Check (directedness) |
| 4.21(a) widening | c ∈ f, X_c = 0, u = 1; c ∉ f, u ∉ X_c; f = ∅ | widen_c = ⊤ ∋ u; premise false, widen_c = X_c ∌ u; widen(X, ∅) = X | true | none |
| 4.21(c) | s rings with ℓ = 1/2, t = 1/10, e = 1/100; s does not ring | (ℓ + e) − (ℓ − 2t − 2e) = 0.51 − 0.28 = 0.23 = 2t + 3e; not ringing: ≤ ℓ + e ≤ 0.2 + 0.01 = 0.21 ≤ 0.23 | true, sharp in the first case | none |
| 4.21(d) | 𝒟 = ∅; 𝒟 = {∅} | no set given, not a filter; the family is F | ∅ ∈ 𝒟 needed | none |
| 4.21(e) | as in (c); L′ not measurable | 0.51 − 0.28 = 0.23; without measurability μ(L) = μ(L ∩ L′) + μ(L ∖ L′) can fail | measurability needed, as stated | none |
| 4.22(b)–(c) | r = 1, e = 0; i = j = 0 | pen(U^(0)) = 1, Note(s, 1, 1); 0 − 0 ∈ Y | hypotheses of (b) met at the monochrome case | none |
| 5.23 fair boat (headline), Check changed | germ ⊥ with a nonzero pin i at precision o; with i = 0 | field (12) at Fl: (i ∈ ⊥) = False against True along ⊥, so Fair fails; i = 0: True ⟺ True, no test | ⊥ excluded by a nonzero pin at its precision | N01 |
| 5.24(a) | h = t | stitch(plates t, t) = t | identity | none |
| 5.25(d) | r = solo; r = big | unit = res 1 = 1, one factor; res(Ej_12)·res x = unit·res x | dimension clause consistent | none |
| 5.26(a) | solo rack | spliceEar = id, pull(cable k) = pin(v, k) | consistent with 5.25(d) | none |
| 5.27 performance (headline) | s.K0 = ★(10^12), ★(10^12 + 1), ★(10^12) + ε | ∃K0 ∀s: one K0 for all s; swapped order: choose K0 ∈ {10^12, 10^12 + 1} with ★K0 ≠ s.K0 (★ injective by transfer), hypothesis false, vacuous | ∃K0 ∀s is the content | C02: needs line |
| Conventions: citation form (changed) | the 61 board-only citations; one signed | all written "Name id" on *Needs:* and in Dependencies; GlobalAndLocalRegisters uses the same rule | consistent; the section check gives 0 findings (below) | C01 |
| Overview (changed) | each headline against its section | 1.6(b): WAPI, Laws, estate, w ≥ 0, Fl ≤ X, both bounds; 3.14: PrismAPI, OffBook, Laden, p in the menu, then WAPI and provisions; 5.23(a)–(b); 5.27(c) with (i)–(vi) and (d) | same hypotheses as the layers | trimmed |

Context and generality: `Suggested.lean` declares nothing, so there is no `variable` block to audit. A `#check @name` comparison was not needed: there is no declaration to compare. No statement is narrowed to a class of primes; p = 2 is exercised in 2.9 and 3.13.

## Elaboration

`lake env lean packages/InterpolationAtRetainedPlacesPartV/Suggested.lean`, run from the content checkout: exit 0, no messages. 0 `sorry` warnings and no other output. The file has no `sorry`, no `set_option` and no declaration; its first line is `module`, followed by the one import.

## Dependency check

```
depcheck: 156 roadmaps, 828 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. InterpolationAtRetainedPlacesPartIV and SimultaneousArithmeticRealization are not yet in this checkout's `merge-order/ORDER.txt`. Part IV's design was accepted on the board after the checkout, and SimultaneousArithmeticRealization's three design submissions are still open. Placing them is the board's work: the check reports no problem, and no edit of the merge order is needed here.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at e7d3cee); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against c7070109f2de (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The board-only suppliers are written as "Name id" on the *Needs:* lines and in Dependencies, as the Conventions say. In the design rounds, signing three of their ids gave 48 UNRESOLVED lines ("no roadmap has that name"), so they stay unsigned until those roadmaps have content pull requests.

## Full gate (simulated)

A `git clone --shared` of the content checkout at c707010, with origin/main set to that commit and the three package files committed under `TauCetiRoadmap/InterpolationAtRetainedPlacesPartV/`, run with `gate <clone> InterpolationAtRetainedPlacesPartV --base c707010 --supplier-gaps add`:

```
gate InterpolationAtRetainedPlacesPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

Exit 0. The clone was deleted afterwards.

## Ownership against open work

The 158 open roadmap pull requests listed for this job were searched by object, as above. Every object this roadmap states is one that no roadmap on main, no open pull request and no board package of the family states: the alarm fee and its payment calculus, locks and rafts, the sonar and the deep filter, and the fair boat with its engagements and curtain calls. The family's designs name them only as this roadmap's. It is the owner because the filed scope assigns the hot realisation and the performance to Part V. No declaration of `Suggested.lean` has a fully qualified name; the file declares none.

## Sources

The README cites only the source collection: OAI26TSF (M2), OAI26BSD (M1) and the formal library OAI26lib. They are locators and comparisons, never inputs of a route. All of this roadmap's own objects are new with that collection, as far as this package can tell: the alarm, its fee and the payment relation; radios and scans; Focus and Baffled; sirens, delays, relays and trials; locks, laden pools, sails, masts, the fleet and rafts; sessions, specimens, colours, the sonar and the deep filter; the buoyant data of a run and its engagements, curtain calls, splices and posters; and the sounding, the weight of a lock, the fair boat and the performance. The classical facts the routes use are cited to Mathlib or to a supplier, never to the collection: the polar formula and ∫ r^(−2) dr over the band (PressureLawsAndTaggedPacketsPartIV §5.10(c)), the measure of a difference (Mathlib `MeasureTheory.measureReal_sdiff`), the filter calculus (Mathlib), and rank–nullity (HyperfiniteLengthCategoriesPartIII §2.7(c)). No new source was fetched. `sources.toml` keeps its three entries: OAI26TSF's `cited_for` drops "Summary", and its `locator` already listed Definition 8.13 and Section 8.3. No `needs-references.toml` was written.

## Filed text

Board issue #41812, every line compared in the design rounds. The package changes no filed statement. Its changes touch the 5.23 Check (N01), the needs of 5.23 and 5.27 (C01's and C02's citations), one 4.20 Check, the overview and the Conventions.

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope (unnumbered) | Summary; Scope and ownership; 5.27 | reworded |
| Supplied to RestrictionSpacesOfStations | 5.23; Downstream consumers | reworded (RSS-VI §2 = RestrictionSpacesOfStationsPartVI §1.2) |
| Hypotheses of the headline and their proofs | 5.27(c); Scope and ownership (Boundaries) | reworded; the provers named in prose |
| Statuses | Conventions (Sources and status) | reworded |
| Owned elsewhere | Conventions; Scope and ownership | reworded; ids re-pointed to the suppliers' ids (design report) |
| Notation | Conventions | reworded; the PrismAPI list kept |
| Why it matters (end goal) | first two sentences of the Summary | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded; (c) added |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded; the three payment rules stated in 1.1(d) and cited in 2.9 (moved) |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded; the span-isomorphism properties lettered (e) |
| §16 | 3.16 | reworded |
| §17 | 4.17 | reworded; the filed "port" and "horn" written "register" and "naming" |
| §18 | 4.18 | reworded |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded; (f) added; one Check added this round |
| §21 | 4.21 | reworded; (d), (e) added; (a) as filed (the implication) |
| §22 | 4.22 | reworded |
| §23 | 5.23 | reworded; (a), (b) as filed, under PrismAPI and WAPI (filed Notation); (c) added; one Check made exact this round (N01) |
| §24 | 5.24 | reworded; (b) under PrismAPI and WAPI (filed Notation) |
| §25 | 5.25 | reworded |
| §26 | 5.26 | reworded |
| §27 | 5.27 | reworded; (a), (b) under PrismAPI and WAPI (filed Notation); (d) added; one need added this round (C02) |

No row is `corrected` or `NOT CARRIED`.

## Beyond the filed text

Unchanged from the design: the vocabulary of scanner panels, radios and scans in 1.1; the clauses 1.6(c), 3.15(e), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d); the Checks, the list of homonyms, Downstream consumers and the supplier contracts; and the counterpart locators of 1.4. New this round:
- the Check *Directedness is needed in (f) too* in 4.20;
- the precision and its justification in the 5.23 Check;
- the Check-only needs HyperfiniteLengthCategoriesPartIII 2.6 and 2.7 (5.23) and HyperfiniteLengthCategories 2.5 (5.27).

## Doubts about the filed text

Carried from the design report, still held:
- *Statuses.* The filing says every theorem is proved in the collection's Lean development. The declarations were found at the locators under the class arguments shown (for example `perform [PrismAPI] [Spectrum.WAPI]` with the six hypotheses). The import closures were not checked for `sorry`, and the library was not built. The statuses stay as filed.
- *PrismAPI in §§23, 24(b), 26(b), 27(a)–(b).* The filed statements say "Under WAPI", while the filed Notation lists these sections among those taking PrismAPI. The README states them under both, following the Notation.

No plain slip was corrected.

## Untrusted text

No passage of the inputs, supplier texts, sources or tool outputs asked for an action outside this job.
