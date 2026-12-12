# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #5442 at 7f3a1a6)

**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `de99247`, together with the pull request's title and description. Accepted with no finding: the density of separable points on smooth schemes, which the README asked SchemeAndStackFoundations for, is now taken from the pinned Tau Ceti, the declaration named exists there and states what is used, and the passage to a general field through `k_s` is correct; the description's paragraphs on this roadmap agree with the head. One small correction (the five supplier gaps inherited from main, untouched text) and one format note remain, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: five supplier gaps inherited from main remain in the *Needs:* lines and under `## Exact supplier contracts`

They are `gap:generated-subgroup`, `gap:maximal-tori-arbitrary-field` and `gap:radicals-separable` (ReductiveGroups Layers 3, 7 and 9D), `gap:maximal-smooth-subgroup` (GroupSchemesOverABase §4.5) and `gap:completion-separable` (GlobalFields §2.1). This pull request removes the sixth and neither adds nor changes these. In a separate pull request: state each in its supplier as a new section at the end of the layer named, and cite it; or state it in this roadmap if it is special to it.

## N01 — The example moved into 5.1 still cites its own section

At README line 883, "Rosenlicht's group (5.1)" stands inside 5.1. "(the first Check below)" would say where the group is defined.

## Previous findings

- The previous report (of `de99247`) had no finding (no R01). Its small correction C01 (six inherited supplier gaps) is partly repaired: the gap on density of separable points is gone, "Tau Ceti density of separable points" in its place; five remain, as C01 above. Its N01 stands, as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Tau Ceti contract: for smooth `X/k`, `X(k_s)` is dense in `X` (from `denseRange_rationalSections` on `X_(k_s)`) | `X = Spec L`, `L/k` finite separable of degree `n` | `X_(k_s)`: `n` points, all rational, dense; image in `X`: its one point | holds | none |
| same | `X = 𝔸¹` over `𝔽_p(t)`, closed point `xᵖ = t` | not a `k_s`-point (residue field inseparable); every nonempty open is cofinite and `k_s` is infinite, so it contains `k_s`-points | dense, though not every closed point is a `k_s`-point | none |
| same, smoothness needed (negative control) | `X = Spec L`, `L = k(a^(1/p))`, `a ∉ kᵖ` | `L ⊗ k_s` is a field, purely inseparable of degree `p` over `k_s`: no `k_s`-point; `X` nonempty | fails without smoothness; the contract assumes it | none |
| same, empty scheme | `X = ∅` | no sections; `DenseRange` into the empty space holds; "nonempty … has a `k_s`-point" not applicable | consistent | none |
| the step "projection `X_(k_s) → X` surjective, so the image of a dense set is dense" | base change of `Spec k_s → Spec k` | surjective (base change of a surjection), continuous; sections of `X_(k_s)/k_s` are the `k_s`-points of `X` | correct | none |
| the declaration at the pin against the contract's sentence | `denseRange_rationalSections` | hypotheses `[Field k] [IsSepClosed k]`, `f : X ⟶ Spec k`, `[Smooth f]`; conclusion `DenseRange` of sections evaluated at the point; no finite-type or separatedness hypothesis | states what the README says | none |
| 6.5 *Needs:* (dense `k_s`-points of open sets of the last two bullets) | open `X′` of the scheme of pairs of distinct points of `𝔸^d` | an open subscheme of a smooth scheme is smooth, so the contract applies to `X′` | covered | none |

The rows of the previous reviews, of `de99247` and earlier, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | Tau Ceti `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` | yes, `TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean` | yes: density of rational points, smooth over separably closed | new citation |
| 4.5 | ReductiveGroups Layer 5; SchemeAndStackFoundations §0.11, §1.24 | yes, on main (headings "Layer 5: solvable and unipotent groups", "0.11 Descent along field extensions…", "1.24 … Galois descent…") | yes; citations unchanged | — |
| 5.3 | SchemeAndStackFoundations §0.11, §1.24 | yes, on main | yes; unchanged | `gap:generated-subgroup` is C01 |
| 5.6 | SchemeAndStackFoundations §1.24, §2.11 | yes, on main ("2.11 Hilbert 90, the Kummer and Artin–Schreier sequences…") | yes; unchanged | — |
| 6.1 | ReductiveGroups Layers 3 and 5; SchemeAndStackFoundations §0.11, §1.24 | yes, on main | yes; unchanged | `gap:maximal-smooth-subgroup` is C01 |
| 6.2 | ReductiveGroups Layer 5 | yes, on main | yes; unchanged | — |
| 6.3 | ReductiveGroups Layer 3 | yes, on main ("Layer 3: subgroups, quotients, components") | yes; unchanged | — |
| 6.4 | GroupSchemesOverABase §4.6 | yes, on main ("4.6 The identity component over a field") | yes; unchanged | — |
| 6.5 | (no other roadmap; Mathlib and Tau Ceti only) | — | — | — |
| 6.6 | ReductiveGroups Layers 4, 5 ('Radical descent and quotient comparison'), 9D, 'Native unipotent radical'; SchemeAndStackFoundations §1.15 | yes, on main (all four headings and the bold label found) | yes; unchanged | three gaps are C01 |
| 8.3 | AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent groups and their homogeneous quotients in characteristic zero', (a); ReductiveGroups Layers 4, 5 and 7 | yes, on main | yes; unchanged | — |

- Source locators checked against the text: 1 (Mil15, 1.9(b), which the removed contract cited: Mil15 line 740, for smooth groups, referring to A.44); the new text cites no source. Of the sampled targets, 6.1, 6.2, 6.3 and 6.6 lie in changed text, in their *Needs:* lines only; the others are untouched.
- Library declarations opened at the pin: `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean`).
- Cross-roadmap citations resolved on main: 11 section or layer headings in 4 roadmaps (table above).
- The text of the change: no `gap:separable-points-dense` remains in the folder; the fourteen lines that named it (the *Needs:* of 4.5, 5.3, 5.6, 6.1–6.6 and 8.3, the Dependencies of Layers 4, 5, 6 and 8) name the Tau Ceti density instead; the contract paragraph under SchemeAndStackFoundations is gone and the Tau Ceti list has the new entry.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the nine roadmap folders it names.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. The change touches no Lean statement.
- Automatic checks: all passed at this head; the only note is the bare `import Mathlib`.
- The pull request's text: title and description read against the folder's change against the base (56 lines, no heading or declaration added or removed) and against the head. The bullet on the example moved from 4.1 to 5.1, the paragraph on `MvPolynomial.bind₁`, and the paragraph on the density of separable points (the declaration, the route through `X_(k_s)`, the list of sections and layers, "five other supplier gaps are unchanged") each agree with the head; the opening paragraph names "one supplier contract" of this roadmap among its exceptions; the shared-folder line for this folder agrees with the one other open pull request that changes it, which merges cleanly.

Overlap check: read ReductiveGroups, GroupSchemesOverABase, ReductiveGroupsPartIII (as listed closest; the change adds no object and takes one statement from the pinned library); nothing shared.

Source independence: changed passages only; 2 passages (the new Tau Ceti contract entry and the *Needs:* line of 4.5) compared with 1 source (Mil15, 1.9(b) and A.44), none shared; the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 3–6 are the Rosenlicht–Tits theory of wound unipotent groups as in Oesterlé (1984) and Conrad (2015); Layer 9's compactness results feed Conrad's finiteness theorems over function fields (2012); Rosengarten (2023) builds on it. Rests on the README's summary and sources; Con15 was read in the previous review.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
