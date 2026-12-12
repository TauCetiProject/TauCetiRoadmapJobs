# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review with no changed line in the folder since `4276caa`: this round read the pull request's title and description against the head. Every sentence of the description about this roadmap agrees with the head, and the list of READMEs in which #4629 conflicts with this pull request, wrong at the previous review, is now right. Accepted: no finding, no small correction, one format note carried from the previous review (not blocking); nothing is left for a human to decide.

## N01 — Sources are still cited by line numbers of a private text extraction

64 lines of the README carry "H26 line N", "HKW22 line N", "FS24 line N", "FU25 line N" or "KAL18 line N" beside the published locators. A reader with the papers cannot find these. For a separate pull request: keep the theorem, section and printed page, and drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

- The report on `4276caa` had no finding (R).
- C01 (small correction) — repaired: the description now reads "conflicts with this pull request in eleven of these READMEs: AbelianSurfacesModularity, AutomorphicLFunctionsAndLocalFactors, …", the eleven of a comparison of the two heads; AdelicAlgebraicGroups is no longer listed.
- N01 (format note) — not repaired: 64 lines carry "line N" locators; written again as N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) §§2.4, 5.1 *Needs:*, Layer 2 and 5 Dependencies, as the description describes them | EndoscopicTransferAndUnitaryTraceComparison §2.18 | yes, heading at this head | yes | finitely many `G(F)`-classes of maximal tori, `F` local of characteristic 0; this README uses `E/ℚ_p` finite |
| Layer 1 Dependencies, Scope and ownership | SmoothRepresentationsOfLocalGroups §SR.3a.1 | yes | yes | compact and cuspidal representations; unchanged since `4276caa` |
| Scope and ownership, supplier contracts | EndoscopicTransferAndUnitaryTraceComparison §§2.19–2.22 | yes, four headings | yes | unchanged since `4276caa`; the supplier's folder is unchanged too |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| EndoscopicTransferAndUnitaryTraceComparison §2.18 as the contract of this README consumes it (finitely many classes of maximal tori over `E/ℚ_p` finite) | `GL₂(ℚ_p)`, p odd and p = 2; `GL₂(𝔽₂((t)))` | tori ↔ étale quadratic algebras: 1 + 3 = 4 classes for p odd, 1 + 7 = 8 for p = 2; over `𝔽₂((t))` infinitely many Artin–Schreier quadratic extensions | finite in characteristic 0, the supplier's hypothesis; the contract's `E/ℚ_p` is inside it; characteristic p excluded on both sides | none |
| Description: "conflicts with this pull request in eleven of these READMEs" | the eleven names against a comparison of the heads of the two pull requests | 11 named, 11 conflicting, same names; this README among them | true | none |
| Description: SmoothRepresentationsOfLocalGroupsPartII "consumes ExcursionOperatorsAndSpectralActionPartII §§0.0, 3.3 and 4.1–4.3 and comes after it in the merge order" | its supplier contract and §3.2 read; positions in the merge order | contract names §0.0, §3.3, §§4.1–4.3; §3.2 states independence of characters of pairwise non-isomorphic irreducible admissible representations; positions 214 and 320 | true; the gap on character independence stays declared, 8 occurrences at this head | none |

The rows for the other statements stand as in the previous review, of `4276caa`.

- The change since `4276caa`: 0 lines in the folder; five READMEs changed outside it (AbelianSurfacesModularity, AdelicAlgebraicGroups, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensions, ShimuraVarietiesPartII), none of which this README names; the three suppliers this README cites in its changed lines (EndoscopicTransferAndUnitaryTraceComparison, SmoothRepresentationsOfLocalGroups, BunGAndNewtonStrata) are unchanged since `4276caa`.
- Against `main` the folder differs by 25 replaced lines of the README: three gap declarations become citations (elliptic torus representatives → EndoscopicTransferAndUnitaryTraceComparison §2.18, inversion of stable orbital integrals → §2.19, bounded elliptic orbital integrals → §2.22), the Kazhdan contract gains a sentence on §§2.20–2.21, SmoothRepresentationsOfLocalGroups §SR.3a.1 is added; no heading, layer or Lean declaration removed, added or retitled; 11 gap declarations remain, the 11 of D01.
- Title and description read from the live text against the head: the sentence on the Kazhdan contract kept with one sentence; the gap on character independence kept to avoid a two-way citation; the lines shared with #4629 (Layer 0 and Layer 4 dependencies) and the stated order; the edits shared with #5059 (*Needs:* lines of §§2.4 and 5.1, Layer 1, 2 and 5 dependencies, a paragraph of Scope and ownership: each hunk read in the diff against `main`); §2.22 as the number of the section on compact support; "README files (51) and seven Lean files": 51 and 7 in the diff, 58 files in 51 folders; the new-units row "EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22": five headings at this head. All true.
- Cross-roadmap citations resolved: 6 headings (EndoscopicTransferAndUnitaryTraceComparison §§2.18–2.22, SmoothRepresentationsOfLocalGroups §SR.3a.1) and SmoothRepresentationsOfLocalGroupsPartII §3.2 with its contract on this roadmap. Source locators checked: 0 new (no passage changed; the seeded sample falls in no changed passage). Library declarations opened: 0 (the Lean file is unchanged).
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: one warning, `declaration uses 'sorry'` at line 51; the one elaborated signature keeps all its binders.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the list by results and headings is empty); nothing shared. No id this README cites is dropped by an open pull request, and none is defined only by an open revision; the conflict with #4629 in this README is stated in the description with its order, and #5417 merges with this head without conflict.

Source independence: changed passages only; 0 passages compared (no line of the folder changed since `4276caa`); largest share H26, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, Forum of Mathematics, Pi, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, with the inner-form map τ_G; it uses the character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- The description's counts for the whole pull request (111 declarations closed, 85 new units in 26 suppliers, 27 consumer roadmaps, 95 citations) were not recounted; only the file counts and the sentences about this roadmap were read against the head.
- The description's sentences about the other fifty folders, including those on the five READMEs changed since `4276caa`, were not read against their files: each folder has a review of its own.
- The description's statements about the heads of #4186, #4189, #4349, #4355, #4396 and #4628 were not checked against their files.

## Source issues

- none

## For the human reviewers

- none
