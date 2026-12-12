# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at f57e67f)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `21ea728`, so this round reads the pull request's title and description, which did change, against this head. Accepted: there is no finding; the title's count of 35 and the description's counts agree with the diff, every sentence about this folder holds at this head, and the bullet the previous review found out of date is repaired. Two format notes on untouched text are carried over and one question is put on a sentence of the description about other pull requests; none blocks, and nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading.

## Questions for the author

- The note "Other open pull requests that edit these READMEs" says that #4628 and #4629 "edit twelve of them". Comparing each of their heads with its merge base on `main`, I count 16 of this pull request's 23 READMEs changed by each (the same 16). Is "twelve" left from an earlier head? That note lies past the point where the copy of the description given to this review is cut, so it was not part of the check and is not raised as a correction.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for here.

- C01 — repaired: the bullet now reads "8 more declarations now have their statement; seven keep their token here. CMRankZeroConverse's four are left for a later pass; this pull request does not change that README. …", which the head confirms.
- N01 — not repaired: `cmSerreTensor M A` still stands in code font at line 154; untouched text, carried as N01.
- N02 — not repaired: the three lower-case title phrases still stand at lines 79, 107 and 158; untouched text, carried as N02.

## Verified sound

The diff since `21ea728` changes no statement of this folder; the rows are for what the title and description state about it.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Title: "Close 35 declared supplier gaps" | distinct tokens per README, merge base against head | removed 2+2+13+3+1+4+8+2 = 35 in 8 consumers; description's split 24+4+1+6 = 35; by consumer 10+5+3+2+2+1+1 = 24 from new units | Pass | None |
| Description: "31 new units in 15 supplier roadmaps", "README files (23) and four Lean files" | table of new units; diffstat against the merge base | 1+3+3+2+2+1+1+1+6+1+1+1+1+6+1 = 31 in 15 rows; 27 files changed = 23 READMEs + 4 Lean | Pass | None |
| Description: bullet on the 8 declarations with statement (previous C01) | CMRankZeroConverse, RankOneConverse, ZagierConjecturePolylogarithms, RankZeroOneBSDPartII at this head; #4856, #4811 | CMRankZeroConverse not in the diff, keeps `cube-sum-full-cm` (3 uses), `theta-induction-arbitrary-cm-curve` (3); #4856 open, edits the other two; RankZeroOneBSDPartII 0 tokens; 4+2+1 = 7 | Pass | None |
| Description: this folder's row, "§1.4, §1.6, §4.6" and "§1.4 is followed by §1.6" | headings at head; occurrences of `1.5` | headings at lines 203, 224, 567; no §1.5 heading; `1.5` occurs as "ModularCurvesPartII §§1.1–1.5" (lines 784, 914); folder diff 74 insertions, 2 deletions, 0 headings removed | Pass | None |
| §1.6 (cited by the description as stated for CMRankZeroConverse) | `y²=x³+1`, `[ζ](x,y)=(ζx,y)` | `(ζx)³+1=x³+1`; `[ζ]^*(dx/y)=ζ·dx/y`, so `ζ²+ζ+1` acts by 0; `deg(1−ζ)=N(1−ζ)=1−(ζ+ζ̄)+1=3`; `disc ℤ[ζ]=−3` | Pass | None |
| Description: "§2.2 states reciprocity only for automorphisms fixing the reflex field"; ArithmeticKTheoryPartII keeps its contract | §2.2 at line 288; ArithmeticKTheoryPartII at head | §2.2 unchanged since `21ea728`; ArithmeticKTheoryPartII still declares `cm-arbitrary-automorphism` (Needs lines 540, 610; contract line 1027); its tokens 12 → 10 | Pass | None |
| Description: "#4629 [conflicts] in ComplexMultiplicationAndExplicitReciprocity and EllipticCurveModularityPartII; whichever merges second is rebased on the first" | trial merge of this head with the head of #4629 | conflicts in exactly those two READMEs; an order is stated | Pass | None |

The rows of the earlier reviews for the untouched statements (the two headline theorems and the Checks of §§1.4, 1.6, 4.6) stand as in the previous review, of `21ea728`.

No section of this folder changed in this round, and none of the lines changed outside it since `21ea728` names this roadmap. The headings cited by the sections this pull request adds were found again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.3.5, R16.5.3, R16.6.1, R17.4.16 | yes, all five headings | yes, as in the earlier reviews; neither side changed since | no merge of `main` since `21ea728` |
| §4.6 | AutomorphicGaloisRepresentations §1.5 | yes, "Rank-two newform realisation" | yes, unchanged | — |
| §4.6 | ArithmeticGaloisRepresentations §§3.5, 5.1, 5.3 | yes | yes, unchanged | — |
| Downstream consumers | CMRankZeroConverse §§4.1–4.2, §6.3 | yes | yes; its two tokens on this roadmap stand | — |
| Downstream consumers | EllipticCurveModularityTotallyReal §4.3 | yes | yes: cites §1.4, part 4, in its statement and Needs line | — |

- Source locators read against the text: 0; the folder did not change and the description cites no source for it.
- Library declarations opened at the pin: 0 new; pins unchanged since `21ea728`, and `Suggested.lean` was elaborated again.
- Cross-roadmap citations resolved: 13 section ids in 5 roadmaps, each heading found at this head.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` warnings only (lines 72 and 95). Dependency check output: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: against the merge base no heading is removed or retitled, three are added (§§1.4, 1.6, 4.6), no Lean declaration changes. Nothing changes outside the folders the pull request names as its own.
- Title and description: every sentence about this folder was read against the head (the count of the title, the three new units and what they are for, the skipped id 1.5, the contract ArithmeticKTheoryPartII keeps and its reason, the tokens kept, the conflict with #4629 and its stated order). None is contradicted.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. The one open pull request whose head conflicts in this README is named in the description, with an order.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; none shared. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6 in an earlier review.

## Not verifiable

- The locators of the seeded sample were not re-read: no sampled target lies in a changed passage (the folder has no changed line), and §1.6, the one sampled target the pull request adds, was checked by computation only.
- The description past the point where the given copy is cut was read only for its sentences that name this README; its other statements about other folders are for those folders' reviews.

## Source issues

- none

## For the human reviewers

- none
