# Review of TimeHarmonicScattering (pull request #5482 at 796691b)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. Both findings of the previous review are repaired: 9.1 now takes the weak divergence and `H(div)` from their owners on main and names the pinned predicate, and the exterior Dirichlet uniqueness of 3.3 now assumes an obstacle. The repairs introduce no new problem, and the Lean file elaborates. One small correction is carried over (book results cited by chapter only), with no format note; two facts remain for the human reviewers (the main source could not be read; a named prior formalization was not opened).

## C01 — Most results still carry a chapter, or no source at all, where a theorem number is expected

A reader holding the books cannot find the statements. This head changes no locator: Colton–Kress (2019) is cited by chapter at seven places ("Chapter 2" for Rellich's lemma in 3.1, line 557; "Chapter 3" in 5.2 and twice in 8.2, lines 899, 1245 and 1266; "Chapter 6" in 9.2 and 9.3; "Chapter 8" in 7.1), Colton–Kress (1983), Monk (2003) and Nédélec (2001) by chapter only, and Kirsch–Hettlich (2015) with no locator (line 1616). The description still says the numbers "have not been checked against the sources themselves", and I could not read the books either. Would the author give the theorem or equation number at each result that a book states, read from the book?

## Questions for the author

- The Conventions attribute the class of functions with a normal derivative "in the sense of uniform convergence" to Colton–Kress (2019), §3.1. I expected it where Green's theorem is stated, in Chapter 2. Which section defines it? I could not read the book: its publisher's pages are behind a paywall and no other legal copy was found.
- Are "Theorem 2.5" (the exterior Green formula, 1.3) and "Theorem 2.15" (the rearrangement behind the Atkinson–Wilcox expansion, 2.3) the numbers of the fourth edition? Same obstacle.
- Under "Prior formalization" (line 1883) the PaperLib theorem on exterior uniqueness is written `TauCeti.eq_zero_of_exteriorHelmholtz_sommerfeld`. Is the prefix `TauCeti.` part of its name in that repository? No such declaration is in the pinned Tau Ceti; the external repository was not opened.

## Previous findings

- R01 — repaired: "Its weak divergence is that of IncompressibleFluids §1.1 (Tau Ceti's `TauCeti.HasWeakDivergenceOn`) … `H(div, Ω)` is the space of MixedAndNonconformingFiniteElements §6.1, applied to real and imaginary parts"; both in *Needs:*, contracts and scope.
- R02 — repaired: "if `D` is moreover an obstacle, so that `(closure D)ᶜ` is connected, a radiating solution in `(closure D)ᶜ`, continuous on its closure and `0` on `∂D`, is `0`."

The small corrections and format notes of the previous report: C01 is not repaired and is written again above; C02 (the three pinned declarations are named in the Conventions, 1.2, 2.1 and "From Tau Ceti"), C03 (a scope paragraph on CriticalDispersiveScattering §8.7 and a sentence in the route of 7.1), C04 (the link through `helmholtzKernel_eq_of_finrank_two` is stated), N01 (the later revision is no longer named) and N02 (Lax–Milgram is named, with the real part of the form) are repaired.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2 spheres, new route | `d = 3`, `R = 2`, `f = 1`; pin at `R = 1` | left `μHE²(S_2) = 16π`; right `2²·4π = 16π`; pin: `toSphere volume = comap μHE[finrank − 1]`; Lean exponent `finrank ℝ E = d − 1` | agree | none |
| 2.1 Check, planar regular wave | `d = 2`, `l = 1` | `ν = 0`: `|x|⁻¹ J_1(k|x|)(x₁ + i x₂) = J_1(kr)e^(iθ)`; pin with `R = k`, `n = 1`: `Δu = −k²u` | agree | none |
| 3.3 exterior Dirichlet uniqueness (sampled) | shell `1 < |x| < 2`, `k = π` | exterior `B_1 ∪ {|x| > 2}` is not connected, so the shell is no obstacle; Lean has `IsConnected (closure D)ᶜ` | README and Lean agree | none |
| 6.2 route, Lax–Milgram on the real part (sampled) | `B(u,v) = Re a(u,v)`; test `v` and `iv` | `B(u,u) ≥ c‖u‖²`; `Re a(u,v) = Re ℓ(v)` for all `v`, and `v ↦ iv` gives `Im a(u,v) = Im ℓ(v)`; pin: `B : V →L[ℝ] V →L[ℝ] ℝ` | agree | none |
| 7.1 route and scope sentence | main's §8.7 | §8.7: real `z ∈ H²(Ω)`, `−Δz = g(z)`, `|g(s)| ≤ C|s|`, route "Le Rousseau and Lebeau's proof for `P = −Δ`" | agree | none |
| 9.1 weak divergence and `H(div)` | `F(x) = x`; `F = (1 + i)x`; test `φ` complex | `∫ x·∇φ = −3∫φ`; complex: `g = 3 + 3i`, real and imaginary parts each `3`; complex `φ = φ₁ + iφ₂` by linearity | agree | none |
| `HasWeakDiv` docstring against the pin | definition opened | pin: `LocallyIntegrableOn u`, `LocallyIntegrableOn g`, `∫ ⟪u, ∇φ⟫ = −∫ φ g` for `φ ∈ 𝓓(Ω, ℝ)`; Lean: `Σ F_i ∂_i φ` in the basis `b`, same sign | agree, given local integrability as the docstring says | none |
| Scope: kernel of 1.1 for `d = 3` against ScalarDiffractionAndFourierOptics | `x ≠ 0`; `x = 0` | here `e^(ik|x|)/(4π|x|)`; there `cexp(I k ‖x‖)·newtonianKernel 3 x`, with `(3·1·4π/3)⁻¹ ‖x‖⁻¹ = 1/(4π‖x‖)`; at `0` both `0` | agree | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `5ebda6b`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | BoundaryIntegralEquationsAndBoundaryElements §§1.4, 2.1 | on main | yes | unchanged; the citation of SpecialFunctionsHigherSpheres §1.2 is dropped with the old route |
| 1.2 | GeometricMeasureTheory §6.2 | on main | yes | Lipschitz and `C¹` domains |
| 1.2 | ScalarDiffractionAndFourierOptics §1.2 | open pull request only | yes | a comparison in prose, not a need |
| 2.1 | SpecialFunctionsBessel §§1.7, 6.1 | on main | yes | unchanged |
| 2.1 | SpecialFunctionsHigherSpheres §2.2 | on main | yes | unchanged |
| 3.3 | PDE §§1.4, 1.6, 3.1, 3.2, 5.7 | on main | yes | unchanged |
| 3.3 | BoundaryIntegralEquationsAndBoundaryElements §2.1 | on main | yes | unchanged |
| 6.2 | PDE §§1.6, 1.8, 4.1, 4.3, 5.1 | on main | yes | real forms; the complex case is the route's |
| 6.2 | BoundaryIntegralEquationsAndBoundaryElements §4.1 | on main | yes | unchanged |
| 7.1 | GeometricMeasureTheory §6.2 | on main | yes | unchanged |
| 7.1 | CriticalDispersiveScattering §8.7 | on main | yes | named to say the estimate is not taken from it |
| 9.1 | SobolevDifferentialForms §§3.1, 3.2, 3.4, 3.6, 5.1, 5.2, 5.3 | on main | yes | §3.6 is the divergence in degree `n − 1` |
| 9.1 | IncompressibleFluids §1.1 | on main | yes | weak divergence of a locally integrable field on an open set |
| 9.1 | MixedAndNonconformingFiniteElements §6.1 | on main | yes | `H(div)` and its identification with `HΛ^{d−1}` of SobolevDifferentialForms §3.6 |

- Source locators checked against the text: 0 new (the change adds none); the 17 book locators stay unreadable.
- Library declarations opened at the pin: 6 (`Complex.besselY`, `TauCeti.laplacian_cylindricalWave`, `TauCeti.toSphere_volume_eq_comap_euclideanHausdorffMeasure`, `TauCeti.HasWeakDivergenceOn`, `TauCeti.newtonianKernel`; Mathlib `IsCoercive.continuousLinearEquivOfBilin`); names, namespaces and files are as the README gives them.
- Cross-roadmap citations resolved: 14 rows above, all found; the three new ones (IncompressibleFluids §1.1, MixedAndNonconformingFiniteElements §6.1, CriticalDispersiveScattering §8.7) read in full on main.
- Automatic checks: all passed at this head, the targeted build included. Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 102 `sorry` warnings and no other; the new `#check @IsCoercive.continuousLinearEquivOfBilin` resolves. The diff changes docstrings and one `#check` only, so no elaborated type changed.
- The pull request's text against this head: the supplier list (without SpecialFunctionsHigherSpheres §1.2, with the two new suppliers), the pinned declarations, 67 definitions and 102 theorems, and the pin `f98bd9c3c20` all agree.
- No change outside the two folders the pull request owns.

Overlap check: read ScalarDiffractionAndFourierOptics, BoundaryIntegralEquationsAndBoundaryElements, SobolevDifferentialForms (and, by object, MixedAndNonconformingFiniteElements, IncompressibleFluids, CriticalDispersiveScattering); the outgoing kernel on `ℝ³` is shared with ScalarDiffractionAndFourierOptics at different generality, and the scope section now states the link; `H(div)` and the weak divergence are owned by MixedAndNonconformingFiniteElements §6.1 and IncompressibleFluids §1.1 and cited; the Laplace potentials are BoundaryIntegralEquationsAndBoundaryElements', cited; nothing else shared.

Source independence: changed passages only: 8 changed passages read, none adds a source locator and none could be put beside the books, which remain unreadable; largest share Colton–Kress (2019), 11 of 20 locators; contents not compared again (no layer added, removed or reordered), and not compared before: neither its text nor its contents page could be read.

Research link: Layers 3, 5, 8 and 11 are the uniqueness, existence and far-field-operator theorems on which inverse scattering (sampling and factorization methods) is built, as in Colton–Kress (2019); Layer 10 is the Weber (1980) and Picard (1984) compactness theory for Maxwell's equations. This rests on the README's Downstream consumers and References, not on a source read.

## Not verifiable

- Colton–Kress (2019), all eleven locators (§2.4, §3.1, Theorems 2.5 and 2.15, Chapters 2, 3, 6, 8): the publisher's pages are behind a paywall, and no other legal copy was found.
- Colton–Kress (1983), Chapters 2 and 3; Monk (2003), Chapters 3, 4 and 10; Nédélec (2001), Chapter 5; Kirsch–Hettlich (2015): publisher pages refused or behind a paywall.
- The statements about PaperLib, PDEAtlas and atlas-lean under "Prior formalization": external repositories, not opened.

## Source issues

- none

## For the human reviewers

- Not tested: Colton–Kress (2019) has the largest share of the locators (11 of 20), and neither its text nor its table of contents could be read, so the wording and the arrangement of the layers were not compared with it.
- Licence: the README says nothing is taken from PaperLib (google-deepmind/formal-papers, Apache-2.0), which proves Rellich's lemma and exterior uniqueness in `ℝ³`. That repository was not opened, so the Lean signatures were not compared with it.
