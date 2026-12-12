# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `be62bee`, all of them citations that the merge of `main` rewrote: AdelicAlgebraicGroups by layer, EtaleCohomologyFoundations and ModularCurves by section, and the Hilbert sign prescription by its Tau Ceti declaration. Every rewritten citation resolves, to a heading of the supplier at this head or to the declaration at the pin, and states what the citing section uses; no statement changed. No finding; one small correction (two sentences still give the sign prescription a name the pin does not have) and no format note. Nothing is left for a human to decide.

## C01 — Two sentences still name the Hilbert sign prescription `exists_hilbertSymbol_eq_neg_one_iff_pair`, which no pinned library declares

A reader who searches the pinned Tau Ceti for that name finds nothing, and the README now names one theorem in two ways. The *Needs:* lines of R17.3.10 and R17.3.11 (lines 2105 and 2115) cite Tau Ceti `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite`, which is the declaration at the pin (`TauCeti/NumberTheory/QuadraticForm/Global/SignPrescription.lean`). The "Ramification realization" paragraph (line 1353) and the Scope and ownership paragraph on quaternion classes (line 3735) still write "GlobalQuadraticForms §4.4 `exists_hilbertSymbol_eq_neg_one_iff_pair`"; the pin has no declaration of that name, and GlobalQuadraticForms itself records that §4.4's pair prescription, "cited under the name exists_hilbertSymbol_eq_neg_one_iff_pair", resolves to the declaration above.

The smallest change: in those two sentences replace the old name by `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite` (keeping "GlobalQuadraticForms §4.4"), and add that declaration to the "From Tau Ceti" contract, which the two *Needs:* lines now rely on and which does not list it. Both sentences are in text this pull request does not change.

## Previous findings

The previous report (of `be62bee`) had no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R17.3.10, R17.3.11 *Needs:* Tau Ceti `exists_pair_hilbertSymbol_eq_ite` (S finite places, T real places, `#S + #T` even ⇒ a, b with symbol −1 exactly on S ∪ T) | F=ℚ: S={3}, T={∞}; S={2,3}, T=∅; S={3}, T=∅ | (−1,−3): ∞ −1, 3 `(−1/3)`=−1, 2 +1; (−1,3): 3 −1, 2 `(−1)^{1·1}`=−1, ∞ +1; odd case excluded by the product formula | the declaration's hypothesis `Even (S.card + T.card)` is the parity both sections use | none |
| Ramification realization (R17.1, line 1353; C01 touches it) | F=ℚ, `S_f`={3}, `S_∞`={∞}; `S_f`={2,3} | same symbols: nonsplit places {3,∞}, resp. {2,3}; `|S_f|+|S_∞|`=2 | the iff holds on the instances; only the cited name is stale | C01 |
| R16.1.5 "AdelicAlgebraicGroups Layer 0's restricted Haar product", "Layer 0/restricted-haar-product" | the supplier's Layer 0 at this head | Layer 0 is "restricted products of Haar measures"; its target carries the label *restricted-haar-product*, normalization: volume 1 at cofinitely many places | same normalization as R16.1.5 (vol(GL₂(O_v))=1 outside a finite set) | none |
| R17.6.3a "EtaleCohomologyFoundations … F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6" | each id against the supplier's headings | 4+3+1+7+2+7+2 = 26 ids, 26 headings found; F.3a, F.7, F.8 and F.10.x not claimed | every id resolves; the old "F.0–F.6" named no heading | none |
| R17.6.11a "ModularCurves Layer 5.2 … Layer 6.1 … Layer 0.5" | the three headings | 5.2 full ordered bases and fixed pairing (full level); 6.1 Katz–Mazur quotient problems; 0.5 effective descent and spreading out | each parenthesis of R17.6.11a matches its section's subject; the old 5B, 9A, 0E are no headings | none |

The rows of the previous review for untouched statements stand as in that review, of `be62bee`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R16.1.5 | AdelicAlgebraicGroups Layer 0 (restricted-haar-product) | yes, at this head | yes: restricted product of Haar measures | was "AA.0" |
| Layer R16.1 Dependencies | AdelicAlgebraicGroups Layers 0–3 | yes | exists: Haar products, adelic points, quotient measures, reduction | was "AA.0–AA.3" |
| R16.4.1 | AdelicAlgebraicGroups Layer 2 | yes | exists: characters and quotient measures (§§2.1–2.3) | was "AA.2" |
| R17.2.1 | AdelicAlgebraicGroups Layer 2 | yes | yes: quotient measures, §§2.2–2.3 | was "AA.2" |
| R17.2.4 | AdelicAlgebraicGroups Layer 2 | yes | yes: measures | was "AA.2" |
| R17.2.6 | AdelicAlgebraicGroups Layers 2–3 | yes | exists | was "AA.2–3" |
| Layer R17.2 Dependencies | AdelicAlgebraicGroups Layers 2–3 | yes | exists | was "AA.2–AA.3" |
| R17.3.10 | Tau Ceti `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite` (in place of GlobalQuadraticForms §4.4) | yes, at the pin | yes: prescribed Hilbert signs under the parity hypothesis | a library declaration, not a roadmap |
| R17.3.11 | the same declaration | yes, at the pin | yes | as above |
| R17.3.12 | AdelicAlgebraicGroups Layer 3 | yes | yes: §3.4, adelic reduction and arithmetic quotients (compactness modulo centre) | was "AA.3" |
| R17.3.12 | AdelicAlgebraicGroups Layer 2 (twice) | yes | exists: quotient measures on the central quotient | was "AA.2" |
| R17.6.3a | EtaleCohomologyFoundations F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6 | yes, all 26 headings | exists | was "F.0–F.6" |
| R17.6.11a | ModularCurves 5.2, 6.1, 0.5 | yes | yes: full-level representability, quotient problems, effective descent | was "5B, 9A, 0E" |
| Scope and ownership | AdelicAlgebraicGroups Layers 0–3 | yes | exists | was "AA.0–AA.3" |
| Supplier contracts, From roadmaps | AdelicAlgebraicGroups Layer 0 | yes | exists | was "AA.0" |
| R16.1.5 | AdelicAlgebraicGroups §§2.2–2.3 | yes, at this head | yes: 2.2 parabolic modulus and homogeneous integration, 2.3 rational quotients | untouched citation |
| R16.4.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes, at this head | yes: GL₂ newvectors (AL.2.2.1–AL.2.2.5, with Casselman's theorem) | untouched citation |
| R16.4.1 | AutomorphicLFunctionsAndLocalFactors AL.R.3 | yes | yes: restricted tensor realizations, unique irreducible local factors | untouched citation |
| R16.4.1 | AutomorphicLFunctionsAndLocalFactors AL.3.4.2 | yes | yes: global Whittaker factorization | untouched citation |
| R16.4.1 | AutomorphicSpectralTheory §§4.4–4.6 | yes, at this head | yes: 4.4 discrete spectrum, 4.5 finite multiplicity, 4.6 Hecke and central-character compatibility | untouched citation |
| R16.4.1 | AutomorphicSpectralTheory Layer 4 (in the text) | yes | yes: automorphic spectral completeness, the Hilbert direct sum with finite multiplicities | cited beside the rewritten "AdelicAlgebraicGroups Layer 2" |
| R17.2.1 | PadicLocalLanglandsForGL2Qp §6.9 | yes, on main | yes: the local Jacquet–Langlands correspondence with its character identity; at d=2, m=1 Steinberg ↔ trivial character | untouched citation |
| R17.2.1 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes | yes: GL₂ newvectors | untouched citation |
| R17.2.1 | SmoothRepresentationsOfLocalGroups SR.1 | yes, at this head | yes: Layer SR.1, Hecke algebras over rings (SR.1.4 Iwahori decompositions) | untouched citation |
| R17.2.4 | PadicLocalLanglandsForGL2Qp §6.9 | yes | yes: local Jacquet–Langlands transfer | untouched citation |
| R17.2.4 | AutomorphicSpectralTheory Layers 2, 4, 6 and §§7.0a–7.0c | yes, three layer headings and 7.0a, 7.0b, 7.0c | yes: continuation and residues, spectral completeness, trace distributions; cyclic twisted objects, matching, twisted comparison | untouched citation |
| R17.2.6 | PadicLocalLanglandsForGL2Qp §6.9 | yes | yes | untouched citation |
| R17.2.6 | AutomorphicSpectralTheory Layer 6 and §§7.0a–7.0c | yes | yes: 7.0c is the cyclic twisted trace comparison and spectral isolation | untouched citation |
| R17.2.6 | ClassFieldTheory, cyclic norm theorem and reciprocity | the roadmap is on main; no section is named | in words only | untouched; a citation by subject, not by id |
| R17.3.10 | PadicLocalLanglandsForGL2Qp §6.9 | yes | yes | untouched citation |
| R17.3.10 | ClassFieldTheory Layer 14 | yes, on main | yes: Hilbert reciprocity (the parity of the ramification set) | untouched citation |
| R17.3.10 | QuadraticFormInvariants Layer 2 | yes, on main | yes: quaternion algebras and the splitting criterion | untouched citation |
| R17.3.11 | PadicLocalLanglandsForGL2Qp §6.9 | yes | yes | untouched citation |
| R17.3.11 | ClassFieldTheory Layer 14 | yes | yes: Hilbert reciprocity | untouched citation |
| R17.3.11 | QuadraticFormInvariants Layer 2 | yes | yes: quaternion algebras | untouched citation |
| R17.3.12 | PadicLocalLanglandsForGL2Qp §6.9 | yes | yes | untouched citation |
| R17.3.12 | AutomorphicSpectralTheory §0.9, §6.17, §6.19 | yes: 0.9 complex operator trace, 6.17 trace formula for compact quotients, 6.19 real Euler–Poincaré test functions | yes: each parenthesis of the *Needs:* line is its section's subject | untouched citation |
| R17.3.12 | AutomorphicSpectralTheory Layers 0 and 6 (in the proof) | yes | yes: Layer 0 holds §0.9, Layer 6 holds §§6.17 and 6.19 | untouched |
| R17.3.12 | ArithmeticLocallySymmetricSpaces ALS.F.7 | yes, at this head | yes: algebraic weights and cohomological representations at infinity | untouched citation |
| R17.3.12 | AutomorphicLFunctionsAndLocalFactors AL.R.2 | yes | yes: archimedean `GLₙ` parameters | untouched citation |
| R17.6.3a | EtaleCohomologyFoundations §§0.6, 0.8, 0.11 | yes, on main | yes: 0.6 constructible complexes, 0.8 proper supports and finite traces, 0.11 smooth trace and curve duality | untouched part of the rewritten clause |
| R17.6.3a | ClassicalAdicEtaleCohomology Layers 8–9 | yes, on main | yes: Layer 8 proper supports and the torsion calculus, Layer 9 comparison, traces and duality | untouched citation |
| R17.6.11a | SchemeAndStackFoundations §1.1 | yes, on main | yes: descent of quasi-coherent modules and of sheaves | untouched citation |
| R17.6.11a | AlgebraicModularFormsAndSerreWeights R15.1–R15.2, R15.6 | yes: that roadmap keeps R15.1–R15.5 as the names of its Layers 1–5 and R15.6 of Layer 7 | yes: Layer 1 geometric forms, Layer 2 q-expansion principle, Layer 7 residual modularity and the classical target | untouched citation |
| R17.6.11a | ModularForms Layers 3–4 | yes, on main | yes: Layer 3 fixed-character old and new spaces, Layer 4 primitive associates | untouched citation |

- Change since `be62bee`: 19 phrases on 19 lines of the README, each a citation id; they come from the merge of `main` into the branch, so the folder's difference from `main` is unchanged (141 insertions, 9 deletions; 7 headings added, none removed; no Lean declaration changed).
- Pull-request text: title and description recomputed at the new merge base `2c00ae5`: 116 gap labels leave 27 READMEs, less the 3 the description does not count, 113; 51 READMEs and 7 Lean files; the paragraph on this roadmap (seven units, pin `f98bd9c`, three code spans) holds, and the pin is unchanged.
- Source locators checked against the text: 0; no changed passage carries one, and no target of the seeded sample lies in a changed passage ("Ramification realization" was recomputed for C01).
- Library declarations opened: 1, `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite` in `TauCeti/NumberTheory/QuadraticForm/Global/SignPrescription.lean` at the pin; the name `exists_hilbertSymbol_eq_neg_one_iff_pair` occurs nowhere in the pinned Tau Ceti.
- Cross-roadmap citations resolved: the 15 rows above; the mechanical resolution leaves only AlgebraicModularFormsAndSerreWeights R15.2 and R15.3, in untouched text earlier reviews passed.
- Record: 13 layers at the merge base, none removed, retitled or added.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else. Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding).

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicSpectralTheory; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), and cyclic matching and base change (owner AutomorphicSpectralTheory §§7.0a–7.3, specialized by R17.2.3 and R17.4.2–R17.4.7). No open pull request conflicts with this pull request in this folder's files, drops an id this README cites, or adds one of its new ids.

Source independence: changed passages only; the changed phrases are citation ids and a declaration name, so 0 passages were compared with 0 sources; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13: not read; the citation is unchanged.
- The description's sentences about the other 50 folders were not read against those folders here, beyond the totals recomputed above; each folder has its own review.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
