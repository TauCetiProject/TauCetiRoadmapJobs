# Review of ModularDataClassificationCertificates (pull request #5448 at 4f31f41)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `95348dc`. The one small correction of the previous review is repaired: both paragraphs of §3.3.2 that treat inflation along a surjective reduction now name the pinned Tau Ceti theorem that equivalence of representations is preserved and reflected, with the statement and hypothesis the library has. The change introduces no new problem; there is no finding, no small correction and no format note. Two points remain for the human reviewers.

## Previous findings

- C01 — repaired: "together with `Representation.nonempty_equiv_comp_iff_of_surjective` for `ρ∘r ≃ σ∘r` if and only if `ρ ≃ σ`", and in the supplier paragraph "for surjective r, `Nonempty (Equiv (ρ.comp r) (σ.comp r)) ↔ Nonempty (Equiv ρ σ)`".

The previous report had no finding (R) and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| For surjective r, ρ∘r ≃ σ∘r iff ρ ≃ σ (`Representation.nonempty_equiv_comp_iff_of_surjective`), §3.3.2 both passages | r: C₄→C₂ with (sign, triv) and (sign, sign); r: S₃→C₂ with (sign, triv); control f: 1→C₂ with (sign, triv) | characters (1,−1,1,−1) vs (1,1,1,1): inequivalent both sides; equal: equivalent both sides; (1,1,1,−1,−1,−1) vs 1: inequivalent both sides; control: both restrict to triv of 1, equivalent, while sign ≄ triv | holds; surjectivity needed and stated; library hypothesis `(hf : Function.Surjective f)` over `[Semiring A] [Monoid G] [Monoid H]` | none |
| "on the same underlying linear isomorphisms" | the library proof term | forward: `.mk e.toLinearEquiv …`; backward: `e.res f`, the same linear equivalence | true | none |
| The new theorem does not replace the kept target "models of different exact levels cannot be equivalent" | C₄: faithful χ (exact level 2) vs sign∘r (level 1) | χ(2) = −1, (sign∘r)(2) = 1: inequivalent, and not an instance of the library theorem (χ is not inflated) | the target is still needed, as the README says | none |

The rows of the untouched statements stand as in the previous review, of `95348dc`.

- Source locators: the changed passages add or alter none; none reread this round.
- Library declarations opened at the pinned Tau Ceti: 1 — `Representation.nonempty_equiv_comp_iff_of_surjective` in `TauCeti/RepresentationTheory/Intertwining.lean`, the file the README names ("The same file supplies"); statement and hypothesis agree with the README's two sentences.
- Cross-roadmap citations: the changed passages cite no other roadmap, so no citation table is due.
- Record: no heading, layer, item, Check or Lean declaration removed, renumbered or retitled; `Suggested.lean` unchanged since `95348dc`; its elaboration gives nine `sorry` warnings (lines 69–190) and nothing else.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (rerun on this head); the note on a bare `import Mathlib` is not a remark. Nothing changed outside the folder; the two other open pull requests that change this folder merge cleanly with this head.
- Pull request's text: its first paragraph describes this change (the theorem named in §3.3.2 and in its supplier paragraph; models, counts, scope and dependencies unchanged) and agrees with the head; the remaining paragraphs stand as checked at `95348dc`.
- Downstream-use check: not repeated (incremental; headline statements and `Suggested.lean` unchanged).

Overlap check: read QuantumGroupModularData (open), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main); the third list is empty. BraidedFusionAndModularData owns the trace S-matrix, Verlinde, Gauss sums and the `SL₂(ℤ)` presentation, cited here; QuantumGroupModularData consumes this roadmap's §2.1; HopfBraidingAndDoubles shares nothing. The change touches none of these objects.

Source independence: changed passages only: 2 changed passages read; they describe one library declaration and cite 0 sources, so no source wording could be shared; no layer added, removed or reordered, so the arrangement was not compared; largest share overall Ng–Rowell–Wen v2, not reread.

Research link: §2.1 and §3.3.2 state the Weil-representation classification of the irreducibles of `SL₂(ℤ/p^λ)` (Nobs 1976; Nobs–Wolfart 1976) that Ng–Wang–Wilson (2023) use for symmetrizability and Ng–Rowell–Wen (2023) for the rank ≤ 12 lists of Layer 3. Rests on the README and the texts read.

## Not verifiable

- The targets of the seeded sample (1.1–1.3, 2.1, 2.2, 3.1, 3.2, and 3.3 outside the two changed sentences of §3.3.2) lie in untouched text and were not reread; the changed sentences carry no source locator.
- Nobs Part I, Nobs–Wolfart Part II, Ng–Wang–Wilson and Ng–Rowell–Wen were not reopened: the change adds no locator into them.
- The description's "independent exact-supplier/diff and complete BODY review PASS" and its hosted-build link are the author's own checks and were not examined.

## Source issues

- none

## For the human reviewers

- Licence: the two tables of §3.3.2 (binary quadratic normal forms; the 18 starred models) regroup lists of Nobs Part I, Sätze 3–4 and Nobs–Wolfart pp. 522–525, read on E-Periodica, whose terms leave rights with the publisher.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the README's locators overall, was not reread; the changed passages add no locator into it.
