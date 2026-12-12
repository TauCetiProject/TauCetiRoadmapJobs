# Review of ModularDataClassificationCertificates (pull request #5448 at 95348dc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `c0336f9`. The one finding of the previous review is repaired: §3.3.2 now consumes the pinned Tau Ceti's inflation and descent declarations along a surjection, each cited with hypotheses that agree with the library, and keeps as targets only what the library does not state. Both small corrections and both format notes are repaired as well, and the recomputed instances found nothing false in the changed text. Accepted, with one small correction, not blocking; two points remain for the human reviewers.

## C01 — Equivalence of representations under inflation is also a library theorem, in the file already cited

In §3.3.2 the count paragraph ("Consume … `Representation.IntertwiningMap.resLinearEquivOfSurjective` for the same-carrier intertwining equivalence under inflation", lines 786–790) replaces the former target "preservation of … equivalence under inflation" by the linear equivalence of intertwiner spaces. An implementer still has to pass from that equivalence to "ρ∘r and σ∘r are equivalent iff ρ and σ are", and would write it again: the pinned Tau Ceti states exactly this as `Representation.nonempty_equiv_comp_iff_of_surjective` in `TauCeti/RepresentationTheory/Intertwining.lean` (for surjective `f : H →* G`, `Nonempty (Equiv (ρ.comp f) (σ.comp f)) ↔ Nonempty (Equiv ρ σ)`). Naming it beside the other two in that sentence would close the step; nothing stated is wrong without it.

## Previous findings

- R01 — repaired: "consume `Representation.IntertwiningMap.resLinearEquivOfSurjective` … `MonoidHom.resSubrepresentationOrderIso` … `MonoidHom.isIrreducible_comp_surjective_iff` … `Representation.ofSurjective` … with `ofSurjective_apply` and `ofSurjective_comp`"; the four remaining statements stay targets. The repair's one loose end is C01 above.
- C01 — repaired: "simplicity requires an algebraically closed field and the first factor finite-dimensional."
- C02 — repaired: "MetaplecticAutomorphicForms §4.7 owns the quadratic-phase and Fourier operators on ℂ[D] … This roadmap owns the finite-group SL₂(ℤ/p^λ) presentation …, Nobs's linearity criterion and exact-level statements".
- N01 — repaired: "The pinned Tau Ceti supplies the named generic CharacterTable completeness, external-tensor, SL₂ CRT/reduction and surjective inflation/descent theorems of §3.3.2"; no commit hash remains in the README.
- N02 — repaired: "Consequently the generic count theorem named above makes k_λ−k_(λ−1) the exact-level count."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Intertwiners of ρ,σ and of ρ∘r,σ∘r agree (`resLinearEquivOfSurjective`) | r: S₃→C₂; (triv, sign), (sign, sign) | dim Hom = 0 on both sides; 1 on both sides; same linear maps | agrees; library variables `[CommSemiring A] [Monoid G] [Monoid H]`, as the README says | none |
| Invariant-subspace lattices agree (`resSubrepresentationOrderIso`), range hypothesis from surjectivity | r: C₄→C₂ on regular ℂ[C₂]; control f: 1→C₂ | surjective: 4 invariant subspaces on both sides; f not surjective: ρ∘f trivial, infinitely many lines vs 4 | holds; `hf : Set.range ρ ⊆ Set.range (ρ.comp f)` needed and supplied by `hf.range_comp` | none |
| Irreducibility preserved and reflected over ℂ (`isIrreducible_comp_surjective_iff`) | sign∘(C₄→C₂); regular ℂ[C₂]∘r | 1-dimensional, irreducible both sides; 2-dimensional, reducible both sides | holds; `[Field k] [AddCommGroup V]` at the pin | none |
| Descent for ker(r)⊆ker(ρ_λ) (`ofSurjective`, `_apply`, `_comp`), uniqueness | sign of S₃ along S₃→C₂; 2-dim of S₃; faithful χ of C₄ along C₄→C₂ | A₃ acts by 1: descends to −1 on the generator; 3-cycle has trace −1 ≠ 2: no instance; χ(2) = −1 ≠ 1: no instance. σ, σ′ agree on every φ(g) | holds; instance `IsTrivial (ρ.comp φ.ker.subtype)` is the "trivial-kernel-action instance" | none |
| Equivalence under inflation | sign∘r vs triv∘r for C₄→C₂ | characters (1,−1,1,−1) vs (1,1,1,1): inequivalent, as sign, triv are | true; direct library form not cited | C01 |
| Different exact levels are inequivalent (kept target) | C₄: faithful χ (level 2) vs sign∘r (level 1) | χ(2) = −1, (sign∘r)(2) = 1 | true; not in the library, a target as written | none |
| Exact-level counts from cumulative class counts | p = 3, λ = 1, 2; p = 2, λ = 1, 2, 3 | 7−1 = 6 = p+3; 25−7 = 18 = 9+3·3; 3−1 = 2, 10−3 = 7, 30−10 = 20 | agrees with lines 797–800 | none |
| External-tensor simplicity needs algebraic closedness | C₄×C₄ over ℝ, rotation ⊠ rotation; pin signature | ℂ⊗_ℝℂ ≅ ℂ×ℂ: two invariant planes; `[IsAlgClosed k] [FiniteDimensional k V]` | README's corrected sentence agrees | none |
| T-phase of MetaplecticAutomorphicForms §4.7 as quoted in the ownership paragraph | D = ℤ/2, q(1) = 1/4 | ω_L: exp(−2πi/4) = −i; ρ_L: +i; equal to §4.7's own Check | agrees | none |

The rows of the untouched statements stand as in the previous review, of `c0336f9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Ownership, references and credits | MetaplecticAutomorphicForms §4.7 (main) | yes, "4.7 Finite Weil representation" | yes: operators on `ℂ[D]` of an even lattice's discriminant module, `Mp₂(ℤ)` from the adelic action, `T` by `exp(−2πiq)` in `ω_L` and `exp(2πiq)` in `ρ_L`, Fourier operator with its Weil phase; no finite-level factorisation, no linearity criterion | an ownership boundary, not a supplier edge |
| Ownership, references and credits | SubspaceTheorem §8.2 | unchanged since the previous review | as there | untouched sentence of a changed paragraph |

- Source locators: the changed passages add or alter none; none reread this round.
- Library declarations opened at the pinned Tau Ceti (`f98bd9c`): 11 — `resLinearEquivOfSurjective`, `resLinearEquivOfSurjective_apply`, `nonempty_equiv_comp_iff_of_surjective` (`RepresentationTheory/Intertwining.lean`); `resSubrepresentationOrderIso`, `isIrreducible_comp_surjective_iff` (`Subrepresentation.lean`); `isSemisimpleRepresentation_comp_surjective_iff` (`Subrepresentation/Semisimple.lean`); `ofSurjective`, `ofSurjective_apply`, `ofSurjective_comp`, `isTrivial_comp_ker` (`Quotient.lean`); `isIrreducible_externalTensor` (`Tensor/External.lean`).
- Cross-roadmap citations resolved: 1 (MetaplecticAutomorphicForms §4.7, on main).
- Record: no heading, layer, item, Check or Lean declaration removed, renumbered or retitled; `Suggested.lean` unchanged since `c0336f9` and identical to main; its elaboration gives nine `sorry` warnings (lines 69–190) and nothing else.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is not a remark. Nothing changed outside the folder; the two other open pull requests that change this folder merge cleanly with this head.
- Pull request's text: its statements about this head (README only; `Suggested.lean` and `metadata.toml` unchanged; the four inflation/descent suppliers consumed; the remaining consumer targets; closedness for external-tensor simplicity; the §4.7 boundary; hash removed) agree with the head.
- Downstream-use check: not repeated (incremental; headline statements and `Suggested.lean` unchanged).

Overlap check: read QuantumGroupModularData (open), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main); the third list is empty. BraidedFusionAndModularData owns the trace S-matrix, Verlinde, Gauss sums and the `SL₂(ℤ)` presentation, cited here; QuantumGroupModularData consumes this roadmap's §2.1; HopfBraidingAndDoubles shares nothing. MetaplecticAutomorphicForms §4.7 (main) owns the Weil operators on `ℂ[D]` of a discriminant module, and the head now says so.

Source independence: changed passages only: 5 changed passages read; they describe library declarations and MetaplecticAutomorphicForms §4.7 and cite 0 sources, so no source wording could be shared; the §4.7 paragraph shares only formulas with that roadmap's text; no layer added, removed or reordered, so the arrangement was not compared; largest share overall Ng–Rowell–Wen v2, not reread.

Research link: §2.1 and §3.3.2 state the Weil-representation classification of the irreducibles of `SL₂(ℤ/p^λ)` (Nobs 1976; Nobs–Wolfart 1976) that Ng–Wang–Wilson (2023) use for symmetrizability and Ng–Rowell–Wen (2023) for the rank ≤ 12 lists of Layer 3. Rests on the README and the texts read.

## Not verifiable

- The targets of the seeded sample (1.1–1.3, 2.1, 2.2, 3.1, 3.2, and 3.3 outside the changed paragraphs of §3.3.2) lie in untouched text and were not reread; the changed paragraphs of 3.3 carry no source locator.
- Nobs Part I, Nobs–Wolfart Part II, Ng–Wang–Wilson and Ng–Rowell–Wen were not reopened: the change adds no locator into them.
- The description's "independent pinned-source and complete-README/body review PASS" and its hosted-build link are the author's own checks and were not examined.

## Source issues

- none

## For the human reviewers

- Licence: the two tables of §3.3.2 (binary quadratic normal forms; the 18 starred models) regroup lists of Nobs Part I, Sätze 3–4 and Nobs–Wolfart pp. 522–525, read on E-Periodica, whose terms leave rights with the publisher.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the README's locators overall, was not reread; the changed passages add no locator into it.
