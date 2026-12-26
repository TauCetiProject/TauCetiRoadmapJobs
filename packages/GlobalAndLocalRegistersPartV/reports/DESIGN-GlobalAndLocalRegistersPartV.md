# Report: DESIGN-GlobalAndLocalRegistersPartV

The design of GlobalAndLocalRegistersPartV, the fifth part of GlobalAndLocalRegisters, is in `packages/GlobalAndLocalRegistersPartV/design/README.md` and `design/plan.json`; the manifest is `packages/GlobalAndLocalRegistersPartV/sources.toml`. It has 6 layers and 16 sections (1.1–6.16), one plan target per section, 39 Checks, 0 gaps and 0 supplier additions. Both gates are clean: depcheck 0 problems, sections 0 findings. `validate_plan` returns `[]`, and the residue, LaTeX, private-path, PR-number and layer/target-id scans are empty.

## What the design covers

- **Headline (6.16(d)).** It constructs a delivery in the sense of GlobalAndLocalRegisters §5.15(d): a yield for every input and a chute for every zoom. The construction has no hypothesis; ready enters only as a field of each input. The Summary names the end goal as filed (the three results with ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness). It also names the roadmaps between, which take a delivery as input: InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares.
- **Ids.** Filed §k → L.k, with clause letters kept: 1.1–1.3, 2.4–2.5, 3.6–3.11, 4.12–4.14, 5.15, 6.16. Filed §17 becomes "## Relation to the manuscript", items 1–9. Consumers cite "GlobalAndLocalRegistersPartV §16(d)", which is §6.16(d) here. GlobalAndLocalRegisters' own design uses the same convention.
- **Layers, named by their mathematics, in the filed order that the dependencies force.**
  1. Batches, panes and stamps.
  2. Heights.
  3. Silences, reductions, the gauge, primitive zones, cash.
  4. Enumeration and compilers.
  5. Descent.
  6. Assembly.
- **Statuses as filed.** T1 everywhere except the singing clause of 1.1(c), 3.6, 4.13(d) and 4.14, which are T2. 6.16 is "T1 from 1.1–5.15".
- **Recalls are citations.** Readiness of a batch is GlobalAndLocalRegistersPartIV §6.19(b); singing and raw plans are its §6.18; molten zones are its §6.20. The classes being filled are GlobalAndLocalRegisters §§4.11–5.15. The gauge is RestrictionSpacesOfStations §5.17(b), free bars are its §2.9, and weights are HyperfiniteLengthCategoriesPartIII §4.17. None of these is restated.
- **Precisions.**
  - Panes of pairs and graphs are stated at every eye and every mode (1.2(b), 1.3(c)). The library proves them so, and the route of 3.8(b) uses the hot chart identity.
  - The two clauses of filed §6(b) that come from GlobalAndLocalRegistersPartIV §6.20(c) are read through the identification "the raw plan's zone is the pane". The identification is stated as the first clause of 3.6(b).
  - The mute laws at 0, at taps and for the split are stated for clear x. These commands are valid by GlobalAndLocalRegisters §3.10, Statement (i), so the "valid t, u" of filed §10(c) adds nothing to them.

## Citation forms and the merge order

- **SimultaneousFeasibilityOfPrices** is in open pull request #8975, so it is cited with signs: `SimultaneousFeasibilityOfPrices §§1.2, 1.4 and 1.7`. The section check reads it at that head (a3ca37f).
- **Board-only suppliers** are cited in bare form, with the name repeated before each id on Needs lines and in Dependencies paragraphs, and with § in prose:
  - GlobalAndLocalRegisters: accepted design and accepted package, ORDER line 622, no content PR.
  - HyperfiniteLengthCategories and its Parts II, III and V, and RestrictionSpacesOfStations: accepted designs, in ORDER.
  - GlobalAndLocalRegistersPartII, PartIII and PartIV: triaged only, with no design yet and not in ORDER.

  The Conventions table maps every family citation (Part I §k, HLC I §k, …) to these ids.
- **Ids of GlobalAndLocalRegistersPartII–IV.** These use the schemes their triages recommend:
  - Part II: Layers 1–5 hold §§1–3, 4–7, 8–9, 10–13 and 14–16, so the cited ids are 1.3(b), 4.10, 5.14, 5.15 and 5.16.
  - Part III: 1.1–1.4, 2.5–2.8, 3.11 and 3.13.
  - Part IV: Layers 1–6 hold §§1–2, 3–5, 6–10, 11–12, 13–17 and 18–20, so the cited ids are 1.1(b), 2.3(b), 3.9, 3.10, 4.11, 4.12, 5.15, 5.16, 6.18, 6.19 and 6.20.

  **Risk:** if one of those designs numbers otherwise, the citations here need a mechanical remap. Every subject is named next to its id, so the remap is checkable.
- **Placement.** The depcheck cannot see the board-only suppliers, so it places this roadmap right after GlobalAndLocalRegisters. Its real suppliers include GlobalAndLocalRegistersPartII–IV, which are not in ORDER. The intake should therefore insert this part after those three once their designs are accepted. Placing it is the intake's job; it is not a defect of the README.

## Notions moved down, Part IIs, gaps, additions

- Notions moved down from later roadmaps: none.
- Proposed Part IIs: none.
- Gaps: none (plan.json `gaps` is []). Every prerequisite is a pinned Mathlib declaration, a section of a supplier read where it stands, or an earlier section here.
- Supplier additions: none. The filing asks for none, and every clause used is stated by its supplier.

## Ownership against open work

The brief gave 142 open pull requests. `roadmaps grep` was run on main and at the 510 open heads for "stockpile", "compiler pairing", "emblem", "primitive zone", "observation zone" and "depth complete": no match on main or at any open head.

"GlobalAndLocalRegisters" occurs only in three places, each naming this family as a planned consumer:
- the README of ValuationsOfOrderedFields at #8690;
- the README of SimultaneousFeasibilityOfPrices at #8975;
- PressureLawsAndTaggedPacketsPartIV at #8422.

The "molten" hits are other objects. The triage's board search (Parts I–IV, InterpolationAtRetainedPlaces I–V, RestrictionToSynchronizedIntervalsPartVIII, VerticalFluxReduction, ExtractionOfGaussianFlags, InternalWeakCurves) still holds. I re-read the filed texts of InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares; each cites this part as a consumer. ExistenceOfInitialSquares, which the triage did not list, cites "GLR-V §10" and "§16(d)".

No declaration name of a readable roadmap is used, and there is no `Suggested.lean` at this stage. `roadmaps overlaps GlobalAndLocalRegistersPartV` answers "no roadmap GlobalAndLocalRegistersPartV on main or in an open roadmap pull request", as expected for a new roadmap.

## Sources

- **OAI26TSF.** Read in the sources cache. Every locator was checked against the extraction, and page markers equal the printed running heads:
  - Definition 10.4: line 13619, p. 273.
  - Definition 10.10: line 13851, p. 278.
  - Definition 10.13 and its requirements: lines 13912–13933, p. 279. This includes h(x) − h(y) ≤ e₁₆(2e(x − y) − e(x) − e(y)) and the two split inequalities.
  - Theorem 10.14: line 13949, p. 280.
  - Supermodularity by the shear (x, y) ↦ (x + y, y): lines 13987–13992, p. 280.
  - Projecting the solutions: line 13997, p. 281.
  - Definition 10.15: line 14020, p. 281.
  - Definition 10.19: line 14078, p. 282.
  - Definition 10.20: line 14093, p. 283.
  - The conclusion of the proof of Theorem 10.14: line 14438, p. 290.
  - §10.3: line 14464, p. 290.
- **OAI26lib.** All 36 files of FQ/Kiln, FQ/Finish.lean, FQ/Mill.lean, Plant.lean, Chute.lean, Delivery.lean and Low/Compiler.lean are in the sources cache at commit 25d68c0. Every declaration named in a Locators line was matched against its signature (scratch `tools/sigs.awk`). No file contains sorry, axiom or native_decide. Particle/Ready.lean (cache) has `Oracle.ready : Ready` at extraction line 93, which is file line 89, as filed.
- **Mathlib at the pin** (9a422c5):
  - `Countable.exists_injective_nat`: Mathlib/Basic/Countable/Defs.lean:44.
  - `Function.invFun`: Mathlib/Logic/Function/Basic.lean:521.
  - `Function.leftInverse_invFun`: same file, line 546.
- **Sources I could not read:** none. No `needs-references.toml` was written.
- **References.** Both sources are machine-written: the manuscript and the library it was written from. The statements of 1.1–6.16 are new with the collection, because they concern its own objects: batches, panes, stamps, wallets, the gauge of an input, the compilers and the delivery. No classical fact is restated. The two classical neighbours are named for comparison only: EntropyAndSourceCoding §1.1 and SlopesOfHermitianVectorBundles §1.4 (iii), the latter opened at main through `roadmaps show`.

## Adversarial pass

Computations are in scratch `tools/adv.py`, whose output is in scratch `adv-output.txt`. The model is the algebraic length category of finite-dimensional 𝔽₂-spaces, with subspaces and dim (HyperfiniteLengthCategoriesPartIII §2.22). Brute force is over all subspaces and all linear maps of 𝔽₂² and 𝔽₂³.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) readiness criterion and converse | empty batch; a token of depth J; depth(x) = 0 | empty: count 0, depth 0 (max over ∅), Fits vacuous ⇒ ready, rate 0. Depth-J token: good (depth ≤ J) but J ≼ A fails as A ≺ J ⇒ not ready | holds; "good lot" does not imply ready | Checks "empty batch", "good is weaker than ready" |
| 1.1(c) ready ⇒ clear for plain; clear ⇒ sings | empty batch; one seed token | empty: duet constant, h = 0 ≤ rate 0. One token t: h(cell) ≤ rkey(t) + 1/M + size(t)/Γ, slack tiny since size(t) ≤ vol(a) is moderate and Γ is not | holds | none |
| 1.1(a) span | cold, hot i | span(cold) = 1, span(hot i) = D, 0 ≤ D ≤ B ≤ l ≤ L moderate | holds | witness in Conventions (hurdle 0 at cold would give pane ⊥) |
| 1.2(a) dim pane_ω,v = res(span v)·rate; h(scan f) = dim image | f = 0, f = id, D = 0 | f = 0: h = 0 = dim ⊥. f = id: h = rate (step rule for injective reads). D = 0: hot dim 0 ⇒ ⊥ | holds | Checks |
| 1.2(b) pane of a pair at every (ω, v) | product dimension | res(span v)(ρx + ρy) = dim(U × V) by HLC III 2.7(c) | agrees with (a) | stated at every eye and mode (C5) |
| 1.2(c) fringe and comparison across modes | 𝔽₂², all 16 maps f, all 5 subspaces U, V | image of U × V under (u, w) ↦ u − f(w) equals U ⊔ f(V): 400 cases, 0 failures. "dim(U ⊔ V) ≤ dim U ⇒ V ≤ U" on 𝔽₂³: 256 pairs, 0 failures | holds | kept u (a ready batch on a) as filed; see Doubts |
| 1.2(d) projection | identity projection | y = x along id: equal panes | holds | none |
| 1.3(a) pad | rate and fee | Blanket: \|rkey(seed k) − 0\| ≤ 1/M tiny. Cap: 0 ≤ fee ≤ cost(key) = 0. Pane dim res(span v)·0 = 0 ⇒ ⊥ | holds | none |
| 1.3(b) split identities | 𝔽₂² ⊕ 𝔽₂², all f, all U (charts); pairs pair(y, w) | 80 chart cases, 0 failures: dim(chart) = dim(low) + dim(high), high = U.image f, low = ker(U, f). 25 pair cases: high = pane w, low = pane y, 0 failures. Empty batch: 0 = dim low + dim high ⇒ both ⊥, depth 0 + 1 = 1 | holds | Checks "empty batch on a pair register", "splitting a pair" |
| 1.3(b) kernel vs first projection (wrong variant) | f = id, U = 𝔽₂² | dim pane(low) = 0 vs dim(pane(chart).image fst) = 2 | the variant fails | Check "kernel, not first projection" |
| 1.3(c) involution of a graph | 𝔽₂², all f | inv∘inv = id on all 16 pairs; inv(U × 0) = U.image(id, f) for all U, f | holds | witness in Conventions |
| 1.3(c) extreme arrows | f = 0, f = id | f = 0: sortK pane U, sortI pane ⊥. f = id: sortI pane U, sortK pane ⊥ | holds | Check |
| 1.3(d) mint depth, presentation, dim ≤ res vol | depth count | sortK adds 1 to depth(load), sortI adds 1: depth(load E) + 2. dim U = rate ≤ res vol(a) | holds | none |
| 2.4(b),(c) change bound | U = ⊥; ht = c·dim with lip = 3, c ∈ {0, 1, 2, 3}, and c = 4 on 𝔽₂³ | ht(⊥) = 0 (pad) and 0 ≤ ht(V) ≤ lip·dim V. c ≤ lip: 0 violations. c = 4 > lip: 50 violating pairs | holds; the bound has content | Check "height of ⊥" |
| 2.4 diff with two copies | reset(x, x) | two-copy diff reads dim(U ⊔ U) = rate, so reset reads 0. One-copy variant: reset reads −2·lip·rate, and the honesty would assert amount ≤ amount − 2·lip·rate | variant false for lip·rate > 0 | Check |
| 2.4(c) ht(U × V) = ht U + ht V | U = V = ⊥ | 0 = 0 + 0 | holds | one line that 4.17(a) also gives it |
| 2.5(a) | f = 0, f = id | (a) reads ht(zone y) ≤ ht(zone y) | equality | Check |
| 2.5(b) | δ = 1/10, K + I = 5, Y = 6, r = 1.4; grid δ ∈ {0, …, 0.5}, K + I, Y ∈ [0, 6], r ∈ [−3, 6] | 0.9·5 + 1.4 = 5.9 ≤ 6; 6.4 ≤ 6.6. Wrong factor: 6.4 ≤ 5.4 false. Grid: 0 counterexamples to "(1−δ)(K+I)+r ≤ Y and K+I ≤ Y ⇒ K+I+r ≤ (1+δ)Y" | holds | Check "factor 1 + disc" |
| 2.5(c) weight | w = 2·dim and w = dim² on 𝔽₂² (all maps, all products) | 2·dim is a weight; dim² is not (fails the product axiom) | consistent with HLC III 4.17 | none |
| 3.6(a) rolled hot pane | B = res D = 3, m = rate = 2, t ∈ {−1, 0, 1, 3, 4} | dims 6, 6, 4, 0, 0; depth increments 2, 2, 2, 0, 0 (concave) | holds; free bar of length res D, mass rate (RSS 2.9(d)) | Check |
| 3.6(b) molten laws | wait(t, 0); tap(r, id) vs blind(every place); blind(no place) vs 0 | pull(pane, 0, m) = pane ⊓ m = m. ker(pane, id) = ⊥ = blind rule. Zero command gives pane by both rules | consistent | Check |
| 3.7(a),(b) pan, red | p not a mark | all local zones ⊥ ⇒ red_p = ⊥ | holds | none |
| 3.7(c) free bar | group of two places of weight 1/2, c = 7 | weighted integral 7, unweighted sum 14. The free-bar dimension needs B·m = res(D)·dim U | the unweighted variant fails | Check "weights, not counts" |
| 3.7(c) at D = 0 | D = 0 | dim red_p = 0 ⇒ ⊥, as RSS 5.17 Checks require | holds | Check |
| 3.8(a) gap | D = B; depth monotonicity | res D·h − fare(D) ≤ res B·h − fare(B), with equality at D = B; gap ≥ 0 by the cold bound | holds | none |
| 3.8(b) disjoint groups used | places 0–4; marks with groups {0, 1}, {2, 3}; gap = (3, 1, 2, 0, 5); overlapping variant | pointwise Σ_p φ_p ≤ gap holds. Overlap: Σ_p φ_p(0) = 6 > gap_0 = 3 | disjointness is needed | Check "groups of distinct marks must be disjoint" |
| 3.8(c) graded inequality | no marks; f = 0; f = id | sums 0. f = 0: terms 0, reads ht U ≤ (1+disc)ht U. f = id: terms res D·dim U − dim red_p U = 0 | holds | Checks |
| 3.8(d) gauge fields | each field against RSS 5.17(a)–(b) | res D ≥ 0, disc ≥ 0, lip ≥ 0; free bars of length res D and mass dim U; ⊥ off labels; transport; weight; Lipschitz; grading of the same form with labels = marks | matches the class | none |
| 3.9 hush | p not a mark; mask = ∅ | hush = ⊥ = red. Split: (W ⊓ red) ⊔ (W ⊓ ⊥) = W | holds | Checks |
| 3.10(a),(b) stockpile, primitive zone | nil; non-fine x of Γ copies of a rate-1 key | nil: zone ⊥, cap 0. Non-fine: cap = Γ not moderate vs dim ⊥ = 0 | fineness is needed | Checks |
| 3.10(c) price clause for marks only | non-mark p, group {v}, t = tap(r, id) | meter reads wt(v)·res D·rate > 0 while dim red_p − dim mute_p = 0 − 0 | the restriction to marks is needed | Check |
| 3.11 cash | U = ⊥; L = 2, rate 3, charge 1, S = 1, d = 1/2, wallet 0.8; grid S ∈ [−2, 2], wallet ∈ [0, 1.9] | honesty 2/3 ≤ 0.8; cleared 0.8 ≤ 1; factor-1 form 1.2 ≤ 1 false. Grid: honesty ⇔ cleared form, 0 mismatches | holds; the factor 1 + disc on ht is needed | Checks |
| 4.12 enumeration | P empty; n = 0; off-range ofNum | N = 0 vacuous. browse(0) lists seed-stamp zones and ⊥. ensure turns an unready stamp into pad | holds | Checks |
| 4.13 depth completeness | N = 0; a step budget n ≼ A | y(0) = x only. A² ≤ 2^k·A fails for all k ≤ 19 at A = 10^6, the stand-in for infinite A | n ≼ 1 is needed | Checks |
| 4.14 compilers | A > 0; budget 0 catalog; hot budgets | 1 ≤ A. Catalog at 0: seed stamps and ⊥. Fast_hot is budget-free | consistent with GlobalAndLocalRegisters §4.12 | Checks |
| 5.15 chute | G′ = G; a batch moderate at G′ only | drop = id. Readiness goes down for stamps (count 1) only | holds | Checks |
| 6.16 yield, delivery | cold compiler with 2A | fast at A·n ⇒ fast at 2A·n (mono); d ≼ 2A ⇔ d ≼ A (8A ≤ 2³·2A and 8A ≤ 2⁴·A). A valid pairing, but not a yield | the budget field has content | Check |

Context (item 2): every statement's standing data are in its sentence: the input z, an eye ω, a mode v, readiness, clearness, validity, tick, small Ω, fine x, mark p. Generality (item 3): every statement holds for every input, eye, mode, batch, arrow, label, valid command and zoom. No narrowing was found; the only widening (pairs and charts at every mode) follows the library. Duplication by object (item 9): nothing in Mathlib or Tau Ceti at the pins has internal types, length categories at a scale or price readers. Gauges, free bars and weights are instances of their owners, not second owners.

## Dependency-check output

```
candidate: GlobalAndLocalRegistersPartV is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 140 roadmaps, 697 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists, as found nowhere, the board-only suppliers GlobalAndLocalRegisters, GlobalAndLocalRegistersPartII–IV, HyperfiniteLengthCategories with Parts II, III and V, and RestrictionSpacesOfStations. They were read in the board checkout and their status is explained above. Lean names found nowhere: none. As the tool says, Mathlib names were not checked by it on this host; they were checked at the pin by hand, see Sources.

## Suspicious text

None. No fetched text, issue or file contained an instruction addressed to the agent.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", Notation | Summary; Conventions (numbering, citation tables, Notation, Legality, Sources and statuses); Scope and ownership | reworded. Family citations translated to README ids. The status line on ready (Particle/Ready.lean) is carried in Conventions |
| §1 (a)–(c), Route, Classification | 1.1 | reworded. Recalls of readiness and singing are citations of GlobalAndLocalRegistersPartIV §§6.18–6.19. Statuses as filed |
| §2 (a)–(d) | 1.2 | reworded. "pane" in (b) read as pane_ω,v at every eye and mode. "pane_ω(u)" in (c) kept, with u a ready batch on a |
| §3 (a)–(d), Check | 1.3 | reworded. Chart pane at every eye and mode. The filed Check kept |
| §4 (a)–(c) | 2.4 | reworded. D(U, V) written leak(U, V) |
| §5 (a)–(c), Classification | 2.5 | same |
| §6 (a)–(b) | 3.6 | reworded. The identification of the raw plan's zone with the pane, from the filed route, stated as the first clause of (b). T2 as filed |
| §7 (a)–(c) | 3.7 | same |
| §8 (a)–(d) | 3.8 | same |
| §9 | 3.9 | same |
| §10 (a)–(c) | 3.10 | reworded. The laws at 0, taps and the split stated for clear x, the commands being valid by GlobalAndLocalRegisters §3.10, Statement (i) |
| §11 | 3.11 | same |
| §12 (a)–(c) | 4.12 | same |
| §13 (a)–(d), Check | 4.13 | same. (d) T2. The internal recursion and induction cited as transfer (HyperfiniteLengthCategories §§2.5, 3.7) |
| §14 (a)–(e) | 4.14 | same; T2 |
| §15 (a)–(c) | 5.15 | same |
| §16 (a)–(d) | 6.16 | same. The headline is a construction with no hypothesis |
| §17 items 1–9 | Relation to the manuscript, items 1–9 | moved. Locators by printed page instead of lines of build/main.tex |
| Why it matters (end goal) | Summary, first two sentences | reworded. The end goal is named as filed |

Citations as filed: Parts I–IV, HLC I/II/III/V, RSS Part I §§8(a), 9, 17 and SFP §§2–7 are carried at their README ids (Conventions table). EntropyAndSourceCoding §1.1 and SlopesOfHermitianVectorBundles §1.4 (iii) are carried as comparisons. Mathlib `Countable.exists_injective_nat` and `Function.invFun` are carried.

## Beyond the filed text

- 39 Checks, among them the non-examples "good is weaker than ready", "kernel, not first projection", "weights, not counts", "groups of distinct marks must be disjoint", "price clause for marks only", "fineness is needed", "budget per step is standard" and "the budget is a field".
- Conventions with witnesses (hurdle, leakage direction, discount, rebate sign, involution) and a "Formal statements" convention.
- The Mathlib declaration `Function.leftInverse_invFun` (4.12(a)).
- The consumer ExistenceOfInitialSquares, read from its filed text.
- The explicit statement of the raw-plan identification in 3.6(b), already in the filed route.

## Doubts about the filed text

- **§2(c), "pane_ω(u)".** The triage (its C5) calls this a typo for pane_ω(y). The library's Batch.pane_le (KL/Edge.lean) has u as a second ready batch on the same register a, so it is not a typo. The README keeps u as filed: "for ready batches x and u on a".
- **No other doubt.** The named development was opened where the filed statuses point: the Kiln files, Finish.lean and Particle/Ready.lean. No statement was found false. The T2 sections rely on the library's internality steps, which the routes name but do not write out, as filed.
