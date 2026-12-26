# PKG-ExtractionOfGaussianFlagsPartIII

The accepted design is written out as `packages/ExtractionOfGaussianFlagsPartIII/README.md`, `Suggested.lean`, `metadata.toml` and `sources.toml`, with one supplier addition, CATZeroSpaces §1.4, under `additions/` and in `additions.json`. The mathematics is the design's: all 17 sections, every clause, Check and worked example are kept. `design/plan.json` is unchanged; its one `gaps` entry is realised as the addition.

## Headline theorems

| Headline | Where | Status at the pins |
| --- | --- | --- |
| The power law: for a clock c at G with Port(c, V) false, Gossip(V), a G-moderate n with 1 ≤ n ≤ iterCap and a net whose n-step lazy walk fits the room, some family of flags within [0, 1], with variance not negligible at c, has res(n)·edge ≤ 100·variance (and 1.7(a): the same without dim V = 1) | 1.7 | not statable: scales and R_G, length categories, flags, nets, ports, Room and Gossip are in neither pinned library (planned in HyperfiniteLengthCategories and its Parts, SamplingFromExpandingNets, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII) |
| The charge theorem: ledgerD ≤ G, Gossip(V), NoPort(V) ⇒ every file has a charge | 1.8(b) | not statable: the same carriers, plus stacks and NoPort |
| The raw cube theorem: under the same hypotheses every file has a raw cube on a stack of V | 2.17(c) | not statable: the same carriers |
| Two-sided sampling, residue form | 2.16(a) | not statable: residue fields, residue expectations, testable types |
| Two-sided sampling, standard form | 2.16(c) | **stated**: `TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII.exists_sample_abs_sub_tsum_le` |

The module docstring of `Suggested.lean` names the four unstatable statements and the carriers each lacks. The file declares no definition.

## What the README could not support

Nothing of the design is left out. The three main headlines cannot be put in Lean at the pins, as the table says.

## Notions moved down from later roadmaps

None.

## Duplication sweep and removals

No statement had to be removed at this stage. Each object was searched in the pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c), on main, at the heads of the open roadmap pull requests (`roadmaps grep`) and in the board packages:

- **Two-sided sampling 2.16(c).** Not in Mathlib or Tau Ceti. Tau Ceti's population-sampling and de Finetti files have empirical measures but no uniform bound for finitely many bounded functions. ApproximateNashEquilibria §3.1 (main) states the one-sided form for functions with values in [0, 1], and 2.16(c) is derived from it (cited). ObstructionToMixing §4.20(a) (open) repeats the two-sign argument inline for its own suite of designs and does not state the general lemma. So this roadmap owns 2.16(c), and `## Scope and ownership` says so.
- **The averaged quadrilateral inequality for commuting permutations** (the addition). Not in Mathlib or Tau Ceti, and not on main. Three neighbours, none of which states it:
  - CATZeroSpaces §1.4 at the head of the open revision #8409 (the ArithmeticTensorProductFormulaPartV package) states the real-valued translation case on a finite abelian group: clause (iv) of the addition.
  - ContinuousRankLatticesAndFiltrationsPartII §5.1 (open) states the Enflo type-2 cube inequality for real pseudometrics with the quadrilateral inequality. Averaging it gives clause (iii) when D = d² is real-valued, but not clause (ii), and not values in an ordered field.
  - HyperfiniteLengthCategoriesPartVI's design plans a CATZeroSpaces section "Metrics with values in an ordered field". That section derives the quadrilateral inequality from CN points and does not average it.
- Everything else (Mathlib `Equiv.Perm.exists_extending_pair`, the cardinality lemmas, SamplingFromExpandingNets §2.8 for the recalled inequalities) was already cited rather than restated in the design, and stays that way. At the pin, `Equiv.sum_comp` is the additive form of `Equiv.prod_comp` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`). `Finset.expect` is in `Mathlib/Algebra/BigOperators/Expect.lean`.

## Supplier additions

- `additions/catzero-averaged-quadrilateral-commuting-permutations.md` and `.lean`: **CATZeroSpaces §1.4** *The averaged quadrilateral inequality for commuting permutations*. It goes at the end of Layer 1 ("three definitions of CAT(0)"), after `### 1.3` and before `### Examples`, as a `###` heading like the units before it.
  - **Id.** On main the layer has 1.1–1.3. The README's only other "1.4" is "Sturm, Def 1.4", a source locator, which is no reason to skip. So the next free id is 1.4.
  - **Generality.** A linearly ordered field `K`, a finite nonempty set and a symmetric `D` with the quadrilateral inequality. Clauses: (i) inverse invariance; (ii) E(gh) + E(gh⁻¹) ≤ 2E(g) + 2E(h) for commuting g, h; (iii) the case h² = 1 and the iterated form for pairwise commuting involutions; (iv) translations; (v) D = d²∘φ into a CAT(0) pseudometric space, via 1.3.
  - **Needs.** 1.3 and Mathlib `Equiv.sum_comp`, `Finset.expect`. It cites no source; its route derives everything from 1.3 and reindexing.
  - **Lean.** Two declarations go at the end of the namespace body of CATZeroSpaces' `Suggested.lean`, before its final `end`, with no new import: `averaged_quadrilateral_of_commute` (clause (ii)) and `averaged_quadrilateral_prod_le_sum` (clause (iii), as a list of pairwise commuting involutions, with `l ≠ [] ∨ ∀ x, D x x = 0`). Elaborated in a scratch copy of CATZeroSpaces' `Suggested.lean` with the two declarations appended and the old 247 lines byte-identical: 20 `declaration uses 'sorry'` warnings (18 old and 2 new), no other message.
- **Two adders of one id.** The ArithmeticTensorProductFormulaPartV package (open pull request #8409) also adds a CATZeroSpaces §1.4, the translation case. The second to merge renumbers its addition and its citations. This README cites CATZeroSpaces §1.4 only for this package's addition, in the Comparison of 1.3, in Layer 1's Dependencies, in Scope and in the supplier contract. The *Needs* line of 1.3 names it by its layer and subject: "CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality for commuting permutations)". The design's citation of the revision's §1.4 for the translation form is replaced by "ArithmeticTensorProductFormulaPartV §4.1(a) … clause (iv) of that section", which depends on neither numbering.
- `additions.json` has the one record. The plan's `gaps` entry `catzero-averaged-quadrilateral-commuting-permutations` is realised there, and no entry was removed from the plan.

## Corrections and applied review notes

- **C01 (accepting review).** The numbering convention now says that 1.3(f), 1.6(e) and 2.10(c) have constants that grow with dim V, and that 1.7(a) keeps the constants of 1.7.
- **N01 (accepting review).** The comparison of 1.8 now gives OAI26TSF §13.2.2 pp. 354–356 (Definition 13.10 on p. 354; the walk, truncation and matchings on p. 356) and §13.2.3 p. 357 (cost bounds). The comparisons of 2.13 and 2.14 now give p. 357. The References and `sources.toml` give §13.2.2 pp. 354–356 and §13.2.3 pp. 356–357. Printed running head "Finiteness of Tate–Shafarevich groups 357" read at OAI26TSF line 17785.
- **The Summary's power law.** The Summary said "no net of the room's sizes expands". It now says "no net of the port's sizes expands on V at a clock c", which is the hypothesis Port(c, V) false of 1.7, and "fits the room of c".
- **The Summary now lists two-sided sampling as a fourth headline.** It is the one headline statable at the pins.
- **The design's in-README text of the planned CATZeroSpaces section was removed.** That statement now lives in the addition. The supplier contract under `### From TauCetiRoadmap.CATZeroSpaces` states what is used of §1.4. The Mathlib bullet for `Equiv.sum_comp` and `Finset.expect`, which only the addition uses, was replaced by the carriers of the Lean statement of 2.16(c) (`PMF`, `PMF.support`, `Real.log`, `tsum`).
- **The downstream-consumers bullet "through the section added to CATZeroSpaces" was dropped.** It named consumers of CATZeroSpaces, not of this roadmap.
- **The Conventions paragraph "Formal statements"** now names `exists_sample_abs_sub_tsum_le`. Clause 2.16(c) carries the name.

## Adversarial pass

Values are computed exactly (rationals) where marked. The numeric script, a Python file in the scratch directory, ran 2310 commuting pairs.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| CATZeroSpaces §1.4(i) | S = {0, 1, 2} ⊂ ℝ, D = squared distance, σ the 3-cycle 0 ↦ 1 ↦ 2 ↦ 0 | E(σ) = (1 + 1 + 4)/3 = 2; E(σ⁻¹) = (D(0,2) + D(1,0) + D(2,1))/3 = 6/3 = 2 | equal | none |
| §1.4(ii) | 2310 random commuting pairs on 2–6 points; D = squared Euclidean distance of integer points, discrete D (0/1), squared ultrametric | every case had E(gh) + E(gh⁻¹) ≤ 2E(g) + 2E(h), minimum slack 0 (sharp). Among non-commuting pairs, 47 violated it, e.g. g = (0 1), h = (1 2) on {0, 1, 2} ⊂ ℝ: left side 2 + 2 = 4 > 8/3 | true; commutation needed | none |
| §1.4(ii), the route's six sums | general | Σ_x D(x, ghx) = \|S\|·E(gh); Σ_x D(gx, hx) = Σ_y D(y, hg⁻¹y) = \|S\|·E(hg⁻¹) = \|S\|·E(gh⁻¹) by (i), as (gh⁻¹)⁻¹ = hg⁻¹; Σ_x D(x, gx) = \|S\|·E(g); Σ_x D(gx, ghx) = Σ_x D(gx, hgx) = \|S\|·E(h), where commutation is used; Σ_x D(ghx, hx) = Σ_y D(gy, y) = \|S\|·E(g); Σ_x D(hx, x) = \|S\|·E(h) | the route is complete; commutation enters at one side only | none |
| §1.4(iii) | cube corners in ℝ³ with random scalings and a perturbed coordinate; all subsets of the three coordinate flips (k = 0, …, 3); D ≡ 1 | all subsets: E(product) ≤ Σ E(factors). Unit square: E(g) = E(h) = 1, E(gh) = 2 (equality). D ≡ 1, k = 0: E(1) = 1 > 0 | true for k ≥ 1; k = 0 needs D(x, x) = 0 | none |
| §1.4(iv) | ℤ/4 on the square's corners in cyclic order; (ℤ/2)² with the coordinate flips | ℤ/4: E(1) = 1, E(2) = 2, E(2) + E(0) = 2 ≤ 4. (ℤ/2)²: E((1,1)) = 2 = E((1,0)) + E((0,1)) | true; equality at exponent 2 | none |
| §1.4(v) | ℝ with D = (x − y)² | right side minus left side = (w − x + y − z)² ≥ 0 | true | none |
| `averaged_quadrilateral_of_commute` | elaborated type | `(g * h) x = g (h x)` in `Equiv.Perm`, matching gh = g∘h; `Finset.expect` over `Finset.univ` is \|S\|⁻¹·Σ; the `Module ℚ≥0 K` instance was found for a linearly ordered field; S empty excluded by `[Nonempty S]` (as filed; the statement is also true there, both sides 0) | agrees with (ii) | none |
| `averaged_quadrilateral_prod_le_sum` | l = [], l = [h], l = [h₁, h₂] | []: 𝔼 D(x, x) = 0 ≤ 0 when D vanishes on the diagonal, and D ≡ 1 is excluded by `hl`. [h]: E(h) ≤ E(h). [h₁, h₂]: `List.prod` = h₁ * h₂, (iii) | agrees with (iii) | none |
| 2.16(c) and `exists_sample_abs_sub_tsum_le` | b = 10, 10.5, 20, 100 with n = ⌈b⁸⌉ and \|I\| = 1, 2, ⌊e^b⌋; I empty; P a Dirac mass; P uniform on {0, 1} with f = j | 2nε² with ε = 1/(2b²) is 5000, 6077.5, 80000, 5·10⁷, against log 2 + b = 10.69, 11.19, 20.69, 100.69: the strict hypothesis of ApproximateNashEquilibria §3.1 holds. I empty: log 0 = 0 ≤ b, and a sample in the support exists (a PMF has nonempty support). Dirac: error 0. Uniform: the all-ones sample has error 1/2 > 1/b, and a balanced sample (n even, n ≥ 10⁸) has error 0. n ≥ 10⁸ > 0, so division by n is safe; tsum over a finite support is the finite sum | true; README and Lean agree (the `#check @` type matches the README clause hypothesis by hypothesis) | none |
| Summary, two-sided sampling | as 2.16(c) | "for every n ≥ b⁸ some n points" is 2.16(c)'s quantifier order | agrees | none |
| Summary, power law | the hypotheses of 1.7 and 1.7(a) | Port(c, V) false ↔ "no net of the port's sizes expands on V at c"; Room(c, I, Seeds_n(J)) ↔ "lazy walk fits the room of c"; dim V = 1 is not needed, by 1.7(a) | the design's "room's sizes" was imprecise | fixed |
| Conventions, C01 sentence | dim V = 4 in 1.7(a) | ε = W/(5000·5·N) gives 2(1 + 4)·ε·21N = 84W/10000 and 6N(1 + 4)ε = 12W/10000, the numbers of 1.7; 1.3(f) at dim V = 4 has (1 + 4)ε = 5ε against 2ε | 1.7(a) has the constants of 1.7, as the sentence now says | fixed |
| 1.8, 2.13, 2.14 comparisons (pages) | OAI26TSF lines 17742, 17799, 17823, 17834 against the page markers 17734 (p. 356) and 17784 (p. 357) | walk, truncation, matchings on p. 356; cost bounds, telescoping, refresh lower bound on p. 357 | pages corrected | fixed |
| 1.3 *Needs* (CATZeroSpaces Layer 1, the addition's section) and Comparison (CATZeroSpaces §1.4(iii)) | 1.3(c), third claim | the h² = 1 case is clause (iii); the route of 1.3 repeats the argument with quadGap ≥ 0 | consistent | none |

The rest of the README is the accepted design's text, unchanged apart from the lines above. Its statements were recomputed in the design's and the accepting review's adversarial tables (all 17 sections), and no line of them changed here.

## Binder check

`#check @TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII.exists_sample_abs_sub_tsum_le` was run in a scratch copy, and its elaborated type was compared with the README's 2.16(c): `[Fintype I]`, `(P : PMF J)`, `P.support.Finite`, `10 ≤ b`, the bound on the support, `Real.log ↑(Fintype.card I) ≤ b`, `b ^ 8 ≤ ↑n`, and the conclusion `∃ x : Fin n → J, (∀ k, x k ∈ P.support) ∧ ∀ i, |(∑ k, f i (x k)) / ↑n - ∑' j, (P j).toReal * f i j| ≤ 1 / b`. Nothing changed: the file has no `variable` block. The two addition declarations have every binder in their own signatures, and CATZeroSpaces' `Suggested.lean` has no `variable` command.

## Elaboration

`lake env lean` on `packages/ExtractionOfGaussianFlagsPartIII/Suggested.lean`, run from the content checkout: exactly **1** warning, `declaration uses 'sorry'` (line 51), no error and no other message. `#min_imports` in the scratch copy reported "Imports are minimal" for the header `public import Mathlib.Analysis.SpecialFunctions.Log.Basic` and `public import Mathlib.Probability.ProbabilityMassFunction.Basic`. The file's first line is `module`.

The addition, elaborated inside a scratch copy of CATZeroSpaces' `Suggested.lean`: 20 `declaration uses 'sorry'` warnings (18 from the existing file and 2 new), no other message.

## Dependency check

```text
depcheck: 154 roadmaps, 798 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against c706ac4e1f0d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The earlier run gave one line, `UNRESOLVED: TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/README.md:107: CATZeroSpaces §1.4: mentioned in the README, never defined`. The section check reads CATZeroSpaces on main and applies no addition, so the id of the section this package adds cannot resolve on a *Needs* line before the worker applies the unit. Repair, the only change of this round: the *Needs* line of 1.3 now cites "CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality for commuting permutations)". This is the layer form the board's other packages with additions use for the same reason. The exact id CATZeroSpaces §1.4 stays in the Comparison of 1.3, in Layer 1's Dependencies, in Scope and in the supplier contract, as `additions.json` requires. The dependency check above was run again after the change.

I also tested writing the sections of HyperfiniteLengthCategories and its Parts directly on the *Needs* lines. That gives one UNRESOLVED line per citation, because those suppliers are board designs, neither on main nor in an open pull request. So the README keeps the accepted design's form: each *Needs* line names those roadmaps in a closing clause, and the Dependencies paragraph of its layer lists the signed sections, section by section.

`roadmaps resolve` lists the same seven leads the worker found (HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII: "no roadmap … on main or in an open pull request") and no Lean name found nowhere. Each was checked against the supplier's design on the board:

- HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.13 and 5.14 exist with the cited subjects.
- HyperfiniteLengthCategoriesPartVI §3.10 has the distance d of flags as that of fine points; §4.11(b) has d(pi x, pi y)² = Σ d(x_i, y_i)²; §4.13(a)–(e) has the pseudometric, mid with the CN inequality and the two-pair bound, quadGap ≥ 0 with the midpoint bound, Rect, and the tapes.
- ExtractionOfGaussianFlags: the Conventions have ledgerD = QS_510000000 and iterCap = Slack_680000000; §2.4(b) is the closure of stacks under W^J; §2.5(c) is the absence of a port.
- ExtractionOfGaussianFlagsPartII §1.2(d) is propagation, with the hypotheses quoted in the contract; §4.15(c)–(d) are Gossip and its proof for stacks of an equipped object.
- SamplingFromExpandingNets, read at the head of #9158: §§1.1, 1.2(a)–(b), 1.6(a)–(c) and 2.8 (display, (a), (c), (d)) as cited.
- ApproximateNashEquilibria §3.1 (main): the strict log|J| < 2kε², the support condition and the one-sided bound.

## Ownership and overlap

- `scratch/overlaps.md` lists one item: CATZeroSpaces §1.4, which only the open revision #8409 defines at its head. It is handled as above. This README now cites §1.4 only as its own addition, which is the two-adders situation; it no longer cites the revision's numbering.
- No open pull request changes this roadmap or drops an id it cites.
- The closest roadmaps, by vocabulary, are SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, ObstructionToMixing, MetricPoincareInequalities and GlobalAndLocalRegisters. Their scopes were compared with this one in the design rounds. Clocks, nets, ports and decks are owned by SamplingFromExpandingNets and cited. Midpoint rounds and Jensen along walks are compared, not applied. ObstructionToMixing applies ApproximateNashEquilibria §3.1 for its own suite and owns no general two-sided lemma.
- No declaration of `Suggested.lean` takes the fully qualified name of a declaration of a readable roadmap.

## Sources

- `sources.toml`: the OAI26TSF locator now reads §13.2.2 (pp. 354–356) and §13.2.3 (pp. 356–357), and the version note says which statements are on pp. 356 and 357. No new source was cited, and no `needs-references.toml` was written.
- The roadmap is written from a machine-written formal library and its manuscript (OAI26lib, OAI26TSF), and these two are the only entries of `## References`. Classical facts are cited to the roadmaps that state them with their own literature: the k-uniform sampling theorem to ApproximateNashEquilibria §3.1, which cites Lipton and Young; the CN and quadrilateral inequalities to CATZeroSpaces §§1.1 and 1.3 and HyperfiniteLengthCategoriesPartVI §4.13; Poincaré inequalities and Jensen along walks to MetricPoincareInequalities, compared.
- The statements I take to be new with the collection are bit matrices with their room, files and the mixed generator, charges and the charge theorem, the power law in its witness form with midpoint errors, padding by a dummy matrix, runs over masks of columns, stability, roads, bills and fares with the drift, the signal, shapes, prints, raw cubes and the raw cube theorem, and every constant.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary, Scope and ownership | reworded |
| What the statuses mean | Conventions (Statuses and sources); Status lines | reworded |
| Owned elsewhere; notation | Conventions (The suppliers' sections, Notation); Exact supplier contracts | reworded; supplier ids at the ids of their layers |
| Conventions (e, E_X, D, Γ, sizes) | Conventions (Energies, Sizes) | same; steps renamed ℓ |
| §1 Sizes and the room of a clock | 1.1 | same (Route_n renamed Seeds_n) |
| §2 The witness of a failed port | 1.2 | same |
| §3 Energies along permutations | 1.3, with 1.3(f) added; the general addition is CATZeroSpaces §1.4 | (a), (b) first claims cited: SamplingFromExpandingNets §2.8; rest same; the general addition moved to CATZeroSpaces §1.4 (`additions/`) with all of its filed clauses |
| §4 Flips and grains | 1.4 | same (single, grain renamed cflip, pflip) |
| §5 Draws and the lazy walk | 1.5 | same (walk renamed right walk) |
| §6 Trails | 1.6, with 1.6(e) added | same (trail renamed smoothing) |
| §7 The power law | 1.7, with 1.7(a) added | same |
| §8 Files and the charge | 1.8 | same (Difference as Comparison, pages corrected) |
| Layer 2 preamble (φ, δ, μ) | Conventions (Sizes) | same |
| §9 Padding | 2.9 | same |
| §10 Mean squares and padding costs | 2.10, with 2.10(c) added | the two opening inequalities cited: SamplingFromExpandingNets §2.8(a); rest same |
| §11 The board and good runs | 2.11 | same (span, Pair renamed Col[a, b), Lengths) |
| §12 Stability | 2.12 | same |
| §13 Roads and drift | 2.13 | same (weight, toll renamed pot, fare) |
| §14 The signal | 2.14 | same |
| §15 Moving blocks | 2.15 | corrected: F02. Filed (b) and (c) had no run in scope; carried with "Y good for (f, X, r), and in (b) j ∈ Time and a stream w" |
| §16 Freezing on a stack | 2.16, with the standard form as 2.16(c) | same; standard form as a clause, stated in `Suggested.lean` |
| §17 Prints and the raw cube | 2.17 | same |
| Why it matters (end goal) | Summary, first paragraph; Downstream consumers | reworded |
| Known sources | References, `sources.toml` | same (printed pages for build/main.tex lines) |

The repair of the section check touches only §3. Its row stands: the *Needs* line of 1.3 now names the addition as CATZeroSpaces Layer 1 with its subject, and §1.4 is cited by id in the rest of the README.

## Beyond the filed text

- The clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) state the dim V = 1 results for every object. 2.16(c) states the standard form as a clause.
- The Conventions: numbering, sizes with (S1)–(S3), the direction witnesses, and the renamings of homonyms.
- All Checks, except the one filed Check of 1.4.
- The comparisons of 1.2 and 1.5 with SamplingFromExpandingNets.
- The fourth Summary headline (two-sided sampling).
- In the addition, the Checks and the Lean form of (ii) and (iii). The list form of (iii) states the filed iterated claim.

## Doubts about the filed text

- **§3 Needs.** The filed *Needs* of §3 cites CATZeroSpaces §1.3 with the general addition, while the filed routes of §3(c)–(d) prove the flag forms directly. Residue averages over hyperfinite types are not finite averages, so the addition does not apply word for word. The citation is carried: on the *Needs* line of 1.3 as CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality for commuting permutations), and as CATZeroSpaces §1.4 in the Comparison, Layer 1's Dependencies, Scope and the contract. The Comparison says the route repeats the argument.
- **Plain renumberings** (from the design, kept): the filed "HLC-III §§15–17" is HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 and 4.15–4.17. The filed "ArithmeticTensorProductFormulaPartV §4" is its §4.1(a). The filed MetricPoincareInequalities §§5(b), 6(b), 7(a), 9(c)(iv) are its §§2.5(b), 2.6(b), 2.7(a), 3.9(c)(iv). The filed SamplingFromExpandingNets §§1, 2, 6, 8, 9 are its §§1.1, 1.2, 1.6, 2.8, 2.9. The family's short references to HyperfiniteLengthCategoriesPartII and to ExtractionOfGaussianFlags and its Part II are cited at the ids of their layers (Conventions).
- **The filed "written there as an addition to CATZeroSpaces §1.3".** At the head of #8409, ArithmeticTensorProductFormulaPartV adds its translation case to CATZeroSpaces as §1.4. This package's addition also takes §1.4 on main, so the README cites the translation case through ArithmeticTensorProductFormulaPartV §4.1(a) and clause (iv) of the addition.
- No filed statement was found false.

## Suspicious text

None found in the inputs read.
