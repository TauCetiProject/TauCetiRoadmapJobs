# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `90aa369`, all of which arrive with the merge of `main`: the citations of AdelicAlgebraicGroups now read `§3.7`, and the Needs lines of ALS.F.7 and ALS.4.5 name three Tau Ceti declarations in place of a layer of RepresentationTheory/LieHighestWeight that has no heading. The new citations resolve and the declarations exist at the pin with the hypotheses the two units use. Accepted with no finding; one small correction (the same missing layer is still cited in four other places) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — Four passages still cite "Layer 4" of RepresentationTheory/LieHighestWeight, which that roadmap does not have

The Needs lines of ALS.F.7 and ALS.4.5 now cite Tau Ceti for the highest-weight classification and complete reducibility, but the Dependencies of Layer ALS.F (line 788, "Layers 4, 5, 7 and 9"), the Dependencies line at 3767 ("Layers 4, 5 and 9"), the scope paragraph (line 4760, "(Layers 4, 5, 7 and 9)") and the contract entry (lines 4974–4975, "Layer 4 (finite-dimensional irreducibles are the `L(λ)` …), Layer 5 (Weyl's complete reducibility)") still send the reader to a Layer 4. LieHighestWeight has Layers 0, 3 and 5–10; its scope table lists Layer 4 as supplied by Tau Ceti, and its Layer 5 is opposition and invariant forms (§5.1, the dual of `L(λ)`), not complete reducibility. So the layer's Dependencies disagree with the Needs line of its own unit ALS.F.7, and the contract entry attributes complete reducibility to a layer that does not state it.

The same sentences stand on `main`, so this is not of this pull request's making. The smallest change is to write in those four places what the two Needs lines now say: Layers 5 (duality), 7 and 9, with the classification and complete reducibility cited as `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible` and `TauCeti.exists_isCompl_of_isKilling`.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5032–5033) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4820) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## Previous findings

The previous report (of `90aa369`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5032–5033). Repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Shared algebraic Cartan comparison (ALS.0.1), now citing AdelicAlgebraicGroups §3.7 for the datum `ρ(θ(g)) = b⁻¹ρ(g⁻¹)ᵀb` | `SL₂`, `b = I`; `𝔾_m` with `θ` inversion; `𝔾_m` with `θ = id`, `ρ = diag(a, a⁻¹)` | `θ(diag(2,½)) = diag(½,2)`, fixed group `SO(2)`; `ρ(a⁻¹) = a⁻¹` both sides, twist `U(1)`; `id` forces `b` antidiagonal, eigenvalues `±c`, not positive | both directions agree; the identity excluded on both sides, as the Check says |
| ALS.F.7 (i), duals, against LieHighestWeight §5.1 | `GL₂`, `λ = (k, 0)` | README: `λ^∨ = (−λ₂, −λ₁) = (0, −k)`; supplier: `−w₀λ = −(0, k) = (0, −k)` | equal |
| ALS.F.7 (i), classification and semisimplicity, against the two Tau Ceti declarations | `sl₂` | classification: `K` algebraically closed of characteristic 0, Killing form nondegenerate, one dominant integral weight `n = λ(h) ∈ ℕ` per irreducible; complete reducibility: characteristic 0 only, no algebraic closure | the declarations cover the semisimple, algebraically closed case; the split field `E` and the centre remain ALS.F.7's own content with Layer 9, as its Needs says |
| ALS.4.5, dot action, against LieHighestWeight Layer 7 (`w·λ = w(λ+ρ)−ρ`) | `GL₂`, `λ = (k, 0)`, `ρ = (½, −½)` | `s(λ+ρ) − ρ = (−½, k+½) − (½, −½) = (−1, k+1)`; README Check: `H¹ = E(−1, k+1)` | equal |
| ALS.4.5, `TauCeti.casimirElement` | `sl₂`, `κ(h,h) = 8`, `κ(e,f) = 4` | `Ω = h²/8 + (ef+fe)/4` acts on `L(n)` by `n(n+2)/8`; supplier's eigenvalue `⟨λ+ρ,λ+ρ⟩−⟨ρ,ρ⟩ = ((n+1)² − 1)/8` | equal |

The rows of the previous review for the untouched statements stand as in the previous review, of `90aa369`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ALS.0.1 (statement, API, Needs) | AdelicAlgebraicGroups §3.7 | yes, `### 3.7 Subgroup containment and orbit maps` | yes: the algebraic Cartan datum (`ρ`, positive `b`, `θ`, the inverse-adjoint equation), `Fix(θ)` maximal compact, existence for every connected reductive `ℚ`-group | AdelicAlgebraicGroups has no id `AA.3.7`; `§3.7` is the id its heading carries |
| ALS.0.1, shared algebraic Cartan comparison | AdelicAlgebraicGroups §3.7 | yes | yes, the same datum; applied to `Res_{F/ℚ}G`, which is a connected reductive `ℚ`-group | |
| ALS.0.2 | AdelicAlgebraicGroups §3.7 | yes | yes, the datum identified by ALS.0.1 | §1.4 on the same line unchanged |
| ALS.0.1 (Needs) | LieGroups (in RepresentationTheory), Layer 9 | yes: `## Layer 9: the Cartan, Iwasawa, and KAK decompositions` | yes: §9.1 the closed transpose-stable matrix model with the lift of `h ↦ (hᵀ)⁻¹`; §9.2 `K_H = H ∩ O(N)` compact and maximal, with `GL_n(ℝ)`, `O(n)` as its example | citation unchanged by the diff; the section around it changed |
| ALS.0.2 (statement, Needs) | LieGroups (in RepresentationTheory), Layer 9 | yes | yes: §9.2 defines `IsRealReductive` by a Cartan datum and proves `K × 𝔭 ≅ G`, `(k, X) ↦ k·exp X`, with `𝔨`, `𝔭` the `±1` eigenspaces of `dθ`; §9.1 has `θ` negating the split centre | finitely many components and compact central data are hypotheses of the §9.1 model, which ALS.0.2 supplies from ALS.F.1 and ALS.0.1 |
| ALS.2.1 | AdelicAlgebraicGroups §3.7 | yes | yes: the datum and the fixed compact of the Siegel coordinates (§3.7 lines on the Cartan-stable Siegel torus) | |
| ALS.F.7 | LieHighestWeight (in RepresentationTheory), Layers 5, 7 and 9 | yes: `## Layer 5`, `## Layer 7`, `## Layer 9` | yes: §5.1 dual of `L(λ)` is `L(−w₀λ)`; §7.1 centre and Harish-Chandra isomorphism; §9.1 reductive irreducibles | Layer 4 no longer cited here |
| ALS.4.5 | LieHighestWeight (in RepresentationTheory), Layers 7 and 9 | yes | yes: Layer 7 has the dot action and central characters on dot orbits, Layer 9 the reductive case; `W^P` is defined in ALS.4.5 itself | |

- Changed since `90aa369`: 31 lines of the README, identical to the README on `main` in those lines (0 occurrences of `AA.3.7` on `main`; the two Needs lines read the same there). `Suggested.lean` and the pins unchanged.
- Library declarations opened at the pin: 3. `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible` (`TauCeti/Algebra/Lie/HighestWeight/Existence.lean`), `TauCeti.exists_isCompl_of_isKilling` (`TauCeti/Algebra/Lie/HighestWeight/CompleteReducibility.lean`), `TauCeti.casimirElement` (`TauCeti/Algebra/Lie/UniversalEnveloping/Casimir.lean`); all in namespace `TauCeti`.
- Source locators read in the text: 1 for the seeded sample that falls in a changed passage, "Shared algebraic Cartan comparison": [Mil17, §1, Theorem 1.16 and Example 1.17(b)–(c), p. 15] (Mil17 lines 639 and 686–701: existence iff reductive, conjugacy by a real point, the transpose-stable realization; printed page 15). The other sample targets lie in untouched text and stand as read before.
- Cross-roadmap citations resolved at this head: 8 rows above; 0 remaining occurrences of `AA.` ids in the README.
- Title and description: the paragraph on this roadmap (Tau Ceti's Cartan-involution predicate, the *In Tau Ceti:* line of ALS.0.1, the two theorems of `Suggested.lean`) and the new-units row agree with the head; the 31 changed lines are `main`'s and need no statement there.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; the other open revisions conflict with this pull request in other folders only.

Source independence: changed passages only; 1 passage compared with 1 source (the comparison paragraph of ALS.0.1 with Mil17 Theorem 1.16 and Example 1.17), none shared; the other changed lines are citations and Needs lines; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator, and the statement of ALS.4.5 was checked on instances only.
- The description's counts over the whole pull request were not recounted: they concern the other folders, each with a review of its own.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
