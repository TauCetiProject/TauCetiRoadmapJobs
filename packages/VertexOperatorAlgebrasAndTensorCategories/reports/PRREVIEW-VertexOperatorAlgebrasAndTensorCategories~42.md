# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at dca6117)

**Verdict:** accepted

**Summary.** An incremental re-review of the 147 lines changed since `d23097d`. The folder is accepted: the previous review had no finding, its two small corrections are repaired (the year of the Frenkel–Lepowsky–Meurman book; the description now lists the eight added suppliers), and the new source for the four-block construction of 0.3e, Huang's paper on the nonmeromorphic extension of the moonshine module, was read at each of its locators and supports what the README takes from it. There is one small correction (the new source paragraphs of 0.3e, which carry the normalisation of the twisted sector, are written in Chinese inside an English README) and one format note, neither blocking. Five points are left for the human reviewers.

## C01 — The new source paragraphs of 0.3e, which state the normalisation of the twisted sector, are in Chinese

The two paragraphs after the needs line of 0.3e (lines 278–293), the first paragraph of "Moonshine and logarithmic analytic construction provenance" (lines 3545–3554) and the reference entry for Huang's paper (lines 3692–3695) are written mostly in Chinese, with full-width punctuation, in a README that is otherwise English. They are not only bibliography: the second paragraph is the one place where 0.3e fixes the ground weight `3/2` of the twisted module, the sign `(−1)^(k+1)` of the chosen lift of θ on a vector with `k` oscillators, and the branch `exp(πi)` of the four-sector fields. A reader who does not read Chinese has 0.3e's "plus choice and its weight normalization" (line 256) without the normalisation.

The content is correct (see the table below), so only the language needs changing. For instance, for lines 290–293: "The twisted module has ground weight 3/2, and the chosen lift of θ multiplies a vector with k oscillators by (−1)^(k+1); hence T^+ is integrally graded with lowest weight 2. The four-sector fields A and B use the branch exp(πi); on T^+ they reduce to the formulas with −x of Huang, §1.5, p. 10." In the same pass "FHL" and "FLM" in line 282 would be spelled out as in the References.

## N01 — Words are still run together in about a dozen places

For example "parameter1" (line 247), "§§1.4,1.6,3.5" (line 2910), "exceeds(n−2)" (4.0f), "1.1–1.2,1.6–1.7" (7.3a), "[II1012.4196v2]" and "[III1012.4197v2]" (lines 3297–3298), "Geom. Funct. Anal.20(4) (2010),958–987" (line 3681), "p.10", "pp.255".

## Previous findings

- none: the previous report (of `d23097d`) was an acceptance with no finding. Its other remarks, at this head:
- C01 (year of the book) — repaired: "FLM (1988), Chapters 9–13" (line 282), "(1988), Chapters 9–13" (line 3548), "Academic Press, 1988, first edition" (line 3688).
- C02 (description names one of eight suppliers) — repaired: the description lists IntegralLattices, Rank24LatticeConstructions, QSeriesPartitionsAndMockModularForms, ThetaSeries, JetSchemesAndArcSpaces, FiniteTensorAndExactModuleCategories, VectorValuedModularFunctions, ModularCovariantDifferentialEquations.
- N01 (sentences recording what was looked at) — repaired: the three sentences are gone.
- N02 (words run together) — partly repaired: the theorem, proposition and lemma numbers are spaced; the rest is N01 above.
- Question (is Huang's paper the source of the four-block route) — answered: 0.3e now cites Huang hep-th/9406190v7 for the four-block fields and keeps the book for the spaces, the grading and the triality route.

## Verified sound

Adversarial table (the statements the change touches; values computed in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.3e: θ acts by `(−1)^(k+1)`, `T^+` integral, lowest weight 2 | k = 0, 1, 2, 3 | k=0: −1, weight 3/2 (out); k=1: +1, weight 3/2+1/2=2, dim 24·4096=98304; k=2: −1; k=3: +1, weight ≥ 3 | true; agrees with `dim W_2=300+98280+98304=196884` | none |
| 0.3e: ground weight 3/2 | rank 24 | 24/16 = 3/2; Huang §1.4 gives the same value | true | none |
| 0.3e: branch `exp(πi)`, compared with the −x formula only on `T^+` | integer and half-integer powers | `(e^{πi}x)^n=(−x)^n` for n∈ℤ; `(e^{πi}x)^{1/2}=i·x^{1/2}`, so the branch matters off the integrally graded sectors | true; Huang p. 23 has `e^{πi}x`, p. 10 has −x | none |
| 0.3e: four-block field `(Y_U u·v+B(t)s, A(t)v+Y_T(u)s)` against Huang §1.5 | the four pairs of sectors | U×U: `Y_{V_Λ}`; U×T⁺: twisted field; T⁺×U: `e^{xL(−1)}Y(v,−x)u` (skew, A); T⁺×T⁺: defined by the adjoint pairing into `V_Λ` (B) | matches "skew intertwiner", "genuine adjoint intertwiner" | none |
| 0.3e source: Huang §1.5 p. 10 | Huang9406190 lines 470–487 | §1.5 on printed p. 10; construction attributed to [FHL]; triality proof attributed to [FLM2] | as cited | none |
| 0.3e source: §3.4 pp. 22–23, Theorem 3.8 | lines 1073–1120 | §3.4 opens on p. 22; Theorem 3.8 on p. 23: abelian intertwining algebra on four sectors, central charge 24, group ℤ₂⊕ℤ₂ | as cited; c=24 agrees with 0.3e | none |
| 0.3e source: §4.1 p. 24, Theorem 4.1 | lines 1133–1137 | restriction to `V_Λ^+⊕(V_Λ^T)^+` is a vertex operator algebra | as cited | none |
| 0.3e: inputs kept from Huang's route | Theorem 2.10, p. 19; sketch of Theorem 3.8 | rational, ℝ-graded irreducibles; finitely generated lower-truncated generalized modules are modules; convergence and extension; fusion rules of four sectors | the README's list is the source's | none |
| 0.3e series `S=q(j−744)` | Huang p. 10 | generating function of `V♮` stated as `q(j(q)−744)` | agrees | none |
| Reference entry, the book | year | 1988 in all three places | repaired | none |

The rows for untouched statements stand as in the previous review, of `d23097d`.

Supplier citations of the changed sections, resolved on `main` (2c00ae5).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes | "Layer 6: the Leech lattice by Construction B and an odd shift"; needs line unchanged |
| 4.0d | JetSchemesAndArcSpaces 0.2, 1.1–1.5, 2.4 | yes | yes | only spacing changed |
| 4.3c | FiniteTensorAndExactModuleCategories 0.1 | yes | yes | "0.1 Finite algebra models: supplier comparisons"; only spacing changed |

- Source locators checked against the text: 5 in Huang hep-th/9406190v7 (§1.4 ground weight and θ, §1.5 p. 10, Theorem 2.10 p. 19, §3.4 with Theorem 3.8 pp. 22–23, §4.1 with Theorem 4.1 p. 24), all as cited; also p. 4 for the description's sentence that the proofs' details are published elsewhere.
- Seeded sample: none of the seven targets (three Checks, the refinement of 5.1e and its provenance, two provenance paragraphs) lies in a changed passage; they stand as verified in the previous review.
- The other 60 changed lines insert a space between a word and a number or section; each was read in the diff and changes no statement.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no file changed outside the folder.
- Automatic checks: all pass.
- Elaboration of `Suggested.lean`: no message, exit 0; the file is unchanged and declares nothing.
- Pull request text: the title and description agree with this head (README only, no layer removed or renumbered, year 1988, eight suppliers, Huang's locators).

Overlap check: read ModularCovariantDifferentialEquations (main), CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms, TensorGroupActionsAndEquivariantization (open); nothing shared, as in the previous review; the other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 3 passages compared with 1 source (Huang hep-th/9406190v7), none shared (the four-block formula is forced by the mathematics); no layer added, removed or reordered, so the arrangement was not compared; the text of Frenkel–Lepowsky–Meurman could not be read.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011); the moonshine module of Frenkel–Lepowsky–Meurman (1988) is an example, now built by Huang's intertwining-algebra route (1995); also Li (2004), Arakawa–Kawasetsu (2016); README sources, five read at their locators.

## Not verifiable

- Frenkel–Lepowsky–Meurman, Chapters 9–13: the book is not openly available; what the README takes from it (twisted spaces, pairing, grading, triality) was checked only through Huang's account of it in §§1.3–1.5.
- The claims about the external repository beyond the five files opened in the previous review: not at a pin of this repository.

## Source issues

- **Misprint** in Huang9406190 at §3.4, p. 22: the source says the four-sector space is the sum of the lattice algebra and its θ-fixed subalgebra; it should be the sum of the lattice algebra and its twisted module, as the decomposition into four sectors beside it shows; affects nothing.
- **Misprint** in Huang9406190 at §1.4, p. 10: the source says the bilinear form extending the form on T lives on the lattice algebra; it should be on the twisted module, as its own subscript and defining relations show; affects nothing.

## For the human reviewers

- Licence: the README names many files and declarations of `jcguu95/Lean_VOA` at `72b113f` (Apache-2.0, fork of `Fedor-Popov/Lean_VOA`) as proof material to adapt (README, "Secondary provenance" to the references).
- Scope: about 600 lines of the README are file-by-file notes on that external formalization; whether a roadmap should carry them is not a finding of this review.
- Authorship: the README opens with "Jin-Cheng Guu (@jcguu95) selected the scope … Codex assisted drafting" (lines 37–38).
- Not tested: the moonshine module of 0.3e against Frenkel–Lepowsky–Meurman, whose text could not be read.
- Source status: 0.3e's four-block route cites Huang hep-th/9406190v7, an arXiv text whose p. 4 says the details of its proofs are published elsewhere; Theorem 3.8 has a sketch of proof only.
