# Review of CFSGBasicProperties (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e022175`, so this round read the pull request's title and description against the folder's change and this head. The description now states the §4.2 change (the Tau Ceti declaration named for the equality case of the coset-table bound), which repairs the previous small correction, and every sentence it writes about this roadmap agrees with the head. Accepted: no finding, no small correction, one format note carried over from untouched text; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## Previous findings

The previous report (of `e022175`) had no finding; its remarks were one small correction and one format note.

- C01 (previous) — repaired: the description now reads "In CFSGBasicProperties, besides §8.5 and the reference entry for the source it cites, §4.2 names `TauCeti.CosetTable.index_eq_iff_injective` … the statement of §4.2 is unchanged." No new problem.
- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 average characteristic polynomial of `Co0` (the statement the description cites) | subgroup `{±1}` on rank 24; `t = 0`; odd `j` | `{±1}`: `((t−1)²⁴+(t+1)²⁴)/2`, `t²²` coefficient `C(24,2) = 276`, odd coefficients cancel; `Co0`: `t²²` coefficient `0`; at `t = 0` mean of `det` is `1` | agrees with `t²⁴+t¹⁶+t¹²+t⁸+1`; Checks true and separate `Co0` from `{±1}` | none |
| Description's sentence on §4.2 against the pin and `main` | pin statement of `TauCeti.CosetTable.index_eq_iff_injective`; search of the pinned Tau Ceti for `index_eq_of_check`; README on `main`, lines 613 and 639 | pin: `H.index = k ↔` the point map is injective, for a checked table; `index_eq_of_check`: 0 occurrences at the pin; `main` has it at both lines, head has the new name at both | sentence true in each clause | none |
| Description's counts against the change | files changed from the merge base; rows of the "New units" table | 51 README files, 7 `Suggested.lean` files, no other file; 26 supplier rows, 85 units, among them "CFSGBasicProperties, §8.5"; 95 + 16 = 111 | title and counts agree | none |

The rows for untouched statements stand as in the previous review, of `e022175`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | CFSGBasicProperties §§4.5, 8.2 | yes | yes: complete conjugacy data; the Conway generators | own layers, unchanged since `e022175`; no changed section cites another roadmap |

- Folder change since `e022175`: 0 lines. Against the merge base: README 27 lines added, 2 removed; 1 heading added (§8.5), none removed or retitled; 13 layers, none lacking; 0 Lean declarations changed.
- Pull request text: the live description was read in full for this roadmap. Its statements about this folder: the citation of §8.5 by LevelOneAutomorphicFormsForClassicalGroups (resolved in that README: its §8.9 Check and *Needs:* line, its ownership list and its supplier contract name §8.5), the paragraph on §4.2 and the reference entry, the table row "§8.5". All agree with the head; no change to this folder is left unstated (no section removed or renumbered, no Lean declaration changed, no supplier added or dropped).
- Library declarations opened at the pin: `TauCeti.CosetTable.index_eq_iff_injective`, `index_le`, `finiteIndex` (`GroupTheory/Coset/Table.lean`); `LinearMap.trace_exteriorPower_map` (`LinearAlgebra/ExteriorPower/Trace.lean`); Mathlib `FDRep.average_char_eq_finrank_invariants` (`RepresentationTheory/Character.lean`).
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5; the open pull requests it lists conflict with this one only in other roadmap folders.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the folder did not change).

Source independence: changed passages only: 0 passages changed since `e022175`, so 0 compared with 0 sources; none shared; largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `e022175` and was not reread in this incremental round.

## Source issues

- none

## For the human reviewers

- none
