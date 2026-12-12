# Review of InfinityCategoryFoundations (pull request #5273 at 8734bf6)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/InfinityCategoryFoundations/`
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `e854e6b`, and this round read the pull request's title and description against the head. The description agrees with the head in all but one clause: it gives this Part all of Kerodon's chapters 3 and 4, while the head places Prop. 4.9.8.10 and Variant 4.9.8.11 in Part CartesianFibrations. That is one small correction; there is no finding and no format note, and four facts are left for the human reviewers.

## C01 — The description gives this Part all of Kerodon's chapters 3 and 4, but two statements of §4.9.8 are targets of Part CartesianFibrations

The first item of the description reads "**InfinityCategoryFoundations** (the material of Kerodon, chapters 3 and 4, with what they use from chapters 1 and 2)". At this head the README's Layer 14 says that Kerodon, Prop. 4.9.8.10 (tag 05PE) and Variant 4.9.8.11 (tag 05PF) "are targets of Part CartesianFibrations §7.5" (README line 12538), its "Scope and ownership" says the same, and the family index writes "chapters 3 and 4 except Prop. 4.9.8.10 and Variant 4.9.8.11". The description's second item names Prop. 4.9.8.10 under CartesianFibrations but not the Variant, so a reader of the description would look for Variant 4.9.8.11 in this Part and not find it.

The item would read "(the material of Kerodon, chapters 3 and 4 except Prop. 4.9.8.10 and Variant 4.9.8.11, with what they use from chapters 1 and 2)", and the second item "… and Prop. 4.9.8.10 and Variant 4.9.8.11".

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding; its one small correction is accounted for here.

- C01 — not repaired: deferred (D01)

## Verified sound

| Statement | Instances tried | Value on one side | Value on the other | Result / change |
|---|---|---|---|---|
| §12.3.1 (2) ⇒ (1), cited by the GeneralizedCohomology §2.11 paragraph and the description; Lean `isCategoricalEquivalence_of_isFullyFaithful_of_isEssentiallySurjective` | `Δ[0] → N(J)`, J the walking isomorphism | mapping spaces point → contractible; vertex 1 isomorphic to 0: fully faithful and essentially surjective | `N(J)` contractible Kan complex: an equivalence | Agrees |
| same | `{0} ⊆ Δ[1]` | fully faithful (point → point); no equivalence edge ends at 1: not essentially surjective | homotopy categories `[0]`, `[1]` not equivalent | Agrees; essential surjectivity needed |
| same | `Δ[0] ⊔ Δ[0] → Δ[0]` | essentially surjective; `Hom(a, b) = ∅ → point`: not fully faithful | `π₀` of cores: 2 against 1, not an equivalence | Agrees; Lean carries both hypotheses on `SSet.QCat` objects |
| Description, layer list of item 1 | 14 clauses against the 14 `## Layer` headings | 14 clauses, in order | Layers 1–14, same subjects | Agrees |
| Description, "this PR touches one file" outside the family | diff against the base outside `TauCetiRoadmap/InfinityCategoryTheory/` | 1 file | `TauCetiRoadmap/GeneralizedCohomology/README.md` | Agrees |
| Description, chapters 3 and 4 | Prop. 4.9.8.10, Variant 4.9.8.11 | description: in this Part's range | head: Part CartesianFibrations §7.5.8, §7.5.9 | C01 |

The diff changes no statement of this folder; the rows of the previous review, of `e854e6b`, stand for the untouched statements.

- Changed lines in the folder since `e854e6b`: 0. No section changed, so no table of supplier citations is due; the citation leads that resolve nowhere are the three placeholder strings `§X.Y` of the supplier contracts' explanatory sentences and proposed Lean names declared in `Suggested.lean` or written as targets, as before.
- Files changed outside the folder since `e854e6b`: the family index (the Straightening entry only), `GeneralizedCohomology/README.md` (the §2.11 paragraph and two Scope sentences), Straightening's two files. Their citations of this Part resolve: Straightening 45 section ids, GeneralizedCohomology 17, CartesianFibrations 63, none missing; every section they cite lies in the lists of "Downstream consumers"; the eleven Kerodon tags Straightening's new text attaches to sections of this Part (01LD, 01LE, 01LG, 022G, 00V5, 01NV, 01F3, 01G3, 01G6, 018F, 01JX) occur in the sections named.
- Description against the head, sentence by sentence: the family index and three members (true); planned members 4 to 7 named by the index, no directories (true); the GeneralizedCohomology §2.11 paragraph, its boundary sentence "the routes of this item below do not rest on it, and the family is not a supplier of this roadmap", and the two pointers in its Scope (present); this Part's Scope names GeneralizedCohomology §2.11 with ten shared statements, each with its formulation (present); "the layer's introduction states the chain" (Layer 3: "The dependency chain fixes the four sections and their order"); #2270 is open and adds the same three folders. Title unchanged and equal to the README's title. The live description equals the quoted one (head `8734bf6`).
- Automatic checks: all pass at this head. Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (23 theorems); the file is unchanged.
- Seeded sample: none of the fifteen targets lies in a changed passage; no source locator was read again.
- No layer added, removed or reordered: the arrangement was not compared again.

Overlap check: read GeneralizedCohomology (§2.1, §2.11) on main and at this head, ModelCategories and WeakFactorizationSystems on main, KanQuillen (#5440), LimitsAndKanExtensions and CartesianFibrations of #2270, AdjointFunctorsAndLocalizations (#5464) by its listing only. Owners as in the previous review: the Joyal, covariant and contravariant structures and `Path ⊣ N^hc` are planned by GeneralizedCohomology §2.11, which this pull request makes cite this Part, with the boundary stated in both; the Kan–Quillen structure, `Ex^∞`, connectivity: KanQuillen, cited; the three folders of #2270 of the same names are the ones the description says this pull request replaces. No second copy on main.

Source independence: changed passages only; the folder has none, so 0 passages compared with 0 sources. Largest share Kerodon, 1,867 of about 2,630 locators, as in the previous review; contents not compared again, the diff changing no layer.

Research link: the headlines are the foundations of quasicategory theory of Joyal and Lurie (Lurie, *Higher Topos Theory*, 2009, Chapters 1–2, §5.4.1; Cisinski, *Higher Categories and Homotopical Algebra*, 2019, Chapters 3–5; Dugger–Spivak, 2011), prerequisites of Parts CartesianFibrations and Straightening and of GeneralizedCohomology §2.11; from the README's References and the texts read.

## Not verifiable

- Whether #4660–#4667 were merged or closed: only their absence from the open roadmap pull requests and the title of #5440 were read.
- The folder's sections were not read again; they stand as the review of `e854e6b` left them.

## Source issues

- none

## For the human reviewers

- **Licence.** About 71% of the locators (1,867 of about 2,630) are to Kerodon (kerodon.net, PDF of 2026-06-25), an online text under revision and not a refereed publication; its reuse licence was not read.
- **Scope.** §1.1–§1.3 are the complements of Kerodon §3.1–§3.3 one to one, and §14.0–§14.4 follow Kerodon §4.9.1–§4.9.8 in order; the needs lines force both orders; no run of layers matches Kerodon's sections.
- **Scope.** This Part cites GeneralizedCohomology §2.1 as a supplier, and this pull request makes GeneralizedCohomology §2.11 (on main) cite this Part for the Joyal structure and `Path ⊣ N^hc`, as a boundary and not as a supplier; the dependency check reports no cycle.
- **Scope.** Pull request #2270 adds the same three folders with other texts and its head conflicts with this one in both files of this folder; the description of #5273 says #2270 is to be rebased on it or closed.
