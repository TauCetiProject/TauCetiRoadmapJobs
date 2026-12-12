# Review of HermitianKTheoryOfPoincareCategories (pull request #5314 at d8eca89)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `9189cff`: accepted, with no finding. The changes are two citation repairs that this head takes from `main` (AdicSpacesPartIII R2.1 for the coherence API, and §6.1b of GeometryOfNumbersAndQuadraticArithmetic for the K-theory duality action), both of which resolve and state what is used, and the library commits now named are the pinned ones, which repairs the previous review's one small correction. One small correction remains, not blocking: §0.1 does not yet name the pinned Tau Ceti declarations that the docstring of `Suggested.lean` now relies on. Nothing is left for a human to decide.

## C01 — §0.1 states three facts about invertible modules with involution that the pinned Tau Ceti proves, without naming the declarations

The module docstring of `Suggested.lean` no longer lists invertible coefficients with involution among the missing carriers, rightly: the pinned Tau Ceti has `TauCeti.ModuleWithInvolution` and `TauCeti.ModuleWithInvolution.IsInvertible` in `TauCeti/Algebra/Module/Involution.lean`. The README does not follow: §0.1 (line 49) defines the same object in prose and states (i) a line over a commutative ring with the identity involution, (ii) `R(ε)` for an `ε`-involution and (iii) the sign twist, and neither §0.1 nor *From Mathlib and Tau Ceti* names the library. A reader of the README alone cannot tell that these parts are realised: `TauCeti.ModuleWithInvolution.isInvertible_trivial`, `TauCeti.Antistructure.isInvertible_toModuleWithInvolution`, and the sign twist with `isInvertible_neg` and its involutive negation.

The statements of §0.1 stay as they are. The smallest change is a line after them, `*In Tau Ceti:*`, naming these declarations, and a sentence under *From Mathlib and Tau Ceti* saying that the discrete coefficient carrier is Tau Ceti's; the dual `M^∨` and the opposite-ring transport of §0.1 are not in that file and remain targets.

## Previous findings

- The previous report (at `9189cff`) had no finding (no R item); its one small correction is accounted for here.
- C01 of the previous report — repaired: README lines 1310 and 1312 read "At Mathlib `9a422c5`" and "At Tau Ceti `f98bd9c`", and the docstring names the same two commits; `lake-manifest.json` pins exactly these.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §6.1 (its supplier citation changed): global dimension 0 iff semisimple; Dedekind gives `≤ 1`; Noetherian gives coherent | a field `k`; `ℤ` with the module `ℤ/2`; the zero ring | `k`: every module free, dimension 0, semisimple. `ℤ`: `0→ℤ→ℤ→ℤ/2`, length 1, `Ext¹(ℤ/2,ℤ)=ℤ/2≠0`, so dimension exactly 1, not semisimple. Zero ring: both sides hold | Holds |
| Docstring of `Suggested.lean` (changed): invertible coefficients with involution are no longer a missing carrier | `IsInvertible` at the pin on `R(1)` for commutative `R`; on the zero module over a nontrivial ring | `R(1)`: second action `s ↦ (x ↦ J(s·Jx)) = s·x`, the bijection `R → End_R(R)`. Zero module: `R → End(0)=0` not injective, not invertible; agrees with §0.1's `R ≅ Hom_R(M₁,M₂)` | The pin's definition is §0.1's object |
| Docstring: the pins lack Poincaré categories, GW and L spectra and the stable perfect-derived enhancement | search of the pinned Tau Ceti and Mathlib by object | no Poincaré-category, Grothendieck–Witt or L-spectrum declaration; `ModuleWithInvolution` occurs in one file only; perfect complexes exist only as ordinary complexes | True; nothing becomes statable |
| §7.10 *Needs* (changed): "§6.1b's coherent K-duality action" | the cited section on `main` | §6.1b constructs `K(C^op) ≃ K(C)` and calls it the coherent map of the K-theory duality action, a `C2Spectrum` action with bidual coherence | Cited section states what is used |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `9189cff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | AdicSpacesPartIII R2.1, *coherent-modules* | yes, on main and at this head | yes: `Module.IsCoherent`, `IsCoherentRing`, kernels, cokernels and ranges, over commutative rings | R2.10 there is "section domains and Hasse domains"; AdicSpacesPartIII itself says coherent modules are R2.1's. The line equals main's |
| §7.10 | GeometryOfNumbersAndQuadraticArithmetic §6.1b | yes, on main | yes: the coherent `K(C^op) ≃ K(C)` and the induced `C₂` action | the line equals main's |
| §7.10 | GeometryOfNumbersAndQuadraticArithmetic §§6.1a, 6.8a, 6.10b | yes, on main (headings at this head) | yes, as in the previous reviews: `genuineLTheoryModule` and `poincareTensorProduct` are in §6.10b | unchanged by the diff |
| §7.10 | EnhancedDerivedSheaves §E5:abstract, §E5:presentability | yes, on main | as in the previous reviews; not re-opened | unchanged by the diff; no unresolved citation reported at this head |

- Change since `9189cff`: 16 lines. Three README lines (885, 907, 1192) are now identical to `main`'s, so the R2.1 and §6.1b repairs come with the merge of `main`; the pull request's own change is the two commit names and the docstring sentence. The folder differs from `main` by 28 lines; no layer or heading changes beyond the removed supplier subsection the description names.
- Library declarations opened at the pin: `TauCeti/Algebra/Module/Involution.lean` (`IsInvertible`, `secondAction`, `isInvertible_trivial`, `isInvertible_toModuleWithInvolution`, `not_isInvertible_of_subsingleton`, the sign twist); `TauCeti.WittRing` with `[Field K] [Invertible (2 : K)]`; the Tate isomorphisms in `TateCohomology/Periodic.lean`; six Mathlib names of the re-pinned paragraph found by name and file.
- Cross-roadmap citations resolved: 4 rows above, 2 of them re-read in full on main `81f76a5`.
- No source locator falls in a changed passage; none of the 15 seeded targets lies in the changed lines, so none was re-read.
- Pull request text: the title's 17 is the description's 15 citations plus the two declarations ChromaticHomotopyTheory now states itself; the sentences on this roadmap (the two commit names, the dropped carrier with `TauCeti.ModuleWithInvolution.IsInvertible`, the deleted subsection, no declaration changed) agree with the head.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: exit 0, no warning. The file declares nothing, so no `#check @` comparison and no one-tactic probe applies.
- Nothing is changed outside the pull request's own ten folders (the diff against the merge base is empty there). Overlaps: of the two other open pull requests that change this folder, one merges cleanly and the other conflicts only in other folders; no cited id dropped, none defined only by an open revision, none added twice.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (§§6.1b, 6.8a on main), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields as in the previous reviews; shared objects: the invertible module with involution, owner Tau Ceti at the pin with GeometryOfNumbersAndQuadraticArithmetic §6.8a for the derived coefficient line, consumed here (§0.1); the finite `𝔽₂` Arf algebra, owner Tau Ceti, cited here; `W^q(𝔽₂) ≃ ℤ/2` is owned here (§7.9).

Source independence: changed passages only; the changed lines are a section id, two commit names and a shortened list, with no prose from a source, so 0 passages compared with 0 sources; largest share paper-iii, 95 of the README's named source references; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §7.9's Arf isomorphism enters their Corollary 2.3.10. Rests on the README summary and paper-iii.

## Not verifiable

- The description as quoted for this review is cut inside its notes for review; what follows the cut was not read.
- Paper IV (the multiplicative L-to-Tate comparison of §§7.10–7.11) is not in the sources cache; the change to §7.10 touches only its supplier citation, which was checked.

## Source issues

- none

## For the human reviewers

- none
