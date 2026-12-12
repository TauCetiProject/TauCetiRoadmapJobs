# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `90aa369`: the one changed sentence, in the supplier contract for AdelicAlgebraicGroups, now cites "AdelicAlgebraicGroups Layer 1" for adelic group points in place of "AA.1", and that layer exists at this head with that subject. The sentence is the one `main` has, so the folder's change against `main` is as before, and the pull request's title and description are right for this folder. No finding, no small correction, one format note carried from the previous review, not blocking. The second owner of the local converse theorem (LocalFactorsOfTwistsAndTypes §6.4) stays on record as a deferred finding. Nothing is left for the human reviewers.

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
| AdelicAlgebraicGroups Layer 1, adelic group points (the statement the changed sentence cites; §1.2 point topology and restricted-product realization) | `G = GL₁` over ℚ, `H = ℚ[t, t⁻¹]`; the sequence `x_n` with `p_n` at the place `p_n` and 1 elsewhere | Point topology from `R^H`: embedding `x ↦ (x, x⁻¹)`, the idele topology; `x_n → 1` in 𝔸 but `x_n⁻¹` leaves `∏ ℤ_p`, so `x_n ↛ 1`. Restricted product of `ℚ_p^×` along `ℤ_p^×`: same | the layer gives the ideles, not the subspace topology of 𝔸, as the unfoldings here need | none |

The rows for the untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, From TauCetiRoadmap.AdelicAlgebraicGroups | AdelicAlgebraicGroups Layer 1 | yes: "Layer 1: adelic points of algebraic groups", §§1.1–1.7, at this head and on `main` | yes: Hopf-algebra points over the adelic algebra with the point topology, the restricted-product realization (§1.2), rational points (§1.3) | replaces "AA.1", which no heading of that README carries (its ids are AA.1.1–AA.1.6) |
| the same sentence | AdelicAlgebraicGroups §§0.1–0.4 and §§2.2–2.3 | yes, in Layer 0 and Layer 2 | yes, unchanged from the previous review | words unchanged |

- Changed lines in the folder since `90aa369`: 2 (one sentence of the README replaced). The new sentence is word for word the one on `main`, so the folder's change against `main` is still `README.md` alone, 34 insertions and 7 deletions: §10.8, the SmoothRepresentationsOfLocalGroupsPartII contract, the references JL18 and CHEN06; no heading or Lean declaration removed; 11 layers at the merge base, none removed or retitled.
- Pull request's text against this head: the change against `main` is 58 files, 51 `README.md` and 7 `Suggested.lean`, in 51 roadmap folders, nothing outside `TauCetiRoadmap/`, as "README files (51) and seven Lean files" says. The title's 113 is the description's 95 citations plus 18 declarations closed by the consumer; the new-units table has 26 rows, with the row "AutomorphicLFunctionsAndLocalFactorsPartII | §10.8". The Sources note on §10.8 (HEN02 §1.9, JL18, CHEN06) and the Overlap note on LocalFactorsOfTwistsAndTypes §6.4 match the README. The changed sentence needs no mention: it is `main`'s text.
- Source locators checked against the text: 0; the changed sentence has no locator, and the seeded targets lie outside it.
- Cross-roadmap citations resolved: 3. AdelicAlgebraicGroups Layer 1, §§0.1–0.4, §§2.2–2.3 at this head; LocalFactorsOfTwistsAndTypes §6.4 at this head still does not cite §10.8, so D01 stands.
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and ExceptionalThetaCorrespondencesForG2 as in the previous review (the change touches no owned object); one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Ids this pull request adds to other suppliers that other open pull requests add too (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4): the second to merge renumbers its addition and its citations; none is in this folder. Several open pull requests that change other folders of this pull request conflict with it in those folders; none conflicts in this folder, and no id this README cites is dropped by an open pull request.

Source independence: 1 passage compared, changed passages only, with 0 sources: the changed sentence names supplier sections and cites no source; none shared. Largest share CFK, as in the previous review. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; the changed sentence cites none of them.
- The pull request's description beyond what bears on this folder: read for this folder's rows, notes and counts only.

## Source issues

- none

## For the human reviewers

- none
