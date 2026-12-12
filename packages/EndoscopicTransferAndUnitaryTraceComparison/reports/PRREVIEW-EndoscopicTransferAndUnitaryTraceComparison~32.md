# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4276caa` (0 lines), so this round read the pull request's title and its full live description against this head. Every sentence of the description about this roadmap agrees with the head: the eight new units (§§2.18–2.22, 3.20, 6.30, 12.23), the corrected owner of character extension (LocallyCompactAbelianGroups §1.4), the citations of EtaleDualityAndPerverseSheaves by section, and the renumbering to §2.22. No finding. One small correction (the description does not say that #3027 and five other open pull requests conflict with this one in this README, and where) and the two format notes of the previous review, none blocking; one licence question is left for the human reviewers.

## C01 — The description does not state the conflicts of #3027, #4186, #4189, #4349, #4355 and #4396 with this pull request in this README

A reader who rebases one of these on the other learns from the description only that #4628 and #4629 conflict in EndoscopicTransferAndUnitaryTraceComparison; the sentence on #4172 ("#4186, #4189, #4349, #4355, #4396, #4628 and #4629 add the same §2.17, so they meet `main`'s section, not this one") reads as if the first five met this README without conflict, and #3027 is described for seven other READMEs but not for this one. Trial merges of this head with the live heads give otherwise. #3027 (at `7978d12`) conflicts in three places: the opening paragraph of §7.10a, the last interface bullet and the route of §8.2, and the EtaleDualityAndPerverseSheaves entry of the supplier contracts. In each, both pull requests replace the names `TauCeti.EtaleDuality.CohCorr`, `CohCorr.rgammac` and `CohCorr.comp` by a citation of that roadmap's §§6.2–6.4, in different words (#3027 writes `Hom_c(K,K)`, `RΓ_c(u)`, `Tr_c`, `LT_β`). #4186, #4189, #4349, #4355 and #4396 (and #4628, #4629) each conflict in one place, the paragraph of Scope and ownership on adelic measures: they write "AdelicAlgebraicGroups Layer 2" for "AA.2", while this pull request rewrites the same sentence to name LocallyCompactAbelianGroups §1.4 as the owner of character extension.

The description has room for about 850 more characters, so a short sentence in the note on corrected owners would do, for example: "#3027 makes the same `CohCorr` correction in §7.10a, §8.2 and the EtaleDualityAndPerverseSheaves contract in other words, and #4186, #4189, #4349, #4355, #4396, #4628 and #4629 rename AA.2 in the Scope sentence this pull request rewrites; the heads conflict there, and whichever merges second keeps one wording of the correction, with LocallyCompactAbelianGroups §1.4 as the owner."

## N01 — Two dependencies of the new units are still missing from the dependency lists

The Needs line of §6.30 (line 2768) does not list §1.8, whose CM field `F = F⁺F₀` part `(c)` uses, and Layer 2's Dependencies (line 1112) do not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs (its Needs line, line 1080, cites it).

## N02 — The AdelicAlgebraicGroups contract still gives the range §§2.1–2.4, of which only §§2.2 and 2.4 are cited

No section of the README cites AdelicAlgebraicGroups §2.1 or §2.3 (this pull request removed the one citation of §2.1, in the Needs line of §6.3), while the supplier contract (line 5686) keeps "§§2.1–2.4 and 4.1". Writing "§§2.2, 2.4 and 4.1" would match the parenthesis that follows it.

## Previous findings

- none: the previous report (of `4276caa`) had no finding and no small correction. Its format notes N01 and N02 are not applied (the folder is unchanged) and are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §6.3 (route and Needs changed by this pull request; cited in the description's note on corrected owners): a Hecke character of `C_F₀` extending `ω_F₀/ℚ`, by LocallyCompactAbelianGroups §1.4 | `F₀ = ℚ(i)`, `ω = χ_{−4}`; infinity component `z/|z|` on `ℂ^×` | `χ_{−4,∞}(−1) = −1`; `(z/|z|)` at `−1` is `−1`, at `t > 0` is `1`: norm exponent 0, angular exponent 1 (odd) | agrees with the route's last sentence; §1.4 states that every continuous character of a closed subgroup of an LCA group extends, which is what is used |
| Description, table of new units: 85 units in 26 suppliers; this roadmap §§2.18–2.22, §3.20, §6.30, §12.23 | row sums of the table; headings added against `main` | 26 rows, sum 85; this roadmap 5 + 1 + 1 + 1 = 8; headings added at this head: 8, the same ids | agrees |
| Description: "README files (51) and seven Lean files" | files changed against the merge base | 51 `README.md`, 7 `Suggested.lean`, nothing outside `TauCetiRoadmap/` | agrees |

The rows for the untouched statements stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 | LocallyCompactAbelianGroups §1.4 | yes, on main | yes | restriction of characters to a closed subgroup is surjective and open; applied to `C_ℚ ⊂ C_F₀` |
| §6.30 | LocallyCompactAbelianGroups §1.4 | yes, on main | yes | extension from the closed subgroup `HU` of the idele class group |
| §7.10a | EtaleDualityAndPerverseSheaves §§6.1–6.5 | yes, on main | yes | as in the previous review; no `CohCorr` name remains in the README |

- Folder against `4276caa`: 0 lines changed; against `main` (merge base `c62fffa`): 213 insertions, 10 deletions, 0 headings removed, 8 added, no Lean declaration changed, as the description says.
- Description claims about this roadmap checked at the head: Scope and ownership names LocallyCompactAbelianGroups §1.4 (line 5628); route and Needs of §6.3 (lines 2185, 2196); Layer 6 dependencies; the AdelicAlgebraicGroups contract no longer lists character extension (line 5686); the LocallyCompactAbelianGroups contract names §6.3 and §6.30 (line 5704); §7.10a (line 3052) and the supplier contract (line 5711) cite §§6.2–6.4 by section. LocallyCompactAbelianGroups is not named in the README on `main` (0 occurrences), so "cited for the first time" holds.
- Consumer citations named in the description resolve at this head: IgusaVarietiesAndTorsionConcentrationPartII cites §6.30; CountingBundlesAndHallAlgebrasOfCurves §3.20; ExcursionOperatorsAndSpectralActionPartII §§2.18–2.22 (none of §2.17) and keeps its declared contract on linear independence of characters; ScholzeFunctorAndModpCohomologyOfTheLubinTateTower §12.23; GeometricSatakeAndFusionPartII §1.6; AbelianSurfacesModularity §11.0h.
- The five files changed outside the folder since `4276caa` (AbelianSurfacesModularity, AdelicAlgebraicGroups, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensions, ShimuraVarietiesPartII) change no line that cites this roadmap; the AdelicAlgebraicGroups change is one Needs line of its §4.15, not a section this roadmap uses.
- Trial merges of this head with the live heads of #3027, #4186, #4189, #4349, #4355, #4396, #4628, #4629: each conflicts in this README, at the places given in C01.
- Dependency check: `depcheck: 35 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged, declares nothing (its docstring says why no headline is statable) and elaborates with no error or warning; there is no declaration for `#check` or the one-tactic probe.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared.

Source independence: 0 passages compared with 0 sources (changed passages only): the folder has no changed passage since the previous review. Contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new §§2.18–2.22 are harmonic-analysis inputs of Hansen (2026). Rests on the README summary and references.

## Not verifiable

- The seeded-sample targets (§§1.5, 1.13, 3.15, 4.5a, 4.9a, 4.10, 7.10, 8.13, 8.22, 10.2, 10.9, 10.19, 11.0a, 11.0b, 11.0f) are not changed by this pull request since the head the previous review read and were not re-verified in a review of the change.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
