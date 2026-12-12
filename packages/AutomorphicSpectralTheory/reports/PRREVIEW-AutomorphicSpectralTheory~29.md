# Review of AutomorphicSpectralTheory (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of 14 changed lines since `90aa369`: seven *Needs:* and prose lines whose supplier citations were re-pointed when `main` was merged into the branch (VonNeumannAlgebras Layer 4, AdelicAlgebraicGroups §§0.1–0.3, and the order of the items in the *Needs:* line of §0.50). Each re-pointed citation resolves to a section that states what is used, and the folder's change against `main` is the same 113 insertions and 7 deletions as before. No finding; one small correction (a section id of AutomorphicLFunctionsAndLocalFactors that no longer exists, on two of the changed lines and three others) and two carried format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — "AL.3.10.1 (Curve additive analysis)" names an id that AutomorphicLFunctionsAndLocalFactors does not have

A reader who looks up AL.3.10.1 finds nothing: in AutomorphicLFunctionsAndLocalFactors, on `main` and at this head, the group AL.3.10 ("Curve arithmetic and the unramified pure realization") begins at AL.3.10.2, and "Curve additive analysis" is AL.0.6.1, in Layer AL.0. The title in parentheses still leads to the right section, so no statement is affected. The id stands in five places, all `main`'s text: the first paragraph and the *Needs:* line of §1.10a (lines 987 and 999, the second among the lines this round changed), the route and the *Needs:* line of §6.24 (lines 3369 and 3398), and the supplier contract "From ArithmeticLocallySymmetricSpaces and the automorphic roadmap targets" (line 3899).

Writing AL.0.6.1 in those five places would make them resolve. #4628 and #4629 already write "§AL.0.6.1" in the *Needs:* lines of §1.10a and §6.24, and the first of these is where each now conflicts with this head a second time (the conflict is `main`'s own with those heads, which the description states); taking their text for that line settles two of the five.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged. "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here" (Scope and ownership). SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies), while the *Needs:* line of §1.12 lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `90aa369` had no finding.

The other remarks of that review: N01 and N02 not repaired; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.10a (its *Needs:* line and last prose sentence changed): `vol(F\𝔸_F)=q^(g−1)` when `vol(𝒪_v)=1` | `g=0` (`ℙ¹`), `g=1` | `vol = vol(∏𝒪_v)·#H¹(𝒪_X)/#H⁰(𝒪_X) = q^g/q`; `g=0`: `1/q`; `g=1`: `1`; formula gives `q^(−1)`, `q^0` | true | none |
| §1.10a: `|a|_𝔸=q^(deg a)` with `deg(a)=−Σ deg(v)v(a_v)` | `a=ϖ_v` at a place of degree `d`; `a∈F^×` | `|ϖ_v|=q^(−d)`, `deg=−d`, `q^(deg a)=q^(−d)`; principal divisor of degree 0 gives `|a|=1` | true | none |
| §0.9 (its *Needs:* line changed): trace on the trace class, conjugate-first inner product | rank one `x=|u⟩⟨v|`; `diag(1/n²)`; `diag(1/n)` | `Tr x=Σ⟨e_i,u⟩⟨v,e_i⟩=⟨v,u⟩`; `Σ1/n²=π²/6`; `Σ1/n=∞`, `Σ1/n²<∞`: Hilbert–Schmidt, not trace class | agrees with VonNeumannAlgebras V4.Core | none |
| Folder's change against `main` after the merge | diffstat against `origin/main` | 113 insertions, 7 deletions, 5 headings added (§§0.52, 2.26, 2.27, 4.21, 4.22), 0 removed; as at `90aa369` | the 14 lines are `main`'s text | none |
| Description: #3027 conflicts in the Layer 4 dependencies only; the supplier rows merge | trial merge with `382c87f` | 1 hunk (their polynomial-bound sentence, our §§4.21–4.22 clause); rows at 3875, 3876, 3877 | true | none |
| Description: #4628, #4629 conflict in the last sentence of the Layer 4 dependencies; they "conflict with `main` and do not contain it yet" | trial merges of `f5fdcf5`, `1a9bcd5` with this head and with `main` | this head: 2 hunks each (Layer 4 dependencies; *Needs:* of §1.10a); `main` alone: 1 hunk each, the §1.10a line | true as qualified | none |
| Description: the other heads merge without conflict in this README | trial merges with `f733916`, `4b1f4ef`, `0ab8871`, `9cbf87e`, `60f5288` | 0 hunks in this README, five times | true | none |

The rows for the untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | VonNeumannAlgebras Layer 4, early analytic prefix | yes: "Layer 4: Preduals, normality, and normal representations", label V4.0.Fields | yes: measurable fields of separable Hilbert spaces on standard σ-finite spaces from countable fundamental sections, measurable sections | re-pointed from "V4" |
| §0.2 | VonNeumannAlgebras Layer 4, early analytic prefix | yes, V4.0.Fields | yes: square-integrable sections modulo a.e. equality, complete direct integral | re-pointed |
| §0.3 | VonNeumannAlgebras Layer 4, early analytic prefix | yes, V4.0.Fields | yes: essentially bounded operator fields, essential-supremum norm, decomposable operators | re-pointed |
| §0.9 | VonNeumannAlgebras Layer 4, complex trace and Hilbert–Schmidt pairing | yes, V4.Core | yes: trace on the trace class of OI-B29–B30, cyclicity, Hilbert–Schmidt pairings | re-pointed |
| §0.9 | OperatorTheory/OperatorIdeals OI-B29–OI-B41, OI-B83 | yes | yes: nuclear gauge, Hilbert–Schmidt family, trace-class endpoint | unchanged part of the line |
| §0.50 | AutomorphicFormsOnReductiveGroups §§3.4–3.5 | yes | yes: restricted tensor products and finite corners; spherical lines and Flath factorization | unchanged part |
| §0.50 | SmoothRepresentationsOfLocalGroups SR.1–SR.4 | yes, four layers | yes: Hecke algebras, induction, admissible representations, spherical representations | unchanged part |
| §0.50 | AdelicAlgebraicGroups Layer 0 | yes: "Layer 0: restricted products of Haar measures" | yes | the item "§1.10a for function-field specialization" now stands before it and reads as this roadmap's §1.10a, which exists |
| §0.50 | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes | yes: restricted tensor realizations for `GLₙ` | unchanged part |
| §1.10a | AdelicAlgebraicGroups §§0.1–0.3 | yes: "0.1 Borel structure and local normalization", "0.2 Compatible measures on principal pieces", "0.3 Products, transport and changes of normalization" | yes: Borel structure on Mathlib's restricted product, restricted product of Haar measures, changes of normalization | re-pointed from "AA.0.1–AA.0.3", an id form that roadmap does not use |
| §1.10a | AutomorphicLFunctionsAndLocalFactors AL.3.10.1 (Curve additive analysis), AL.0, AL.R.3 | AL.3.10.1: no such id; the title is AL.0.6.1; AL.0 and AL.R.3 yes | yes, at AL.0.6.1 and AL.R.3 (rational unipotent quotients) | C01 |
| §1.10a | AlgebraicCurves Layers 0–5 and 9 | yes | yes: places, Riemann–Roch (Layer 4), local components (Layer 5), residues (Layer 9) | unchanged part |
| §1.10a | ReductiveGroups Layer 7; ReductiveGroupsPartII RG2.0, RG2.4 | yes | yes: structure theory; topologies on rational points; Cartan and Iwasawa decompositions (RG2.4.4) | unchanged part |

- Change since `90aa369`: 7 insertions, 7 deletions in `README.md`, all brought by merging `main`; `Suggested.lean` unchanged.
- Cross-roadmap citations resolved on the changed lines: 13 (table above); 12 resolve by id, 1 by title only.
- Description sentences about this roadmap read against the head: 9, as in the previous review, and the sentence on heads that do not contain `main` yet; none contradicted. The description has no summary block.
- Trial merges: 8 open heads (#3027, #4628, #4629, #4186, #4189, #4349, #4396, #5417).
- Changes outside roadmap folders of the pull request: none; 58 files, each under a roadmap folder.
- Source locators checked this round: 0; the diff changes no locator and no statement, and the seeded targets lie in passages the diff does not change (of §0.2 only the *Needs:* line changed).
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. Three open heads conflict with this README, and the description states each with its order.

Source independence: changed passages only; 7 changed lines compared, each a list of supplier citations with no source wording; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request, its counts and its sentence on roadmaps that cite each other in loops: each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces. The check on changes outside the folder, run for this folder alone, counts the other roadmap folders of this pull request, which are its own.

## Source issues

- none

## For the human reviewers

- none
