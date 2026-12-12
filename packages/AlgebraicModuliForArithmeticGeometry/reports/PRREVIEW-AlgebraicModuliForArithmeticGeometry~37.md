# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of 40 changed lines since `fe8df41`: the folder changed only by the merge of `main`, which rewrites twenty citations of ModularCurves and GroebnerGeometry from their former labels (§0G, §4C, G2, …) to the ids their headings now carry (§0.7, §3.5, Layer 2, …). Each new id is the section the old label named and states what the citing unit uses; no statement, layer or Lean declaration changed. Accepted with no finding; no small correction and three format notes (two carried, one on the mixed labels the merge leaves), none blocking, and nothing is left for a human to decide.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.3, *Needs:* line (line 9479) and Layer 7 Dependencies (line 9525): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; algebraic stacks begin at §1.18, and the route of §7.10.3 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections now go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels: "by ModularCurves §0G" in §1.3 (line 435) beside "ModularCurves §0.7" two lines below, §0F, §0C and §0E throughout §3.5 (lines 1612–1658), §4C in §5.2 (lines 8385–8413), "GroebnerGeometry `G4's`" and "`G2's`" in §1.5 (lines 574, 582), and "§§0C, 0E, 0F, 0G, 4C, 7B, 7D, 9D and 9E" in the supplier contract (line 10436). Nothing is broken: both suppliers keep a table of former labels (ModularCurves "Labels used by other roadmaps"; GroebnerGeometry's table "Former label | Now") under which every one of these resolves to the section the new id names. A reader who does not know the tables will take §0G and §0.7 for two sections; the prose could take the new ids when the text is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- C01 (the description does not name the §7.10.3 that #3027 adds) — repaired: "#5289 (Picard flatness) and #3027 (relative Picard representability) each add a §7.10.3 at the end of Layer 7 … Each that merges after another renumbers its units and their citations".
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; lines 9479 and 9525 unchanged, carried as N02.

## Verified sound

The diff changes no statement; the rows are statements whose changed *Needs:* lines cite the relabelled sections.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.3 `coherentGrassmannian`: `Gr_d(M̃)` proper over `Spec R` for `M` finite, by ModularCurves §0.7 | `M=k²,d=1`; `M=0,d=0` and `d=1`; `M=R/(f),d=1` | `ℙ¹`; a point and `∅`; `A/fA` invertible iff `f=0` in `A`, so `V(f)`, closed in `Spec R`: all proper | Agrees; §0.7 states properness for `M` finite and finite presentation for `M` finitely presented, quotient convention; none |
| §1.3 Plücker coordinates (*Needs:* §0.7, `Matrix.det_fin_two`) | `Gr(2,4)`, rows `(1,0,a,b)`, `(0,1,c,d)` | `p12=1, p13=c, p14=d, p23=−a, p24=−b, p34=ad−bc`; `p12p34−p13p24+p14p23 = ad−bc+bc−ad = 0` | Relation holds in every characteristic; none |
| §1.5 shift rule `P_M(t)=P_{M'}(t+a)` when `H_{M'}=T^a H_M` (*Needs:* GroebnerGeometry Layers 2 and 4) | `M=k[x,y]`, `M'=M(−a)`; conic `S/(q)` of GroebnerGeometry §4.9 | `P_M=t+1`, `P_{M'}=t−a+1`, `P_{M'}(t+a)=t+1`; `(1+T)/(1−T)²` has coefficients `(n+1)+n=2n+1` | Agrees with GroebnerGeometry §§2.6, 4.9; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `fe8df41`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 (twists comparison) | ModularCurves §0.7 | yes (on `main`; former Layer 0G per its label table) | yes: the relative Grassmannian of a locally free sheaf, its universal quotient and rank-one identification | |
| §1.1 (`ProjectiveBundles.projectiveBundle`) | SchemeAndStackFoundations §0.3, §5.4 | yes (on `main`) | yes: §0.3 builds `relativeProj` of a graded quasi-coherent algebra and states `relativeProj_eq_stableReduction`; §5.4 states `projectiveBundle_dual_convention` | untouched since `fe8df41` |
| §1.1 (`ProjectiveBundles.projectiveBundle`, twists) | StableReduction Layer 2 | yes (on `main`) | yes: §2.5 builds the relative `Proj` of a finitely generated graded algebra with `O(n)`, arbitrary base change and relative ampleness of `O(1)` | untouched since `fe8df41` |
| §1.3 (`coherentGrassmannian`, `grassmannSmoothness`, Plücker, `flagBundle`) | ModularCurves §0.7 | yes | yes: `Module.Grassmannian.scheme`, properness for `M` finite, finite presentation, charts, base change | |
| §1.5 (Hilbert polynomials) | GroebnerGeometry Layers 2 and 4 | yes (former G2, G4 per its table) | yes: §2.6 semigroup Hilbert functions and series; §4.9 Hilbert functions and series of graded modules | |
| §1.5 (`hilbertPolynomial`, `cmRegularity`, family statements) | JacobianChallenge Layers B and C | yes (on `main`) | yes: B.1 finite-dimensional cohomology of a coherent sheaf on any proper `k`-scheme and the Čech comparison; C.1 coherent `R^q f_*` for proper `f`; C.2 flat base change, semicontinuity, cohomology and base change | untouched since `fe8df41` |
| §1.5 (family Hilbert polynomials, uniform regularity) | StableReduction Layer 2 | yes (on `main`) | yes: §2.1 the full cohomology-and-base-change theorem and Grauert's theorem over locally Noetherian bases; §2.5 relative `Proj` | untouched since `fe8df41` |
| §1.7 (`rankLocus`, `incidenceLocus`, Frobenius zero locus, truncated τ) | ModularCurves §0.7 | yes | yes: Grassmannian representability and the closed-locus (Hopf-ideal, invariant) construction | |
| Layer 1 Dependencies | ModularCurves §0.7 | yes | yes | |
| §3.5 (`weilRestriction` comparison) | ModularCurves §0.6 | yes (former 0F) | yes: the finite locally free Weil restriction, `WeilRestriction.homEquiv`, base change | |
| §3.5 (`weilRestriction` comparison) | ReductiveGroupsPartII RG2.0a.1 (*weil-restriction-representing-algebra*, *weil-restriction-base-change*) | yes (at this head and on `main`; the pull request's additions to that folder lie elsewhere) | yes: the representing algebra `Res_{k'/k} A'` for `k → k'` finite locally free and any `A'`, with its universal bijection; `baseChangeEquiv`, `compEquiv`, `tensorEquiv` | untouched since `fe8df41` |
| §3.5 (`finiteQuotientComparison`) | ModularCurves §0.3; SchemeAndStackFoundations §§1.5, 1.6 | yes (former 0C) | yes: affine invariant quotients and finite locally free torsor quotients | |
| §3.5 (polarized descent, `finiteModuliDescentComparison`) | ModularCurves §0.5; SchemeAndStackFoundations §§1.4, 1.8, 1.9, 1.11, 1.14a; StableReduction Layer 2 | yes (former 0E) | yes: effective descent of schemes, finite locally free schemes, closed subschemes, `Proj` | SchemeAndStackFoundations sections untouched since `fe8df41` (additions only) |
| Layer 3 Dependencies | ModularCurves §§0.3, 0.5, 0.6; ReductiveGroupsPartII RG2.0a.1 | yes | yes | |
| §5.2 (`auxiliary_level_comparison`, `rigidLevelStructure`, `levelRemovalQuotient`) | ModularCurves §3.5, §0.5, §0.3; SchemeAndStackFoundations §§1.15, 1.17–1.21, 1.23 | yes (former 4C, 0E, 0C) | yes: §3.5 is the rigidifier construction (Legendre, level-three), §0.3 the quotients | |
| §8.3 (level-structure formal exports) | ModularCurves §8.2, §7.4; SchemeAndStackFoundations §4.10 | yes (former 7B, 7D) | yes: §8.2 the local-moduli comparison with completed local rings, §7.4 universal deformations over `W(k)[[T]]` | |

- **Changed passages.** Twenty lines of README.md, all *Needs:* or Dependencies lines; each replaces a former label of ModularCurves or GroebnerGeometry by the id of the same section (0C→0.3, 0E→0.5, 0F→0.6, 0G→0.7, 4C→3.5, 7B→8.2, 7D→7.4, G2/G4→Layers 2/4), as the suppliers' own label tables give it. The folder now differs from `main` exactly as at `fe8df41`: 66 insertions and 2 deletions, §§7.10.3–7.10.4.
- **The record.** No layer or item removed, retitled or renumbered against the merge base; `Suggested.lean` unchanged.
- **The pull request's text.** Title and full description read against the head: the title and first paragraph both say 113; the sentences on this folder (§§7.10.3–7.10.4, their route, the conflicts with #5289 and #3027) agree with the head. The merge of `main` changes nothing they describe.
- **Changes outside the folder.** Against `main` the pull request changes 51 roadmap folders, each its own, and no file outside `TauCetiRoadmap/`.
- **Seeded sample.** No sampled target's statement or locator falls in a changed line (the changed line of §1.5 is a *Needs:* line with no source locator); the README flags no locator as unverified. No source locator was reopened.
- **Cross-roadmap citations resolved:** ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and its table of former labels; GroebnerGeometry Layers 2 and 4 (§§2.6, 4.9) and its table, all as on `main` and at this head.
- **Library declarations opened at the pin:** none new; the changed lines add no library name.
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous review did; nothing shared, and the relabelled citations move no ownership. No open pull request drops an id this roadmap cites or cites an id it drops. §7.10.3 is added by #3027, #4856 and #5289, each on its own subject: the second to merge renumbers its addition and its citations, as the description now says.

Source independence: changed passages only; the 20 changed lines are citation lists with no prose and no source locator, so 0 passages to compare; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.3 does not cite it.
- The Stacks tags of §7.10.4 (03I8, 03JX, 03K4, 0EMW, 0BBP, 03ID) were not reopened this round: the text citing them is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
