# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `1aad0c0`: the folder is byte for byte as the previous review read it, and this round reads the pull request's title and description, which changed since, against this head. For this folder they are right: the new-units table lists §10.8, the Sources note gives its locators and the two added references, the Overlap note describes the second statement of the local converse theorem, and the counts in the title and the description agree with the change and with each other. No finding, no small correction, one format note carried from the previous review, not blocking. The second owner of the local converse theorem (LocalFactorsOfTwistsAndTypes §6.4) stays on record as a deferred finding. Nothing is left for the human reviewers.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators (106 lines of the README). Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.8 local converse theorem for generic `GL_n` (the unit the description's table, Sources and Overlap notes cite) | n = 1 (range `r ≤ max(1, n − 1) = 1`), twist τ = π⁻¹; n = 2, trivial against Steinberg, twists by characters χ | n = 1: `γ(s, 1, ψ) = ε·(1 − q^(−s))/(1 − q^(s−1))` is 0 at s = 0; `γ(s, μ, ψ)`, μ = π′π⁻¹ ≠ 1, is not (ramified: a monomial; unramified: zero only at `q^(−s) = μ(ϖ)⁻¹ ≠ 1`), so π = π′. n = 2: both sides `γ(s + 1/2, χ, ψ)·γ(s − 1/2, χ, ψ)`; only Steinberg is generic | holds at n = 1 with the stated range; genericity is needed, as its Check says | none |

The rows for the untouched statements stand as in the previous review, of `1aad0c0`.

No section of the README changed since `1aad0c0`, so no *Needs:* line or supplier citation is in a changed section and the table of supplier citations has no row.

- Changed lines in the folder since `1aad0c0`: 0. Against `main` the folder's change is `README.md` alone (34 insertions, 7 deletions): §10.8, the SmoothRepresentationsOfLocalGroupsPartII contract, the references JL18 and CHEN06; no heading or Lean declaration removed; 11 layers at the merge base, none removed or retitled.
- Pull request's text against this head, read in full from the live description: the change against `main` is 58 files, 51 `README.md` and 7 `Suggested.lean`, in 51 roadmap folders, nothing outside `TauCetiRoadmap/`, as "README files (51) and seven Lean files" says. The new-units table has 26 rows and 85 units, as "85 new units in 26 supplier roadmaps" says; 95 declarations turned into citations and 16 closed by statements of the consumer (2 + 1 + 9 + 1 + 2 + 1) give the title's 111. The Sources note (HEN02 §1.9, first Corollaire; JL18 Lemmas 3.2–3.3 from CHEN06 Lemma 3.1 and Proposition 3.1; both added to the references) and the Overlap note on §10.8 match the README, whose Scope and ownership names §10.8 as owned; SmoothRepresentationsOfLocalGroupsPartII is named as a roadmap this one cites for the first time.
- Source locators checked against the text: 0; no locator changed, and the seeded targets lie outside the changed passages (there are none).
- Cross-roadmap citations resolved: 2. RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes §6.4, at this head: `n ≥ 2`, equal central characters, every nonarchimedean local field, no citation of §10.8 (and none on `main`), as the Overlap note says, so D01 stands. LocalLanglandsCorrespondenceForG2 at this head cites §10.8, as the README's consumer sentence says.
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (no README of this folder changed since); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Ids this pull request adds to other suppliers that other open pull requests add too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4): the second to merge renumbers its addition and its citations; none is in this folder. Several open pull requests that change other folders of this pull request conflict with it in those folders; none conflicts in this folder, and no id this README cites is dropped by an open pull request.

Source independence: 0 passages compared, changed passages only: the folder did not change since the previous review. Largest share CFK, as in the previous review. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; nothing in the folder changed.

## Source issues

- none

## For the human reviewers

- none
