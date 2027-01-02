# FIX-DESIGN-EllipticCurveTorsorPointsPartIII~2: report

Repair of the design (`packages/EllipticCurveTorsorPointsPartIII/design/README.md`, `design/plan.json`, `sources.toml`) after the review REV-DESIGN-EllipticCurveTorsorPointsPartIII of d896f6b (two findings, five small corrections, one format note). A design has no `Suggested.lean`, so no Lean was elaborated and no `#check` file was needed.

## F01 (P1) — not actionable in this package: it asks that the six family suppliers reach accepted designs, placed before this roadmap, before this design is completed; that is the board intake's sequencing, outside this folder, and their statements cannot be restated here (filed "Citations as filed"; what another roadmap plans is imported, never planned again)

The finding itself says the change is "one of order and not of content", and its section for the human reviewers says it "cannot be repaired inside this folder". It is not a gap: every cited statement is planned by its owner, none is missing, and none of the six is a roadmap on main or in a pull request, so no supplier addition can be written to it.

What could be done here, I did. The board has moved since the reviewed head:

- **LocalDifferentsThroughEmbeddings** now has an accepted design (board main, `packages/LocalDifferentsThroughEmbeddings/design/review.json`: accepted, 0 findings; `merge-order/ORDER.txt` line 637 on the board's main).
- **EllipticCurveTorsorPoints** (board PR #47507, head 6e37565), **EllipticCurveEnvironmentsPartII** (#47498, head 11bcfa6) and **EllipticCurveEnvironmentsPartIII** (#47484, head 8335408) have design submissions.

I opened each of these four design READMEs at those heads and checked every clause this README cites from them against what is used. Every id exists with the expected subject, and each states what is used, with hypotheses that cover the use. Among them: ECTP §2.2(a)–(c), §2.3(a), (b), (c), (e) (transport with K = ℂ, and the ρ clause at finite worlds), §2.4(a)–(b), §2.5(a) (existence of the integer called a_E here), §3.6(a)–(b) (coc(g) ∈ G_m when killed by m, 0 ∈ T(alg), algebraic points smooth), §3.7(b)–(c). ECE II §1.1(b), (d), §1.4(c), §1.5 (0 < d ≤ e, labels distinct when e = d), §1.6(a)–(b) (m_(d,d)(0) = (−1)^(b(d))), §2.7(a), (b), (d), §3.11(a)–(c), §4.14(a)–(e), §4.15(b), (d). ECE III §1.1(a), (d), (e), (g), §1.2(d) (packing with s_w²·loss_w(#I + 1)), §1.4(b), §2.8. LDTE §1.1(d), §3.8(a), (b), (g), §4.10(a)–(b), §4.11, §4.12(b)–(c). The two suppliers without a design were read in their filed forms: LocalDifferentsThroughEmbeddingsPartIII in its board issue #45885 (open, untriaged; its Layers 1–3 hold §§1–7, 8–9 and 10–12, which gives the table's 1.1–1.7, 2.8–2.9, 3.10–3.12, and §1(a), (d), §2(b), §4(b), §5(a), (d), (e) and §6 state what is used). SmallSectionsOnAmbientAbelianVarietiesPartIII was read in its triage brief (C1: Layer 3 is 3.7–3.9) and its board issue #42741.

One name was aligned with the supplier as a result. EllipticCurveEnvironmentsPartII §3.11(c) calls the bicharacter r(x + y)/(r(x)r(y)) Ω_g, and its Conventions reserve β for Part I's Hamel projection. In the route of 2.5(b) and in the contract for §3.11, β → Ω_g; the computation is unchanged.

The sentence of 2.10 that the finding names is right as it stands. The text that sends SmallSectionsOnAmbientAbelianVarietiesPartIII §8(b) through "EllipticCurveTorsorPointsPartII §§2(b) and 4(b)" is `packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/filed.md` as the board wrote it on 2026-12-22 (commit cfa2262). The filer revised the issue afterwards: board issue #42741, as it stands, writes the route of §8(b) as "LocalDifferentsThroughEmbeddingsPartIII §2(b), through the instance" and "LocalDifferentsThroughEmbeddingsPartIII §4(b)". Its *Needs:* line is "LocalDifferentsThroughEmbeddings §§1, 8, 12; LocalDifferentsThroughEmbeddingsPartIII §§2(b), 4(b)", and the issue names no part of EllipticCurveTorsorPoints. This roadmap's own filed text also says that the material of Part II "stands in LocalDifferentsThroughEmbeddingsPartIII". So the board's package copy is the older text, and the README agrees with the current one. That answers the first question for the author as well.

Section check on a scratch clone of content main with the four design READMEs committed: see "Checks" below. The citations of the four designed suppliers resolve there. What remains are the 11 citations of LocalDifferentsThroughEmbeddingsPartIII and SmallSectionsOnAmbientAbelianVarietiesPartIII, which have no design yet.

## F02 (P2) — applied

Summary, first headline: "If f ∈ Sects(m, d) vanishes at m²d distinct points R_i" → "If a nonzero f ∈ Sects(m, d) vanishes at m²d distinct points R_i". The reviewer's instance (f = 0, m = d = 1, B = 0) is excluded. The headline is now 2.4(c) (a split section has f ≠ 0, 2.2(b)). Pattern: the other two headlines, the plan's summary and the plan's 2.4 statement already carry the hypothesis.

## C01 (small correction) — applied differently

The Layer 0 end is right: on content main (4326776) HeightsRationalPointsAndObstructions Layer 0 ends with §0.35, so "after §0.24" → "(after §0.35)". The Layer 5 end is not §5.19: main's Layer 5 runs on to §5.20 "Coset-free hypersurfaces" before Layer 6, so "after §5.17g" → "(after §5.20)". Both are changed in the two entries under `## Exact supplier contracts` and in the `section` fields of the two `gaps` entries of the plan.

## Small corrections and the format note applied as asked

- C02: 2.7(c) route, "with Q = R_i and P its probe" → "with P = R_i and Q its probe", and the conclusion now reads "ρ(S_i − R_i) < ρ(Q − R_i) ≤ r".
- C03: 2.1(b) "for n ∈ ℕ" → "for n ≥ 1", and the pull-back law of 2.1(c) now opens "For n ≥ 1". The plan's 2.1 statement says the same.
- C04: the identity |lead(z)|_w = green_w([z])·exp(N_w([z])) is now derived where it is used. Off the lattice it is the first law of EllipticCurveEnvironments §4.11(c); on it lead = ε = ±1 (§2.5 there), green_w(0) = 1 and N_w(0) = 0 (§4.11(d) there). This replaces the citation of EllipticCurveTorsorPoints §2.3 in the route of 2.1(c) and in the route of 2.5(d) (there: t ≠ 0 by §4.11(c) with N_w vanishing on torsion, EllipticCurveEnvironmentsPartII §4.14(a); lead(0) = 1 = green_w(0)). 2.5's *Needs:* line, its Dependencies sentence and the plan's 2.5 prerequisites gain EllipticCurveEnvironments §4.11. The identity leaves the contract for EllipticCurveTorsorPoints §2.3, and the contract for EllipticCurveEnvironments §4.11 names the law and N_w(0) = 0. EllipticCurveTorsorPoints §2.3 stays on both *Needs:* lines, for green_w itself. The ECTP design (#47507) confirms that the identity is only a step in the route of its 2.3(b).
- C05: the route of the planned Layer 5 section is the filed route again (pattern: the plan's `detail`, the References entry and the manifest note follow). In the README's words, it runs as follows. Normalisation, with the projection formula. A common power for rational model metrics. On a normal model with M relatively nef, div s = H + Σ a_C·C and the recursion of HeightsRationalPointsAndObstructions §5.17a. At each prime, e = min a_C/m_C, Σ a_C·deg_M(C) ≥ e·deg_M(X) and sup‖s‖ ≥ |ϖ|^e. At infinity, the positive measure c₁(M_σ)^d of mass deg_M(X). Then the limit of models (§5.17b). Chambert-Loir and Thuillier's Théorème 1.4 (with L = M) stays as a "Compare". On the second question for the author: §5.17b on main defines `cycleProbabilityMeasure` = c₁(L_v)^d/deg_L Z without saying at which places, and integrates "against positive infinite mixed measures"; it has no Berkovich spaces. So the filed route, which needs only §§5.17a–5.17b, is the safer one, as the reviewer says.
- N01: "P ≠ 0 with ρ(P) < 1" in the Conventions witness "Sign of the distribution relation" and in the Check "A good prime" of 2.4. "R ≠ 0 a point with x(R) = c" in the Check "A section with two zeros". The plan's test `good_prime` says P ≠ 0. Pattern: the other witnesses with ρ(P) < 1 hold at P = 0 (2.3(b), 2.3(c)) or force P ≠ 0 (|x(P)|_e = p², ρ(P) = 1).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary headline 1 (F02) | f = 0, m = d = 1, B = 0 (reviewer's); f = c·σ_E, c ≠ 0; d = 0, f = c | f = 0 now excluded; f = cσ_E: zero R₁ = 0, Σ height = 0, and B(w) ≥ log abs_w(c) + log δ_w(Q) at a nonzero torsion Q gives asum B ≥ 0 − height(Q) = 0; d = 0: empty sum 0 ≤ asum B, as B ≥ log abs_w(c) and asum(log abs(c)) = 0 | holds with f ≠ 0 | applied |
| 2.1(b), pull-back law (C03) | n = 1; n = 2 with f = σ_E (m = d = 1); n = 0 | n = 1: f itself; n = 2: σ_E(2·) ∈ Sects(2, 1), zeros G₂, 4 = m²d, canonical value at level 2: abs(σ_E(2P))·green(2P) = δ(2P) = fee σ_E(2P); n = 0: level 0 is outside m ≥ 1 | holds for n ≥ 1 | n ≥ 1 |
| 2.1(c) route, abs(lead(z)) (C04) | z = (1, 0); z = (1/2, 0); z = 0 | ε(1, 0) = −1, abs_w = 1, green_w(0) = 1, exp N_w(0) = 1: 1 = 1; [z] ≠ 0: the first law of ECE §4.11(c) with lead = σ, green = δ; z = 0: lead(0) = ε(0) = 1 | holds | re-cited |
| 2.1 Check "weight form at the origin" (recomputed) | P = 0 | abs(f(0)) against abs(f(0)·lead(0)^d)/W(m²d, 0, 0) = abs(f(0))/1 | agree | none |
| 2.5(d), abs(lead(t̃)) = green(t) (C04) | t = 0; t ∈ G₂ nonzero, t̃ = (1/2, 0) | lead(0) = 1 = green(0); abs(σ(t̃)) = δ(t)·exp N(t), N(t) = N(2t)/4 = 0, so δ(t) = green(t) | holds | re-cited; Needs gain ECE §4.11 |
| 2.5 Check "Level 1" (recomputed) | m = 1, t = 0 | fee eig_0 = δ(P)/green(0) = δ(P) = fee σ_E | agrees with 2.3(a) | none |
| 2.5(b) route with Ω_g | m = 1, t = s = 0, g = id | Ω_g = 1, r = 1; g(eig_0(P)) = σ_E(P) = σ_E(g·P) | holds; Ω_g(mx, z) = Ω_g(x, z)^m = Ω_g(x, mz) and Ω_g(x, l) = g(φ(l₁, x₁))/φ(l₂, x₂) for P(l) = 0 (ECE II §3.11(b)–(c)) | rename only |
| 2.7(c) route (C02) | P = R_i, Q = probe, against the old P = probe, Q = R_i | new: ρ(Q − P) ≤ r < 1, hypothesis fee(R_i) < fee(probe), zero with ρ(S_i − R_i) < ρ(probe − R_i) ≤ r; old: hypothesis read fee(probe) < fee(R_i), reversed | statement holds, route corrected | applied |
| 2.7(c) distinctness (recomputed) | S_i = S_j, i ≠ j | ρ(R_i − R_j) ≤ max(ρ(R_i − S_i), ρ(S_j − R_j)) < r, against separation ≥ r | holds | none |
| Conventions witness and 2.4 Check "A good prime" (N01) | P = 0; P ≠ 0 with ρ(P) = 1/p, p good, k = 2 | P = 0: δ(0) = 0 on both sides, D undetermined; P ≠ 0: ρ(2P) = 1/p (abs(2) = 1), ρ(P − t) = 1 for the three t ≠ 0, product 1/p: D = 0 | needs P ≠ 0 | applied |
| 2.4 Check "A section with two zeros" (N01) | y² = x³ + 1, c = 0 (c³ + ac + b = 1 ≠ 0) | R = 0: x(0) = 0 = c but y(0) = 0, 2R = 0; R = (0, 1): y = 1 ≠ 0, 2R ≠ 0 (order 3), height(R) = 0 ≤ the bound | needs R ≠ 0 | applied |
| Planned Layer 0 section, position (C01) | HRPO Layer 0 on main | last unit §0.35 "Everywhere good reduction", then its Examples and Dependencies | end is after §0.35 | applied |
| Planned Layer 5 section, position (C01) | HRPO Layer 5 on main | units after §5.17g: §5.18, §5.19, §5.20 "Coset-free hypersurfaces", then Layer 6 | end is after §5.20, not §5.19 | applied differently |
| Planned Layer 5 section, restored route (C05) | ℙ¹_ℤ, M = O(1), s = a·x₀ − b·x₁, a, b coprime; s = 2x₀ − 2x₁ | coprime: no vertical part, e = 0, sup at p = 1 = abs(ϖ)⁰; recursion 0 = log max(abs a, abs b) + 0 − ∫ log abs(a − bz) dθ (Jensen: log max(abs a, abs b)); bound log max ≤ log(abs a + abs b). Non-coprime: H = [1 : 1] of height 0, vertical component at 2 with a_C = m_C = 1, e = 1, Σ a_C·deg = 1 ≥ 1, sup at 2 = abs(2)₂ = 1/2 = abs(ϖ)¹; recursion 0 = 0 + log 2 − (log 2 + 0); bound 0 ≤ 0 + log 4 + log(1/2) = log 2 | holds; vertical inequality attained | route restored |
| Planned Layer 5 section, comparison sentence | CLT Théorème 1.4 with L = M semipositive | equality h_M(D) = I(M^(d+1)) + Σ_v ∫ log‖s‖_v c₁(M)^d_v; each measure positive of mass deg_M(X), so ∫ ≤ deg_M(X)·log sup | consistent with the bound | Compare kept |

## Checks

Dependency check (`gate --candidate`):

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 953 edges, 0 problem(s)
exit 0
```

No UPWARD or CYCLE line.

Section check (`gate --sections` against content main 432677686cec): 65 findings, all `UNRESOLVED: … no roadmap has that name`. By supplier: EllipticCurveEnvironmentsPartII 19, EllipticCurveTorsorPoints 16, LocalDifferentsThroughEmbeddings 12, LocalDifferentsThroughEmbeddingsPartIII 10, EllipticCurveEnvironmentsPartIII 7, SmallSectionsOnAmbientAbelianVarietiesPartIII 1. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The added EllipticCurveEnvironments §4.11 on 2.5's *Needs:* line resolves (EllipticCurveEnvironments read at #9292, 597216f). Last lines:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 65 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are F01 (sequencing).

Section check on a scratch clone (`git clone --shared` of content main 432677686c). The design READMEs of EllipticCurveTorsorPoints (#47507), EllipticCurveEnvironmentsPartII (#47498), EllipticCurveEnvironmentsPartIII (#47484) and the accepted LocalDifferentsThroughEmbeddings were committed there under `TauCetiRoadmap/<Name>/README.md`, with a two-line `metadata.toml` each. Result: `sections: 11 finding(s) against e1d10b958ca4`, all `UNRESOLVED: … no roadmap has that name`, for LocalDifferentsThroughEmbeddingsPartIII (10: §1.5 on the *Needs:* lines of 2.3, 2.4, 2.5, 2.8 and 2.9; §1.2 of 2.9 and 2.10; §1.4 of 2.10; §§1.1 and 1.6 of 3.11) and SmallSectionsOnAmbientAbelianVarietiesPartIII (1: §3.8 of 2.10). The other 54 citations, those of the four designed suppliers, resolve. No CYCLE. Negative control on a scratch copy with `EllipticCurveTorsorPoints §§2.3 and 2.97` on 2.1's *Needs:* line: 12 findings, the new one being `EllipticCurveTorsorPoints §2.97: not in the README`, so the clone check reads the supplier designs.

Other checks: the design lane's `validate_plan` on `design/plan.json` returns `[]`. The README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids) give 0 each. `tauceti-roadmap signs` gives 0 problems. `sources check` on `sources.toml` gives 0 problems.

## Suspicious text

None. The review and the fetched issues were read as data.

## For the maintainer

- Sequencing (F01): this design needs, before it, the accepted designs of EllipticCurveTorsorPoints (#47507), EllipticCurveEnvironmentsPartII (#47498), EllipticCurveEnvironmentsPartIII (#47484), LocalDifferentsThroughEmbeddingsPartIII (board issue #45885, untriaged, no package folder) and SmallSectionsOnAmbientAbelianVarietiesPartIII (triaged, no design). LocalDifferentsThroughEmbeddings is now accepted (ORDER line 637 on the board's main). The local `merge-order/ORDER.txt` of this checkout does not have that line yet.
- `packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/filed.md` predates the filer's revision of issue #42741. The current issue routes §8(b) through LocalDifferentsThroughEmbeddingsPartIII and no longer cites any part of EllipticCurveTorsorPoints. The older copy also cites "EllipticCurveTorsorPointsPartIII §11(e)" from its §9, which would make a roadmap-level two-way edge with this roadmap's 2.10. The current issue has no such citation (this README lists SmallSectionsOnAmbientAbelianVarietiesPartIV as the consumer of 3.11(e)). Its design should be written from the current issue.
- Two board packages plan an addition at the end of HeightsRationalPointsAndObstructions Layer 0: this one, and the EllipticCurveTorsorPoints design (its §0.36, Cauchy–Schwarz). The second to merge renumbers its unit and its citations.
- No name that another roadmap cites changed. The section ids are unchanged; the only renamed symbol is the route-internal Ω_g.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1 (b), pull-back law of (c) | 2.1(b), 2.1(c) | corrected: REV-DESIGN-EllipticCurveTorsorPointsPartIII/C03. Filed "f(n·) ∈ Sects(mn, d) for f ∈ Sects(m, d)" and "fee_w of f(n·) at P is fee_w f(nP)", now "for n ≥ 1". The filed "Let m ≥ 1" leaves level 0 undefined, so nothing the filed text defines is lost |
| §1 route of (c) | 2.1, Route (c) | reworded (C04): the lead identity is cited to EllipticCurveEnvironments §§2.5 and 4.11 instead of the supplier's route. Filed Needs (EllipticCurveEnvironments §11) already cover it |
| §4 Checks and convention witness | 2.4, Checks; Conventions | the design's own Checks (not filed), now with P ≠ 0 and R ≠ 0 (N01) |
| §4, filer's addition to HeightsRationalPointsAndObstructions §0.24 | Exact supplier contracts, first planned section | same statement; placed at the end of Layer 0 (after §0.35) by the addition rules (C01) |
| §4, filer's addition to HeightsRationalPointsAndObstructions §5.17b | Exact supplier contracts, second planned section | same statement; placed at the end of Layer 5 (after §5.20) (C01); its route is the filed route again, reworded (C05); Chambert-Loir–Thuillier kept as a comparison |
| §5 route of (d) | 2.5, Route (d) | reworded (C04), now closer to the filed "lead is ±1 on ℤ² and σ off it" |
| §7 route of (c) | 2.7, Route (c) | the filed route names no roles; the README's letters corrected (C02) |
| Summary (end goal) | Summary | not a filed statement; first headline gains "nonzero" (F02) |

## Beyond the filed text

The citation of EllipticCurveEnvironments §§2.5 and 4.11(c)–(d) for the lead identity in 2.1 and 2.5. The name Ω_g, the supplier's, in the route of 2.5(b). The comparison sentence with Chambert-Loir–Thuillier Théorème 1.4 (L = M) in the planned Layer 5 section, which replaces its use as the route. The ℙ¹ instances of the adversarial table (not written into the README).

## Doubts about the filed text

None.
