# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #5289 at ad44e75)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `cc53cfa` (0 lines), so this round read the pull request's title and description against this head. Accepted, with no finding: the title's 41 closed declarations, the 35 units in 12 suppliers, the 28 changed files and every sentence about this roadmap agree with the head, and the count of units written for LocalGaloisDeformationRingsPartII now reads seven. No small correction; two format notes carried from the previous review, neither blocking; nothing is left for a human to decide.

## N01 — Several Checks of the new units cite sections their `*Needs:*` lines do not list

Untouched since the previous review. In §R07.4.42, §R07.1.26 and ProfiniteCohomology Layer 9; in §R07.6.12, §§R07.1.34 and R07.6.1; in §R07.3.22, §§R07.5.6, R07.3.18 and R07.3.20; in §R07.3.20, §§R07.3.9 and R07.1.26; in §R07.5.17, PadicLocalLanglandsForGL2Qp §§2.6–2.7. Add them, or mark them as used by the Checks only.

## N02 — Untouched text: the library-contract headings name older pins

`### From Mathlib (pinned at 1b1ccf4)` and `### From Tau Ceti (pinned at 2fd255d)` (lines 9308, 9333) name older revisions than the repository's pins (`9a422c5`, `f98bd9c`), while the entry this pull request adds under the second states `f98bd9c` (line 9375). Update the headings or drop the pins from them. The description says that this is so.

## Previous findings

The previous review, of `cc53cfa`, raised no finding (no R-numbered point). Its small correction and format notes at this head:

- C01 (description: six units for LocalGaloisDeformationRingsPartII) — repaired: "The locators of the seven units written for LocalGaloisDeformationRingsPartII were read in the arXiv texts …"; the table of new units lists seven.
- N01 — not repaired: the `*Needs:*` lines are unchanged; carried as N01.
- N02 — not repaired: both headings unchanged; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.4.15 / §R07.4.41, Frobenius of `𝔖{1}` in a basis (untouched; the description's first note cites it) | `E_r = E·φ(E)⋯φ^{r−1}(E)`, `r = 1, 2`; the dual `𝔖{−1}` | `φ(E_1) = φ(E) = E_2/E`; `φ(E_r) = φ(E)⋯φ^r(E) = E_{r+1}/E`, so the class of `aE_r` goes to `E^{−1}φ(a)E_{r+1}`: `x ↦ c_E E^{−1}φ(x)`, a pole, not `c_E Eφ(x)`. Dual: `φ(e^∨) = c_E^{−1}Ee^∨`, cokernel `𝔖/E`, height `≤ 1` and not `≤ 0` | holds; line 5851 reads `c_E E^{−1}φ(x)`, as the description says | none |

The rows for the untouched statements stand as in the previous review, of `cc53cfa`.

The diff of the folder is empty, so no changed section cites another roadmap and there is no table of supplier citations this round.

- Source locators read against the text: none new; no passage of the folder changed.
- Library declarations opened: none; pins read from `lake-manifest.json` (Tau Ceti `f98bd9c`, Mathlib `9a422c5`), as the description and line 9375 state.
- Cross-roadmap citations resolved: 1 (PrismaticCohomologyPartII §3.8, "Breuil–Kisin twist of a transversal prism", on main, cited by §R07.4.41 as the description's "cited for the first time" note says).
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`). Elaboration of `Suggested.lean`, unchanged: no error, 7 warnings, all `sorry`. No statement touched, so no one-tactic probe.
- Seeded sample: none of the 15 targets lies in a changed passage (there is none); not re-read.
- The pull request's text against the head. Gap tokens present at the merge base `c62fffa` and absent at the head, per README: 41 in 13 consumers (5+1+1+7+6+2+8+1+1+1+3+4+1), as the title says; no README gains a token. The bullets give 32 + 2 + 2 + 5 = 41: 32 citations in 13 consumers (3+1+1+2+4+2+8+1+1+1+3+4+1), 2 stated and 2 settled in their consumers, 5 closed in CstConjectureForDaggerVarieties (its 7 closed tokens are the 2 citations of the VectorBundles units and these 5, three of them declared against PadicHodgeTheory at the base, as stated). The table of 17 open declarations has 17 entries; CstConjectureForDaggerVarieties keeps 16 tokens = 3 + 12 + 1, as stated. The table of new units sums to 35 in 12 suppliers and its row for this roadmap lists exactly the 11 headings the folder gains, with the consumers whose tokens are closed (SmallRamification… 4, BreuilKisinModules 1, ModularityAndLanglandsExtensionsPartII 1) or kept (ModpRepresentations… 7 of 7). Files: 24 READMEs and 4 `Suggested.lean` files, the four the description names; nothing changes outside the 24 folders. The changes since `cc53cfa` outside this folder (the two *Needs:* lines and the Layer 0 Dependencies of LocalGaloisDeformationRings, the two lines of DeformationAndDerivedPatchingAlgebra, the one docstring line of CstConjectureForDaggerVarieties) are each described. The two notes on §R07.4.15 and the note on the older pins describe this folder at the head. The description was read whole, as it stands on the pull request.
- Record: 7 layers at the merge base, none removed or retitled; 0 headings removed, 11 added; no Lean declaration removed or restated.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings; nothing shared beyond what the earlier reviews record (PrismaticCohomologyPartII owns the Breuil–Kisin twist, PadicLocalLanglandsForGL2Qp the `ℚ_p` classification; both cited). No open pull request drops an id this README cites; the open pull requests that change this folder merge cleanly with this one, and the listed conflicts lie in other folders of this pull request. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests (the second to merge renumbers its addition and its citations); the description says so.

Source independence: changed passages only. 0 passages compared with 0 sources, since the folder has no changed passage; none shared. Largest share and contents not compared again, since no layer is added, removed or reordered.

Research link: the README places the roadmap in finite flat group schemes and integral `p`-adic Hodge theory (Raynaud 1974, Fontaine–Laffaille 1982, Fontaine 1985, Kisin 2006). The new units are inputs used by Newton–Thorne 2021, Le–Le Hung–Levin–Morra 2023, Barthel–Livné 1994 and Schröer 2021. Rests on the README and the texts read.

## Not verifiable

- Barthel–Livné, Duke Math. J. 75 (1994) and J. Number Theory 55 (1995): both paywalled and not read; Proposition 18 is checked only through Paškūnas, Hu, Breuil–Paškūnas and Colmez–Dospinescu–Nizioł (as in the previous reviews).
- LLHLM23 Lemma 7.2.10(1): its proof refers to LLHLM18, Lemma 3.11, not read (as in the previous reviews).
- Kisin 2006: recorded as uncertified.
- The 15 seeded sample targets: untouched and unaffected, not re-read.
- The description's statements about the mathematics of the other 23 folders, and its counts of the files #4628 and #4629 edit: left to the reviews of those folders.

## Source issues

- none

## For the human reviewers

- none
