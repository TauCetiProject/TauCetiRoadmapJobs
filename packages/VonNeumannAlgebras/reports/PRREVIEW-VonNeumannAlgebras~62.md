# Review of VonNeumannAlgebras (pull request #4396 at e24b4c3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 256 changed lines since `2c00ae5`. The division of Layer 1 into §§1.1–1.3 and of Layer 11 into §§11.1–11.17 was read in full, with every rewritten *Needs:* paragraph, the moved Checks, the two new References locators and the description; no layer, statement, Check or Lean declaration is lost, and the finding of the previous review (four *Needs:* paragraphs of Layer 11 that omitted a section they use) is repaired in all four places. Accepted, with no finding; there are three small corrections (two of them on untouched text) and no format note, none blocking, and nothing is left for the human reviewers to decide.

## C01 — Untouched text: README, §§11.2 and 11.12 name no source

§11.12 states Fourier inversion, Plancherel and Pontryagin duality (lines 3846–3866), and neither its text nor its *Needs:* gives a locator. The References cite Rudin, *Fourier Analysis on Groups*, §§1.5–1.7, for exactly these theorems, so that locator could be cited in the section. §11.2, on tensor products of weights (lines 3396–3407), names no source either. Both sections read this way on `main` before this pull request, so this is for a separate pull request.

## C02 — Untouched text: README, V8 (line 2347) and Exact supplier contracts, "From Tau Ceti" (line 5316), name a lemma the pinned Tau Ceti does not have

Both places name `ContinuousOn.aestronglyMeasurable_of_measure_ne_top` in `TauCeti/MeasureTheory/Function/StronglyMeasurable/InnerRegular.lean`. At the pin that file declares `ContinuousOn.aestronglyMeasurable_of_sigmaFinite` (a.e. strong measurability on a measurable set whose restricted measure is σ-finite, which covers sets of finite measure) and no declaration of the cited name; a reader who searches for it finds nothing. Replace the name in both places. For a separate pull request.

## C03 — Two other open pull requests carry the same new sections of this folder

#4628 and #4629 also add §§11.2–11.17 to this README. Their copies are this pull request's division as it stood before its last repairs (each differs from that earlier text in one line), with the same subject under every id, and a trial merge of each with this head is clean in this folder. So no id here needs renumbering: whichever merges second is rebased onto the first and keeps the ids. The rule that the second to merge renumbers its addition and its citations would apply only if one of them gave a different subject to one of these ids. The description's list of pull requests that also change this folder names #3027, #4186 and #5417 and not these two; adding them would tell a reader of the list.

## Verified sound

Earlier remarks, against this head:

- R01 (four *Needs:* paragraphs of Layer 11): repaired.
  - §11.4 no longer develops the dual operator-valued weight; §11.14 now has "Construct the canonical dual operator-valued weight from a crossed product of §11.13 onto its copy of M" (line 3905) and needs §§11.4 and 11.13 (lines 3929–3930).
  - §11.9 needs "§11.7 (Kadison–Sakai and the semifiniteness criterion, for `0∉S(M)` implying semifinite)" (line 3700). §11.7 needs §§11.6, 11.4, 11.1 only, so no cycle.
  - §11.16 asks for "a faithful n.s.f. periodic weight whose centralizer is a properly infinite factor" (lines 4003–4004); by the definition in §11.17 (lines 4025–4026) this is the old "infinite multiplicity with factorial centralizer", and it agrees with the route's "Its infinite total trace makes it infinite".
  - §11.17 needs "§11.2 (tensor-product weights, for `ψ⊗Tr` and tensor-weight absorption)" (line 4044). §11.2 needs §11.1 and Layers 2 and 6 only, so no cycle.
- C01 (sources of §§11.14–11.16): repaired. §11.14 cites Haagerup 1979, Theorems 1.2–1.3 (line 3932); §11.15 cites Connes–Feldman–Weiss, Definition 1 and the facts recalled after it (lines 3972–3974); §11.16 keeps Connes–Takesaki 1977.
- C02 ("from this GNS representation"): repaired; §11.3 reads "from the weight GNS representation of §11.1" (lines 3411–3412), and §11.2 "the canonical weight of §11.1 on its left von Neumann algebra".
- C03 (description, "sources move verbatim"): repaired; the description now excepts "what a folder's entry below names" and its VonNeumannAlgebras entry states the division of the source sentence.
- C04, C05 (untouched text): not repaired, and not asked of this pull request; C01 and C02 above.
- N01 (third Check of §11.15): repaired; "a later layer that builds on this section, used here by this Check alone" (line 3990).

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §11.14 dual operator-valued weight (new sentence; Hiai Thm 10.13) | G=ℤ/2 trivial on M=ℂ, counting measure on G | dual Haar mass ½ per point; T(a+bλ)=½[(a+bλ)+(a−bλ)]=a∈M, T(1)=1. Hiai line 4817: f.s.n., abelian G, integral over dual group | holds; locator matches | none |
| §11.14 normalization `T(x)=∫θ_s(x)ds`, moved Check | M=ℂ, θ_s translation | ∫f(σ+s)e^{−σ}dσ=e^{s}∫f(τ)e^{−τ}dτ; with exp(−ist): e^{−s}. ds·dt/(2π) product 1/(2π), as inversion needs | holds | none |
| §11.9 "0∈S(M) iff type III" with the new need | B(H); R_λ; closure of §11.7's needs | S(B(H))={1}, 0∉S, semifinite; S(R_λ)∋0, type III. §11.7 needs {11.6, 11.4, 11.1}: no 11.9 | holds; no cycle | none |
| §11.16 periodic weight, new wording | λ=½; Powers state on R_λ as wrong model | T₀=−2π/log½=2π/log2≈9.06>0. Powers state: σ_{T₀}=id but centralizer II₁, finite: excluded by "properly infinite" | holds; wording determines the object | none |
| §11.17 ψ⊗Tr with the new need | ψ⊗Tr on P⊗̄B(ℓ²); closure of §11.2's needs | σ^{ψ⊗Tr}=σ^ψ⊗id, centralizer ⊇1⊗B(ℓ²), properly infinite. §11.2 needs {11.1, Layer 2, Layer 6} | holds; no cycle | none |
| §11.15 hyperfinite relations (new source) and moved Checks | CFW Def 1; odometer; rotation | Def 1(2): increasing union of type I relations; recalled fact: single transformation (line 164). μ{x₁=…=x_n=1}=2^{−n}; d(R_{nα},id)=1 | matches; holds | none |
| §11.1 Checks | M₂, h=diag(2/3,1/3), p=e₁₁; ℓ∞ weight | θ_p(e₁₁)=2/3; Σ_{n≤N}(n+1)=(N+1)(N+2)/2; RvD Lemma 5.6 has Re λ=1 (line 934) | holds | none |
| §11.2 tensor weights (now cites §11.1) | Tr⊗Tr on M₂⊗M₂; Tr on M₂ with Tr on B(ℓ²) | e₁₁⊗e₁₁↦1·1=1; 0⊗1=0 and 0·∞=0 agree | holds; no source in section | C01 |
| §11.3 estimate (Hiai Thm 3.12) | M=H=ℂ, ξ=2, η=1 | 1 ≤ |4−1|=3 ≤ 1·3 | holds; Thms 3.12–3.13 at pp. 26–27 | none |
| §11.4 spatial derivative | M=M′=ℂ on ℂ, φ=c, Ψ=d | D=c/d; dΨ/dφ=d/c=D⁻¹; support 1=s(φ) for c>0. Hiai Props 13.14, 13.16, Thm 13.17 at pp. 139–141 | holds | none |
| §11.7 Checks (Hiai Prop 9.3, Thms 9.4, 9.7) | k=diag(2/3,1/3), h=diag(3/2,0); v=(1,1)/√2 | (2/3)(3/2)x₁₁=x₁₁. σ_t(e₁₂)=2^{it}e₁₂; ψ_v gives 2^{it}/2=−½ at t=π/log2 against ½. Pages 83, 84, 87 | holds | none |
| §11.8 (Hiai Thm 6.6) | M₂, ω=Tr(h·), N diagonal; N generated by the projection on ℂv | diagonal: σ-invariant, diagonal expectation preserves ω. ℂv: moved to ℂk^{it}v, not invariant | holds; Thm 6.6 is the state case, as cited | none |
| §11.10 L_μ | λ=½ | μ=λ/(1+λ)=1/3; μ/(1−μ)=½=λ; 0≤μ≤½ ⇔ 0≤λ≤1 | holds | none |
| §11.11 ℤ Check | n≠0, z with zⁿ=−1 | |zⁿ−1|=2, not <ε for ε<2; so n=0 | holds | none |
| §11.12 moved Checks | ℝ, f=1_[0,1] | |f̂|²=(sin(y/2)/(y/2))², ∫dy=2π, so dy/(2π) gives 1=‖f‖₂² | holds; no locator in section | C01 |
| §11.13 Takesaki duality (Hiai Thm 10.7) | G=ℤ/2, M=ℂ | ℂ²⋊ℤ/2≅M₂=ℂ⊗B(ℓ²(ℤ/2)), dimension 4=4 | holds | none |
| §1.2 moved Check | H=ℂ | projections {0,1}; ½ a positive contraction outside | holds | none |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | BanachSpaceTheory B1 | yes, on `main`: "B1. Duality and weak topologies" | yes: the generic SOT/WOT facts and evaluation criteria | supplier untouched |
| §1.3 | RepresentationTheory/SemisimpleAlgebras (finite double centralizer) | yes, on `main`: Layer 3, §3.1 "Density" | yes | cited by name without a section |
| §11.11 (V11.UnitizationCharacters) | BanachAlgebras §3.1 | yes, on `main`: "3.1 Characters and function algebras" | yes | |
| §§11.11, 11.12 | BanachAlgebras A7.CharactersAndUniqueness (§7.5) | yes, on `main`: bold label in §7.5 | yes: character correspondence with no conjugation, semisimplicity of L¹(G), L¹ and measure uniqueness | |
| §11.12 | AmenableGroups Layer 7 | yes, on `main`: §§7.2, 7.3 | yes: measure-theoretic inputs and L¹ approximate identities | |
| §11.8 | NoncommutativeIntegration I4 (as consumer) | yes, on `main`: Layer 4 (I4) | yes: owns the Lp inclusions | consumer, not a need |
| §11.12 | OperatorAlgebraDynamics D4 (as consumer) | yes, on `main`: "D4. Dual actions and Takai duality" | yes | consumer, not a need |
| §11.15 | FactorRigidity Layer 6 (§6.2), Layer 7 (§7.1) (as consumer) | yes, on `main`: "6.2 Measured relations and their algebras", "7.1 Cost" | yes | consumer, not a need |

- Source locators checked against the text (19): Hiai Prop 3.8, Thms 3.12, 3.13, 6.6, 7.6, Prop 9.3 (p. 83), Thm 9.4 (p. 84), Thm 9.7 (p. 87), Thms 10.7, 10.12, 10.13, Props 13.6, 13.14, 13.16, Thm 13.17, Rem 13.18; Rieffel–van Daele Lemma 5.6; Connes–Feldman–Weiss Definition 1 and the facts after it.
- Library declarations opened at the pin (5): Tau Ceti `ContRepresentation.exists_pontryaginMeasureTransform_eq_inner` (`TauCeti/Analysis/Fourier/Pontryagin/StronglyContinuous.lean`), `MeasureTheory.FiniteMeasure.ext_of_forall_pontryaginMeasureTransform_eq_of_innerRegular` (`…/Pontryagin/Uniqueness.lean`), `PontryaginDual.continuous_coe_eval_const` (`…/Pontryagin/DualEval.lean`), `ContinuousOn.aestronglyMeasurable_of_sigmaFinite` (`TauCeti/MeasureTheory/Function/StronglyMeasurable/InnerRegular.lean`); Mathlib `IsCoercive.continuousLinearEquivOfBilin` (`Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean`).
- Cross-roadmap citations resolved: 8 (the table above), all on `main`. Roadmaps on `main` that cite "VonNeumannAlgebras Layer 11" or "V11" (NoncommutativeIntegration, GlobalFields, FactorRigidity, AnalyticNumberTheoryPartII) still resolve to the whole layer.
- Record: 14 layers at the merge base and at this head; 20 headings added, none removed; a word-level comparison with the merge base shows no statement, Check or labelled item removed. The one clause that changes place is the dual operator-valued weight (§11.4 to §11.14), and the one clause reworded is the periodic weight of §11.16; both are named in the description.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. The file is unchanged by this pull request, so the one-tactic probe and the `#check` comparison were not repeated; its Layer 11 docstring cites the layer, not a section.
- The pull request's text: every sentence of the VonNeumannAlgebras entry of the description was read against the head and holds.
- Ownership against open pull requests: #3027, #4186, #5417, #4628 and #4629 change this folder; trial merges with this head are clean in `TauCetiRoadmap/VonNeumannAlgebras/README.md` for #3027, #4186 and #4628; no id this README cites is dropped by an open pull request.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras and OperatorAlgebraDynamics (on `main`; the open list names AmenableTracesOnCStarAlgebras as carried by other pull requests, and the results list is empty); nothing shared with the change. OperatorAlgebraDynamics D4 consumes the harmonic analysis of §§11.11–11.12, which is owned here.

Source independence: changed passages only. 28 changed passages (the 20 headings, the rewritten *Needs:* paragraphs, the new sentences of §§11.14–11.16, the two References entries) compared with 3 sources (hiai-lectures, rieffel-van-daele-1977, connes-feldman-weiss), none shared beyond standard names and forced formulas; largest share of the README's locators anantharaman-popa (about 48 mentions, by a pattern count), while Layer 11 cites Takesaki II and Hiai most. No layer was added, removed or reordered, so the arrangement was not compared again; the 17 sections of Layer 11 do not follow the order of Hiai's §§3, 6–10, 12–13.

Research link: Layer 11 states the weight theory, Connes's invariants S and T (Connes 1973) and the flow of weights (Connes–Takesaki 1977), on which Layer 13's classification of injective factors (Connes; Haagerup 1987, 2016) rests. This rests on the README's Summary and References and on Hiai's lectures, §§9–10.

## Not verifiable

- Takesaki, *Theory of Operator Algebras II* (VI.1, VII.1–VII.2, VIII.2.6, VIII §3, IX.1.2, IX.1.13–IX.1.18, IX.4.2, X.2.3, XII §1, XII.4.4, 4.18–4.21): a book with no legal copy; cited by locator.
- Haagerup 1979, Theorems 1.2–1.3, now cited in §11.14: no legal copy. That the paper concerns the core's normalization rests on the README's own References entry.
- Connes–Takesaki 1977, Connes 1973 and Araki–Woods 1968 were not read in this round; the route of "0∉S(M) implies semifinite" through Kadison–Sakai and Pedersen–Takesaki was taken from the previous review's reading of Connes 1973, Lemma 3.1.2.
- Sakai, Theorem 4.1.6: a book, not read.
- The dual operator-valued weight for a non-abelian group: Hiai's Theorem 10.13 covers abelian groups only, as the README's parenthesis says; no source for the general case was read.
- The seeded targets 1.1, 1.3 and 13.2 lie outside the changed statements (1.1 and 1.3 gain a heading and a reworded *Needs:* only) and their source locators were not re-read.

## Source issues

- none

## For the human reviewers

- none
