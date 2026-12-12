# Review of AutomorphicCongruences (pull request #5289 at 26362ff)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `96926fa`, so this round reads the pull request's title and description, which did change, against this head. Both describe the change to this roadmap correctly, and the new title's count of 41 agrees with the description's own breakdown. No findings; one small correction (the twenty supplier gaps inherited from `main`), no format notes, nothing for a human to decide.

## C01 — Twenty supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent` and `gap:gl2-essential-vectors`. This pull request adds none and closes one (the `p = 3` freeness, now PadicLocalLanglandsForGL2Qp §6.12). The repair for each is the same: state it in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it.

## Previous findings

The previous review, of `96926fa`, had no findings (no R-numbered point). Its one small correction:

- C01 (earlier) — not repaired: the twenty inherited gap declarations stand (20 distinct tokens in the README at this head); written again as C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.8, `p = 3`: PadicLocalLanglandsForGL2Qp §6.12 with §5.8(iii) is the input of Nakamura's Theorem 4.7 (the statement the description's §6.12 row cites) | `p = 3`; `ρ̄ = (μ ∗; 0 1)` over `𝔽₃`, `μ` unramified quadratic | `ω` has order `p − 1 = 2`, so `(ε ∗; 0 1) ⊗ ω = (1 ∗; 0 ε)`: one exclusion covers both; `h⁰ = h² = 0`, Euler characteristic `−1`, so `h¹(μ) = 1` and the nonsplit `ρ̄` exists | consistent | none |
| Title: "Close 41 declared supplier gaps" | the description's bullets | 32 citations + 2 stated in the consumer + 2 settled in AdicCoefficientsAndComparisonsPartII + 5 closed in CstConjectureForDaggerVarieties = 41 | agrees | none |
| Description: counts for the whole change | units in the table, files, folders | units 11+6+3+3+2+1+2+1+1+3+1+1 = 35 in 12 suppliers; 24 READMEs + 4 `Suggested.lean` = 28 files; 12 suppliers + 13 consumers − 1 in both = 24 folders | agrees with the head | none |
| Description: this roadmap | diff of the folder against the merge base | 22 lines of the README (10 added, 12 removed): six citations of §6.12 replacing `gap:paskunas-p3-freeness`, the contract paragraph become an import, the anchor line before §2.15 removed; no heading, layer or declaration changed | the row "PadicLocalLanglandsForGL2Qp §6.12 … AutomorphicCongruences" and the note on the unlinked anchor agree | none |
| Anchor line before §2.15 | links in any roadmap, on `main` and at the open heads | 0 links; the only occurrence of the anchor is the line itself in this README on `main` | removal harmless, and stated | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `96926fa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 (no section changed since `96926fa`; cited by the description) | PadicLocalLanglandsForGL2Qp §6.12 | yes (added by this pull request; unchanged since `96926fa`) | yes: fixed-determinant freeness and reducedness at `p = 3` | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §5.8 | yes | yes: (iii), the determinant splitting | — |

- Change since `96926fa`: 0 lines in the folder. Outside it, six files of five other folders of the pull request changed; of the suppliers this roadmap cites only LocalGaloisDeformationRings is among them, in the *Needs:* lines of its §§0.2 and 0.4 and its Layer 0 Dependencies, none of which this roadmap cites (it cites §§1.1, 3.4, 6.12, 8.3, F.2.5, F.2.9).
- Seeded sample: none of the fifteen targets lies in a changed passage (there is none); no locator is flagged as unverified by a change.
- Supplier text reread at this head: the statement, Checks and *Needs:* line of PadicLocalLanglandsForGL2Qp §6.12, and its consumer line naming §§3.1, 3.5, 3.7 and 3.8 of this roadmap.
- Record: against the merge base no heading removed or added, 9 layers unchanged; `Suggested.lean` unchanged, declares nothing, so there is no declaration for a `#check` or a one-tactic probe.
- Library declarations opened: none (the change to this folder names none).
- Automatic checks: all passed on this folder at this head; `depcheck: 35 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line; `lake env lean` on `Suggested.lean` exits 0 with no message; every file changed outside this folder lies in a folder the pull request names as its own; a trial merge of this head with `main` is clean.
- Pull request text: read whole, as it stands on the pull request (title, prose, tables, notes for review). It says that the change revises roadmaps on `main` by citations and new units, names this roadmap as the consumer of §6.12, states the removed anchor line, and accounts for each change made outside this folder since `96926fa` (the Tau Ceti declaration named in DeformationAndDerivedPatchingAlgebra §3.2, the *Needs:* lines of LocalGaloisDeformationRings §§0.2 and 0.4, the five closures in CstConjectureForDaggerVarieties, the two in AdicCoefficientsAndComparisonsPartII, the new §4.4 of LocalGaloisDeformationRingsPartII). The open revision that divides layers into sections conflicts in this README, and the description gives the rule (whichever merges second takes `main` in).
- Overlap check: read ModularIwasawaMainConjectures, BeilinsonFlach, ModularIwasawaMainConjecturesPartII; shared objects: the `p = 3` type-module freeness, owner PadicLocalLanglandsForGL2Qp §6.12; Nakamura's universal zeta morphism, owner this roadmap §3.7.

Source independence: changed passages only; no passage changed since `96926fa`, so none compared in this round (the earlier review of `70e695e` compared 4 changed sentences with 2 sources, none shared); largest share FW, 44 of 178 linked locators; contents not compared (no layer added, removed or reordered).

Research link: Layer 3 is Nakamura's (2020) universal zeta morphism, used by Fouquet–Wan (2021) for their universal-family and pointwise main conjectures (§§4.3, 4.5); the change supplies its `p = 3` input through Paškūnas (2016) Proposition 2.33, as FW's remark after Theorem 3.6 says. Rests on README §§3.1, 3.7 and FW p. 24.

## Not verifiable

- The twisting proposition of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin that Nakamura's proof of Theorem 4.7 cites is not among the cached texts; the passage from fixed to free determinant stands as checked earlier against PadicLocalLanglandsForGL2Qp §5.8(iii).
- The description's statements about the other folders of the pull request (beyond the counts above and the list of what changed since `96926fa`) belong to the reviews of those folders and were not checked here.

## Source issues

- **Misprint** in NAK at Theorem 4.7, p. 67: the freeness assertion writes the type rings with `t` in place of the inertial type; it should be `R^cr_p(k, τ)` and `R^st_p(k, τ)`; affects nothing.

## For the human reviewers

- none
