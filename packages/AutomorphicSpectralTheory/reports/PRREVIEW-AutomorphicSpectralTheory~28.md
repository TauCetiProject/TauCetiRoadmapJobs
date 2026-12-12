# Review of AutomorphicSpectralTheory (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in the folder; this round read the pull request's title and description against the head. Every sentence of the description about this roadmap holds at this head: the five new sections, the new supplier, and the conflicts with #3027, #4628 and #4629, each confirmed by a trial merge. No finding and no small correction; two format notes are carried, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged. "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here" (Scope and ownership). SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies), while the *Needs:* line of §1.12 lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `4276caa` had no finding.

The other remarks of that review: C01 repaired (the description now says "AutomorphicSpectralTheory is also edited by #4628 and #4629, which in the last sentence of the Layer 4 dependencies write "§2.1b; and §4.18" …", and that #4186, #4189, #4349, #4355 and #4396 merge without conflict there). N01 and N02 not repaired; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: new units of this roadmap are §0.52, §2.26, §2.27, §4.21, §4.22 | headings added against `origin/main` | 5 added (README lines 774, 1796, 1816, 2588, 2611), 0 removed; 0 layers and 0 Lean declarations changed | true | none |
| Description: §0.52 is for irreducible unitary representations over local fields of characteristic zero, admissible smooth vectors at finite places | opening paragraph of §0.52 | "local field of characteristic zero … irreducible unitary … When `F` is nonarchimedean, assume moreover that `π^∞` is admissible" | true | none |
| Description: PseudodifferentialOperators is cited for the first time; row §§5.2, 5.3, 6.2, 7.1 for §4.21, just after the AnalyticNumberTheoryPartII row | count on `origin/main`; headings of that roadmap on `main` | 0 mentions on `main`; row at line 3836; §§5.2, 5.3, 6.2, 7.1 exist there | true | none |
| Description: #3027 adds its own row (§6.1, for its §4.5a) before that row; rows merge; one conflict, in the Layer 4 dependencies | trial merge with `7978d12` | merged rows at 3875 (theirs), 3876, 3877 (ours); 1 conflict hunk, theirs has the polynomial-bound sentence, ours the §§4.21–4.22 clause | true | none |
| Description: #4628 and #4629 conflict only in the last sentence of the Layer 4 dependencies | trial merges with `f5fdcf5`, `1a9bcd5` | 1 hunk each; theirs "§2.1b; and §4.18", ours "§2.1b and §4.18" with the §§4.21–4.22 clause | true | none |
| Description: #4186, #4189, #4349, #4355, #4396 merge without conflict in this README | trial merges with `2b84e4b`, `165ab2e`, `3cf90df`, `e54a662`, `9a9ee1c` | 0 conflict hunks in this README, five times; #5417 (`60f5288`) also 0 | true | none |
| Description: LevelOneAutomorphicFormsForClassicalGroups §4.2 derives mass rationality from §6.20 here | heading and citing lines | §6.20 "`L²`-Lefschetz traces of Hecke operators" at line 3216; cited at its lines 1213, 1240, 1248 | section exists and is cited | none |
| §2.26 Check, `PGL₂`, `a_n=diag(ϖ^n,1)` | Macdonald's formula at the trivial parameter; `n=0,1` | `q^(−n/2)((n+1)q−(n−1))/(q+1) = q^(−n/2)(1+n(q−1)/(q+1))`; `n=0`: 1; `n=1`: `2q^(1/2)/(q+1)`; `Σ Ξ²·vol·n^(−d) ≍ Σ n^(2−d)`, finite iff `d>3` | true | none |
| §4.21 Checks on `ℝ/ℤ` | `μ_n=1+4π²n²`; `f(t)=dist(t,ℤ)` | `Σμ_n^(−s)<∞` iff `s>1/2`, so `N=1` for `d_X=1`; `f̂(n)=−1/(π²n²)` for odd `n`, `‖∂_x k_nn‖_∞=2π|n|/(π²n²)=2/(π|n|)`, sum diverges | true | none |

The rows for the untouched statements stand as in the previous review, of `4276caa`.

No section of this folder changed since `4276caa`, so there is no changed section that cites another roadmap; the table of supplier citations stands as in the previous review:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.21 (cited by the description's sentence on the new supplier) | PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 | yes, on `main` | yes, as in the earlier reviews: weak-derivative spaces and embeddings, `H^(k,p)=W^(k,p)`, elliptic regularity, powers and Sobolev domains | not changed since `4276caa` |

- Change since `4276caa`: 0 lines in the folder. Against `origin/main`: 113 insertions, 7 deletions, 5 headings added, none removed, no Lean declaration changed.
- Description sentences about this roadmap read against the head: 9 (the GanGrossPrasadUnitaryGroups bullet, the LevelOne bullet, the new-units table row, the targets-resting-on-a-source bullet, the first-cited-supplier bullet, the two conflict bullets, and the #4628 and #4629 lists); none contradicted. The description has no summary block.
- Trial merges: 9 open heads (#3027, #4628, #4629, #4186, #4189, #4349, #4355, #4396, #5417).
- Changes outside roadmap folders of the pull request: none; 58 files in 51 folders, each a `README.md` or `Suggested.lean`.
- Source locators checked this round: 0 (no passage changed; the seeded targets lie in untouched text that the earlier reviews passed).
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. Three open heads conflict with this README, on one paragraph, and the description states each with its order.

Source independence: changed passages only; no passage changed, so 0 passages compared; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request, its counts (111 declarations, 85 units, 26 suppliers, 27 consumers) and its sentence on roadmaps that cite each other in loops: each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
