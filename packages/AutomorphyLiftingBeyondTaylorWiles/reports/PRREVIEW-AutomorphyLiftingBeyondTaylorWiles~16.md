# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `1aad0c0` (0 lines), so this round read the pull request's title and description as they now stand (111 closed declarations, 85 new units in 26 suppliers, 51 README files, seven Lean files) against the folder's change and against this head, and re-resolved the one citation that change rests on, ArithmeticLocallySymmetricSpaces ALS.6.5. The text agrees with what the folder does: one declared gap becomes a citation of the new unit ALS.6.5, and nothing is removed or renumbered. There are no findings and no small corrections; one format note, carried over, does not block. Nothing is left for a human to decide beyond the final approval.

## N01 — Line-number locators remain throughout the README

Carried over from the previous review. The README gives locators of the form "CG18 line N" beside the theorem and printed page on 46 lines (for example in the locator paragraph of §2.8). They point at lines of a text extraction a reader does not have; the theorem number and printed page next to each suffice. The text is the one on `main`, so this is for a separate pull request.

## Previous findings

- none: the previous report (at `1aad0c0`) had no finding and no small correction.
- N01 of that report — not repaired: the folder is unchanged; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.8 (cites ALS.6.5): degrees outside [q₀, q₀+l₀] | (n,F) = (2, imaginary quadratic), (3, ℚ), (2, CM quartic) | d=3, (q₀,l₀)=(1,1): outside {0,3}; d=5, (2,1): {0,1,4,5}; d=6, (2,2): {0,1,5,6} = {0,1,d−1,d} | holds; needs H⁰, H¹ at m and m^*, which ALS.6.5 gives |
| ALS.6.5 as cited: Hecke polynomial on H⁰ | n=2 in the Gaussian identity; χ=1 | (1+t)(1+qt) = 1+(1+q)t+qt²; right side 1 + [2,1]_q t + q·[2,2]_q t² = same; roots 1, q | holds; eigensystems on H⁰ are Eisenstein |
| Description, counts against this head | gap slugs removed per README against the merge base; table of new units; files in the diff | slugs removed 114 in 27 READMEs = 111 + 1 (stated as not needed) + 2 (stated as beyond the count); 95 + 16 = 111; table 26 rows, 85 units; 51 READMEs + 7 `Suggested.lean` | agrees with title and prose |

Rows for untouched statements stand as in the previous review, of `1aad0c0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.8, Layer 2 Dependencies, Scope and ownership, supplier contracts (ArithmeticLocallySymmetricSpaces, KTheoryLowDegrees) | ArithmeticLocallySymmetricSpaces ALS.6.5 | yes, at this head (added by this pull request) | yes | H⁰ = H¹ = 0 after localisation at a non-Eisenstein ideal of Galois type, for (3,ℚ) and (2, CM quartic), p>n unramified, every level, neat or not, also at the dual ideal of ALS.5a.4 |

- Change since `1aad0c0`: 0 lines in the folder. ArithmeticLocallySymmetricSpaces changed elsewhere in its README since then (a merge of `main`), with no hunk in ALS.6.5; KTheoryLowDegrees changed only in its §2.4; §11.6 is present.
- Seeded sample: no sampled section lies in a changed passage (there is none); §2.3 and §2.6 are used by §2.8, whose row is above.
- Cross-roadmap citations resolved at this head: 2 (ALS.6.5: statement and route read again; KTheoryLowDegrees §11.6: heading present); source locators checked: 0 (no changed passage).
- Record: against `main` the folder's change is 14 lines (7 insertions, 7 deletions) that replace `gap:congruence-character-localized-h1` by ALS.6.5; no heading, layer, item or declaration removed. Eight inherited gap slugs remain, each with its contract, as on `main`.
- The diff outside the pull request's roadmap folders is empty (58 files in 51 folders, all under `TauCetiRoadmap/`).
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: exit 0, no output; the file declares nothing (its docstring names each headline and the carrier it lacks), so no `#check @name` comparison and no one-tactic probe applied.
- Pull-request text: title "Close 111 …" = 95 citations + 16 closed by statements of the consumer; "85 new units in 26 supplier roadmaps" matches the table, which lists §ALS.6.5; "README files (51) and seven Lean files" matches the diff; the note on the merge of `main` says that Layer 2's dependencies here keep LocalGaloisDeformationRings §2.33 and add ALS.6.5, and the head's line has both. No sentence is contradicted by this folder, and the folder removes no section, declaration or supplier that the text would have to state.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations as in the previous review (the folder is unchanged), and ArithmeticLocallySymmetricSpaces ALS.6.5 at this head; shared object: the localized H⁰/H¹ vanishing (owner ArithmeticLocallySymmetricSpaces ALS.6.5), cited and not restated. One other open pull request changes this roadmap (the marking of core roadmaps); the two heads merge cleanly and the description names it. No open pull request drops an id this roadmap cites.

Source independence: changed passages only; none changed since `1aad0c0`, so 0 passages compared; largest share CG18; contents not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap's headline targets are the conditional modularity-lifting theorems of Calegari–Geraghty (2018), §9 and Theorem 9.19, used by Calegari–Geraghty–Harris (2020); §3.9 is their Lemma 9.6 under the residual hypothesis alone. Rests on the README and on CG18 as read.

## Not verifiable

- The description's count of 27 consumer roadmaps was checked only as the number of READMEs that lose a gap slug (27); which of them close a gap by a citation was not counted roadmap by roadmap.

## Source issues

- **Misprint** in CG18 at Lemma 9.6 (proof), published p. 416: the source says the composite of the two degeneracy maps has determinant T_x² − (1 + N(x))²; it should be (N(x) + 1)² − T_x², the determinant of the displayed matrix; affects nothing.

## For the human reviewers

- none
