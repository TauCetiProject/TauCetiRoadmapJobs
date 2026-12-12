# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 636f6b7)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four points of the previous review are repaired: the j-derivative route of §3.1 now works on the two complete elliptic orbits and transports local orders by weight-two covariance, its Needs line names its library inputs, the description says the weak-frame supplier is on main, and the missing spaces are in. One small correction remains (the Needs line gives a Mathlib path that does not exist for the Ramanujan identity); no format note. The points for the human reviewers are those of the previous review.

## C01 — The Mathlib file named for `Derivative.normalizedDerivOfComplex_E₄` does not exist

The Needs line of the j-derivative route in §3.1 (line 1010) places the declaration in `Mathlib/NumberTheory/ModularForms/LevelOne/RamanujanFormula.lean`. At the pinned Mathlib there is no such file: the declaration is in `Mathlib/NumberTheory/ModularForms/RamanujanFormula.lean` (namespace `Derivative`, stated as `D E₄ = 3⁻¹ • (E2 * E₄ − E₆)`). An implementer who opens the path as written finds nothing. Drop `LevelOne/` from the path. The other five names and files on that line are right at the pins.

## Previous findings

- C01 — repaired: the description now reads "Section 1.2e uses the compatible-weight weak frame of ModularCovariantDifferentialEquations §3.6, on main, for initial principal-part surjectivity"; §3.6 is on main.
- C02 — repaired: "a zero of order at least one at every point of the SL₂(ℤ)-orbit of i and at least two at every point of the SL₂(ℤ)-orbit of ρ … no zeros outside these two orbits".
- N01 — repaired, with one wrong path (C01 above): the Needs line names the two zero-order theorems, `TauCeti.ModularForm.valence_formula`, `exists_aeval_j_eq` and the two Mathlib derivative identities, and isolates the two local consumers.
- N02 — repaired: "Definition 3 and Theorem 1" in §4.6a and the References, "Section 4.6a" in Scope.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.1 route: weight-two f has order ≥1 on the orbit of i, ≥2 on the orbit of ρ | S at i: factor `i²=−1`; ST at ρ: `(ρ+1)²=e^(2πi/3)`; point `i+1=T·i` | `f(i)=−f(i)`; order at ρ ≡ 2 mod 3; `f(γτ)=(cτ+d)²f(τ)`, `cτ+d≠0`, so orders equal along an orbit | true |
| §3.1 route: ω has order 1 on the orbit of i, 2 on the orbit of ρ, no other zeros | `ω=E₄²E₆/Δ`, weight `8+6−12=2`; valence for E₄: `1/3`, for E₆: `1/2`; `Δ≠0` | E₄: only the orbit of ρ, simple; E₆: only the orbit of i, simple; so ω: (1,2) and nothing else | true |
| §3.1 route: transport of orders for ω | weight-two covariance of ω at `i+1`, `−1/ρ` | `ω(γτ)=(cτ+d)²ω(τ)`; composition with the biholomorphism `τ↦γτ` keeps the order | true |
| §3.1 route: `Dj=−ω` from the named identities | `DE₄=(E₂E₄−E₆)/3` (`normalizedDerivOfComplex_E₄`), `DΔ=E₂Δ` (`normalizedDerivOfComplex_discriminant`) | `D(E₄³/Δ)=(E₂E₄³−E₄²E₆−E₂E₄³)/Δ=−E₄²E₆/Δ` | true; both declarations say what is used |
| §3.1 Needs: the valence formula as named | `TauCeti.ModularForm.valence_formula`: `ModularFormClass F 𝒮ℒ k`, `f≠0` | applies to E₄ (k=4) and E₆ (k=6), which is the only use; not applied to weak f | hypotheses cover the use |

The rows for the untouched statements stand as in the previous review, of `56e177c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope (line on §4.6a) | VectorValuedModularFunctions §1.3 | on main | yes: invariant Hermitian forms | only a space was added |
| Scope (line on §4.6a) | VectorValuedModularFunctions §3.1 | on main | yes: holomorphic unitary weight-zero forms are constant | |
| Scope (line on §4.6a) | VectorValuedModularFunctions §3.2 | on main | yes: augmented principal part, exponent zero included | |
| 4.6a | FuchsianOrbifolds §1.5 | on main | yes: descent of invariant holomorphic functions, no freeness assumed | alternative route; untouched text |
| 4.6a | FuchsianOrbifolds §3.5 | on main | yes: a bounded invariant function extends holomorphically across the cusp | |
| 4.6a | FuchsianOrbifolds §§4.1–4.3 | on main | yes: carrier, connected and (cofinite) compact, analytic atlas | compactness needs cofiniteness, which 4.6a supplies via `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex` (Tau Ceti, Analysis/Complex/Fuchsian/Covolume.lean) |
| 4.6a | FuchsianOrbifolds §5.4 | on main | yes: descent and extension to the compactification | |
| 4.6a | FuchsianOrbifolds §6.1 | on main | yes: the effective level-one group is cofinite | |

- Library declarations opened at the pins: `TauCeti.ModularForm.analyticOrderAt_E₄_comp_ofComplex_ρ`, `analyticOrderAt_E₆_comp_ofComplex_I`, `TauCeti.ModularForm.j` (Analysis/Complex/ModularForms/LevelOne/JInputs.lean); `TauCeti.ModularForm.valence_formula` (NumberTheory/ModularForms/LevelOne/ValenceFormula.lean); `TauCeti.ModularForm.exists_aeval_j_eq` (NumberTheory/ModularForms/LevelOne/WeaklyHolomorphic.lean); Mathlib `Derivative.normalizedDerivOfComplex_E₄` (NumberTheory/ModularForms/RamanujanFormula.lean), `ModularForm.normalizedDerivOfComplex_discriminant` (NumberTheory/ModularForms/Discriminant.lean).
- Cross-roadmap citations resolved on main: VectorValuedModularFunctions §§1.3, 3.1, 3.2; ModularCovariantDifferentialEquations §3.6; FuchsianOrbifolds §§1.5, 3.5, 4.1–4.3, 5.4, 6.1.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; the file is unchanged since `56e177c`.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised. No file outside the folder changed.
- Seeded sample: of its targets the change touches only §3.1, and there only the j-derivative route, which cites library declarations and no source text; the other targets stand as previously read.
- The pull request's text against this head: the follow-up paragraph and the §1.2e bullet describe the head; nothing contradicted.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations and ModularRepresentationCertificates on main as far as the change bears on them; the weight-zero invariant-constant theorem is owned by VectorValuedModularFunctions §§3.1–3.2 and cited; the polynomial-in-j theorem and the valence formula are Tau Ceti's and cited by name; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (Whalen, as read in an earlier review; only spacing changed), none shared; the j-derivative passage cites no source text, only library declarations; largest share Gannon2013, 27 of 37 locators; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §2.2a uses the free-module theorem of Candelori–Franc (2015), §1.2e the existence theorem of Knopp–Mason (2009). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Whalen, Definition 3 and Theorem 1: the locators were read in an earlier review; this change only adds spaces, and the text was not reopened.
- Candelori–Franc proofs, Röhrl, Bolibruch, Kimura, Levelt and Bantay–Gannon "in preparation": as in the previous review; the change does not touch what rests on them.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- none

## For the human reviewers

- Scope: the open CertifiedModularFunctionComputation §§1.1–1.3 states the horocycle estimate that §2.1d here states in its no-retained-coefficient case; that roadmap consumes this one, so the citation would be added there.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§2.1d, 4.2a, 4.6a state no source theorem; they are derived in the README from the S-law, the native Sturm bound, quotient descent and linear algebra. The j-derivative route of §3.1 likewise cites library declarations only.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none read by this review; the README lists them as external proof obligations.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
