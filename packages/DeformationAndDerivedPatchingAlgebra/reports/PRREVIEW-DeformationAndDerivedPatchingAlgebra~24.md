# Review of DeformationAndDerivedPatchingAlgebra (pull request #5289 at ad44e75)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `cc53cfa` (§3.2 and the PurityOfBranchLocus entry of the supplier contracts) and a check of the title and description against this head. It is accepted with no finding: both lines now name `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`, which the pinned Tau Ceti declares and PurityOfBranchLocus §0.3 lists for tag 00O7, and the derivation the contract entry gives of the length-`d−e` resolution is correct. The title and the description agree with the head. One format note on untouched text and one question to the author are carried, neither blocking; nothing is left for the human reviewers.

## N01 — Untouched text: §2.5's *Needs:* line (README line 433) points at SchemeAndStackFoundations §§4.3–4.4 "contracts above", which "Exact supplier contracts" does not list

That section lists SchemeAndStackFoundations §0.17, §§2.18–2.21, SF.2 and SF.5 only, and it stands below §2.5. A contract entry for §§4.3–4.4, or "the SchemeAndStackFoundations §§4.3–4.4 comparisons of the preceding paragraph", would make the line accurate. The line is the same on `main`, so this can go in a separate pull request.

## Questions for the author

- HilbertModularVarietiesAndShimuraCurvesPartII on `main` (its README, lines 467 and 1124) still declares `gap:power-series-cancellation` against this roadmap: the local case of §1.17, a relative form fixing a shared coefficient ring, and a `W(𝔽)`-linear correction. Is §1.17 meant to answer it in a later change? Its second paragraph covers characteristic `p` only. Not settled here because the pull request does not edit that roadmap.

## Previous findings

- The previous review, of `cc53cfa`, had no finding (no R01). Its small correction and format note are accounted for here.
- C01 (`IsRegularLocalRing.globalDimension_le` declared nowhere) — repaired: "PurityOfBranchLocus §0.3's `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` (global dimension equal to `dim A`)" in §3.2, and the same name in the contract entry.
- N01 ("contracts above" in §2.5) — not repaired, untouched text: N01 above.
- The repair introduced no new problem: the contract entry now says "nonzero finite module of depth `e`", which the Auslander–Buchsbaum step needs.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §3.2, changed sentence: finite-module bound from global dimension `= dim A` | `A=k` (`d=0`); `A` a DVR, `M=k`; `A=k[[x,y]]`, `M=k` | `pd M`: 0; 1 (`0→A→A→k`); 2 (Koszul) | `dim A`: 0; 1; 2 | `pd M ≤ dim A`, equality at `k`; holds |
| Contract entry: resolution of length `d−e` from the upper bound, `depth A=d`, Auslander–Buchsbaum | DVR, `M=k` (`e=0`); DVR, `M=A` (`e=1`); `k[[x,y]]`, `M=A/(x)` (`e=1`) | `pd M = depth A − depth M`: 1; 0; 1 | `d−e`: 1; 0; 1 | holds; a minimal resolution has length `pd M` |
| Contract entry, "nonzero" | `M=0` | Auslander–Buchsbaum is stated for nonzero `M` (tag 090V); depth of `0` is not a natural number | `d−e` undefined | hypothesis needed, stated |
| Contract entry, `depth A=d` | regular local `A` | `TauCeti.IsRegularLocalRing.depth_eq_ringKrullDim`: `depth A = ringKrullDim A` | — | declared at the pin, no extra hypothesis |
| Cited declaration, elaborated type | scratch `#check` | `[CommRing R] [IsRegularLocalRing R] [Small.{v} R]` | `TauCeti.globalDimension R = ringKrullDim R` | as §3.2 and the entry describe it |
| §3.2 (seeded sample), `isRegularLocalRing_tfae` | scratch `#check` | TFAE: `pd k ≠ ⊤`, `gl.dim < ⊤`, regular, `gl.dim = dim`, `pd k = dim m/m²` | README: "`pd_A k=dim A` with the residue-field characterization of regularity" | agrees |

Rows for untouched statements stand as in the previous review, of `cc53cfa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | PurityOfBranchLocus §0.3, `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` | yes: its README line 442 on `main`, the row for tag 00O7 | yes: the row names this declaration and its file | declaration opened at the pin |
| §3.2 | PurityOfBranchLocus §0.3, `isRegularLocalRing_tfae` | yes, line 445 | yes | unchanged text, on the changed line |
| §3.2 | EnhancedDerivedSheaves §E1.6 | yes, as in the previous review | yes | unchanged text, on the changed line |
| Exact supplier contracts, PurityOfBranchLocus entry | PurityOfBranchLocus §0.3 (tags 0CXF, 00MT, 090V, 00NT, 00O7, 00OC) | yes, lines 430–447 | yes | only the 00O7 clause changed |

- Source locators checked against the text: 3, in the Stacks project's algebra chapter (the worker's extraction, lines 12478, 12552 and 12602): Proposition 10.110.1 (00O7) is the depth-`e` resolution with global dimension `≤ d`; Proposition 10.110.5 (00OC) the three equivalences with global dimension `dim R`; Proposition 10.111.1 (090V) Auslander–Buchsbaum for nonzero `M`. Of the 15 seeded targets only 3.2 lies in the changed passages; the README flags no locator as unverified.
- Library at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` (tagged 00O7) and `TauCeti.isRegularLocalRing_tfae` in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`; `TauCeti.IsRegularLocalRing.depth_eq_ringKrullDim` in `TauCeti/RingTheory/RegularLocalRing/CohenMacaulay.lean`. All three pass `#check`.
- Cross-roadmap citations resolved: 4 (table above). PurityOfBranchLocus is on `main` and unchanged by this pull request.
- Record against the merge base: 20 insertions, 2 deletions in the folder; the 9 layers are kept with their titles; one heading added (§1.17), none removed; no Lean declaration added, removed or restated.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check of this folder passed. Elaboration of `Suggested.lean`, which the change does not touch: 18 `sorry` warnings and nothing else. No declaration is added or changed, so the one-tactic probe has nothing new to test.
- Pull request text against this head: the title's 41 is 32 + 2 + 2 + 5 of the description's bullets; "35 new units in 12 supplier roadmaps" matches the table's 12 rows; the file count (24 README files and four `Suggested.lean` files) matches the diff against `main`; the row "DeformationAndDerivedPatchingAlgebra | §1.17 | LocalGaloisDeformationRingsPartII" stands. The sentence on §3.2 and the PurityOfBranchLocus entry is true: the two lines are byte for byte those of the other open pull request it names, and the third it names has the same declaration in different words on the same two lines. The description is cut in the quote; what follows the cut was not read.

Overlap check: read DirectSummandsAndBigCohenMacaulay, IntegralClosureOfIdealsAndReductionsPartII and DeformationAndDerivedPatchingAlgebraPartII; nothing shared with the changed passages. The regular-local global-dimension theorem is Tau Ceti's, recorded by PurityOfBranchLocus §0.3 and cited, not restated, here. Two other open pull requests of the same author change the same two lines; the description states which agree and which conflict.

Source independence: 2 passages compared (changed passages only: the sentence of §3.2 and the 00O7 clause of the contract entry) with 1 source, the Stacks project, none shared; the clause derives the resolution by a route other than the source's proof; largest share of the change's locators Stacks, 1 of 1; arrangement not compared, since no layer is added, removed or reordered.

Research link: §1.17 serves LocalGaloisDeformationRingsPartII §6.3, the special fibres of tame-type deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2023, Corollary 4.2.6). The roadmap is the commutative algebra of patching (Khare–Wintenberger 2009; Calegari–Geraghty 2018). Rests on the README's summary and References and the consumer's README.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
