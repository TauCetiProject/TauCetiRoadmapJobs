# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at be62bee)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4276caa` (0 lines), so this round read the pull request's title and description against this head. Every sentence they make about this roadmap holds at the head, and the totals they give (113 declarations, 85 new units in 26 suppliers, 27 consumers, 51 READMEs and seven Lean files) were recomputed and agree. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `4276caa`) had no finding, no small correction and no format note, so there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R17.4.18 root numbers (the description: RankOneConverse cites it for the local signs) | q=3, μ=1 and μ unramified quadratic; K_q split, unramified, ramified | split: (−μ(3))²=+1; unramified: χ=μ∘N, χ(ϖ)=μ(9)=1, so −1; ramified: χ(ϖ_K)=μ(3), so −μ(3)=−1, resp. +1 | agrees with the three bullets and the first Check | none |
| R16.3.11 negative control at ℚ₂ (the description: GL2ModularityLiftingPartII cites the unit) | ψ trivial on −1, ψ(5)=i on 1+4ℤ₂ | ψ has order 4, kernel ⟨−1⟩×(1+16ℤ₂): a(ψ)=4; ψ² has kernel ⟨−1⟩×(1+8ℤ₂): a(ψ²)=3; multiplicity 4−3+1=2 | the Check's values; odd residue characteristic is needed | none |
| Tau Ceti contract: strong multiplicity one "at a fixed level and weight, with no assumption on the nebentypus" (the description's paragraph on this roadmap) | the declaration at the pin `f98bd9c` | `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq {f g : Newform N k} {S : Finset ℕ}`: one N, one k, no character argument; conclusion f = g | README, description and pin agree; module `…StrongMultiplicityOne.Nebentypus` | none |
| The description's totals | merge base `c62fffa` against this head | 116 gap labels leave 27 READMEs; 3 the description says it does not count (gross-volume-rationality, coherent-ext-serre-duality, affine-bundle-compact-shift): 113 = 95 + 18; table of new units: 85 in 26 rows; 51 READMEs, 7 Lean files | title and description agree with the head | none |

The rows of the previous review for untouched statements stand as in that review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R16.2.14 | ReductiveGroupsPartII RG2.4.4 | yes, on main and at this head | exists: Cartan and Iwasawa decompositions | unchanged since `4276caa` |
| R16.2.14 | SmoothRepresentationsOfLocalGroups SR.2, SR.2.3, SR.3, SR.3a.1, SR.5.2 | yes, each heading present | exists | unchanged since `4276caa` |
| R16.2.15 | SmoothRepresentationsOfLocalGroups SR.2, SR.2.3, SR.5.1 | yes | exists | unchanged |
| R16.2.15 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes | exists: GL₂ newvectors | unchanged |
| R16.2.16 | SmoothRepresentationsOfLocalGroups SR.0, SR.2.1, SR.3a.1 | yes | exists | unchanged |
| R16.3.10 | ClassFieldTheory Layer 7, Layer 9 | yes (completed roadmap) | exists: local Artin map; local Weil group | unchanged |
| R16.3.11 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes | exists | unchanged |
| R16.3.11 | ArithmeticGaloisRepresentations §3.5 | yes | exists: induction and the conductor–discriminant formula | unchanged |
| R17.3.13 | AutomorphicFormsOnReductiveGroups §5.7 | yes | verified: `rationalityField`, `localExactDescent`, `glFinitePart_exactDescent` are stated there | unchanged |
| R17.3.13 | AutomorphicLFunctionsAndLocalFactors AL.2.2 | yes | exists | unchanged |
| R17.3.13 | SmoothRepresentationsOfLocalGroups SR.0.4, SR.1, SR.3a.1 | yes | exists | unchanged |
| R17.4.18 | AutomorphicLFunctionsAndLocalFactors AL.2.1.4, AL.2.1.5 | yes | exists: standard L-factor; Godement–Jacquet functional equation | unchanged |
| R17.4.18 | ArithmeticGaloisRepresentations §2.7 | yes | exists: local constants | unchanged |
| R17.4.18 | ClassFieldTheory Layer 7, Layer 9 | yes | exists | unchanged |
| R16.6.7 | AdelicAlgebraicGroups §§5.2 and 5.5 | yes, on main | verified in the previous review: K₁(N) and the global level as a product of local ones | only a formula of this unit moved into a code span |
| R16.6.7 | AutomorphicLFunctionsAndLocalFactors AL.2.2.1–AL.2.2.5, AL.3.3.5, AL.3.7.3 | yes, each heading present | exists | unchanged since `4276caa` |
| R16.6.7 | ArithmeticGaloisRepresentations Layers 1–5 and the sections of them it names | yes, on main | exists; resolved mechanically | unchanged since `4276caa` |
| R16.6.7 | ModularForms Layers 3–4, 6, §8, §10D | yes, on main | exists; resolved mechanically | unchanged since `4276caa` |
| Layer R16.2 Dependencies | SmoothRepresentationsOfLocalGroups SR.0–SR.4, SR.5.1, SR.5.2 | yes | exists | unchanged |
| Supplier contracts | AutomorphicFormsOnReductiveGroups §5.7 | yes | verified, as for R17.3.13 | unchanged |

- Change since `4276caa`: none in the folder (the diff is empty); the six READMEs changed elsewhere in the pull request are in its own folders, each with its own review.
- Pull-request text, this roadmap: seven new units (the seven added headings R16.2.14–R16.2.16, R16.3.10, R16.3.11, R17.3.13, R17.4.18 match the table row); pin `f98bd9c` in the contract and in `lake-manifest.json`; three formulas moved into code spans (three line pairs in the diff against main); no Lean declaration changed (0 removed, 0 added); the consumer sentences resolve (RankOneConverse cites R17.4.18 nine times and has no `squarefree-base-change-signs` label; GL2ModularityLiftingPartII cites R16.3.10 and R16.3.11 and no longer has `vexing-norm-twist-selector`; ExoticMonoidalStructuresAndAbstractAutomorphicity cites R16.2.14 and R16.2.15).
- Source locators checked against the text: 0. Nothing changed, and no target of the seeded sample lies in a changed passage.
- Library declarations opened: 1, `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq` in `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Nebentypus.lean` at the pin.
- Cross-roadmap citations resolved: the 20 rows above; the mechanical resolution leaves only AlgebraicModularFormsAndSerreWeights R15.2 and R15.3, in untouched text earlier reviews passed.
- Record: 13 layers at the merge base, none removed, retitled or added; 0 headings removed, 7 added.
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` gives 19 `sorry` warnings and nothing else. Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding).

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicSpectralTheory; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), and cyclic matching and base change (owner AutomorphicSpectralTheory §§7.0a–7.3, specialized by R17.2.3 and R17.4.2–R17.4.7). No open pull request conflicts with this pull request in this folder's files, drops an id this README cites, or adds one of its new ids.

Source independence: changed passages only; the folder has no changed line, so 0 passages were compared with 0 sources; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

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
