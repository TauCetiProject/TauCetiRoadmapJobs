# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #5395 at ed51c87)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2986 changed lines since `ff70832`. Changes are needed for one reason: this head deletes the heading `## Layer 2: Zhu algebras` and the layer's needs paragraph, so the roadmap on `main` loses a layer although its units 2.1–2.4 are still there. The two findings of the previous review are settled (the general pivotal theorem is now cited from Tau Ceti; the new units are now stated on the roadmap's own objects, with a residue that is a small correction), and no false mathematical statement was found in the changed text. There are three small corrections and two format notes; three points are left for the human reviewers.

## R01 (P1) — The head removes the layer heading "Layer 2: Zhu algebras" and its needs paragraph

The README on `main` has eleven layers, 0 to 10. At this head the line `## Layer 2: Zhu algebras` and the paragraph under it ("**Needs:** The applicable grading, translation and Jacobi suppliers in 0.1–0.2, and canonical quotient/algebra APIs. Top-space actions additionally use 1.1. …") are gone: unit 2.1 now follows the last paragraph of 1.7b directly (line 498), inside Layer 1. The layer is part of the record the project's status pages are keyed by, so Zhu algebras would be counted under "modules, categories and contragredients" and Layer 2 would vanish from the coverage; the layer's dependencies are no longer stated anywhere; and Layer 3 still says it needs "Layer 2" (line 556). The head the previous review read still had both lines, so the loss came with the last rewrite of 1.7b.

Restore the heading and its needs paragraph, as they stand on `main`, between the end of 1.7b and unit 2.1. The description's sentence "No existing main layer or unit is removed or renumbered" is then true again; at this head it is not.

## C01 — Seven units still ask, inside the target, for a comparison with a file of the external Lean_VOA repository

The repair moved most of these sentences to the provenance subsections, and each unit now has a statement on the roadmap's own objects. A few sentences remain in the layer text as instructions with no second side in the pinned libraries: 1.3a, third paragraph ("compare … the residual-discharged `contragredientModule` of Contragredient/Modules/ContragredientClose.lean", lines 348–358); 3.1a ("Compare the actual maintained `oLevUnivMap`", line 597); 4.0a ("Compare the actual quotient and bracket span with maintained Modules/Modules/PoissonTrace.lean … transport finite-dimensionality along the resulting linear equivalence", line 700); 4.0c (line 739); 5.1c (line 969); 5.1d (line 991); 5.4a ("identify the maintained Hattori–Stallings pseudo-trace with Miyamoto's interlocked trace", line 1658, and the paragraph at line 1679). An implementer cannot prove a comparison with a structure that neither Mathlib nor Tau Ceti declares, and in each case the theorem is already stated just before. Moving these sentences to "Maintained-source interfaces on the canonical roadmap", as was done for the other units, would finish the repair. The paragraphs already labelled "Proof provenance" (5.1e, 8.2a, 10.2a, 10.3b) read as notes and need nothing.

## C02 — Unit 0.3e states the construction of the moonshine module with no source

0.3e asks for the vertex operator algebra on `W=(V_Λ)^+ ⊕ T^+`, with `W_1=0`, `dim W_2=196884`, simplicity and graded dimension `q(j−744)`, and gives no locator; the references list no text on the construction, and the only pointer is to Lean files of the external repository. The values are right (`q(j−744)=1+0·q+196884·q²+…`, recomputed), but a reader cannot check the hypotheses of the four-block field (the intertwiners `A`, `B` and their locality) against anything. A locator for the construction, in whichever text the author used for the twisted sector and for the two intertwining operators, would settle it.

## C03 — 0.3e names "the canonical Leech lattice" without citing its owner

The Leech lattice is constructed in Rank24LatticeConstructions, Layer 6 (on `main`), and Tau Ceti has it as `leechLattice` in `TauCeti/LinearAlgebra/IntegralLattice/Rank24/Leech/Basic.lean` at the pin, with its evenness, unimodularity and minimum. 0.3e, its needs line and the supplier contracts cite neither, so a reader cannot tell which lattice object `V_Λ` is built on. Add the citation to the needs line of 0.3e and one line under `## Exact supplier contracts`.

## N01 — One TeX subscript outside a code span, and words run together in about thirty lines

Line 794 (4.0f) writes `E_{p−1−i}(M)` in running text; elsewhere the README writes `E_(p−1−i)`. Missing spaces remain, for example "of5.1a", "extension0→K", "ontoM", "Definition2.7", "Theorem3.24's", "beforeLayer10".

## N02 — Line numbers after external declaration names, and sentences that record the state of files on one day

"(BuhlSpanningMain.lean:134)" and "(BuhlSpanningC2.lean:108)" in 5.1e are correct at the cited commit but drift with the next one; the declaration's name and file suffice. "the cached maintained LogHuangODEConvergence.lean", "the inspected files do not discharge", "is superseded in the PBW-relative ordinary branch" and "transitive native qualification" describe a moment, not the mathematics.

## Verified sound

Findings of the previous review, at this head: R01 (targets stated against external structures) partly repaired, remainder is C01; R02 (10.2b re-planned a Tau Ceti theorem) repaired: 10.2b now applies `TauCeti.pivotalOfBalanced`, `TauCeti.sphericalCategory_pivotalOfBalanced` and `TauCeti.pivotalOfBalanced_pivotalIsoApp_hom`, all present at the pin; C01 (description) repaired except the sentence named in R01; C02 (supplier contracts) repaired: seven `### From …` entries added; C03 (two repositories) repaired by the paragraph "Secondary provenance"; C04 repaired for the `q·j` theorems (named, with file, no commit), line numbers remain (N02); C05 repaired (3.4a "Corollary 3.17", 1.6b "Remarks 3.11–3.13 and Definition 3.14"); C06 repaired (5.3d cites VectorValuedModularFunctions §1.2, 5.3e defers the generic clearing and bound to §§4.1–4.2); N01 partly; N02 repaired for the capitals.

Adversarial table (statements the change adds or alters; values computed in this review).

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Layer list (record) | merge base against head | base: layers 0–10; head: 0, 1, 3–10; units 2.1–2.4 present under Layer 1 | layer lost | R01 |
| 0.2a field dictionary | `n=−1` on vacuum | `Y(u)_(−1)1` is the coefficient of `z^0`, equals `u` | consistent | none |
| 0.3a rescaling `(κ,k,h)↦(sκ,k/s,h/s)` | `s≠0` | `c=(k/s)d/((k+h)/s)=kd/(k+h)`; `kκ` fixed | true | none |
| 0.3d lattice graded dimension | `n=0`; A₁, `n=1` | `1·1=1`; `s(0)p(1)+s(1)p(0)=1+2=3=dim sl₂` | true | none |
| 0.3e series `S=E₄³D⁻¹−744X` | coefficients 0, 1, 2; exponent | `1, 0, 196884`; `α=0−24/24=−1`; `q⁻¹S=j−744` | true | C02, C03 |
| 1.6a output weight | modes | `α+β−n−1`; `Y_(−1)(1,−)` has weight shift 0 | true | none |
| 1.7a branch transport | `s=2πi` | same `z`, `exp(sL(0))` conjugation, nilpotent part kept | true | none |
| 1.7b `F_n(L(−1)x,y)` | coefficient of `z^(−n−1)(log z)^k` | `−nF_(n−1)+D_(n−1)(F_(n−1))` | true | none |
| 2.1a `((L(−1)+L(0))u)*v=u∘v` | `v=1` | both sides `L(−1)u+wu`; agrees with Check of 2.1 | true | none |
| 3.1a `φ̄([v]⊗u)=v_(d−n−1)φ(u)` | degree count | `d−(d−n−1)−1=n` | true | C01 |
| 4.0e strictness example | `R=ℂ[x]`, `D=x d/dx`, `K=xR` | `E₁(M)=xR`, `E₁(K)=x²R`, `K∩E₁(M)=xR`; induced map `xR/x²R→R/xR` zero | true | none |
| 4.0f `E_(b_n)⊆C_n`, `b_n=1+(n−2)2^(n−2)` | `n=2,3`; Li Lemma 2.9, Prop. 3.4, Thm 3.5 | `b_2=1`, `b_3=3`; all `k_i≤n−2` and sum `≥b_n` force `r>2^(n−2)` | true | none |
| 4.3b, 4.3c | Huang 0712.4109v1 Thms 3.22, 3.24, Prop. 4.1 | hypotheses as restated: `C₁`, bound `N`, `dim A_N<∞` | supported | none |
| 5.1a weights of `p_iθ^(i)` | weight count | `Δ+2i+2(s−i)=Δ+2s` | true | none |
| 5.1e `p_g(n)t^n≤exp(gt/(1−t)²)`, `C_R` | `t=1/R`; `g=0`; `b=0` | `Σ_d −g log(1−t^d)≤gt/(1−t)²`; `gR/(R−1)²`; `1`; `a_n=0` | true | none |
| 5.1e refinement (sample) | external files at the cited commit | theorem at line 134 gives `∃B, B.Finite ∧ LWGenerated`; `subexponentialCoeffs_of_C2Cofinite` at line 108 takes `bot`, `botWt`, `hbot`, `hLW`; `toIrrLWModule_isMod` is `rfl` | as described | N02 |
| 5.1i eta identities | Fock; affine | `q^(−r/24)Π^r=η^(−r)`; `q^(−c/24)Π^d=q^((d−c)/24)η^(−d)` | true | none |
| 5.3b `[L[0],a[j]]` | weight `K` | `a[j]` shifts weight by `K−j−1` | true | none |
| 5.3d periodic gauge | `λ=α−m` | `e^(2πiατ)=e^(2πiλτ)q^m` | true | none |
| 5.3e interval | supplier §4.2 | `B=(K I).toNat/12`, `−m w∞≤ℓ≤B−m w∞`, `w∞=N` | matches | none |
| 5.5a `N=L(0)−L(0)_s` commutes with modes | `v_n` of weight shift `wt v−n−1` | both `L(0)` and `L(0)_s` shift by the same scalar | true | none |
| 7.3a right exactness | `f=0`; `f=id` | `I(C,X;N)=ker(I(B,X;N)→I(A,X;N))`; `C=B`; `C=0` | true | none |
| 8.2a evaluation exponents | iterate | inner output weight `w`; outer `δ`; power `u^(w−α−β)` | true | none |
| 8.3a loop lift | winding `n` | start value `ell₂−2πin` | true | none |
| 9.2a five-bracketing table | positions `1+s+r,1+s,1,0` | differences `r`, `s`, `s+r`, `1+s`, `1+s+r` give the five factors | true | none |
| 9.2b phases | `p_+(n)=exp(−πi(n+1))` | `p(n+1)=−p(n)`; `p(n)²=exp(−2πi(n+1))` | true | none |
| 10.1a rescaling | `zig_X=s·id` | `η↦s⁻¹η` gives `zig_X=id`; `ε≠0` forces `zig_Y=id` | true | none |
| 10.2a balancing | weights | `e^(2πi(α+β−n−1))=e^(2πiα)e^(2πiβ)e^(−2πi(n+1))` | true | none |
| 10.2b | Tau Ceti at the pin | three declarations present; component formula `twist ≫ drinfeldIso` | cited, not restated | none |
| 10.3b, 10.3c modular relation | `(ST)³=S²` | `TSTST=S`; with `T=T_0t`: `tStSt=T_0^(−3)S` | true | none |

Supplier citations of the changed sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2a, 0.3a | AffineLieAlgebras A6.1–A6.2 | yes, on main | yes | |
| 0.3b, 0.3c, 0.3d | AffineLieAlgebras A6.1, A6.2, A7.1 | yes | yes | A7.1: any symmetric `B`, uncharged Fock module |
| 0.3c | IntegralLattices 0A–0B, 1A, 2A | yes | yes | row labels; `ofIntegralForm`, `restrictFullIsometry` at the pin |
| 0.3d, 5.1i | QSeriesPartitionsAndMockModularForms §§1.4, 1.6, 3.5 | yes | yes | `Π_K` inverse of `P̂₊(1;X)` |
| 0.3d, 5.1i | ThetaSeries §§2.4, 2.7, 3.1, 3.3 | yes | yes | shells empty unless `t∈2ℕ` |
| 0.3e | (Leech lattice) | Rank24LatticeConstructions Layer 6, not cited | — | C03 |
| 3.0 | AffineLieAlgebras A8.1 | yes | yes | mode/enveloping functor, nonnegatively graded |
| 4.0d | JetSchemesAndArcSpaces 0.2, 1.1–1.5, 2.4 | yes | yes | `Δⱼ=Δ₁ʲ/j!` over ℚ-algebras |
| 4.3c | FiniteTensorAndExactModuleCategories 0.1 | yes | yes | projective generator, `End(P)` |
| 5.1e | CertifiedModularFunctionComputation §4.2 | open pull request | named as a consumer | no supplier edge |
| 5.3d | VectorValuedModularFunctions §§1.1–1.4, 2.1, 4.1 | yes | yes | §1.2 value span |
| 5.3d | ModularCovariantDifferentialEquations §§1.1–1.3, 3.6 | yes | yes | §3.6 needs unit-modulus eigenvalues |
| 5.3d | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes | yes | |
| 5.3d | ModularFormsPartII §7.3 | yes | yes | imposes `ρ(−I)=1`, semisimple `ρ(T)` |
| 5.3d | PrincipalPartsOfVectorValuedModularForms | open pull request | named as a consumer | no supplier edge |
| 5.3e | VectorValuedModularFunctions §§4.1–4.2 | yes | yes | `compare_via_scalar_sturm` in its Lean file |
| 10.2b | PivotalSpherical; Tau Ceti pivotal files | yes | yes | |

- Source locators opened in this review: 14 in two arXiv texts (Li math/0409140v1: Lemmas 2.9, 4.2, Props 3.4, 4.4, 4.5, Thm 3.5; Huang 0712.4109v1: Thms 3.3, 3.22, 3.24, 4.5, Props 3.7, 3.21, 4.1, 4.4, Cors 3.17, 4.6), all as cited; the previous review opened 75 in 13 texts.
- Seeded sample: the three Checks (2.1, 4.0, 5.3) are untouched and agree with the new 2.1a, 4.0e and 5.3a; the refinement of 5.1e and the three provenance paragraphs were checked against 9 files of the external repository at the cited commit.
- Library declarations opened at the pins: `pivotalOfBalanced`, `pivotalOfBalanced_pivotalIsoApp_hom`, `sphericalCategory_pivotalOfBalanced`, `IntegralLattice.ofIntegralForm`, `restrictFullIsometry`, `leechLattice`, `normalizedDerivOfComplex`.
- Cross-roadmap citations resolved on main: 17 rows above.
- The record: 11 layers at the merge base, 10 at the head (R01); no unit removed; `Suggested.lean` unchanged, declares nothing, elaborates with no message.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no change outside the folder.
- Automatic checks: all pass except the TeX note (N01) and the note on `import Mathlib`.
- Headline theorems (Huang's modular tensor category; the braided tensor category of a C₂-cofinite VOA): not statable at the pins, as the module docstring says (no conformal VOA or module carrier in the libraries); nothing to probe for padding.

Downstream use: Huang's modular tensor category theorem, 6 clauses: simple CFT-type VOA → 0.1–0.2; `V′≅V` → 1.3; complete reducibility → 4.2b; `C₂`-cofiniteness → 4.0; tensor, braiding, twist → 6.2–6.3, 9.2, 10.2 with Tau Ceti's pivotal declarations; rigidity and nondegeneracy → 10.1, 10.3.

Overlap check: read ModularCovariantDifferentialEquations (main), CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms, TensorGroupActionsAndEquivariantization (open); nothing shared: the three open roadmaps consume this one, the finite coefficient test is owned by VectorValuedModularFunctions and cited, the Leech lattice by Rank24LatticeConstructions (C03). The other open pull request that touches this folder merges cleanly.

Source independence: changed passages only; 6 passages compared with 2 sources (Li, Huang 0712.4109v1), none shared; no layer added or reordered, so the arrangement was not compared (the lost heading is R01); the provenance subsections follow the external repository's file names, reported to the human reviewers.

Research link: The headline is Huang's modular tensor category theorem (Huang 2005/2008) with the logarithmic theory of Huang–Lepowsky–Zhang (2010–2011) and Huang (2007); the change adds Li (2004), Arakawa–Kawasetsu (2016) and Dong–Lin–Ng (2015); README sources, read at their locators.

## Not verifiable

- The claims about the external repository beyond the nine files opened (for instance the Moonshine, genus-one and hexagon provenance subsections): not at a pin of this repository.
- Dong–Lin–Ng, journal p. 2142; HLZ VIII version 1 "pp. 13–16"; Etingof–Schedler in the journal: not reread at this head; the changed text cites them as before.
- The construction of the moonshine module (0.3e): the README gives no source to check it against (C02).

## Source issues

- **Error** in Li, *Abelianizing vertex algebras* (math/0409140v1) at Theorem 3.5, equation (3.12), p. 14: the source says that `E_m(W)` lies in `C_n(W)` whenever `m ≥ (n−2)2^(n−2)`, which at `n=2` allows `m=0`; it should be for `m ≥ 1` as well, since `E_0(W)=W` and the proof takes a word with every `k_i ≥ 1`; affects nothing.

## For the human reviewers

- Licence: the README names many files and declarations of `jcguu95/Lean_VOA` at `72b113f` (Apache-2.0, fork of `Fedor-Popov/Lean_VOA`; headers read "Copyright (c) 2026 Fedor K. Popov") as proof material to adapt (README, from "Secondary provenance" to the references).
- Scope: about 550 lines of the README are file-by-file notes on that external formalization; whether a roadmap should carry them is not a finding of this review.
- Authorship: the README now opens with "Jin-Cheng Guu (@jcguu95) selected the scope … Codex assisted drafting and source review" (lines 37–40).
