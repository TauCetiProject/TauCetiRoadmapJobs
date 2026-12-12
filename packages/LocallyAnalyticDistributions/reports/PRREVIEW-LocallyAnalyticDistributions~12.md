# Review of LocallyAnalyticDistributions (pull request #5289 at a9e64ea)

**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `e8a2a56`, and a reading of the pull request's title and description against this head. The changed sentence, the pointer in the third Check of *Banach–Steinhaus for barrelled spaces*, now names the Check that builds K^(I) and is correct; the title and the description's statements about this folder agree with the head, except for one sentence whose referent is unclear. No finding; accepted, with one small correction (that sentence of the description) and one format note (carried from the previous review), neither blocking. Nothing is left for a human to decide.

## C01 — The description says of the Banach–Steinhaus unit that "a second example shows the restriction is needed", and the unit has no example about the restriction it has just named

The sentence reads: "the Banach–Steinhaus unit is stated for lattice-barrelled spaces with target in the nonarchimedean locally convex category, where a second example shows the restriction is needed." A reader takes "the restriction" to be the one on the target and looks for an example of a barrelled source with a target outside NACvx(K) on which the theorem fails. The unit has none: its second Check (`TauCetiRoadmap/LocallyAnalyticDistributions/README.md`, line 233) is the family f_n(x)=c^(−n)x_n on the finitely supported sequences, which shows that barrelledness of the source cannot be dropped, and its third Check says only that Mathlib's theorem does not apply to K^(I), not that its conclusion fails for some target.

The text that would be right: "…with target in the nonarchimedean locally convex category; its second Check shows that barrelledness of the source cannot be dropped." (If an example for the target is meant, the README would need it as a Check: on K^(I), I uncountable, the truncations x↦x|_F, F⊆I finite, into K^(I) normed by Σ|x_i| are continuous and pointwise bounded by Σ|x_i|, and not equicontinuous, since Σ|x_i| is not continuous.)

## N01 — *Barrelled spaces* and *Banach–Steinhaus for barrelled spaces* could carry the standard locator beside "derived"

Both units still give "Source: derived". The definition, the theorem and the Baire and inductive-limit examples are in Schneider's notes, §6: the definition before Proposition 6.15, Proposition 6.15 (pp. 39–40) and the Examples after Corollary 6.16 (p. 40). §0.0 already cites these notes, so the locator could be added to each source sentence.

## Previous findings

The previous review, of `e8a2a56`, had no finding (no R01); its two remarks:

- C01 — repaired: "On the barrelled space K^(I) of the second Check of *Barrelled spaces*, which does not satisfy `BarrelledSpace K`, every pointwise bounded family is equicontinuous by the lattice form". The second Check of *Barrelled spaces* (line 217) is where K^(I) is built.
- N01 — not applied: "Source: derived from the lattice and seminorm descriptions of §0.0" and "Source: derived from *Barrelled spaces*". Written again as N01 above; a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Third Check of *Banach–Steinhaus for barrelled spaces* (changed sentence): pointer | the two units' Check lists | K^(I) with every lattice open is defined in the second bullet of *Barrelled spaces*' Checks (line 217), nowhere else in §0.0 | Pass | none |
| Same Check: the mathematics | coordinate maps f_i:K^(I)→K, N=O_K; ι=∅ | pointwise bound max_i\|x_i\| (finite support); ⋂f_i^(−1)(O_K)={\|x_i\|≤1 ∀i}, a lattice, open since every lattice is; ∅ gives E | Pass | none |
| Same Check: "does not satisfy `BarrelledSpace K`" | p=Σ\|x_i\|, I uncountable | lattice L∋c_ie_i; N+1 indices with \|c_i\|≥1/N give p≥(N+1)/N>1 on L: p not continuous, yet lower semicontinuous | Pass | none |
| Second Check of the same unit (C01 refers to it) | c=p, K=ℚ_p | f_n(x)=0 for n beyond the support; \|f_n(e_n)\|=p^n with ‖e_n‖=1: bounded pointwise, not equicontinuous | Pass | none |
| Truncation family offered in C01 | K^(I), target normed by Σ\|x_i\| | each truncation has finite-dimensional range, continuous; Σ_F\|x_i\|≤Σ\|x_i\|; equicontinuity would make Σ\|x_i\| continuous, refuted above | Fails outside NACvx, as claimed | C01 |
| Description: "in five places" | LocallyAnalyticRepresentationsOfLocalGroups at this head | `PolynormableSpace.banach_steinhaus` on a general barrelled space in §0.2 (statement and *Needs:*), §0.3, §0.5 and Layer 0 Dependencies: 5; the sixth use is on a Banach space | Pass | none |
| Title: "41" | the description's own bullets | 32+2+2+5=41; table of new units 11+6+3+3+2+1+2+1+1+3+1+1=35 in 12 suppliers | Pass | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `e8a2a56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.0 *Banach–Steinhaus for barrelled spaces* (the changed Check and its unit) | no other roadmap; §0.0 units, Tau Ceti and Mathlib only | — | — | the changed sentence cites *Barrelled spaces* of this roadmap, second Check, which exists |
| §0.0 *Exactness of the compact-type completed tensor* (untouched; follows the changed line) | AdicSpacesPartII §R0.18 (*banach-completed-tensor-field-exactness*) | yes, on main, "R0.18 supporting results"; this pull request does not change that folder | yes, as in the previous review | unchanged |

- Change since `e8a2a56`: one sentence of one Check, in the README; `Suggested.lean` unchanged; no heading, layer, statement or supplier citation changed. The seeded sample (§§0.3, 1.2, 1.4, 1.5, 2.1, 2.3, 3.3, 4.1, 4.6, 4.9, 4.11, 4.12, 4.15, 4.16, 4.17) falls outside the changed passage and was not re-read.
- Changes outside the folder, against the base: none beyond the 24 roadmap folders the pull request names as its own (28 files: 24 READMEs and four `Suggested.lean` files, as the description lists them).
- Library, at the pins: Tau Ceti `TauCeti.latticeGaugeSeminorm`, `TauCeti.mem_of_latticeGauge_lt_one` (`TauCeti/Analysis/LocallyConvex/LatticeGauge/Basic.lean`); Mathlib `BarrelledSpace`, `PolynormableSpace.banach_steinhaus` (`Mathlib/Analysis/LocallyConvex/Barrelled.lean`): all present.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else.
- The pull request's text against this head: the table row for this folder (three units at the end of §0.0, the consumer's tokens kept: the consumer's README is not changed by this pull request and still carries both tokens); the note on the false equivalence (true direction, cases of agreement and the K^(I) example as a Check, all in *Barrelled spaces*); "supplied only in part" for the tensor (the unit says it makes no assertion that id⊗̂i is a homeomorphism onto its image); `strict-countable-derived-limits` still declared in CstConjectureForDaggerVarieties against this roadmap, with no unit here. One sentence is C01. The quoted description is cut after the notes for review; what follows the cut was not read.
- Overlap check: read CompactOperators, PadicFunctionalAnalysis, RestrictedPowerSeries (main) and LocallyAnalyticRepresentationsOfLocalGroups (this head); nothing shared beyond what the previous review records (lattice barrelledness, its Banach–Steinhaus and compact-type tensor exactness: owner LocallyAnalyticDistributions). The open pull request that marks the core roadmaps also changes this folder and merges cleanly with this head. No id this README cites is dropped by an open pull request, and this pull request drops none.
- Source independence: changed passages only; 1 passage compared with 1 source (Schneider's notes §6, pp. 39–40), none shared; the change adds no locator, so the largest share is unchanged; no layer added, removed or reordered, contents not compared.
- Research link: the roadmap supplies the distribution and Fredholm analysis behind p-adic L-functions and eigenvarieties (Colmez; Coleman 1997; Buzzard), and its §0.0 the functional analysis of locally analytic representation theory (Schneider–Teitelbaum; Emerton 2017), which the new units serve; this rests on the README's summary, its downstream consumers and its references.

## Not verifiable

- The part of the description after the cut of the quoted text: outside this check.

## Source issues

- none

## For the human reviewers

- none
