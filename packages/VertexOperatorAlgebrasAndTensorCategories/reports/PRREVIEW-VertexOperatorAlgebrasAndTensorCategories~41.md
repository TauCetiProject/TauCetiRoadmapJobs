# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at d23097d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3056 changed lines since `ff70832`. The folder is accepted: the one finding of the previous review is repaired (the heading `## Layer 2: Zhu algebras` and its needs paragraph are back, word for word as on `main`), its three small corrections are settled, and no false mathematical statement was found in the changed text, whose statements, supplier citations and sampled Checks were recomputed. There are two small corrections (the year of the Frenkel–Lepowsky–Meurman book; the description names one of the eight suppliers the change adds) and two format notes, none blocking, and one question for the author. Four points are left for the human reviewers.

## C01 — The Frenkel–Lepowsky–Meurman book is dated 1989; the publisher's record gives 1988

The provenance paragraph for 0.3e ("Vertex Operator Algebras and the Monster (1989), Chapters 9–13", line 3537) and the reference entry ("Academic Press, 1989, first edition", line 3678) give 1989. The publisher's record for the volume (Pure and Applied Mathematics 134) dates every chapter 1988, and the book is cited as 1988 in the literature; a reader looking for a 1989 edition finds none. The chapter pages are right as written: the same record gives Chapter 9 pp. 255–296, 10 pp. 297–339, 11 pp. 341–372, 12 pp. 373–415, 13 pp. 417–459. Change the year to 1988 in both places.

## C02 — The description names one of the eight suppliers this change adds

The description mentions only Rank24LatticeConstructions as a supplier. Against `main` the change adds eight subsections to `## Exact supplier contracts`: IntegralLattices, Rank24LatticeConstructions, QSeriesPartitionsAndMockModularForms, ThetaSeries, JetSchemesAndArcSpaces, FiniteTensorAndExactModuleCategories, VectorValuedModularFunctions and ModularCovariantDifferentialEquations (lines 2873–2948; `main` has three). A reader of the description cannot tell that the roadmap now depends on them. One sentence listing the eight would do; the description's "1989" for the book changes with C01.

## N01 — Three sentences record what was looked at, not the mathematics

"Only the public contents and edition metadata were checked here." (0.3e, line 284), "The public publisher/Google Books metadata and contents establish these chapter locators only; the full construction proofs are not qualified by that access." (lines 3541–3543) and "public contents establish chapter locators, not a completed source-proof qualification" (References, line 3680) describe a day's work. The citation "Chapters 9–13" with its pages says all a reader needs.

## N02 — Words are still run together in about sixty places

For example "Theorem2.2", "Proposition2.11", "Lemma4.2 and equation4.7", "withf", "of1.7/7.2", "and7.2", "weight0", "FiniteTensorAndExactModuleCategories0.1", "EGNO§1.8".

## Questions for the author

- 0.3e builds the vertex algebra on `(V_Λ)^+ ⊕ T^+` from two intertwining operators `A`, `B` in a four-block field. The abstract of Huang, *A nonmeromorphic extension of the moonshine module vertex operator algebra* (arXiv hep-th/9406190), describes exactly such a proof, by an intertwining algebra on the sum of the Leech lattice algebra and its twisted module, whereas Frenkel–Lepowsky–Meurman reach the vertex operator algebra structure through triality. Is Huang's paper the source for the four-block route, with the book for the spaces, the grading and the dimension count? Neither text was read here (the book is not openly available; only the abstract of the paper was opened), so this is not a correction.

## Verified sound

Findings of the previous review, at this head. R01 (layer heading removed): repaired; "## Layer 2: Zhu algebras" and the paragraph "**Needs:** The applicable grading, translation and Jacobi suppliers in 0.1–0.2, and canonical quotient/algebra APIs. …" stand at lines 488–493, identical to `main`; both texts have layers 0–10 with the same titles, and the ten lines the change deletes from `main` are each replaced by a longer statement of the same item. C01 (comparisons with external files inside targets): repaired; 1.3a, 3.1a, 4.0a, 4.0c, 5.1c, 5.1d and 5.4a now state their theorems on the roadmap's own objects and the comparisons are in the appendix "Proof-material comparisons for the canonical targets in …". C02 (0.3e without a source): repaired at chapter level (remaining: C01, N01 and the question). C03 (Leech lattice owner): repaired; needs line of 0.3e and "### From Rank24LatticeConstructions". N01: the TeX subscript is gone, spacing partly (N02). N02: line numbers after declaration names are gone; "cached", "inspected", "superseded" are gone.

Adversarial table (statements changed since the previous head, the sampled targets, and the statements a remark touches; values computed in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Layer list (record) | merge base against head | both: layers 0–10, same titles; Layer 2 needs paragraph identical; 10 deleted lines each restated | kept | none |
| 0.3e `W_1=0`, `dim W_2=196884` | weights 1, 2 | `(V_Λ)_1=𝔥`, θ=−1, so 0; `T` starts at `24/16=3/2`; weight 2: `300+196560/2+24·4096=300+98280+98304=196884` | true | none |
| 0.3e series `S=q(j−744)` | coefficients 0, 1, 2 | `1, 0, 196884`; `α=0−24/24=−1` | true | none |
| 0.3e Leech supplier | form, minimum | Tau Ceti form is dot product over 2 (`ConstructionA.form 2`); `B(s,s)=4`; `minimum_leechLattice = 4`; no vectors of norm 2 | matches "halved dot product", "minimum 4" | none |
| 0.3e source | publisher's chapter record | Ch. 9 p. 255, 10 p. 297, 11 p. 341, 12 p. 373, 13 p. 417; year 1988 against README 1989 | pages right, year not | C01 |
| 1.3a self-duality | lattice module `V_(λ+L)`, `2λ∉L` | graded dimensions of `M`, `M′` equal, yet `M′≅V_(−λ+L)≇M` | "linear equivalence alone is not self-duality" true | none |
| 2.1 Check (sample) | `v=1` | `u*1=u_(−1)1=u`; `u∘1=u_(−2)1+wt(u)u_(−1)1=(L(−1)+L(0))u`; exponent `wt(u)−1` gives `L(−1)u+(wt(u)−1)u` | true, discriminating | none |
| 3.1a `φ̄([v]⊗u)=v_(d−n−1)φ(u)` | degree; `n=0`, `v=1` | `d−(d−n−1)−1=n`; `1_(−1)φ(u)=φ(u)` | true | none |
| 4.0 Check (sample) | commutative `B`, `T=0` | `Y(a,z)b=ab`, `a_(−2)b=(Ta)_(−1)b=0`, `a_(0)b=0`: `C₂=0`, `R=B`, bracket 0 | true | none |
| 4.0a `HP₀(R_V)` finite | `C₂`-cofinite | quotient of the finite-dimensional `R_V` by a subspace | true | none |
| 4.0c bidegrees | `n=−1`; `n≥0` | Li degree `r+s−(−1)−1=r+s`; `r+s−n`; conformal `N+M−n−1` gives `N+M` at `n=−1` | consistent | none |
| 5.1c contragredient trace | quasi-primary; vacuum | only `j=0` survives: `(−1)^k T_M(v,α)`; `k=0`: `dim M′_α=dim M_α` | true | none |
| 5.1d additivity | `v=1` | `o(1)=id`: `dim B_α=dim A_α+dim C_α` | true | none |
| 5.1e refinement (sample) | generation transfer | `B⊆span B′⊆Gfil B′ 0`, so `Gfil B 0≤Gfil B′ 0`; components need not be independent | true | none |
| 5.1e provenance (sample) | external files at the cited commit | `exists_finite_lwGenerated_of_irreducibleLW` gives `∃B, B.Finite ∧ LWGenerated`; `subexponentialCoeffs_of_C2Cofinite` takes `bot`, `botWt`, `hbot`, `hLW` | as described | none |
| 5.3 Check (sample) | semisimplicity dropped | ordinary traces of a non-semisimple `C₂`-cofinite algebra need pseudo-traces (5.4) for a stable span | true | none |
| 5.4a Hattori–Stallings | `P=A` free of rank 1 | `tr_φ(f)=φ(f(1))`; change of basis by a unit `a` gives `φ(a f(1) a⁻¹)`, equal since `φ` symmetric | well defined | none |
| 8.2a provenance (sample) | external files | `ordinary_fourPoint_convergence_range_pbw (hV : StronglyRational W)`, `ordinaryFourPointInput_pbw` present | as described | none |
| 10.2a provenance (sample) | external file | `tw α=exp(2πiα)`, `tw(α+k)=tw α`, `twistIso`, `twist_naturality` present | as described | none |

Supplier citations of the changed sections, resolved on `main` in this review.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2a, 0.3a–0.3d | AffineLieAlgebras A6.1, A6.2, A7.1 | yes | yes | |
| 0.3c | IntegralLattices 0A–0B, 1A, 2A | yes | yes | row labels of its "From Tau Ceti" table |
| 0.3d, 5.1i | QSeriesPartitionsAndMockModularForms §§1.4, 1.6, 3.5 | yes | yes | |
| 0.3d, 5.1i | ThetaSeries §§2.4, 2.7, 3.1, 3.3 | yes | yes | |
| 0.3e | Rank24LatticeConstructions Layer 6 | yes | yes | form `(∑xᵢyᵢ)/2`, shift of norm 4; seven Tau Ceti names present at the pin |
| 3.0 | AffineLieAlgebras A8.1 | yes | yes | |
| 4.0d | JetSchemesAndArcSpaces 0.2, 1.1–1.5, 2.4 | yes | yes | |
| 4.3c | FiniteTensorAndExactModuleCategories 0.1 | yes | yes | |
| 5.3d | VectorValuedModularFunctions §§1.1–1.4, 2.1, 4.1 | yes | yes | |
| 5.3d | ModularCovariantDifferentialEquations §§1.1–1.3, 3.6 | yes | yes | on `main` |
| 5.3d | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes | yes | |
| 5.3d | ModularFormsPartII §7.3 | yes | yes | |
| 5.3e | VectorValuedModularFunctions §§4.1–4.2 | yes | yes | |
| 10.2b | PivotalSpherical; Tau Ceti pivotal files | yes | yes | |

- Seeded sample: the three Checks (2.1, 4.0, 5.3), the refinement of 5.1e and its provenance, and the provenance paragraphs of 8.2a and 10.2a, as in the table; those of 9.3a and 10.3b name files and no declaration that was located, and were read only.
- Source locators opened: Dong–Jiang math/0601626v2 (Lemma 4.1, Corollary 4.2, Theorem 4.13), Li math/0409140v1 (Propositions 2.11, 2.13, 3.8, Theorem 2.12, Corollary 3.6, Lemma 4.2), HLZ I 1012.4193v7 (Theorem 2.34, equation (2.102)), Huang 0712.4109v1 (Theorem 3.24): 12 locators in 4 texts, all present as cited; the book's five chapter pages against the publisher's record.
- Library declarations opened at the pin: `leechLattice`, `leechLattice_form`, `isEven_leechLattice`, `isUnimodular_leechLattice`, `isPosDef_leechLattice`, `finrank_leechLattice` (Rank24/Leech/Basic.lean), `minimum_leechLattice`, `vectorsOfNorm_two_leechLattice` (Minimum.lean), `ConstructionA.form`.
- External formalization: 5 files read at commit `72b113f` of the fork.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no file changed outside the folder.
- Elaboration of `Suggested.lean`: no message; the file is unchanged against `main` and declares nothing, so there is nothing to probe for padding.
- Automatic checks: all pass.
- Headline theorems (Huang's modular tensor category; the braided tensor category of a `C₂`-cofinite algebra): not statable at the pins, as the module docstring says (no conformal vertex operator algebra or module carrier in the libraries).

Downstream use: Huang's modular tensor category theorem, 6 clauses: simple CFT-type algebra → 0.1–0.2; `V′≅V` → 1.3, 1.3a; complete reducibility → 4.2b; `C₂`-cofiniteness → 4.0; tensor, braiding, twist → 6.2–6.3, 9.2, 10.2 with Tau Ceti's pivotal declarations; rigidity and nondegeneracy → 10.1, 10.3.

Overlap check: read ModularCovariantDifferentialEquations (main), CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms, TensorGroupActionsAndEquivariantization (open); nothing shared: the three open roadmaps consume this one, and the Leech lattice is owned by Rank24LatticeConstructions and cited. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 6 passages compared with 4 sources (Dong–Jiang, Li, HLZ I, Huang 0712.4109v1), none shared; the source line of 0.3e lists the five chapter subjects of the book, which a citation of chapters cannot avoid; no layer added, removed or reordered, so the arrangement was not compared; the text of Frenkel–Lepowsky–Meurman could not be read.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011); the change adds the moonshine module of Frenkel–Lepowsky–Meurman (1988) as an example, and Li (2004), Arakawa–Kawasetsu (2016); README sources, four read at their locators.

## Not verifiable

- Frenkel–Lepowsky–Meurman, Chapters 9–13: the book is not openly available; only the publisher's chapter record (titles, pages, year) was read, so the construction of 0.3e was not compared with it.
- The claims about the external repository beyond the five files opened (for instance the "Product, Pair and Mid" material of 9.3a and the dimension and S-matrix producers of 10.3b): not at a pin of this repository.
- Miyamoto's interlocked trace (5.4a): not reread at this head.

## Source issues

- none

## For the human reviewers

- Licence: the README names many files and declarations of `jcguu95/Lean_VOA` at `72b113f` (Apache-2.0, fork of `Fedor-Popov/Lean_VOA`) as proof material to adapt (README, "Secondary provenance" to the references).
- Scope: about 600 lines of the README are file-by-file notes on that external formalization; whether a roadmap should carry them is not a finding of this review.
- Authorship: the README opens with "Jin-Cheng Guu (@jcguu95) selected the scope … Codex assisted drafting and source review" (lines 37–40).
- Not tested: the construction of the moonshine module in 0.3e against its cited book, whose text could not be read; the README itself says only the contents were consulted (line 284).
