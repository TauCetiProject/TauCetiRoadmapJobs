# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `cd43131`, so this round reads the pull request's title and description, which changed since, against this head. For this folder they are right: one gap declaration (the real unitarity bound of §10.7) becomes a citation of AutomorphicFormsOnReductiveGroups §2.18, no section, layer or Lean declaration is removed, and no supplier is added or dropped; the counts I recomputed (111 closed declarations, 85 new units in 26 supplier roadmaps, 27 consumer roadmaps, 51 README files, seven Lean files, the pins) agree with the head. Accepted, with no finding, no small correction and three format notes carried from the previous review; nothing is left for a human to decide.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

AutomorphicFormsOnReductiveGroups §2.18 calls its constant `C_G` (equal to 5 for both groups) and never uses "good range", which is Vogan's term for a condition on the parameter of `A_𝔮(λ)`. "only after checking its bound `C_G`" would say what is meant.

## N02 — The contract sentence for §2.18 (line 1764) keeps "(LL lines 1038–1040)"

That is a position in a text extraction a reader does not hold. "LL, §8.4, proof of Lemma 8.3, p. 25" is a locator a reader can follow.

## N03 — Untouched text: line-number locators throughout the README

Many source locators carry an extraction line number, for example "(LL line 1024)" in §10.7, and the From Tau Ceti contract (line 1696) gives library line numbers after file names, such as `GroupScheme.lean:120`. For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file.

## Previous findings

- The previous review (at `cd43131`) had no finding (no R01) and no small correction.
- N01–N03 of that review — not repaired: the three passages (lines 1634, 1764, 1696 and the line-number locators) are unchanged; repeated above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| AutomorphicFormsOnReductiveGroups §2.18, cited by §10.7's Needs line, Layer 10's Dependencies and the supplier contract | C₃ (PGSp₆), G₂, SL₂ | `C_G=max⟨ρ,α∨⟩`: C₃ ρ=(3,2,1), coroot e₁+e₂ gives 5, long coroots at most 3; G₂ highest coroot gives 5; SL₂ gives 1, trivial module at Λ=1 excluded by strict inequality | existence of C as §10.7 uses it; §2.18's heading and statement read again at this head | none |
| Title and description: "closes 111 of these declarations", 95 citations + 16 by the consumer | distinct gap tokens per README, merge base against head | 114 dropped in 27 READMEs, 0 added; 95+16=111, plus three contracts the description names apart (gross-volume-rationality; coherent-ext-serre-duality, affine-bundle-compact-shift) | agrees | none |
| Description: "85 new units in 26 supplier roadmaps" | added unit headings per README, diff against main | 82 in 24 roadmaps that drop no gap, 2 in GanGrossPrasadUnitaryGroups (§§2.7a, 3.11a), 1 in GeometricSatakeAndFusionPartII (§7.9): 85 in 26; consumers' own new sections (4) not counted | agrees | none |
| Description: "Citations in 27 consumer roadmaps" | READMEs whose gap-token set shrinks | 27 | agrees | none |
| Description: "README files (51) and seven Lean files" | diff against main | 58 files: 51 README.md, 7 Suggested.lean, in 51 roadmap folders; none outside `TauCetiRoadmap/` | agrees | none |
| Description, for this folder | gap tokens, headings, Lean declarations, suppliers | 13 → 12 tokens (regular-real-unitarity gone, cited as §2.18); 8 lines changed, 0 headings, 0 declarations removed; supplier AutomorphicFormsOnReductiveGroups already on main's list | nothing left unstated | none |
| Description: pins "Tau Ceti `f98bd9c`, Mathlib `9a422c5`" | the manifest at this head | f98bd9c3…, 9a422c5b… | agrees | none |

The rows for the untouched statements stand as in the previous review, of `cd43131`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.7 Needs, Layer 10 Dependencies, supplier contract | AutomorphicFormsOnReductiveGroups §2.18 | yes, at this head (added by this pull request) | yes: the very-regular unitarity theorem with `C_G`, covering split G₂(ℝ) and PGSp₆(ℝ) | its consumers list names this roadmap for §2.18; the supplier's one changed line since `cd43131` is in its consumers list, about AutomorphicSpectralTheory §§7.0b and 7.3, not §2.18 |

- Source locators checked against the text: 0 new; the folder did not change, so no seeded-sample target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: none new; no changed passage names one.
- Cross-roadmap citations resolved: 1 (the table above), at this head; the citation search found none unresolved.
- Dependency check: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed (one form note on the bare `import Mathlib`, not raised). `lake env lean` on Suggested.lean: no output, exit 0. The file declares nothing, so the `#check` comparison and the one-tactic probe have no subject.
- Record: all 11 layers of the merge-base README kept with their titles; 0 headings and 0 Lean declarations removed. Against main the folder changes 8 lines of the README, all for §10.7's citation of §2.18.
- Files changed outside the folder against main: 50 README files and 7 Lean files, all in roadmap folders that are the pull request's own; nothing else.
- Overlaps: one other open pull request changes this roadmap (a marking of the core roadmaps) and the two merge cleanly; none drops an id this README cites or is the only definer of one; this pull request drops no id of this roadmap. Twelve supplier gaps are inherited from main (schematic-centralizers, quasisplit-whittaker, wavefront-all-residue, steinberg-unipotent, rank-one-plancherel, prime-degree-torus-distinction, local-division-characters, isotypic-parabolic, isotypic-compact, schwartz-ext, ramified-spin-factor, bg-spin-integral); the description does not claim to close them, and each can be closed by a new section at the end of the named supplier layer or by a section of this roadmap.

The description was read as far as it is quoted to the review; its closing part (the table of new units among it) was cut and is outside this check.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and MetaplecticAutomorphicForms; the one object the changed passages share is the real unitarity bound, owned by AutomorphicFormsOnReductiveGroups §2.18 and cited by this roadmap and by LocalLanglandsCorrespondenceForG2.

Source independence: 0 passages compared with 0 sources (changed passages only; the folder did not change); largest share GS, as at the previous review (88 of 149 locators); contents not compared, since the diff adds, removes and reorders no layer.

Research link: the local exceptional theta correspondences and Layer 10 are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023); §10.7 is the archimedean step of the globalization in LL §8.4. Rests on the README and on LL §8.4.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence that §10.7 cites: untouched text.
- Salamanca-Riba (1999), cited by the supplier's §2.18 for the classification step: not read here; it belongs to the review of AutomorphicFormsOnReductiveGroups.
- The part of the description after the cut of the quoted text (the table of new units among it).

## Source issues

- none

## For the human reviewers

- none
