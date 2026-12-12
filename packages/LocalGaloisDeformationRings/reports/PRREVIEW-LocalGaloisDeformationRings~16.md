# Review of LocalGaloisDeformationRings (pull request #5289 at a9e64ea)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since the head the previous review read (`463f53a`), so this round checked the pull request's title and description against the folder's change and against this head, and ran the automatic checks, the dependency check and the elaboration again. Every sentence of the description that concerns this roadmap agrees with the head, and no finding arises; the deferred finding on the global proof of 8.20 stands. One small correction on untouched text is carried over from the previous review, there is no format note, and nothing is left for a human to decide.

## C01 — Untouched text: README.md, §§0.2 and 0.4 and Layer 0's Dependencies: the dependency lines do not name the two suppliers of the general-base period sentences

The text of 0.2 (lines 1187–1189) takes the period rings from PadicPeriodRings §§6.1–6.3 and 7.3 and the potentially semistable periods from NoncommutativeAndEquivariantIwasawa §F.6.4, but neither roadmap appears in the *Needs:* line of 0.2 (line 1202), in that of 0.4 (line 1286) or in Layer 0's Dependencies (line 1297). A reader who follows the dependency lines misses two suppliers. Adding them there would make the lines agree with the text. This pull request did not write these lines; the remark is for a separate one.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `463f53a`) had no finding of its own; its one remark was a small correction.

- C01 — not repaired: untouched text, the folder has 0 changed lines; "*Needs:*" of 0.2 and 0.4 and Layer 0's Dependencies still omit PadicPeriodRings and NoncommutativeAndEquivariantIwasawa. Written again as C01 above.
- The deferred finding on 8.20 that the previous report accounted for — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.36 criterion, as the description's note on LocalGaloisDeformationRingsPartII §1.1 describes it | `n=2`, `λ_j=(1,0)`, matrix `(v+p)·1₂` | Minors alone: `1×1` need `(v+p)⁰`, `2×2` is `(v+p)²`, divisible by `(v+p)¹`: passes. Determinant condition of 6.36: `(v+p)² ≠ (v+p)·unit`: fails. Hodge type `(1,1)≰(1,0)` | Pass; the description's sentence is true |
| The description's count of new units | its table of new units | 11+6+3+3+2+1+2+1+1+3+1+1 = 35 units, 12 suppliers; 32+2+2+5 = 41 closed declarations, as the title says | Pass |
| The description's count of files | the change against the base | 24 `README.md` and 4 `Suggested.lean` changed, 28 files; the four Lean files are the four it names; this folder's `Suggested.lean` unchanged | Pass |

The rows of the previous review, of `463f53a`, stand for the untouched statements (6.36, 6.37, 8.20 and the three headline declarations).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.2, R07.4.5, R07.4.36, R07.4.39 | yes, at this head | yes, as in the previous review | sections untouched since `463f53a` |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.6, R07.4.10, R07.4.14, R07.4.28 | yes, at this head | yes, as in the previous review | the supplier's one change since `463f53a` is inside §R07.4.15, which this roadmap does not cite |
| 8.20 | none outside this roadmap (3.1, 3.4) | — | — | global inputs: D01 |

- **The pull request's text against this head (step 8).** Read: the title; the first bullet; the row "LocalGaloisDeformationRings | §§6.36, 6.37, §8.20 | LocalGaloisDeformationRingsPartII" of the table of new units; the sentence on non-consecutive identifiers; the note on LocalGaloisDeformationRingsPartII §1.1 and §6.36; the entry "LocalGaloisDeformationRings §§6.37 and 8.20 (Kisin; Gee–Herzig–Liu–Savitt, whose proof is global)". At this head: 6.36 and 6.37 end Layer 6 after 6.35, 8.20 ends Layer 8 after 8.19, each before its layer's Examples; 55 insertions, 0 deletions, no heading or Lean declaration removed; the remaining added lines are one Dependencies sentence, one downstream-consumers sentence and four reference entries, which the description's "entries added to their own lists and reference entries" covers. LocalGaloisDeformationRingsPartII cites §§6.36, 6.37 (its Layers 1–2 and contracts) and §8.20 (its supplier contracts), and its §1.1 does state the bound by minors for `1≤i≤n` alone. No sentence is contradicted and no change of this folder is left unstated. The description is longer than the quoted part; what follows the cut was not read.
- **Source locators checked against the text this round: 0.** No passage changed; of the seeded sample only 6.36 lies in the pull request's change, and its locators were read by the previous review.
- **Cross-roadmap citations resolved (9):** FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, .2, .5, .6, .10, .14, .28, .36, .39, headings present at this head.
- **Record.** No layer or item of the README at the merge base is removed, retitled or renumbered.
- **Dependency check:** `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks and elaboration:** every check passed (one note on `import Mathlib`, not a remark); `lake env lean` on the unchanged `Suggested.lean` gives three `sorry` warnings (lines 64, 103, 124) and nothing else. Nothing changes outside the pull request's own roadmap folders. The one-tactic probe, the signature comparison and the downstream-use check were not repeated: no declaration changed.
- **Library declarations opened this round: 0** (no statement changed).

Overlap check: read PotentialAutomorphyInfrastructurePartII, LocalGaloisDeformationRingsPartII, GlobalGaloisDeformations, GL2ModularityLifting, PotentialModularityAndCompatibleSystems as the previous review did; Kisin modules with tame descent and the monodromy criterion are owned here (6.9, 6.36, 6.37) and consumed by LocalGaloisDeformationRingsPartII; the global inputs of 8.20 are PotentialAutomorphyInfrastructurePartII's (D01). No open pull request drops an id cited here; the open pull requests that touch this folder merge cleanly with this one or conflict only in other folders.

Source independence: changed passages only; none changed since `463f53a`, so 0 passages compared this round (the previous review compared 4 passages with 3 sources, none shared); largest share of the added locators LLHLM23, 10 of 21; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds the local deformation rings used in modularity lifting and patching, after Kisin (2008) and Le–Le Hung–Levin–Morra (2023); the added sections feed Breuil–Herzig–Hu–Morra–Schraen's (2023) Gelfand–Kirillov dimension work through LocalGaloisDeformationRingsPartII. Rests on the README's summary and its source lines.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
