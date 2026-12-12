# Review of EllipticCurveModularityPartII (pull request #5277 at f57e67f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `e299e1e`, and of the pull request's title and description against this head. The folder is unchanged, and the description now states the conflict with #5337 and the two routes for §6.0e, which repairs the previous small correction. One small correction (the title counts 34 closed declarations where the description and the head give 35) and two format notes carried from the previous review, none blocking; nothing for the human reviewers.

## C01 — The title says 34 declared supplier gaps are closed; the description and the head give 35

A reader of the title alone gets a count that the description contradicts: "35 gap declarations become ordinary citations: 24 of the new units, 4 of sections that `main` already had, 1 of declarations already in the pinned Tau Ceti, and 6 of sections that their consumers now state themselves". The head agrees with the description. Comparing the gap tokens of each README at the merge base `d2ef351` with this head, the tokens that disappear are 2 in ArithmeticKTheoryPartII, 2 in ArithmeticLocallySymmetricSpacesPartII, 13 in CompletedCohomologyAndLocalGlobalCompatibilityPartII, 3 in EllipticCurveModularityPartII, 1 in EllipticCurveModularityTotallyReal, 4 in InertAnticyclotomicCMMainConjecture, 8 in IntegralIwasawaTheoryPartII and 2 in ModpRepresentationsOfGL2OverLocalFields: 35 in 8 consumer roadmaps. The fourth section of `main` in the description's count, ArithmeticKTheoryPartII's `gap:duality-transfer` (now SchemeKTheoryOperations §6.14), is the latest closure, and the title appears to predate it.

The title would read "Close 35 declared supplier gaps, mostly of the Iwasawa theory, Euler system, complex multiplication and local–global compatibility roadmaps".

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Lines 661 and 1072 of the README still cite "Theorem 12.5(1), pp. 221–222"; "p. 221" would match KatoEulerSystems §§5.1 and 5.3. Untouched text, carried from the previous review.

## N02 — §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

"Geometrically connected over ℚ, since the determinant is surjective on their level subgroups" (line 793) is the criterion of ModularCurvesPartII §5.12; the needs line of §6.4 (line 795) lists §§3.9, 5.15, 9.5 and 13.1–13.3 but not §5.12. Adding it would let an implementer find it. Carried from the previous review.

## Previous findings

The previous report had no finding; its remarks:

- C01 — repaired: the description's paragraph on other open pull requests now says "#5337 … conflicts with this pull request in EllipticCurveModularityPartII and KatoEulerSystems. Both replace the two labelled-class declarations of EllipticCurveModularityPartII §6.0e", with both routes and the rebase rule.
- N01 — not repaired: "Theorem 12.5(1), pp. 221–222" at lines 661 and 1072; N01 above.
- N02 — not repaired: the needs line of §6.4 (line 795) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, not §5.12; N02 above.

## Verified sound

The diff since `e299e1e` changes no statement of the folder; the row is for the statement of §6.0e that the description's account of `gap:kato-labelled-reciprocity` cites.

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e contract (line 1072 and its Check): plus period `L_({p})(f,1)γ⁺`, removed Euler factor `(p+1−a_p)/p` | 11a1 at p=7, a_7=−2, L(f,1)≈0.2538; general p∤N; 37a1 | (7+1+2)/7=10/7; 0.2538·10/7=0.36257, README "about 0.3626". Hasse: \|a_p\|≤2√p<p+1, factor ≠0. 37a1: L=0 gives 0 | consistent; the law detects L(f,1)≠0 and does not supply it, as the description says |

The rows for the untouched statements stand as in the previous review, of `e299e1e`.

No section of the folder changed, so no changed section cites another roadmap; the citations the description relies on were resolved again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e (lines 661, 663, 1072) | KatoEulerSystems §2.0 | yes, "2.0 Labelled classes at conductor m" | yes, as verified at `e299e1e` | KatoEulerSystems and PadicFamilies are unchanged in this pull request since `e299e1e` |
| §6.0e | KatoEulerSystems §4.1 | yes, "4.1 Admissible coefficient places and the CM boundary" | yes, as verified at `e299e1e` | |
| §6.0e | KatoEulerSystems §§5.1, 5.3 | yes, "5.1 The rational Kato zeta morphism", "5.3 Critical interpolation of the canonical map" | yes, as verified at `e299e1e` | KatoEulerSystems names §6.0e as consumer and owner of the finiteness of `A_f(ℚ)` |

- Folder against the previous head: `git diff e299e1e f57e67f` on the folder is empty; the folder's change against the merge base is 18 insertions and 15 deletions, the three gap closures the description names (two on KatoEulerSystems §§2.0 and 5.3 with §§4.1 and 5.1, one stated in §6.4), one contract heading renamed, no layer or declaration removed.
- Title and description against the head: 35 tokens removed in 8 consumer READMEs (24+4+1+6); the table of new units sums to 31 in 15 suppliers; 23 READMEs and four Lean files changed (27 files); the docstring sentence of this folder's `Suggested.lean` names KatoEulerSystems §§2.0 and 5.3; `continuous_subtype_val` becomes `continuous_subtypeVal` in the two Lean files named; the README holds no gap token and no "must provide" contract. One mismatch: C01. The description has no summary block; it was read at its full length from the pull request, including the part past the worker's cut.
- Trial merges with the open pull requests that change this README: `f5fdcf5` (#4628), `1a9bcd5` (#4629) and `7c3a59e` (#5337) each conflict in it; the description names all three with the rebase rule. #5417 merges cleanly.
- Two adders of one id: SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856; the second to merge renumbers its addition and its citations (the description says so).
- Dependency check: `depcheck: 35 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else.
- Outside the folder: only the pull request's own 22 other roadmap folders. Sources: no locator added or changed and no seeded target lies in a changed passage, so none was re-read.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty); Hecke operators on the Jacobians of the mixed Borel and Cartan-normalizer curves: owner this roadmap §6.4, built on ModularCurvesPartII §§13.1–13.2; rank zero of `A_f(ℚ)`: owner this roadmap §6.0e at this head, which #5337 would move and the description now says so; nothing else shared.

Source independence: changed passages only, 0 passages changed in the folder, so none compared; largest share Kato2004, about 20 of some 85 locators by a pattern count, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
