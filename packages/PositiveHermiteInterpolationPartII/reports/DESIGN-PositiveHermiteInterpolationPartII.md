# DESIGN-PositiveHermiteInterpolationPartII: report

## What the design covers

`design/README.md` is the design of PositiveHermiteInterpolationPartII, the second part over the
base PositiveHermiteInterpolation. It is a supplier roadmap, and its Summary opens with the filed
end goal: leading terms of L-functions of abelian varieties over number fields, stated given named
inputs (LeadingTermsOfLFunctionsOfAbelianVarieties). It proves positive Hermite interpolation
(OAI26AHPI Theorem 6.4) in two layers. The ids keep the filed numbering (triage C1): filed §§1–4
are 1.1–1.4 and §§5–8 are 2.5–2.8, with every clause letter kept.

- **Layer 1.**
  - 1.1: the half-plane Blaschke product B_m of the nodes on a strip, with the factor bounds and
    the product theorem.
  - 1.2: systems of boxes and clusters, with the explicit M.
  - 1.3: Gaussian cluster transforms. The general statement of Hermite's contour formula is
    1.3(d), as filed. The added 1.3(e) states it for Tau Ceti `TauCeti.Contour.Cycle` (triage
    C4).
  - 1.4: Gaussian bounds on strips and strip inversion. 1.4(b) is an instance of Addition 1.
- **Layer 2.**
  - 2.5: the Rademacher series theorem for a countable index set (general statement), the
    weighted Young inequality and the convolution theorem (general statements), and positive
    majorants with their existence and addition.
  - 2.6: peaks, lifts and packets.
  - 2.7: steps kept in E, one step and the contracting step.
  - 2.8: the iteration, the working form and the theorem 2.8(c) as filed, plus the added general
    form 2.8(d): 0 < a ≤ B, C > 0 and every logarithmically sparse m.
- **Addition 1.** The inverse bilateral transform on a strip with weighted derivative bounds. It is
  a section the package adds at the end of ProbabilisticAndMetricNumberTheoryPartII Layer 2. Its
  route uses only Tau Ceti and Mathlib, so it adds no roadmap edge. This avoids the cycle named in
  triage C3.
- **Other deliverables.**
  - `design/plan.json`: 8 targets; parent PositiveHermiteInterpolation; baseline Mathlib 3b556f8
    and Tau Ceti cfcbe3f; one gap, for Addition 1.
  - `sources.toml`:
    - cited_for now uses the target ids;
    - BT1979 added (Berenstein and Taylor, uncertified, paywalled).

Every section has a route, a Needs line, locators (file plus declaration names, triage C8) and
Checks. Each layer ends with Examples (one and two nodes, a double node, inversion at height n, a
half-line E) and Dependencies. The
README has no LaTeX, no machine paths and no backticked name of this roadmap's own.

## Base and family state

- PositiveHermiteInterpolation exists only as a board triage:
  - not on main;
  - not in the merge order;
  - not in an open roadmap pull request;
  - no design.

  Its filed text fixes the sections this part cites, §§1–4 = §§1.1–1.4 (triage C2). The clauses
  used are:
  - §1.1(a)–(e): spaces, rules, cutoffs, transforms and Fourier inversion, normal summability;
  - §1.2(a), (b): sparsity, gap, kernel bound;
  - §1.3(a), (b): corkscrew condition, translation;
  - §1.4(a)–(d): matching, rules, offsets, sums over clusters.
- The design cites the base with the section sign, as filed and as triage C2 asks. So the section
  check reports 17 UNRESOLVED lines, all for PositiveHermiteInterpolation §§1.1–1.4 ("no roadmap
  has that name"). They block until the base's design is accepted and the base precedes this part
  in the merge order. This is the main risk of the design.
- The end-goal roadmap LeadingTermsOfLFunctionsOfAbelianVarieties exists nowhere: not on main, on
  the board, in open pull requests or in the merge order. The Summary names it only in words, as
  filed. `plan.json` lists no consumers.

## Adversarial pass

Each row is a claim of the design tested by a computation or a case. Numbers come from scratch
scripts (exact arithmetic or numerical quadrature).

| claim | test | computed | verdict |
| --- | --- | --- | --- |
| ε_yε_{−y} = 1, the pairing of (6.5) | b = 0, y = 2 and y = 3 | ε_2 = i, ε_{−2} = −i; ε_3ε_{−3} = 1 | holds |
| |β_y| ≤ 1 (1.1(b)) | b = 0, β_2(0) | 0.4 + 0.2i, modulus 0.4472 | holds |
| factor bound of 1.1(b), n = 1 | z = 0.7 + 0.3i, b = 0, y = 1, 5, 50 | 1.0227, 0.3036, 0.00435 against 34.08, 6.260, 0.1134 | holds |
| normalisation is needed | unnormalised arguments Σ_{n≤10⁴} arctan(4/n) | 34.53 ≈ R log N + const | product diverges without ε_y; Check kept |
| single node | B = z/(z + 4) | |B(1)| = 0.2, B′(0) = 0.25, |ΔB| ≤ 4/9 on |Re| < 1 | holds |
| identity |z − iy + R|² = |z − iy|² + R(R + 2Re z) | expanded by hand | exact | holds |
| explicit M (1.2) | a = b = D = 1 | c_h ≈ 66 220.8, c_w = 3200, M > 174 265.3 | holds |
| κ | 16Σ log W(n)/W(n)², tail bounded | 27.22896 | holds |
| orientation of C_n | one simple node, F = 1 | residue 1 counterclockwise | holds; clockwise gives −1 |
| Hermite formula, polynomial B | B = w², F = e^w | H = 1 + z; outside r = −(1 + z)/z², −Br = H | holds |
| strip inversion sign | F = e^{z² + z} | F^∨(1) = 0.2820948, F^∨(−1) = 0.1037769 = e^{−1}/(2√π) | holds; kernel e^{−iyx} fixed |
| 1.4(b) at k = 0 | F = e^{z²}, b = 1.3 | sup e^{b|x|}F^∨ = 1.52881 = e^{b²}/(2√π) ≤ e^{1/2}e^{b²} | holds |
| step π/(2y) in 2.5(d) | m(±1) = 1 | cosh(iπ/2) = 0; cosh(iπ) = −1 with step π/y | holds; wrong step fails |
| 2.5(a) small cases | d = (1, 1) | E|X| = 1 ≤ √2; E e^X = cosh²1 = 2.3811 ≤ e | holds |
| lower bound of q for m = 0 | e^bφ_b(x) − e^{−b|x|} | minimum 0 at x = 0 | holds, sharp |
| constants of 2.5(d) | b = D = 1 | Θ = 18.874, c = 20.472, H = 287.29 | holds |
| peak bound at l = 0 (2.6(a)) | g = 1/cosh(ax), a = 1 | max |ĝ| on |Re z| ≤ 1/2 is 4.44288 = √2π, against 8 | holds; ĝ(0.3) checked by quadrature, 3.52589 |
| lengths L_n ≥ 4 (2.7) | A = 1, M = 0, n = 0 | 4.4657 | holds |
| tail exponent condition 2aC + (a − b)/4 ≤ −1 | a = B = C = 1 | b = 13 gives −1; b = 5 gives 1 | holds with equality; b = B + 4 + 8aC is least for a = B |
| contraction S_0e^{−1−2S_0} ≤ 1/2 | max over S_0 ≥ 0 | 0.067668 = e^{−2}/2 | holds with room |
| e_j recursion (2.8(a)) | S ≡ 1/2 | e_j = 2 for all j; with S_0 = 1/2, S_j = 1: e_1 = 3, e_2 = 4 | holds; matches the library's Iteration.total |
| gap factor e^{H/δ} needed | nodes ±δ, B = 1 | lower bounds 2.405, 11.57, 3.32·10⁶ for δ = 1, 1/2, 1/10 | no bound uniform in δ; Check kept |
| offsets at 0 needed | m(0) = 1, f = −φ | c_0 = ∫P + ∫φ > 0 | holds |
| 2.8(d): m* = max(m, m(−·)) sparse with 3D | W(−u − 1) ≤ (3/2)W(u) | log(3/2) < log 2 ≤ log W(u) | holds |
| b > 0 in 1.1(c) divided difference | Cauchy estimate on radius-1 discs | b ≥ 0 suffices | filed hypothesis kept; see Doubts |
| tail exponent in 2.7 route | recomputed | −A − 4 log W(n) (filed −2 log W(n)) | filed weaker bound kept; see Doubts |

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. A possible later move, not proposed here: the Rademacher series theorem of 2.5(a) into
SeriesOfIndependentRandomVariables, as a countable-index companion of its §3.4.

## Gaps (planned additions to roadmaps on main)

- **Addition 1** (slug addition-1-inverse-bilateral-transform-on-a-strip; needed by 1.4).
  - Supplier: ProbabilisticAndMetricNumberTheoryPartII, **Layer 2: Transfer operators and
    convergent transforms**. It becomes a new section at the end of that layer (expected §2.6).
  - The filed text calls it an "ADDITION to ProbabilisticAndMetricNumberTheoryPartII §2.5". It is
    carried as a new section so that §2.5's contract stays unchanged.
  - No open pull request and no board package claims a §2.6 of that roadmap. The open pull request
    #6810 touches the roadmap without a §2.6.
  - Route: Tau Ceti `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le`,
    `TauCeti.norm_mellinInv_le`, `TauCeti.mellin_mellinInv_eq`, and Mathlib
    `Real.contDiff_fourier`, `Real.iteratedDeriv_fourier`. MellinTransformOnWeightedSpaces §3.2
    serves only as a comparison inside the section, so no roadmap cycle arises (triage C3).
- **Supplier not yet in the tree:** the base PositiveHermiteInterpolation, §§1.1–1.4 (see Base and
  family state). It must precede this part.

## Sources

- OAI26AHPI (manuscript, certified): §6, pp. 22–28, read by printed number.
- OAI26AHPIlib (formal library, certified): keyed by P1/Interpolation/Blaschke.lean. The other ten
  files were read at the same commit for declaration names. The locators cite file plus
  declaration names, never line numbers.
- BT1979 (Berenstein and Taylor, Adv. Math. 33 (1979) 109–143):
  - the DOI was resolved by the fetch service;
  - status uncertified: paywalled, with no legal open copy;
  - cited only by the manuscript's locator, p. 132, (44).
- **Sources not readable:**
  - Hermite's letter to Borchardt (J. Reine Angew. Math. 84 (1878), 70–79): no legal source found,
    so there is no manifest entry. The README mentions it only through the manuscript (proof of
    Lemma 6.10).
  - Durrett, *Probability: Theory and Examples* (wanted as a classical citation for the Rademacher
    series): the fetch found no copy served by the author, so there is no entry. 2.5(a) rests on
    Tau Ceti's Rademacher and independent-series declarations.
- Statements taken as new with the manuscript: positive Hermite interpolation (2.8(c)) and its
  steps 1.2–2.8. The classical inputs are cited by their Tau Ceti and Mathlib forms:
  - Blaschke products;
  - the Cauchy and residue theorems;
  - Mellin inversion;
  - Rademacher series.
- The manifest check `sources check sources.toml` reports 0 problems.

## Ownership against open work

- **No owner found** on main, in the 497 open roadmap pull requests or on the board for:
  - a half-plane Blaschke product on a strip with lower bounds on rectangles;
  - Hermite's contour formula. RungePhenomenonAndLebesgueConstants §3.1 has only the polynomial
    Cauchy-kernel form at simple nodes.
  - the interior corkscrew condition;
  - positive interpolation;
  - Rademacher series over countable index sets with the cosh product;
  - the weighted Young inequality for a function and a measure. Tau Ceti has only the Mellin
    convolution of two functions, `TauCeti.hasMellin_mellinConv`.

  So this roadmap owns the three general statements, as the Scope section says.
- **Similar names, different notions:**
  - OperatorsOnBochnerSpaces §2.2 "positive majorants" concerns operators, a different notion.
  - NevanlinnaPickInterpolation (#6810) is Pick interpolation, not this problem.

## Overlap with open pull requests

`roadmaps overlaps` on the design README:

- other open pull requests that change this roadmap: none;
- ids cited that an open pull request drops: none;
- ids that only an open revision defines: none;
- closest in vocabulary: MellinTransformOnWeightedSpaces (0.17; main and #6810), then
  AnalyticNumberTheoryPartIII, MellinBarnesIntegralsMeijerGAndFoxH and NevanlinnaPickInterpolation
  (0.13);
- closest in results and headings: none.

## Dependency check

```
candidate: PositiveHermiteInterpolationPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1122 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Section check

```
UNRESOLVED: TauCetiRoadmap/PositiveHermiteInterpolationPartII/README.md:<n>: PositiveHermiteInterpolation §1.k: no roadmap has that name   (17 lines, k = 1, 2, 3, 4)
sections: 17 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 17 findings are citations of the base, which is not yet in the repository. Every other
citation resolves:

- ProbabilisticAndMetricNumberTheoryPartII §2.5 and Layer 2;
- MellinTransformOnWeightedSpaces §3.2;
- DiracScatteringAndNonlinearFourierTransform §7.1;
- SeriesOfIndependentRandomVariables §3.4;
- the comparisons ConformalMappingPartII §§3.1–3.2, RungePhenomenonAndLebesgueConstants §3.1 and
  ArithmeticInterpolationDeterminants §1.1.

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED finding.

Also run:

- `signs --own PositiveHermiteInterpolationPartII`: 0 problems.
- `roadmaps resolve`:
  - cross-roadmap citations found nowhere: only PositiveHermiteInterpolation §1.2;
  - Lean names found nowhere: none.

Every cited Tau Ceti and Mathlib name and file was checked by hand at the pins.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope paragraph (parameters, data, conclusion, proof outline) | Summary | reworded |
| Layers paragraph; §9 as a comparison | Conventions (Numbering); the two Layer headings; section *Comparison with the manuscript* | reworded |
| T1 / Definition / General statement paragraph | Conventions (Status); a Status line in every section | reworded |
| General inputs paragraph | Needs lines of each section; Exact supplier contracts | moved. The comparisons ConformalMappingPartII §§3.1–3.2, RungePhenomenonAndLebesgueConstants §3.1, ArithmeticInterpolationDeterminants §1.1 and the comparison-only declarations go into prose outside the Needs lines |
| Notation and conventions (W, multiplicities, families, total conventions, abbreviations A0, PH, BSD, P1, I) | Conventions | reworded: A0 becomes OAI26AHPI; PH §k becomes PositiveHermiteInterpolation §1.k; abbreviations written out; file:line locators become declaration names |
| §1 (a) definition and half-plane and disc descriptions | 1.1(a) | same, split into bullets |
| §1 (b) factor bounds | 1.1(b) | same |
| §1 (c) product theorem | 1.1(c) | same |
| §1 Route, Needs, Source, Status | 1.1 Route, Needs, Locators, Status | same. Tau Ceti `TauCeti.hasProd_upperHalfPlaneBlaschkeProduct` and `TauCeti.differentiableOn_upperHalfPlaneBlaschkeProduct` added (triage C5); ConformalMappingPartII moved to a comparison sentence |
| §2 statement, boxes, clusters, explicit M | 1.2 (i)–(iii) | same |
| §2 Route, Needs, Source | 1.2 Route, Needs, Locators | same |
| §3 (a), (b), (c) | 1.3(a)–(c) | same |
| §3 Route | 1.3 Route | same. "Cauchy inside" is cited as the rectangle residue theorem |
| §3 general result (Hermite contour formula) in Needs | 1.3(d), marked general statement | moved, from the Needs line into a clause |
| §3 instance and polynomial case | prose after 1.3(e) | same. `Polynomial.ordinaryHermiteJet_bijective` stays on the Needs line; ArithmeticInterpolationDeterminants §1.1 and the Lagrange and analytic declarations become comparisons |
| §4 (a), (b) | 1.4(a), (b) | same |
| §4 Route (direct route, and the instance of the addition) | 1.4 Route | same |
| §4 ADDITION to ProbabilisticAndMetricNumberTheoryPartII §2.5 | Exact supplier contracts, From TauCetiRoadmap.ProbabilisticAndMetricNumberTheoryPartII: "a section the package adds at the end of ProbabilisticAndMetricNumberTheoryPartII Layer 2"; plan.json gap | moved (a new section instead of a change to §2.5). Corrected: the line shift runs between Re z = min(0, σ) and max(0, σ), because the Tau Ceti lemma needs σ₀ ≤ σ₁ |
| §5 (a) as used | 2.5(a), "As used" | same |
| §5 Rademacher series theorem (GENERAL RESULT in Needs) | 2.5(a), general statement | moved, from the Needs line into the clause |
| §5 (b) Young, convolution, instance | 2.5(b) | same |
| §5 (c), (d), (e) | 2.5(c)–(e) | same |
| §5 Route, Needs, Source | 2.5 Route, Needs, Locators | same. `TauCeti.Probability.mgf_rademacherMeasure`, `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff` (triage C5) and Mathlib `Summable.hasProdLocallyUniformlyOn_one_add` added |
| §6 (a), (b), (c) and Route | 2.6(a)–(c) and Route | same |
| §7 (a), (b), (c) and Route | 2.7(a)–(c) and Route | same. The tail exponent is kept as filed (−2 log W(n)) |
| §8 (a), (b), (c) and Route | 2.8(a)–(c) and Route | same |
| §9 comparison, including Corollary 6.5 | section *Comparison with the manuscript* | moved |
| Why it matters (end goal, what the part supplies, Corollary 6.5) | Summary; Comparison section | reworded |
| Known sources (collection, manuscript, Lean files, roadmaps, library and Mathlib files) | References; sources.toml; Locators; Exact supplier contracts | reworded. File lists checked at the pins |
| Suggested name | roadmap name | same |
| Licence class | sources.toml (licence_class, version_note) | cited |

## Beyond the filed text

- **1.3(e):** Hermite's contour formula for Tau Ceti cycles (`TauCeti.Contour.Cycle`, null-homologous,
  winding number 0 or 1). 1.3(d) follows via
  `TauCeti.IsPiecewiseC1On.absolutelyContinuousOnInterval` (triage C4).
- **2.8(d), the general form** (triage G1, G2):
  - 0 < a ≤ B and C > 0;
  - every logarithmically sparse m, through m* = max(m, m(−·)), which is logarithmically sparse
    with constant 3D and has the same gap;
  - 2.8(c) follows.
- **Checks** in every section: all values in the adversarial table, including three non-examples:
  - the unnormalised product diverges;
  - the step π/y misses the nodes;
  - the gap factor and the offsets at 0 are necessary.
- **Conventions:** a sign witness for the bilateral transform (f = 1_{[0,∞)}e^{−x}) and for the
  inverse transform (e^{z² + z}); the reading of f̂ as `TauCeti.HasLaplace` at −z.
- **Exact supplier contracts** with file paths for every cited Mathlib and Tau Ceti name.

## Doubts about the filed text

- **1.1(c):** the divided-difference bound is filed for b > 0. The Cauchy-estimate route works for
  b ≥ 0 (radius-1 discs inside |Re z| < b + 2). The filed hypothesis is kept.
- **2.7(b) route:** the g-part exponent can be sharpened to H/δ − A − 4 log W(n). The filed
  −2 log W(n) is weaker and is what the summation needs, so it is kept.
- **Filed §4 addition:** the addition's line shift is filed "between the lines Re z = 0 and
  Re z = σ". For σ < 0 the Tau Ceti lemma wants the lines in increasing order. The README writes
  min(0, σ) and max(0, σ); the mathematics is unchanged.
- **Filed §4 addition, placement:** the filed text calls it an addition "to §2.5". It is carried as
  a new section at the end of that roadmap's Layer 2 rather than as a change to §2.5. A reviewer
  who prefers a clause of §2.5 can move it without other changes.
- **The base:** it is undesigned and board-only, so the clause letters cited here (for example
  §1.1(d) and §1.4(c), (d)) rest on its filed text. If its design renumbers clauses, these
  citations must follow.
