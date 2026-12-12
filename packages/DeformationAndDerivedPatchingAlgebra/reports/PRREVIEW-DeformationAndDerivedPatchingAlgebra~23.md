# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at f57e67f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `e299e1e` (§3.2 and the supplier contract with PurityOfBranchLocus §0.3), and a check of the title and description against this head. It is accepted with no finding: both sentences now name `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`, which the pinned Tau Ceti declares, and the contract's derivation of the length `d−e` resolution from it is correct. One small correction (the description does not say that these two sentences now conflict with #3027's rewording of the same sentences) and one format note on untouched text remain, neither blocking. Nothing is left for the human reviewers.

## C01 — The description does not say that this head conflicts with #3027 in this README, where both reword the same two sentences

Whoever merges second meets a conflict the description does not announce, and has no stated rule for which wording survives. The paragraph "Other open pull requests that edit these READMEs" says "#3027 edits IntegralIwasawaTheory and KatoEulerSystems" and names #5289 as the conflict in DeformationAndDerivedPatchingAlgebra; but #3027 (at `7978d12`) also rewrites the §3.2 sentence (line 522) and the PurityOfBranchLocus contract (line 1968) to name the same declaration, in other words: "The regular-local finite-module bound `pd_A M≤dim A` follows from PurityOfBranchLocus §0.3's …" and "… so that every finite module has projective dimension at most `d`". A trial merge of the two heads conflicts in exactly these two lines of this README and nowhere else.

Either would fix it: add to that paragraph "#3027 also rewords the two sentences of DeformationAndDerivedPatchingAlgebra (§3.2 and the PurityOfBranchLocus contract) that this pull request corrects, and conflicts with it there; whichever merges second keeps one wording of each"; or take #3027's wording of the two sentences here, so that the heads merge cleanly. Both wordings are true; this head's contract sentence says more (the length `d−e`).

## N01 — Untouched text: §2.5's source line (line 420) cites SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts (line 1967), after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `e299e1e`, had no finding (no R01). Its small correction and format note are accounted for here.
- C01 (`IsRegularLocalRing.globalDimension_le`) — repaired: "PurityOfBranchLocus §0.3's `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` (global dimension equal to `dim A`)", in §3.2 and in the contract. The repair collides with #3027's: C01 above.
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §3.2: regular-local bound is `globalDimension_eq_ringKrullDim` | pinned statement, `[IsRegularLocalRing R] [Small.{v} R]` | `globalDimension R = ringKrullDim R` | every `M`: `pd M ≤ dim A` | the bound follows; no extra hypothesis |
| Contract: length `d−e` from the upper bound | `A=k[[x,y]]`, `M=k` (`d=2`, `e=0`) | `pd k ≤ 2` finite; Auslander–Buchsbaum `pd k = depth A − 0 = 2` | Koszul resolution of length 2 | `d−e=2`, agrees |
| same | `A=k[[x,y]]`, `M=A/(x)` (`e=1`) | `pd = 2−1 = 1` | `0→A→A→A/(x)→0`, length 1 | agrees |
| same | `M=A` (`e=d`) | `pd = 0` | `A` free | agrees |
| same, "nonzero" | `M=0` | Auslander–Buchsbaum is stated for nonzero `M` | depth of 0 is `⊤`, `d−e` undefined | "nonzero" is needed and is stated |
| same | field, `d=0` | `gldim = 0`, `e=0` for `M≠0` | every module free: length 0 | agrees |
| same, `depth A = d` | regular local `A` | `TauCeti.IsRegularLocalRing.depth_eq_ringKrullDim` at the pin | `depth A = dim A` | the ingredient is a pinned declaration |
| Contract: Proposition 10.110.1 is tag 00O7 | the pinned declaration's attribute | `@[stacks 00O7]`, docstring "upper bound is Stacks, Proposition 10.110.1" | contract's locator | agrees |

Rows for untouched statements stand as in the previous review, of `e299e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | PurityOfBranchLocus §0.3 | yes (on `main`: contract row "§0.3" and the table of former targets) | yes: the former target *IsRegularLocalRing.globalDimension_le* (00O7) resolves to `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`; `isRegularLocalRing_tfae` (00OC) to `TauCeti.isRegularLocalRing_tfae` | both declarations exist at the pin |
| §3.2 | EnhancedDerivedSheaves §E1.6 | yes (on `main`) | yes: its table of cited names lists the regular homological-dimension theorem and the residue-field converse | sentence unchanged by the diff |
| Supplier contracts | PurityOfBranchLocus §0.3 | yes | yes, as above; Auslander–Buchsbaum and the minimal finite free resolutions are rows of the same table | |
| Supplier contracts | SchemeAndStackFoundations §0.17 | yes (on `main`) | yes: depth | sentence unchanged by the diff |

- Library at the pin, opened: `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` and `TauCeti.isRegularLocalRing_tfae` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`), `TauCeti.IsRegularLocalRing.depth_eq_ringKrullDim` (`TauCeti/RingTheory/RegularLocalRing/CohenMacaulay.lean`). `IsRegularLocalRing.globalDimension_le` occurs in neither library, as the description says.
- Source locators: the diff changes none (the Stacks tags of the contract line are unchanged; 00O7 agrees with the pinned declaration's attribute). None of the 15 seeded targets lies in changed text. The README flags no locator as unverified.
- Pull request's text against this head: 27 files change, 23 README files and 4 Lean files, in 23 folders, none outside the pull request's own (as stated); the table of new units sums to 31 units in 15 suppliers; 24+4+1+6 = 35 (title and text agree); six + one + two = nine corrected sentences, the two of this folder being §3.2 and its contract, as the note describes them, with "to which PurityOfBranchLocus resolves that former target" true of that roadmap's table; this folder adds two headings (§§4.8, 4.9), removes none, changes no Lean declaration. The description was read in full from the live pull request (head `f57e67f`). One omission: C01.
- Record: 9 layers at the merge base, none removed, retitled or added.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged; elaboration exits 0 with 18 `sorry` warnings and nothing else.
- Open pull requests: trial merges with #3027 (`7978d12`) and #5289 (`ad44e75`) each conflict only in this README; #5289 at the end of the References list, as the description says; #3027 in the two changed sentences (C01). No id is dropped or shared.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, IntegralClosureOfIdealsAndReductionsPartII; nothing shared (as in the previous review; the change adds no object).

Source independence: 2 passages compared, changed passages only (the §3.2 sentence, the contract sentence), with 1 source (the Stacks project, Proposition 10.110.1, as the pinned declaration's docstring gives it); none shared, both are the roadmap's own derivation from a library declaration; arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
