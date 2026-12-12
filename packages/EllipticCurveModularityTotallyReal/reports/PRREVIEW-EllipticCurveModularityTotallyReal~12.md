# Review of EllipticCurveModularityTotallyReal (pull request #5277 at f57e67f)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e299e1e`, and this round read the pull request's title and description, which have changed since (35 closed declarations, four Lean files), against the head. Accepted: the description states this roadmap's change correctly (its one requirement on ComplexMultiplicationAndExplicitReciprocity becomes a citation of that roadmap's new §1.4; nothing is removed or renumbered), its new counts agree with the head, and §1.4 still states what §4.3 uses. There are no findings; one small correction and two format notes, all carried from the previous review on untouched text, do not block. The scope and licence points at the end are for the humans who approve.

## C01 — Untouched text: README, §§2.2 and 2.4 and the contracts for GL2ModularityLifting and GL2AutomorphicRepresentationsAndTransfer still declare two supplier gaps

The endpoint §4.4 rests on two statements that no roadmap states: the weight-two lifting theorem over totally real fields (used in §2.2, lines 613 and 627; contract at line 1467) and residual modularity of solvable totally odd representations in a cohomological weight (used in §2.4, line 738; contract at line 1379; both again in the Dependencies of Layer 2, lines 789–790). Both were on `main` before this pull request, which works through other suppliers and does not touch them. A separate pull request would close them as this one closes the third: state the first as a new section at the end of Layer 5 of GL2ModularityLifting, the second at the end of the R17.5 group of GL2AutomorphicRepresentationsAndTransfer, and cite the two sections from §§2.2 and 2.4.

## N01 — Untouched text: README, Conventions, second bullet (lines 71–73): "transported by duality" stands on the wrong side

`TauCeti.det_tateModuleGaloisRepresentation` (`TauCeti/AlgebraicGeometry/EllipticCurve/TateModule/Determinant.lean`) gives the determinant of the Tate module as the cyclotomic character directly; it is `det H¹(E) = ε_ℓ⁻¹` that follows from it by duality. Moving the clause to the `H¹` statement would say this.

## N02 — Untouched text: README, source locators that give line numbers of a text extraction

About 40 lines of the README cite sources as, for example, "LeHung26 lines 364–366" (§4.3) beside the section and page. A reader holding the paper cannot resolve a line of an extraction; the section, theorem and printed page already given are enough, and the line numbers (with the sentence of References that explains them) could go.

## Previous findings

The previous review, of `e299e1e`, had no finding (no R item). Its other remarks:

- C01 (two supplier gaps inherited from `main`) — not repaired: "What GL2ModularityLifting must provide (gap:totally-real-weight-two-lifting)". Untouched text; repeated above as C01.
- N01 — not repaired: "has determinant `ε_ℓ`, which is Tau Ceti's `TauCeti.det_tateModuleGaloisRepresentation` transported by duality". Untouched text; repeated above as N01.
- N02 — not repaired: "LeHung26 lines 364–366". Untouched text; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| ComplexMultiplicationAndExplicitReciprocity §1.4 parts 1, 2 and 4, cited by §4.3 (no statement changed; one cited statement recomputed on a new instance) | `y² = x³ − x` over K = ℚ(√2), `α(x,y) = (−x, iy)` of order 4, g the nontrivial element of Gal(K(i)/K) | `α^*ω = d(−x)/(2iy) = iω`; `α² = (x,−y)`, `[α²] = −1 = i²`; T = ℚ(i) ⊄ K, `[KT:K] = 2`; `ᵍα = (−x, −iy) = α³`, `[α³] = −i = g(i)` | equal; kernel `G_{KT}`, g acts by the nontrivial automorphism of T | none |
| Description, "35 gap declarations become ordinary citations: 24 of the new units, 4 … 1 … 6" against this folder | this folder's diff against `main`; the table of new units | 24 + 4 + 1 + 6 = 35; recount of the 24: 10 + 3 (Inert) + 1 (K-theory) + 1 (this roadmap) + 2 + 2 + 5 = 24; this folder contributes 1 (now §1.4); 0 tokens for that supplier remain, 2 for other suppliers | consistent | none |
| Description, "31 new units in 15 supplier roadmaps", "Citations in 8 consumer roadmaps", "README files (23) and four Lean files" | the table of new units; the pull request's diffstat against `main` | rows 15, units 1+3+3+2+2+1+1+1+6+1+1+1+1+6+1 = 31; consumers 8, this roadmap among them; 27 files changed = 23 READMEs + 4 Lean files, all in the pull request's own folders | consistent | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `e299e1e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §1.4, part 4 | yes, at this head (heading `### 1.4`, between §1.2 and §1.6) | yes: every endomorphism defined over KT, kernel `G_{KT}`, nontrivial action outside it, in characteristic zero | reread at this head; the supplier's folder is unchanged since `e299e1e` |

- Change since `e299e1e`: 0 lines in the folder and 0 lines in ComplexMultiplicationAndExplicitReciprocity; the five files changed elsewhere (four roadmaps) are not cited by any passage this pull request changes in this folder.
- Pull request text, read against this head and the folder's change against `main` (64 lines, README only; 0 headings, 0 layers, 0 Lean declarations removed or added): the title (35 gaps) and every sentence of the quoted description bearing on this folder agree with it. The table gives §1.4 as stated for this roadmap; "ComplexMultiplicationAndExplicitReciprocity §1.4 is followed by §1.6" holds; "No existing statement of a supplier is moved or renumbered" holds for §1.4's layer. The 14 declarations listed as kept do not include this roadmap's two remaining ones, which are against suppliers the pull request does not work through and are not claimed closed. The four Lean files named are the four the diffstat shows; none is this roadmap's.
- Source locators checked this round: 0 (no changed passage; the sampled targets lie in text the previous reviews read).
- Library declarations opened at the pin: 0 new; the *Needs:* line of §1.4 is unchanged.
- Cross-roadmap citations resolved: 1 reread (table above); the tools list no cross-roadmap citation found nowhere, no cited id dropped by an open pull request, and no id of this roadmap dropped.
- Dependency check output: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with two `declaration uses sorry` warnings (lines 58 and 80) and nothing else; unchanged since the merge base. No file outside the pull request's own roadmap folders is changed.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII and EllipticCurveModularityPartIIGL2TypeAbelianVarieties as in the previous review; the field of definition of CM endomorphisms has one owner, ComplexMultiplicationAndExplicitReciprocity §1.4; nothing else shared. The open pull requests that conflict with this one do so in other folders only; the id added twice (SmoothRepresentationsOfLocalGroups §SR.5.4) is not cited by this roadmap.

Source independence: changed passages only; none changed since `e299e1e`, so 0 passages compared this round (an earlier review compared 3 passages with 2 sources, none shared); largest share LeHung26, 17 of 43 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorem of Breuil–Diamond 2014; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, OpenAI26 as read.

## Not verifiable

- The end of the description, after the point in its note on CompletedCohomologyAndLocalGlobalCompatibility §5.15 where the copy read is cut.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26 (17 of 43 linked locators), is a discussion draft of 7 October 2026 whose Theorem 1.1 is conditional on OpenAI26, also an unrefereed 2026 preprint. FLHS15 and BD14 are refereed.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
- Conditional endpoint: §4.4 still depends on two statements that GL2ModularityLifting and GL2AutomorphicRepresentationsAndTransfer do not contain (C01); the third is closed here by ComplexMultiplicationAndExplicitReciprocity §1.4.
