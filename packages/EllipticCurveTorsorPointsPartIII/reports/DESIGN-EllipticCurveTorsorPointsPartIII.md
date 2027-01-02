# DESIGN-EllipticCurveTorsorPointsPartIII: report

## What the design covers

`packages/EllipticCurveTorsorPointsPartIII/design/README.md` and `design/plan.json` design Part III of the family filed as board issue #42645: 2 layers, 11 sections, ids 2.1–2.10 (Layer 2, filed §§1–10) and 3.11 (Layer 3, filed §11), with the filed § number as minor id and the layer numbers the filed text gives (there is no Layer 1, as filed; triage C1). The filed §12 is the closing section "Relation to the manuscript". Validator: `design.validate_plan` returns `[]`; `design_summary`: "design of EllipticCurveTorsorPointsPartIII: 2 layers, 11 targets, 27 tests, 2 gaps (2 for suppliers)".

- **Layer 2, sections of theta bundles on the curve** (filed §§1–10): raise, lower, Sects(m, d), its algebra and the canonical value fee with its laws (2.1(a)–(c)), plus the new clause 2.1(d) (triage G2): Sects(1, d) is the Riemann–Roch space L(d·O) of y² = x³ + ax + b over ℂ, with the value at the origin the leading coefficient; factorisation, split sections, prescribed zeros (2.2); σ_E, x_E, even degrees at good primes, paired translation (2.3); balance, the distribution relation, the headline bound of the total height of zeros and its archimedean form (2.4); eigen-sections, their transport, basis and canonical values, lowered Weierstrass monomials and spanning at cost C (2.5); avoidance, the pencil, evaluation of products (2.6); roots near approximate roots (2.7); twisted conjugation, untwisting, traces and descent (2.8); small sections and the headline SmallSpan (2.9); the relative span (as the instance of its owner) and the headline root-discriminant bound (2.10).
- **Layer 3** (filed §11): Green values at a good pad, Green scaling, grids at a good pad, transport along PadIso (3.11).
- **Relation to the manuscript** (filed §12), with the locators of triage C2 checked against the extraction.

**Departures from the triage brief, because the filed text changed after the triage.** The worker re-read board issue #42645 for this job (the working copy of `filed.md` differs from the committed one). The current filed text:
- says that the material of Part II "stands in LocalDifferentsThroughEmbeddingsPartIII" and cites that name, §§1(a), 1(d), 2(b), 4(b), 5(a), 5(d)–(e), 6, where the triage cited EllipticCurveTorsorPointsPartII. LocalDifferentsThroughEmbeddingsPartIII exists as board target #45885 (filed 2026-12-26, state available, not yet triaged); I read its issue text and every cited clause is there with the cited content (§1(a) representative pads, §1(d) PadIso and the transport to a representative, §2(b) small integers spanning K, §4(b) the world form of the root discriminant, §5(a) equivariance and conjugates, §5(d)–(e) traces and descent, §6 scaling in world form). The citations are carried as filed, in the family's section ids 1.1, 1.2, 1.4, 1.5, 1.6. The EllipticCurveTorsorPointsPartII design job (#43349) is blocked on the board.
- names SmallSectionsOnAmbientAbelianVarietiesPartIII §8(a)–(b) as the owner of the span and root discriminant of the field of a point and states filed §10(a) as "SmallSectionsOnAmbientAbelianVarietiesPartIII §8(a) for the twisted action". The triage's G1 (this roadmap owns the general orbit lemma as a new 2.10a) rested on the old direction of supply, in which SmallSectionsOnAmbientAbelianVarietiesPartIII cited this part. I read its current issue text (#42741): it no longer cites any part of EllipticCurveTorsorPoints (its §8 cites LocalDifferentsThroughEmbeddings §§1, 8, 12 and LocalDifferentsThroughEmbeddingsPartIII §§2(b), 4(b) only). So it is a supplier, there is no cycle, and G1 is dropped: 2.10(a) is carried as the instance of SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(a) and 2.10(b) applies §3.8(b) as the filed route does. No 2.10a is added.
- Statuses (triage C3): the LocalDifferentsThroughEmbeddings design (submitted, in its second fix round) states 3.8(g), "The class holds", so 2.9(c) and 2.10(b) are written T1 with the filed facts kept in words (the route uses the instance, the collection proves it by a closed term, this roadmap does not state its proof, only the approximation statement is used). See the Filed text table.

Choices recorded in the Conventions: the suppliers' section ids, in a table, all by the minor-id convention of the family's triages (EllipticCurveTorsorPoints triage C1: 1.1, 2.2–2.5, 3.6–3.13, 4.14–4.17; EllipticCurveEnvironmentsPartII and PartIII triages C1; LocalDifferentsThroughEmbeddings design Conventions; SmallSectionsOnAmbientAbelianVarietiesPartIII triage C1: 1.1–1.4, 2.5–2.6, 3.7–3.9; LocalDifferentsThroughEmbeddingsPartIII, untriaged, by the same convention from its filed layers); the canonical value depends on (m, d); the homonyms of triage C5.

## Adversarial pass

Absolute values are written abs_w(·) in the table; δ, ρ, s are at the world in question.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.1(a) dimension | m = 1, 2; d = 0, 1, 2 | Sects(m, 0) = constants, dim 1 vs m²·0 = 0; Sects(1, 1) = ℂσ_E, dim 1 = 1; Sects(1, 2) = span(σ_E², x_E), dim 2 = 2 | formula needs m²d > 0, as stated | Checks added |
| 2.1(a) lower∘raise, raise∘lower | x = P̃ + l | raise(lower F)(x) = F(P̃)·lead(mx)^d/lead(mP̃)^d; F(x) = μ(l, P̃)^(m²d)F(P̃) and lead(mx)^d = μ(ml, mP̃)^d·lead(mP̃)^d = μ(l, P̃)^(m²d)·lead(mP̃)^d | inverse bijection | route made explicit |
| 2.1(b) pull-back | f = σ_E, n = k | σ_E(k·) ∈ Sects(k, 1), zeros G_k, k² = m²d with m = k, d = 1 | holds | used in 2.4(b) |
| 2.1(c) weight form | P = 0; general x | at 0: abs_w(f(0)) both sides (lead(0) = 1, W = 1 on torsion); general: abs_w(lead(mx)^d) = green(m[x])^d·exp(d·N(m[x])) = green^d·exp(m²d·N([x])) = green^d·W(m²d, 0, x) | holds | Check added |
| 2.1(c) sum law | s empty; s = {1, 2} at archimedean | fee(0) = 0 ≤ loss(0)·r = 0; abs(f₁ + f₂) ≤ 2r | holds (r ≥ 0 needed for s empty) | none |
| 2.1(d) Riemann–Roch | d = 0, 1, 2, 3, 4 | weights {0}, {0}, {0, 2}, {0, 2, 3}, {0, 2, 3, 4}; f(0) = c₀, 0, c₂, −c₃, c₄; monomials 1; 1; 1, x; 1, x, y; 1, x, y, x² match Tau Ceti's xʲ (2j ≤ d), xʲy (2j + 3 ≤ d); dimensions 1, 1, 2, 3, 4 | holds | clause written; Checks added |
| 2.1(d) value at 0 | x with value 0 at 0 | c₀σ_E² + c₂x_E = x off 0 forces c₀ = 0, c₂ = 1, value 1 at 0 ≠ 0 | wrong variant excluded | Check added |
| 2.2(a) factorisation | σ_E | c_w = 1, zero 0, fee = δ(P − 0) | holds | Check |
| 2.2(b) uniqueness | g − f split vanishing at extra P | m²d + 1 zeros against (a) | holds | none |
| 2.2(c) Abel condition | m = d = 1, R₁ = R ≠ 0; R₁ = 0; m = 1, d = 2, (R, −R) | no section of ℂσ_E vanishes only at R; σ_E; x_E − x(R)σ_E² vanishes exactly at ±R, value 1 at 0 | Σ R_i = 0 needed and sufficient | Checks added |
| 2.3(a) fee of σ_E | P = 0, P ≠ 0 | 0·1 = 0 = δ(0); 1·δ(P) | holds | convention witness |
| 2.3(b) x_E | P = 0; good pad, abs_e(x(P)) = p² | fee(0) = 1 ≤ s; δ² abs(x) = p⁻²·p² = 1 | holds | convention witness |
| 2.3(d) pair | A = 0 | c(P, 0) = 1, green(0) = 1: pair = f·g, identity = product law | holds | Check added |
| 2.3(d) fee identity | general | abs(f(P+A))·abs(g(P−A))·abs(c)^d·green(P)^(2d)·green(A)^(2d) = abs(f(P+A))·abs(g(P−A))·(green(P+A)green(P−A))^d | holds by ECTP I §2.3(c) | none |
| 2.4(a) balance | Q torsion, not a zero | asum C = 0 − d·0 + Σ height(R_i) (product formula; height(mQ) = 0; height(Q − R_i) = height(R_i)) | holds | none |
| 2.4(b) distribution | k = 1; k = 2 at a good pad over p ≠ 2 with ρ(P) < 1 | G₁ = {0}: D = 0; ρ(2P) = ρ(P), ρ(P − t) = 1 for t ≠ 0 in G₂: product ρ(P)·1·1·1 = ρ(P), D = 0 | holds | Checks and witness added |
| 2.4(c) headline | f = x_E − cσ_E², c ∈ ℚ, c³ + ac + b ≠ 0 | fee ≤ loss(2)·s²·max(1, abs(c)) off 0, = 1 at 0; asum B = log 2 + 2(1 + N)·log max(2, C_geo) + ht(c); 2·height(R) ≤ that | consistent with ĥ_(0)(R) = ½h(x(R)) + O(1) | Check added |
| 2.4(c) limit step | k² C ≤ k² B + #ι(L + D) | asum D = 0, asum L = 2(1 + N)log max(2, C_geo) + log(#ι + 1) finite; error #ι·asum L/k² → 0 | holds | none |
| 2.4(d) | B = winf H | asum = H; fee ≤ 1 = exp(0) at finite worlds | holds | none |
| 2.5(a) eigen-sections | m = 1, t = 0; m = 2, t = 0 | eig_0 = σ/lead = σ_E; zeros of eig_0 at level 2: 2P = 0, four points = m²d | holds | Checks added |
| 2.5(c) basis | m = 2 | 4 characters χ₂(t, ·) with values ±1, distinct; dim Sects(2, 1) = 4 | holds | Check |
| 2.5(d) bound on abs(m) | t = 0; t ≠ 0 archimedean; t ≠ 0 finite | abs(m) ≤ loss(m²), 1 ≤ s; m ≤ m²ρ(t) ≤ m²sδ(t); ρ(t) < abs(m) would give ρ(mt) = abs(m)ρ(t) = 0 | holds | none |
| 2.5(e) monomials | m = 1, d = 2 | lowered σ², X are σ_E², x_E, fee ≤ s⁴ | holds | none |
| 2.5(f) constant | d = 0; d = 1 | constant 1, fee 1 ≤ e⁰; a_E²σ_E: fee ≤ (abs(a_E)s)² ≤ 1 finite, ≤ (a_E max(2, C_geo))² archimedean | holds | Check added |
| 2.6(a) avoidance | m = 1, d = 2, s = {Q}, P = −Q | every f has f(Q) = f(−Q): no f; #s + 2 = 3 > 2 | hypothesis sharp | Check added |
| 2.6(c) pencil | V = Sects(1, 2), n = 2 and n = 3 | products span σ_E⁴, σ_E²x_E, x_E²: dim 3 < 4; for n = 3, dim 5 reached | d < n needed | Check added |
| 2.6(d) | #ι = 1, m²d = 2 | 1 + 3 ≤ 4; f, g with fg(P₁) = 1 | holds | none |
| 2.7(a) first identity | Q = P with 0 < ρ(P) < 1 | δ(P)² > 0, δ(2P)δ(0) = 0 | strict ρ(Q) < ρ(P) needed | Check added |
| 2.7(a) good pad | ρ(Q) < 1 = ρ(P) | δ(P + Q)δ(P − Q) = 1, both ≤ 1, so both 1 | holds | Check added |
| 2.8(a) | coc in G₂ | 2·twist_g(P) = g·(2P) + 2coc(g) = g·(2P) | holds | Check added; route rewritten (translate then conjugate) |
| 2.8(b) fee transport | twisted conjugate at twist_g P | value g(f(P)); abs_w(g(z)) = abs_(w·g)(z); green_w(g·(mP)) = green_(w·g)(mP) | holds | route cites ECTP I §2.3(e) with K = ℂ |
| 2.9(c) constant | m = 1, K = ℚ, trivial twist; m = 3 | adelicCost ℚ = 100; a_E²σ_E small for H ≥ 100 + C; a_E²·9·s² ≤ exp(C − 1 + 2 log 3) = 9a_E² max(2, C_geo)² | holds | Checks added |
| 2.9(c) trace bound | n = [K : ℚ] terms | n·e^(adelicCost K + 1)·exp(C − 1 + 2 log m) = exp(log n + adelicCost K + C + 2 log m) | equals the threshold | none |
| 2.10(b) | trivial twist, X = 0, m = 1, d = 3 | f(0) ∈ K, product formula forces H ≥ 0; bound 2(2H + adelicCost K + 1 + log n) ≥ adelicCost K ≥ rdLog K | consistent | Check added |
| 2.10(b) count | m²d = 2, #O = 2 | 2 + 3 = 5 > 4 | hypothesis 3 ≤ m²d needed with #O ≤ m²d | Check added |
| 2.10(b) asum | B = winf H − d·log green(mφX) | asum B = H + d·height(mφX) = H + m²d·height(φX); asum(2B) doubles | matches the filed constant | none |
| 3.11(a) | P = 0; abs_e(x(P)) = p² | 1 = abs_e(1); abs(x/y) = p²/p³ = p⁻¹ = ρ | holds | Check added |
| 3.11(c) | n = 0, 1 | G₀ = T²: τ = P; G₁: τ = 0 | holds | Check added |
| 3.11(d) | #ι = n², P_i the grid points | every Q ∈ G_n meets ρ(Q − Q) = 0 | #ι < n² sharp | Check added |
| 3.11(b) | f(w) = −n log green_w(P) | realised by z⁻ⁿ (abs_e(z⁻ⁿ) = green^(−n)); asum f = n·height(P) | holds | none |
| Addition, §5.17b form | ℙ¹, s = ax₀ − bx₁ | height of [b : a] = log max(abs a, abs b); sup at ∞ = abs a + abs b; finite sups 1 | log max ≤ log(abs a + abs b) | carried in the contract |
| Addition, elliptic case | M = O(N(0)) | I(M; div s) = N·Σĥ(R_i), deg = N, I(M², E) = 0 | Σĥ(R_i) ≤ Σ n_v b_v | carried |

Context and generality (items 2–3 of the pass): every statement is over the same E (a metrized theta model over ℤ-coefficients), with m ≥ 1 where the filed text has it; nothing is narrowed to good primes except where the filed statement is about a pad over a good prime (2.3(c), 3.11(a), (c), (d)). Duplication by object (item 9): the Tau Ceti Riemann–Roch spaces are cited, not restated (2.1(d) is a comparison); the Néron-function forms of 2.4 are planned as additions to their owner, not here; no other object of this roadmap is in Mathlib, Tau Ceti, main or the open pull requests (ownership search below).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None. The manuscript's statements for abelian varieties of any dimension (its Lemmas 2.13 and 2.16) belong to the SmallSections and AmbientAbelianVarieties families on the board; Scope and ownership says this roadmap does not treat them.

## Gaps (planned supplier additions)

Both are the filer's additions to HeightsRationalPointsAndObstructions (on main, earlier in the order), carried as filed and reworded; neither is a route input (filed: "the route does not use the additions"), so they appear in 2.4's Compare paragraph and the supplier contracts, not on a Needs line.

- `gap:hrpo-neron-translation-distribution`: supplier HeightsRationalPointsAndObstructions, a new section at the end of its Layer 0 (after §0.24): the translation law of Néron functions on an abelian variety, and on an elliptic curve the translate form of the canonical metric of a section of O(N·(0)) and the distribution relation, with the stated global sums of the constants.
- `gap:hrpo-height-of-divisor-of-section`: supplier HeightsRationalPointsAndObstructions, a new section at the end of its Layer 5 (after §5.17g): I(M^d; div s) ≤ I(M^(d+1); X) + deg_M(X)·Σ_v n_v log sup‖s‖_v, with the abelian vanishing and the elliptic case.

## Merge order and open pull requests

The design-stage depcheck places the roadmap after EllipticCurveEnvironments (the last supplier it knows). Suppliers and their state:

- On main: HeightsRationalPointsAndObstructions (§§0.23, 0.24, 1.18, 5.17a, 5.17b, 5.17g kept at the heads of its open revisions #3027, #6810, #7685 and #8224), EllipticFunctionsLiouvilleTheory (§3.2), EllipticCurves (§4.2), CanonicalModelsAndGonality (§3.7, kept at #6810), TateShafarevichFiniteness (the end goal).
- Open pull request adding a new roadmap: EllipticCurveEnvironments (#9292; its README at the head was read, ids 1.1–4.14); PressureLawsAndTaggedPackets (#7656), named only in the Conventions for rdLog = R_K.
- Board only (no design accepted, not in ORDER.txt): EllipticCurveTorsorPoints (design claimed, #43338), EllipticCurveEnvironmentsPartII (#43332, claimed), EllipticCurveEnvironmentsPartIII (#43328, claimed), LocalDifferentsThroughEmbeddings (design submitted; fix round 2 claimed; its design README, read on the board, defines 1.1, 3.8 with (g), 4.10–4.12), LocalDifferentsThroughEmbeddingsPartIII (target #45885, untriaged), SmallSectionsOnAmbientAbelianVarietiesPartIII (design available, #43397). The intake must place all of them before this roadmap.
- `roadmaps overlaps` on the suppliers on main and on EllipticCurveEnvironments: no id this design cites is dropped by an open pull request. `roadmaps overlaps EllipticCurveTorsorPointsPartIII` does not apply (the roadmap is not in a pull request).
- Ownership against open pull requests: checked by object with `roadmaps grep` (distribution relation, translation law, split section, height of the divisor of a section, total height, sections of theta bundles; the 171 open roadmap pull requests listed for this job and main): no other owner of these objects; the distribution relations found (ModularSymbolsPadicLFunctions, ColemanIntegration) are for p-adic distributions, another object.

## Dependency-check output

```
candidate: EllipticCurveTorsorPointsPartIII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 953 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The depcheck ignores the board-only names, so it does not see those edges.

## Section-check output

`gate --sections` on the design README, against content main 0385967eca9b, EllipticCurveEnvironments read at #9292 (597216f): 65 findings, all `UNRESOLVED: … no roadmap has that name`, for the six board-only family suppliers: EllipticCurveEnvironmentsPartII 19, EllipticCurveTorsorPoints 16, LocalDifferentsThroughEmbeddings 12, LocalDifferentsThroughEmbeddingsPartIII 10, EllipticCurveEnvironmentsPartIII 7, SmallSectionsOnAmbientAbelianVarietiesPartIII 1. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no finding on a citation of a roadmap on main or of EllipticCurveEnvironments.

These are sequencing, not defects of the text: the cited parts exist only as board targets or designs, their section ids are those their triages (or, for LocalDifferentsThroughEmbeddings, its design) give, and they resolve once those designs land and are packaged. Stating their statements here would plan them a second time against their own triages. Negative control: a bogus `EllipticCurveEnvironments §4.97` on the 2.1 Needs line is reported "not in the README".

A finding of my own while running the check: the first run reported nothing for EllipticCurveTorsorPoints at all, even for a bogus `EllipticCurveTorsorPoints §2.97`. The content repository's reader treats an unknown CamelCase name written before a locator word (I had written "EllipticCurveTorsorPoints §2.3, Remark") as a bibliography source and drops every citation of it. I reworded those two places ("the Remark of EllipticCurveTorsorPoints §2.3", "the Check of …"); the EllipticCurveTorsorPoints citations are now read (the 16 lines above).

Other checks: `depgraph.sign_problems` (the six family names added to the known names) 0; the worker's README scans all ok (the `no_imports` scan is for Lean files); `roadmaps resolve` lists only the board-only names; every backticked name is a pinned Mathlib or Tau Ceti declaration, each read in its file; `manifest_text_problems` [].

## Sources

- OAI26TSF (the manuscript, M2) and OAI26lib (the formal library) were read from the authors' repository at commit 25d68c0, the manifest's entries (certified, author-page). The locators of C2 were checked against the extraction: §2.2 heading and Definition 2.7 on printed p. 20 (OAI26TSF lines 967, 971), Definitions 2.9 and 2.10 and the bound after 2.10 on p. 22 (lines 1047, 1066–1074), §2.4 and Lemma 2.13 on p. 28 (lines 1373, 1381), §2.6 on p. 33 (line 1626), Lemma 2.16 on p. 34 (line 1658); running heads give printed page = page position.
- OAI26lib: the 18 restated files, RankCircuits/Place/Complete.lean and ShaAV/Seed/Ram/Orbit.lean were found in the sources cache; every declaration the Locators lines name is in its file; none of these files contains `sorry`, `admit` or an `axiom` (the one hit, in Section/Eigen.lean, is the word "admit" in a docstring). I read the statements of SplitS.sum_height_le, SplitS.sum_height_le_arch, SmallS, SmallSpan, smallSpan_of_split_field, orbit_span, orbit_discr_eval, section_discr, green_realize, green_scale, and the definitions raiseS, Sects, lowerS, feeS: each matches the filed statement.
- chambertloirthuillier2009 is kept for the HeightsRationalPointsAndObstructions Layer 5 addition (Théorème 1.4, the divisor formula, which the manuscript cites for its bound after Definition 2.10).
- `cited_for` of the three entries now gives design ids. No text was missing; no `needs-references.toml` was written.
- Classical facts in text I wrote: the theorem of the cube and the uniqueness of canonical metrics (in the addition's route) are cited through HeightsRationalPointsAndObstructions §0.23, which cites Gubler 2002 and the cube; the divisor identity [k]*(0) = Σ(t) through Tau Ceti; the Riemann–Roch spaces through Tau Ceti. The distribution relation of Néron functions is classical (it is in Lang's and Silverman's books); I did not fetch a book I could not read legally, and the addition cites it through HeightsRationalPointsAndObstructions §0.24 and its route. The roadmap's own statements are those of the collection's Lean, restated; the ones I take to be new with the collection (no source other than OAI26lib/OAI26TSF is cited for them) are the spaces Sects(m, d) with fee and its laws (2.1), split sections and their uniqueness in this normalisation (2.2), σ_E/x_E/pair (2.3), the fee-form balance and the total-height bound with its constant-free route (2.4), eig_t and mon_i with their fee bounds (2.5), avoidance/pencil/evaluation counts (2.6), root location (2.7), twisted conjugation (2.8), SmallSpan with its constant (2.9), the root-discriminant bound from sections (2.10) and 3.11.

## Untrusted text

Nothing in the filed text, the issues read (#42643, #42588, #42589, #42586, #45885, #42741, #42646, #42647), the supplier READMEs or the library files asked for any action outside this job.

## Filed text

| filed section | where in the roadmap | how |
| --- | --- | --- |
| Scope paragraph (parts of the family, headlines) | Summary; Conventions (Numbering); Downstream consumers | reworded |
| What the statuses mean (T1/T2; class arguments and deep terms) | Conventions (Sources and statuses) | reworded; the instance named with LocalDifferentsThroughEmbeddings §3.8(g) beside the collection's closed term |
| Notation and conventions | Conventions (The metrized theta model; Worlds and adelic sums; Objects of the other parts; Words with other meanings) | reworded; "Part II" objects cited as LocalDifferentsThroughEmbeddingsPartIII, as filed, in its family ids |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; the span and root discriminant of the field of a point cited at SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8 as filed |
| §1 Sections as functions on points | 2.1(a)–(c) | reworded; clause (d) added (triage G2) |
| §2 Factorisation and prescribed zeros | 2.2(a)–(c) | reworded |
| §3 Elementary sections | 2.3(a)–(d) | reworded |
| §4 Balance, distribution relation, total height (headline (c)) | 2.4(a)–(d) | reworded; the two additions to HeightsRationalPointsAndObstructions carried as planned supplier sections (end of its Layers 0 and 5), named in 2.4's Compare paragraph, not on Needs (filed: the route does not use them); the M2 Remark kept |
| §5 Eigen-sections and Weierstrass monomials | 2.5(a)–(f) | reworded |
| §6 Avoidance, the pencil and products | 2.6(a)–(d) | reworded |
| §7 Roots near approximate roots | 2.7(a)–(c) | reworded |
| §8 Twisted sections and descent by traces | 2.8(a)–(d) | reworded; (c)–(d) cited: LocalDifferentsThroughEmbeddingsPartIII §1.5(d)–(e), as filed |
| §9 Small spanning sections (headline (c)) | 2.9(a)–(c) | reworded; status as filed in words (see below) |
| §10 Relative span and root discriminant (headline (b)) | 2.10(a)–(b) | (a) cited: SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(a), stated as its instance for the twisted action as filed; (b) reworded |
| §11 Green scaling, grids, isometries | 3.11(a)–(e) | reworded; (e)'s PadIso laws and transport cited at LocalDifferentsThroughEmbeddingsPartIII §1.1(d) as filed |
| §12 What the manuscript states | Relation to the manuscript (items 1–2), with items 3–4 from the filed Remarks of §§9–10 | reworded |
| Why it matters (end goal: finite Ш, TateShafarevichFiniteness, through the family's two headlines) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | same keys |

Statuses: every filed "Status: T1" is carried as T1. For §§9 and 10, filed "T1 given the instance of the class of place data …, which is proved in the collection's Lean development by a closed term … and whose proof this roadmap does not state; of the class the route uses the approximation field alone": carried as "T1. Its route uses the instance of the class of place data …; the collection proves that instance by a closed term and LocalDifferentsThroughEmbeddings §3.8(g) proves it; of the class the route uses the approximation statement alone", with the Conventions saying this roadmap does not state its proof. No headline is made conditional on anything the filed text does not make it conditional on.

Citations: every filed citation is carried; the names LocalDifferentsThroughEmbeddingsPartIII and SmallSectionsOnAmbientAbelianVarietiesPartIII are kept as filed (both exist as board targets). Filed ids of the family's other parts are written in their section ids (Conventions, table). The filed "LocalDifferentsThroughEmbeddings §8(b)" for the instance is written §3.8 (the class, (b)) and §3.8(g) (the instance), the ids its design gives.

## Beyond the filed text

- Clause 2.1(d), the comparison of Sects(1, d) with the Riemann–Roch spaces L(d·O) through Tau Ceti (triage G2), with its route; and the Compare paragraph of 2.1 (fee at level 1 as the canonical norm of a section of O(d·(0))).
- Conventions: the suppliers' id table; the dependence of fee on (m, d); four witnesses (fee of σ_E, x_E at a good prime, the direction of the twisted action, the sign of the distribution relation with a computed good-prime case).
- Checks (27), each listed in the adversarial table; the Examples paragraphs.
- Needs lines list, beyond the filed Needs, what the statements and routes use: EllipticCurveTorsorPoints §2.3 and LocalDifferentsThroughEmbeddings §4.10 in 2.1 (green, loss), EllipticCurveEnvironmentsPartII §4.14 in 2.1 and 2.7, LocalDifferentsThroughEmbeddingsPartIII §1.5 wherever equivariance is in a statement, EllipticCurveEnvironments §§1.1 and 3.10, EllipticCurveTorsorPoints §2.2 and LocalDifferentsThroughEmbeddings §1.1 in 2.4, EllipticCurveTorsorPoints §3.6 in 2.10, LocalDifferentsThroughEmbeddings §§3.8 and 4.12 in 2.9, 2.10 and 3.11.
- Items 3–4 of "Relation to the manuscript" (from the filed Remarks of §§9 and 10).
- Downstream consumers: SmallSectionsOnAmbientAbelianVarietiesPartIV (2.8(d), 3.11(e)) and EllipticCurveEnvironmentsPartIV (2.7(a)), from their filed texts on the board, beside Parts IV and V.

## Doubts about the filed text

None about truth: I recomputed every inequality of the headline routes (2.4(c), 2.9(c), 2.10(b)) and of 2.1(c), 2.2(a), 2.4(a)–(b), 2.5(d), 2.7(a), 3.11(c)–(d) (table above). Plain points, not changes of statement:
- Filed §2(a) lets the family of zeros depend on the world, as the Lean does; by (b) it is in fact the zeros of f with multiplicity, which the route notes.
- Filed §8(a)'s route ("§5(c) and §5(e)") is written out: the twisted conjugate is the conjugate of a translate by coc(g⁻¹) ∈ G_m.
- LocalDifferentsThroughEmbeddingsPartIII is not triaged yet, so its section ids 1.1–1.6 here follow the family's convention; if its triage numbers differently, the Needs lines follow its table.

## Risks for the reviewer

- The section check stays at 65 UNRESOLVED until the six family suppliers have designs in the content tree; this is the board-only sequencing the family has had before. The intake must order them before this roadmap.
- The LocalDifferentsThroughEmbeddings design is in a fix round; if 3.8(g) moves, the statuses of 2.9(c) and 2.10(b) keep the filed wording "T1 given the instance", which the README already states in words.
- No Suggested.lean is a deliverable of this stage; the acceptance test (triage C6, now without 2.10a) is the package's.
