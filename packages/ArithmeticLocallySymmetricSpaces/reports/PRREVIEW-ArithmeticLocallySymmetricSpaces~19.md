# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 90aa369)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4276caa` (0 lines), so this round read the pull request's title and description against the folder's change and this head. Every sentence of the description about this roadmap agrees with the head: the three new units ALS.4.14, ALS.4.15 and ALS.6.5, KTheoryLowDegrees as a supplier cited for the first time, and the move of `Suggested.lean` to Tau Ceti's Cartan-involution predicate with the *In Tau Ceti:* line of ALS.0.1. Accepted with no finding and no small correction; one format note is carried over, not blocking. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (README lines 5031–5032) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4819) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## Previous findings

The previous report (of `4276caa`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (line 5031). Repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Description, "the pinned Tau Ceti defines the Cartan-involution predicate of ALS.0.1 … states existence and conjugacy … on Tau Ceti's predicate" | folder diff against the merge base; elaboration at this head | 1 Lean declaration removed (`IsCartanInvolution`), 2 theorems kept with `TauCeti.IsCartanInvolution`; *In Tau Ceti:* line names `GL_n`, transpose-stable subgroup, product, `SL_2`, identity and `GL_n` items | agrees |
| Description, new-units table row "§ALS.4.14, §ALS.4.15, §ALS.6.5" | headings added against the merge base | 3 added, 0 removed; 9 layers before and after; contents line reads ALS.4.11–4.15 and ALS.6.1–6.5 | agrees |
| Description, "Roadmaps cited for the first time by a supplier: … KTheoryLowDegrees (ArithmeticLocallySymmetricSpaces)" | README on `main` and at this head | 0 occurrences of KTheoryLowDegrees on `main`; at the head: Needs line of ALS.6.5, Layer ALS.6 dependencies, scope paragraph, contract entry | agrees; AdelicAlgebraicGroups was a supplier already, only its §4.2 is new |
| Description, "A new unit cites only a source and locator that the consumer's or the supplier's README already gave" | ALS.4.15, ALS.6.5 | CG18 §5.3.1 and Lemma 5.9(3), pp. 58–61 stands in ALS.4.12 on `main`; CG18 Remark 9.3 stands in AutomorphyLiftingBeyondTaylorWiles on `main` (README line 759); ALS.4.14 cites [Kos61] as ALS.4.5 does | agrees |
| ALS.6.5, Gaussian binomial identity (cited by the description's row) | `n = 2`; `n = 3`, `q = 2` | `(1+t)(1+qt) = 1 + (1+q)t + qt²`, right side `[2,1] = 1+q`, `q[2,2] = q`; `(1+t)(1+2t)(1+4t) = 1 + 7t + 14t² + 8t³`, right side `7`, `2·7`, `8` | equal |
| `IsCartanInvolution.exists`, `.conj` on Tau Ceti's predicate | `𝔾_m`: `θ = t⁻¹`, `θ = id` | twisted points `{z : z⁻¹ = z̄} = U(1)`, compact; `{z = z̄} = ℝˣ`, not compact | existence witnessed by inversion; the identity excluded, as the README says |

The rows of the previous review for the untouched statements stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ALS.0.1 | AdelicAlgebraicGroups AA.3.7 | yes, at this head, `### 3.7 Subgroup containment and orbit maps` | yes, as in the previous review | unchanged since `4276caa` |
| ALS.6.5 | KTheoryLowDegrees §11.6 | yes, `### 11.6 Characters of arithmetic lattices` | yes, as in the previous review | folder unchanged since `4276caa` |
| ALS.6.5 | AdelicAlgebraicGroups §4.2 | yes, `### 4.2 Strong approximation and arithmetic closures` | yes, as in the previous review | the one line of AdelicAlgebraicGroups changed since `4276caa` is the Needs line of its §4.15, which this roadmap does not cite |

- Title and description: read in full as they stand on the pull request (the prose, the new-units table of 26 suppliers, the notes for review); four statements bear on this folder, all four agree with the head. The description has no summary block; the generated blocks were not read.
- Changed since `4276caa`: 0 lines in the folder; outside it, five READMEs, of which only AdelicAlgebraicGroups is a supplier of this roadmap (one Needs line, in §4.15).
- Consumer citations of the new units resolved at this head: LocallyAnalyticRepresentationsOfLocalGroups cites ALS.4.14 (a Needs line and a layer's dependencies, README lines 801 and 815); the three headings exist under those ids.
- Source locators read in the text: 1 (CG18 Remark 9.3, CG18 line 3981); the others stand as read in the previous review.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53). Pins unchanged since `4276caa`.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Seeded sample: no target falls in a changed passage, since none changed; "Shared algebraic Cartan comparison" stands as in the previous review.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; the other open revisions conflict with this pull request in other folders only.

Source independence: changed passages only; no passage changed since `4276caa`, so 0 passages compared at this round (the previous review compared 5 passages with CG18, none shared); largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.14 cites it without a locator, as ALS.4.5 does, and its statement was checked on instances only.
- The description's counts over the whole pull request (111 declarations, 85 units) were not recounted: they concern the other folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
