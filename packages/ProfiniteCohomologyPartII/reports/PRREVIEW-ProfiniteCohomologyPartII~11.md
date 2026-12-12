# Review of ProfiniteCohomologyPartII (pull request #5319 at 54e27d9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `9699a59`, and of the pull request's title and description: accepted, with no finding. The change repairs the one small correction of the previous review: the characteristic-`p` case of 7.4 no longer rests on a declared gap but on SchemeAndStackFoundations §2.11 (Artin–Schreier vanishing on affine schemes of characteristic `p`) and §2.15 (the étale–Galois comparison for a field), both on `main` and both stating what 7.4 uses. The title and description agree with this head for this folder. No small correction, no format note, and nothing left for a human to decide.

## Previous findings

- The previous report (of `9699a59`) had no finding; its one small correction is accounted for here.
- C01 of the previous report — repaired: "*Needs:* SchemeAndStackFoundations §§2.11 and 2.15; ProfiniteCohomology Layer 9; …"; the gap token, the "must provide" contract and the gap sentence of Scope and ownership are gone, and no gap wording remains in `README.md`.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| 7.4, characteristic-`p` case, new route | `K = 𝔽_p((t))`, any `p` incl. `p = 2` | §2.11 at `X = Spec K` (affine, char `p`): `H^q(X_ét, ℤ/p) = 0`, `q ≥ 2`; `H¹ = K/(x^p − x)K ≠ 0`, not claimed zero | §2.15: `H²((Spec K)_ét, ℤ/p) ≅ H²_cont(Γ_K, ℤ/p)`, constant sheaf ↦ trivial module | `H²(K, ℤ/p) = 0`; holds | none |
| 7.4, the other case (line reflowed, unchanged in content) | `K = ℚ₃`, `p = 3`: `μ₃(K) = 1` | `H²(K, ℤ/3) ≅ Hom(H⁰(K, μ₃), H²(K, μ₃)) = Hom(0, ℤ/3) = 0` | hypothesis satisfied | holds | none |
| 7.4, negative control | `K = ℚ₃`, `p = 2`: `μ₂(K) = {±1}` | `H²(K, ℤ/2) ≅ Hom(ℤ/2, ℤ/2) = ℤ/2 ≠ 0` | excluded by `μ_p(K) = 1` | hypothesis needed and present | none |
| 7.4, lifting conclusion | `Z ≅ 𝔽_p` central in `U` | obstruction to lifting `Γ_K → U/Z` lies in `H²(K, Z) = H²(K, ℤ/p) = 0` | README: lifts to `U` (HW's "to `Z`" noted as a slip) | holds | none |
| Contract entry for §2.11 | against §2.11 on `main` | contract: Artin–Schreier sequence exact on small étale site in char `p`; `H^q = 0`, `q ≥ 2`, `X` affine | §2.11: the same, with the Lean target named `Etale.artinSchreier_vanishing` there | covered | none |
| Contract entry for §2.15 | against §2.15 on `main` | contract: sheaves on `(Spec K)_ét` ↔ discrete `Gal(Kˢ/K)`-modules, cohomology ↔ continuous cohomology | §2.15: stalk functor equivalence and `H^q((Spec K)_ét, F) ≅ H^q_cont(G_K, galoisModule K F)`, every `q`, every field | covered | none |

The rows of the previous review, of `9699a59`, for the untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | SchemeAndStackFoundations §2.11 | yes, on `main` | yes: `H^q(X_ét, ℤ/p) = 0` for `q ≥ 2`, `X` affine of characteristic `p` | used at `X = Spec K` |
| 7.4 | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: étale cohomology of `Spec K` is the continuous cohomology of the stalk module, for every field `K` | the stalk of the constant sheaf is the trivial module: immediate from the stalk functor |
| 7.4 | ProfiniteCohomology Layer 9 | yes, on `main` | yes: Hilbert 90 and Kummer theory (unchanged use, for the `μ_p` case) | no gap attached any more |
| 7.4 | InverseGaloisAndArithmeticFundamentalGroups §IG.4.1 | yes, on `main` | yes: embedding problems and the abelian obstruction (unchanged) | — |
| Layer 7 Dependencies | SchemeAndStackFoundations §§2.11 and 2.15 | yes | yes, as above | — |
| Scope and ownership; contract subsection | SchemeAndStackFoundations §§2.11 and 2.15 | yes | yes; the section titles quoted are the supplier's own | — |

- Change since `9699a59` in the folder: `README.md` only, 25 insertions and 12 deletions, in 7.4, the Layer 7 Dependencies, Scope and ownership and the supplier contracts (one heading added, `### From TauCetiRoadmap.SchemeAndStackFoundations`). Against `main` the folder differs in `README.md` alone; 12 layers at the merge base and at this head, none removed or retitled; no Lean declaration changed.
- Source locators checked: 1 in changed text (HW, proof of Proposition 5.3, p. 19, with its citation of Koch, Theorem 9.1 for the characteristic-`p` case: HW lines 843–846, printed page 19); it is also the one target of the seeded sample (7.4) that lies in a changed passage. The slip "lifts to `Z`" is in the source as the README says.
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.dualityMap2_kummerCoeff_bijective` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Duality/FiniteModule.lean`), `TauCeti.FiniteEmbeddingProblem.exists_isSolution_iff_obstruction_eq_zero` (`TauCeti/Topology/Algebra/Group/Profinite/EmbeddingProblem/Cohomology.lean`); both present.
- Cross-roadmap citations resolved: 6 (table above). SchemeAndStackFoundations is on `main`, is unchanged by this pull request, and does not cite this roadmap. The one other open pull request that changes this folder merges cleanly; no cited id is dropped or defined only by an open revision.
- Elaboration: `lake env lean` on `Suggested.lean` gives no error and 8 `sorry` warnings; the file is unchanged and its 17 elaborated signatures show no lost binder.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changes outside the pull request's own folders.
- Pull request text, read against this head: the title; the sentence that ProfiniteCohomologyPartII's declaration against ProfiniteCohomology becomes a citation of SchemeAndStackFoundations §2.11 and §2.15 (the added supplier is thus stated); the DGAInfinity §8.5 row of the table of new units; the note on the sign and on `n ≥ 2`; the note that the generated `STATUS.md` still names the closed declaration (it does, once, the DGAInfinity one); "Every cited roadmap is on `main`"; and the shared-folder line for this folder all agree with the head. No section or declaration of this folder is removed or renumbered, and the text claims none.

Overlap check: read ProfiniteCohomology (main), ArithmeticGaloisDuality (main), SchemeAndStackFoundations (main); the one shared object of the changed text, the vanishing of `H²(Γ_K, ℤ/p)` in characteristic `p`, is owned by SchemeAndStackFoundations §§2.11 and 2.15 and cited here.

Source independence: changed passages only; 3 passages (the 7.4 sentence, the two contract entries) compared with 1 source (HW, proof of Proposition 5.3), none shared; largest share HW, 38 of 42 parenthesised locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion, Layer 4 rests on Michailov (2013) and Moravec (2012). Rests on the README's Summary and References and on HW §7.

## Not verifiable

- Dwyer, Theorem 2.4: settled as cited by its locator alone; the change does not touch it.
- Koch, *Galois theory of p-extensions*, Theorem 9.1: not read; the README cites it only through HW's own citation, which was read.

## Source issues

- **Misprint** in HW at proof of Proposition 5.3, p. 19: the source says that in the easy case every homomorphism to `U/Z` lifts to `Z`; it should be lifts to `U`; affects nothing.

## For the human reviewers

- none
