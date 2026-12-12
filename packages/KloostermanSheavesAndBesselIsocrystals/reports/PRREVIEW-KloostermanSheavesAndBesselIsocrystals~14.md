# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5289 at ad44e75)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `cc53cfa`, so this round reads the pull request's title and description against this head. Accepted, with no finding: the title's count of 41, the 35 new units in 12 suppliers, the 17 declarations listed as open, the 28 files changed and everything the description says of this roadmap (two new supplier sections cited, nine declarations kept) agree with the head. Two format notes are carried over, none blocking; nothing is left for a human to decide.

## N01 — The contract bullet for §RD.3.54 (line 2544) stands among the gap contracts, away from the RD.3 bullet that lists the other RD.3 sections used

Moving it beside that bullet would let a reader find it there.

## N02 — In the §1.22 contract bullet (line 2458) `N` names a level, while the Conventions reserve `N` for the principal nilpotent

"Of some level" would avoid the clash.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `cc53cfa`) had no finding; its small correction and format notes are accounted for here.

- C01 — not repaired: deferred (D01)
- N01 — not repaired: the §RD.3.54 bullet is still at line 2544, after the Xu–Zhu Proposition 2.9.4 contract; raised again as N01.
- N02 — not repaired: line 2458 still reads "of level `N` modulo a central lattice `Ξ`"; raised again as N02.

## Verified sound

| Statement | Instances tried | Values on the README or description side | Values on the head, source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| §6.3 (cites §RD.6.99): irregularity of `Ad` at `∞` is at most `r` | `SL₂` (`r=1`, `h=2`); `G₂` (`r=2`, `h=6`) | `dim(Lie H)/h = r + r/h < r + 1` | `3/2 < 2`, so `≤ 1`; `14/6 < 3`, so `≤ 2`; `dim = r(h+1)` in general | Agree; none |
| §6.4 (cites §RD.6.99): Swan conductor of the standard object of `SL_{2n+1}` is `1` | `n = 1, 2` | rank `2n+1`, breaks `≤ 1/(2n+1)`, irregularity `≤ 1` | `3·(1/3) = 1`; `5·(1/5) = 1`; §RD.6.99 needs coefficients algebraic over `ℚ`: `F = ℚ(π)` after `y = ux` | Agree; none |
| Description: title's 41 | Its own bullets | 41 | 32 citations + 2 stated in a consumer + 2 settled + 5 closed in a consumer | Agree; none |
| Description: "35 new units in 12 supplier roadmaps" | Rows of its table | 35 in 12 | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35; 12 rows | Agree; none |
| Description: "These 17 stay declared" | Rows of the table, by consumer | 17 | 3 + 1 + 1 + 1 + 1 + 2 + 5 + 1 + 1 + 1 = 17 | Agree; none |
| Description: files changed | Diff against the base | 24 READMEs, 4 Lean files | 28 files: 24 `README.md`, 4 `Suggested.lean` (the four folders it names) | Agree; none |
| Description: declarations kept by this roadmap | Gap tokens of the README | 2 in the table, 7 in the closing paragraph (3 + 2 + 1 + 1) | 9 distinct tokens: 5 on PadicDifferentialEquationsAndRigidCohomology, 2, 1, 1 | Agree; none |
| Description: new units for this roadmap | §RD.3.54, §RD.6.99 at this head | cited in §3.4 and §§6.3–6.4, the second after a unit rescaling | Both headings exist in the supplier; its consumer line names §3.4 and §§6.3–6.4; §6.3 has `y = ux`, `\|u\| = 1` | Agree; none |
| Description: CstConjectureForDaggerVarieties keeps 3 + 12 + 1; AdicCoefficientsAndComparisonsPartII keeps 2 | Gap tokens at this head | 16; 2 | 16 distinct tokens; 2 distinct tokens | Agree; none |

The rows of the previous review for untouched statements stand as in the previous review, of `cc53cfa`.

No section of this folder changed, so there is no table of supplier citations for this round.

- Source locators checked against the text: 0 (no passage changed; none of the fifteen sampled targets lies in a changed passage).
- Library declarations opened: none (no Lean change).
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology §RD.3.54 and §RD.6.99 (headings, statement and hypotheses of §RD.6.99 read) and its consumer line for this roadmap; that supplier's folder is unchanged since `cc53cfa`.
- Merge base against head: no layer, item, heading or Lean declaration removed, retitled or added; 64 lines of the README differ.
- Changes outside the roadmap folders the pull request names as its own: none. The files changed since `cc53cfa` lie in five of those folders, each with a review of its own; what the description says of them (the Tau Ceti declaration named in DeformationAndDerivedPatchingAlgebra §3.2, the new §0.10 of CstConjectureForDaggerVarieties, §4.4 of LocalGaloisDeformationRingsPartII) is at the head.
- Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; nine supplier declarations inherited from `main` (D01). `lake env lean` on `Suggested.lean` (unchanged) gives four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Overlaps: the conflicts of the two tree-wide open pull requests lie in other folders; the third merges cleanly; no cited id is dropped; the id three pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3) is not cited by this roadmap: the second to merge renumbers its addition and its citations.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology; no passage changed, nothing shared.

Source independence: changed passages only; 0 passages changed, so none compared; largest share Xu–Zhu; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; §§6.3–6.4 are Xu–Zhu's monodromy theorem. From the README overview and Xu–Zhu §§4.3, 4.5.

## Not verifiable

- The description past the cut of the quoted copy: outside this check.
- The description's split of the 32 citations into 26 of new units and 6 of statements `main` already had, across thirteen consumers, was not recounted consumer by consumer; the totals above were.

## Source issues

- none

## For the human reviewers

- none
