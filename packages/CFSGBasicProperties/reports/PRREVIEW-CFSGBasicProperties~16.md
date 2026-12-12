# Review of CFSGBasicProperties (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the six lines changed since `90aa369`: three citations of ChevalleyGroups, in the *Needs:* lines of §§2.1 and 5.1 and in the Layer 2 dependencies, now read "Layers 2–5" where they read "C2–C5". The change is the text `main` already has, it reached the branch by the merge of `main`, and each new citation resolves to a layer of ChevalleyGroups that states what is used; no statement changed. Accepted: no finding, no small correction, two format notes on untouched text; nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry, in a separate pull request if you prefer?

## N02 — ChevalleyGroups is now cited in two styles

Lines 418, 512 and 776 say "Layers 2–5"; the build table (line 126), §2.1 (line 409, "C2 to C5"), Scope and ownership (line 1590) and the supplier contract (line 1736) still say "C2–C5". Both resolve, since ChevalleyGroups keeps a table sending each former milestone C*k* to Layer *k*, and `main` has the same mixture, so nothing is asked of this pull request; one style would save a reader the lookup.

## Previous findings

The previous report (of `90aa369`) had no finding and no small correction; its one remark was a format note.

- N01 (previous) — not repaired: no Bourbaki entry in the References; untouched text, repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.1 Check, the `SL₃` commutator (the statement beside the changed *Needs:* line), against ChevalleyGroups §3.1 | `x₁₂(a) x₂₃(b) x₁₂(a)⁻¹ x₂₃(b)⁻¹`; `a = 0`; the pair `x₁₂`, `x₁₃` | product: `1+aE₁₂+bE₂₃+abE₁₃`, then `1+bE₂₃+abE₁₃`, then `1+abE₁₃`; `a = 0` gives `1`; `E₁₂E₁₃ = E₁₃E₁₂ = 0` | equals `x₁₃(ab)`; same commutator order `x_α x_β x_α⁻¹ x_β⁻¹` as ChevalleyGroups §3.1 | none |
| "ChevalleyGroups Layers 2–5" against the former "C2–C5" | the supplier's table of former milestones; its layer headings at this head and on `main` | C2→Layer 2, C3→Layer 3, C4→Layer 4, C5→Layer 5; headings `## Layer 2` … `## Layer 5` present in both copies | same four layers under either name | none |

The rows for untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.1 | ChevalleyGroups Layers 2–5 | yes | yes: root subgroups for every root (§2.4), torus (§2.5), Frobenius (§§2.8, 5.2), commutator formula (§3.1), Weyl group (§3.3), Bruhat decomposition and Tits system (§3.4), points and generation (§§4.4–4.5), graph automorphisms (§5.3) | on `main`; transport route only |
| §2.1 | CFSGStatement §3.1 | yes | yes: the equivalence `e_d` from `TauCeti.ValidLieTypeIndex.AmbientGroup` to the canonical points, matching simple root subgroups and torus and intertwining the Steinberg maps | on `main` |
| Layer 2 Dependencies | ChevalleyGroups Layers 2–5; CFSGStatement §3.1 | yes | yes, as for §2.1 | names only what §2.1 cites |
| §5.1 | ChevalleyGroups Layers 2–5 | yes | yes: the ambient root and Bruhat statements, with the exceptional isogenies of §5.4 for the half-Frobenius maps | transport route only |
| §5.1 | CFSGStatement §3.1 | yes | yes, as for §2.1 | on `main` |

- Folder change since `90aa369`: 6 lines (3 insertions, 3 deletions), all in the README, all the replacement of "C2–C5" by "Layers 2–5"; the three lines are identical to `main`'s lines 418, 512 and 776. Against the merge base the folder's change is as before: 27 lines added, 2 removed, one heading added (§8.5), 13 layers, none lacking or retitled, 0 Lean declarations changed.
- Changes outside the folder against the merge base: 51 README files and 7 `Suggested.lean` files, all in the roadmap folders the pull request owns; the many files that differ from `90aa369` came with the merge of `main`.
- Pull request text: the title and the description's statements about this roadmap (the citation of the new §8.5 by LevelOneAutomorphicFormsForClassicalGroups, the paragraph on §4.2 and the reference entry, the table row "§8.5", "README files (51) and seven Lean files") agree with this head; `main` still names `TauCeti.CosetTable.index_eq_of_check` at two places, as the description says. The three changed lines are `main`'s and need no mention.
- Cross-roadmap citations resolved: 5 (table above), in ChevalleyGroups and CFSGStatement at this head and on `main`; the tools' list of citations found nowhere is empty.
- Elaboration of `Suggested.lean`: 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else.
- Automatic checks: all pass; the note on the bare `import Mathlib` is form only and raises nothing. Dependency check output: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none that only an open revision defines, no second adder of §8.5; the open pull requests it lists conflict with this one only in other roadmap folders.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (as in the previous review; the change touches no ownership).

Source independence: changed passages only: 3 passages compared with 0 sources (each is a citation of another roadmap's layers and carries no source locator); none shared; largest share in the changed passages: none, 0 locators changed; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The seeded sample lies in text unchanged since `90aa369` and was not reread in this incremental round.

## Source issues

- none

## For the human reviewers

- none
