# Review of BreuilKisinModules (pull request #5289 at 26362ff)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `96926fa` (0 lines), so this round read the pull request's title and description against this head. They agree with it: the 41 closures of the title, the 35 new units in 12 suppliers, the 13 consumers, the 28 files changed and every sentence about this roadmap were recomputed from the diff and hold. Accepted: no findings, one small correction (a pointer inside the description that now leads to the wrong note) and no format notes; two bookkeeping points are left for the human reviewers.

## C01 — The description's pointer "(last note below)" for this roadmap's docstring no longer leads to the note on this roadmap

A reader who follows the pointer lands on a note about another roadmap. The "Files changed" paragraph says "the module docstring of BreuilKisinModules' `Suggested.lean`, which declares nothing (last note below)". The note it means, "Two corrections in BreuilKisinModules beyond its citation", is now followed by two further notes ("Locators in AdicCoefficientsAndComparisonsPartII" and "An unlinked anchor in AutomorphicCongruences"), so the last note is the one on AutomorphicCongruences. Writing "(the note on BreuilKisinModules below)" would be right whatever is appended later.

## Previous findings

- The previous review, of `96926fa`, had no findings (R-numbered remarks), no small corrections and no format notes: nothing to account for.

<details><summary>What was checked</summary>

The automatic checks all passed at this head; their one note (the bare `import Mathlib`) is form and is not raised. The dependency check reports no problem, and `Suggested.lean` elaborates with no output. The folder is byte for byte as at `96926fa`, so no passage of it was re-reviewed; the sections it cites in the suppliers this pull request edits (FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.15, R07.4.31, R07.4.41) and PadicHodgeTheory §0.6 were resolved again and are unchanged since `96926fa`. The title and the whole description were read against the head and the counts recomputed from the diff against the merge base: 41 gap declarations removed from 13 consumer READMEs and none introduced, 35 new units present at the head and absent at the merge base, 28 files changed (24 README files and 4 `Suggested.lean` files, as the "Files changed" paragraph lists them), the row and the two notes for this roadmap, and the sentences about the passages changed outside the folder since `96926fa` (DeformationAndDerivedPatchingAlgebra §3.2, LocalGaloisDeformationRings §§0.2 and 0.4 and its Layer 0 dependencies, the five closures in CstConjectureForDaggerVarieties with its new §0.10, LocalGaloisDeformationRingsPartII §§1.1, 4.4, 5.6 and 6.3). The seeded sample and the downstream-use check were not repeated, since no sampled section changed.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.2 via FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.41: `φ(e^{⊗n}) = c_E^n E^{−n} e^{⊗n}`, `c_E ∈ 𝔖^×` | `n = 1, 0, −1`; change of basis `e ↦ be` | `c_E E^{−1}`; `1`; `c_E^{−1}E`, height `≤ 1` and not `≤ 0` as `E` is no unit; `c_E ↦ φ(b)b^{−1}c_E`, still a unit. §R07.4.15 reads `c_E E^{−1}φ(x)` | holds; cited text unchanged since `96926fa` |
| Title: 41 gaps closed | distinct gap tokens per README, merge base against head | removed 5+1+1+7+6+2+8+1+1+1+3+4+1 = 41 in 13 consumers; introduced 0. Description: 32 + 2 + 2 + 5 = 41 | true |
| Description: 35 new units in 12 suppliers | each id or title of the table, at head and at merge base | 11+6+3+3+2+1+2+1+1+3+1+1 = 35; all 35 present at head, none at the merge base | true |
| Description: files changed | name list of the diff | 28 files = 24 README + 4 `Suggested.lean` (ModpRepresentationsOfGL2OverLocalFields, BreuilKisinModules, EnriquesSurfacesAndIntegralNonexistence, CstConjectureForDaggerVarieties), as listed | true |
| Description: note on this roadmap (3.1 closure, pins, declarations) | README lines 431–435, 1253, 1266; manifest; pinned Tau Ceti | manifest: Mathlib `9a422c5`, Tau Ceti `f98bd9c`; `Prism.breuilKisin` and `WittVector.kisinMap` defined at the pin; PadicHodgeTheory §0.6 has the `p`-adic closure | true |
| Description: DeformationAndDerivedPatchingAlgebra names `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` | README line 535; pinned Tau Ceti | theorem present in `RingTheory/RegularLocalRing/ProjectiveDimension.lean`; `globalDimension_le` no longer named | true |

The rows of the previous review for the untouched statements stand as in the previous review, of `96926fa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.41 | yes | yes | no section of the folder changed; resolved again because the supplier is edited by this pull request |
| 3.1 | PadicHodgeTheory §0.6 | yes | yes | on main; closure of the ideal, as 3.1 says |

- Source locators checked against the text: 0 in this round (no passage changed); those of the earlier reviews stand.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.Prism.breuilKisin` (`RingTheory/Prismatic/BreuilKisin/Prism.lean`), `TauCeti.WittVector.kisinMap` (`RingTheory/WittVector/KisinMap.lean`), `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` (`RingTheory/RegularLocalRing/ProjectiveDimension.lean`).
- Cross-roadmap citations resolved at this head: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.15, R07.4.31, R07.4.41; PadicHodgeTheory §0.6. No `gap:` token and no "must provide" line is in the folder.
- Record: 7 layers at the merge base and at the head, none removed, retitled or added; `Suggested.lean` declares nothing at either. Folder change against the merge base: 51 lines (28 insertions, 23 deletions), as at `96926fa`.
- Changes outside the folder: all in the 23 other folders the pull request names as its own; nothing outside `TauCetiRoadmap/`.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` exits 0 with no output. The file declares nothing, so there is no signature to `#check` and nothing for the one-tactic probe.
- Description against the live text: the title and body read are those of the pull request at head `26362ff`; "Every cited roadmap is on `main`" was confirmed for the roadmaps the description names as newly cited.

Overlap check: read PrismaticCohomologyPartIII, CohomologyComparisons, CrystallineRepresentationsAndKisinModules; nothing shared. `Â_st` and its filtration are owned by PadicHodgeTheory §0.6, the twist `𝔖{1}` by FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.15, R07.4.41; this roadmap cites both. One other open pull request changes this roadmap (the marking of core roadmaps); the two heads merge cleanly and the description names it. No open pull request drops an id this roadmap cites. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this and two other open pull requests: the second to merge renumbers its addition and its citations, as the description already says; this roadmap does not cite it.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change); largest share of the locators DuLiu2026; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Kisin's finite `E`-height theorem (Kisin 2006) in all weights through the Breuil–Kisin twist; Layers 5 and 7 are Liu's `(φ, Ĝ)`-classification (Liu 2010) in Du–Liu's prismatic form (2026), the semistable analogue of Bhatt–Scholze (2023); Layer 6 is Liu 2018. Rests on the README Summary and References.

## Not verifiable

- Seeded targets 1.1–7.2: no sampled section changed since the previous reviews; not re-verified in this round.
- Breuil 1997 (cited in 3.1): recorded as uncertified; 3.1 was checked against PadicHodgeTheory §0.6 instead, in the previous review.

## Source issues

- none

## For the human reviewers

- The README no longer declares `gap:bk-twist-frobenius-pole`: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.41, added in this pull request, states it. The board's design plan still lists that gap and `gap:breuil-ast-general-K`; its entries would need closing.
- The supplier's change also corrects existing text of §R07.4.15 (the formula `c_E Eφ(x)` to `c_E E^{−1}φ(x)`, and a step of its torsion proof), beyond appending sections; the description says so, and whether that edit form is admitted is for that folder's review.
