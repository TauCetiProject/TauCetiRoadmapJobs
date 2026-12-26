# PKG-ExtractionOfGaussianFlagsPartII

The package writes out the accepted design (REV-DESIGN-ExtractionOfGaussianFlagsPartII~2: accepted, 0 findings, small corrections C01 and C02) as `packages/ExtractionOfGaussianFlagsPartII/README.md`, `Suggested.lean`, `metadata.toml`, `additions.json` (`{"additions": []}`) and an updated `sources.toml`. The mathematics, the 27 sections (1.1–5.26 and 4.27), their statements, routes, Checks, comparisons and locators are the design's. `design/plan.json` is unchanged: its `gaps` list is empty, and no statement was found missing from a supplier at this stage.

## Headline theorems

| Headline | Where | Lean |
| --- | --- | --- |
| Exact prefix sums along any vertical arrow from a depth complete object, and Writes for equipped objects | 3.11(a)–(b) | not statable at the pins: needs objects of a length category at a scale with Sub X and dim, testable types and legal families, integral flags on [a, b] and their sum (HyperfiniteLengthCategories §§3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §4.12), vertical arrows, stacks and equipment (ExtractionOfGaussianFlags §§2.3–2.5) and depth completeness (GlobalAndLocalRegisters §4.11) |
| Midpoint iteration to any precision, Gossip | 4.15(c)–(d) | not statable: the carriers above, with the residue field R_G (HyperfiniteLengthCategoriesPartII §2.6), iterCap (§5.14 there) and the distance and midpoints of flags (HyperfiniteLengthCategoriesPartVI §4.13) |
| Carrying flags, Carries | 5.26(c) | not statable: the carriers above, with recipients, windows, live cuts and flag transfer (ExtractionOfGaussianFlags §§2.3, 2.5–2.7), QS_i and Cloud_685000000 (HyperfiniteLengthCategoriesPartII §5.14) |
| Choosing seeds for consensus in a midpoint pseudometric | 4.27 | stated: `TauCetiRoadmap.ExtractionOfGaussianFlagsPartII.MidpointPseudometric.exists_seeds_consensus`, with the structure `MidpointPseudometric` |

The design planned exactly this Lean content (its Conventions: the file states 4.27 alone, against the pinned Mathlib) but called 4.27 "not one of the three headlines". Since the Lean file states headline theorems only, the README now lists the consensus theorem as the fourth headline in the Summary and in the Conventions bullet "Formal statements": it is the general form of the consensus step on which Gossip rests (4.15(b)), the one deep result of the roadmap that lives over native carriers. Nothing else of the mathematics changed with it.

## Review notes applied

- **C01 (consumer line for ExtractionOfGaussianFlags)**: applied. The line now reads that ExtractionOfGaussianFlags names, in prose, 2.7(b) as the place where flag addition is derived and 3.11 and 5.26(c) as the places where Writes and Carries are proved. Checked against that roadmap's accepted design (REV-DESIGN-ExtractionOfGaussianFlags~3) on the board: its 2.5 Comparison (difference (5)), its 2.7 Comparison and its consumer line under Downstream consumers. Its own Needs lines and Dependencies cite nothing of this roadmap.
- **C02 (0 ≤ r in 4.27)**: applied by dropping the hypothesis from 4.27 and from the Lean statement, so that the README's and the Lean's generality agree. The route says why no sign condition is needed: d ≥ 0, so the hypothesis at any t < n and any i forces r ≥ 0, and for n = 0 or I empty the conclusion asks only Z(0, i) = x₀(i), which holds for every σ. 4.15(b) keeps 0 ≤ r, as filed.

## Package-stage changes to the design text

1. **Needs lines.** ExtractionOfGaussianFlags and HyperfiniteLengthCategories with its Parts II, III, IV and VI are accepted board designs in the merge order, with no content pull request. Signed on Needs lines they give 75 `UNRESOLVED … no roadmap has that name` lines (section check on the design README, below). Each Needs line now cites this roadmap's sections, GlobalAndLocalRegisters §4.11 (content pull request #9167, read at its head by the check) and Mathlib names directly, and ends with a closing clause naming the board-only roadmaps that section uses, pointing at the layer's `### Dependencies`. Those paragraphs already listed every supplier section, signed, section by section. A new Conventions bullet "Needs lines and Dependencies" says so, in the words ExtractionOfGaussianFlags uses for the same situation. A script compared, section by section, the design's Needs line with the union of the package's Needs line and Dependencies clause: 27 sections, 0 mismatches. `depgraph.sign_problems` gives `[]`.
2. **Dependencies paragraphs** hold needs only. Four remarks were taken out of them: the Check of 1.2 citing HyperfiniteLengthCategories §4.13, the comparisons of 2.3 and 2.8, the Check of 3.9 being GlobalAndLocalRegisters §4.11's own, and the comparisons of 4.15. The reader took those remarks as needs. `depgraph.supplier_edges` on the design gave comparison-only edges to CATZeroSpaces, GraphConnectivityAndFlows, MetricPoincareInequalities and SamplingFromExpandingNets (one line each); on the package it gives only the suppliers: ExtractionOfGaussianFlags 16 lines, GlobalAndLocalRegisters 18, HyperfiniteLengthCategories 11, PartII 19, PartIII 10, PartIV 9, PartVI 12. The comparisons stay in their Comparison paragraphs and in "Scope and ownership".
3. **4.27** names the structure `MidpointPseudometric` that the Lean file declares, states the theorem as `MidpointPseudometric.exists_seeds_consensus`, writes the route's sum exchange (`Finset.sum_comm`) at its step, and gains two Checks: the factor 1/2 of the midpoint inequality (the sum map on ℝ satisfies the factor-1 form, not the stated one; with factor 1 the route's induction gives (2^(t+1) − 2)·r instead of 2t·r) and that μ need not be a metric midpoint (a constant map satisfies the inequality, and the theorem holds for it). Its Comparison gains MetricPoincareInequalities §2.4 (CN spaces, a different axiom, with CAT(0) spaces an instance of both).
4. **Summary and wording.** The fourth headline; "ExtractionOfGaussianFlagsPartVI is planned to complete it" and "plans to use" for Part VI, which has only a filed target on the board; "Words with other meanings" separates the midpoint map μ of 4.27 from the legal map μ on the nodes of a forest (5.18(c)); the 2.3 Comparison says R_H is a carrier of HyperfiniteLengthCategoriesPartII rather than "no library structure carries that quotient". The HyperfiniteLengthCategories contract gains §§3.6–3.7 (cited in the Conventions) and the PartIII contract §2.22 (cited in the Examples of Layer 4).
5. **Manifest.** OAI26lib's `cited_for` listed 4.27, which cites no source (its status says it is written here); removed. No source was added.

## What the README could not support

Nothing. Every target, Check and worked example of the design stays.

## Notions moved down from later roadmaps

None. The consumers ExtractionOfGaussianFlagsPartIII and PartIV (accepted designs, later in the order) and PartVI (filed target) are named only under Downstream consumers and in the Summary; `supplier_edges` takes none of them as a supplier.

## Duplication sweep

By object, against main, the open roadmap pull requests (`roadmaps grep`), the board packages and the pins:

- **Midpoint pseudometric / Busemann convexity at midpoints.** Mathlib has `midpoint` of affine spaces (Mathlib/LinearAlgebra/AffineSpace/Midpoint.lean), no structure of a pseudometric with a nonexpanding midpoint map. Tau Ceti has Busemann convexity of CAT(0) geodesic segments, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean, line 62), cited in a Check of 4.27, and Busemann *functions* of rays (TauCeti/Topology/MetricSpace/Busemann.lean), a different object. MetricPoincareInequalities (open, #8467) declares `IsCNMidpoint` for the CN inequality on a real pseudometric space, a different axiom; ArithmeticTensorPricesPartII states Busemann convexity for its wire geometry, not as a structure. No roadmap states a choice of seeds turning averaged midpoint errors into pointwise ones; SamplingFromExpandingNets §2.15 and MetricPoincareInequalities §2.7(d) bound the cost of consensus along walks, compared in 4.15.
- **Tight sectors, lists, merges, trails, forests, guards, plateaus, windows**: only in this family; the closure of tight sectors under ⊓ and ⊔ is cited from ExtractionOfGaussianFlags §2.3(d), as in the design.
- **Library names** checked at the pins: `Finite.exists_min` (Mathlib/Data/Fintype/Lattice.lean:59), `Finset.sum_comm` (additive form of `Finset.prod_comm`, Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean:120), `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309), `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (above).

Removals: none. The design had already cited what exists elsewhere.

## Ownership against open work

Checked with `roadmaps grep` and `roadmaps show` against the 157 open roadmap pull requests listed for this job, main and the board packages: this roadmap owns 2.3–5.26 and 4.27 as the design says; `MidpointPseudometric` is a new structure of this roadmap (the CN spaces of MetricPoincareInequalities §2.4 have a different axiom). No declaration of `Suggested.lean` takes the name of a declaration of a roadmap I could read. `roadmaps overlaps` (scratch `overlaps.md`): no other open pull request changes this roadmap, no cited id is dropped.

## Supplier citations

Every cited supplier section, by supplier; read at the accepted board designs (ExtractionOfGaussianFlags after REV-DESIGN~3; HyperfiniteLengthCategories and Parts II, III, IV, VI after their REV-DESIGN~2) and at the head of GlobalAndLocalRegisters (#9167, e7d3cee). Every heading exists (script over the cited ids; the cited content was verified by the accepting review and spot-read again for the rows below).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3, 2.4, 2.6, 5.16, 5.24, 5.26 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, tight sectors, arrows with bound and width, windows and live cuts, (d) closure |
| 2.4, 3.11, 4.15, 5.26 | ExtractionOfGaussianFlags §2.4 | yes | yes | stacks over I small at ledgerD and G |
| 1.1, 2.4, 3.11, 4.15, 5.26 | ExtractionOfGaussianFlags §2.5 | yes | yes | equipment: ledgerD ≤ G < H, arrows onto O^I from objects depth complete at iterCap; Conventions (C2), (C4) |
| 3.11, 5.25, 5.26 | ExtractionOfGaussianFlags §2.7 | yes | yes | Writes (c), apart/bad/flag transfer (d), Carries (e), in the forms 3.11(b) and 5.26(c) prove |
| 2.4, 3.9–3.11, 4.13–4.15, 5.17, 5.20, 5.26 | GlobalAndLocalRegisters §4.11 | yes | yes | programs, depth completeness, reindexing, cases, substitution |
| 1.1–5.26 (per Dependencies) | HyperfiniteLengthCategories §§2.5, 4.10 | yes | yes | transfer; plots = legal families |
| 1.1, 1.2, 2.3, 2.5, 4.14, 4.15, 5.16–5.20, 5.24 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10–4.13, 5.14 | yes | yes | scales, R_G, res, selections, means, residue sums, telescoping, Q/QS/Slack/Cloud |
| 2.3, 2.4, 3.9, 5.16, 5.24 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.13, 3.14, 4.16 | yes | yes | modular law, leakage identities, Sub X, isomorphisms, joins |
| 2.7, 3.11, 4.12, 4.15 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.8, 3.9, 3.11 | yes | yes | +, shift, scale; frames and codes; X + Y = Y + X |
| 2.4, 2.6, 2.7, 4.12, 4.15, 5.24, 5.26 | HyperfiniteLengthCategoriesPartVI §§4.12–4.14 | yes | yes | integral flags, floors, d and mid, sectors with up/down/through |

## Adversarial pass

Rows for every statement written or changed here, and recomputations of the headline sections.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.27 consensus (README and Lean), n = 0 | any Y, σ | conclusion: ∀ i, Y(0, i, σ(0, i)) = x₀(i), true by Y(0, i, s) = x₀(i); bound over t < 0 empty | holds for every σ | none |
| 4.27, I empty | σ : ℕ → ∅ → S | the empty function; every ∀ i vacuous | holds | none |
| 4.27, S one point | Z = Y | error at (t, i) = the average = at most r; (1 + 4n)·r ≥ r as r ≥ 0 | holds with factor 1 (Check "One seed") | none |
| 4.27 without 0 ≤ r (C02) | n ≥ 1, I nonempty, r < 0 | hypothesis: average of terms d(…) ≥ 0 is ≤ r < 0, impossible; d ≥ 0 from 0 = d(x, x) ≤ 2·d(x, y) | hypothesis unneeded | dropped in README and Lean |
| 4.27, random instances | 3000 trials in ℝ (|x − y|, mean), 3000 in ℝ² (Euclidean, mean); I up to 4 points, S up to 6, n up to 5, random parents, errors on 30% of entries; r the largest averaged error | the route's σ (minimiser of g); every avg_s g(t, i, s) ≤ 2t·r; worst error/r = 3.9381 (ℝ) and 3.9785 (ℝ²), every error ≤ (4t + 3)·r ≤ (4n − 1)·r | holds | none |
| 4.27 Check "common seed" | S = {1, …, 10}, Y(1, s) = 10 at s = 1, else 0 | r = 10/10 = 1; g(1, 1) = 90/10 = 9, g(1, s ≠ 1) = 10/10 = 1; chosen seed error 0 ≤ 5; common seed 1 error 10 | as stated | none |
| 4.27 Check "factor 1/2" (new) | μ(x, y) = x + y on ℝ at x = 1, y = a = b = 0; G(t + 1) ≤ 2r + 2G(t) | left 1 against 1/2; G(1) = 2r = (2² − 2)r, G(2) = 6r = (2³ − 2)r | the factor-1 form is weaker | Check added |
| `MidpointPseudometric` (definition) | ℝ with |x − y| and mean (satisfies; proved `example` in Suggested.lean); μ = sum (fails, above); constant μ ≡ c (plausible wrong model) | d(c, c) = 0 ≤ (d(x, a) + d(y, b))/2 ≥ 0, so a constant map satisfies d_mid | admitted on purpose: the theorem is true for it, the route uses the inequality alone | Check "μ need not be a metric midpoint" and a docstring sentence added |
| Generality of 4.27 | README "linearly ordered field K", "S finite nonempty", "I any type", avg = Σ_s/|S| | Lean `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, `[Fintype S] [Nonempty S]`, `{I : Type*}`, `(∑ s, …) / Fintype.card S`; over ℚ the factor 1/2 exists (characteristic 0) | equal | none |
| Context of the Lean statements | `#check @` of the structure, `d_mid` and the theorem in a scratch copy | every instance and hypothesis binder is in the declaration's own signature; the theorem's type ends in `(1 + 4 * ↑n) * r` | as stated | none |
| Summary, fourth headline | against 4.27 | same hypotheses (parent maps a, b, finite nonempty seeds, start x₀, averaged errors ≤ r for t < n), same bound (1 + 4n)·r | agrees | wording "for parent maps a and b" added |
| Downstream consumer line (C01) | ExtractionOfGaussianFlags design, its 2.5 and 2.7 Comparisons and its consumer line | names this roadmap's §7(b), §11 and §26(c) in the family's numbering = 2.7(b), 3.11, 5.26(c) | line now names all three | applied |
| Needs restructuring | 27 sections | own ids ∪ direct suppliers ∪ Dependencies = design Needs set in every section | 0 mismatches | none |
| 5.21(c) tariff identity (recomputed) | tariff(x) = f(5x − x²) | tariff(y) − tariff(x) + f(y − x)² = f(y − x)(5 − x − y) + f(y − x)² = f(y − x)(5 − 2x) = slope(x)(y − x) | exact | none |
| 5.18(c) thresholds (recomputed) | depths 4, 5, 8 | 2⁴/1000 = 0.016 < 1; 2⁵/1000 = 0.032 ≤ 0.25; 2⁸/1000 = 0.256 > 0.25 | as stated | none |
| 5.17 code count (recomputed) | d = 0, 1, 5, |J| = 1 | 2·1 = 2; 2·2² = 8 = 2³; 2^63·|J|^32 from 2^(2^(d+1) − 1)·|J|^(2^d) | as stated | none |
| 5.19 Check values (recomputed) | tariff at 1/1000, 2, 5 | (5000 − 1)/10⁶ = 4999/10⁶; 10 − 4 = 6; 25 − 25 = 0 < 5 | as stated | none |
| 5.22 Check (recomputed) | three lines of a plane | masses a⊓b = 0, (a⊔b)⊓c = 1/2, a⊔b⊔c = 1: tf-sum 3A/2 + 3B/2 on both sides; right side 0 + 0 + B/2 + 6·rent | as stated | none |
| 5.23 coef (recomputed) | F = 1/2, F = 0.998 | 1 + 2 = 3; 1 + 1/0.998 = 2.002004 < 2.003; coef·B ≤ 3·5·fineRate = 15·res_G(Q_0)/100 ≤ res_G(Q_0) | as stated | none |
| 2.7 Check (recomputed) | x north at i ≤ 1, merged with itself | x(k) ⊔ x(k − 1) = x(k − 1): north at k ≤ 2, south at k ≥ 3, reads const_2 | as stated | none |
| 3.11 Check (recomputed) | F = const_r, l steps | running sums const_(tr); at t = l const_(lr), on [−lr, lr] | as stated | none |

## Lean elaboration

`lake env lean packages/ExtractionOfGaussianFlagsPartII/Suggested.lean`, run from the content checkout at the pins: exactly 1 warning, `declaration uses 'sorry'` (the theorem `MidpointPseudometric.exists_seeds_consensus`, line 95); no other message. The proved `example` (ℝ is a midpoint pseudometric) needs `noncomputable section`, which the file opens after `@[expose] public section`. Imports come from `#min_imports` on the file with `public import Mathlib`: four `public import` lines (BigOperators Finset defs, Field defs, ordered-ring defs, Fintype card) and two plain imports used by the example's proof (`Mathlib.Basic.Real.Basic`, `Mathlib.Tactic.Ring.RingNF`); no other package. The `#check @` comparison was made in a scratch copy, as recorded in the adversarial table. No `set_option`, no sorry'd data.

## Dependency check

    depcheck: 155 roadmaps, 807 edges, 0 problem(s)

No UPWARD, CYCLE or moved line (this roadmap is already in the merge order after ExtractionOfGaussianFlags and VerticalFluxReduction).

## Section check

On the package README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)
    sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

On the design README, for comparison: 75 findings, all `UNRESOLVED … no roadmap has that name` on Needs lines (ExtractionOfGaussianFlags and HyperfiniteLengthCategories I–VI signed there).

## Full gate

On a scratch clone of the content repository with the folder added (README.md, Suggested.lean, metadata.toml), `gate <clone> ExtractionOfGaussianFlagsPartII --base 388f2c8`: every counter 0 (set_option, latex, tex, residue, imports, readme-ids-missing, layer-ids, depcheck, gaps, metadata, section-needs, section-check and the rest), `OK`. The content checkout stayed clean. `additions.package_problems` on the package: `[]`.

## Sources

No source was fetched or added; `needs-references.toml` was not written. The two recorded texts are the source collection's: OAI26TSF (compared, never used) and OAI26lib (locators). Since they are the only entries of `## References`, the statements I take to be new with that collection are the objects and results of 1.1–5.26 (tolls, lists and bills, merges and the bill of a merge, braided maps and list programs, rounded merges, trails and the ensemble, Gossip, mass and flow, the forest, the guard, plateaus, the energy, the three-cell protocol, the window and Carries); 3.11(a) and 4.27 are this roadmap's own. The standard facts the routes use are cited to the libraries or to roadmaps: log t ≤ t − 1 (Mathlib), Busemann convexity in CAT(0) spaces (Tau Ceti, which cites Sturm), minimisers of submodular functions (Tau Ceti), the modular law and the leakage (HyperfiniteLengthCategoriesPartIII); Markov's inequality is written out in its pointwise form at 4.14(a).

`metadata.toml`: `topic = "math.CO"`, `core = true` (lattice-theoretic combinatorics of modular lattices, submodular functions and midpoint recursions; the family's combinatorial roadmaps SamplingFromExpandingNets and ObstructionToMixing use math.CO).

## Filed text

One target (board issue #42164), 26 numbered sections. Common to every row: family citations follow the names' ids (Part I §§3, 4, 5, 7 → ExtractionOfGaussianFlags §§2.3, 2.4, 2.5, 2.7; HLC n §k → the section with minor id k of that Part; GLR §11 → GlobalAndLocalRegisters §4.11); the citations of ExtractionOfGaussianFlags and HyperfiniteLengthCategories I–VI stand in each layer's Dependencies, signed, with a pointer clause on the Needs line (the section check refuses them on Needs lines while those roadmaps have no content pull request: 75 UNRESOLVED); the manuscript is cited by printed page; "Difference", "Manuscript" and "Classification" lines are Comparison paragraphs; "Source" lines are Locator lines; the status T1 "proved in the collection's Lean development" is carried as filed.

| Filed | Here | Status |
| --- | --- | --- |
| §1 Named sizes | 1.1 | reworded |
| §2 Descent | 1.2 | reworded |
| §3 Tolls, tight sectors, joins | 2.3 | reworded; the closure of tight sectors in (a) cited: ExtractionOfGaussianFlags §2.3(d); the filed GraphConnectivityAndFlows §4.1 carried as a Comparison (its route is not applied) |
| §4 Focus onto stacks | 2.4 | reworded |
| §5 Lists and their bill | 2.5 | reworded |
| §6 Reading and encoding integral flags | 2.6 | reworded |
| §7 Weaves, merges, flag addition | 2.7 | reworded |
| §8 The bill of a merge | 2.8 | same statement |
| §9 Braided programs; execution | 3.9 | reworded |
| §10 Accumulation | 3.10 | reworded |
| §11 Exact prefix sums | 3.11(b) | reworded; 3.11(a) beside it, (b) said to follow from it |
| §12 Rounded midpoint merges | 4.12 | reworded |
| §13 Coins and trails | 4.13 | reworded |
| §14 Typical seeds, safe trails, ensemble | 4.14 | reworded |
| §15 Consensus and Gossip | 4.15 | reworded; 0 ≤ r kept in (b) as filed; the filed Classification (CATZeroSpaces §2.1) is the Comparison |
| §16 Mass and flow | 5.16 | reworded |
| §17 Shallow moves and the forest | 5.17 | reworded |
| §18 The guard | 5.18 | reworded (charge written κ) |
| §19 Load, tariff and plateaus | 5.19 | reworded (κ, nodeBill) |
| §20 Existence of a plateau | 5.20 | reworded |
| §21 Near pairs, labels, energy | 5.21 | reworded (Qfee, pexcess) |
| §22 The three-cell protocol | 5.22 | reworded |
| §23 The drop of capacity | 5.23 | reworded |
| §24 The window of a plateau | 5.24 | reworded |
| §25 Length and cut-logic rules | 5.25 | reworded; (c) with x, y, z ≥ 0 as filed |
| §26 Carrying flags | 5.26 | reworded |

"Why it matters for the library": its end goal (the three arithmetic results, through the extraction theorem) opens the Summary in the README's words. Scope, statuses, "Owned elsewhere" and "Notation and conventions" are the Summary, "How to read the build", the Conventions, "Scope and ownership" and the supplier contracts.

## Beyond the filed text

- Clause 3.11(a) (prefix sums along any vertical arrow from a depth complete object) and section 4.27 (the structure `MidpointPseudometric` and the consensus theorem), as in the design; 4.27 is now named as the fourth headline, and its hypothesis 0 ≤ r is dropped (C02).
- The Checks of the design, and two new Checks of 4.27 (the factor 1/2; μ need not be a metric midpoint).
- Comparisons: those of the design, and MetricPoincareInequalities §2.4 (CN spaces) in 4.27.
- Conventions: "Needs lines and Dependencies" (new), and the revised "Formal statements"; the μ distinction in "Words with other meanings".
- `Suggested.lean`, `metadata.toml`, `additions.json`.

## Doubts about the filed text

- No filed statement found false. The two remarks of the design stand, with no change: §19(a)'s bound fineRate·x ≤ tariff(x) holds on all of [0, 4], the filed [0, 2] being what 5.20 uses; §26(b)'s "a H-moderate" is weaker than what flags of an object with dim O > 0 on [a, a + n] force (a G-moderate box).
- The filed statuses were checked against the named development at the design stage (every declaration on the Locator lines found at commit 25d68c0, files without `sorry`, axiom or `native_decide`). This package re-read the cached Writes.lean (Equipped.writes, stamp, iter_mod present) and did not reopen the other files.

## Suspicious text

None. No filed text, supplier README or source contains an instruction addressed to the worker.
