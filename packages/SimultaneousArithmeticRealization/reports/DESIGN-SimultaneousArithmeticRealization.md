# DESIGN-SimultaneousArithmeticRealization: report

## What the design covers

This design writes Part I of the five-part family SimultaneousArithmeticRealization in the README shape. Files:
- packages/SimultaneousArithmeticRealization/design/README.md (about 820 lines);
- packages/SimultaneousArithmeticRealization/design/plan.json (20 targets in 5 layers, one per README section, 39 tests, no gaps; the lane's `validate_plan` returns 0 problems; baseline = the pins, Mathlib 9a422c5, Tau Ceti f98bd9c);
- packages/SimultaneousArithmeticRealization/sources.toml (three entries, OAI26TSF, OAI26BSD and OAI26lib, whose `cited_for` carry the README ids).

**Starting point.** The design continues the last text of this roadmap's earlier design: three review rounds of that text found one P2 in round 1 (a negative-control Check) and one P2 in round 2 (a missing section sign on the ActivationOfProjectedProductsPartV citation), both repaired in it, and a later run rewrote its downstream consumers against the sibling designs. `filed.md` and `target.md` are byte-identical to the files that text was written from. In this run I re-resolved every supplier citation at the heads available today, reread the cited sections, spot-checked six files of the formal library, recomputed the adversarial table with a fresh script, reran all checks, and made one change to the README:

- **Conventions, the prime count.** "P(1/2) is equivalent to the Riemann hypothesis" was a classical claim without a citation, and no roadmap I could find states the direction P(1/2) ⇒ RH. It now reads: P(1/2) is a form of the Riemann hypothesis; the Riemann hypothesis implies it (RankAndOrderOfVanishing §4.1(b)); and it bounds θ(y) − y by √y up to the factor C·(1 + log y)². The Summary already said "a form of the Riemann hypothesis". No statement, hypothesis, status, id or Check changed.

- **Layers and ids.** The minor id is the filed § (triage G1):

  | Filed | Here |
  | --- | --- |
  | §§1–6 | 1.1–1.6 |
  | §§7–11 | 2.7–2.11 |
  | §§12–15 | 3.12–3.15 |
  | §§16–17 | 4.16–4.17 |
  | §§18–19 | 5.18–5.19 |
  | §20 | 5.20 (the comparison) |

  New clauses take free letters: 1.5(o), 4.16(c) and 4.17(d). The Conventions table records the mapping. The accepted designs of SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIV already cite these ids, so they are kept exactly.
- **What each layer states.**
  - Layer 1: environments, cells, bricks and stocks; signed cell tables, scalars, Missing, Vote and the square law; chosen sectors; the activation problem of a table and Ready; the Up/Close calculus; sectors of cells and bricks, with the cone criterion; the comparison of angular mass with volume, and the masses of cell sectors; the pins.
  - Layer 2: dials, stages, theaters, site masses and wire capacities, hops and the intermediate cones.
  - Layer 3: SKUs, items, demands, scripts, tones, casts, palette(x), Direct, slot and lane actions, lyrics, voices, shows, Booking, houses and Audience.
  - Layer 4: hosts and Hospitality; hosts over every number field and every finite set of axes; Score and Uniform(K0); the monotonicity of Packets in its constant; the uniform fees, with and without Hospitality.
  - Layer 5: far targets, tiles, radii, rows, the fuel sector and the activation supply; the comparison with OAI26TSF and OAI26BSD.
- **End goal.** The Summary opens with the end goals as filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through the realization theorem of SimultaneousArithmeticRealizationPartV, which Parts II–IV prepare.

## Decisions

- **Supplier citations, signed form.** The section check reads these at the heads of their open roadmap pull requests, the same heads as when the earlier text was written: PressureLawsAndTaggedPackets (#7656 at 4300cfd), PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580), PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8), PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c), PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b), ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6), ActivationOfProjectedProductsPartV (#8490 at d6fc2f4) and RankAndOrderOfVanishing (#7620 at 12317da). I reread at those heads:
  - PressureLawsAndTaggedPacketsPartIV §5.10: d = #ι, density c·‖dir x‖^(−(d+2)), (a) the cone of a rectangle {p_∗ ≥ 0, |p_i − p_∗c_i| ≤ p_∗w_i/2}, (b) total mass 1, 0 < mass ≤ 1, (1/10)^(d+2) ≤ c, null boundaries, (f) charts, (g) c = Γ((d+2)/2)/π^(d/2), so c = 1/2 for one axis, as the Conventions witness uses. §2.2 (kits, estates, stocks of reels, (a) a kit with an estate from Arenas for C under WAPI), §2.3 (flow laws, Grading, Probing, …), §3.6(b), §3.7(a), §4.9(b) and §4.12(a) state what 4.17 uses.
  - PressureLawsAndTaggedPackets §2.1 defines WAPI as the conjunction of the world rules and the tag rule; PressureLawsAndTaggedPacketsPartIII §3.7 (Witt prisms, PrismAPI), §3.8 (PrismAPI holds) and §4.9(d) (WAPI holds); PressureLawsAndTaggedPacketsPartXII §4.15(a) (the splitting field of X² + 1) and (b) (for every C ≥ 1 some D ≥ 1, depending on C only, with Packets(P, D) and P(1/2)).
  - ArithmeticTensorProductFormulaPartX §2.5 recalls the modular prices of PressureLawsAndTaggedPacketsPartII §1.13(e); §3.2 has the chart along an injection with lines line_(r,s) and the Check that r = s gives no apartment; §3.3 the star scene over ℕ; §4.2(a) its modular prices; §4.3(b) the tripods datum on J = {0, …, 6}.
  - ActivationOfProjectedProductsPartV §3.14(d): under WAPI, every studio, every embedding of its field into ℂ_2 and every bank arena of its costs there give the activation inequality; (e), (f) are the unconditional forms.
  - RankAndOrderOfVanishing §4.1: P(σ), with (b) "RiemannHypothesis implies P(1/2)".
- **Supplier citations, bare form.** ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, SimultaneousFeasibilityOfPrices and PressureLawsAndTaggedPacketsPartX are written `Name 4.14` on the *Needs:* lines and in the Dependencies paragraphs. None is on main or in an open roadmap pull request (`roadmaps resolve` lists exactly these four); a signed citation of a board-only name is refused by the section check as UNRESOLVED, so the bare form stays until each is a readable roadmap. I read each at its board head:
  - *ActivationOfProjectedProductsPartII* (design submission #44391 at d5ed447): §1.1 (booths, solo prices), §1.2 (Type_x(K, f): f has type K on a station), §2.6(a) (studios, E.lex, Ω_E), §4.14(a) (problems, range), (c) (matrix certificates: grouping, specification with 0 < q ≤ 10^(−6), h ≤ q, δ ≤ qh, P ≥ 1/q, at most 12 axes with ∗ among them; blocks; the row clause with exponents d + 2 and d + 1 for dim Mom = d + 1; claim; "activates at (M, c)"), (e) (knots and tangent scores), §4.15(b), (c) (Ready of a problem, the activation inequality): each states what this roadmap uses.
  - *ActivationOfProjectedProductsPartIV* (design submission #44439 at 8d3f247): §1.1(d) (a bank) and §2.8(b) (for a scene with modular prices and any number field K, costs with a bank arena at every prime and every ring map K → ℂ_p).
  - *SimultaneousFeasibilityOfPrices* (design submission #44417 at ccc271d): §1.1(a), (d), (e) (grids, shapes, clocks, queries, tables, ent, rate, catalogs), §1.2(c) (offer), §1.5 (a scale: 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M ≤ 2^J, 1 ≤ B ≤ l; Checks: J = 10^6 admits none), §1.6(a)–(c) (rolls, coupons, pads, ask, palettes), §1.7(g), (h) (Adds of a joint, the contract), §3.12(e) (wallet banks) and §3.13 (the inventory theorem recalled, with its proof in SimultaneousFeasibilityOfPricesPartII).
  - *PressureLawsAndTaggedPacketsPartX* (accepted design on the board; its package, submission #44995 at c225919, has the same §4.11): §4.11(b) (PrismAPI, Local, DigitSupply and Layouts give GateStepAll, hence GateStep: some C ≥ 1 with Engines(P, C) for every Galois F, every scene with tripods and every setup with Laws) and (c) (the closed terms; GateStep holds).
- **SimultaneousFeasibilityOfPricesPartII Layer 0.** This open roadmap states the family's vocabulary again as §§0.1–0.7. The design of SimultaneousFeasibilityOfPrices says in its Numbering and in Scope and ownership that those sections are owned there and that the Layer 0 sections stand for citations of them. The filed text cites SimultaneousFeasibilityOfPrices, so the citations stay with that owner.
- **Tripods.** The filed "PL-V §3(a) (tripods)" is PressureLawsAndTaggedPacketsPartV §2.3(a) at its head, which defines a tripods datum as "that of ArithmeticTensorProductFormulaPartX §4.3"; the README cites that owner.
- **WAPI in the definitions, as filed.** Estates are defined under WAPI. I reread OAI26lib (Ambient/Score.lean) lines 16–28: `structure Score` precedes `variable [Spectrum.WAPI]`, and `def Uniform` (∀ Galois K with a square root of −1, ∀ d, ∀ host, Score of the host's kit setup at K0) follows it; OAI26lib (Ambient/Host.lean) lines 15–37: `ConcertHost [WAPI]` with scene, costs, kit, chart on Axis d, tripods, estate and the activation inequality for all D, Z > 0, and `Hospitality [WAPI]`. So houses, hosts, Hospitality, Uniform(K0) and Audience are defined under WAPI; Score and Booking are not.

## Adversarial pass

Every numeric row was recomputed in this run by a fresh script (exact rationals at s = 10^(−6), d = 1000, the extreme that a valid environment allows since d²s ≤ 1; base-2 logarithms for the dial; floating point for the angular constant). The other rows were recomputed by hand in this run from the statements.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: κ = c_ι ≥ 10^(−(#ι+2)) | c_n = Γ((n+2)/2)/π^(n/2), n = 0…3000 | c_0 = 1, c_1 = 0.5, c_2 = 0.318310; least c_n at n = 5 (log10 = −0.721298); min over n of log10 c_n + n + 2 = 2.000000 (at n = 0) | holds | none |
| Conventions: witness of 1.5(o) | one axis, [−1, 1] | mass = 0.707107 (closed form and a midpoint integral of (1/2)(1 + x²)^(−3/2)); dens(√2)·2 = 0.353553; dens(1)·2 = 1 | between the bounds | none |
| Conventions: P(1/2) | RankAndOrderOfVanishing §4.1 at its head | (b) RH ⇒ P(1/2); no direction P(1/2) ⇒ RH stated there | sentence reworded to the cited direction | Conventions |
| 1.1 Fits (Check) | stock with active tag 1, shifts e_1; active tag 0, shifts e_0; active tag 1, shifts e_0 | first: abs(c − z) = 0, 1/M ≤ s^1000 since M ≥ s^(−1000): Fits; second: abs(σ_0) = 1 good, σ_H = 1: Fits fails; third: abs(σ_1) = 0: not good | each control fails for its stated reason | none |
| 1.2 Ready at D = ∅ | empty matrix certificate against ActivationOfProjectedProductsPartII §4.14(c) at d5ed447 | q = h = 10^(−6) ≤ 10^(−6); δ = qh; P = 1/q; axes {∗} (≤ 12, ∗ in it); E empty, no edges; no blocks; claim 0 ≥ (1 − tol)·log 2·0 | holds for every table | none |
| 1.2 colour clause (Check) | cross-colour swap, G(2, 1, y) = 1, σ = e_1 | post(u, G)(1, 1, y) = 1 asks τ_1 difference 0 = 1 | colour clause needed | none |
| 1.3(i), (v) | e^a vs 1 + a; Close(1, e, 1); Close(1/2, x, 1) | min over b ∈ [0, 1] of (1 + b)(1 − b/2) = 1.000000; e − 1 = 1.718282 > 1; e^(1/2) = 1.648721, e^(−1/2) = 0.606531 | a ≤ b/2 cannot become a ≤ b | none |
| 1.3 inverse | x = 0 | Close(a, 0, y) forces y ≤ e^a·0, y = 0; inverses 0 = 0 | holds | none |
| 1.4(b) | good cell, valid e | first ballast centre ≥ s^(−1000) − s^1000 ≥ s^(−500); abs(c_i) ≤ 2M ≤ M^10 ≤ 1/ε; widths 1/M ≥ M^(−10) ≥ ε and s^1000 ≤ 1 | holds | none |
| 1.4(c) (Checks) | ι = ∅, f = p_∗, c_∗ = 1, w_∗ = 1/2; ι = {1}, f = p_1, c = (0, 1), w = (1/2, 1), p = (−1/4, 1) | first: {p_∗ ≥ 0}; second: f(p) = 1, abs(p_∗ − 0) = 1/4 ≤ 1/2, abs(p_1 − 1) = 0, p_∗ < 0 | w_∗ < c_∗ needed | none |
| 1.4(d) | d = 1000, s = 10^(−6), ε ≤ s^10000 | log10(1/(2δ)) ≥ 60119 against 2d = 2000 | brick and cell sectors far apart | none |
| 1.5(a) | d = 1000 | √(d + 7) = 31.7333 ≤ √(2d) = 44.7214; z ≥ s^50·zmin ≥ s^(−950) | holds | none |
| 1.5(b) (Check) | d = 1000, z = 2 | log10 of both sides 1815.438236; z^(d+6) off by z² = 4 | holds | none |
| 1.5(c) | s = 10^(−6), d = 1000; g tags | (d + 8)s = 0.001008 ≤ 1; (2d + 12)s = 0.002012 ≤ 1/2; s^498 + s^4 ≤ s^3 true; payload ≥ ε², factor ≥ ε^8; with g tags (1 − s^490)ε^(g+4) ≥ ε^100 iff g ≤ 95 | holds | none |
| 1.6 key estimate | s = 10^(−6), d = 1000 | 10s = 10^(−5) ≤ 1; s^10·d = 10^(−57) ≤ 1/2; s^4(2 + d) = 1.002·10^(−21) ≤ 1/10; T > 2 gives 1/s³ ≤ 1/s, false | holds | none |
| 1.6(d) threshold | p_∗ = 0.29, 3/10, 0.31 at s^5 = 10^(−30), exact | p_∗(1 − s^5)/2 + s^5/10 < (p_∗ − s^5/10)/2: false, false, true | threshold 3/10, and p_∗ ≥ 1 − ε clears it; both cases z = p + q and z + q = p have z_∗ ≥ p_∗ − s^5/10 | none |
| 1.6(e) window | travel 1 and 2; ε ≤ s^10000 | 2s^10 + s^9999 ≤ s^8 true; travel 2: abs(2 − 1)·1 = 1 > ε/s | Pinned excludes T = 2 | none |
| 1.6 against the library | OAI26lib (Housing/Pin.lean) lines 17–45, 93–113, 176–222 | Ride, Locked, Bridge, Mark, pin_two, pin_one, Pinned, Pinned.vertical, pin_step, Gate.range read clause by clause | agree with 1.6(a)–(g) | none |
| 2.7 dial (Check) | J = l = 2^30, L = 2^960, G = 2^30720, M_I = 2^1966080, B = 1, d = 10^6, s = H^(−10000), M = s^(−1000), ε = M^(−100000d), N = G^10000, n = N^10000, k = 2n | M_I ≤ 2^J (1966080 ≤ 2^30); log₂ H = 2.6134·10^42; log₂ n = 3.072·10^12 ≤ log₂ H; log₂ d^10000 = 199315.7 ≤ log₂ N = 3.072·10^8; ln(1/ε) = 1.8114·10^60, log₂ (ln(1/ε))^10000 = 2.00173·10^6 ≤ log₂ N; width = 1.386294 | all clauses hold | none |
| 2.7 negative (Check) | J = 10^6 | M ≥ l^65536 ≥ J^65536: 65536·log₂ 10^6 = 1306235.3 > 10^6 = log₂ 2^J | no scale, no dial | none |
| 2.8 | one colour, one slot, one lane | W = ω/ρ; mass ω·width/W = ρ·width | holds | none |
| 2.9 (Check) | r = one; doubled shard | E = 2nNW, Z = 2n²NW, D/Z = 1/(2nNW); doubling halves D/Z | holds | none |
| 2.10(a) window (Check) | d = 10^6 | log10 ε^94 ≤ −5.64·10^8 against log10 κ ≥ −(10^6 + 8) | nonempty | none |
| 2.10(c), (d) | finite sums | Σ_wires = #r·2N·μ(a); times k·log 2 = E(r)·vol(a) with width·n = k·log 2; per row #r·2μ(a)·k·log 2/E(r) = vol(a)/N | holds; row bounds sum to 2·vol(a) | none |
| 2.11(a) wrap (Check) | row 0 | prev(0) = 2N − 1 odd; at H, half = −half + 2·half; prev(0) = 0 would give hop(0) = 0 against 2·half > 0 | cyclic subtraction needed | none |
| 2.11(c) | s = 10^(−6) | 2s^99 + s^299/2 ≤ 1 true; R/w = s^(−300) ≤ M; 1/R² = ε²s^400 ≥ ε³ as ε ≤ s^400 | mass ≥ κε^4 | none |
| 2.11(d), (e) | s = 10^(−6) | s^99/2 ≤ s^40 true; 2s^10 + 4s^20 ≤ s^5/10 true | holds | none |
| 2.11 fuel ratio (Check) | v = ε², δ = εs^20 | v/δ = ε/s^20 ≤ s^(10^6 − 20) < 1 | holds | none |
| 3.12(a) (Check) | band (1, 2) at trims 0 and log 1.2 | (1, 1.5) out; (1.1, 1.9) in at 0; out at log 1.2 (1.2 > 1.1) | holds | none |
| 3.13 lift (Check) | ℤ/4 | valMinAbs 0, 1, 2, −1; 2·values in (−4, 4]; Short at log 2 bounds by 2: −1 passes, 3 fails | representative 3 excluded | none |
| 3.13(d) | dial of 2.7, ρ = G | log₂ vol(Pair r) = 30721.4712 ≤ log₂ 2G² = 61441 ≤ log₂ M_I = 1966080 | holds | none |
| 3.14 (Checks) | cross-colour swap; the add report | u′ = 0, slotMul = 0; last component v_Y + (0, v_A.2 + v_B.2 − v_C.2) | colour trim and sign of c pinned | none |
| 4.16 against the library | OAI26lib (Ambient/Host.lean) lines 15–37 | ConcertHost needs IsGalois ℚ K; fields scene, costs, kit, chart on Axis d, tripods, estate, activation inequality for all D, Z > 0 | 4.16(a) as filed; (c) drops Galois, which neither supplier clause uses | none |
| 4.16(b), (c) | ℚ(√2), ℚ(2^(1/3)); supplier clauses at today's heads | ℚ(√2) real, so no √−1; ℚ(2^(1/3)) not normal; ActivationOfProjectedProductsPartIV 2.8(b) and ActivationOfProjectedProductsPartV §3.14(d) are for any number field | Galois and √−1 unused | none |
| 4.17(b) (Check) | bands (1, 2), (1, 100) | ℓ = 0.693147, log(2/ℓ) = 1.059660; ℓ = 4.605170, log(2/ℓ) = −0.834032 | b ≤ 2a needed | none |
| 4.17(c), (d) constant (Check) | D = 5, 10^5 | K0 = 10^12, K0/10^8 = 10^4 ≥ 5; K0 = 10^13, K0/10^8 = 10^5 | D ≤ K0/10^8 | none |
| 4.17(a) against the library | OAI26lib (Ambient/Score.lean) lines 16–28 | Score = laws, harvest, packets at K0/100000000; Uniform under WAPI over Galois K with i² = −1, every d, every host | as stated | none |
| 5.18(b) tiles (Check) | 2U = 4, θ = 1, w = 1 | n = 8, side = 0.5, knots −1.75, −1.25, …, 1.75 | cover [−2, 2] with disjoint interiors | none |
| 5.18(b), (c) | s = 10^(−6), d = 1000 | 2s^(−80) ≥ 3s^(−20); (1 − s^59) ≥ (1 − s^40)(1 + s^50); 2s^(−21) ≤ s^(−25); s^(−500)/(2s^(−21)) ≥ s^(−475); (d + 8)s^40 ≤ s^30 | holds | none |
| 5.18 against the library | OAI26lib (Apex/Huge/API.lean) lines 25–36 | U = s^(−20), source widths 2U, l = ⌈ε^(−4000)⌉, m = ⌈l/mass Z⌉, q = s^20, ν = ε^6 | as stated | none |
| 5.19(a) | A = θ (the least), s = 10^(−6); exponent at d = 1000 | (1 − s^30)²Aθ − ((1 − q)(1 + θ)(1 + A) + 1) > 0; qθ = s^(−80) ≥ 10; −300(d + 8) + 100(d + 7) = −201700 = −(200d + 1700) | holds | none |
| 5.19(b) | c_i = s^(−500), F = s^(−30); c_i = 0 | qc_i ≥ 10F; c_i + 2F ≤ (1 + q)(c_i − F); c_i − 2F ≥ (1 − q)(c_i + F); at c_i = 0, β unconstrained | far coordinate needed | none |
| 5.19(c) side conditions | specification and block clauses of ActivationOfProjectedProductsPartII §4.14(c) at d5ed447 | q = s^20 ≤ 10^(−6); h = ε^4 ≤ q; ν = ε^6 ≤ qh; P = ε^(−10) ≥ s^(−20); P^200·ε^(−100) = ε^(−2100) ≤ λ; 3h/P = 3ε^14 ≤ (h/8)ν; (1 − 10^4q)(1 − s^30)² ≥ 1 − s^10; row clause exponents d + 8, d + 7 for #ι = d + 6 | holds | none |

- **Context.** Every statement of Layers 1–2 carries its standing environment in its sentence ("Let e be a valid environment", "Let t be a stage"); 4.16 and 4.17 carry WAPI and PrismAPI in their statements.
- **Generality.** The cone criterion 1.4(c) and the comparison 1.5(o) are stated for every finite ι; hosts and the fees (4.16(c), 4.17(d)) for every number field (for the fees, every Galois field with a square root of −1) and every finite set of axes.
- **Imported lemmas,** at the Mathlib pin 9a422c5: `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean 659, 667); `Real.volume_Icc_pi` (MeasureTheory/Measure/Lebesgue/Basic.lean 236); `ZMod.valMinAbs`, `ZMod.valMinAbs_mem_Ioc` (Data/ZMod/ValMinAbs.lean 27, 75); `one_add_mul_le_pow` with −2 ≤ a (Algebra/Order/Ring/Pow.lean 99); `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean 98); `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (NumberTheory/Padics/Complex.lean 252, 248); `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean 365); `finsum` (Algebra/BigOperators/Finprod.lean); `Nat.floor`, `Nat.ceil` (Algebra/Order/Floor/Defs.lean 125, 129).
- **Duplication by object.** The pinned Tau Ceti (f98bd9c) has no slope sectors, angular measure of slopes, cells, bricks or hosts: a grep for these objects finds only a local hypothesis named `hcellSector` in Geometry/RealAlgebraic/Stack/Partition.lean and the Chebyshev "angular measure" on [−1, 1], both unrelated. Nothing is taken from Tau Ceti.

## Notions moved down from later roadmaps

None. Three general statements belong with suppliers that are open pull requests, not roadmaps on main, so they cannot be supplier additions; each is stated here with a sentence saying where it belongs:
- the cone criterion 1.4(c), with PressureLawsAndTaggedPacketsPartIV §5.10;
- the angular-mass comparison 1.5(o), with PressureLawsAndTaggedPacketsPartIV §5.10;
- the monotonicity of the packet estimates 4.17(b), with PressureLawsAndTaggedPackets §2.12.

None of these suppliers is later in the merge order.

## Proposed Part IIs

None is needed by the targets. A general tag count (OAI26TSF Definition 8.1 allows between 1 and 10·log d tags) would change the constants of 1.5(c) and of the later layers; 5.20 records the difference.

## Gaps

None. plan.json has `"gaps": []`.

## Sources

- All three sources are read and certified: OAI26TSF, OAI26BSD and OAI26lib. No text is missing, and no needs-references.toml was written.
- Locators of the manuscripts (checked against the extractions when the earlier text was written and by both reviews): OAI26TSF Definitions 8.1–8.8 on pp. 167–170 (OAI26TSF lines 8257–8401), Theorem 9.9 on p. 238 (line 11824), Theorem 9.27 and Definition 9.28 on p. 260 (lines 12961, 12981), Definitions 9.29 and 9.30 on p. 262 (lines 13043, 13046); OAI26BSD Proposition 3.43 on p. 63 (line 3077).
- Formal library, reread in this run through the sources service into a scratch manifest (the package manifest keeps its single OAI26lib key): Ambient/Score.lean, Ambient/Host.lean, Housing/Pin.lean, Housing/Basic.lean, Apex/Huge/API.lean and Gate/Dial.lean, all at commit 25d68c0.
- *Classical citations.* The only classical fact the README stated without a source (the equivalence of P(1/2) with the Riemann hypothesis) now reads as the direction RankAndOrderOfVanishing §4.1(b) states. The polyhedral-cone fact behind 1.4(c) and the box-mass fact behind 1.5 are proved in the routes. Every other statement is new with the source collection (OAI26TSF, OAI26BSD, OAI26lib), apart from the Mathlib facts and the cited supplier sections.

## Ownership against open work

- `roadmaps grep -i --readme-only` over main and the 495 open roadmap pull requests at their heads (index of 2026-12-25T00:52:49Z): "signed cell table", "activation supply", "far target": no match; "Hospitality": only ActivationOfProjectedProductsPartV, whose Downstream consumers name this roadmap's section on hosts as the user of its §3.14; "uniform fees": only PressureLawsAndTaggedPacketsPartXII, which names "the uniform fees of SimultaneousArithmeticRealization" as a consumer of its §4.15(b); "square law": homonyms in unrelated roadmaps.
- The board packages that mention this roadmap cite it as a supplier: the sibling Parts, ObstructionToMixing I–III (§§1(a), 3), InterpolationAtRetainedPlaces I–V (§§15(e), 16, 17), VerticalFluxReductionPartII and III (§§1–2) and RestrictionToSynchronizedIntervalsPartVIII (§§15(e), 16(b), 17(c)); none owns an object of this roadmap.
- `roadmaps overlaps SimultaneousArithmeticRealization` answers "no roadmap SimultaneousArithmeticRealization on main or in an open roadmap pull request": no second copy and no dropped id.

## Dependency check

```
candidate: SimultaneousArithmeticRealization is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartX (the intake inserts it when its design is accepted)
depcheck: 124 roadmaps, 570 edges, 0 problem(s)
```

No UPWARD or CYCLE line (an earlier run in this session, before the one edit, printed 121 roadmaps, 563 edges, 0 problems). PressureLawsAndTaggedPacketsPartX and ActivationOfProjectedProductsPartV are in the merge order (lines 586 and 580). ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV and SimultaneousFeasibilityOfPrices are not in it yet; when their designs are accepted, this roadmap must come after them. The sibling Parts II and IV, consumers of this roadmap, stand at lines 601–602, after the placement.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ActivationOfProjectedProductsPartV (#8490 at d6fc2f4); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against cdafbef6139e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` lists only the four board-only names (ActivationOfProjectedProductsPartIV §1.1, ActivationOfProjectedProductsPartII §4.14, SimultaneousFeasibilityOfPrices §1.5, PressureLawsAndTaggedPacketsPartX §4.11, at their first mentions, in the Conventions, 1.2, 2.7 and 4.17) and no Lean names; each was read at its board head above.
- README scans: no process residue, machine path, pull-request number, LaTeX delimiter or name of the never-cite list in the README, the plan or the manifest.

## Citations of the citing roadmaps

The citers of the filed numbering map through the Conventions table: §n → minor id n, every clause letter kept.
- SimultaneousArithmeticRealizationPartII (accepted design): 1.1, 1.2(a)–(c), (e), 1.4(b), (d), 1.6(g), 2.7–2.11, 3.12(b), 3.13(b), 3.14(a), (b) and 3.15(d).
- SimultaneousArithmeticRealizationPartIV (accepted design): 1.1(e), 2.7–2.9, 3.12(b)–(d), 3.13(a)–(c) and 3.15(d).
- SimultaneousArithmeticRealizationPartIII (target): 1.1(c), (e), 2.7–2.9, 2.10(a), 3.12(a)–(b), 3.13(a), 3.15(d), 5.18(a)–(b) and 5.19(c).
- SimultaneousArithmeticRealizationPartV (target): 1.2(a), (e), 1.6(g), 2.7–2.11 and 3.12–3.15; 4.16 and 4.17 in prose.
- ObstructionToMixing: 1.1(a) and 1.3. VerticalFluxReductionPartII: 1.1 and 1.2. RestrictionToSynchronizedIntervalsPartVIII: 3.15(e), 4.16(b) and 4.17(c). InterpolationAtRetainedPlacesPartIV: 3.15(e), 4.16(a)–(b), 4.17(a), (c).

Every one of these ids exists in the README with the subject its citer uses.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope (the family, the chain, the layers) | Summary, How to read the build, Scope and ownership | reworded. The chain is given in Scope with the family's numbering, as prose pointers; the headline is the realization theorem of SimultaneousArithmeticRealizationPartV. The filed citation of the inventory theorem (SimultaneousFeasibilityOfPrices §13) is carried as "recalled in SimultaneousFeasibilityOfPrices, its §3.13, and stated with its proof in SimultaneousFeasibilityOfPricesPartII, its §5.17(e)" |
| Deep terms | Conventions (WAPI and PrismAPI; the prime count), 4.16 and 4.17 (*Deep terms*) | reworded |
| What the statuses mean | Conventions, Sources and status | reworded |
| Owned elsewhere | Scope and ownership, Exact supplier contracts | moved. The filed citations follow to the owners' ids. "PL-V §3(a) (tripods)" follows its text to ArithmeticTensorProductFormulaPartX §4.3, from which PressureLawsAndTaggedPacketsPartV §2.3(a) recalls it. "PL §15(b)" (the qualitative prime number theorem) is Mathlib `Chebyshev.tendsto_theta_div_atTop` |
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
| §16 | 4.16 | (a), (b) same, reworded, under WAPI as filed, with the status of (b) as filed. Its citations of APP-IV §§1(d), 8(b) and APP-V §14(d) are carried at ActivationOfProjectedProductsPartIV 1.1(d), 2.8(b) and ActivationOfProjectedProductsPartV §3.14(d) |
| §17 | 4.17 | (a)–(c) same, reworded. "P" is written P(1/2), the statement of RankAndOrderOfVanishing §4.1 at σ = 1/2. Status as filed |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded; statuses (a), (b) T1 and (c) T2, as filed |
| §20 | 5.20 | in own words; printed numbers and pages; no status |
| Why it matters | Summary, first paragraph | reworded; the end goal as filed. The claim that RankAndOrderOfVanishing and TateShafarevichFiniteness cite the uniform fees is not carried: the README of RankAndOrderOfVanishing at its head does not mention the fees, and the board folder of TateShafarevichFiniteness holds only reports |
| Known sources | References, sources.toml | carried by printed number; no LaTeX or file line numbers |

## Beyond the filed text

- 1.1 and 1.2: API bullets, among them that post(u, G) and pre(G, u) are signed for every scalar u and every signed G, which makes the side conditions of the voice clauses post and pre automatic (3.15(b) says so).
- 1.5(o): the comparison of angular mass with volume, as a clause for every finite ι (from the filed Notation).
- 2.8: adjust preserves volume.
- 4.16(c): hosts of (K, ι) for every number field and every finite set of axes; (i) given cited, (ii) without hypothesis.
- 4.17(d): the uniform fees without Hospitality over every finite set of axes, and P(1/2) at every host of a Galois field with a square root of −1; the filed (c) is said to follow from it.
- Checks beyond the filing's two, listed in the adversarial table.
- Route inputs named where the filing left them implicit: PressureLawsAndTaggedPacketsPartIII §1.2 in 4.16; PressureLawsAndTaggedPacketsPartIV §§4.9(b) and 4.12(a) in 4.17; `Real.volume_Icc_pi` in 1.4; `IsAlgClosed.lift`, `PadicComplex.isAlgClosed` and `PadicComplex.charZero` in 4.16; `ZMod.valMinAbs_mem_Ioc` in 3.13.
- The Conventions bullet on formal statements; the sentence that no section asserts a Riemann hypothesis, with the direction RankAndOrderOfVanishing §4.1(b) states; the per-Part id lists of `## Downstream consumers`.

## Doubts about the filed text

- **The route of §17(c) composes to an unconditional P(1/2).** The prism statement and WAPI (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d), T2), the hosts of 4.16(c)(ii) and the destruction route through zeros together give P(1/2) without hypothesis, and RankAndOrderOfVanishing §4.1(c) at its head states P(1/2) outright through another roadmap. The filed statuses keep every section of this roadmap conditional, and so does the README. The whole chain rests on a machine-written, unrefereed manuscript and library.
- **The filed Needs of §17 lists "PL-III §§7–9".** The route needs only §3.7, the definition of PrismAPI, because PrismAPI and WAPI are hypotheses there; §§3.8 and 4.9 are named in prose. No statement changes.
- **Plain slips.** None corrected. The filed route of §5(c) ends with (1 − s^498)·ε^10; the README writes (1 − s^490)·ε^10, from the stated consequence; both bounds hold.
- **The triage's G5 (WAPI only in theorems) is not followed.** The filed text puts houses, hosts, Hospitality and Uniform(K0) under WAPI, and the library bears this out (Decisions).
