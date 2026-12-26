# DESIGN-SimultaneousArithmeticRealization: report

## What the design covers

This design writes Part I of the five-part family SimultaneousArithmeticRealization in the README shape. Files:
- packages/SimultaneousArithmeticRealization/design/README.md (about 830 lines);
- design/plan.json (20 targets in 5 layers, one per README section, no gaps);
- sources.toml (three entries, whose locators and `cited_for` carry the README ids).

**Starting point.** This design is the text of the previous design run of this roadmap (2026-12-25), re-checked against today's state and brought up to date. That text was submitted but did not reach the board's main, so no review of it exists. It was built on the last repaired text of the first design, whose review rounds raised one P2 in round 1 (a negative-control Check) and one in round 2 (a missing section sign on the ActivationOfProjectedProductsPartV citation); both were repaired. The filed text is byte-identical to the one the earlier runs used, and so is the triage. For this run:
- every supplier was resolved again at its current head, and every cited section was diffed against the copy the previous run read;
- the pins (unchanged: Mathlib 9a422c5, Tau Ceti f98bd9c) and the cited Mathlib declarations were re-read;
- the downstream-consumer ids were re-read from SimultaneousArithmeticRealizationPartII, PartIII and PartIV at the heads of their open pull requests and from the accepted design of PartV;
- the adversarial computations were rerun (the script reproduced every value);
- the checks were rerun on the final text.

- **Layers and ids.** The minor id is the filed § (triage G1):

  | Filed | Here |
  | --- | --- |
  | §§1–6 | 1.1–1.6 |
  | §§7–11 | 2.7–2.11 |
  | §§12–15 | 3.12–3.15 |
  | §§16–17 | 4.16–4.17 |
  | §§18–19 | 5.18–5.19 |
  | §20 | 5.20 (the comparison) |

  New clauses take free letters: 1.5(o), 4.16(c) and 4.17(d). The Conventions table records the mapping. SimultaneousArithmeticRealizationPartII, PartIII and PartIV, now in open roadmap pull requests, and the accepted design of PartV already cite these ids (listed under "Citations of the citing roadmaps"), so the ids are kept exactly.
- **What each layer states.**
  - Layer 1: environments, cells, bricks and stocks; signed cell tables, scalars, Missing, Vote and the square law; chosen sectors; the activation problem of a table and Ready; the Up/Close calculus; sectors of cells and bricks, with the cone criterion; the comparison of angular mass with volume, and the masses of cell sectors; the pins.
  - Layer 2: dials, stages, theaters, site masses and wire capacities, hops and the intermediate cones.
  - Layer 3: SKUs, items, demands, scripts, tones, casts, palette(x), Direct, slot and lane actions, lyrics, voices, shows, Booking, houses and Audience.
  - Layer 4: hosts and Hospitality; hosts over every number field and every finite set of axes; Score and Uniform(K0); the monotonicity of Packets in its constant; the uniform fees, with and without Hospitality.
  - Layer 5: far targets, tiles, radii, rows, the fuel sector and the activation supply; the comparison with OAI26TSF and OAI26BSD.
- **End goal.** The Summary opens with the end goals as filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. It names SimultaneousArithmeticRealizationPartV, which proves the realization theorem through Parts II–IV, as the roadmap that stands between. The opening overview runs to 580 words, above the guideline's 500 or so for a long roadmap. The earlier reviews raised no finding on it, and shortening it would mean rewording the four headline statements, so it is unchanged.
- **Changes in this run.** No statement, hypothesis, status, section id or Check changed. The changes are all in the form of citations:
  - *Signed citations of four suppliers.* ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, SimultaneousFeasibilityOfPrices and PressureLawsAndTaggedPacketsPartX now each have an open roadmap pull request. So their citations, which the earlier runs wrote bare (`Name 4.14`) because the checks could not read them, now carry the section sign on every *Needs:* line and in every Dependencies paragraph (`ActivationOfProjectedProductsPartII §4.14`, `SimultaneousFeasibilityOfPrices §§1.1, 1.2 and 1.6`). That is 59 citations; repeated names in a list were merged into one `§§` list. Three Dependencies sentences (3.12, 3.13, 3.15) gained the "and" that the merge took out of the list.
  - *Prose.* The Conventions bullet "The suppliers' numbering" now says that every supplier is cited by the ids of its sections. It keeps the note that, for these four, the minor number is the family's number. "Words with other meanings" signs ActivationOfProjectedProductsPartIV §§2.4 and 2.5 and SimultaneousFeasibilityOfPrices §3.12(e). `## Scope and ownership` signs the four suppliers and SimultaneousFeasibilityOfPrices §3.13. SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV are named there only, and keep the "its §" form, so that no supplier edge is read from them.
  - plan.json already used the signed ids in its prerequisites and supplier sections, so it is unchanged.


## Decisions

- **Supplier citations: every supplier signed.** All twelve suppliers are new roadmaps, each in a single open roadmap pull request, and the section check reads each at that head:
  - PressureLawsAndTaggedPackets (#7656 at 4300cfd), PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580), PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3), PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448), PressureLawsAndTaggedPacketsPartX (#8814 at e0f47b3), PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b);
  - ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6), RankAndOrderOfVanishing (#7620 at 12317da);
  - ActivationOfProjectedProductsPartII (#8982 at 63c359e, a draft), ActivationOfProjectedProductsPartIV (#9036 at ed3f058), ActivationOfProjectedProductsPartV (#8490 at d6fc2f4);
  - SimultaneousFeasibilityOfPrices (#8975 at a3ca37f, a draft).

  The earlier runs cited four of them bare, because they were designs on the board only and a probe of the signed form gave 17 `UNRESOLVED: … no roadmap has that name`. Those four (ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPacketsPartX) are now open pull requests, so the bare form would be read by nothing. They are signed in this run.
  - *Probe.* A scratch copy added `SimultaneousFeasibilityOfPrices §9.98; ActivationOfProjectedProductsPartII §9.97; ActivationOfProjectedProductsPartIV §9.96; PressureLawsAndTaggedPacketsPartX §9.95` to the *Needs:* line of 2.7. The section check returned exactly those four as `UNRESOLVED: … not in the README` (`sections: 4 finding(s)`). So it reads all four suppliers at their heads, and every real signed id of the final text resolves (0 findings).
  - *Edges.* The dependency check gives 137 roadmaps and 691 edges both for the previous run's bare text and for the signed text, today. The previous run's 125/572, and 139/698 at the first check of this run on the unedited text, differ because the index of open pull requests changed between those checks, not because of the edit.
- **Re-resolution of every cited supplier section.** Each cited section was extracted at the current head and diffed against the copy the previous run read (board design branches for the four formerly board-only suppliers, earlier pull-request heads for the others).
  - *ActivationOfProjectedProductsPartII* (#8982). §4.14 is identical. §§1.1, 1.2, 2.6 and 4.15 differ only in their own *Needs:* lines (the citations of ActivationOfProjectedProducts dropped or replaced), in a sentence on roots in 2.6(b), and in the citation forms of 4.15's route, which now signs ActivationOfProjectedProductsPartIV §1.1(d) and ActivationOfProjectedProductsPartV §3.14(d). What this roadmap cites is unchanged: type K on a station; studios with E.lex and Ω_E; activation problems and ranges, matrix certificates, knots and tangent scores; Ready of a problem; and the activation inequality.
  - *ActivationOfProjectedProductsPartIV* (#9036). §1.1(c) is now stated over any normed field (new 1.19, tests over a normed field). Local worlds moved from 2.5 to a new 1.20, and 2.5 is retitled "Dials and amplification". §2.8 adds that the endpoints at ℂ_p are the quotes of PressureLawsAndTaggedPacketsPartIII §1.3. §1.1(d), the bank property, and §2.8(b), costs with a bank arena at every prime and every ring map K → ℂ_p for a scene with modular prices, say what they said before. The dials and voices of 2.5 and the stage of 2.4, which "Words with other meanings" sets apart, are still there.
  - *SimultaneousFeasibilityOfPrices* (#8975). §§1.5 and 3.13 are identical. §§1.1, 1.2, 1.6 and 1.7 add Lean names, a depth clause for forks, a Check on m > 1, and a sharper wording of the padding Check and the empty-contract Check. §3.12 changes its *Needs:* line only. §3.12(e) is still the wallet bank, and §3.13 still recalls the inventory theorem from SimultaneousFeasibilityOfPricesPartII §5.17(e), which at #8496 is "Redemption, the contradiction and the inventory theorem". SimultaneousFeasibilityOfPricesPartIV §5.20 at #8871 is "The wallet bank of a ready expedition".
  - *PressureLawsAndTaggedPacketsPartX* (#8814). §4.11(b) now names both §4.9(b) and §4.9(c) of PressureLawsAndTaggedPacketsPartV as its source. (b) still gives GateStepAll and hence GateStep from PrismAPI, Local, DigitSupply and Layouts, and (c) still gives GateStep with closed terms: the gate step that the route of 4.17(d)(i) uses.
  - *PressureLawsAndTaggedPacketsPartIII* (moved from bc161b8 to 2c122f3) and *PressureLawsAndTaggedPacketsPartIV* (moved from 80c867c to 9924448): §§1.2, 3.7, 3.8 and 4.9 of the first, and §§2.2, 2.3, 3.6, 3.7, 4.9, 4.12 and 5.10 of the second, are identical at the new heads.
  - The other six signed suppliers are at the same heads as in the previous run.
  - ArithmeticTensorProductFormulaPartX (79e6dc6): §§2.5, 3.2 (the chart along an injection with lines line_(r,s), r ≠ s, and the Check on r = s), 3.3, 4.2(a) and 4.3(b) state what 4.16 uses.
  - ActivationOfProjectedProductsPartV (d6fc2f4): §3.14(d) states that under WAPI every studio, every embedding of its field into ℂ_2 and every bank arena of its costs there give the activation inequality. Its "No Galois hypothesis" Check takes ℚ(2^(1/3)), as 4.16(c) does.
- **Mapping of ArithmeticTensorProductFormulaPartX ids.** filed §5 → 2.5; §7 → 3.2 (charts) and 3.3 (the star scene); §12(a) → 4.2(a); §12(b) → 4.3(b) (the tripods datum on J = {0, …, 6}).
- **The composite of PressureLawsAndTaggedPacketsPartIV.** The composite is §4.12(a): Laws, Harvest, Rebates, Gaussian and Destruction for the setup of a kit with an estate. It is cited together with §§2.3, 3.6(b), 3.7(a) and 4.9(b).
- **WAPI in the definitions, as filed.** Estates are defined under WAPI. In OAI26lib, RC/DeskTheory/Estate.lean has `variable [WAPI]` before `Estate`, whose lab field uses the hot lab, and the hot lab is declared under the world rules. So houses, hosts, Hospitality, Uniform(K0) and Audience are defined under WAPI, while Score and Booking are not. This run confirmed it again at the library's Ambient/Score.lean: `structure Score` comes before `variable [Spectrum.WAPI]`, and `def Uniform` comes after it.

## Adversarial pass

The values were computed in pure Python: exact rationals at s = 10^(−6), d = 1000, the extreme that a valid environment allows (d²s ≤ 1), and floating point elsewhere. The script was run again in this run and its output is identical to the previous run's (32 lines: the 1.3 constants, κ for d ≤ 3000, the witness of 1.5(o), the two bands of 4.17(b), the dial of 2.7, the inequalities of 1.4(d), 1.5, 1.6, 2.11(c), 5.18 and 5.19 at s = 10^(−6) and d = 1000, the tiles, the two constants of 4.17, the lift on ℤ/4 and the identity of 1.5(b)). Rows marked "(recomputed)" are among these. Rows marked "(previous run)" were derived by hand from the routes in the previous run, and the script's lines on the same inequalities hold. The remaining rows carry the first design's computation, which its two reviews recomputed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.6 key estimate, constants (previous run) | s = 10^(−6), d = 1000 | 5εL ≤ (ε/s)·L/2 asks 10s ≤ 1: 10s = 10^(−5); s^10·d = 10^(−57) ≤ 1/2; T > 2 would need 1/s³ ≤ 1/s, false | holds; (a) forces T ≤ 2 | none |
| 2.11(c) fuel mass (previous run) | s = 10^(−6), d = 1000 | log10(2s^(−100) + s^100/2) = 600.30103 ≤ log10 s^(−199) = 1194; (d + 6)s² = 1.006·10^(−9) ≤ 1/2; log10(R/w) = 1800 ≤ log10 M, which is ≥ 6000 | κε^4 ≤ mass(fuelSite) | none |
| 5.18(b) count (previous run) | λ = ⌈ε^(−4000)⌉ | (1 + s^10)·λ ≥ λ + 1 asks λ ≥ s^(−10) = 10^60; log10 λ ≥ 4000·6·10^6 = 2.4·10^10 | holds | none |
| 5.19(a) rows (previous run) | q = s^20, θ = s^(−100), A = 10^600 and 10^610 (exact rationals) | slack (q/2)·A·θ − A − θ − 2 > 0 in both; log10((q/2)Aθ) = 1079.699 and 1089.699 against log10(A + θ + 2) ≈ 600.301 and 610; qθ = 10^480 ≥ 10; 4s^30 ≤ q | holds | none |
| Consumer ids (this run) | every id that SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a), PartIII (#8995 at 0f121ac) and PartIV (#8832 at 25cad9e) cite at their heads, and the accepted design of PartV | every cited id (1.1 and 1.1(e), 1.2(a)–(c), (e), 1.4(b), (d), 1.6(g), 2.7–2.11 with 2.10(a)–(d), 2.11(a), (d)–(f), 3.12(a)–(d), 3.13(a)–(e), 3.14(a), (b), 3.15(a)–(e), 5.18(a), (b), 5.19(c)) is a section or clause here with the subject the citer uses; the other ids a loose extraction picked up after the name (1.1(c), 1.1(d), 3.8, 4.13 and the manuscript's Theorem 9.27 in PartII; 2.11, 2.12 and 3.14 in PartIII; 3.11 in PartIV; 5.23 in PartV) are the citers' own ids or the manuscript's theorem, read in context, and a strict extraction of the ids attached to the name gives the lists under "Citations of the citing roadmaps"; PartV cites 4.16 and 4.17 in prose only | holds | none |
| Conventions: κ = c_ι ≥ 10^(−(#ι+2)) (recomputed) | c_d = 1/vol(unit d-ball), d = 0…3000 | c_0 = 1, c_1 = 0.5, c_2 = 0.318310, c_5 = 0.189977 (the minimum); min over d of log10 c_d + d + 2 = 2.0 (at d = 0) | holds | none |
| Conventions: witness of 1.5(o) (recomputed) | one axis, [−1, 1] | dens(√2)·2 = 0.353553 ≤ mass = 0.707107 ≤ dens(1)·2 = 1 | holds | none |
| 1.1 Fits | stock with active tag 1, shifts e_1; active tag 0, shifts e_0; active tag 1, shifts e_0 | first: good cell (abs(c − z) = 0, 1/M ≤ s^1000), good brick, Fits; second: brick good (abs(σ_0) = 1), shift at H = 1, Fits fails; third: abs(σ_1) = 0, brick not good | each control fails for the stated reason | none |
| 1.1 Valid | d = 999 | 1000 ≤ d fails | not valid | none |
| 1.2 signed tables, scalars | the stock of 1.1; a cross-colour swap | only signed table 0 (0 ≠ 1 = σ_1); post(swap, G)(1, 1, y) = 1 asks 0 = 1 | colour clause needed | none |
| 1.2 Ready at D = ∅ | empty matrix certificate against ActivationOfProjectedProductsPartII §4.14(c) at its current head | claim 0; specification q = h = 10^(−6), δ = qh, P = 1/q, axes {∗} valid (at most 12 axes, ∗ among them); grouping with E empty valid; range vacuous | holds for every table | none |
| 1.3 (i), (v) | e^(b/2) ≤ 1 + b on [0, 1]; Close(1, e, 1); Close(1/2, x, 1) (recomputed) | e^(1/2) = 1.648721 ≤ 2; e − 1 = 1.718282 > 1; e^(−1/2) = 0.606531 | a ≤ b/2 cannot become a ≤ b | none |
| 1.3 inverse, 1/0 = 0 | x = 0 | Close forces y = 0; both inverses 0 | holds | none |
| 1.4(c) cone criterion | ι = ∅, f = p_∗, c_∗ = 1, w_∗ = 1/2; ι = {1}, f = p_1, c = (0, 1), w = (1/2, 1) | first: {p_∗ ≥ 0}; second contains (−1/4, 1), with p_∗ < 0 | w_∗ < c_∗ needed | none |
| 1.4(d) | d = 1000, s = 10^(−6) | 8dεs^20 < 1; brick slopes ≥ 10^120/2 against cell slopes ≤ 2000 | holds | none |
| 1.5(b) (recomputed) | d = 1000, z = 2 | log10 of (2√1000)^1008 = 1815.438236 on both sides; z^(d+6) would be off by z² = 4 | holds | none |
| 1.5(c) | s = 10^(−6), d = 1000; g tags | (d + 8)s ≤ 1; s^498 + (2d + 12)s^5 ≤ s^4; s^498 + s^4 ≤ s^3; with g tags, mass ≥ (1 − s^490)ε^(g+4): ε^100 for g ≤ 95, not for g = 96 | holds | none |
| 1.6 key estimate | s = 10^(−6), d = 1000 | 10s ≤ 1; s^10·d ≤ 1/2; s^4(2 + d) ≤ 1/10; T > 2 gives 1/s³ ≤ 1/s, false | holds | none |
| 1.6(d) threshold (recomputed) | p_∗ = 0.29 and 0.31 at s^5 = 10^(−30) | p_∗(1 − s^5)/2 + s^5/10 < (p_∗ − s^5/10)/2 is false at 0.29 and true at 0.31 | the threshold is 3/10, and p_∗ ≥ 1/2 clears it | none |
| 1.6(e) window (recomputed) | travel 1 and 2; s = 10^(−6) | 2s^10 = 2·10^(−60) inside s^8 = 10^(−48); travel 2 gives abs(T − 1)·abs(σ_a) = 1 > ε/s | Pinned excludes T = 2 | none |
| 2.7 dial (recomputed) | J = l = 2^30, L = 2^960, G = 2^30720, M_I = 2^1966080, d = 10^6, s = H^(−10000), M = s^(−1000), ε = M^(−100000d), N = G^10000, n = N^10000, k = 2n | log₂ H = 2.613·10^42; log₂ N = 3.072·10^8; log₂ n = 3.072·10^12 ≤ log₂ H; log₂ d^10000 = 199316; ln(1/ε) = 1.811·10^60, so log₂ of (ln(1/ε))^10000 = 2.0017·10^6 ≤ log₂ N; width = 1.386294 | all clauses hold | none |
| 2.7 negative | J = 10^6 | no scale (SimultaneousFeasibilityOfPrices §1.5, Checks) | no dial | none |
| 2.8 vol(S(r)) | one colour, one slot, one lane | mass ω·width/W = ρ·width | holds | none |
| 2.9 units | r = one; a doubled shard | E = 2nNW, Z = 2n²NW, D/Z = 1/(2nNW); doubling halves D/Z | holds | none |
| 2.10(a) window (recomputed) | d = 10^6, ε ≤ s^(10^6) ≤ 10^(−6·10^6) | log10 ε^94 ≤ −5.64·10^8 against log10 κ ≥ −(10^6 + 8) | nonempty | none |
| 2.10(c), (d) | finite sums | per row, #r·2μ·k·log 2/E = vol/N; the row bounds sum to 2·vol | agrees with the factor 2 of (a) | none |
| 2.11(a) wrap | row 0, any N | prev(0) = 2N − 1 odd; at H, half = −half + 2·half; with prev(0) = 0, hop(0) = 0 against 2·half > 0 | cyclic subtraction needed | none |
| 2.11(c) | s = 10^(−6), d = 1000 | 2s^(−100) + s^100/2 ≤ s^(−199); (d + 6)s² ≤ 1/2; R/w = s^(−300) ≤ M; 1/R² = ε²s^400 ≥ ε³ | holds | none |
| 2.11(e) | brick ride at H; other coordinates through the fuel | abs(r_H − r_∗·offset) ≤ 2εs^10 + 4δ ≤ s^5ε/10; abs(q_k − q_∗cen_k) ≤ εs^100 + 4Mε² ≤ s^5ε/10 | holds | none |
| 3.12(a) | band (1, 2) at trims 0 and log 1.2 | (1, 1.5) out, (1.1, 1.9) in at trim 0; out at log 1.2 (1.2 > 1.1) | holds | none |
| 3.13 lift | ℤ/4 | valMinAbs gives 0, 1, 2, −1; Short at log 2 bounds by 2 | representative 3 excluded | none |
| 3.13(d) (recomputed) | the dial of 2.7, ρ = G | log₂ vol(Pair r) = 30721.47 ≤ log₂ 2G² = 61441 ≤ log₂ M_I = 1966080 | holds | none |
| 3.14 | cross-colour swap; the add report | u′ = 0, so slotMul = 0; last component v_Y + (0, v_A.2 + v_B.2 − v_C.2) | colour trim and sign of c pinned | none |
| 3.15 house | space(r) = spaceAt(n, Z(r)) | n > 0, Z(r) > 0 | covers every shard | none |
| 4.16(b), (c) | ℚ(√2), ℚ(2^(1/3)), ℚ(i); ActivationOfProjectedProductsPartIV §2.8(b) and ActivationOfProjectedProductsPartV §3.14(d) at today's heads | ℚ(√2): Galois, real, no √−1; ℚ(2^(1/3)): not Galois, three embeddings into ℂ_2; both supplier clauses are for any number field | (c) strictly more general; Galois and √−1 unused | none |
| 4.16 chart | r = s on one axis | 1 and −1 map to one grove; gap 0 against 4 | not an apartment | none |
| 4.17(b) (recomputed) | bands (1, 2) and (1, 100) | ℓ = 0.693147, log(2/ℓ) = 1.059660; ℓ = 4.605170, log(2/ℓ) = −0.834032 | b ≤ 2a needed | none |
| 4.17(c), (d) constant (recomputed) | D = 5 and D = 10^5 | K0 = 10^12, K0/10^8 = 10^4; K0 = 10^13, K0/10^8 = 10^5 | D ≤ K0/10^8 | none |
| 4.17(c) against the library | Ambient/Fees.lean | laws from the estate's probing, grading, angular and sensors; harvest; rebates; gate step; propagation gives D; K0 = max(10^8·D, 10^12); P at the host of the common field at d = 1 | route agrees step by step | none |
| 5.18(b) tiles (recomputed) | 2U = 4, θ = 1, w = 1 | n = 8, side = 0.5, knots −1.75 … 1.75, covering [−2, 2] | holds | none |
| 5.18(b) count | s = 10^(−6); mass(Z) = ε^100 | 2s^(−80) ≥ 3s^(−20); m_Z ≤ (1 + s^10)·2ε^(−4100) ≤ ε^(−5000) | holds | none |
| 5.19(a) exponent (recomputed) | Ry/Rx = s^(−300), d = 1000 | −300(d + 8) + 100(d + 7) = −201700 = −(200d + 1700) | A ≥ θ | none |
| 5.19(b) | c_i = s^(−500); c_i = 0 | q·c_i ≥ 10F; at c_i = 0, β unconstrained | far coordinate needed | none |
| 5.19(c) side conditions against ActivationOfProjectedProductsPartII §4.14(c) at today's head | one axis {∗}; P = ε^(−10), h = ε^4, ν = ε^6 | P^200·ε^(−100) = ε^(−2100) ≤ λ; half-width 3h/P = 3ε^14 ≤ (h/8)ν = ε^10/8; abs(χ − 1) ≤ 3ε^8 ≤ h/8; row clause with exponents d + 8 and d + 7 for #ι = d + 6 | holds | none |

- **Context.** Every statement of Layers 1–2 carries its standing environment in its sentence ("Let e be a valid environment", "Let t be a stage"). 4.16 and 4.17 carry WAPI and PrismAPI in their statements.
- **Generality.** The cone criterion 1.4(c) and the comparison 1.5(o) are stated for every finite ι. Hosts and the fees (4.16(c), 4.17(d)) are stated for every number field (for the fees, every Galois field with a square root of −1) and every finite set of axes.
- **Imported lemmas.** Re-grepped at the Mathlib pin 9a422c5 in this run (the pin is unchanged since the earlier runs):
  - `Real.add_one_le_exp` and `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean 659, 667);
  - `Real.volume_Icc_pi` (MeasureTheory/Measure/Lebesgue/Basic.lean 236);
  - `ZMod.valMinAbs` and `ZMod.valMinAbs_mem_Ioc` (Data/ZMod/ValMinAbs.lean 27, 75);
  - `one_add_mul_le_pow`, with −2 ≤ a (Algebra/Order/Ring/Pow.lean 99);
  - `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean 98);
  - `PadicComplex.isAlgClosed` and `PadicComplex.charZero` (NumberTheory/Padics/Complex.lean 252, 248);
  - `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean 365);
  - `finsum` (Algebra/BigOperators/Finprod.lean), `Nat.ceil` and `Nat.floor`.

  The Tau Ceti pin f98bd9c is unchanged, and nothing is taken from it.

## Notions moved down from later roadmaps

None. Three general statements belong with suppliers that are still open pull requests, so they cannot receive an addition on main. Each is stated here, with a sentence saying where it belongs:
- the cone criterion 1.4(c), with PressureLawsAndTaggedPacketsPartIV §5.10;
- the angular-mass comparison 1.5(o), with PressureLawsAndTaggedPacketsPartIV §5.10;
- the monotonicity of the packet estimates 4.17(b), with PressureLawsAndTaggedPackets §2.12.

None of these suppliers is later in the merge order.

## Proposed Part IIs

None is needed by the targets. A general tag count would change the constants of 1.5(c) and of the later layers. OAI26TSF Definition 8.1 allows between 1 and 10·log d tags; 5.20 records the difference.

## Gaps

None. plan.json has `"gaps": []`.

## Sources

- All three sources were read and are certified: OAI26TSF, OAI26BSD and OAI26lib. No text is missing, and no needs-references.toml was written.
- The locators were checked against the extractions when the earlier design was written, and the reviews checked them again:
  - OAI26TSF Definitions 8.1–8.8 on pp. 167–170 (OAI26TSF lines 8257–8401);
  - Theorem 9.9 on p. 238 (line 11824);
  - Theorem 9.27 and Definition 9.28 on p. 260 (lines 12961, 12981);
  - Definitions 9.29 and 9.30 on p. 262 (lines 13043, 13046);
  - OAI26BSD Proposition 3.43 on p. 63 (line 3077).
- Ambient/Score.lean and Ambient/Fees.lean of OAI26lib were reread in the previous run from the worker's cache for the rows of 4.17 above: OAI26lib (Ambient/Score.lean) lines 16–28 and OAI26lib (Ambient/Fees.lean) lines 25–46.
- *Classical citations.* No classical fact outside Mathlib is used. The polyhedral-cone fact behind 1.4(c) and the box-mass fact behind 1.5 are proved in the routes. Every statement of the README is new with the source collection (OAI26TSF, OAI26BSD, OAI26lib), except the Mathlib facts and the cited supplier sections.

## Ownership against open work

- **Searches.** `roadmaps grep --readme-only` over main and the open roadmap pull requests at their heads (index of 2026-12-26T00:18Z), rerun in this run, by object:
  - "signed cell table" occurs only in SimultaneousArithmeticRealizationPartII, which cites 1.2 for it;
  - "far target" and "activation supply" only in SimultaneousArithmeticRealizationPartII, PartIII and PartIV, which cite 5.18 and 5.19;
  - "Hospitality" only in ActivationOfProjectedProductsPartV, whose §3.14 names the library declaration `hospitality` in a locator and does not state hosts;
  - "Uniform(K0)" and "host of (K" nowhere;
  - "logarithmic comparison" and "Close(a, x, y)" match unrelated text across the repository; in the earlier design, searches for the Up/Close calculus and the cone criterion found other objects only.
- **The sibling Parts, now open pull requests.** SimultaneousArithmeticRealizationPartII (#8905), PartIII (#8995) and PartIV (#8832) cite this roadmap by the ids of the Conventions (bare, as it is in neither main nor a pull request). None restates an object of this roadmap. PartIII §0.18 defines a *script* on a set of labels (a configuration with a fee and a depth, for reels): a homonym, not the script of 3.12(d). This roadmap does not cite it, since PartIII is a consumer and a signed mention would read as an edge to a later roadmap.
- **SimultaneousFeasibilityOfPricesPartII.** This open roadmap restates the family's vocabulary in its Layer 0 (§§0.1, 0.2, 0.5, 0.6 and 0.7). Each of those sections says that it belongs in SimultaneousFeasibilityOfPrices, Layer 1. The filed text cites SimultaneousFeasibilityOfPrices, which now has its own open pull request and states these objects at the cited ids, so the citations are carried as filed and follow that owner.
- **Overlaps.** `roadmaps overlaps SimultaneousArithmeticRealization` answers "no roadmap SimultaneousArithmeticRealization on main or in an open roadmap pull request". So there is no second copy and no dropped id. Every supplier is a new roadmap in a single open pull request, cited at its head, and no open pull request revises one of them.

## Dependency check

```
candidate: SimultaneousArithmeticRealization is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartX (the intake inserts it when its design is accepted)
depcheck: 137 roadmaps, 691 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Every supplier is now in the merge order: RankAndOrderOfVanishing (line 61), PressureLawsAndTaggedPacketsPartXII (63), SimultaneousFeasibilityOfPrices (563), ArithmeticTensorProductFormulaPartX (595), ActivationOfProjectedProductsPartII (596), ActivationOfProjectedProductsPartIV (598), ActivationOfProjectedProductsPartV (599) and PressureLawsAndTaggedPacketsPartX (604), with the PressureLawsAndTaggedPackets parts I–IV earlier. The placement follows the last of them. The sibling Parts II–V consume this roadmap and stand at lines 620 and 627–629, after the placement.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ActivationOfProjectedProductsPartIV (#9036 at ed3f058); ActivationOfProjectedProductsPartV (#8490 at d6fc2f4); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartX (#8814 at e0f47b3); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` (main b6a30ae, 509 open pull requests, index of 2026-12-26T00:18Z): no cross-roadmap citation and no Lean name found nowhere. The previous run's four leads, the then board-only suppliers, are gone.
- `roadmaps overlaps SimultaneousArithmeticRealization` answers "no roadmap SimultaneousArithmeticRealization on main or in an open roadmap pull request": there is no second copy and no dropped id.
- The worker's process-residue scan finds nothing in the README or this report. A grep for private paths, LaTeX delimiters, pull-request numbers in the README and plan, and the names of the never-cite list finds nothing in the README, the plan or the manifest.

## Citations of the citing roadmaps

The single-number citations of the filed texts map through the Conventions table: §n → minor id n, with every clause letter kept. The sibling texts read in this run:
- SimultaneousArithmeticRealizationPartII (open pull request #8905 at 31ebd7a): 1.1, 1.2(a)–(c), (e), 1.4(b), (d), 1.6(g), 2.7–2.11 (with 2.10(c), (d), 2.11(a), (d), (e), (f)), 3.12(b), 3.13(b), 3.14(a), (b) and 3.15(d). Its 4.13 (the translation machine) and 5.14–5.17 (the table operator) are the sections named in the chain.
- SimultaneousArithmeticRealizationPartIII (open pull request #8995 at 0f121ac): 1.1, 2.7–2.9, 2.10(a), 3.12(a)–(b), 3.13(a), 3.15(d), 5.18(a)–(b) and 5.19(c), and the range 2.7–5.19 in its supplier contracts. Its own 3.16 ("Pools and the initial stock") gives the initial supply named in the chain as 3.16(b).
- SimultaneousArithmeticRealizationPartIV (open pull request #8832 at 25cad9e): 1.1(e), 2.7–2.9, 3.12(b)–(d), 3.13(a)–(c) and 3.15(d). Its 3.8 (tensorization of optimal scores), 3.10 (scopes, social theaters and the ledger) and 3.11 (mask supplies and plays) are the sections the chain names as 3.8(e), 3.10(d) and 3.11.
- SimultaneousArithmeticRealizationPartV (its accepted design on the board; its package is accepted): 1.1(e), 1.2(a), (e), 1.6(g), 2.7–2.11 (2.10(b), 2.11(d)), 3.12(b)–(d), 3.13(a)–(e), 3.14(a), (b) and 3.15(a)–(e). Its 5.24(c) proves Audience (3.15(e)) under WAPI and PrismAPI, and it names 4.16–4.17 in prose only. Its 3.13–3.15, 4.18–4.20 and 5.21–5.24 have the subjects the chain gives them.
- ObstructionToMixing: 1.1(a) and 1.3; ObstructionToMixingPartIII: 1.1, 1.2 and 1.6 (its filed §§1–2 and 6).
- VerticalFluxReductionPartII: 1.1 and 1.2.
- RestrictionToSynchronizedIntervalsPartVIII: 3.15(e), 4.16(b) and 4.17(c).

Only targets exist for the ObstructionToMixing, InterpolationAtRetainedPlaces, VerticalFluxReduction and RestrictionToSynchronizedIntervalsPartVIII families, with no design on the board, so their ids come from their targets. Every id listed exists in the README with the subject its citer uses.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope (the family, the chain, the layers) | Summary, How to read the build, Scope and ownership | reworded. The chain is given in Scope with the family's numbering, as prose pointers; the headline is the realization theorem of SimultaneousArithmeticRealizationPartV. The filed citation of the inventory theorem (SimultaneousFeasibilityOfPrices §13) is carried as "recalled in SimultaneousFeasibilityOfPrices §3.13, and stated with its proof in SimultaneousFeasibilityOfPricesPartII, its §5.17(e)" |
| Deep terms | Conventions (WAPI and PrismAPI; the prime count), 4.16 and 4.17 (*Deep terms*) | reworded |
| What the statuses mean | Conventions, Sources and status | reworded |
| Owned elsewhere | Scope and ownership, Exact supplier contracts | moved. The filed citations follow to the owners' ids. "PL-V §3(a) (tripods)" follows its text to ArithmeticTensorProductFormulaPartX §4.3, where PressureLawsAndTaggedPacketsPartV itself recalls it from. "PL §15(b)" (the qualitative prime number theorem) is Mathlib `Chebyshev.tendsto_theta_div_atTop` |
| Notation | Conventions (axes, momenta, rectangles, angular measure, words with other meanings, the two frames, the two banks) | reworded; (A↑) and (A↓) moved to 1.5(o) |
| §1 | 1.1 | reworded; clauses (a)–(e) kept |
| §2 | 1.2 | reworded; clauses (a)–(e) and the Check kept |
| §3 | 1.3 | reworded; the claims grouped (i)–(v); the Check kept |
| §4 | 1.4 | reworded; (a)–(d) kept |
| §5 | 1.5 | reworded; (a)–(c) kept, with the Notation's (A↑)/(A↓) as (o) |
| §6 | 1.6 | reworded. In (d), "If moreover" is written "under the hypotheses of (c) on q (Ride(q, a, T) with T ≤ 2)", as the filed route reads it |
| §7 | 2.7 | same, reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded |
| §10 | 2.10 | reworded; the Check kept |
| §11 | 2.11 | reworded |
| §12 | 3.12 | reworded; the statement of (a) T1 |
| §13 | 3.13 | reworded; (d) T1, proved in the collection's Lean development |
| §14 | 3.14 | reworded; (a) T1, proved in the collection's Lean development |
| §15 | 3.15 | reworded; (d) and (e) under WAPI, as filed |
| §16 | 4.16 | (a), (b) same, reworded, under WAPI as filed, with the status of (b) as filed. Its citations of APP-IV §§1(d), 8(b) and APP-V §14(d) are carried at ActivationOfProjectedProductsPartIV §§1.1(d) and 2.8(b) and ActivationOfProjectedProductsPartV §3.14(d) |
| §17 | 4.17 | (a)–(c) same, reworded. "P" is written P(1/2), the statement of RankAndOrderOfVanishing §4.1 at σ = 1/2. Status as filed |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded; statuses (a), (b) T1 and (c) T2, as filed |
| §20 | 5.20 | in own words; printed numbers and pages; no status |
| Why it matters | Summary, first paragraph | reworded; the end goal as filed. The claim that RankAndOrderOfVanishing and TateShafarevichFiniteness cite the uniform fees is not carried, because their READMEs do not mention the fees |
| Known sources | References, sources.toml | carried by printed number; no LaTeX or file line numbers |

## Beyond the filed text

- 1.1 and 1.2: API bullets, among them that post(u, G) and pre(G, u) are signed for every scalar u and every signed G. This makes the side conditions of the voice clauses post and pre automatic, and 3.15(b) says so.
- 1.5(o): the comparison of angular mass with volume, as a clause for every finite ι (from the filed Notation).
- 2.8: adjust preserves volume.
- 4.16(c): hosts of (K, ι) for every number field and every finite set of axes; (i) is given cited, and (ii) has no hypothesis.
- 4.17(d): the uniform fees without Hospitality over every finite set of axes, and P(1/2) at every host of a Galois field with a square root of −1. The filed (c) is said to follow from it.
- Checks beyond the filing's two: those listed in the adversarial table.
- Route inputs named where the filing left them implicit:
  - PressureLawsAndTaggedPacketsPartIII §1.2 in 4.16;
  - PressureLawsAndTaggedPacketsPartIV §§4.9(b) and 4.12(a) in 4.17;
  - `Real.volume_Icc_pi` in 1.4;
  - `IsAlgClosed.lift`, `PadicComplex.isAlgClosed` and `PadicComplex.charZero` in 4.16;
  - `ZMod.valMinAbs_mem_Ioc` in 3.13.
- The Conventions bullet on formal statements.
- The sentence that no section asserts a Riemann hypothesis.
- The per-Part id lists of `## Downstream consumers`, and the chain of the Parts in `## Scope and ownership`, written with the ids those Parts give their sections.

## Doubts about the filed text

- **The route of §17(c) has a composition that equals the Riemann hypothesis.** The prism statement and WAPI (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d), T2), the hosts of 4.16(c)(ii) and the destruction route through zeros together give an unconditional P(1/2). The filed statuses keep every section conditional, and so does the README. The whole chain rests on a machine-written, unrefereed manuscript and library.
- **The filed Needs of §17 lists "PL-III §§7–9".** The route needs only §3.7, the definition of PrismAPI, because PrismAPI and WAPI are hypotheses there; §§3.8 and 4.9 are named in prose. This is not a change to a statement.
- **Plain slips.** None was corrected. The filed route of §5(c) ends with (1 − s^498)·ε^10. The README writes (1 − s^490)·ε^10, from the stated consequence; both bounds hold.
- **The triage's G5 (WAPI only in theorems) is not followed.** The filed text puts houses, hosts, Hospitality and Uniform(K0) under WAPI, and the library bears this out (Decisions).
- **Resolved since the earlier design.** ActivationOfProjectedProductsPartV now has an open pull request whose §3.14(d) states what the filed route of §16(b) applies, so the doubt that its id rested on a target alone is gone.
