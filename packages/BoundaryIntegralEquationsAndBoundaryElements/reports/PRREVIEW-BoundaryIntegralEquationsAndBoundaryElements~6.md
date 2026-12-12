# Review of BoundaryIntegralEquationsAndBoundaryElements (pull request #5482 at 796691b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 93 lines changed since `5ebda6b`. The one finding of the previous review is repaired: 2.6 now carries complete routes for the α-Hölder bound on T φ and for the Hölder continuity of the gradient of S 1 along the boundary, valid in the plane and in space, and each step was recomputed (kernel differences, dyadic sums, the odd-part cancellation, the identity `∂_k S 1 = S ψ_k − D ν_k` with its new Check on the sphere). No finding remains; there is one small correction carried over (three chapter citations still without a theorem number), no format note, and one point for the human reviewers (no cited book could be read).

## C01 — Three citations of 2.5 and 2.6 are still chapters

The uniform jump relations now cite Kress, Theorems 6.18–6.20, pp. 89–91. Green's representation still reads "Kress, Chapter 6, states it for functions continuously differentiable up to the boundary" (`README.md` line 348), and the single layer "Colton–Kress, Chapter 2, and Kress, Chapter 7" (lines 394–395); the docstrings of `eq_singleLayerPotential_sub_doubleLayerPotential`, `exists_holderWith_singleLayerPotential` and `isC1Holder_singleLayerPotential` say the same. Each item has a full proof route, so nothing is unsupported, and the Summary's rule (a source result has a number and page, an adaptation a route) is now consistent with them. A reader who wants the source statement would still be helped by the theorem number and printed page in each book, read from the book.

## Previous findings

- R01 — repaired: "The Hölder bound. By the three parts, at each boundary point z, T φ(z) = Σ_i ∂_iΦ̃(z)(K′ν_i(z) − ν_i(z)/2) + R(z)", with the route for R; and "`∂_k S 1 = S ψ_k − D ν_k`" for the gradient of S 1.
- C01 — partly repaired: "Kress's proofs of the three relations (Theorems 6.18–6.20, pp. 89–91)"; Green's representation and the single layer still cite chapters (C01 above).
- C02 — repaired: "This T is minus the hypersingular operator of 4.2 and 5.1", in the README and in the docstring.
- N01 — repaired: `C^{1,α}` is in a code span at all five places.
- N02 — repaired: "*Needs:* 2.1, 2.2, 2.3, 2.4 (the surface estimate needs 2.1 alone); GeometricMeasureTheory §6.2."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.6 K, K′ Hölder (far part) | \|x − y\| ≥ 2r, r = \|x − x′\| | numerator changes: ⟨ν(y), x − x′⟩ = O(r²) + O(r\|x − y\|); ⟨ν(x) − ν(x′), x − y⟩ + ⟨ν(x′), x − x′⟩ likewise; kernel change ≤ C r\|x − y\|^(−d) | far part ≤ C r(1 + \|log r\|) ≤ C r^α on a bounded boundary | none |
| 2.6 tangential derivatives have integral 0 | field `∂_k f e_j − ∂_j f e_k` | divergence ∂_j∂_k f − ∂_k∂_j f = 0; flux ν_j∂_k f − ν_k∂_j f = M_jk f | holds for C², then C¹ by approximation | none |
| 2.6 `∂_k S 1 = S ψ_k − D ν_k` | general | Σ_j ν_j M_jk = ∂_k − ν_k∂_ν; ∫ ν_j M_jk Φ = −∫ Φ M_jk ν_j; signs with D's kernel ∂_ν(y)Φ | identity as printed | none |
| the same, unit sphere (new Check) | ν = x/r | ∂_kν_j = (δ_jk − ν_jν_k)/r, so ψ_k = ν_k − ν_k − 2ν_k = −2ν_k; inside −2x_k/3 − (−2x_k/3) = 0; outside −2x_k/(3r³) − x_k/(3r³) = −x_k/r³ | equals ∇S 1 (S 1 = 1, 1/r) | none |
| 2.6 jump of ∇S 1 | both sides | D ν_k limits K ν_k ∓ ν_k/2; vector jump −ν(x), normal; agrees with jump −1 of ∂_ν S 1 | tangential part S ψ − K ν from both sides | none |
| 2.6 single layer `C^{1,α}`, far part | \|x − y\| ≥ 2r | (∇Φ(x,y) − ∇Φ(x′,y))(φ(y) − φ(x)): r·Σ shells \|x − y\|^(α−d−1) ≤ C r^α; rest (φ(x′) − φ(x))∫∇Φ(x′,y) | needs the integral bounded: next row | none |
| 2.6 truncated ∫∇_xΦ(x′, y) bounded | chart y = x′ + (t, γ(t)), γ = O(\|t\|²) | tangential part c t\|t\|^(−d−1)(1 + O(\|t\|²)), odd part cancels; normal part O(\|t\|^(1−d)); region change: r^(−d)·r^d | bounded uniformly, plane and space | none |
| 2.6 formula for T φ(z) | three parts | ∇D 1 = 0; ∂_νℓ = Σ_i ∂_iΦ̃(z)ν_i, limit K′(∂_νℓ) − ∂_νℓ/2 | formula as printed; sum α-Hölder | none |
| 2.6 Hölder bound for R, first term | mean value, \|ξ − y\| ≥ \|x − y\|/2 | \|ΔH\| ≤ C r\|x − y\|^(−d−2), ρ_x = O(\|x − y\|^(1+α)); r·r^(α−1) | C r^α (uses α < 1) | none |
| 2.6 Hölder bound for R, second term | ρ_x − ρ_x′ | c = ρ_x(x′), \|c\| ≤ C r^(1+α), gives r^(1+α)·r^(−1); w = ∇Φ̃(x′) − ∇Φ̃(x), \|w\| ≤ C r^α | constant part C r^α | none |
| 2.6 H(x′, y) in a chart | space and plane | ⟨ν(z), ν(y)⟩ = 1 + O(\|t\|²); second term O(\|t\|⁴/\|t\|^(d+3)); H = c\|t\|^(−d−1) + O(\|t\|^(1−d)) | against ⟨w_T, t⟩ + w_n γ(t): odd part cancels, rest ≤ C\|w\| | none |
| T against 4.2 and 5.1 | unit sphere | T Y_n = −n(n + 1)Y_n/(2n + 1) ≤ 0; 4.2 takes minus the conormal derivative of D | the added sentence is right | none |
| 2.5 uniform jumps, citation | — | theorem numbers and pages equal those of 2.4 for the same three relations | consistent within the README | none |

The rows for the untouched statements stand as in the previous review, of `5ebda6b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | GeometricMeasureTheory §6.2 | yes, on `main` | yes | unchanged use |
| 2.6 | GeometricMeasureTheory §6.2 | yes, on `main` | yes: divergence theorem for compactly supported C¹ fields on bounded Lipschitz domains | applied to `∂_k f e_j − ∂_j f e_k` with f cut off near the boundary; the contract line now lists 2.6 |

- Source locators checked against the text: 0 (see Not verifiable); sampled targets in the change: 2.5 and 2.6.
- Library declarations opened: none new; the diff changes docstrings only in `Suggested.lean`, no statement.
- Cross-roadmap citations resolved: 2 (table above); the tool reports no citation found nowhere; the three Lean names it lists are declared in `Suggested.lean`.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: 36 `sorry` warnings, no error, no other warning; no `set_option`.
- Record: no heading or declaration removed or renamed since `5ebda6b`; the 5 layers of the merge base stand.
- Pull request text: its account of this folder (two sections, `IsC1HolderOn`, nine theorems, every item of §§2.5–2.6 with a proof route and the locator rule saying so) agrees with the head; nothing changed outside the pull request's two folders.
- Overlap check: read SecondKindIntegralEquations, FunctionSpacesOnDomainsAndBoundaries, GalerkinMethodsAndLagrangeFiniteElements, PDE; nothing shared in the changed passages.

Source independence: changed passages only; 0 passages compared with 0 sources, since Kress and Colton–Kress, the only sources the changed passages cite, could not be read; largest share Kress, about half of some 65 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 2.5–2.6 are the classical Hölder-space theory of layer potentials (Colton–Kress 1983, Chapter 2; Kress 2014, Chapters 6–7) that combined-field integral equations for exterior scattering are built on, used here by TimeHarmonicScattering for Brakhage–Werner and Burton–Miller. Rests on the README's citations, not on a text read.

## Not verifiable

- Kress, *Linear Integral Equations*, Theorems 6.18–6.20, pp. 89–91, and Chapters 6 and 7 (2.5, 2.6): the publisher's page is paywalled; no legal copy found.
- Colton–Kress, *Integral Equation Methods in Scattering Theory*, Chapter 2 (2.6): no legal copy found.
- The other sampled targets (1.1–1.4, 2.1–2.4, 3.1–3.3, 4.1, 5.1–5.3) lie in untouched text; their locators stay unverifiable as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress and Colton–Kress, the only sources of 2.5 and 2.6, could not be read; wording and locators were not compared with them. The description says the cited numbers were not checked against the sources.
