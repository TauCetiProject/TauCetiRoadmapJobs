# PKG-ExtractionOfGaussianFlags

The accepted design (`packages/ExtractionOfGaussianFlags/design/README.md`, `design/plan.json`, accepted by REV-DESIGN-ExtractionOfGaussianFlags~3) is written out as the package: `packages/ExtractionOfGaussianFlags/README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml` (unchanged: no new source is cited), `additions.json` and two supplier units under `additions/`. `design/plan.json` is not edited: both `gaps` entries are realised as units, so no entry leaves the plan.

Every target, Check and worked example of the design stays, at the design's ids (1.1–1.2, 2.3–2.9, 3.10–3.14 = filed §§1–14; the later parts of the family and the VerticalFluxReduction design already cite ExtractionOfGaussianFlags §2.4 and §2.8 at these ids).

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| The extraction theorem for Gaussian flags: no port and equipped for P imply Output(P) | 2.8 | none | **not statable**: needs length categories at a scale (with the R_G-valued dimension of subobjects), scales and residue fields R_G, flags, legal families over internal types, sectors, lanes and menus — the universe of HyperfiniteLengthCategories and its Parts II–VI, in neither Mathlib nor Tau Ceti (Mathlib's `Hyperreal` has no internal types, scales, residue fields at a scale, length categories or flags) |
| The stackable test: for G ≥ receipt, every length category at G and every concert, some template reads the concert | 2.9(e), proved in 3.14(e) | none | **not statable**: the same carriers, and templates, concerts and books are built on them |
| Gaussian hinge moments, real form | 1.2(d) | `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussHinge_homogeneous`, `gaussTail_le_exp`, `gaussHinge_zero_right`, `gaussTail_neg_le`, on the definitions `gaussOwe`, `gaussTail` (on `ProbabilityTheory.gaussianReal 0 1`) | **stated** |
| Gaussian hinge moments, hyperreal and residue form (decay tail(σ, −a)/b infinitesimal) | 1.2(a)–(c) | none | **not statable**: the transfer ★ to ℝˢ and the residues at a scale need the same universe; the real scaled bound that drives the decay is stated (`gaussTail_neg_le`) |

The module docstring of `Suggested.lean` names the two non-statable headlines and the hyperreal clauses of 1.2 with what they lack.

## Elaboration

`lake env lean <absolute path of Suggested.lean>` from the content checkout: exit 0; **6** warnings `declaration uses 'sorry'` (lines 67, 73, 80, 87, 91, 98, one per theorem); no other message. With `#min_imports` appended the file printed `Imports are minimal.`; the header is the single line `public import Mathlib.Probability.Distributions.Gaussian.Real` after `module`.

`#check @name` for all eight declarations in one scratch copy, compared with the README:

- `gaussOwe : ℝ → ℝ → ℝ`, `gaussTail : ℝ → ℝ → ℝ`; bodies `∫ x, max (σ * x + a) 0 ∂gaussianReal 0 1` and `Real.sqrt (∫ x, max (σ * x + a) 0 ^ 2 ∂gaussianReal 0 1)`, the owe and tail of 1.2 (and the owe and tail of OAI26lib, RC/Leaf/Normal.lean, lines 17 and 19 of its extraction).
- `gaussHinge_bounds : ∀ σ a, 0 ≤ gaussOwe σ a ∧ gaussOwe σ a ≤ gaussTail σ a ∧ gaussTail σ a ≤ |σ| + |a|`.
- `gaussHinge_lipschitz : ∀ σ a τ b, |gaussTail σ a − gaussTail τ b| ≤ |σ − τ| + |a − b| ∧ |gaussOwe σ a − gaussOwe τ b| ≤ |σ − τ| + |a − b|`.
- `gaussHinge_homogeneous : ∀ {t}, 0 ≤ t → ∀ σ a, gaussTail (t * σ) (t * a) = t * gaussTail σ a ∧ gaussOwe (t * σ) (t * a) = t * gaussOwe σ a`.
- `gaussTail_le_exp : ∀ σ a, gaussTail σ a ≤ Real.exp (a + σ ^ 2)`.
- `gaussHinge_zero_right : ∀ σ, gaussOwe σ 0 = |σ| / √(2 * Real.pi) ∧ gaussTail σ 0 ^ 2 = σ ^ 2 / 2`.
- `gaussTail_neg_le : ∀ {b}, 0 < b → ∀ σ a, gaussTail σ (−a) ≤ b * Real.exp (−a / b + (σ / b) ^ 2)`.

Each matches the clause of 1.2(d) it names; the file has no `variable` block, so no binder was lost; nothing changed after the comparison.

A scratch file with `#check @` of every library name the README and the two units cite (the biproduct matrix calculus, `Finite.exists_max`, `Finset.sum_sigma`, `Fintype.sum_sum_type`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `MeasureTheory.eLpNorm` and its two lemmas, the five `ProbabilityTheory` Gaussian names, `Real.add_one_le_exp`, `TauCeti.Probability.integral_abs_gaussianReal`) elaborated with no error at the pins.

The StochasticOrders unit's declaration, applied by the worker's `additions.apply_package` at the end of `TauCetiRoadmap/StochasticOrders/Suggested.lean` (scratch copy): after `lake build` of the three Tau Ceti modules that file imports and whose object files were missing (`TauCeti.Probability.Hazard`, `TauCeti.Probability.Quantile.Map`, `TauCeti.MeasureTheory.OptimalTransport.Duality.LowerSemicontinuous`), `lake env lean` exits 0 with 51 `sorry` warnings (the new theorem's at its line 577) and the file's own `#check` output, no error.

## Supplier additions

| slug | supplier, layer | id | title | form |
| --- | --- | --- | --- | --- |
| hinge-moments-real-random-variable | StandardDistributions, Layer 1: complete the elementary theory of existing distributions | 1.13 | Hinge moments of a real random variable | `### 1.13` after §1.12; no `.lean` (StandardDistributions' `Suggested.lean` carries no Layer 1 signature) |
| stop-loss-determination-higher-degree | StochasticOrders, Layer 4: Convex-type orders and martingale couplings | 4.6 | Determination by stop-loss transforms of higher degree | `### 4.6` after §4.5, in the layer's Target / Proof route / *Needs:* / Checks form; `.lean` declaration `TauCetiRoadmap.StochasticOrders.eq_of_integral_max_sub_pow_eq`, fully qualified, appended at the end of the file |

- Both statements are general (any real random variable with a finite p-th moment, 1 ≤ p < ∞; any two laws on ℝ with finite n-th moments, n ≥ 1). Neither cites a source: §1.13 derives from Mathlib's Minkowski and Lyapunov inequalities and StandardDistributions §1.10, §4.6 from StochasticOrders §4.1 and Mathlib's differentiation under the integral sign.
- **Id of the StochasticOrders unit.** The design expected StochasticOrders §4.7, because the HyperfiniteLengthCategoriesPartVI design plans a "stop-loss comparison on a half-line or a window" at the end of the same layer. That plan is a design on the board, not a unit and not on main; on main Layer 4 ends at §4.5 and nothing mentions 4.6, so the next free id there is 4.6, the id the worker's check accepts (`additions.package_problems` returns `[]` with 4.6; the brief makes it refuse any other). The README cites StochasticOrders §4.6. Two adders of one id: whichever of this package and HyperfiniteLengthCategoriesPartVI's reaches StochasticOrders second renumbers its addition and its citations.
- No other open pull request or board package adds a §1.13 to StandardDistributions (ArithmeticTensorProductFormulaPartII adds §§3.11 and 11.6 there) or touches StochasticOrders Layer 4 (#6810's copy of StochasticOrders has the same Layer 4, §§4.1–4.5).
- `additions.package_problems` on the package: `[]`. `additions.apply_package`: no problem, units inserted, id map empty (both ids taken as carried).
- On the *Needs:* lines the two units are cited as "StandardDistributions Layer 1 (its section on hinge moments of a real random variable)" and "StochasticOrders Layer 4 (its section on determination by stop-loss transforms of higher degree, …)": the section check reads main and applies no unit, so an exact id there is UNRESOLVED. The exact ids stand in the Dependencies, routes, Remark, Conventions, Scope and contracts.

## Citation form for the HyperfiniteLengthCategories family

HyperfiniteLengthCategories and its Parts II, III, IV and VI are accepted designs on the board with no package and no content pull request (absent from `roadmaps list`; the open-pull-requests list names none of them). The package keeps the design's form: each *Needs:* line names those roadmaps in a closing clause that points to its layer's Dependencies, where the sections are listed signed. Tested on scratch copies of the design README (section check against main 388f2c8):

- the design's form: `sections: 0 finding(s)`;
- one signed id on a *Needs:* line (`HyperfiniteLengthCategoriesPartIII §4.15`): `UNRESOLVED: … HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name`, 1 finding;
- the same id unsigned (`HyperfiniteLengthCategoriesPartIII 4.15`), the form GlobalAndLocalRegisters (#9167) uses: the same UNRESOLVED line, because this README also writes signed HLC ids in its Dependencies (GlobalAndLocalRegisters writes none, and its own section check reports only an unrelated DeligneWeightsAndPurity id).

When the family reaches content pull requests, the *Needs:* lines can take the signed ids that the Dependencies already list.

## What the README could not support

- No statement of the design was dropped. The two headlines remain not statable in Lean (above); the README states them in full.
- The README's identifiers of its own are exactly the eight declarations of `Suggested.lean`; the collection's declaration names stay in plain type on the Status lines, as the Conventions say.

## Notions moved down from later roadmaps

None. No *Needs:* line, Dependencies entry or contract names a roadmap later in the merge order.

## Duplication sweep and removals

Searched by object (`roadmaps grep` over main and the 531 open heads, the board's packages, `grep` of the pinned Mathlib and Tau Ceti): ray certificates, the stackable test, Gaussian flags, located cubes, vertical arrows of this kind, hinge moments of a random variable, determination by higher-degree stop-loss transforms. Only this roadmap and the later parts of its own family (which cite it) carry these objects; "vertical arrow" elsewhere is the categorical term. Tau Ceti has the degree-one layer-cake formula for the stop-loss transform (`MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`) and no determination theorem of any degree; Mathlib has neither. The matrix calculus of 1.1 is compared with Mathlib's finite biproducts (`CategoryTheory.Limits.biproduct.matrix` and its lemmas), which do not apply to internal index types and legal families.

Removed from the design text, because this roadmap does not consume them (they belong to the supplier units, which carry their own *Needs:* lines):

- the full statements and routes of the two additions under "Exact supplier contracts" (now the units `additions/hinge-moments-real-random-variable.md` and `additions/stop-loss-determination-higher-degree.md`; the contracts keep a summary of what is used);
- the contract "From TauCetiRoadmap.MeansMajorizationAndDiscreteInequalities" (§6.1 was cited only in the design's route of the stop-loss addition; the unit's route uses StochasticOrders §4.1);
- the Mathlib contracts `MeasureTheory.eLpNorm_add_le`, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`, `ProbabilityTheory.mgf_gaussianReal`, and the Tau Ceti contracts `TauCeti.Probability.integral_abs_sub_pow_gaussianReal` and the layer-cake formula (used only by the units, or not at all);
- the downstream-consumer line "Through the two additions: …" (it named no roadmap).

No statement of this roadmap was found stated elsewhere, so nothing else was deleted.

## Ownership against open work

Checked against main, the board's packages and the open roadmap pull requests through `roadmaps grep` (all 531 heads). SamplingFromExpandingNets (#9158) owns clocks and ports (§§1.1, 1.6), GlobalAndLocalRegisters (#9167) depth completeness (§4.11), the HyperfiniteLengthCategories family the universe; each is cited and not restated. The later parts of this family (designs on the board) prove Produces, Writes, Carries, the two halves and the extraction theorem and cite this roadmap for the definitions. No declaration of `Suggested.lean` has the qualified name of a declaration in another roadmap.

## Review notes applied

- **C01 of REV-DESIGN-ExtractionOfGaussianFlags~3** (third Check of 2.3): applied. The Check now builds the instance in an object of dimension 3 with lines U ≠ W in a plane P, a = (⊥, U), b = (⊥, W), slack 1 at (⊥, P) and 0 elsewhere, south = a ⊓ b and north = (⊤, ⊤) "a sector above a ⊔ b at which slack is 0"; it says that only submodularity fails, at (a, b), as 0 + 1 ≤ 0 + 0 is false.

## Corrections and changes beyond carrying the design

- 1.2(d) now states, besides the values and the scaled bound, the real form of every clause of 1.2(a) (bounds, Lipschitz, homogeneity, value at σ = 0, exponential bound). The route of (a) is the transfer of exactly these real statements, and `Suggested.lean` states them: this makes the README's generality equal the Lean's. The collection proves these real clauses itself (OAI26lib, RC/Leaf/Normal.lean: owe_nonneg, owe_le_tail, tail_le, tail_lip, owe_lip, owe_scale, tail_scale, owe_zero, tail_zero, tail_exp; lines 26–146 of the extraction of that file), so the Status line of 1.2 and the Conventions now say that the values and the scaled bound are written here and the first clause is the collection's.
- The scaled exponential bound of 1.2(d) is stated for every real a, not only a ≥ 0: homogeneity at t = 1/b and the exponential bound give it for all a (instances below, a = −1 and −2). Its Check at σ = 0 now covers a < 0. 1.2(c), which uses it at a ≥ 0, is unchanged.
- Check "A computed tail" of 1.2: the displayed arithmetic 2·0.158655 − 0.241971 equals 0.075339, not the printed 0.075340; now written 0.317311 − 0.241971 = 0.075340 (2Φ̄(1) = 0.3173105).
- The *Needs:* lines and Dependencies of 1.2 and 2.6 cite the two supplier sections by their real place (StandardDistributions §1.13, StochasticOrders §4.6), in place of the design's wording about sections "this roadmap adds"; the Remark of 2.6 cites StochasticOrders §4.6 at n = 2, and htail(σ, 0)² = σ²/2 is attributed to "the transfer of 1.2(d)".
- The Conventions paragraph "Formal statements" names the declarations of `Suggested.lean`.
- The opening overview was tightened (677 → 659 words; the second paragraph, the stackable-test bullet and the neighbours paragraph); its content is unchanged.

## Adversarial pass

Values: Φ̄(1) = 0.158655, φ(1) = 0.241971, e = 2.71828; the tail integrals were also evaluated by quadrature on [−12, 12].

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(d) bounds (`gaussHinge_bounds`) | (σ, a) = (1, 0), (−1, 0), (2, 0), (0, −2), (0, 2) | 0 ≤ 0.39894 ≤ 0.70711 ≤ 1; owe(−1, 0) = 0.39894 by symmetry; tail(2, 0) = 1.41421 ≤ 2; owe = tail = max(−2, 0) = 0 ≤ 2; tail(0, 2) = 2 ≤ 2 (equality) | true | none |
| 1.2(d) Lipschitz (`gaussHinge_lipschitz`) | (1, 0) vs (0, 0); (1, −1) vs (1, 0) | |0.70711 − 0| ≤ 1 and |0.39894 − 0| ≤ 1; |0.27448 − 0.70711| = 0.43263 ≤ 1 | true | none |
| 1.2(d) homogeneity (`gaussHinge_homogeneous`) | t = 0, 2, −1 at (1, 0) | t = 0: tail(0, 0) = 0 = 0·0.70711; t = 2: 1.41421 = 2·0.70711; t = −1: tail(−1, 0) = 0.70711 ≠ −0.70711 | true for t ≥ 0; t ≥ 0 needed and stated | none |
| 1.2(d) exponential bound (`gaussTail_le_exp`) | (1, 0), (0, 5), (0, −5), (3, 0) | 0.70711 ≤ 2.71828; 5 ≤ e^5 = 148.41; 0 ≤ e^(−5); 2.12132 ≤ e^9 | true | none |
| 1.2(d) values (`gaussHinge_zero_right`) | σ = 1, −2 | owe(1, 0) = 0.39894 = 1/√(2π); owe(−2, 0) = 0.79788 = |−2|/√(2π), where the plausible σ/√(2π) gives −0.79788 < 0 against owe ≥ 0; tail(−2, 0)² = 2 = 4/2 | true; the absolute value is needed | none |
| 1.2(d) scaled bound (`gaussTail_neg_le`) | (σ, a, b) = (1, 1, 1), (1, 0, 1), (1, −1, 1), (0.3, −2, 3), (2, −1, 0.5), (0, −1, 1) | 0.27448 ≤ 1; 0.70711 ≤ 2.71828; 1.38732 ≤ 7.38906; 2.02237 ≤ 5.90193; 2.03996 ≤ 3.28·10⁷; 1 ≤ 2.71828 | true for every real a | hypothesis a ≥ 0 dropped (generalised); Check extended to a < 0 |
| definitions `gaussOwe`, `gaussTail` | wrong models: no square root; N(0, 2) in place of N(0, 1) | without the root s(2, 0) = 2 ≠ 2·s(1, 0) = 1, excluded by homogeneity; with variance 2, tail(1, 0) = 1 ≠ 1/√2, excluded by `gaussHinge_zero_right` | the stated laws pin the object | none |
| 1.2(c) decay | σ = b, a = b (a/b finite) | htail(b, −b) = 0.27448·b, not ≺ b | b ≺ a needed and stated | none |
| StandardDistributions §1.13, bounds | X = 2 constant, p = 1, (σ, a) = (1, −1); X Rademacher (σ, a) = (1, 0) and (−1, 0) | h_p(1, −1) = 1 ≤ |1|·2 + 1 = 3; h_1(0, 0) = 0 ≤ 1/2 + 1/2 (subadditivity) | true | none |
| §1.13, 1 ≤ p needed | p = 1/2, X uniform on {0, 1}, (1, 0) + (−1, 1) = (0, 1) | h(0, 1) = 1 against h(1, 0) + h(−1, 1) = 1/4 + 1/4 | subadditivity fails for p < 1; hypothesis stated | none |
| §1.13, h_1 ≤ h_p and the exponential bound | X Rademacher; X Gaussian, p = 2, σ = 1, a = 0 | 0.5 ≤ 0.70711; 0.70711 ≤ e^0·(E e^(2X))^(1/2) = e^1 = 2.71828 | true | none |
| §1.13, without the p-th root | p = 2, σ = 0, a = 2 | E max(2, 0)² = 4 against h_2(0, 2) = 2 | the root is needed | Check |
| StochasticOrders §4.6 (`eq_of_integral_max_sub_pow_eq`) | N(0, 1) vs Rademacher, n = 2, t = 0, 1; δ₂; two Cauchy laws; n = 0 | 1/2 = 1/2 at t = 0, 0.075340 ≠ 0 at t = 1; Φ₂(t) = (2 − t)², Φ₂′(1) = −2 = −2·Φ₁(1); Cauchy: every integrand non-integrable, both sides 0 by convention, laws differ; n = 0: max(x − t, 0)^0 = 1, both sides 1 for any laws | true under n ≥ 1 and finite n-th moments, both stated; one threshold does not suffice | none |
| 2.3, third Check (C01) | dim V = 3, U ≠ W in P, a = (⊥, U), b = (⊥, W), slack = 1 at (⊥, P) | a ⊓ b = (⊥, ⊥), a ⊔ b = (⊥, P); slack(south) = slack(north) = 0; min(slack, 0) = 0; submodularity at (a, b): 0 + 1 ≤ 0 + 0 false; a, b tight, a ⊔ b not | true; isolates submodularity | rewritten (C01) |
| 2.6 Remark | n = 2 in §4.6 | §4.6 asks finite second moments, the Remark says "a law with finite second moment" | consistent | citation updated |
| Conventions, spin | I = {1, 2, 3}, g = (1 2 3), v = 1_({1}) | spin(g, v) = 1_({2}); the convention v_(g(i)) gives 1_({3}) | true | none |
| 2.6 normalisation of σ | I = {1, 2}, v = (1, 0), w = (0, 1); I = {1} | √(2 log 2) = 1.17741; √(log 2) = 0.83255 | true | none |
| 2.6 zero family | v = 1_({i}), w = 0, a = 0 | 0 against (log 2)/2 = 0.34657 | not a certificate, as said | none |
| 3.10(d) mesh | (a, b, d) = (0, 1, 3/10), (0, 1/5, 3/10), a = b | n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3 points; n = 1, width 1/5; n = 1, grain {a} | true | none |
| 3.12(a) queue | |I| = 2, m = {1} | 2 ≤ 1 + 2² = 5 ≤ exp(log 2 + 4) = 109.196 | true | none |
| 3.13(a) constant points | S = Δ = 1 | (3S + 3Δ)² − (3S)² = 27 ≤ 40 | true | none |
| 2.8 headline (vacuity) | dim O = 0; G = H | NoPort needs dim O = 1; equipment needs G < H | not vacuous on degenerate data | none |

Context (pass item 2): `Suggested.lean` has no `variable`; t ≥ 0 and b > 0 are binders of the theorems that need them; `gaussianReal 0 1` is a probability measure by instance. Generality (item 3): the Lean statements are over ℝ, as 1.2(d) is; 1.2(a)–(c) over ℝˢ and R_g are not in Lean and the docstring says so. The unchanged statements of the design were computed in REV-DESIGN-ExtractionOfGaussianFlags~3; the rows above recompute a sample of them.

## Dependency check

```text
depcheck: 155 roadmaps, 808 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line: ExtractionOfGaussianFlags stands in the merge order after GlobalAndLocalRegisters, its last supplier.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (simulation)

A scratch clone of the content repository at main (388f2c8) with the package folder and both units applied by `additions.write_package`, committed: `gate <clone> ExtractionOfGaussianFlags --base 388f2c8 --supplier-gaps add` printed every counter 0 (set_option, latex, tex, sorry-data, imports, no-imports, dropped, readme-ids-missing, depcheck, gaps, metadata, outside-folder, section-needs, section-check, …) and `OK`. The clone was deleted.

`roadmaps resolve` on the README lists the citations of the board-only HyperfiniteLengthCategories family and StochasticOrders §4.6 (not on main until the unit is applied), the expected leads; no Lean name is unresolved. `sources check`: 0 problems.

## Sources

`sources.toml` is unchanged: the README cites OAI26TSF (2.3, 2.5–2.9), OAI26BSD (2.6) and OAI26lib (every section) at the locators the manifest records, and the two units cite no source. The three texts are one machine-written collection, so `## References` holds only the text the roadmap was written from. Statements I take to be new with that collection: the definitions and results of Layers 2 and 3 as stated (bands, vertical arrows, windows, stacks, recipients, equipment, the absence of a port, ray certificates, Output, located cubes, Produces, Writes, flag transfer, Carries, Fields, the residue integrals at two scales, the extraction theorem, templates, concerts, books, forwarding, reading, the stackable test and its proof by transcription), the hyperfinite matrix and repetition calculus of 1.1 in this setting, and the residues of the hinge functions in 1.2(b)–(c). The standard facts the routes use are cited to Mathlib and Tau Ceti declarations (Minkowski and Lyapunov through the units, the Gaussian moments, finite sums, `Real.add_one_le_exp`); the real hinge bounds and the two supplier statements are written here from them.

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| §1 Powers, unions, repetitions, matrices of maps | 1.1 | corrected: F02 (REV-DESIGN-ExtractionOfGaussianFlags~2, repaired in FIX-DESIGN~3). Filed: "Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f"; carried: "if every k(i) is G-moderate, Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f : I → R_G". The rest reworded |
| §2 Gaussian hinges at a scale | 1.2 (a)–(c), with (d) added; the addition as StandardDistributions §1.13 | reworded; the filer's addition "to StandardDistributions §1.10" is carried as a new section at the end of the layer of §1.10, StandardDistributions §1.13, with its statement and route |
| §3 Bands, vertical arrows, windows | 2.3 | reworded; (d) added |
| §4 Stacks | 2.4 | reworded |
| §5 Recipients, equipment, failed expansion | 2.5 | reworded; differences (1)–(3), (5) carried |
| §6 Ray certificates and outputs | 2.6; the addition as StochasticOrders §4.6 | reworded; the filer's addition "to StochasticOrders §4.1" is carried as a new section at the end of the layer of §4.1, StochasticOrders §4.6, with its statement and route |
| §7 The statements of the two halves | 2.7 | reworded |
| §8 The extraction theorem | 2.8 | same statement; status "stated here", proof in Part VI §17 |
| §9 Templates, concerts, the stackable test | 2.9 | reworded |
| §10 Flags on a grain | 3.10 | reworded; the route's "HLC-IV §5(c)" follows its owner to HyperfiniteLengthCategoriesPartIV §2.5(f), a slip corrected at the design stage |
| §11 Grids, keys, transcription | 3.11 | reworded |
| §12 Auditions, penalty, stacking | 3.12 | reworded |
| §13 Perturbation and the lift | 3.13 | reworded |
| §14 Reading back; the stackable test proved | 3.14 | reworded; the headline proved, T1 |

The statuses are carried as filed. The end goal of the filed "Why it matters" (zeros on the central line, rank equal to order of vanishing, finite Ш, through VerticalFluxReduction and RestrictionToSynchronizedIntervals) opens the Summary.

## Beyond the filed text

- 1.2(d): the real form of 1.2(a) (the collection's own real lemmas, made explicit), the values at a = 0 and the scaled exponential bound for every real a; and the six Lean statements of it with the definitions `gaussOwe`, `gaussTail`.
- 2.3(d) (tight sectors form a sublattice), the Checks, the witness of the order of the scales.
- In the units: the Checks of StandardDistributions §1.13 (Gaussian and Rademacher values, the p-th root) and of StochasticOrders §4.6 (one threshold, the derivative rule at δ₂, the Cauchy negative control), the second route of §4.6 by right derivatives, and the Lean declaration of §4.6.

## Doubts about the filed text

None. The filed citation of the levelwise comparison (§10) was a plain slip, corrected at the design stage to HyperfiniteLengthCategoriesPartIV §2.5(f).
