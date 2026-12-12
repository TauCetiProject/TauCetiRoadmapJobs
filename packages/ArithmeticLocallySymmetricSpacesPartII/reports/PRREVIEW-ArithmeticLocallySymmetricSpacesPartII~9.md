# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at d686040)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `21ea728`, so this round reads the pull request's title and description, which did change, against this head. There is no finding, no small correction and no format note: accepted. The title's count, the description's counts and every sentence about this folder agree with the head. Nothing is left for a human to decide.

## Previous findings

- none: the previous report had no finding, no small correction and no format note, and the folder is the same, line for line, as the head it read.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| NoncommutativeAndEquivariantIwasawa §1.15 (skew rank), as the description's table gives it to this roadmap | R = ℤ, M = ℤ² ⊕ ℤ/2; M = ℤ/2; M = R^a | rank 2 = 2 + 0 on the split sequence; rank 0 and every element killed by 2; rank a | the four properties §§1.3, 2.1, 3.4 use hold | none |
| NoncommutativeAndEquivariantIwasawa §0.19 named case, as the description's table and note give it | p = 3, m = 1: trivial module ℚ_p; A itself | grade 3, δ = 0, dimension 1; grade 0, δ = 3, dimension ∞ | both directions agree; L_G = p·sl₂(ℤ_p), exponent n = 0, H = G | none |
| Title: "Close 34 declared supplier gaps" | pairs (consumer README, gap slug) at the merge base and at this head | 34 pairs removed, none added: 1 + 2 + 13 + 3 + 1 + 4 + 8 + 2 over 8 consumers; 33 distinct slugs leave the repository | agrees with the title and with "Citations in 8 consumer roadmaps" | none |
| Description: "24 of the new units, 3 of sections that `main` already had, 1 … in the pinned Tau Ceti, and 6 … consumers now state themselves" | the 34 slugs sorted by where the description sends each | 6 (three of CompletedCohomologyAndLocalGlobalCompatibilityPartII, one of EllipticCurveModularityPartII, two of IntegralIwasawaTheoryPartII) + 1 + 3 + 24 = 34 | agrees | none |

The rows for the statements of this folder stand as in the previous review, of `21ea728`; the diff changes none.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§1.3, 2.1, 3.4 | NoncommutativeAndEquivariantIwasawa §1.15 | yes, added by this pull request | yes | left noetherian domain, finitely generated left modules: finite, additive, zero exactly on torsion, a on R^a; unchanged since `21ea728` |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes | the named case is this G and A; unchanged since `21ea728` |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | as in the previous review |

- Folder against the previous head: 0 changed lines in `README.md` and `Suggested.lean`; the supplier NoncommutativeAndEquivariantIwasawa is also unchanged since `21ea728`. Of the seeded sample no target falls in a changed passage, and the README flags no locator as unverified.
- Pull-request text against this head: the title's 34; "31 new units in 15 supplier roadmaps" (15 table rows summing to 31, and 31 new unit headings in those 15 READMEs between the merge base and the head); "README files (23) and four Lean files" (the diff has 23 READMEs, 15 suppliers and 8 consumers, and the four `Suggested.lean` files the description names); the table of 14 declarations that stay; "8 more declarations … seven keep their token" (4 + 2 + 1 + 1); the row giving §§0.19 and 1.15 to this roadmap; the note that §0.19 takes the open uniform subgroup and Lemma 10.13 from Ardakov–Wadsley. All hold.
- Supplier sections read at this head: NoncommutativeAndEquivariantIwasawa §0.19 (definition, theorem, source line, proof steps 1–5, needs) and §1.15 (definition and its five properties), with its consumer line naming §§1.3, 2.1, 3.4 and §2.7 of this roadmap.
- Revision record: from the merge base to this head no heading, layer or Lean declaration of this folder is removed, added or retitled; the README holds no gap token and no contract of the form "must provide".
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94).
- Other open pull requests: the second pull request the description names as still open is open, and the one it names as on `main` is merged and is an ancestor of this branch's merge base.
- Changes outside this folder lie only in the other folders the pull request owns.

Overlap check: read CompletedCohomologyPartII, LocallyAnalyticDistributionsPartII and AutomorphyLiftingBeyondTaylorWiles as in the previous review; nothing changed in this folder, so no new object. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19; skew rank: owner NoncommutativeAndEquivariantIwasawa §1.15. One other open pull request changes this folder (the marking of core roadmaps) and merges cleanly with this one; none drops an id cited here. The section id that two open pull requests both add to SmoothRepresentationsOfLocalGroups is not cited by this folder. Nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- The end of the pull request's description, after the point where the quoted text is cut (inside its note on statements that rest on a cited source): not read.

## Source issues

- none

## For the human reviewers

- none
