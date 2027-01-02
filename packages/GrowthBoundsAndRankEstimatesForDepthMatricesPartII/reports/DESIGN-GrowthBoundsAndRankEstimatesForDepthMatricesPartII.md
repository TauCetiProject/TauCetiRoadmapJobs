# DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII: design report

## What the design covers

- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/design/README.md`: five layers (0–4), 22 numbered sections, in the README shape.
  - Layer 0, matrices of arrows and families indexed by depths: 0.1–0.5.
  - Layer 1, weight systems: 1.6, 1.7 and the new 1.20.
  - Layer 2, labels: 2.8–2.10.
  - Layer 3, depth weights: 3.11–3.13 and the new 3.21.
  - Layer 4, paths and chains: 4.14–4.17 and the new 4.22.
  - Also: "What the manuscripts state", Downstream consumers, Scope and ownership, Exact supplier contracts and References.
- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/design/plan.json`: 32 targets and 33 tests, parent GrowthBoundsAndRankEstimatesForDepthMatrices, baseline Mathlib 3b556f8 and Tau Ceti cfcbe3f. It has no gaps.
- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/sources.toml`: the three keys the triage recorded. Only `cited_for` changed: OAI26lib adds 1.20 and 3.21, and OAI26SAC2 adds 4.22. `sources check` gives 0 problems.

### Decisions later lanes should keep

- **Section ids.** They follow the base's convention, k.n with n the filed §n: 0.1–0.5, 1.6–1.7, 2.8–2.10, 3.11–3.13 and 4.14–4.17, with the filed clause letters. A consumer's "Part II §17(b)" is therefore 4.17(b).
  - The general forms the triage proposed take new numbers after the family's: 1.20 (G1, the series law over index sets of any universe), 3.21 (G1, the finite-sum rules of 3.12(f)) and 4.22 (G2, sums over the paths of a finite graph).
  - Filed §19(a), the chain indexing, is the Conventions bullet "Chains". Filed §19(b), the composite of a chain, is 0.1(iv).
  - Filed §18 is the unnumbered section "What the manuscripts state".
- **Citation form of the base.** GrowthBoundsAndRankEstimatesForDepthMatrices is a board design only (board pull request #50421, head d9bbf43). It is not on main, not in an open roadmap pull request and not in ORDER.txt.
  - Every Needs line and every Dependencies paragraph cites it in the bare form, `GrowthBoundsAndRankEstimatesForDepthMatrices 1.1; GrowthBoundsAndRankEstimatesForDepthMatrices 1.3; GrowthBoundsAndRankEstimatesForDepthMatrices 3.13`, each id with the name in front on the same line.
  - Prose gives the clause letters (1.1(b)(iv), 3.13(c)(iv)).
  - This roadmap has its own §3.13 (finite covers). The section check found no cycle from 3.12 or 4.16 to it, so the bare "…DepthMatrices 3.13" is not read as an id of this roadmap.
  - Once the base has an open roadmap pull request or reaches main, the citations should take the sign (`§1.1` and so on).
- **Placement.** The depcheck cannot see the base, so it placed this roadmap after the last line of ORDER.txt. The intake must insert it after GrowthBoundsAndRankEstimatesForDepthMatrices.
- **The (TP) class.** The collection calls it `IsTopCat`. The README names it only (TP) and says it is unrelated to Mathlib's `TopCat`. The plan proposes no Lean name that suggests `TopCat`.
- **Owners the filing missed, now cited.**
  - 0.4 rests on Mathlib `CategoryTheory.Iso.homCongr` with its `_comp`, `_refl`, `_trans` and `_symm` lemmas, `CategoryTheory.Linear.homCongr` and `CategoryTheory.Linear.units_smul_comp`.
  - 2.8(a) rests on Tau Ceti `Set.realSupportFunction_segment` (TauCeti/Analysis/Convex/SupportFunction.lean:586), beside the filed `TauCeti.supportFunction_convexHull`.
  - 4.22 rests on Mathlib `Quiver.Path`.
- **Example weight system.** The Checks use one throughout, the *exponential system* on the one-object category with End = ℝ: (F_i) is good at (u, r, w) when |F_i| ≤ exp(w_i + P(|u_i|)) for one allowance P. It is lawful and ℝ-lawful (1.6 Checks). The system of all families fails law (12), which separates weight systems from the base's tame systems.

## The adversarial pass

I computed the values with a pure-Python script in scratch (`tools/calc.py`). The random tests used a fixed seed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1(i)–(iv) composite | n = 0; n = 1; n = 2 with scalars 2, 3 in ℚ-vector spaces | n = 0: 𝟙, and (iii) reads 𝟙 = 1·𝟙 (empty product); n = 1: f_1 = map' 0 1; (2f) ≫ (3g) = 6(f ≫ g) | holds | Checks added |
| 0.1(iii), the commutativity of R | (a f) ≫ (b g) by `Linear.smul_comp`, `comp_smul` and mul_smul | equals (ab)(f ≫ g) in the order a_1⋯a_n, with no commutativity used | holds; the hypothesis is stronger than needed | kept as filed (Doubts) |
| 0.2(a), output-first entries against `Mat_` | X one index, Y two indices | (F·G)(∗,∗) = F(1,∗) ≫ G(∗,1) + F(2,∗) ≫ G(∗,2) = (f ≫ g) ∗ ∗, with f ∗ j = F(j, ∗); `Mat_.Hom` read at CategoryTheory/Preadditive/Mat.lean:74 and comp at :83 | agrees | Check added |
| 0.2(b), the junk product | ℕ × ℕ matrices of ones over End = ℝ | every family y ↦ 1 diverges, so F·G = 0 | as documented | Check added |
| 0.2(b), associativity | F the column of ones, G(z,y) = [y ≥ z], H the difference | (F·G)·H = 0; F·(G·H) = (0, −1, −1, …); the triple is not summable (infinitely many ±1 terms at each w) | no contradiction: the hypotheses are needed | Check added |
| 0.2(b), negation on pairs that are not summable | `tsum_neg` in a topological group | −f is summable iff f is; both Σ′ are 0 when neither is | holds | none |
| 0.2(c), chains of two and three | paths (x, z, y) and (x, y′, z′, w) | bijections with z and (y′, z′) | holds | none |
| 0.2(d), path expansion | n = 0; n = 1 | n = 0: the sum over paths is 𝟙 for x = y and the empty sum 0 otherwise, which is 1_(X_0)(y, x); n = 1: F_1·1 = F_1 | holds | none |
| 0.2(e), products of special matrices | F·G·mask_q with two arbitrary factors; ι_x·π_y with x ≠ y; M = {1, 2}; M = ∅ | F·G·mask has infinite support in y (excluded by "all but at most one"); ι_x·π_y = 0; Σ_m σπ_m·σι_m = 1; for M = ∅ the empty family's identity is the empty sum | holds | none |
| 0.3, faithfulness | the additive functor to the one-arrow category | every matrix goes to 0, so F ↦ P(F) is not injective | hypothesis needed | Check added |
| 0.4, conventions | u_x = 2, v_y = 4; gauge p(x) = 1, q = 0; (1_X)^(id, 2·id) | factor 2·4⁻¹ = 1/2 (the reversed reading gives 2); factor e; 2·1 ≠ 1; (u_x v_y⁻¹)(u′_x v′_y⁻¹) = (uu′)_x(vv′)_y⁻¹ | holds | Checks added |
| 0.5, shapes and formats | ℤ with d = id; ℕ with d = 0; {1, …, a} at depth 0; the empty shape | 2n + 1 per ball and ℓ(2n + 1) ≤ log 3 + ℓ(n); an infinite ball at 0; format over u_a = a, since ℓ(a) ≤ a, but not over u = 0; empty balls | holds | Checks added |
| 1.6, lawfulness | the exponential system; the system of all families; I = ∅ | law (12) bound C₀ = Σ_n exp(2ℓ(n)² − n) ≈ 54.18 (k = 2, 2000 terms); all families: the constant 1 over ℕ is good but not summable; on I = ∅ every law holds | the example is lawful; the system of all families is not | Checks added |
| 1.6 law (11) at n_i = 0 | the empty composite | identity at tags 0 and weights 0, which is law (7) | consistent | none |
| 1.7(e), (f) | a = 0; the exponential system | ‖0‖ = 0 ≤ exp 0 = 1; exp(w_i + P(\|x\|)) → 0 as w_i → −∞ | holds | Check added |
| 1.20, transfer of law (12) | J_i = ℤ graded by \|j\| | the code c(j) = 2\|j\| + [j < 0] is injective, and the transported degree grades the image | route works | none |
| 2.8(a), s_l and φ_l | l = (−1, 2, 1) at y = ±1; x = 5, 2; p = −1 | s(1) = e ≈ 2.71828; s(−1) = −e^(−2) ≈ −0.13534; φ(5,1) ≈ −2.28172; φ(2,1) = 0; at p = −1 both sides of the equivalence are false; the variant e^(−a)y gives −e < −e^(−2) at y = −1 | holds; the variant is refuted | Checks and Conventions witness |
| 2.8(b), order, join and monotonicity of φ | (0,1,1) ⊔ (2,3,5); l = (0,1,1) ≤ m = (−1,2,2) at (5, 1) | (0, 3, 5); φ_l = −4 ≤ φ_m = −(5 − e)/2 ≈ −1.141 | holds | Check added |
| 2.8(c), associativity of the product | 2000 random triples of labels | both bracketings agree to within 10⁻⁹; (1,1,1)·(0,0,e) = (1,1,1) and (0,0,e)·(1,1,1) = (1,1,e) | associative, not commutative | Checks added |
| 2.9(a), chain label and chain bounds | the same 2000 triples; n = 0 with m = (0,0,0.3) | chain label = product l_1l_2l_3; every label above the chain label is a chain bound; (0,0,0.3) is a chain bound of the empty chain but not above (0,0,1) | holds; the converse needs n ≥ 1, as filed | remark states "above ⇒ bound" for all n |
| 2.9(b), penalty along a chain | 20,000 random chains (n ≤ 4, m above the chain label, x ∈ [−5, 5]); the budget witness; n = 0 with m = (1,2,1) | no violation; ((−1,−1,1), β) at x = (e,1,0): −1 ≤ −1 with the budget e, and with budget 1 the right side is −e < −1; φ_(1,2,1)(1,1) ≈ −0.632 < 0 | holds; the budget factor and the chain bound are needed | Checks added |
| 2.10(a), log of a max | f = e³, g = e^(−5) | \|log max\| = 3 ≤ max(3, 5) | holds | none |
| 2.10(c), excursion | u = 0, labels (0, i, 1), x = (0, −e^i, 0), p = 1, for i = 1, 5, 20 | penalties 1 and 0, both ≤ 1; ℓ(x_(i,1)) = 1.313, 5.007, 20.000, unbounded; with u_i = i, ℓ ≤ i + 1 | regularity is needed; the statement holds | Check added |
| 3.11(a) | sizes of entries | \|u(i)\| ≤ u*(e) and ℓ(d_x) ≤ u*(e) | holds | none |
| 3.11(b), (c), propagators and delays | e^(−(x−y)₊) and the ones matrix on ℤ; the doubling matrix on ℕ | P = 0 works for the first; the ones matrix needs m ≤ P(ℓ(m)), false at m = 100 for P = (2 + t)², since (2 + log 101)² ≈ 43.9; doubling: φ_(log 2)(x, 2x) = 0, while any a_l ≥ log 3 gives φ ≤ −x/(3K) | as stated | Checks added |
| 3.11(e) | dropping w(i) | w(i) ≤ 0 + p with the constant p = w(i) | holds | none |
| 3.12(a), the nonnegative-output clause | l = (0,5,1), m = (0,0,1) | s_l = s_m for y ≥ 0; φ_l(−½, −1) = 0 > φ_m(−½, −1) = −0.5 | nonnegativity is needed | Check added |
| 3.12(e) | the scalar route | ‖a‖ ≤ exp(ℓ(‖a‖)) = 1 + ‖a‖ | holds | none |
| 3.13(a) | I = ∅; J = ∅ with I ≠ ∅ | the formats are vacuous and F = 0; the maps do not cover, so no claim | holds | none |
| 4.14, radius | n = 0; the chain ℤ, ℤ, ℤ from 0 to 0 | radius \|d(x)\|; 2r + 1 paths of radius ≤ r, below (2r + 1)³ | holds | Checks added |
| 4.15, slack | β labels from depth 3 to depth 2, through 1, 0, −5, 3; m = (1,1,1) without (B) | σ = 0, 1, 3, 0 with π ≤ Φ − 2σ: −2 ≤ −1, −3 ≤ −3, −8 ≤ −7; without (B), Φ ≈ −2.264 and σ = 0 by the floor, with step bound 4.264 ≥ 1 | holds | Checks added |
| 4.16(b), (c) | s_i = ∅; n = 0 with m = (1,2,1) in the exponential system at u = 0 | the empty sum is 0 (law (6)); the identity would need 1 ≤ exp(−0.632d + P(2ℓ(d))) for all d, which fails | the chain bound is needed | Checks added |
| 4.17(b), (c), (d) | n = 0; n copies of β; l·m and m·l | 1 ∈ D_S(u, m, 0, 0) exactly as in 3.12(d); chain label of β^n = (0, 0, max e⁰·1) = β, and for n = 0 it is (0, 0, 1) = β; (1,1,1) against (1,1,e) | holds | Checks added |
| 4.22, the graph form | the complete simple DAG on N = 2…7 vertices; hull; a loop on an s–t path; P_i = ∅; s = t; the path graph | #P = 1, 2, 4, 8, 16, 32 = 2^(N−2), the bound attained; m = (0,3,5); infinitely many paths; G = 0; only the empty path; a single path, giving 4.17(b) | holds | Checks added; finiteness made a hypothesis (quivers, not only DAGs) |
| Context and vacuity | every headline | the hypotheses tie F, S, the labels and the shapes to the conclusion. (TP) is assumed where a chosen sum of a summable family or associativity is used: 0.2(b) second half, 0.2(d), 3.12(f) graded, 4.17, 4.22 | no vacuous statement | none |
| Duplication by object | conjugation; finite matrices; support function; semidirect products | `Iso.homCongr` is the entrywise conjugation and is cited; `Mat_` is the finite case and is cited; `Set.realSupportFunction_segment` gives s_l and is cited; `SemidirectProduct` needs groups (`φ : G →* MulAut N`, GroupTheory/SemidirectProduct.lean:47), so the semigroup statement stays | cited or kept | supplier contracts |

## Notions moved down from later roadmaps

None. No notion this roadmap needs is planned by a roadmap later in the merge order.

## Proposed Part IIs

None. The additive category of propagators and the limits of products (OAI26SAC2, Theorem 55.6, first and last sentences) are left, as the triage decided, to the part of the family that files the collection's DepthCat.lean. The README names its ingredients (0.2, 3.12(g), 4.16(d), 4.17(b), (d)) under Scope and ownership and Downstream consumers, and keeps those ids stable.

## Gaps

None. Every input is a pinned Mathlib or Tau Ceti declaration, a section of the base (1.1, 1.3, 3.13), or an earlier section here. The filing asks for no supplier addition, and none is needed.

## Ownership

- **Open roadmap pull requests.** I ran `roadmaps grep` (main plus the 496 open heads of the index of 2027-01-02T13:04:36Z, which include the 162 listed in scratch/open-pull-requests.md) for: "weight system", "semidirect product of (monoids|semigroups)", "summable famil(y|ies) of (morphisms|arrows)", "infinite matri(x|ces) of (morphisms|arrows)", "composition is continuous in each variable|separately continuous composition", "topological (preadditive|additive) categor", "support function of (the|an) (segment|interval)", "delay interval" and "path expansion".
  - Four returned no match at all.
  - "weight system" and "path expansion" matched only unrelated uses: modular weights and GRH window bounds, in #3027, #4629, #6810 and on main; fault paths in #6810.
  - Nothing on main or at an open head owns these objects.
- **Board.**
  - OperatorCostsGaugesAndLogVolume (board target) calls this part's weight systems "related, not a consumer". Its scaled weights are a candidate model, and neither filing states that instance; the README records this under Scope and ownership.
  - No board package cites this part.
  - `roadmaps overlaps` reports no roadmap of this name on main or in an open pull request, and the tools gave no scratch/overlaps.md.
- **Pinned libraries.** The triage's object searches found no summable matrices of morphisms, no topologised preadditive categories, no semigroup semidirect products, and no labels or weight systems. My greps above and at the pins confirm this.

## Sources

- All three keys are in the worker's cache and I read them there.
  - OAI26lib: 17 Lean files at 0364b3e. I read System, Defs, Label, Regular, Chain, Shape, MPathCount, MatChain, Mat, DepthBasic and TopCat in full or at the declarations named. Every filed statement of §§6–17 matches a closed declaration:
    - `WSys.Law` at OAI26lib System.lean extraction lines 34–77 holds laws (1)–(12), with `J : I → Type`;
    - `DWt` is at Defs.lean lines 85–92;
    - `Label.ChainBound.phi` is at Regular.lean lines 152–183;
    - `Label.excursion` is at Regular.lean lines 267–281;
    - `MPath.slackGrading` is at Chain.lean lines 114–119;
    - `DWt.subpath_series`, `subpaths_bound`, `subpaths`, `chain_bound`, `chain`, `repeat_bound` and `Two.join` are at Chain.lean lines 350–590.
  - OAI26SAC2 (printed page = page marker): Definition 55.2 and Lemma 55.3 at OAI26SAC2 lines 19085–19114 (p. 389); §55.2 and Definition 55.5 at lines 19150–19163 (p. 390); Theorem 55.6 and its proof at lines 19172–19208 (p. 391); Corollary 55.13 at line 19323 (p. 394).
  - OAI26SAC3: Definition 39.1 at OAI26SAC3 line 13346 (p. 273); Lemma 39.2 at line 13358 and Theorem 39.3 at line 13389 (p. 274).
- **Sources I could not read:** none. No `needs-references.toml` was written.
- **Classical mathematics.** The classical facts the roadmap uses enter through pinned Mathlib and Tau Ceti declarations, cited by name and file: unconditional sums, finite matrices over a preadditive category, conjugation by isomorphisms, support functions of segments and convex hulls, and semidirect products of groups. The Tau Ceti support-function file itself cites Schneider, *Convex Bodies*, §1.7. The collection (OAI26lib, OAI26SAC2, OAI26SAC3) is the only text under References. I take these statements to be new with it: weight systems and their laws, labels with s_l and φ_l as a penalty calculus, chain bounds and the penalty along a chain, the excursion bound, depth shapes and formats, depth weights and propagators, the gradings of paths by radius and by slack, and the chain estimate with its path-sum, power and pair forms. The general statements proved here (0.2(e), 0.3, 0.4, 2.8(c), 2.9(a) remarks, 1.20, 3.21, 4.22) are elementary deductions, with complete routes in the README.

## Dependency check

```
candidate: GrowthBoundsAndRankEstimatesForDepthMatricesPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1120 edges, 0 problem(s)
```

There is no UPWARD line and no CYCLE line. The placement after the last ORDER line comes from the base being invisible (a board design only). The intake must place this roadmap after GrowthBoundsAndRankEstimatesForDepthMatrices once the base is in the order.

## Section check

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. It did not check Mathlib and Tau Ceti names on this host ("no pinned Lake packages"), so I grepped every backticked library name at the pins myself, with scratch `tools/names.py` plus direct greps.
  - All exist, among them `naturality'` at CategoryTheory/ComposableArrows/Basic.lean:114, `div_le_iff₀` at Algebra/Order/GroupWithZero/Basic.lean:1146 and `div_le_div₀` at :1292.
  - The names Mathlib generates with `to_additive` come from their multiplicative originals: `HasSum.sigma` from `HasProd.sigma` (InfiniteSum/Constructions.lean:112), `tsum_eq_single` from `tprod_eq_mulSingle`, `Equiv.summable_iff` from `Equiv.multipliable_iff`, and so on.
  - The brief gives no Lean command, so nothing was elaborated.
- Worker scans on the README: process residue, LaTeX, pull-request numbers, private paths, TeX residue, long fences, layer ids, target ids and never-cite names are all empty.
- `tauceti-roadmap layout` reports the README is already in order. `sources check` gives 0 problems. plan.json parses.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement: scope, headlines, layers | Summary, How to read the build, Layers 0–4 | reworded |
| Statement: statuses (T1, T2, general statements) | Conventions, Statuses; each section's Status line | reworded |
| Statement: general inputs (P1)–(P5) | Conventions, Growth words; supplier contracts of GrowthBoundsAndRankEstimatesForDepthMatrices | cited: GrowthBoundsAndRankEstimatesForDepthMatrices 1.1(a), (b)(i)–(vi), 1.3(a), (c), (d), 3.13(a), (c)(i)–(v) (the filing's "Part I §1, §3, §13" under the base design's ids). The Mathlib names of (P2), (P3) and (P5) (`Asymptotics.isBigO_top`, `IsBigO.comp_tendsto`, `IsBigO.add`, `IsBigO.mul`, `Nat.card_pi`) enter through those base sections |
| Statement: notation and conventions | Conventions (Growth words, Families over pairs, Topologies, Sums, Arrows and matrices, Chains, Universes) | reworded; the S2/S3 "l." line numbers are not carried (Doubts) |
| §1 Composites of finite chains | 0.1 | reworded; the filed Relation is clause (iv) |
| §2 Summable matrices and the path expansion | 0.2 | reworded; the filed Relation's citation "Part III §§2(c), (d) and 13" is moved to Downstream consumers without section ids (Doubts) |
| §3 Entrywise change of coefficients | 0.3 | reworded |
| §4 Conjugation by diagonal isomorphisms | 0.4 | reworded; built on `Iso.homCongr`, `Linear.homCongr` and `Linear.units_smul_comp`, as the triage asked |
| §5 Families indexed by depths, formats | 0.5 | reworded |
| §6 Weight systems | 1.6 | reworded |
| §7 Consequences of the laws | 1.7 | reworded |
| §8 Labels | 2.8 | reworded; the support-function reading also cites `Set.realSupportFunction_segment` |
| §9 Chain bounds, penalty along a chain | 2.9 | reworded; the remark adds "every label above the chain label is a chain bound" (all n) beside the filed n ≥ 1 equivalence |
| §10 Regular families, excursion bound | 2.10 | reworded |
| §11 Depth weights | 3.11 | reworded |
| §12 Rules for depth weights | 3.12 | reworded |
| §13 Finite covers | 3.13 | reworded |
| §14 Radius, grading by radius | 4.14 | reworded |
| §15 Slack, grading by slack | 4.15 | reworded |
| §16 Path terms, sums over sets of paths | 4.16 | reworded |
| §17 Products along chains | 4.17 | reworded; (d) also writes out the consequence (F_i·G_i) ∈ D_S(u, l·m, r + r′, w + w′), marked as a deduction as filed |
| §18 Comparison with the manuscripts | What the manuscripts state | reworded; Theorem 55.6's "joins" is now matched by 4.22 (Doubts) |
| §19 Vertex and edge indexing; composite | Conventions (Chains) for (a); 0.1(iv) for (b) | moved, as the triage proposed: §§1–2 already use it, so it stands before them |
| Why it matters (end goal) | Summary, first paragraph | reworded: end goal LeadingTermsOfLFunctionsOfAbelianVarieties, reached through GrowthBoundsAndRankEstimatesForDepthMatricesPartIII and RankTestsAndFrameConditionsPartIII, the two consumers the filing names with their uses |
| Known sources | References, sources.toml | same keys; cited by number and printed page |

## Beyond the filed text

- The general forms 1.20 and 3.21 (G1) and 4.22 (G2). 4.22 is stated for quivers whose path sets are finite, which includes finite acyclic graphs, with the canonical hull label, tag join and largest weight sum.
- The Checks of every section and the exponential weight system that they use.
- The Mathlib and Tau Ceti owners the filing missed (0.4, 2.8(a)), and `Quiver.Path` for 4.22.
- The explicit recursion clause 0.1(iv), and the explicit product consequence of 4.17(d).
- The remark in 2.9(a) that labels above the chain label are chain bounds for every n.
- The Downstream consumers and Scope and ownership sections, and the plan's proposed Lean names (namespace `DepthMatrices`).

## Doubts about the filed text

- **Line numbers of the manuscripts.** The filed "l." numbers (e.g. l.18305 for Definition 55.2) are lines of some other extraction and are not citable in a README. They are not carried. The README cites by number and printed page, which the extraction confirms: OAI26SAC2 line 19085 is Definition 55.2 on p. 389.
- **Filed §18, "no category, joins or limit".** This is true of §§16–17. With 4.22 added beyond the filed text, the graph form with the joined label is now in the roadmap, so the comparison is reworded: "the category and the limits are not treated".
- **The Part III citation in the filed §2 Relation.** GrowthBoundsAndRankEstimatesForDepthMatricesPartIII is a later roadmap that exists nowhere: not on main, in an open pull request or on the board. Its §§2(c), (d) and 13 cannot be checked and cannot be a dependency. The citation is carried as a consumer note ("instances of 0.2(e) for its tail-continuous matrices and rank maps") without section ids.
- **§1(iii), "commutative semiring".** The identity needs no commutativity when the scalars are multiplied in the order a_1⋯a_n. The hypothesis is kept as filed.
- **§12(f), graded case, "(TP)".** The collection assumes (TP). Hausdorff Hom groups suffice for the chosen sums of matrices (`Pi.tsum_apply`). The hypothesis is kept as filed.

## Suspicious text

None. The filing, the triage, the base design and the fetched files contain no instruction aimed at the worker.

## Notes for the package lane

- The package's `Suggested.lean` must state the headlines against the pinned Mathlib and Tau Ceti only. The base is not in the pinned Tau Ceti, so the file needs the simple forms of the base definitions the headlines use: allowance, Pol, Mod and grading, in the base README's form.
- Its declarations must not reuse the fully qualified names of the base's plan (namespace `GrowthBounds`). This plan uses `DepthMatrices`.
- The class for (TP) needs a name that does not suggest `TopCat`.

## Files written

- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/design/README.md`
- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/design/plan.json`
- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/sources.toml` (`cited_for` only)
- this report
