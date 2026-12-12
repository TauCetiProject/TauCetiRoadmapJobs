# Review of EllipticProblemsOnNonsmoothDomains (pull request #5483 at 1fa24b4)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The four statements asked for (Kadlec's bound in the Frobenius norm for the Dirichlet and Neumann problems, the Miranda–Talenti estimate on `H² ∩ H¹₀`, and Cordes' strong solutions) are now in `Suggested.lean`, elaborate, and agree with the README on every instance recomputed; the citations of Kadlec, Kondratiev and Lockhart–McOwen now say which part each source gives, and were read again at their pages. There are three small corrections, none blocking (one theorem number of Kondratiev's paper is off by one, the other sources are still cited by chapter or topic, and the variable-coefficient form of Kadlec's theorem is statable but absent), and no format note. The human reviewers have the same three facts to weigh as before.

## C01 — The asymptotics in Kondratiev's paper are its Theorem 3.3 on p. 237, not Theorem 3.2 on p. 234

In §6.2 (line 763) the README cites "Kondratiev 1967, Theorem 3.2, p. 234, for the asymptotics when `p = 2`". A reader who opens p. 234 finds a regularity statement: a solution in one weighted space, with data one order smoother and no pole on the line, lies in the space of one order more (Kondratiev1967 lines 1037–1041, proof to line 1096). The expansion of the solution in terms `r^{−iλ} ln^s r` with a remainder in the space of the second weight is the theorem stated on p. 237 with formula (3.19) (lines 1152–1165), which the paper later calls Theorem 3.3 (for example line 2829). The earlier review of this pull request described Theorem 3.2 loosely, which is where the slip comes from.

Write "Theorem 3.3, p. 237" in §6.2. No statement changes.

## C02 — Apart from the three sources now cited by theorem and page, the results are still cited by chapter or by topic

About sixteen "Prove (…)" sentences point to a book chapter (Grisvard, Chapters 3, 4, 5) or to a topic ("Kozlov–Maz'ya–Rossmann 1997, on operator pencils"; "Maz'ya–Rossmann 2010, on dihedral angles"; "Dauge 1988"), and the new citation of Maz'ya–Plamenevskiĭ 1978 for `p ≠ 2` in §5.1, §5.4, §6.1 and §6.2 names a 58-page paper with no theorem or section. A reader cannot go from the bullet to the place that proves it. None of these texts could be read for this review, so no particular number is asked for here; where you hold the texts, the theorem or section number at each of these places (and, for Maz'ya–Plamenevskiĭ, the theorem on the model problem in the cone and the one on the bounded domain) would settle it.

## C03 — The variable-coefficient form of Kadlec's theorem is statable with what the file already has, while the module docstring gives a missing definition as the reason for leaving it out

The docstring says §1.3's variable-coefficient statement needs "the weak form of `−div(A∇u) + cu = f`", "which this file does not define". That weak form can be written inline, as the Neumann problem now is in `kadlec_neumann`. With `c = 0` the following elaborated after `hessEntry` in a copy of the file (`sorry` the only warning):

```lean
theorem kadlec_variable_probe (Ω : Opens (EuclideanSpace ℝ (Fin d)))
    (hΩc : Convex ℝ (Ω : Set (EuclideanSpace ℝ (Fin d))))
    (hΩb : Bornology.IsBounded (Ω : Set (EuclideanSpace ℝ (Fin d))))
    {A : EuclideanSpace ℝ (Fin d) → Matrix (Fin d) (Fin d) ℝ} {K : NNReal}
    (hA : ∀ i j, LipschitzWith K fun x => A x i j) {lam : ℝ} (hlam : 0 < lam)
    (hlow : ∀ x, ∀ ξ : Fin d → ℝ, lam * (ξ ⬝ᵥ ξ) ≤ ξ ⬝ᵥ A x *ᵥ ξ) :
    ∃ C : ℝ, ∀ (f : Lp ℝ 2 (volume.restrict (Ω : Set (EuclideanSpace ℝ (Fin d)))))
      (u : W1p0 volume Ω 2),
      (∀ v : W1p0 volume Ω 2, ∫ x in (Ω : Set (EuclideanSpace ℝ (Fin d))), ∑ i, ∑ j, A x i j *
          W1p.gradient (u : W1p volume Ω 2) x j * W1p.gradient (v : W1p volume Ω 2) x i =
        ⟪f, W1p.value (v : W1p volume Ω 2)⟫_ℝ) →
      ∃ w : Wkp volume Ω 2 2, Wkp.firstOrder 1 w = (u : W1p volume Ω 2) ∧ ‖w‖ ≤ C * ‖f‖ := sorry
```

This is the statement the Summary says discharges the `H²`-regularity hypothesis of the finite element roadmaps. Would you state it (with the term `cu` if you wish), or else change the docstring's reason to say that it is left to the README by choice?

## Previous findings

- R01 — partly repaired: §1.3, §5.4, §6.1, §6.2 and §7.2 now cite Kadlec, Kondratiev and Lockhart–McOwen by theorem and page and say which part each gives; the other sources remain by chapter or topic (C02), and one new number is wrong (C01).
- R02 — repaired: `hessEntry`, `kadlec_dirichlet` (Frobenius norm), `kadlec_neumann`, `miranda_talenti` and `cordes_strong_solution` are stated and elaborate; the README and docstring sentences about the operator-norm form are gone.

The earlier small correction (six declarations of algebra) was taken up: their docstrings now call them sanity checks. The earlier question on `p ≠ 2` was answered by citing Maz'ya–Plamenevskiĭ 1978 for it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `hessEntry` | type at the pin | `Wkp.iteratedGradient 1 w : Lp (IteratedGradient E 1) 2 _`, `IteratedGradient E 1 = E →L[ℝ] E`: second derivatives of `w ∈ W^{2,2}` | the Hessian entry | none |
| §1.3 `kadlec_dirichlet` | `sin x sin y` on `(0,π)²`; disc, `f = 1`; `d = 0` | `∫Σ(∂_i∂_j u)² = π²/4 + π²/4 + 2π²/4 = π² = ‖f‖²`; `π/2 ≤ π`; `0 ≤ 0` | true, sharp | none |
| §1.3 `kadlec_neumann` | `cos x` on `(0,π)`; `cos x cos y`; disc `3x − x³ − xy²`; `v = 1` | `π/2 = π/2`; `π² = π²`; `∂_r u = (3−3r²)cos θ = 0`, `12π ≤ 16π`; `v = 1` forces `∫f = 0` | true; compatibility implied | none |
| §2.1 `miranda_talenti` | `1 − r²` on disc; `sin x sin y`; annulus | `8π ≤ 16π`; `π² = π²`; annulus excluded by `hΩc` (there `∫|∇²u|² = ∫(Δu)² + 2π`) | true | none |
| §2.2 `cordes_strong_solution` | `d = 0`; `d = 1`; `a = I`; `d = 3`, `b = 4` | `d = 0`: `a x = 0`, `IsCordes` false, vacuous; `d = 1`: `u″ = f/a`, unique; `a = I`: Kadlec; `b = 4 ≥ 3 = d/(d−2)` fails `hc`, so `|x|^{3/5} − 1` is excluded | true; bound omitted as README says | none |
| §2.2 bound (README, cited by the changed sentence) | `γ = tr a/|a|²` | `Σλ_i² ≥ λΣλ_i` gives `γ ≤ 1/λ`; `‖Δu‖ ≤ ‖f‖/λ + √(1−ε)‖Δu‖` | `‖∇²u‖ ≤ ‖f‖/(λ(1−√(1−ε)))` | none |
| §5.4 citation (sample) | Kondratiev Theorem 1.1 | pp. 215–216: unique solution in the cone when no pole on the line, `L²` weights | as cited | none |
| §6.1 citation (sample) | Kondratiev Theorem 3.1 | p. 233: solution under finitely many conditions, no pole on the line | as cited | none |
| §6.2 citation | Kondratiev Theorems 3.2, 3.3 | 3.2, p. 234: one more derivative; expansion (3.19) on p. 237 | number off by one | C01 |
| §7.2 citation (sample) | Lockhart–McOwen 6.2, 6.3, 9.1 | p. 434: Fredholm iff weight off the exceptional set, index change `N(δ₁, δ₂)`, with boundary in 6.3; p. 441: `ℝⁿ`; pp. 441–442 exterior boundary problems | as cited, `G = S^{d−1}` | none |
| §1.3 citation | Kadlec | theorem on p. 386, summary p. 393: `W^{2,2}` bound with a constant, Dirichlet, Lipschitz coefficients | as cited | none |
| §5.1 citation (sample) | Maz'ya–Plamenevskiĭ 1978 | not readable | not verified | C02 |

The rows of the statements the change does not touch stand as in the previous review, of `328053c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | FunctionSpacesOnDomainsAndBoundaries §1.2, §5.1, §7.3; PDE §1.6, §4.2, §4.5 | yes | yes | Needs unchanged by the diff |
| 1.3 | PDE §1.5, §1.6, §4.2, §4.5, §5.6; GeneralEllipticBoundaryProblems §3.2, §5.2, §8.1, §8.2 | yes | yes | §4.5 is the weak Neumann problem `kadlec_neumann` writes inline |
| 2.1 | PDE §4.2 | yes | yes | |
| 2.2 | PDE §1.5 | yes | yes | |
| 5.1 | HardyHilbertAndCarlemanInequalities §2.2; PDE §1.4 | yes | yes | |
| 5.4 | GeneralEllipticBoundaryProblems §4.2 | yes | yes | |
| 6.1 | GeneralEllipticBoundaryProblems §5.1; PDE §1.6 | yes | yes | |
| 7.2 | PositiveMass §1.4 | yes | yes | |

Dependency check output: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: the closest-roadmap lists name GeneralEllipticBoundaryProblems, EllipticSystemsAndElasticity, FunctionSpacesOnDomainsAndBoundaries (on main), PDE, ClassicalSolutionsOfLinearElasticity and HalfSpaceElasticityAndHertzContact (open heads), the same as in the previous review, which read their scope; nothing shared, and the change adds no object.

Source independence: changed passages only: 7 passages (the five rewritten citation sentences and the docstrings of `kadlec_neumann` and `cordes_strong_solution`) compared with 3 sources (Kondratiev1967, LockhartMcOwen1985, Kadlec1964), none shared; largest share Grisvard1985, about 12 of about 41 source citations; contents compared with Grisvard1985: not done, no legal copy could be read; the change adds, removes and reorders no layer.

Research link: Layers 5–9 state the corner and edge theory of Kondratiev (1967), Dauge (1988), Kozlov–Maz'ya–Rossmann (1997) and Maz'ya–Rossmann (2010); Layer 1 supplies the `H²` regularity on convex polygons and polyhedra that finite element error analysis assumes. Rests on the README's Summary, its Downstream consumers and Kondratiev1967 §§1 and 3.

- Source locators checked against the text: 9 (Kadlec p. 386 and p. 393; Kondratiev Theorems 1.1, 3.1, 3.2 and the theorem on p. 237; Lockhart–McOwen Theorems 6.2, 6.3, 9.1 with pp. 441–442); 8 as cited, 1 wrong (C01).
- Library declarations opened at the pin: `TauCeti.Wkp`, `Wkp.firstOrder`, `Wkp.iteratedGradient`, `SobolevStage` (`Analysis/Sobolev/Wkp/Basic.lean`), `TauCeti.IteratedGradient` (`Analysis/Calculus/IteratedGradient/Basic.lean`): `Wkp` is a graph space, so the `∃!` of `cordes_strong_solution` is uniqueness of the function.
- Cross-roadmap citations resolved again on main for the changed sections: 22, all found.
- Automatic checks: all passed on this head; none set aside. No file outside the folder changes.
- Elaboration: `Suggested.lean` gives 44 `sorry` warnings and nothing else; 12 definitions, 44 theorems, no `set_option`. One probe statement elaborated on a copy of the file (C03).
- The pull request's text agrees with the head: 12 definitions, 44 theorems, six sanity checks, the new declarations listed under Layers 1 and 2, `cordes_strong_solution` named as the form without its bound.

## Not verifiable

- Maz'ya–Plamenevskiĭ 1978 (Math. Nachr. 81): publisher paywall; that it gives the `p ≠ 2` statements of §5.1, §5.4, §6.1 and §6.2 was not checked.
- Grisvard 1985, Kozlov–Maz'ya–Rossmann 1997, Nirenberg–Walker 1973, Dauge 1988: not readable, as in the previous review; the parts of §1.3, §5.4, §6.1, §6.2 and §7.2 now attributed to them were not checked against them.

## Source issues

- none

## For the human reviewers

- **Not tested.** Grisvard 1985 has the largest share of the citations and Kozlov–Maz'ya–Rossmann 1997 the next; neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Scope.** The description says seven proof routes follow no cited source (§3.1 dyadic argument, §6.2 two steps, §8.1 modes, §8.2 gnomonic chart, §10.1 Airy argument, §10.2 cut-off stream function and the bound on `sin x/x`). The statements are in the refereed literature.
- **Licence.** Kadlec 1964 was read from the Czech Digital Mathematics Library, whose terms allow personal use only; it was used to check the citation and nothing of it is reproduced.
