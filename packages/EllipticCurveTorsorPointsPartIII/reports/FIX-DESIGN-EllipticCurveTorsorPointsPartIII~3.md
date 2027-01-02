# FIX-DESIGN-EllipticCurveTorsorPointsPartIII~3: report

This round repairs the design (`packages/EllipticCurveTorsorPointsPartIII/design/README.md` and `sources.toml`) after the review REV-DESIGN-EllipticCurveTorsorPointsPartIII~2 of ea4a025. The review has one finding (F01, which its summary calls R01), two small corrections and one format note. `design/plan.json` needed no change. A design has no `Suggested.lean`, so no Lean was elaborated and no `#check` file was needed. The review's section for the human reviewers lists no finding, and nothing was changed because of it.

## F01 (P2) — applied

Summary, second paragraph: "they form a space Sects(m, d) of dimension m²d" → "they form a space Sects(m, d) of dimension m²d when d ≥ 1 (the constants when d = 0)". Since m ≥ 1, the condition d ≥ 1 is the same as m²d > 0. This now agrees with 2.1(a), with the Check "Degree 0" of 2.1 and with filed §1 ("dim Sects(m, d) = m²d when m²d > 0").

Same pattern elsewhere: every other dimension claim was checked. They are 2.1(a), its Checks, 2.5(c) ("a space of dimension m²", that is d = 1), the Check "Level 2" of 2.5, the Check of 2.6 (dim Sects(1, 4) = 4), the plan's 2.1 statement and api, and the plan's test `degree_zero`. Each one already has d ≥ 1 or says m²d > 0. The plan's summary gives no dimension.

## Small corrections and the format note

All three were applied. None is disputed.

- **C01.** In the second headline of the Summary, "the twist-equivariant sections in Sects(m, 1) with fee ≤ 1 …" now reads "the sections in Sects(m, 1) that are twist-equivariant over ℚ and have fee ≤ 1 …". This matches 2.9(a), the plan's 2.9 statement ("twist-equivariant over ℚ") and filed §9(a) ("equivariant over ℚ … for the twisted action"). No other occurrence of "twist-equivariant" leaves the field unsaid where it matters: the route of 2.9 says "over K" on purpose, and 2.8 says "over ℚ".
- **C02.** The review offered two options for 3.11, and I took the second: the route of (d) now cites the avoidance clause, so EllipticCurveEnvironmentsPartIII §1.2 serves that route. The reason is that the filed route of §11(d) names "avoidance §2(a)", which is EllipticCurveEnvironmentsPartIII §1.2(a) in that design's numbering. The filed *Needs* line also has "EllipticCurveEnvironmentsPartIII §§1–2", and the filed citations are carried as filed.
  - The new route of (d) runs as follows. |n|_e = 1 gives n ≥ 1. The n² points of G_n are pairwise at ρ_e = 1 (§1.1(e) there), and s_e = 1 at a good prime (EllipticCurveEnvironmentsPartII §4.14(b)). Avoidance with L = 1, against the #ι < n² points P_i, gives Q ∈ G_n with δ_e(Q − P_i) ≥ 1. Since δ_e = ρ_e ≤ 1 there (EllipticCurveEnvironmentsPartII §§2.7(a) and 4.14(c)), ρ_e(Q − P_i) = 1.
  - I read avoidance at its id in the EllipticCurveEnvironmentsPartIII design, at the head 25080d5 of its board design pull request: "§1.2(a) *Avoidance*", with the hypotheses used here.
  - The contract for EllipticCurveEnvironmentsPartIII §1.2 now states avoidance as well as packing.
  - The *Needs* line of 3.11, its Dependencies sentence and the plan's 3.11 prerequisites are unchanged and are now all used.
  - For 2.4, the *Needs* line goes from "EllipticCurveEnvironmentsPartIII §§1.1 and 1.2" to "EllipticCurveEnvironmentsPartIII §1.2; … ; and, for the Check at a good prime only, EllipticCurveEnvironmentsPartIII §1.1". This follows the form of 2.1 ("for clause (d) only"). The layer's Dependencies sentence says the same. The plan's 2.4 prerequisites still include §1.1, which the Check uses.
- **N01.** In `sources.toml`, chambertloirthuillier2009 now has `year = 2009` (it was 2006). Crossref gives Annales de l'Institut Fourier 59 (2009), 977–1014, DOI 10.5802/aif.2454. I added `doi = "10.5802/aif.2454"` beside the arXiv id, so the published and preprint versions form one entry. The version_note now says that 2006 is the year of the arXiv deposit.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, dim Sects(m, d) (F01) | d = 0, any m; m = d = 1; m = 1, d = 2; m = 2, d = 1 | constants, dim 1 (the formula would give m²·0 = 0); ℂ·σ_E, 1 = 1; σ_E², x_E, 2 = 2; four eig_t, 4 = 4 | the new wording holds in every case | applied |
| Summary, headline 2 "over ℚ" (C01) | m = 1, K = ℚ, trivial twist; the reading "over K" | a_E²·σ_E is equivariant over every field, its fee is ≤ 1 at finite worlds and ≤ e^C archimedean, small for H ≥ 100 + C (Check of 2.9). Over K, the a_E²·m·eig_t already span with no traces: a weaker claim | now equal to 2.9(c) and filed §9 | applied |
| 3.11(d), avoidance route (C02) | n = 1, ι = ∅; n = 2 at p ≥ 5, P_i the three nonzero points of G₂; #ι = n² = 4, P_i = G₂; P₁ with ρ(P₁ − τ₀) < 1 | #K = 0 < 1 = #I gives Q = 0; Q = 0: δ(0 − P_i)·1²·1 = ρ(P_i) = 1 ≥ 1; #K < #I fails, no Q, as the Check "count is sharp" says; any τ ≠ τ₀ has ρ(τ − P₁) = max(1, ρ(τ₀ − P₁)) = 1 | holds; the hypotheses of avoidance are met with L = 1, s_e = 1 | route re-cited |
| 3.11(d), n ≥ 1 | n = 0 | abs(0)_e = 0 ≠ 1, so excluded; for n ≥ 1, #G_n = n² (EllipticCurveEnvironments §1.1) | holds | stated in the route |
| 2.4 *Needs* (C02) | each route item against EllipticCurveEnvironmentsPartIII | (a), (b), (d) cite none; (c) cites packing §1.2(d), whose bound 1/(s_w²·loss_w(#ι + 1)) = exp(−L(w)) matches; the Check at a good prime uses §1.1(d) (ρ(2P) = ρ(P), abs(2) = 1) and §1.1(e) (ρ(t) = 1 for t ∈ G₂ ∖ 0) | §1.2 serves the route, §1.1 the Check alone | qualified |
| Contract, EllipticCurveEnvironmentsPartIII §1.2 | against that design at 25080d5 | §1.2(a) has the same families, #K < #I, L ≥ 1, separation 1 ≤ ρ·L, and conclusion 1 ≤ δ·s²·L; §1.2(d) has the same packing bound | agrees | avoidance stated |
| Manifest, year of chambertloirthuillier2009 (N01) | Crossref on the title | DOI 10.5802/aif.2454, vol. 59, pp. 977–1014, issued 2009; arXiv math/0612556 is from 2006-12 | 2009 | applied |

## Checks

Dependency check (`gate --candidate`):

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 953 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections`), last lines:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 65 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 65 findings are `UNRESOLVED: … no roadmap has that name`. By supplier: EllipticCurveEnvironmentsPartII 19, EllipticCurveTorsorPoints 16, LocalDifferentsThroughEmbeddings 12, LocalDifferentsThroughEmbeddingsPartIII 10, EllipticCurveEnvironmentsPartIII 7, SmallSectionsOnAmbientAbelianVarietiesPartIII 1. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

These are the same count and distribution as the last round, and they are the finding on the six family suppliers. The last repair marked that finding not actionable (sequencing), and this review accepts it as settled. On 2.4's line the gate still reads both EllipticCurveEnvironmentsPartIII §1.2 and the qualified §1.1.

## Notes for the maintainer

- No name, section id or clause that another roadmap cites has changed. The consumers listed under `## Downstream consumers` are unaffected.
- Ownership against open pull requests: this round adds no construction, so there was nothing new to check.
- No passage in the review or in the texts read was suspicious.

## Beyond the filed text

- The contract for EllipticCurveEnvironmentsPartIII §1.2 states the avoidance clause in full. It is the supplier's own statement, used by the route of 3.11(d).
- The DOI of the article of Chambert-Loir and Thuillier is in the manifest.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | outcome |
| --- | --- | --- |
| §1 (dimension of Sects(m, d)) | 2.1(a); Summary | same: the Summary now carries the filed condition m²d > 0, as d ≥ 1 |
| §4 (*Needs*: EllipticCurveEnvironmentsPartIII §§1–2) | 2.4 *Needs* and Dependencies | same: §1.2 kept for the route and §1.1 for the Check at a good prime |
| §9(a) (small sections equivariant over ℚ for the twisted action) | 2.9(a); Summary | same: the Summary now says "over ℚ" |
| §11(d) route ("§1(e), avoidance §2(a)") | 3.11 route of (d) | same: the filed avoidance citation is restored as EllipticCurveEnvironmentsPartIII §1.2(a) |
