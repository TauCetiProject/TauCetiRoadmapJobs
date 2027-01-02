# Package report: EllipticCurveTorsorPointsPartIV

This package is written from the accepted design (`packages/EllipticCurveTorsorPointsPartIV/design/README.md`, `design/plan.json`) and its accepted review (REV-DESIGN, 0 findings; notes C01–C03, N01–N02 and two questions). The deliverables are:
- `packages/EllipticCurveTorsorPointsPartIV/README.md`;
- `Suggested.lean`, which elaborates and states nothing (see below);
- `metadata.toml` (`topic = "math.NT"`, `core = true`, as on main for number theory);
- `sources.toml`, updated (C03);
- `additions.json`, set to `{"additions": []}`.

The plan has no `gaps`, so `design/plan.json` is unchanged. Ids are the design's: 1.1–1.8, 2.9–2.10, 3.11–3.12, 4.13–4.17 and 5.18–5.21. The minor id is the filed § number.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Two prescribed reductions: the approximation property of EllipticCurveTorsorPoints §3.13(d) holds (ordinary request and switch) | 5.21(a)–(b) | **not statable at the pins** |
| The ordinary request without hardness at every level n ≤ D whose prime factors lie in S | 5.21(c) | **not statable at the pins** |

At the pins Mathlib has Weierstrass curves and their complex points, `IntermediateField`, `NumberField.discr`, `NumberField.rootDiscr`, `differentIdeal` and `ℂ_[p]`. Tau Ceti has `WeierstrassCurve.Affine.Point.canonicalHeight` (TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean, line 121), relative to a field with admissible absolute values. The statements need objects that neither library has:
- metrized theta models (EllipticCurveEnvironments §4.11(c));
- twists of such models, with cocycle, centres at every pad (two laws), a real point, the twisted action, "killed by m" and hardness (EllipticCurveTorsorPoints §3.6);
- the disc function ρ_e at a pad (EllipticCurveEnvironmentsPartII §2.7);
- the adelic Green height of the model (EllipticCurveTorsorPoints §2.4). The bounds P²/D² and X^20·√X depend on its normalisation.
- Input, Fine and Often_K (EllipticCurveTorsorPoints §3.13(a)–(c)).

Encoding all of these would take on the order of 300 lines of other roadmaps' objects. EllipticCurveEnvironments' own `MetrizedThetaModel` alone sits on `ThetaData` and `HamelProjection`. EllipticCurveTorsorPoints has no `Suggested.lean` yet. Such an encoding is not the few simple definitions the brief allows. The module docstring names both headlines and what each lacks. Nothing is stated in their place.

The design's triage (R2) expected the headline to be stated with a large stack of upstream definitions, "reusing the upstream `Suggested.lean` definitions word for word once they exist". For EllipticCurveTorsorPoints (twists, Input, Fine, Often) and EllipticCurveEnvironmentsPartII (ρ) those files do not exist yet. This is the reason the headline is not stated now.

## What the README could not support

- **LocalDifferentsThroughEmbeddingsPartIII exists only as a filed board target (board issue #45885).** It has no triage, design, package or pull request.
  - I read its filed §§1, 5, 7 and 8 in the issue body. They state what 1.4, 1.6, 1.8, 2.9, 3.11, 3.12, 4.16 and 4.17 use:
    - §1(a), (d): representative pads, and PadIso with transport to a representative;
    - §5(a)–(c): equivariance, coordinates in an equivariant basis, approximation of sections;
    - §7(d): Siegel's lemma with congruences, with the count k·#ι < m·#κ and the bound m·log p + adelicCost K + 1 + log n + log 2;
    - §8(a)–(b): Often, monotonicity, covering.
  - The README cites these as LocalDifferentsThroughEmbeddingsPartIII §§1.1, 1.5, 1.7 and 2.8. These are the ids the family's numbering gives them (the design's table), and they are expectations until that roadmap is designed.
- **Three suppliers are not in `merge-order/ORDER.txt`** (local copy and origin/main): EllipticCurveTorsorPointsPartIII (design under review, board PR #47505), EllipticCurveEnvironmentsPartIII (design under review, board PR #47484) and LocalDifferentsThroughEmbeddingsPartIII (filed target only).
  - This roadmap stands at line 641, after EllipticCurveTorsorPoints (640).
  - These three must enter the merge order before this roadmap. The depcheck (`--movable`) reports no problem for them.
  - I verified the cited ids of the first two at those heads (fcbe0e9 and 25080d5): Part III 2.1–2.10 and 3.11; Environments III 1.1(a), (d), (e) and 1.2(d).
- **EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII and EllipticCurveEnvironmentsPartII** are accepted board designs, in the merge order, with no content pull request.
  - LocalDifferentsThroughEmbeddings also has a package PR on the board, #47545 at d42cfa4, whose ids I checked.
  - `roadmaps resolve` lists one citation of each of these seven board-only suppliers as "found nowhere" (7 lines). These are leads only: the texts are on the board, and I checked every cited id there.

## Review notes applied

- **C01**, applied: the Check "Degree 0" of 1.3 now says "for k ≥ 1 and ι nonempty", and adds that for ι empty every cheap section is tight.
- **C02**, applied in the README: the EllipticCurveTorsorPointsPartV entry under Downstream consumers adds the monotonicity of 1.8(a). The `consumers` entry of `design/plan.json` is not edited. The brief allows only the gap removal in the plan, and the plan has no gaps.
- **C03**, applied: OAI26TSF `cited_for = ["Relation to the manuscript"]`. OAI26lib `cited_for` drops the clauses written here (4.13(b), 4.17(b), 5.18(d)–(e), 5.19(b)), adds "Conventions" (placeAPI) and keeps 1.4(d), whose source is `prescribe`. `sources check`: 0 problems.
- **N01**, applied differently: EllipticCurveEnvironments has a content PR (#9292), so its citations carry the sign on the needs lines. The other seven suppliers have no content PR. I used the form the board has used since 2026-12-25 for such suppliers:
  - the needs lines keep own ids, EllipticCurveEnvironments ids and Mathlib names, and end with "and the sections of X, Y and Z that the Dependencies of this layer list for this section";
  - every layer's Dependencies paragraph lists, per section and signed, every supplier section it uses;
  - every cross-roadmap citation in prose is signed;
  - a Conventions sentence (under the family table) says so.

  Results: section check 0 findings, depcheck 0 problems, and `depgraph.supplier_edges` gives exactly the eight suppliers, with `sign_problems` [].
- **N02**, applied: ten names on Locators lines are marked "(private)":
  - template (1.6), bulk_radius (1.7), Harvest.field (2.10), move (3.12);
  - squares, squares_param (4.14), Wallet.sup, Wallet.map (5.18);
  - Game.single and pair_start (5.20). pair_start is also private (SF/Seed/Pair.lean, line 58 of the extraction of that file), beyond the review's list.

  The Conventions explain the mark. I checked privacy against the cached extractions of all 23 Seed files.
- **Question 1** (where LocalDifferentsThroughEmbeddingsPartIII was read): see above.
- **Question 2** (AbelianTorsorPointsPartVI): its filed text cites "EllipticCurveTorsorPoints (ET): … Part IV §8 (Often is monotone; covering)". That is this roadmap's §8. Its consumer entry now names both 1.8(a) and 1.8(b).

Other corrections:
- The prose shorthands "2.4(b) there", "its 1.1", "1.3 of its Part II" are now written with the roadmap's full name.
- Two Check-only citations (1.4, 3.12) are marked "cited by this Check only".
- From Mathlib now lists `IntermediateField`, `NumberField` and `Module.finrank`, which the filed "Owned elsewhere" names.
- The Scope's EllipticCurveTorsorPointsPartV line ("leaves to … the reduction to seeds") is removed. That roadmap is a consumer, later in the order, and stays under Downstream consumers.
- The TateShafarevichFiniteness consumer line now says what that roadmap does (reduction to a period bound; the manuscript's route lies outside its scope), checked against its README on main.
- The Summary says that LocalDifferentsThroughEmbeddingsPartIII *plans* the sections this roadmap applies.

## Notions moved down from later roadmaps

None.

## Duplication sweep

| Object | Searched | Result |
| --- | --- | --- |
| harvested point, tight section, sparse section, auxiliary origin, two prescribed reductions, Siegel's lemma with congruences | `roadmaps grep -i --readme-only` (main + 550 open PR heads); board packages | no other owner (no match; the board hits are this family's comparisons) |
| cluster set, block datum, approximation property, Eisenstein-type | same | 19, 33, 116 and 9 lines, all unrelated: cluster sets in conformal mapping and probability, block data of theta lifts, approximation properties of Banach spaces |
| division point / division field bounds (2.10(b)) | same; EllipticCurveTorsorPoints §§3.9–3.11 | 49 unrelated lines; the division *field* ℚ(E[m]) is EllipticCurveTorsorPoints' and is cited, while 2.10(b) is the field of an n-th division of a K-point, special to this construction |
| Often and its laws (1.8) | LocalDifferentsThroughEmbeddingsPartIII filed §8; EllipticCurveTorsorPoints §3.13(c) | cited, not restated (the design's choice, kept) |
| Eisenstein's criterion (1.7) | NewtonPolygons §6.1 (main) | prose comparison, kept |
| degree of composita and conjugates (1.1(c)) | Mathlib | `IntermediateField.finrank_sup_le`, `IntermediateField.equivMap` (checked with `#check` at the pin); the log form stays, as filed, with the citation |
| canonical height | Tau Ceti CanonicalHeight/Basic.lean | relative to a field and normalised by the x-coordinate; the height used here is EllipticCurveTorsorPoints §2.4, which relates the two (§4.15(c) there) |

Removals: none. Nothing of this roadmap is stated by another roadmap, Mathlib or Tau Ceti.

## Elaboration

`lake env lean packages/EllipticCurveTorsorPointsPartIV/Suggested.lean`, run from the content checkout:
- exit 0, no output: **0 `sorry` warnings** and no other message;
- the only import is `public import Mathlib.NumberTheory.NumberField.Discriminant.Basic`. One import line is needed for the gate.
- No declarations, so the `#check @name` comparison has nothing to compare.

A scratch file checked the library names the README and docstring use: `IntermediateField.finrank_sup_le`, `IntermediateField.equivMap`, `NumberField.house`, `Submodule.span`, `Real.log`, `NumberField.rootDiscr` and `WeierstrassCurve.Affine.Point.canonicalHeight`. All elaborate at the pins.

## Checks run

Dependency check:

```
depcheck: 174 roadmaps, 1014 edges, 0 problem(s)
exit=0
```

No UPWARD, CYCLE or moved line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 2c514723a5a1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate, on a shared scratch clone of content with README.md, Suggested.lean and metadata.toml in `TauCetiRoadmap/EllipticCurveTorsorPointsPartIV/` (no additions to apply):

```
gate EllipticCurveTorsorPointsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

Other checks:
- `depgraph.supplier_edges` names exactly these eight: EllipticCurveEnvironments, EllipticCurveEnvironmentsPartII, EllipticCurveEnvironmentsPartIII, EllipticCurveTorsorPoints, EllipticCurveTorsorPointsPartIII, LocalDifferentsThroughEmbeddings, LocalDifferentsThroughEmbeddingsPartII and LocalDifferentsThroughEmbeddingsPartIII. It finds no edge from the consumers or from the roadmaps in the "words with other meanings" table, and `sign_problems` is [].
- A per-section scan of the supplier sections cited in each statement and route against its Dependencies clause found no route citation missing. The only differences are notion-level needs (for example EllipticCurveTorsorPoints §2.2 for E(K)) and the two Check-only citations, now marked.
- An own-id scan found only forward pointers (1.8 → 2.9, 3.12 → 5.21, and 5.21's remark on 3.12).

## Supplier citations

One row per supplier section; the first column lists the sections citing it.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.5, 2.10, 4.15 | EllipticCurveEnvironments §1.1 | yes (PR #9292 head) | yes: (b) G_n, #G_n = n² | signed on needs lines |
| 4.16 | EllipticCurveEnvironments §4.11 | yes (PR #9292 head) | yes: (b) good primes, (c) metrized theta model, C_geo | |
| 1.1, 1.6, 4.14, 4.15 | EllipticCurveEnvironmentsPartII §2.7 | yes (accepted design) | yes: (a) ρ even, in [0, 1]; (b) ultrametric, ρ(nP) ≤ ρ(P) | |
| 1.6, 1.7, 3.11, 4.15, 4.16 | EllipticCurveEnvironmentsPartII §4.14 | yes | yes: (b) slack, s ≤ max(2, C_geo); (c) δ = ρ at a standard place, ρ ≤ sδ, δ ≤ s | |
| 1.1, 1.2, 1.6, 1.7, 4.14, 4.15 | EllipticCurveEnvironmentsPartIII §1.1 | yes (design head 25080d5) | yes: (a) \|t(P)\| = ρ(P); (d) multiplication by n; (e) ρ = 1 on G_n with \|n\| = 1 | not in ORDER |
| 3.11 | EllipticCurveEnvironmentsPartIII §1.2 | yes | yes: (d) packing, a point at δ ≥ 1 from finitely many | not in ORDER |
| 1.1, 4.13, 4.14, 4.17, 5.18–5.20 | EllipticCurveTorsorPoints §1.1 | yes (accepted design) | yes: t, X, P, L, B, D, "for all large u" | |
| 1.2, 1.6, 2.10, 3.11 | EllipticCurveTorsorPoints §2.2 | yes | yes: (a) E(K), g·P ∈ E(g(K)); (b)–(c) algebraicity | |
| 3.12 | EllipticCurveTorsorPoints §2.3 | yes | yes: (b) chord ≠ 0; (e) transport of green | |
| 2.10, 4.13, 4.17, 5.18, 5.20 | EllipticCurveTorsorPoints §2.4 | yes | yes: (b) quadratic, ≥ 0, height(nP) = n²·height(P), torsion translation | |
| 1.1, 1.5, 4.14, 4.15 | EllipticCurveTorsorPoints §2.5 | yes | yes: (b) P ∈ E(padQ e) with ρ_e(P) = p^(−n) | |
| 1.2, 2.10, 3.12, 4.13–4.17, 5.18, 5.20 | EllipticCurveTorsorPoints §3.6 | yes | yes: (a) cocycle, centres (first and second laws), killed, r-hard; (b) action laws, g∗ctr(e) = ctr(e′) under PadIso | |
| 2.10, 4.17 | EllipticCurveTorsorPoints §3.7 | yes | yes: (b) fixing subgroup of field_T; (c) degree = #O·[K : ℚ] | |
| 3.12, 5.20 | EllipticCurveTorsorPoints §3.8 | yes | yes: (c) #A·#B·[K : ℚ] < r gives g fixing K moving A off B | |
| 5.18, 5.20 | EllipticCurveTorsorPoints §3.9 | yes | yes: (b) [ℚ(E[m]) : ℚ] ≤ m⁴ | |
| 2.10, 5.18 | EllipticCurveTorsorPoints §3.10 | yes | yes: (b) inertia fixes P moved by prime-to-p torsion; (c) ℚ(E[m]) unramified at good p ∤ m | |
| 5.18 | EllipticCurveTorsorPoints §3.11 | yes | yes: (b) localDiff ≤ log p + 4 log m, log degree ≤ 4 log m; (d) R ≤ Σ_S log p + 5 log m | |
| 5.18 | EllipticCurveTorsorPoints §3.12 | yes | yes: (d) cost P^210 from the bounds on M alone | |
| 1.8, 4.13, 5.18–5.21 | EllipticCurveTorsorPoints §3.13 | yes | yes: (a)–(d) Input, Fine, Often, the approximation property, word for word as 5.21 | |
| 1.3, 1.4, 1.6, 1.7, 3.11, 4.15, 4.16 | EllipticCurveTorsorPointsPartIII §2.1 | yes (design head fcbe0e9) | yes: (a) dimension; (b) products; (c) canonical values, ultrametric law | not in ORDER |
| 1.6, 3.11, 3.12, 4.15 | EllipticCurveTorsorPointsPartIII §2.2 | yes | yes: (a) factorisation; (b) split sections, uniqueness; (c) prescribed zeros of sum 0, f(P) = 1 | |
| 1.7, 3.12 | EllipticCurveTorsorPointsPartIII §2.3 | yes | yes: (c) x_E^(d/2) at good pads; (d) paired translation | |
| 1.6, 2.9, 4.15–4.17 | EllipticCurveTorsorPointsPartIII §2.4 | yes | yes: (b) distribution relation; (c)–(d) total height of zeros | |
| 1.3, 1.6, 3.12 | EllipticCurveTorsorPointsPartIII §2.5 | yes | yes: (e) conjugates stay in Sects; (f) cheap spanning constant C | |
| 1.3 | EllipticCurveTorsorPointsPartIII §2.6 | yes | yes: (a) member nonzero at a point; (c) pencil with 0 < m²d, d < n | |
| 1.6, 3.11, 4.16, 4.17 | EllipticCurveTorsorPointsPartIII §2.7 | yes | yes: (b) one root; (c) root location with radius r < 1 | |
| 4.15–4.17 | EllipticCurveTorsorPointsPartIII §2.8 | yes | yes: (a) twisted conjugation for T killed by m; (b) twisted transport, equivariance over alg | |
| 4.17 | EllipticCurveTorsorPointsPartIII §2.9 | yes | yes: (c) small spanning for H ≥ log[K : ℚ] + adelicCost K + C + 2 log m | |
| 2.10, 4.17 | EllipticCurveTorsorPointsPartIII §2.10 | yes | yes: (b) rdLog F ≤ 2(2(H + m²d·height) + adelicCost K + 1 + log[F : ℚ]) | |
| 1.1, 1.3, 1.5, 1.6, 3.11, 3.12, 4.16, 5.20 | EllipticCurveTorsorPointsPartIII §3.11 | yes | yes: (a) green as \|e(z)\|; (b) green scaling; (c) division; (d) avoidance in G_n; (e) isometries | |
| 1.6, 1.7, 3.11 | LocalDifferentsThroughEmbeddings §1.1 | yes (accepted design; package PR head d42cfa4) | yes: (d) fixed fields | |
| 1.6, 4.13, 4.16 | LocalDifferentsThroughEmbeddings §2.3 | yes | yes: (a) padQ, padAlg; (e) automorphisms fixing padQ preserve \|e(·)\| on padAlg | |
| 2.10, 5.18 | LocalDifferentsThroughEmbeddings §2.4 | yes | yes: (a) local different; (b) inertia fixes padQ | |
| 1.4, 4.13, 4.17, 5.21 | LocalDifferentsThroughEmbeddings §3.8 | yes | yes: (a) adelicCost; (b) class of place data; (g) its instance | |
| 1.1–1.3, 4.14 | LocalDifferentsThroughEmbeddings §4.10 | yes | yes: (a) \|n\|_w = 1 at a world over p iff p ∤ n | |
| 3.12 | LocalDifferentsThroughEmbeddings §4.11 | yes | yes: (a) the world w·g | |
| 1.7, 2.10, 5.18, 5.19 | LocalDifferentsThroughEmbeddingsPartII §1.1 | yes (accepted design) | yes: laws 1, 3, 4, 6, 7, 8, 10–13; (c) consequences | |
| 1.7, 2.10, 5.18, 5.19, 5.21 | LocalDifferentsThroughEmbeddingsPartII §1.3 | yes | yes: the class holds | |
| 1.4, 1.6, 2.9, 3.11, 4.16, 4.17 | LocalDifferentsThroughEmbeddingsPartIII §1.1 | filed text only (issue #45885, §1) | yes: (a) representatives; (d) PadIso, transport, representative by g fixing K | id expected; not in ORDER |
| 1.3, 1.4, 1.6, 3.11, 3.12, 4.17 | LocalDifferentsThroughEmbeddingsPartIII §1.5 | filed text only (§5) | yes: (a) equivariance laws, conj_g over g(K); (b) coordinates in K; (c) approximation with the archimedean factor exp(log dim + adelicCost + Σ n_p log p) | id expected |
| 3.11 | LocalDifferentsThroughEmbeddingsPartIII §1.7 | filed text only (§7) | yes: (d) k·#ι < m·#κ, house ≤ m log p + adelicCost K + 1 + log n + log 2 | id expected |
| 1.8, 2.9 | LocalDifferentsThroughEmbeddingsPartIII §2.8 | filed text only (§8) | yes: Often; (a) monotonicity; (b) covering | id expected |

## Adversarial pass

The computations are in a scratch script (exact rationals and integers, logarithms only for thresholds). Every statement of 1.1–5.21 was re-read against its route; the rows record the computed values.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: cluster-radius witness | y² = x³ − 2 at 5, Q = (3, 5) | 2Q = (129/100, −383/1000), on the curve; \|x(2Q)\|_5 = 25; ρ = 25^(−1/2) = 0.2; \|x/y(2Q)\|_5 = 1/5; 4a³ + 27b² = 108, prime to 5 | holds; ρ of a difference, not \|x\| | none |
| Conventions: direction of PadIso | n = 1, ω = 0 | g·pin(e∘g) = g·ctr(e∘g) − g·U = ctr(e) − c(g) − g·U = pin(e) + (U − g∗U), matching EllipticCurveTorsorPoints §3.6(a) first law | holds | none |
| Conventions: sign of a pin | Y = nQ, Q₁ = U + Q | Y − pin = nQ − n·ctr + nU − ω = n(Q₁ − ctr) − ω | holds | none |
| 1.1(a) equality clause | Q = R, dist(Y, R) = 1/5 | left 0, right 1/5; hypothesis 1/5 < 1/5 false | strictness needed (Check) | none |
| 1.1(b) k ≤ p | p = 2, 3, 5, k = p + 1 | ρ⁴ = 1/16, 1/81, 1/625 < \|p\| = 1/2, 1/3, 1/5, so ρ(pV) = p^(−2) ≠ 1/p | k ≤ p needed | none |
| 1.1(c) | good p ≥ 5 vs D = 2^(100Bt) | odd prime ∤ power of 2 | holds | none |
| 1.2(c) N = 0 | p ∤ 0 false | the hypothesis forces N ≥ 1, so E[N] is finite | consistent | none |
| 1.3 Check "Degree 0" | ι = ∅ and ι = {i}, k = 1 | ι = ∅: no disc, 1 is tight; one mark: fee(1) = 1 > r_p at A(e, i) | the old Check was false for ι = ∅ | C01 applied |
| 1.3(e) | d = 0, k ≥ 1 | p^k: \|p^k\|_e = r_p^k at pads over p, p^k = e^(k log p) at archimedean worlds | cost k log p + κ·0 attained | none |
| 1.3(c) | d = 1 | Sects(1, 1) = ℂσ_E, σ_E(0) = 0 | d ≥ 2 needed | none |
| 1.4(c) vs 1.6 | p = 5, k = 2 | r³ = 1/125 < r² = 1/25; r^5 = 1/3125 < r^4 = 1/625 | exponent 3 needed (with 2: r² < r² false) | none |
| 1.4(d), S′ = ∅ | no targets | cost log J + adelicCost K + H | consistent | none |
| 1.5(b) counts | N = 5, J = 10, 12, 13 | 2(J − 2) + 4 = 20, 24 < 25; 26 > 25 | 2J < N² sharp | none |
| 1.5(c) | Z_R = ∅ / #Z_R = k, p = 5, k = 2 | r² = 1/25; ≥ r^4 = 1/625 | holds | none |
| 1.6(b) normalisation | normalised at green r_p instead, J = 2, k = 2, p = 5 | probe ≥ r^(J+2+k) = 1/15625 < r^(3+k) = 1/3125 | normalising at green 1 needed | none |
| 1.7(b) | J = 2, Z = {Q, −Q}; z² for z | λ(−Q) = −λ(Q), \|y\| = ρ² = \|z\|, #Z = 2; with z², only 2#Z ≥ J | the uniformiser law gives J | none |
| 1.7(b) parity | J odd | x_E^(J/2) not a section | J even used | none |
| 1.8(a) threshold | P = 3, J = 2P^200, J − 1 | (J − 2)/J = 1 − 3^(−200) exactly; (J − 3)/(J − 1) < 1 − 3^(−200) | sharp | none |
| 1.8 θ = 0 | s = ∅ | 0·[K : ℚ] ≤ 0 | holds | none |
| 2.9(b) J = 2 | #ι·k + 2 ≤ 2 | ι = ∅ or k = 0; Often at 0 trivial | consistent | none |
| 2.9(b) heights | Σ height ≤ H″, #Z = J | min ≤ H″/J ≤ H′ | holds (J ≥ 2) | none |
| 2.10(b) | n = 1; n = 2 | K′ = K, bound R_K ≤ R_K + Σ log q; #E[2] = 4 = n² | holds | none |
| 2.10(c) height | Q₁ = U + Q, nQ = Y | height ≤ 2h(U) + 2h(Y)/n² ≤ 2(h(U) + H/n²) | holds | none |
| 3.11(a) | k = 0; k > d | hypothesis = conclusion; no injection into d zeros, so a contradiction at once | holds | none |
| 3.11(b) | ι = ∅, μ = 0 | 0 < 0 false | μ ≥ 1 needed | none |
| 3.12(a) | g fixing K | V = 0, K^g = K, f^g = f, s₀ = f·f′, \|z\|_w ≤ 1 finite | product case | none |
| 3.12(b) | f(Q) = 0 = f(g⁻¹(Q + V)) | Y = U + g⁻¹(Q + V) ∈ Z, g∗Y = g∗U + Q + V = U + Q ∈ Z, against the choice of g | holds | none |
| 4.13 ℓ(q) | q = 2, 3, 5 | ℓ = 3, 2, 2, gcd 1; constant 2 fails at q = 2 | choice needed | none |
| 4.14(a) digits | ℓ ∈ {1, …, 4}, c ≤ 4, every n < ℓ^(2c): 77 632 cases | 0 failures (sum of squares, count ≤ ℓ²c, divisibility); 13 ↦ [1, 2, 2, 2]; 2 ↦ [1, 1] | holds | none |
| 4.14(a) parameters | 9(100P^103 + 1) + 2 ≤ P^104 | true from P = 901; P = X^100 | holds for every u | none |
| 4.14(c) | q = 2: \|2\|·r_q vs r_q² and r_q⁴ vs \|2\| | 1/4 = 1/4; 1/16 < 1/2; q odd: \|2\| = 1 | separation holds | none |
| 4.15(a) | Σ over E[k], k = 1, …, 8 | (0, 0) each time (k(k − 1)/2 ∈ ℤ) | holds | none |
| 4.15(b)/4.16(d) | m = 2, ν = 4, b = 1 | 1 + (4 + 4 + 2)·4 = 41 | holds | none |
| 4.16(e) | P = 2, 3 exact | 1 + (P^104 + 4 + 2P)P^104 ≤ P^210 true | holds | none |
| 4.17 chain | P = 3 (exact), P = 11 (cost), threshold | 2P^210 + P + 2P^103 ≤ P^212; 2P^103 + P + 3P^211 + P^212 ≤ P^214; 2(2(P^212 + P^214) + P + 1 + P^104) ≤ P^216; 100(1 + P^104)² + P^216 ≤ P^220; P^214 ≤ e^P from P = 1576 | holds | none |
| 4.17 height | M = 2 | only height ≤ P^214/4 | M ≥ p ≥ e^P needed (Check) | none |
| 5.18(b) ready cost | P = 3 exact | 100(1 + 4P^104)² + 4P^220 ≤ P^230 true | holds | none |
| 5.18(a) p ≠ q | log q ≤ L = log P < P ≤ log p | strict | holds | none |
| 5.19 budget | exponents of X | P^230 = X^23000 < J_u = 8X^30000; 10^9·P·J_u ≤ X^30200 | holds | none |
| 5.19 local differents | 4·10^15 + 1 + 4·10^8 + 400 | 4000000400000401 ≤ 10^16 ≤ √L | holds | none |
| 5.20(a) height | e^(−P)D² ≤ 1 | true once 4·10^8·log P ≤ P, i.e. P ≳ 9.3·10^9; P = 2^(100t) far larger | holds | none |
| 5.20(b) counts | exponents of X | 2k_u² = 128X^59920 < 512X^59920 = m_u·d_u; 2m_u·P = 1024·X^30020 = 1024·d_u·X^20; d_u²·D⁴ = X^80000060000 < X^200000000000 = P^(10B); 2 + 6 = 8; k_u/J_u = X^(−40) | holds | none |
| 5.21 | normalisations | X^20·√X = P^0.205; X^(−40) = P^(−0.4); P²/D² = P^(2 − 4·10^8) | consistent with the comparison | none |
| 5.21(c) vs (b) | trivial twist | orbit of 0 is {0}: η-hard only for η ≤ 1 < P^(10B); satisfies Input′ | (c) applies, the switch does not | none |

Context and generality:
- Every statement carries its standing hypotheses in its own sentence (number field, good prime, marks, killed by m, game, ready field).
- The README's generality is the collection's wherever the Lean is wider: tightness for any family of points, prescription at any finite set of primes.
- No statement is narrowed.
- `Suggested.lean` has no declarations, so it has no context to check.

## Sources

No new source was fetched and no `needs-references.toml` was written. The roadmap cites two texts:
- OAI26TSF, the manuscript: certified, author page. It is cited only in "Relation to the manuscript".
- OAI26lib, the formal library at 25d68c0: certified, author page. Its locators are file plus declaration name.

The two belong to one machine-written collection. I take the following statements to be new with them:
- marks and pins, cheap and tight sections and their spans;
- nearness and forcing, cluster sets, landing, bulk by an Eisenstein-type template;
- harvest and release, sparse sections, one conjugation;
- blocks, roots, templates and local targets, the auxiliary origin;
- games, wallets, the stage, the two steps and the headline 5.21.

The classical facts their routes use come through the supplier roadmaps:
- the ultrametric law of ρ, root location, the distribution relation;
- Siegel's lemma with congruences, the laws of local differents, division fields.

The comparison with Eisenstein's criterion cites NewtonPolygons §6.1 on main. I wrote no sentence that cites the collection alone for a classical fact.

## Ownership against open work

- Searched by object in the roadmaps on main, the 550 open roadmap PR heads (`roadmaps grep`) and the board packages. The results are in the duplication table.
- No declaration of `Suggested.lean` exists, so no fully qualified name can collide.
- `scratch/overlaps.md` reports no PR that changes this roadmap, no dropped id and no close roadmap on main. I read the five open roadmaps it lists by vocabulary and found nothing shared: EllipticCurveEnvironments (a supplier) and four from other families.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Preamble: scope | Summary; How to read the build | reworded |
| Preamble: statuses | Conventions, "Statuses and sources" | reworded |
| Preamble: class arguments and deep terms | Conventions, "Class arguments and deep terms" | reworded; the instance is cited to LocalDifferentsThroughEmbeddings §3.8(g), and the sentence that this roadmap does not state its proof is kept |
| Preamble: notation and conventions | Conventions | reworded; letters renamed for one meaning each (dictionary in Conventions) |
| Preamble: owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. From Mathlib lists IntermediateField, NumberField, Module.finrank and Submodule.span as filed; Finset.expect is not used here, since the averages it serves sit in LocalDifferentsThroughEmbeddingsPartIII §2.8, which 1.8 cites |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded (offsets ω) |
| §3 | 1.3 | reworded (tight for any family of points, the collection's generality) |
| §4 | 1.4(a)–(c) | reworded; (d) added beside (c), which follows from it |
| §5 | 1.5 | reworded (neighbour sets Z_R) |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded; NewtonPolygons as a Remark (comparison only, as filed) |
| §8 | 1.8 | cited: LocalDifferentsThroughEmbeddingsPartIII §2.8, as filed; the forms applied are stated |
| §9 | 2.9 | reworded |
| §10 | 2.10 | reworded |
| §11 | 3.11 | reworded; status "T1 given the addition used in LocalDifferentsThroughEmbeddingsPartIII §1.7(d)" kept |
| §12 | 3.12 | reworded |
| §13 | 4.13(a) | reworded; (b) added |
| §14 | 4.14 | reworded |
| §15 | 4.15 | reworded |
| §16 | 4.16 | reworded |
| §17 | 4.17(a) | reworded; (b) added |
| §18 | 5.18(a)–(c) | reworded; (d)–(e) added |
| §19 | 5.19(a) | reworded; (b) added |
| §20 | 5.20(a)–(b) | reworded; (c) added |
| §21 | 5.21(a)–(b) | reworded; (c) added; status "proved in the collection's Lean development" kept |
| §22 | Relation to the manuscript | reworded; LaTeX line numbers replaced by printed numbers and pages |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded |

The family's citations are carried as filed and converted to section ids by the family's scheme (Part I §n → EllipticCurveTorsorPoints section of minor id n; LocalDifferentsThroughEmbeddingsPartII §1(b) → its 1.3). None is re-pointed.

## Beyond the filed text

- 1.4(d), prescription at any finite set of primes. The filed §4 notes it as the Lean's form.
- 4.13(b), 4.17(b), 5.18(d)–(e), 5.19(b), 5.20(c) and 5.21(c): the ordinary request without hardness at every level n ≤ D whose prime factors lie in S, with the weak forms on its route. These are argued here; neither development states them.
- Conventions with witnesses: the cluster radius, the direction of PadIso, the sign of a pin.
- Checks beyond the three filed ones.
- Downstream consumers: AbelianTorsorPointsPartVI (1.8(a)–(b)) and the comparisons of AbelianTorsorPointsPartIII/IV.
- The "(private)" marks on Locators lines.

## Doubts about the filed text

- **LocalDifferentsThroughEmbeddingsPartIII is cited as filed but exists only as a filed target.** Its filed §§1, 5, 7 and 8 state what is used. The ids follow the family scheme and are expectations.
- **Plain slips corrected on needs lines** (carried from the design, triage C5):
  - §§4, 9 and 11 omit LocalDifferentsThroughEmbeddingsPartIII §1;
  - §19 omits LocalDifferentsThroughEmbeddingsPartII (law 7);
  - §20(b) omits Part I §9;
  - §13 has no needs line.
- **A loose bound, not a slip.** §19 bounds Σ_(s∈S)(log s + 2 log n) by L·(L + 2 log D). The sharper L + 2L·log D also holds; the filed form is kept.
- No filed statement was found false. No filed status contradicts its locator (all 23 Seed files read as text at 25d68c0, not built).
