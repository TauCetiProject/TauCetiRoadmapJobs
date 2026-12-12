# Review of ReedyCategories (pull request #5440 at 928ca29)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ReedyCategories/`
**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the review of `928ca29`, which accepted it, and this round read the pull request's title and description against the head; no finding. The five bullets on ReedyCategories are each true of the head, but the list leaves out three changes against the folder approved in #4661: one small correction, not blocking, and no format note. One fact about the main source is left for the human reviewers, as before.

## C01 — The description's list of differences from the folder approved in #4661 leaves out three changes

A reader who compares this folder with the one approved in #4661 finds three changes of the README that the list beginning "`ModelCategoryTheory/ReedyCategories` differs from the approved state of #4661 in the following ways" does not name, while the paragraphs on the other Parts close with "No other statement of the README changes". Comparing the folder at this head with the approved one (102 lines added, 45 removed):

- §2.3.3 now opens "for an accessible weak factorization system on a locally presentable `M` and a small category `B`". The fourth bullet reports the passage from a groupoid to any small category, but not that the two hypotheses on `M` and its weak factorization system are now written out (the approved text named none; they are those under which §2.2.1 gives the projective and injective systems the statement speaks of).
- The *Needs:* line of §2.2.1 and the contract "From … Part WeakFactorizationSystems" add §1.1.3 and §3.2.3 of that Part (weak factorization systems, and accessible ones, on products of categories).
- "Scope and ownership" has a new paragraph: GeneralizedCohomology §G2.11 plans Reedy model structures and latching and matching objects for Mathlib's `ReedyStructure` and Bergner-type diagrams, which are instances of §4.1.3 and §3.2.1. The paragraph on EnrichedCategories reports the corresponding addition there.

Text that would be right, added to the list: "§2.3.3 writes out its hypotheses, an accessible weak factorization system on a locally presentable category, which are those of §2.2.1. The *Needs* line of §2.2.1 and the contract with Part WeakFactorizationSystems add §1.1.3 and §3.2.3 of that Part. The Scope section records that GeneralizedCohomology §G2.11 plans Reedy model structures and latching and matching objects for strict Reedy categories, which are instances of §4.1.3 and §3.2.1. No other statement of the README changes."

## Previous findings

- none: the review of `928ca29` had no finding, small correction or format note, and reported R01, C01, C02 and N01 of the review before it as repaired; the folder is unchanged since.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3.3 (description bullet 4) | `B` terminal; approved text against head | `B = 1`: `Set × M ⥤ M`, both systems on `Set^{1}` are (injections, surjections), so the statement is §2.3.2. Head adds "accessible … locally presentable `M`" = hypotheses of §2.2.1 | bullet true; hypotheses unreported | C01 |
| §2.2.1 *Needs:* | head against approved | approved: §3.2.1, §4.2.3, §4.2.4; head: §1.1.3, §3.2.1, §3.2.3, §4.2.3, §4.2.4; `A ⥤ M` right-lifted from the product `∏_{a} M` | sound; unreported | C01 |
| `exists_projectiveReedy_modelCategory`, `exists_injectiveReedy_modelCategory` (bullet 5) | written-out hypothesis against `IsAccessibleModel` of Part ModelCategories on main | three fields there: `IsLocallyPresentable.{w}`, accessible middle functor for (cofibrations, trivial fibrations), for (trivial cofibrations, fibrations); head has the same three, same universe `w` | equal; bullet true | none |
| Description bullets 1–3 | head §2.1.1, §2.1.2, §3.3.3, §4.1.5 | §2.1.1 names `colimitWithWeight`, `mapWeightedColimit`; §2.1.2 states only Fubini and its Leibniz form; §4.1.5 *Needs:* ends with `weightedPresheafIso`; §3.3.3 "coproduct of an identity with the relative latching map … hence a pushout" | each agrees with the head | none |
| "Seven new roadmaps"; index "gains entries 4 to 9 … three bullets" | diff against the base | 15 files added in 7 folders, none on the base; index diff: items 4–9, longer introduction, 3 new Scope bullets | agrees | none |

The rows for the untouched statements stand as in the previous review, of `928ca29`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2.1 | WeakFactorizationSystems §1.1.3 | yes, main | yes | a weak factorization system on a product of categories |
| §2.2.1 | WeakFactorizationSystems §3.2.3 | yes, main | yes | accessible systems stable under small products of categories |

- Description sentences checked against the head: the title, the "What it adds" entry, the family-index sentence and the five ReedyCategories bullets; the live description agrees with the quoted one and is not cut.
- Approved state: the folder at the commit collecting #4661–#4667, against this head: 102 insertions, 45 deletions, read hunk by hunk.
- Library and supplier declarations opened: 1 (`IsAccessibleModel` in `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/Suggested.lean`); `Suggested.lean` has the single import `Mathlib`.
- Cross-roadmap citations resolved: 3 (table above; GeneralizedCohomology §G2.11 exists on main).
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else.
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`.
- Automatic checks: all passed, with one note on the bare `import Mathlib`. The pull request changes nothing outside its seven folders and the family index.

Overlap check: read ModelCategories, WeakFactorizationSystems and the family index on main; Straightening, PresentableInfinityCategories, LimitsAndKanExtensions and CartesianFibrations (#2270) and the folders #5417 touches stand as in the previous review; no change since. Shared objects and owners are unchanged: Reedy model structures, owner this roadmap (GeneralizedCohomology §G2.11's are instances, recorded in Scope); set-weighted colimits as bifunctors, owner this roadmap, built on Tau Ceti's.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round. Largest share Riehl, about 95 of 126 locator numbers. No layer added, removed or reordered: independent, as in the previous review.

Research link: Layer 6 is the generalized Reedy model structure of Berger–Moerdijk 2011 (Thm 1.6), applied there to Γ-spaces and dendroidal objects (Exs 1.8 (b), 2.8). Layers 3 and 5 are Riehl's 2017 cell presentations, after Riehl–Verity 2014. Layer 4 is HTT Prop. A.2.9.19. Rests on the README's references and the four texts read.

## Not verifiable

- The general form of §2.1.2, over an arbitrary small `B`, is not a numbered statement of Riehl (the source gives the case of a set and uses `B = G(n)` in the proof of Cor. 4.21); as in the previous review it was checked by typing both sides.
- The descriptions of #4661 itself were not read: the comparison is with the folder as it was approved there.

## Source issues

- none

## For the human reviewers

- Scope: the source with the largest share of locators (Riehl, *Inductive presentations of generalized Reedy categories*, about 95 of 126) is an unpublished preprint dated 15 February 2017, on the author's page. The main theorems are also in Berger–Moerdijk (Math. Z. 269, 2011) and HTT App. A.2.9, both cited.
