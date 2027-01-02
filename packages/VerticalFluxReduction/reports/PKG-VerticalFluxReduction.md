# PKG-VerticalFluxReduction: report

## What was delivered

- `packages/VerticalFluxReduction/README.md`: the accepted design written out in TauCetiRoadmap form (Summary, How to read the build, Conventions, Layers 0–5, Downstream consumers, Scope and ownership, Exact supplier contracts, References). Every section, Check and comparison of the design stays. The design's 49 Checks become 50: one Check was added to 0.14.
- `packages/VerticalFluxReduction/Suggested.lean`: the acceptance test. It states the lattice form 0.14 in four theorems; the module docstring names the headlines that cannot be stated at the pins.
- `packages/VerticalFluxReduction/metadata.toml`: `topic = "math.RA"`, `core = true`. The roadmap builds lattices of subobjects with valuations, integer matrices acting on powers, and the submodule-calculus comparison, so it is algebra; the comparison roadmaps DimensionModulesAndDefinableSubspaces and ContinuousRankLatticesAndFiltrationsPartIII are `math.RA` too.
- `packages/VerticalFluxReduction/sources.toml`: the three existing entries are unchanged. One entry was added, `Loc10`, through the sources service (arXiv 1005.5155v1, certified, open repository), cited at 0.14.
- `packages/VerticalFluxReduction/additions.json`: one record. The plan's only `gaps` entry, `length-functions-on-strict-calculi`, is realised as section 0.15 of this roadmap. Its supplier DimensionModulesAndDefinableSubspaces is still an open pull request (#7645, read at 0d7b62c), not on main, so no unit is written under `additions/` and the record names `VerticalFluxReduction` as supplier.
- `design/plan.json` is unchanged; no `gaps` entry is removed. The additions check `additions.package_problems(pkg, "VerticalFluxReduction", plan, content/TauCetiRoadmap)` returns `[]`.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| The strictification theorem: every plate on an object of a length category at a scale has a strictification | 3.7(c), proved in 5.13(c) | Not statable at the pins. It needs the bounded universe, transfer, probes and legality (HyperfiniteLengthCategories), scales and R_D (HyperfiniteLengthCategoriesPartII), length categories at a scale with signatures, zones, cuts and hyperfinite products (HyperfiniteLengthCategoriesPartIII), and powers (ExtractionOfGaussianFlags). |
| What a strictification identifies, for tight cuts and zones | 3.7(d) | Not statable, for the same reasons. |
| The same, in lattice form: a meet-preserving map carrying a modular ℓ to a modular, strictly increasing w keeps joins, and φ(a) ≤ φ(b) iff ℓ(a ⊓ b) = ℓ(a) | 0.14 | **Stated** as `meetMap_le_iff` (b), `meetMap_map_sup` (c), `meetMap_eq_iff` (d) and `exists_latticeHom_ker_iff` (e). |
| The prices of a plate form a motor whose model is a strictification | 4.12, 5.13(c) | Not statable. Besides the carriers above it needs the alphabets, budgets, markets, layouts, motors, cards and model of GlobalAndLocalRegistersPartII. |
| Integer actions: scalar(X, ·) is a ring homomorphism, and matrices act on powers | 1.1 | Not statable. It needs moderate hyperintegers at a scale, hyperfinite sums and the maps of a length category. |

0.15 is not a headline. Its carriers, the strict calculi of DimensionModulesAndDefinableSubspaces, are in neither pinned library, and the docstring says so.

## Review notes applied (REV-DESIGN: C01–C09, N01–N03)

- **C01.** 0.14(e) now cites Mathlib `LatticeCon.ker` (and `LatticeHom`, `InfHom`, `StrictMono`) on its *Needs:* line and under "From Mathlib". It also says that Mathlib has no lattice structure on the quotient by a lattice congruence, and that 0.14(e) constructs it through the bijection with the sublattice φ(L).
- **C02.** The Conventions paragraph "Formal statements" now plans 0.14 alone for the Lean file. It names 2.4, 2.5 and the rest of Layers 1–5 as README targets that need carriers absent at the pins. The finite-dimensional forms stay as Comparison paragraphs.
- **C03.** The route of 2.5(c) now derives down = down_t for the presentation (inc, proj): up(down W) = t.lo ⊔ (t.hi ⊓ W) = up_t(down_t W) by HyperfiniteLengthCategoriesPartVI §4.14(a), and up_t is injective.
- **C04.** The later parts' section numbers are now given in the family's form. Scope and ownership names VerticalFluxReductionPartII §3(b), §8, §1(a), §2 and §3(a), VerticalFluxReductionPartIII §18, ExtractionOfGaussianFlags §2.8, and ExtractionOfGaussianFlagsPartVI §17 for the proof. Downstream consumers names Part III §18 and Part II §3(b). Each is written as "the section the family cites as §N of …", because none of those parts has a README.
- **C05.** 5.13(c) now reads "with no hypothesis beyond the data (D ≤ G, C, X, p)". The filed sentence on class arguments, reworded, is restored under Conventions, Statuses.
- **C06.** 0.15, Scope and ownership: "belongs in Layer 4 of DimensionModulesAndDefinableSubspaces, as a section after its §4.6". The plan's `section` string still says "as clause (f)"; the plan is not edited.
- **C07.** The hedging sentence on GlobalAndLocalRegistersPartII's numbering is deleted. Its twelve cited ids are those its filed numbering and triage (C1) fix, minor id = filed §N, and they were re-read against its filed text: §§1–3 in Layer 1, §§4–7 in Layer 2, §§10–13 in Layer 4, §14 in Layer 5.
- **C08.** The Check "Separation needs disjoint regions" of 4.11 now says "differs from 2·price(g) when price(g) > 0" and adds the case g = ⊥.
- **C09.** A sentence now heads 4.10: guards are admissible, expressions good and offsets moderate in 4.10 and 4.11, so claims are safe (GlobalAndLocalRegistersPartII §1.3(b), whose filed (b) defines safe as sensed sensor, moderate offset, good expression). GlobalAndLocalRegistersPartII 1.3 was added to 4.10's *Needs:* and Dependencies.
- **N01.** "(used by this Check only)" now follows the citations that Checks make outside their section's needs: 0.15 (DimensionModulesAndDefinableSubspaces §4.6, Checks), 2.3 (HyperfiniteLengthCategoriesPartIII §2.22(c)), 4.8 (4.9(b)), 4.9 (4.12), 4.10 (5.13(b), 4.11(b)) and 5.13 (HyperfiniteLengthCategoriesPartIII §2.7(b)).
- **N02.** The Comparison of 2.4 now reads "follow from … (the modular law) and … (rank–nullity)".
- **N03.** The isotone-valuation terminology moved out of 0.14(a) into 0.14's Comparison paragraph.
- **The review's questions.** The Comparison of 0.15 now says that with a least and a greatest subspace and Γ = ℝ, DimensionModulesAndDefinableSubspaces §5.1 makes the subspaces a submodule system to which RealisationOfMatrixRankFunctionals §5.1 applies, and why 0.15 is wider. The second question (0.14 against the planned ExtractionOfGaussianFlagsPartIV §12 addition) is left as the design has it: one statement needs φ, the other only ℓ, and 3.7's Classification is the only link.

## Other changes from the design

- **0.14, per-clause hypotheses.** 0.14 now says which hypotheses each clause uses: (a) and (b) need only meets, w∘φ = ℓ and strict increase of w; (d) adds the modularity of ℓ; (c) and (e) add the modularity of w as well. The Lean signatures follow this. A new Check, "Modularity of w is needed for (c), not for (b)", is the negative control. Its values came from the brute-force search below and were recomputed by hand.
- **Classical citation (brief: classical mathematics is cited to the classical literature).** 0.14 now cites Loc10, Definition 3 (p. 3), for valuation, isotone and positive valuation on a lattice. That is the classical text ContinuousRankLatticesAndFiltrationsPartIII also cites; I read the page. No other fact needed a new citation: rank–nullity, the modular law and the correspondence theorem are cited to pinned Mathlib declarations, and the rank pseudometric to ContinuousRankLatticesAndFiltrationsPartIII §2.2. The only texts besides Loc10 are the collection's three, and the design report already lists the statements new with them.
- **Citation form for board-only suppliers.** On *Needs:* lines and in Dependencies paragraphs, the six suppliers that exist only on the board are cited in the bare form, `Name 2.5, Name 3.6 and Name 4.11`, with the name repeated before every id. Those six are HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartVI, ExtractionOfGaussianFlags and GlobalAndLocalRegistersPartII. Prose citations keep §, and the Conventions say how those lines are written. Evidence:
  - the signed form of the design gives 116 `UNRESOLVED: … no roadmap has that name` lines against content main 388f2c8; the bare form gives 0;
  - the dependency check reads the bare form for the suppliers that are in the merge order: 807 edges for the final README, against 800 for the design README in the same session, with 0 problems either way (the roadmap count, 153 to 155, moved with the open-pull-request index between runs);
  - DimensionModulesAndDefinableSubspaces and ContinuousRankLatticesAndFiltrationsPartIII are open pull requests, and the section check reads them at their heads, so they keep their signs.
  This is the board's precedent: HyperfiniteLengthCategoriesPartIII's own design writes `HyperfiniteLengthCategories 3.8` on its *Needs:* lines.
- The Summary's neighbour sentence and one opening clause were reworded so that no section id or locator appears there. The vague consumer bullet "Through 0.15, every later use …" is dropped: RestrictionToSynchronizedIntervalsPartIII's filed text, re-read, names no clause on length functions.

## What the README could not support

- **GlobalAndLocalRegistersPartII has no README** on main, in an open pull request or on the board: it has a filed text and a triage only. It is also **not in the merge order** (`ORDER.txt` and the board's origin/main ORDER), and the dependency check ignores names it does not know.
  - The accepted design takes the markets, motors, cards and the model of a motor from it, and the package does not re-plan them.
  - Its twelve cited ids follow its filed numbering (C07 above). Its filed text names no VerticalFluxReduction section, so no cycle arises.
  - When its design is accepted and inserted, this roadmap must come after it; the worker's `moved:` rule does that.
  - Until then the section check cannot verify these ids, and a reviewer should treat them as expectations fixed by GlobalAndLocalRegistersPartII's triage (C1).
- The other five board-only suppliers have accepted board designs, and every cited id exists there:
  - HyperfiniteLengthCategories and its Parts II, III and VI, read in `packages/*/design/README.md` on board main;
  - ExtractionOfGaussianFlags, accepted 2026-12-26 at 282919d. Its §1.1(a)–(d) and §2.4(a) state what 1.1, 1.2, 2.5 and 3.7 use; its §1.1(b) has matrix(m) : ΠA → ΠB with m(j, i) : A_i → B_j, so rows index the target, as act here.
- The filed "addition after ContinuousRankLatticesAndFiltrationsPartIII §3.3 written in ExtractionOfGaussianFlagsPartIV §12" has no text yet: ExtractionOfGaussianFlagsPartIV has a triage only. It is a comparison in 3.7(d) and stays in prose.

## Notions moved down from later roadmaps

None.

## Duplication sweep and ownership

These searches covered roadmaps on main, the open roadmap pull requests at their heads (531 in the index of 2026-12-26T13:32:33Z) and the pinned libraries, by object:

- `roadmaps grep` for "strictification of (a|the|every) plate", "meet-preserving map", "keeps meets … keeps joins", "split … ℓ(A ∩ ker t)": no match. "LatticeCon" matched only "Rank24LatticeConstructions", another object. "length function" matched the Lyndon length functions of FreeGroupsAndLimitGroups Layer 9 (another object) and RealisationOfMatrixRankFunctionals §5.1. The latter is the real-valued counterpart on submodule systems, compared in 0.15 and not restated.
- ContinuousRankLatticesAndFiltrationsPartIII §3.3(d) is the closest statement to 0.14. It assumes φ monotone, real values and a metric-lattice target, and it keeps ⊔ only when φ already does; 0.14 derives that from meets in any Γ, and the Comparison says so.
- Pinned Mathlib has `LatticeCon.ker` (Order/Lattice/Congruence.lean, line 115), now cited (C01), but no quotient lattice. No other statement of Layers 0–5 is in Mathlib.
- Pinned Tau Ceti: grep for `InfHom`, `LatticeCon`, `IsIsotoneValuation`, `IsPositiveValuation`, `rankDist` finds only `…InfHomeomorph…` names and integral-lattice files, other objects. There is no plate, strictification or length function, so nothing is removed.
- `roadmaps overlaps VerticalFluxReduction`: no pull request changes this roadmap, no cited id is dropped, and no second copy exists.
- No declaration of `Suggested.lean` uses the fully qualified name of a declaration in another roadmap. All four are in `TauCetiRoadmap.VerticalFluxReduction`, and none is an OAI26lib name.

**Removals:** none.

## Adversarial pass (statements written or changed by the package)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.14(b) with meets, strict w and w∘φ = ℓ only (no modularity) | brute force: L, M among {pt, chain2, chain3, B2, N5, M3, the lattice 0 < x, y < u < 1}, every strictly increasing w : M → {0..5} and every meet-preserving φ; ℓ = w∘φ | 134,042 maps, all pairs (a, b): [φ(a) ≤ φ(b)] = [ℓ(a ⊓ b) = ℓ(a)] in every case | holds; modularity not needed | per-clause sentence; Lean `meetMap_le_iff` without modularity |
| 0.14(d) with ℓ modular, w strict, without w modular | same search, restricted to ℓ modular | [φ(a) = φ(b)] = [2ℓ(a ⊔ b) − ℓ(a) − ℓ(b) = 0] = [rd = 0]: 0 failures | holds | Lean `meetMap_eq_iff` without w modular |
| 0.14(c) with and without w modular | same search | with w modular: 0 failures; without: 64 failures, e.g. B2 → (0 < x, y < u < 1), w = 0, 2, 2, 3, 4, ℓ = 0, 2, 2, 4: w(u) + w(0) = 3 ≠ 4 = w(x) + w(y), φ(a ⊔ b) = 1 ≠ u | w modular is needed | Check added |
| 0.14(e) kernel | pentagon of the Checks; Γ = ℤ × ℤ lex chain 0 < a < b with ℓ = (0,0), (0,1), (1,0), φ = id | pentagon classes {0}, {a, c}, {b}, {1}: (d) gives rd(a, c) = 1 − 1 = 0, rd(a, b) = 2 − 0 = 2; chain: rd(a, b) = (1, −1) ≠ 0, so the kernel is trivial | holds | none |
| 0.14 degenerate | L = pt; M = pt; Γ = 0 | φ constant, rd = 0, one class; Γ = 0 forces w constant, so M has no strict pair and φ(L) is one point | holds | none |
| Lean signatures (context) | `#check @…` of the four theorems on a scratch copy | elaborated types carry exactly the binders of the README clause, none from a `variable` block (the file has none) | agree | `meetMap_eq_iff`: modularity of w dropped, as (d) states |
| 2.5(c) down = down_t (route added) | t = (ℓ, P) in K³ with a line ℓ in a plane P; W = a line m ⊄ P; W = P | up(down m) = ℓ ⊔ (P ⊓ m) = ℓ and up_t(down_t m) = (m ⊓ P) ⊔ ℓ = ℓ; W = P: P both sides | agree | route |
| 4.10/4.11 head sentence (C09) | claim ⟨eye A, d, x⟩ of 4.10(d) at d moderate, x good | eye(A) = (0, 0) is valid (4.8(b)), hence sensed, so the claim is safe in the sense of GlobalAndLocalRegistersPartII §1.3(b) (filed (b): sensed, d moderate, x good) | consistent | sentence; Needs |
| 4.11 Check (C08) | g = ⊥ on U and on Uᶜ; g with price(g) = 1 | 0 = 2·0; 1 ≠ 2 | Check now exact | Check reworded |
| 0.15 placement sentence (C06) | DimensionModulesAndDefinableSubspaces Layer 4 at #7645: last unit §4.6, then Examples and Dependencies | a new unit there is a section after §4.6; §4.6(b) is val₀ rank–nullity, of which 0.15 is the second-function form | consistent | wording |
| 0.15 Comparison (review question) | DimensionModulesAndDefinableSubspaces §5.1 (needs ⊥ and ⊤: its Layer 5 title), RealisationOfMatrixRankFunctionals §5.1 (systems, real values: ℓ(0) = 0, ℓ(A ⊕ B), (P6) identity) | with ⊥₁ only, or with Γ = ℤ × ℤ lex, the hypotheses of that section fail | 0.15 is wider; "not applied" stays | wording |
| 0.15 first Check | field calculus of K, ℓ = dim + 5·#ι, A = K in arity one, t = 1 | ℓ(A ∩ ker 1) = ℓ(⊥₁) = 0 + 5 = 5, ℓ(1A) = 6: 5 + 6 = 11 ≠ 6 | split fails, (P6) holds by DimensionModulesAndDefinableSubspaces §4.6 Checks | citation marked (N01) |
| 5.13(c) wording (C05) | OAI26lib ER/HX/Plate.lean `Plate.Theorem` | quantifies over D, G, kx, C, h, X, p alone (design review's reading) | consistent | wording |
| Conventions, Statuses (filed sentence) | filed Scope: "no deep term occurs; the only class arguments are … smallness and testability" | reworded, same claims | consistent | restored |

The other statements are the design's, unchanged, and the design's adversarial table (reports/DESIGN-VerticalFluxReduction.md) covers them. I re-read the Checks of 0.14, 0.15, 2.3, 4.10 and 5.13 against their sections. The pentagon values are 2·1 − 1 − 1 = 0 and 2·2 − 1 − 1 = 2. For "Strict increase of w is needed", w(u) + w(0) = 2 = 1 + 1 and φ(a ⊔ b) = 1 ≠ u. The "dim²" Check gives 1 + 1 ≠ 4. In the non-archimedean Check, codim(ℓ₁ ⊓ ℓ₂) = 2c = c + c. In the 2.3 Check, the identity of K descends (K, K, 0) → (K, K, K) but not back, since den K is not carried into 0. In the first Check of 4.10, scope(⊥, x) = X^A when the scan is the identity.

## Elaboration

`lake env lean packages/VerticalFluxReduction/Suggested.lean`, run from the content checkout on the final file, gives exactly **4 warnings**, all `declaration uses 'sorry'` (lines 52, 61, 74, 85), and no other message. The header is `module`, then `public import Mathlib.Order.Lattice.Congruence` and `public import Mathlib.Algebra.Order.Group.Defs`. The file has no `set_option`, no sorry'd data and no `example`.

Binder check: a scratch copy with `#check @TauCetiRoadmap.VerticalFluxReduction.<name>` for all four declarations was elaborated once. Each elaborated type matches its README clause: types, instance binders, hypotheses and conclusion, with no stray `variable`. One change followed: `meetMap_eq_iff` lost the modularity of w, to match 0.14(d). Library names: all 25 Mathlib names that the README backticks elaborate under `#check @…` with `import Mathlib` at the pin.

## Dependency check

```
depcheck: 154 roadmaps, 807 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. VerticalFluxReduction is at line 627 of the merge order, after ExtractionOfGaussianFlags (626), GlobalAndLocalRegisters (625) and the HyperfiniteLengthCategories parts (527–533). GlobalAndLocalRegistersPartII is not in the order; see above.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate

The full gate ran, on the final files, on a shared scratch clone of content at 388f2c8 with the folder `TauCetiRoadmap/VerticalFluxReduction` (README, Suggested.lean, metadata.toml) committed, using `gate --base 388f2c8… --order ORDER.txt clone VerticalFluxReduction`. Every check was 0 and the result was OK: set_option, blob, latex, tex, prnum, sorry-data, sorry-examples, residue, private-paths, imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped, readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids, depcheck, gaps, metadata, stray-files, dirty, outside-folder, source-material, section-needs and section-check.

`roadmaps resolve` lists only the six board-only family suppliers as found nowhere, which is expected. It reports no Lean name.

## Sources

- Read: Loc10, Definition 3 on printed p. 3 (Loc10 lines 128–136; the page number is at line 152). The design report records the readings of OAI26TSF, OAI26BSD and OAI26lib; no new locator into them was added.
- `sources.toml`: Loc10 added by the service (`certified`, `open-repository`, sha256 76895db2…), with locator "Definition 3 (p. 3)" and `cited_for = ["0.14"]`.
- `needs-references.toml`: not written. No text is missing.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Scope (parts, headline, statuses of the parts) | Summary; Scope and ownership; Downstream consumers | reworded. The end goal as filed opens the Summary. The later parts' section numbers (Part II §§1(a), 2, 3(a), 3(b), 8; Part III §18; ExtractionOfGaussianFlags §8 → §2.8; ExtractionOfGaussianFlagsPartVI §17) are now carried (C04). |
| Statuses | Conventions, Statuses | reworded. T1 and "proved in the collection's Lean development" as filed; the sentence on deep terms and class arguments restored (C05). |
| Owned elsewhere and not restated | Conventions (family's suppliers, notation); Scope and ownership; Exact supplier contracts | reworded; the family ids follow each supplier's heading ids. |
| Notation | Conventions | reworded |
| §1 (a)–(d), Route, Classification | 1.1 | reworded; statuses as filed |
| §2 (a)–(c) | 1.2 | reworded |
| §3 | 2.3 | reworded |
| §4 (a)–(c) | 2.4 | reworded. (c) for every internal strict total order, the filed `WellOrderingRel` order kept as "in particular" (design). "CRLF-III §2.2 with the addition written in HLC-III §8" follows that addition to HyperfiniteLengthCategoriesPartIII §0.21. |
| §5 (a)–(d) | 2.5 | reworded. (c): the route now also shows down = down_t (C03). |
| §6 (a)–(c) | 2.6 | reworded |
| §7 (a)–(c) | 3.7(a)–(c) | reworded |
| §7 (d), Check, Dictionary, Manuscript | 3.7(d) and its paragraphs | reworded. (d) is routed through 0.14, with the filed direct route kept; the comparisons are off the *Needs:* line; manuscript lines replaced by printed numbers and pages. |
| §8 (a)–(d) | 4.8 | reworded |
| §9 (a)–(c) | 4.9 | reworded |
| §10 (a)–(d) and its remark | 4.10 | reworded. The head sentence on admissible guards and safe claims is added (C09). |
| §10, the addition "Length functions" to DimensionModulesAndDefinableSubspaces §4.6 (f) | 0.15 | moved: that roadmap is an open pull request, not on main. The statement and route are as filed; it says it belongs in that roadmap's Layer 4 as a section after §4.6 (C06). |
| §11 (a)–(c) | 4.11 | reworded; one Check made exact (C08) |
| §12 | 4.12 | reworded |
| §13 (a)–(c) | 5.13 | reworded. (b) for every internal injective choice of stores, the filed choice kept; (c) pass by existence; "no class argument" glossed (C05). |
| Why it matters for the library | Summary; Downstream consumers | reworded |
| Known sources | References; sources.toml | same keys; Loc10 added for classical terminology |

No filed statement is NOT CARRIED. No row is `corrected:`, since no repair report exists for this package.

## Beyond the filed text

- Layer 0: 0.14 (from the design) with its per-clause hypotheses, the Mathlib kernel congruence and the construction of the quotient lattice, plus the new Check "Modularity of w is needed for (c), not for (b)".
- The four Lean theorems of `Suggested.lean`.
- The general order of 2.4(c) and the general store choice of 5.13(b), each with the filed instance kept (design).
- The Checks of the design and the one above; the comparisons with Mathlib in 2.4 and 2.5; the comparison of 0.15 with DimensionModulesAndDefinableSubspaces §5.1 and RealisationOfMatrixRankFunctionals §5.1. The comparisons of 1.1 are as filed.
- The Loc10 citation; the Conventions' matrix witness; the downstream consumers and supplier contracts.

## Doubts about the filed text

- No filed statement is believed false. The adversarial passes of the design and of this package found no counterexample.
- The filed "addition after that section written in ExtractionOfGaussianFlagsPartIV §12" names a text that does not exist yet. It is a comparison and is carried as filed.
- GlobalAndLocalRegistersPartII, which the filed text cites for §§1–6, 10 and 12–14, has no design. Its ids are carried in its filed numbering, and the merge order does not list it yet.

## Untrusted text

No passage of the filed text, the supplier texts, the review or the sources asked for anything outside the job.
