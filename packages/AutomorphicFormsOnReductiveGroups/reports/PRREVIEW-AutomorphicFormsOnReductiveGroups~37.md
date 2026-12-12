# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in the folder since `4276caa`, with the pull request's title and description read against this head. There is no finding. One small correction: the description names §6.9 without saying that this pull request adds it, while calling §7.8 new in the same sentence. Two format notes are carried from the previous review, none blocking. The two points for the human reviewers stand.

## C01 — The description calls §7.8 new but not §6.9, which this pull request also adds

A reader of the sentence "sp2g-lowest-weight-modules of AutomorphicFormsOnReductiveGroups §6.9; siegel-adelic-lift of its new §7.8" takes §6.9 for a section the roadmap already has on `main`, as the eleven citations "of sections that `main` already had" are. It is not: Layer 6 on `main` ends at §6.8 ("Scalar holomorphic discrete series"), and the heading "6.9 Unitary lowest-weight modules of Sp₂g(ℝ)" is one of the fourteen this pull request adds to the folder. The text that would be right: "sp2g-lowest-weight-modules of AutomorphicFormsOnReductiveGroups' new §6.9; siegel-adelic-lift of its new §7.8".

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## N02 — Two supplier contracts that the README already has on `main` remain declared

The Banach density of compact-finite vectors (on CompactGroups) and the reductive enveloping centres (on LieHighestWeight) are still written as contracts the supplier is to meet. They are unchanged by this pull request and do not block; the repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it, or state it here if it is special to this roadmap.

## Previous findings

The previous report had no finding (R) and no small correction; its format notes are accounted for here.

- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.
- N02 — not repaired: the two contracts inherited from `main` stay declared; written again above as N02.

## Verified sound

The folder did not change, so the rows are for the statements the description cites.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.9 unitarity criterion `k_g≥g−u−v/2` (cited by the description for LevelOneAutomorphicFormsForClassicalGroups) | `g=2`: `(1,0)`, `(1,1)`; `g=4`: `(2,2,1,1)`; scalar `(m,…,m)`, `g=2,3` | `(1,0)`: `u=v=1`, `0≥1/2` false; `(1,1)`: `1≥0`; `(2,2,1,1)`: `1≥1`; scalar: `m≥0`, matching the integral Wallach points `0,1,…` and `m>(g−1)/2` | agrees with the Checks and with the Wallach set |
| §6.9 infinitesimal character and lowest type | general `g` | `ρ_n=((g+1)/2)_i`, `ρ_c=((g+1−2i)/2)_i`, so `ρ_n−ρ_c=(i)_i`; `k+(ρ_c−ρ_n)=(k_i−i)_i`; `(1,1)`, `g=2`: `(0,−1)`, singular | as stated |
| §7.8 `K∞`-covariance and the `Δ` Check | `g=1`, `κ_θ`, `diag(y^{1/2},y^{−1/2})` | `J(κ_θ,i)=−i sin θ+cos θ=e^{−iθ}`, so factor `e^{ikθ}`; `J=y^{−1/2}`, `(y^{−1/2})^{−12}=y⁶`, point `iy` | as stated |
| Description: §6.9 and §7.8 against `main` | Layer 6 and 7 headings on `main` | `main`: §§6.5–6.8 and §7.7 last; head adds §6.9 and §7.8 | §7.8 "new" true; §6.9 unmarked: C01 |
| Description: GanGrossPrasadUnitaryGroups cites §§2.23, 2.11, 2.24 | its README at this head; its labels on `main` | the three archimedean labels are on `main` and gone at the head; §2.23 (lines 201, 213), §2.11 (360, 438), §2.24 (354) cited; headings exist here (lines 520, 618, 633) | agree |
| Description: PadicFamiliesPartII keeps this roadmap for §§6.5–6.6 | its README at this head | cites §6.x at lines 341–355, 1167–1314; one contract on §6.6 stays declared, as on `main` | agree |
| Description: "README files (51) and seven Lean files" | diff against `main` at this head | 51 `README.md`, 7 `Suggested.lean`, 51 folders, nothing outside `TauCetiRoadmap/` | agree |

Rows for untouched statements stand as in the previous review, of `4276caa`.

No changed section cites another roadmap, so there is no table of supplier citations this round.

- Source locators checked against the text: 0; nothing in the folder changed and the README flags no locator as unverified. Seeded sample: none of the fifteen targets lies in a changed passage.
- Library declarations opened at the pin: none needed; `Suggested.lean` is unchanged and its one elaborated signature keeps all its binders.
- Cross-roadmap citations resolved: the consumers' citations of §§2.11, 2.23, 2.24, 6.9, 7.8 and 6.5–6.6 that the description names (GanGrossPrasadUnitaryGroups, LevelOneAutomorphicFormsForClassicalGroups, PadicFamiliesPartII at this head).
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the one `sorry` warning (line 47).
- Record check: 8 layers at the merge base and at the head, none removed or retitled; 14 headings added, 0 removed; 0 Lean declarations removed. The seven lines the folder replaces against `main` are entries of dependency, supplier and reference lists that gain text.
- Title and description against the head: the title's count and the sentences on this roadmap agree with the head except for C01. The description was read as far as the copy supplied goes.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII as in the previous review (the folder is unchanged); no id cited here is dropped by an open pull request and none is dropped here; nothing shared beyond the ownership recorded there (§2.6 here; finite-place classification and Shintani lift in AutomorphicSpectralTheory §§7.0b and 7.3).

Source independence: changed passages only; 0 passages compared with 0 sources (no passage of the folder changed); largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1; §§6.9 and 7.8 are the dictionary Chenevier–Taïbi (2019) use in their §5.2. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).
- The description's counts of 85 new units, 26 supplier roadmaps and 27 consumer roadmaps were not recounted row by row, and neither was "its other 22 contracts" for GanGrossPrasadUnitaryGroups (its README at this head has 23 distinct contract labels, 12 fewer than on `main`; whether one of them is counted elsewhere was not settled). The part of the description after the cut of the supplied copy was not read.

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
