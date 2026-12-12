# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `1aad0c0`, so this round reads the pull request's title and description against this head and rechecks the supplier sections the folder cites. Accepted, with no finding: every sentence of the description about this roadmap holds at the head, and the sections of AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups and AutomorphicSpectralTheory that it cites stand as cited. There is one small correction (the description's paragraph on this roadmap names four of the nine contracts the change closes here) and two format notes carried over on untouched text; nothing is left for the human reviewers.

## C01 — The description's paragraph on this roadmap names four of the nine contracts the change closes in it

A reader who sets the paragraph beside the folder's diff finds nine "must provide" paragraphs removed and only four explained. "In AutomorphicSpectralTheoryPartII, gaps quotient-height-comparison, cusp-fiber-bounds, deep-cusp-uniqueness and quotient-neighborhood-volumes … become citations of that roadmap's new §3.9" is true, but against `main` the same README also replaces tempered-characters-in-torus-strips, kostant-centralizer, generic-tensor-semisimplicity and k-type-growth by citations of AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13 and 2.14, and central-character-affine-lattice by AdelicAlgebraicGroups §4.15 (levi-central-character-lattice), in the *Needs:* lines and routes of Layers 1, 3 and 4, their dependencies and the two supplier contracts; the route and *Needs:* line of §3.1 also gain AutomorphicSpectralTheory §1.1. The description mentions these units only in the table of new units, without the roadmap that uses them.

One sentence added to that paragraph would do: "Five more of its contracts become citations of new units: tempered-characters-in-torus-strips, kostant-centralizer, generic-tensor-semisimplicity and k-type-growth of AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13 and 2.14, and central-character-affine-lattice of AdelicAlgebraicGroups §4.15; seven contracts stay declared, as on `main`."

## N01 — Untouched text: the Summary (line 3) and the route of §2.1 (line 492) say the roadmap follows a source

"it follows Beuzart-Plessis, Chaudouard and Zydor" and "Follow Lemma 2.4.3.1". Possible rewordings: "uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor" and "Use the argument of Lemma 2.4.3.1".

## N02 — Untouched text: Scope and ownership (line 1563) gives ModularCurvesPartII §1.4a the bold title **Lattice sigma function**

At this head that section is headed "Sigma, quasi-periods and the oriented Legendre relation". Use that title or drop the bold.

## Previous findings

The review of `1aad0c0` had no finding (no R-numbered point). Its other remarks:

- N01, N02 — not repaired (the folder is unchanged); written again above.
- C03 of the review before it (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Deferred findings

- D01 — stands

## Verified sound

**Adversarial table.** The diff changes no statement; the rows are for statements the description makes about this folder and for sections the unchanged text cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: §3.1's archimedean condition "excludes in GL₂(ℝ) the conjugates of O(2) by nontrivial upper unipotent elements" | K=n(x)O(2)n(−x), x≠0, diagonal torus T | n(−x)diag(a,b)n(x)=[[a,x(a−b)],[0,b]]; orthogonal only if a=b=±1, so T∩K={±1}, not the maximal compact {±1}² of T; x=0 gives {±1}² | true: the involution fixing K does not stabilise T | none |
| Description: "README files (51) and seven Lean files" | diff of the pull request against its merge base | 58 files changed: 51 `README.md`, 7 `Suggested.lean`, in 51 folders, none outside `TauCetiRoadmap/` | equal | none |
| Description: pins "Tau Ceti `f98bd9c`, Mathlib `9a422c5`" | README line 1577 and `lake-manifest.json` | f98bd9c3c208…, 9a422c5b432b… in both | equal | none |
| Description: contracts of this folder that become citations | "must provide" paragraphs removed against `main`; old labels left in the README | 9 removed (4 on AdelicAlgebraicGroups §3.9, 1 on its §4.15, 4 on AutomorphicFormsOnReductiveGroups §§2.10, 2.12–2.14); 0 old labels left; 7 stay | the paragraph names 4 of 9 | C01 |
| Description: #4628 and #4629 rewrite "SpectralManifolds SM3" in the *Needs:* lines of §§2.5 and 2.18 only, disjoint from this change | both heads (`f5fdcf5`, `1a9bcd5`) against this head | each changes exactly lines 602 and 911; this pull request changes line 923 (Layer 2 dependencies), which keeps "SM3"; trial merge of each: auto-merged, no conflict | true | none |

The rows for untouched statements stand as in the previous review, of `1aad0c0`.

- Seeded sample: no target falls in a changed passage (there is none); no source locator was reread this round.
- Supplier sections resolved at this head: AdelicAlgebraicGroups §3.9 with its four named targets and §3.1 (untouched by the 637 lines that folder changed since `1aad0c0`, which come from the merge of `main` and one *Needs:* line of §4.15); §4.15 levi-central-character-lattice, whose statement is unchanged; AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13, 2.14 with `tempered_infChar`, `kostantCentralizer_free`, `kostantCentralizer_annihilator`, `tensor_generic_semisimple`, `dim_le_casimir`, `isotypic_mult_le`, `isotypic_seminorm_le` (one hunk changed there since `1aad0c0`, at line 1550, outside these sections); AutomorphicSpectralTheory §1.1.
- No changed section cites another roadmap, so there is no citation table this round.
- Dependency check: `depcheck: 35 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else.
- Against `main`: 96 lines of the README (36 insertions, 60 deletions); no heading, layer or Lean declaration removed, renamed or added.
- Title and description: read in full as they stand on the pull request, including the part after the first 20,000 characters. Sentences about this folder: the first bullet's reference to §3.1, the paragraph on this roadmap, the sentence on #4628 and #4629, and the table row "AdelicAlgebraicGroups §2.8, §3.9, §4.15"; none is contradicted by the head.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared (their scopes were read in the review of `1aad0c0`; this round reread only the sections this folder cites, and the folder's own text is unchanged). #4628 and #4629 change two *Needs:* lines of this README and merge with this head without conflict; #5417 changes only `metadata.toml`. The ids that several pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the folder has none, so 0 passages compared; largest share bplzz, 47 of 91 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- The description's counts for the whole pull request (111, 85 units in 26 suppliers, 27 consumers, 95 = 84 + 11, 7, 16) and its paragraphs on the other roadmaps were not recounted here; only the file counts and the sentences about this folder were.

## Source issues

- none

## For the human reviewers

- none
