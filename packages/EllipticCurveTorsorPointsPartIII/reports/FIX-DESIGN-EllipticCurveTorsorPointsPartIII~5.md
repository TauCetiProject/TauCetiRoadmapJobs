# FIX-DESIGN-EllipticCurveTorsorPointsPartIII~5: report

This round repairs the design after the review REV-DESIGN-EllipticCurveTorsorPointsPartIII~4 of 6ffc722. The review has one finding, F01 (P2). Its table calls it R01. It has no small corrections and no format notes. Its section for the human reviewers lists no finding, and nothing changed because of it.

Only `packages/EllipticCurveTorsorPointsPartIII/design/plan.json` changed. The README and `sources.toml` are unchanged. A design has no `Suggested.lean`, so no Lean was elaborated and no `#check` file was needed.

## F01 (P2) — applied

Plan target 2.2, clause (b): "cf split" → "cf split with zeros R for c ≠ 0". This matches README §2.2(b) and filed §2(b) ("cf is split for c ≠ 0"). The plan locator of 2.2 now also names `SplitS.factor`, `SplitS.eq_zero` and `SplitS.smul`, as the README locator line of 2.2 already does.

The finding is right. In OAI26lib, `ShaFiniteness/Section/Split.lean`, the structure `SplitS` has the field `ne : f ≠ 0` (OAI26lib Split.lean line 55). `SplitS.smul` takes `ha : a ≠ 0` (lines 80–86) and uses it to get `smul_ne_zero ha h.ne`. Counterexample to the old wording: m = 1, d = 0, f = 1, R the empty family. Then f is split, since m²d = 0 zeros are needed and f ≠ 0. But 0·f = 0 is not split.

**Same pattern elsewhere.** I searched the plan and the README for every scalar law and every "split" claim:

- **2.1 scalar law.** Plan line 19 ("|c|_w scaling") and README §2.1 (fee_w(cf) = |c|_w·fee_w f for c ∈ ℂ). This is true at c = 0 as well: fee_w(0) = 0 = |0|_w·fee_w f. No change.
- **2.2 API `IsSplitSection`.** It already has f ≠ 0. `eq_smul` ("every g vanishing at the R_i is a multiple") allows the multiple 0 for g = 0, and that is correct. No change.
- **2.4, 2.7(b), 2.7(c).** Each has f split, or f ≠ 0, among its hypotheses. In 2.7(b), fee f(P) < fee f(Q) already rules out f = 0. No change.

No other occurrence.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.2(b) scalar law, old ("cf split") | m = 1, d = 0, f = 1, R empty, c = 0 | f: 0 zeros = m²d, f ≠ 0, so split; 0·f = 0 fails the f ≠ 0 field | false | c ≠ 0 added |
| 2.2(b) scalar law, new | same f, c = 2; m = 1, d = 2, f = x_E − x(R)σ_E² with 2R ≠ 0, c = i | 2f = 2: nonzero, 0 zeros. i·f: zeros ±R, nonzero, in Sects(1, 2) (a ℂ-subspace). The factor constant becomes \|c\|_w·c_w, which is > 0 exactly when c ≠ 0, as 2.2(a) needs | holds | — |
| 2.2(b) with the factor law (agreement) | c ≠ 0, any world w | fee_w(cf) = \|c\|_w·c_w·∏δ_w(P − R_i) (2.1 scalar law), the same R_i | consistent with (a) | — |

## Checks

Dependency check (`gate --candidate`):

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
note: supplier LocalDifferentsThroughEmbeddings of EllipticCurveTorsorPointsPartIII is not in the merge order; it must be inserted before EllipticCurveTorsorPointsPartIII
depcheck: 177 roadmaps, 1048 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The `note:` line is new. LocalDifferentsThroughEmbeddings now has an open roadmap pull request. It must reach the merge order before this roadmap does. That is sequencing, not a defect of this README.

Section check (`gate --sections`), last lines:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); LocalDifferentsThroughEmbeddings (#9539 at 233d19e)
sections: 53 finding(s) against d5eef94bba1f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 53 findings read `UNRESOLVED: … no roadmap has that name`. By supplier:

| supplier | findings |
| --- | ---: |
| EllipticCurveEnvironmentsPartII | 19 |
| EllipticCurveTorsorPoints | 16 |
| LocalDifferentsThroughEmbeddingsPartIII | 10 |
| EllipticCurveEnvironmentsPartIII | 7 |
| SmallSectionsOnAmbientAbelianVarietiesPartIII | 1 |

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The 12 citations of LocalDifferentsThroughEmbeddings that were UNRESOLVED last round now resolve against its open head, which brings the count from 65 to 53. The README did not change. The remaining lines are the settled finding on the family suppliers, which an earlier repair marked not actionable because of sequencing.

## Notes for the maintainer

- No README text, section id, Lean name or supplier citation changed. The two planned additions to HeightsRationalPointsAndObstructions (after §0.35 and after §5.20) are unaffected.
- No source was fetched or added, and `scratch/needs-references.toml` was not written.
- The board now carries packages for EllipticCurveEnvironmentsPartII and PartIII, EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings and SmallSectionsOnAmbientAbelianVarietiesPartIII. LocalDifferentsThroughEmbeddingsPartIII still has no package folder. This round did not compare those designs' section ids with this README's citations. Doing that is part of the settled sequencing question.

## Beyond the filed text

Nothing was added. The plan's 2.2 locator now names three more declarations of the same file, as the README does.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §2 | 2.2(b) in `design/plan.json` (README §2.2(b) unchanged) | same: the plan now carries the filed restriction "cf is split for c ≠ 0" |
