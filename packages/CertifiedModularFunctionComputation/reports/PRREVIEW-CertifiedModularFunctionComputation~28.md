# Review of CertifiedModularFunctionComputation (pull request #5005 at 357d893)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 55 lines changed since `bb5dd7b`, all in `README.md`, and no statement changes. The previous review's small correction and both format notes are repaired: §1.1 now says accurately that PrincipalPartsOfVectorValuedModularForms §2.1d proves its own period translation and does not depend on this section, the Laurent paragraphs of §4.2 name each Tau Ceti declaration with its file instead of reporting the library's state, and the spacing and the abbreviated supplier are fixed. There are no findings, no small corrections and no format notes. Six points are left to the human reviewers, as before.

## Previous findings

The previous report had no findings (R); its small correction and format notes are accounted for here.

- C01 (§1.1 called the period translation "one generic adapter with its fixed-height specialization") — repaired: "PrincipalPartsOfVectorValuedModularForms §2.1d proves the same period translation for its own fixed-height use and does not depend on this section" (lines 41–43). That section, at the head of #5004, says the same of itself.
- N01 (§4.2 reported the library's state: "At this PR's TauCeti pin…", "The implemented") — repaired: "Reuse the named Laurent, growth and raw q-expansion uniqueness declarations above" (line 628); each of the five declarations is now named with its file, and each is in that file at the pin.
- N02 (missing spaces; "QSeries carrier/expansion") — repaired: "Sections 1.1–1.3", "period 1", "at 0", "index 0", "below −N", "at ρ", "larger ρ", "Definition 1", "Corollary 2", "pp. 41–42", "Apache 2.0"; the first line of "Dependency DAG and ownership" reads "QSeriesPartitionsAndMockModularForms §§8.1, 8.4a carrier/expansion".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound, with the period translation the changed paragraph describes | `F=e(τ)`, r=0, n=1, `y₀=1/2`; substitution `x=t−1/2` | `M₀=e^(−π)`, bound `e^(−π)e^(π)=1=∣a(1)∣`; integrand period 1 so `∫_(−1/2)^(1/2)=∫_0^1`; origin phase `e^(πin)`, gauge `e^(−2πirx)`, both modulus 1 | sharp; translation costs nothing | none |
| 4.2 Laurent route (text changed, statement unchanged) | `f=q⁻¹+2`, N=1; `q(τ+iU)`; pinned hypotheses | `H=1+2q`: `a₀=coeff₋₁=1`, `a₁=coeff₀=2`, so n=N ↔ gauge 0; `q(τ+iU)=e^(−2πU)q(τ)`; Laurent sum eventual at the cusp, uniqueness needs every τ∈ℍ | agrees with the five pinned statements | none |
| Dependency DAG, first line | the two cited sections | QSeriesPartitionsAndMockModularForms 8.1 "real-analytic modular spaces" and 8.4a "Fourier expansion with general parabolic monodromy" both on main | resolves | none |

The rows for the untouched statements stand as in the previous review, of `bb5dd7b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CertifiedFourierApproximation §1.1 | yes, main | yes | `∣c_n∣≤w⁻¹∫₀ʷ∣g∣` on an unshifted period `[0,w]`; pointwise bound via `TauCeti.norm_fourierCoeffOn_le` |
| 1.1 | PrincipalPartsOfVectorValuedModularForms §2.1d | yes, head of #5004 | yes | fixed height 1/2; "Prove this section's period-origin adapter by translating … from [−1/2,1/2] to [0,1]"; applies CertifiedFourierApproximation §1.1; "no dependence on CertifiedModularFunctionComputation" |
| 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | 8.1 defines `A_k(Γ,ρ)` and exponential cusp growth; 8.4a gauges by `exp(−2πiAx/w)` and recovers coefficients by integration over one period, for `0≤Re(λ)<1` |
| 4.2 | VectorValuedModularFunctions §2.1 | yes, main | yes | fixed cusp expansion for semisimple `T^w`, `0≤Re(r_j)<1`; the ordinary Laurent series is that of the periodic gauge `exp(−2πi r_j τ/w)F_j`; itself a specialization of QSeriesPartitionsAndMockModularForms §8.4a |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories §§1.1, 5.1–5.2 | yes, main | yes | 1.1: ordinary modules have the internal L(0)-eigenspace decomposition; 5.1: graded traces and all-state coefficient growth, complex weights kept; 5.2: `tr_W(o(v)q^(L(0)−c/24))`. 4.2 takes growth and finite dimensionality as explicit premises |
| Dependency DAG and ownership | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | carrier; Fourier expansion with general parabolic monodromy |
| Dependency DAG and ownership | VectorValuedModularFunctions (specialization; §2.2) | yes, main | yes | unchanged line, as in the previous review |

- Library declarations opened at the pin (Tau Ceti `f98bd9c`), all under `TauCeti/NumberTheory/ModularForms/QExpansion/`: `TauCeti.UpperHalfPlane.hasSum_laurentQExpansion` (`Laurent.lean`; hypotheses `0<h`, periodicity of `f ∘ ofComplex`, meromorphy of the cusp function at 0; conclusion eventual at `atImInfty`, ℤ-indexed), `analyticAt_cuspFunction_qParam_pow_mul` and `laurentQExpansion_coeff_natCast_sub` (`Laurent.lean`; hypothesis `−k ≤ meromorphicOrderAt`), `meromorphicAt_cuspFunction_of_isBigO_exp` (`Growth.lean`; periodicity, eventual `MDifferentiableAt`, `f=O(exp(C·im τ))`), `qExpansion_coeff_unique` (`Basic.lean`; analytic cusp function and `HasSum` at every τ). 5 of 5 agree with what the README says of them.
- Cross-roadmap citations resolved: the 7 rows above. The lead that only an open revision defines 1.1 and 5.1 of VertexOperatorAlgebrasAndTensorCategories is wrong again: main states both as labelled units ("1.1 Use full native weak actions…", "5.1 Construct square-bracket coordinates, graded traces…").
- Source locators: the diff changes only the spacing of the Manschot–Moore and Whalen locators; they stand as checked in the previous review. No sampled target's source text is touched by the diff.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes; `Suggested.lean` and `metadata.toml` are unchanged since `bb5dd7b`.
- Elaboration: `Suggested.lean` elaborates with `sorry` on its two theorems (lines 45 and 56) as the only warnings; the three elaborated signatures are as in the previous review.
- Pull request text: the title and description agree with the head (a new roadmap; README, two headline signatures, `metadata.toml`; the last paragraph describes exactly the three repairs above).

Overlap check: read PrincipalPartsOfVectorValuedModularForms (#5004), VertexOperatorAlgebrasAndTensorCategories (main and #5395), FiniteLinearConstraintCertificates, CertifiedFourierApproximation, ModularCovariantDifferentialEquations, VectorValuedModularFunctions; shared: the centred-period coefficient extraction — stated here (§1.1, general height) and in PrincipalPartsOfVectorValuedModularForms §2.1d (height 1/2), each for its own use and now described so in both texts; the Laurent q-expansion and coefficient uniqueness — the pinned Tau Ceti (cited); the remaining owners as in the previous review.

Source independence: changed passages only: 3 changed prose passages (§1.1 ownership paragraph, the Laurent paragraphs of §4.2, the DAG line) compared with the docstrings of the three pinned files they cite and with PrincipalPartsOfVectorValuedModularForms §2.1d, none shared; no source passage is involved. Largest share Whalen, 3 of 8 locators, as before; the arrangement was not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 give proved error bounds for Hejhal's method, which Berghaus–Monien–Radchenko (2022, §3.1) call non-rigorous in its truncation; §4.7 makes the Rademacher-type coefficient formula of Manschot–Moore (2007, (A.3)) and Whalen (2014, Appendix A) effective. Rests on the README's sources and on those texts.

## Not verifiable

- The files of the external repository `jcguu95/Lean_VOA` named under "Sources and provenance", and the six `VOA.*` names quoted from it: not read; no remark depends on them.
- Whether the published versions of the four papers keep the arXiv numbering: only the arXiv texts were read, in the previous review.
- The description's statement that the hosted build passed for this head: not checked; the local elaboration was.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Ownership.** `README.md` §1.1 and PrincipalPartsOfVectorValuedModularForms §2.1d (#5004, same author) each prove the centred-period coefficient extraction, and both texts now say so. Whether one roadmap should own the step is yours to decide.
- **Scope.** The bounds of Layers 1–3 and the effective cutoffs of §4.7 are derived in the roadmap and stated in no refereed source it cites; all four papers cited are arXiv preprints (`README.md`, "Sources and provenance", §4.7).
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, cutoff certificates; `README.md` §§3.4–3.5, 4.7). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Licence.** "Sources and provenance" names `jcguu95/Lean_VOA`, a fork of Fedor K. Popov's Lean_VOA under Apache 2.0, as proof material to adapt.
- **Merge order.** The description's dependency list names #5004 (a supplier of §§1.1 and 4.4, still open) and #5395, a revision of VertexOperatorAlgebrasAndTensorCategories; every section of that roadmap consumed here is on main. FiniteLinearConstraintCertificates and VectorValuedModularFunctions on main already cite this roadmap.
- **Attribution.** The README ends with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
