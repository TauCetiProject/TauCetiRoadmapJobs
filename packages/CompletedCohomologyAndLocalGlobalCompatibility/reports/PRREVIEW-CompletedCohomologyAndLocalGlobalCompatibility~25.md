# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at d686040)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `21ea728` (0 lines), so this round read the title and description against this head. They describe the folder's change as it is: three new units §§5.13–5.15, three corrected sentences of §5.1, ArithmeticGaloisDuality §D7.5 as the new supplier of §5.15, and the order against the other open pull requests that edit this folder. No finding and no small correction; one carried format note, not blocking. Nothing is left for a human to decide.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2437, and the source line, line 2446), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `21ea728`) had no finding and no small correction. Its one remark:

- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13, and its source line reads "EP, Lemmas 2.3, 2.5, 2.6, 2.8 with its proof, 2.9 and 2.14–2.17"; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Description: "31 new units in 15 supplier roadmaps" | the rows of its table of new units | 1+3+3+2+2+1+1+1+6+1+1+1+1+6+1 = 31; 15 rows | agree | none |
| Description: "README files (23) and four Lean files" | diffstat against the base | 27 files: 23 `README.md`, 4 `Suggested.lean` (EllipticCurveModularityPartII, IntegralIwasawaTheory, NoncommutativeAndEquivariantIwasawa, ModpRepresentationsOfGL2OverLocalFields) | agree | none |
| Description: "Nine existing sentences of suppliers are corrected" | its own list | 6 (IntegralIwasawaTheory 1, Polylogarithms 1, SelmerIwasawaCohomology 1, §5.1 here 3) + 1 (KatoEulerSystems) + 2 (DeformationAndDerivedPatchingAlgebra) = 9 | agree; the three of §5.1 are the three changed lines of the folder's diff | none |
| Description: thirteen declarations of the Part II closed | its bullets | 2 (§5.13) + 8 (§§5.14, 5.15; four other suppliers' six units) + 3 stated in the consumer = 13 | agree | none |
| Description: this folder's row "§§5.13–5.15" and "The other changes to suppliers are entries added to their own lists" | folder diff against the base: 70 insertions, 5 deletions | headings added: §§5.13, 5.14, 5.15 and two supplier-contract subsections; changed old lines: 3 in §5.1, the Layer 5 Dependencies and Downstream consumers lines grown at their end; 4 references | agree; no heading or Lean declaration removed | none |
| §5.13, second Check (cited by the description's note on §5.13) | `H = ℤ/2`; p odd; `p = 2` | p odd: `e_± = (1 ± σ)/2`, `e_+ + e_− = 1`, `e_+e_− = (1 − σ²)/4 = 0`; trivial character sends `e_−` to 0. `p = 2`: `k[σ]/(σ² − 1) = k[σ]/(σ − 1)²`, local | Check true in both cases | none |
| §5.13(3), fixed central character, against Gabriel | Chapter IV, §3 | Theorem 3 on printed p. 392, Corollary 1 on p. 393 (products of indecomposable projectives, each `A·e`), quotient ring pseudo-compact in the proof of Corollary 3, p. 394 | locators and statement agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `21ea728`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | ArithmeticGaloisDuality §D7.5 (*Local duality over finite and local coefficient fields*) | yes, on main; this pull request does not change that folder | yes: perfect pairing for κ finite over `ℚ_p` | unchanged since the previous review |
| §5.15 | LocalGaloisDeformationRings §1.18 | yes, at this head | yes: completed local ring at a closed point, power series ring when `H² = 0` | unchanged |
| §5.15 | LocalGaloisDeformationRings §3.4 | yes, at this head | yes: deformation ring of fixed type | unchanged |

- Source locators checked against the text: 3 (GABRIEL62, Chapter IV, §3: Theorem 3, Corollary 1, proof of Corollary 3; GABRIEL62 lines 2725, 2769, 2812–2817, printed pages 392–394 read from the running heads). Of the fifteen sampled targets, none lies in a changed passage, since the folder did not change; §5.13 was reopened because the description's note rests on it. The README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares no theorem (its docstring says why).
- Cross-roadmap citations resolved: 3 supplier units (above) and the Part II citations of §§5.13–5.15 in its `*Needs:*` lines, all present at this head.
- Record: 7 layers at the merge base and at the head; no layer or heading removed or retitled.
- Changes outside the folder: 26 files in the 22 other folders the pull request names as its own; none elsewhere. Since `21ea728`: five files in four of those folders.
- Dependency check: `depcheck: 35 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: title, the prose of the description (read in full on the live text, including the part after the notes on §§5.14–5.15) and its table of new units checked against this folder's change. The paragraph on other open pull requests names #4628 and #5337, which also edit this folder, with the rule "whichever merges second is rebased on the first"; neither conflicts with this head in this folder.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the earlier reviews and the folder has not changed since; nothing shared. Local Tate duality over a finite extension of `ℚ_p` is owned by ArithmeticGaloisDuality and cited. The second §SR.5.4, of #4856, concerns SmoothRepresentationsOfLocalGroups, and the description names it: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: none in the folder since `21ea728`; 1 passage (§5.13(3) and its source line) compared again with 1 source (GABRIEL62), none shared; no new source locator, so no share to report; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The description's claims about folders other than this one (the count of 24 citations of new units, that the four Lean files build, the conflicts it reports in other READMEs) were not checked here; each folder has its own review.
- EP, CEGGPS, BIP, IYE and NAK14 were not reopened this round: the sampled targets §§5.12 and 5.14 lie in text the earlier reviews read against them and that has not changed.

## Source issues

- **Misprint** in CEGGPS at §4.22, the paragraph before Corollary 4.26, p. 70: the source says Z acts by `ξ⁻¹` on the smooth category and by ξ on the compact one; it should be ξ on the smooth side and `ξ⁻¹` on the compact side for the group action, as its p. 67 implies; affects nothing.
- **Misprint** in EP at Lemmas 2.6 and 2.9, pp. 343–344: the source says that tensoring a capturing family with any finite-dimensional W preserves capture; it should require W ≠ 0, since the zero family captures no nonzero module; affects nothing.

## For the human reviewers

- none
