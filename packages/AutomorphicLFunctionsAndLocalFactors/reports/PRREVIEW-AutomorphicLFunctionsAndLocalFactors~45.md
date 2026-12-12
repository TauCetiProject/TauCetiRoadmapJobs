# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of 22 changed lines: eleven lines of the README now cite AdelicAlgebraicGroups by "Layer 0", "Layer 2", "Layers 0–2" and "§4.5" and list the sections of EtaleCohomologyFoundations in place of the range "§§F.0–F.6"; these are the edits `main` already carries, brought in by merging it, and no statement changed. Every new citation resolves to a section that states what is used, and the description says of this head what the head shows. There is no finding and no small correction; four format notes, none blocking. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations; the description already says that #3027 is rebased on this pull request and takes a free number. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289 and #3027) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). (Carried.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check arrives at the same equation, so no wrong form of the Fourier identity fails it. The case `k=2` would: Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`, and a measure `ζ_F(1)da/|a|` on `F^×` would be off by `ζ_F(1)`. (Carried.)

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet speaks of "the open set of regular characters" of `N_ab`; a clause would fix the meaning (the characters nontrivial on every simple root group, that is, the `ψ_t`). (Carried.)

## N04 — One citation of EtaleCohomologyFoundations keeps the range the other six replaced

The prerequisites sentence of AL.3.10.14 (line 2107) still reads "EtaleCohomologyFoundations §§F.0–F.6 and F.10.1–F.10.5", while the *Needs:* lines of AL.3.10.3, AL.3.10.9 and AL.3.10.11–AL.3.10.13 and the Layer AL.3 dependencies now list the sections (`F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6`). That supplier has no heading F.0, F.2 or F.4, so the range names its ends only by prefix. The line is the same on `main`; the same list would make the seven citations agree.

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

The previous report (of `90aa369`) had no finding and no small correction. Its remarks:

- N01, N02, N03 — not changed (the passages they concern are identical at this head); carried above as format notes.

## Verified sound

The eleven changed lines are identical to the same lines of the README on `main`, apart from the two edits of this pull request that the merge kept beside them (AdelicAlgebraicGroups §§2.2–2.4 and the LFunctions and ZerosOfLFunctions sections in the Layer AL.3 dependencies; the Scope sentence on AdelicAlgebraicGroups). EtaleCohomologyFoundations is identical at this head and on `main`; AdelicAlgebraicGroups was read at this head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.1.1.2 | AnalyticNumberTheoryPartII §5.3j | yes, bold label "§5.3j Multiplicative measures and local zeta integrals" | yes | stated at completions of number fields, as the *Needs:* line says; gives `O_v^×` mass `N(𝔇_v)^(−1/2)`, the value AL.1.1.2 quotes |
| AL.1.1.2 | AdelicAlgebraicGroups Layer 0 | yes, "Layer 0: restricted products of Haar measures", §§0.1–0.4 | yes | §0.1 gives the Borel structure and local Haar normalization the zeta integral uses |
| AL.2.1.2 | SmoothRepresentationsOfLocalGroups SR.3 | yes, "Layer SR.3: admissible complex representations" | yes | irreducible admissible complex representations of a reductive p-adic group, the `π` of the integral |
| AL.2.1.2 | AdelicAlgebraicGroups Layer 0 | yes | yes | local Haar normalization for the matrix zeta integral |
| AL.2.2.1 | AdelicAlgebraicGroups Layers 0–1, §§1.2, 1.5, 4.5, 5.2, 5.5 | yes: "1.2 Restricted-product realization", "1.5 Unimodularity and compact open levels", "4.5 Hecke correspondences, volumes and abelianization", "5.2 `GL₂` over `ℚ` and principal levels", "5.5 Local factors of congruence levels" | yes | §5.2 defines `K₁(N)` for a number field; §5.5 the embedding `ι_v` and local factors; §4.5 first item: `UgU` is `[U : U ∩ gUg⁻¹]` cosets, its Check gives `p+1` for `diag(p,1)` |
| AL.2.2.1 | AutomorphicFormsOnReductiveGroups §7.3 | yes, "7.3 Hecke and diamond normalization for GL₂" | yes | right cosets at `p` represented by `diag(1,p)` and `(p a;0 1)`, the same `p+1` system |
| AL.2.2.1 | LocalFieldsRamification layer 0 | yes (completed roadmap), "Layer 0: complements on the native carriers" | yes | complements on the valuation ring and residue field of the native local-field carriers |
| AL.3.2.1 | AdelicAlgebraicGroups Layer 2, §2.2 | yes, "Layer 2: characters, quotient measures and Tamagawa measures", "2.2 Parabolic modulus and homogeneous integration" | yes | §2.2 homogeneous integration, §2.3 quotients, for the quotient Haar measure on `N_n\GL_n` |
| AL.3.10.3 | ArithmeticGaloisRepresentations Layer 3, §§3.1–3.3, 3.5; §2.7 | yes: "3.1 Finite wild image, breaks and the Swan conductor", "3.2 The Artin conductor and its integrality", "3.3 Weil–Deligne and global conductors", "3.5 Induction and the conductor–discriminant formula", "2.7 Local constants" | yes | Layer 3's conductor setting is in both characteristics; §2.7 is named only as not an equal-characteristic input |
| AL.3.10.3 | ArithmeticGaloisDuality §R02.3.2 | yes, "R02.3.2 Global function fields: class-field inputs" | yes | defines `J_F`, `C_F`, `deg`; its class-formation item gives the reciprocity map compatible with the local ones |
| AL.3.10.3 | SmoothRepresentationsOfLocalGroups SR.1–SR.4 | yes, Layers SR.1, SR.2, SR.3, SR.4 | yes | Hecke algebras, induction and Jacquet functors, admissible representations, Satake and spherical parameters |
| AL.3.10.3 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5 | yes, all 31 headings present | yes | F.2.5 compact supports, F.4.x adic realization, F.10.1–F.10.3 Frobenius and traces |
| AL.3.10.9 | AlgebraicModuliForArithmeticGeometry layers 2–5 | yes: Layer 2 Hom and Isom, Layer 3 effective descent, Layer 4 gerbes and bands, Layer 5 rigidification and finite correspondences | yes | Isom schemes and rigidification for the automorphism quotients |
| AL.3.10.9 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5 | yes | yes | F.10.1 fixed points over a finite field, F.10.3–F.10.5 traces and finite-torsor descent |
| AL.3.10.11 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.8 | yes, with "F.8 Perverse t-structures over a field" | yes | F.5 duality, F.8 for the middle extension |
| AL.3.10.11 | DeligneWeightsAndPurity §§8.11–8.12 | yes: "8.11. Weight estimates for the six operations", "8.12. Proper direct images of pure complexes are pure" | yes | §8.12: `f` proper, `K` pure of weight `w`, then `H^i` pure of weight `w+i`, as the section uses for `IHⁱ` |
| AL.3.10.11 | AlgebraicModuliForArithmeticGeometry layers 2–5 | yes | yes | as for AL.3.10.9 |
| AL.3.10.12 | SchemeAndStackFoundations layer 2 | yes, "Layer 2: sites and scheme cohomology" | yes | — |
| AL.3.10.12 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.8, F.10.1–F.10.5 | yes | yes | — |
| AL.3.10.12 | DeligneWeightsAndPurity DWP.0–DWP.1, DWP.5–DWP.7, §§8.11–8.12 | yes, Layers DWP.0, DWP.1, DWP.5, DWP.6, DWP.7 and the two sections | yes | eigenvalue weights, Weil coefficients, curve purity, direct images |
| AL.3.10.12 | AlgebraicModuliForArithmeticGeometry layers 2–5 | yes | yes | — |
| AL.3.10.13 | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5 | yes | yes | — |
| AL.3.10.13 | DeligneWeightsAndPurity DWP.0–DWP.1, DWP.5–DWP.7 | yes | yes | — |
| AL.3.10.13 | ArithmeticGaloisRepresentations §5.13 | yes, "5.13 Function fields over finite fields" | yes | Dirichlet density `#B/#H` for a finite cover and profinite Frobenius density |
| Layer AL.3 Dependencies | SmoothRepresentationsOfLocalGroups SR.2–SR.5 | yes | yes | unchanged by the diff |
| Layer AL.3 Dependencies | ArithmeticLocallySymmetricSpaces ALS.F.6–F.7, ALS.5b | yes: "ALS.F.6 Automorphic forms, constant terms and cusp forms", "ALS.F.7", "Layer ALS.5b" | yes | unchanged |
| Layer AL.3 Dependencies | AdelicAlgebraicGroups §§2.2–2.4 | yes: 2.2, "2.3 Rational quotients", "2.4 Gauge forms and Tamagawa normalization" | yes | this pull request's edit, kept by the merge |
| Layer AL.3 Dependencies | LFunctions §0.1 | yes, "0.1 Average coefficient growth" | yes | for the Rankin–Selberg analytic card |
| Layer AL.3 Dependencies | ZerosOfLFunctions §§0.2–0.3, 1.2 | yes: "0.2 The entire completion", "0.3 Finite order", "1.2 Stirling on the sector" | yes | for the same card |
| Layer AL.3 Dependencies | AlgebraicCurves layers 0, 4, 5, 9, 12 | yes, all five layer headings | yes | unchanged |
| Layer AL.3 Dependencies | JacobianChallenge A, D–F | yes, Layers A, D, E, F | yes | unchanged |
| Layer AL.3 Dependencies | SchemeAndStackFoundations layers 0–3, §0.29 | yes, with "0.29 Scheme Frobenius" | yes | unchanged |
| Layer AL.3 Dependencies | AlgebraicVectorBundles L0B, L2B | yes, both labels resolved in that README's list of labels | yes | unchanged |
| Layer AL.3 Dependencies | AlgebraicModuliForArithmeticGeometry layers 1–5 | yes | yes | unchanged |
| Layer AL.3 Dependencies | EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6, F.5, F.6, F.10.1–F.10.5; §§0.9–0.11; §§F.5–F.7 | yes, with "0.9", "0.10", "0.11 Algebraic smooth trace and curve duality", "F.7" | yes | the list is the changed part |
| Layer AL.3 Dependencies | DeligneWeightsAndPurity DWP.0–DWP.1, DWP.5–DWP.7, §§0.17, 1.7, 1.10, 6.4, 7.15, 10.1–10.3 | yes, all ten section headings | yes | unchanged |
| Scope and ownership | AdelicAlgebraicGroups Layers 0–2 | yes | yes | Layer 0 restricted Haar products, Layer 1 adelic topology, Layer 2 quotient measures; the changed sentence |
| Scope and ownership | AnalyticNumberTheoryPartII §§5.3g, 5.3h, 5.3j | yes, three bold labels | yes | 5.3g characters, self-dual measures, inversion; 5.3h adelic Schwartz–Bruhat and Poisson; all at number fields, as the paragraph says |
| Scope and ownership | AnalyticNumberTheoryPartI §§2.1a, 2.3a, 2.22a, 0.29, 0.29a–0.29c | yes: three headings, "0.29" and the bold labels §0.29a–§0.29c | yes | unchanged |
| Scope and ownership | ArithmeticGaloisRepresentations §§2.4–2.7, Layer 3 | yes; the linked headings "Standard-test-function evaluations" and "Root-number product formula" and the label "Arithmetic character constants" are in §2.7 | yes | unchanged |
| Scope and ownership | SmoothRepresentationsOfLocalGroups SR.1–SR.5, SR.1.1 | yes | yes | unchanged |
| Scope and ownership | ArithmeticLocallySymmetricSpaces ALS.F.6–F.7 | yes | yes | unchanged |
| Scope and ownership | AutomorphicFormsOnReductiveGroups §§2.3–2.7, 3.4–3.5 | yes, seven headings | yes | unchanged |
| Scope and ownership | ClassFieldTheory layer 7 | yes, "Layer 7: the absolute local Artin map, its normalizations, and conductors" | yes | unchanged |
| Scope and ownership | ReductiveGroupsPartII RG2.5.2 | yes, "RG2.5.2 the L-group and its functoriality" | yes | unchanged |
| Scope and ownership | IntegralHeckeAndGaloisDeterminants §3a.1 | yes, "3a.1 GLₙ Hecke polynomials and Frobenius conventions" | yes | unchanged |
| Scope and ownership | ArithmeticGaloisDuality §R02.3.2 | yes | yes | as for AL.3.10.3 |
| Scope and ownership | AlgebraicCurves layers 0, 4, 5, 9, 12 | yes | yes | unchanged |
| Scope and ownership | SchemeAndStackFoundations layers 0–3, §0.29 | yes | yes | unchanged |
| Scope and ownership | EtaleCohomologyFoundations §§F.0–F.6, F.10.1–F.10.5, 0.9–0.11, F.5–F.7, F.8 | yes for every section; "F.0", "F.2", "F.4" are prefixes of headings, not headings | yes | unchanged; the range is the one N04 describes |
| Scope and ownership | DeligneWeightsAndPurity DWP.0–DWP.1, DWP.5–DWP.7, §§0.17, 1.7, 1.10, 6.4, 7.15, 8.11–8.12, 10.1–10.3 | yes | yes | unchanged |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.2.2 coset count for `U t_v U`, compared with AdelicAlgebraicGroups §4.5's degree `[U : U ∩ gUg⁻¹]` (cited by a changed line) | `U_v=GL₂(O)`, `g=diag(ϖ,1)`, `q=2`; Iwahori `U_v=K₀(P)` | `U∩gUg⁻¹`: upper-right entry in `P`, index `q+1=3`; Iwahori: both off-diagonal entries in `P`, index `q=2` | agrees with the README's `q+1` representatives, its Iwahori Check and the supplier's `p+1` Check | none |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | with `|a|^(ns)`: `3·5·2²=60`; with `|a|^s`: `3·5·2=30` | Check true; source has `|a|^(ns)`, `Re(s)>1`, η a unitary idele class character (CogdellColumbia lines 251–268, §1.1.3) | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `90aa369`.

- Source locators checked against the text: 1 (the seeded sample, CogdellColumbia §1.1.3); the README flags none as unverified.
- Cross-roadmap citations resolved: every citation of another roadmap in the nine changed sections, the Layer AL.3 dependencies and the Scope paragraphs (51 rows above, 21 suppliers), each heading or label opened at this head.
- Description against the head: the sentences on #4355 ("expands EtaleCohomologyFoundations §§F.0–F.6 into a list of sections in the Layer AL.3 dependencies … both edits are kept"; "writes Layer 2 for AA.2 in the Scope sentence rewritten here") agree with the head; the table of 11 new units, the absence of removed headings and of Lean changes stand as before.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning. No change outside `TauCetiRoadmap/` against the merge base.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII as in the previous rounds (no owned object changed); nothing shared. No cited id is dropped by an open pull request and this one drops none; #2772 and #5417 merge cleanly.

Source independence: changed passages only; the eleven changed lines are citations of other roadmaps and carry no source wording; 1 locator read (CogdellColumbia §1.1.3) with 1 source, none shared. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- The conflicts of this README with the heads of #3027, #4186, #4189, #4349, #4628 and #4629 were not trial-merged again; the description says the last five do not contain `main` yet and are compared again once they do.
- The description's sentences about the other folders of the pull request were not read here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.
