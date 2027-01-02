# FIX-DESIGN-EllipticCurveTorsorPointsPartIII~4: report

This round repairs the design after the review REV-DESIGN-EllipticCurveTorsorPointsPartIII~3 of fcbe0e9. The review has two findings, F01 and F02. Its table calls them R01 and R02. It has no small corrections and no format notes.

Both findings are about tests in `packages/EllipticCurveTorsorPointsPartIII/design/plan.json`. Each test leaves out an exclusion that the matching README Check already has. Only `design/plan.json` changed. The README and `sources.toml` are unchanged.

A design has no `Suggested.lean`, so no Lean was elaborated and no `#check` file was needed. The review's section for the human reviewers lists no finding, and nothing was changed because of it.

## F01 (P2) — applied

The plan's 2.2 test `two_zeros` changes from "x_E − x(R)σ_E² is split with zeros (R, −R)" to "m = 1, d = 2, 2R ≠ 0: x_E − x(R)σ_E² is split with zeros (R, −R)". This is the restriction of the README Check "Two zeros" of 2.2. Because 2R ≠ 0, also R ≠ 0, so x(R) is defined.

The finding is right. Take y² = x³ − x and R = (0, 0). Then −R = R, and x_E − 0·σ_E² = x_E. Its only zero is R, and it is a double zero, so the family (R, −R) is not injective. That breaks the plan's definition of a split section and README 2.2(b). Positive control: on y² = x³ + 1 (discriminant 27 ≠ 0) take R = (0, 1). Then 3R = 0 (the tangent there is y = 1), so 2R = (0, −1) ≠ 0. The zeros of x_E are (0, ±1), which are distinct, and x_E(0) = 1.

**Same pattern elsewhere.** I compared all 27 plan tests with the README Checks. Four more tests left out an exclusion the README has, and each now carries it:

- **2.4 `two_zero_section`.** It now has the condition "c ∈ ℚ with c³ + ac + b ≠ 0, R ≠ 0 with x(R) = c (so 2R ≠ 0)". Without it, a c with c³ + ac + b = 0 makes R a two-torsion point. Then x_E − cσ_E² has a double zero and is not split, so 2.4(c) does not apply. A c ∉ ℚ breaks equivariance over ℚ.
- **2.6 `avoid_sharp`.** It now has "with 2Q ≠ 0". If 2Q = 0, then P = −Q = Q lies in s, which 2.6(a) excludes (P ∉ s). The test would then witness nothing.
- **2.9 `eigen_cost`.** It now reads "m = 3, t ≠ 0, archimedean world: fee_w(3·eig_t) ≤ 9s_w² ≤ 9a_E²max(2, C_geo)²". The factor 9 is loss_w(9), and that value holds only at an archimedean world (LocalDifferentsThroughEmbeddings §4.10(b)).
- **2.10 `point_over_K`.** It now has "φ = id, m = 1, d = 3". With these, 3 ≤ m²d and #O = 1 ≤ m²d hold. The value f(0) then lies in K, so the product formula forces H ≥ 0. For a general φ, the value f(φ(0)) need not lie in K.

The other 22 tests already carry the README's restrictions or need none. 2.3 `xE_good_prime` and 3.11 `origin` have |x(P)|_e = p², which forces P ≠ 0. The context of 3.11 fixes a pad over a good prime.

## F02 (P2) — applied

The plan's 2.7 test `strict` changes from "Q = P: δ(P)² > 0 = δ(2P)δ(0)" to "Q = P ≠ 0, ρ(P) < 1: δ(P)² > 0 = δ(2P)δ(0)". This is the restriction of the README Check "Strictness in the first identity" of 2.7.

The finding is right. At P = Q = 0, δ(0) = 0, so both sides are 0 and the claim "0 > 0" is false. For P ≠ 0, δ(P) > 0, because δ_w vanishes exactly at 0 (2.2, route of (a)).

Example: on y² = x³ + 1 at a pad over the good prime 5, take P with |x(P)| = 25. Then ρ(P) = 1/5 = δ(P), so δ(P)² = 1/25 while δ(2P)·δ(0) = 0. The hypothesis ρ(Q) < ρ(P) of 2.7(a) fails, since the two values are equal. So the Check shows that the strict inequality is needed. The test `good_prime_units` already carries "ρ(Q) < 1 = ρ(P) at a good prime".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.2 `two_zeros`, old | y² = x³ − x, R = (0, 0), m = 1, d = 2 | −R = R; x(R) = 0, so f = x_E; f(0) = 1; zero set {R}, one zero counted twice; the family has 2 indices and 1 point | false: not injective | 2R ≠ 0 added |
| 2.2 `two_zeros`, new | y² = x³ + 1, R = (0, 1); R = 0 | 2R = (0, −1) ≠ 0; zeros (0, ±1); f(0) = 1; m²d = 2 zeros. R = 0 is excluded, since 2·0 = 0 | holds | — |
| 2.7 `strict`, old | P = Q = 0 | δ(0)² = 0; δ(0)·δ(0) = 0; "0 > 0" | false | P ≠ 0, ρ(P) < 1 added |
| 2.7 `strict`, new | p = 5 on y² = x³ + 1, abs(x(P)) = 25 | ρ(P) = δ(P) = 1/5; 1/25 > 0 = δ(2P)·δ(0) | holds | — |
| 2.4 `two_zero_section`, new | a = 0, b = 1, c = 0; c = −1 (c³ + 1 = 0) | c = 0: y(R)² = 1, R = (0, ±1), 2R ≠ 0, split, ht(0) = 0, so the bound is 2·height(R) ≤ log 2 + 2(1 + N)·log max(2, C_geo). For c = −1, R = (−1, 0) is two-torsion and x_E + σ_E² has a double zero: excluded | holds; the excluded case is not split | condition added |
| 2.6 `avoid_sharp`, new | Q with 2Q ≠ 0; Q two-torsion, Q ≠ 0 | 2Q ≠ 0: P = −Q ≠ Q, so P ∉ s; #s + 2 = 3 > 2 = m²d; f(Q) = f(−Q) for f = c₀σ_E² + c₂x_E. 2Q = 0: P = Q ∈ s, against the hypothesis of 2.6(a) | holds; the excluded case is not an instance | 2Q ≠ 0 added |
| 2.9 `eigen_cost`, new | m = 3, t ≠ 0, archimedean w | loss_w(9) = 9 and fee_w(3·eig_t) ≤ 9s_w² (2.5(d)); s_w ≤ max(2, C_geo) and a_E ≥ 1, so 9s_w² ≤ 9a_E²·max(2, C_geo)² = exp(C − 1 + 2·log 3) | holds | world and t ≠ 0 added |
| 2.10 `point_over_K`, new | trivial twist, X = 0, φ = id, m = 1, d = 3 | 3 ≤ m²d = 3 and #O = 1 ≤ 3; some f ∈ S has f(0) ≠ 0 (2.6(a), 2 ≤ 3), and f(0) ∈ K; the product formula gives 0 ≤ asum winf H = H; height(0) = 0 and F = K, so the bound reads rdLog K ≤ 2(2H + adelicCost K + 1 + log[K : ℚ]) | holds | φ, m, d added |

The README Checks these tests abbreviate were checked against the same instances. They already carry every exclusion, so the README is unchanged and the plan now agrees with it.

## Checks

Dependency check (`gate --candidate`):

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 174 roadmaps, 1011 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Section check (`gate --sections`), last lines:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 65 finding(s) against ece30e3883f1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 65 findings read `UNRESOLVED: … no roadmap has that name`. By supplier:

| supplier | findings |
| --- | ---: |
| EllipticCurveEnvironmentsPartII | 19 |
| EllipticCurveTorsorPoints | 16 |
| LocalDifferentsThroughEmbeddings | 12 |
| LocalDifferentsThroughEmbeddingsPartIII | 10 |
| EllipticCurveEnvironmentsPartIII | 7 |
| SmallSectionsOnAmbientAbelianVarietiesPartIII | 1 |

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The README did not change this round, and the count and distribution are the same as last round. These 65 lines are the settled finding on the six family suppliers. An earlier repair marked it not actionable because of sequencing, and this review keeps it settled.

## Notes for the maintainer

- No README text, section id, Lean name or supplier citation changed. The consumers under `## Downstream consumers` are unaffected, and so are the two planned additions to HeightsRationalPointsAndObstructions (after §0.35 and after §5.20).
- No source was fetched or added, and `scratch/needs-references.toml` was not written.

## Beyond the filed text

Nothing was added this round. Six existing plan tests now carry the restrictions their README Checks already state.

## Filed text

none touched (the plan tests are Checks the design added, not filed statements; the filed §§2, 4, 6, 7, 9 and 10 are unchanged).
