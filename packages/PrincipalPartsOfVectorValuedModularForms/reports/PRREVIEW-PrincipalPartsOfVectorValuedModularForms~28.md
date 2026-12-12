# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at abdd988)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one point of the previous review is repaired: the Needs line of the j-derivative route in §3.1 now gives the Mathlib file that holds the Ramanujan identity for E₄. The change is that one line; it introduces no new problem, and there is no small correction and no format note. The points for the human reviewers are those of the previous review.

## Previous findings

- C01 — repaired: "`Derivative.normalizedDerivOfComplex_E₄` in `Mathlib/NumberTheory/ModularForms/RamanujanFormula.lean`"; the file exists at the pinned Mathlib and declares the theorem in namespace `Derivative`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.1 j-derivative route: `Dj = −E₄²E₆/Δ` from the two identities the changed line names | `D E₄ = 3⁻¹ • (E2 * E₄ − E₆)` (`Derivative.normalizedDerivOfComplex_E₄`); `D Δ = E2 * Δ` (`normalizedDerivOfComplex_discriminant`) | `D(E₄³/Δ) = (E₂E₄³ − E₄²E₆ − E₂E₄³)/Δ = −E₄²E₆/Δ`; weight `8+6−12 = 2` | true; both declarations are at the paths the line gives and say what is used |

The rows for the untouched statements stand as in the previous review, of `636f6b7`.

The changed passage cites no other roadmap, so there is no row of supplier citations to add; those of the previous review stand.

- Library declarations opened at the pins: `Derivative.normalizedDerivOfComplex_E₄` (Mathlib/NumberTheory/ModularForms/RamanujanFormula.lean, namespace `Derivative`); `normalizedDerivOfComplex_discriminant` (Mathlib/NumberTheory/ModularForms/Discriminant.lean). The three Tau Ceti files named on the same line exist at the pin (LevelOne/JInputs.lean, LevelOne/ValenceFormula.lean, LevelOne/WeaklyHolomorphic.lean).
- The path `RamanujanFormula` occurs once in the folder, on the corrected line.
- Cross-roadmap citations: none in the changed passage; the overlap report lists no dropped or revision-only id and no other open pull request changing this folder.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; the file is unchanged since the previous review.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised. No file outside the folder changed.
- Seeded sample: the change touches only the Needs line of the j-derivative route in §3.1, which is in none of the sampled targets and cites no source text; the sampled targets stand as previously read.
- The pull request's text against this head: it names this head for the hosted build and describes the j-derivative route and its declarations as the head has them; nothing contradicted, and a one-line path correction needs no sentence of its own.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations and ModularRepresentationCertificates on main as far as the change bears on them (it does not: a library path only); the weight-zero invariant-constant theorem is owned by VectorValuedModularFunctions §§3.1–3.2 and cited; the polynomial-in-j theorem and the valence formula are Tau Ceti's and cited by name; nothing else shared.

Source independence: changed passages only; 1 passage compared with 0 sources (the changed line is a library file path and cites no source text), none shared; largest share Gannon2013, 27 of 37 locators; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §2.2a uses the free-module theorem of Candelori–Franc (2015), §1.2e the existence theorem of Knopp–Mason (2009). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Candelori–Franc proofs, Röhrl, Bolibruch, Kimura, Levelt and Bantay–Gannon "in preparation": as in the previous reviews; the change does not touch what rests on them.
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
