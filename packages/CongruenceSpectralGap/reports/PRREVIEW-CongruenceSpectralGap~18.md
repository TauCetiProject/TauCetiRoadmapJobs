# Review of CongruenceSpectralGap (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `4276caa`: the folder is identical, and this round read the pull request's title and description against this head. Both small corrections of the previous review are repaired: the title now counts 111 closed declarations, as the description does, and the conflict paragraph names only #4628 and #4629, which trial merges confirm. No finding and no small correction; two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## N01 — README.md still cites sources by extraction line numbers in 29 lines

The Conventions, §§0.2–0.4, 0.7, 1.2, 2.0, 4.2a–4.2b and 5.3–5.5, the supplier-contract subsections and the References cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N" (for example "rs96 line 3181" in the contract paragraph for AL.3.6.4 and AL.3.3.9). A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`). An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `4276caa`) had no finding (R). Its other remarks:
- C01 — repaired: the description now reads "CongruenceSpectralGap is also edited by #4628 and #4629 … #4186, #4189, #4349, #4355 and #4396 … merge with it in that README without conflict"; trial merges agree.
- C02 — repaired: the title reads "Close 111 declared supplier gaps …", the description's count.
- N01 — not repaired: 29 lines still carry "line N"; written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Folder at this head against `4276caa` | diff of `TauCetiRoadmap/CongruenceSpectralGap/` between the two commits | 0 insertions, 0 deletions | identical | none |
| Description: "also edited by #4628 and #4629 … each of those heads conflicts with this one there" | trial merges of this head with the live heads `f5fdcf5` (#4628) and `1a9bcd5` (#4629) | conflict markers at README lines 348 and 374 of the merged file: the *Needs:* lines of §2.0 and §2.1; nowhere else | true | none |
| Description: "#4186, #4189, #4349, #4355 and #4396 … merge with it in that README without conflict" | trial merges with `f733916`, `4b1f4ef`, `0ab8871`, `e54a662`, `9a9ee1c`; also #2772 `69e4207`, #5417 `60f5288` | 0 conflicts in this README for all seven; the five edit only the two *Needs:* lines of §4.2b (EtaleCohomologyFoundations F.0–F.6 expanded) | true | none |
| Title "111" against description "111" | title; description's breakdown | 95 citations + 16 statements of the consumer = 111 | agree | none |
| Description: `gap:form-rayleigh-core` "closed by §0.4 … label leaves the *Needs:* line" | diff of the folder, merge base to head | route of §0.4 rewritten to the spectral truncation; *Needs:* reads "§§0.2–0.3; SelfAdjointSpectralTheory SA-E01–SA-E13; UnboundedOperators UO-A01–UO-A03 and UO-D06"; no declared contract in the folder | true | none |
| §0.4 equality of infima (the statement the description cites) | model diag(0, 21/100, 1/4) on ℂ³, constants = first coordinate | operator domain = form domain = ℂ³; both infima over mean-zero vectors = 21/100; with constants kept, 0 | agrees with §0.4 | none |
| Description: "README files (51) and seven Lean files" | files changed, merge base to head | 51 `README.md`, 7 `Suggested.lean`; none of the seven in this folder | true | none |
| Supplier folder changed since `4276caa` that this roadmap cites: AdelicAlgebraicGroups | its 1 changed line | a *Needs:* line near line 5243 gains AA.1.7; §§2.2, 3.1, 5.2 (cited here) untouched | no effect here | none |

The rows for the untouched statements stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5a | AutomorphicFormsOnReductiveGroups §4.7 | yes, "Principal-level Maass forms and the adelic Casimir" | yes, as earlier reviews read it | heading resolved this round; no changed section this round |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.9, AL.3.3.10, AL.3.6.4 | yes | yes, as earlier reviews read them | headings resolved this round |
| §2.1 | AutomorphicLFunctionsAndLocalFactors AL.3.9.7 | yes, "The Rankin–Selberg analytic card" | yes, as earlier reviews read it | #3027 adds another AL.3.9.7: the second to merge renumbers its addition and its citations |
| §0.5a | AdelicAlgebraicGroups §§2.2, 5.2 | yes | yes, as earlier reviews read them | untouched by the supplier's one changed line |

- Change read: 0 lines in the folder since `4276caa`; outside it, five READMEs of the pull request's own roadmap folders, of which this roadmap cites only AdelicAlgebraicGroups (row above).
- Pull request text: title and live description (183 lines, read in full where they name this roadmap: the paragraph on statements of the consumer, the conflict paragraph, the paragraphs on #4628 and #4629, the new-units table rows for AutomorphicFormsOnReductiveGroups and AutomorphicLFunctionsAndLocalFactors). Every sentence about this folder holds at this head. The four other contracts of this folder that became citations (of §4.7, AL.3.3.9–AL.3.3.10, AL.3.6.4, AL.3.9.7) fall under the description's count of citations of new units; no supplier is added or dropped.
- Trial merges: 9 live heads; conflicts in this README with #4628 and #4629 only.
- Cross-roadmap citations resolved: 4 rows above; the citation resolver lists none as found nowhere.
- Library declarations opened at the pin: the file of `Set.clippedBottom` is present (N02).
- Dependency check: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check on the folder passed (no `set_option`, no sorry'd data, no declared supplier contract, ids and layers intact); the note on a bare `import Mathlib` is form only and not raised.
- Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79); the file is unchanged.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and AutomorphicLFunctionsAndLocalFactors as in the previous reviews; nothing changed in what they share with this roadmap. The form-core comparison of §0.4 is stated here for the quotient Laplacian and its mean-zero subspace only; UnboundedOperators UO-D06 owns the closed form, its operator and the square-root domain identity, and is cited.

Source independence: changed passages only, 0 passages compared with 0 sources (the folder did not change), none shared. Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390) and §3.3 (Lemma 3.1 p.396); both sentences are untouched.
- The description's counts of 111 declarations, 85 new units and 26 and 27 roadmaps were not recounted one by one; its sentences about the other roadmap folders of this pull request were not checked here: each folder has a review of its own.

Automatic checks set aside as false positives: run by hand without the pull request's other roadmap folders named as its own, the check for changes outside the folder counts 49 files of those folders; they are this pull request's own roadmaps, each reviewed separately, so this is no change outside the work.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
