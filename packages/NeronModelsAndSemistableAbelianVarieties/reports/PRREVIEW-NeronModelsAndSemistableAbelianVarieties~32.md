# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 7 changed lines since `90c0e11`, all on the *Needs:* line of 5.3c, which now cites EtaleCohomologyFoundations by the ids its headings carry (the wording `main` has; the folder still differs from `main` only by §6.15 and its list lines). Each of the six cited sections exists and states what 5.3c uses, and the Euler-characteristic formula of 5.3c was recomputed on six Kodaira types. There is no finding and no format note; one small correction concerns the pull-request description, whose lists of READMEs conflicting with two open pull requests omit this one. Nothing is left for a human to decide.

## C01 — The description's lists of READMEs in which #4628 and #4629 conflict with this pull request omit NeronModelsAndSemistableAbelianVarieties

A maintainer who merges by the description would not expect a conflict in this README. The description says that #4628 "conflicts with this pull request in ten of these READMEs" and #4629 "in eleven of these READMEs", and names them; this roadmap is in neither list. A trial merge of this head with the head of #4628 (`f5fdcf5`) and with the head of #4629 (`1a9bcd5`) conflicts in `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md`, in one hunk each: the *Needs:* line of 5.3c (lines 3108–3110), where `main`, merged into this pull request, cites "EtaleCohomologyFoundations §F.0.4 … §F.1 … §F.3 … §F.4.2 … §F.4.5 … §F.4.4" and those two pull requests write "§§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2" on the line as it was before. Both conflict with `main` itself on that line, and this pull request does not change it: its own edits to this README (§6.15 and the list lines for it) merge cleanly with both.

A sentence such as this would make the description true for this folder: "In NeronModelsAndSemistableAbelianVarieties, #4628 and #4629 conflict on the *Needs:* line of 5.3c, which `main` rewrote and this pull request does not change; they resolve it when they merge `main`." The counts "ten" and "eleven" then need the same re-reading for the other READMEs where a trial merge now conflicts.

## Previous findings

- The previous report (of `90c0e11`) has no finding, no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 5.3c, `χ(E_K̄) = 0` | smooth elliptic fibre | dimensions `(1,2,1)`, `χ = 1 − 2 + 1 = 0` | `H¹ ≅ V_ℓE^∨` of dimension 2 | holds |
| 5.3c, `χ(X_k̄) = m − 1 + ε(E)` | `I_n` (`n ≥ 2`), `I_1`, `II`, `III`, `IV`, `I₀*` | `n`, `1`, `2`, `3`, `4`, `6` | cycle of `n` lines `2n − n`; nodal cubic `2 − 1`; cuspidal cubic `2`; two tangent lines `4 − 1`; three concurrent lines `6 − 2`; tree of five lines `10 − 4` | holds in all six |
| 5.3c with Ogg's formula (5.3e) | `−Art = χ(X_k̄) − χ(X_K̄) + δ` | `m − 1 + ε + δ = m − 1 + f` | Liu 1994, Introduction, p. 51: Artin conductor from étale Euler characteristics and the Swan conductor (liu line 33–40) | consistent |
| 5.3c *Needs:*, §F.0.4 for nilpotent thickenings | multiple component of `I₀*`; cuspidal fibre `II` | "invariance under nilpotent thickenings" | F.0.4: every universal homeomorphism gives an equivalence of étale sites; its Checks name a nilpotent thickening and the cuspidal normalization | covers the use |
| 5.3c *Needs:*, §F.3, §F.4.4, §F.4.5 for finite dimensions | proper curves over `K̄` and `k̄`, `ℓ ≠ p` | finite-dimensional `H^i_ét(Y,ℚ_ℓ)` | F.3: proper finite type over separably closed `k`; F.4.4, F.4.5: separated finite type over separably closed `k`, `ℓ` invertible | hypotheses cover both fibres |
| Headline theorems (`Suggested.lean`) | file unchanged since `90c0e11` | elaborates, `sorry` warnings at lines 68, 83, 112, 124 only | no declaration added, removed or restated | unchanged |

The rows of the previous review for untouched statements stand as in that review, of `90c0e11`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3c | EtaleCohomologyFoundations §F.0.4 (`universalHomeomorphismEtaleEquivalence`) | yes, heading "F.0.4 Étale topological invariance", item of that name | yes: étale sites and cohomology invariant under universal homeomorphisms | on `main` |
| 5.3c | EtaleCohomologyFoundations §F.1 (`finiteCoefficientCohomology`) | yes, item "Finite-coefficient cohomology and coherent actions" | yes: finite-coefficient cohomology with pullbacks, long exact sequences and group actions | |
| 5.3c | EtaleCohomologyFoundations §F.3 (`etaleFiniteness`) | yes, item "Proper constructibility, finiteness and ctf preservation" | yes: finite `H^i` for proper finite type over separably closed `k` | |
| 5.3c | EtaleCohomologyFoundations §F.4.2 (`classicalAdicRealization`) | yes, heading "F.4.2 Classical realization and finite-level cohomology limits" | yes: `RΓ(X,K_Zℓ) ≅ Rlim RΓ(X,K_n)` | the inverse limit over torsion levels |
| 5.3c | EtaleCohomologyFoundations §F.4.5 (`rationalAdicRealization`) | yes, heading "F.4.5 Rational realization and finite-dimensional cohomology" | yes: `ℚ_ℓ`-cohomology, finite-dimensional, with group actions | |
| 5.3c | EtaleCohomologyFoundations §F.4.4 (`adicFiniteness`) | yes, heading "F.4.4 Integral finiteness, perfectness and derived reduction" | yes: finite generation over `ℤ_ℓ` and reduction to level `n` | |
| 5.3c | ArithmeticGaloisRepresentations §6.1 | yes, "6.1 The Tate module" | yes: the Tate-module representation of an elliptic curve and "The elliptic comparison" | unchanged words |
| 5.3c | ArithmeticGaloisRepresentations §3.4 | yes, "3.4 Functoriality" | yes: `Sw(V^∨) = Sw(V)` and `a(V^∨) = a(V)` | unchanged words |
| 5.3c | AbelianSchemesAndArithmeticModuli A3.5, A4.1 | yes, both headings | yes: the pairing `e_n : A[n] × A^∨[n] → μ_n`; the Tate module as inverse system of `A[ℓ^r]` | unchanged words |

- Source locators checked against the text: 1 (Liu 1994, Introduction, p. 51, at the sampled 5.3c, the only sampled target in the changed passage); Milne and Saito at 5.3c could not be read (below).
- Library declarations opened at the pin: none; the change names supplier items only, and no Lean statement is touched.
- Cross-roadmap citations resolved: 10 (the table above), all on `main`, all in roadmaps earlier in the merge order.
- The folder against `main`: 60 insertions and 2 deletions, README only, as at `90c0e11`; the 7 changed lines are `main`'s own wording of the 5.3c line. All 6 layers kept, no heading removed, one added (§6.15).
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised. Elaboration of `Suggested.lean`: `sorry` warnings only.
- Dependency check output: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: the table row "NeronModelsAndSemistableAbelianVarieties | §6.15" and the AbelianSurfacesModularity bullet agree with this head; the conflict lists do not (C01).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations, AbelianSchemesAndArithmeticModuli; nothing shared beyond what the previous review records (AbelianSchemesAndArithmeticModuli owns the Serre–Tate coordinates and Weil pairings that §6.15 cites). No open pull request drops an id this README cites, and none adds a §6.15 here. #4628 and #4629 conflict with this head in this README on one line, which is `main`'s (C01); #4186 and #5417 change it without conflict.

Source independence: changed passages only. One passage (the *Needs:* line of 5.3c) was compared with one source, the supplier's headings; it is a list of section ids and item names and shares nothing else. No layer is added, removed or reordered, so contents were not compared.

Research link: §6.15 supplies the local points at 2 and 3 used for the modularity of abelian surfaces (Boxer–Calegari–Gee–Pilloni 2025, as AbelianSurfacesModularity cites it), resting on Kisin's local constancy (1999, Theorem 5.1) and Serre–Tate coordinates (Katz 1981, Theorem 2.1, through A4.10). The line rests on this README and the consumer's README.

## Not verifiable

- Milne, *Étale Cohomology*, Ch. III, §4, and Saito 1988, §1, cited at the sampled 5.3c in untouched text: no legal copy readable (the book has no open text; Saito's paper is paywalled). The formula of 5.3c was recomputed directly instead.
- Kisin, *Local constancy in p-adic families of Galois representations*, Math. Z. 230 (1999), Theorem 5.1: paywalled and settled as cited by its locator alone; not read.

## Source issues

- none

## For the human reviewers

- none
