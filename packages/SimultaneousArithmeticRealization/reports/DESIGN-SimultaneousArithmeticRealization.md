# DESIGN-SimultaneousArithmeticRealization: report

## What the design covers

The design writes Part I of the five-part family SimultaneousArithmeticRealization in the README shape: packages/SimultaneousArithmeticRealization/design/README.md (823 lines), design/plan.json (20 targets in 5 layers, one per README section, 40 Checks, no gaps) and sources.toml (three entries, all certified).

The design builds on the earlier text of this design (commit 85e0b3d of the board, reviewed twice: round 1 one P2 finding on a Check, repaired; round 2 one P2 finding on the citation form of ActivationOfProjectedProductsPartV, which this text repairs). Its mathematics, numbering and statuses are kept, so that the citations already made by the accepted designs of SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIV (merge order lines 601 and 602), which cite this roadmap at ids 1.1–3.15, stay valid.

- **Layers and ids.** The minor id is the filed § (triage G1): §§1–6 → 1.1–1.6, §§7–11 → 2.7–2.11, §§12–15 → 3.12–3.15, §§16–17 → 4.16–4.17, §§18–19 → 5.18–5.19, §20 → 5.20 (comparison). New clauses take free letters: 1.5(o), 4.16(c), 4.17(d). The Conventions carry the mapping table.
- **Layer 1:** environments, cells, bricks, stocks; signed cell tables, scalars, Missing, Vote and the square law; chosen sectors; the activation problem of a table and Ready; Up/Close; sectors of cells and bricks with the cone criterion; angular mass against volume and the masses of cell sectors; the pins, with the *share* of a table step named in 1.6(g).
- **Layer 2:** dials, stages (g(r) shown to be a grid), theaters, site masses, wires W(a) with their sites air(ξ), the additive bijection see_a and capacities cap(r, K), hops with trimmed sites, the trimmed site core(ξ) of a wire, fuel sites and the intermediate cones.
- **Layer 3:** SKUs, items, packets (now of every flow, a packet of a theater being one of its kit's flow), sidecars, demands, scripts, tones, casts, palette(x) (route written clause by clause), Direct, slot and lane actions, lyrics, voices, shows, Booking, houses, Audience.
- **Layer 4:** hosts, Hospitality, hosts over every number field and every finite set of axes, Score, Uniform(K0), monotonicity of Packets in its constant, the uniform fees with and without Hospitality.
- **Layer 5:** far targets, tiles, radii, rows, the fuel sector, the activation supply, and the comparison with OAI26TSF and OAI26BSD.
- **End goal.** The Summary's first two sentences give the end goal as filed (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through the realization theorem of SimultaneousArithmeticRealizationPartV and Parts II–IV).

## Changes against the earlier text, and why

1. **Every supplier citation is signed** (`ActivationOfProjectedProductsPartII §§2.6 and 4.15`, `ActivationOfProjectedProductsPartV §3.14`, `PressureLawsAndTaggedPacketsPartX §4.11`, …), on every *Needs:* line, in every Dependencies paragraph and in the Scope. This repairs F01 of round 2 (APP-V was cited as a bare `3.14`, an id this roadmap also has) and C01 of both rounds. It follows the accepted design of SimultaneousArithmeticRealizationPartII, which writes the signed form and records the resulting UNRESOLVED lines as true of the tree.
2. **The vocabulary of the family of SimultaneousFeasibilityOfPrices is cited at SimultaneousFeasibilityOfPricesPartII Layer 0.** SimultaneousFeasibilityOfPricesPartII (open pull request #8496, merge order line 600) states that vocabulary in §§0.1 (grids, shapes, slot lists, contexts, renamings, clocks, queries, tables, catalogs), 0.2 (tokens, offer), 0.4 (bundles), 0.5 (scales), 0.6 (rolls, coupons, pads, ask, palettes) and 0.7 (the contract), each section saying it belongs in SimultaneousFeasibilityOfPrices Layer 1 and carrying the family's number. SimultaneousFeasibilityOfPrices itself has no placed text. Round 2 noted this ("this roadmap's citations follow the owner"). The re-pointing removes every unresolved citation of SimultaneousFeasibilityOfPrices. The clause letters are those of SimultaneousFeasibilityOfPricesPartII, which differ from the family's filed letters (clocks are §0.1(c), catalogs §0.1(d)), and each was read there.
3. **Names that SimultaneousArithmeticRealizationPartII already cites are stated.** Its README cites "SimultaneousArithmeticRealization §1.6: the shares of a table term", "§2.10: wires, air, see_a, cap and the row bound" and "§2.11: … core". The earlier text had these objects without the names. They are now named: the share of a step (1.6(g), with a Conventions entry), W(a), air(ξ), see_a (with the statement that it is an additive bijection) and cap(r, K) (2.10(c), (d)), core(ξ) (2.11). The library has them as Wire, air, see (an `≃+`), cap and focus (OAI26lib EllipticRank/Gate/Measure.lean, lines 96–125 of the worker's extraction of that file).
4. **Packets of every flow (3.12(b)).** The library's `Flow.Packet` is defined for every flow (RankCircuits/Flow/Raw.lean, line 112), and Gate/Script.lean's `Packet` is its case at the kit's flow (line 37). SimultaneousArithmeticRealizationPartII 1.1(c) reads "the definition of SimultaneousArithmeticRealization §3.12(b), read for every flow F". The definition is now stated at that generality, and the theater's packets are the special case.
5. **PressureLawsAndTaggedPacketsPartX §4.11** has a new form: (b) derives GateStepAll and GateStep from PrismAPI, Local, DigitSupply and Layouts, and (c) gives closed terms for the last three. Step 3 of 4.17 cites (b) under PrismAPI, with (c) for the other premises. This is the library's composition in Ambient/Fees.lean, as PressureLawsAndTaggedPacketsPartX §4.11 says.
6. **4.17(b)** now cites PressureLawsAndTaggedPackets §1.10 (batches, with h = ht_x/N), the object whose height bound carries the constant. It also writes the two terms of PressureLawsAndTaggedPackets §2.12 in which C enters, re-read at the head of #7656: branch `h ≤ mμ_b(w + m(discFactor(m)R_F/2 + C log(2/ℓ_b)) + Cg⁶/ℓ_b)`, all colours `h ≤ n_F mμ_b(w + mC log(2/ℓ_b) + Cg⁶/ℓ_b)`.
7. **The claim "P(1/2) is equivalent to the Riemann hypothesis" is replaced** by what can be cited: the Riemann hypothesis implies P(1/2) (RankAndOrderOfVanishing §4.1(b)), and P(1/2) is a prime count of that strength. No roadmap on main states the converse, and no legal text was read for it. Per the rule on classical citations the claim is not made from memory.
8. **The Conventions** give c_d = Γ((d + 2)/2)/π^(d/2) (PressureLawsAndTaggedPacketsPartIV §5.10(g), new at its head) and the null boundaries of convex sets (§5.10(b)). They also add the homonyms *wire* and *share*. The homonyms dial, voice and stage of ActivationOfProjectedProductsPartIV are checked at its design text (§2.4 "Stages, reaches and the midpoint step", §2.5 "Local worlds, dials and amplification", with a *voice* in §2.5).
9. **Downstream consumers** now list what Parts II and IV cite, read from their accepted designs. The sentence "on the merge order these are reached through TorsorPointsAndPairingIncrementsForTateShafarevichClasses, RankAndOrderOfVanishingForRationalEllipticCurves and TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions" is dropped: none of the three cites this roadmap or the realization theorem (grep of their texts on main and the board).
10. **One Check is added** (2.10, see_a against a reading summed over repetitions). The plan has 40 Checks.

## Decisions

- **Unplaced suppliers.** Three cited suppliers have no text the tools can read:
  - ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are designs that are not accepted: they are not on main, not in an open pull request and not in the merge order.
  - PressureLawsAndTaggedPacketsPartX is in the merge order (line 586, package accepted) but has no open pull request.

  Their ids were checked at their texts: ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 4.14 (a), (c), (e) and 4.15 (b), (c) in its design at board commit d5ed44733; ActivationOfProjectedProductsPartIV §§1.1(d) and 2.8(b) at board commit 8d3f247a6; PressureLawsAndTaggedPacketsPartX §4.11 in packages/PressureLawsAndTaggedPacketsPartX/design/README.md. No placed roadmap states studios, activation problems, certificates, the activation inequality or bank arenas (ActivationOfProjectedProductsPartV cites ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV for them). Restating them here would plan those roadmaps again, so they stay cited, and the section check reports them (below).
- **Placement.** The dependency check places this roadmap after SimultaneousFeasibilityOfPricesPartII (line 600), before SimultaneousArithmeticRealizationPartII and PartIV (lines 601, 602), its consumers. ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV must come before it when they are accepted.
- **Forward pointers.** Parts III and V of the family have no designs. They are named in words ("SimultaneousArithmeticRealizationPartV in its section 24(c) of the family's numbering", "Part III, section 16(b)"), never with a section sign, so no false supplier edge to a consumer arises. SimultaneousFeasibilityOfPricesPartIV (line 549) and the base SimultaneousFeasibilityOfPrices are named in words for the two theorems this part does not use.
- **WAPI in definitions (triage G5).** Not followed, as in the earlier text: PressureLawsAndTaggedPacketsPartIV §2.2 at its head still defines hot labs and estates "assuming the world rules", and the library declares `variable [Spectrum.WAPI]` before `Theater.House` (OAI26lib Gate/House.lean, line 16 of the worker's extraction). Houses, hosts, Hospitality, Uniform(K0) and Audience are defined under WAPI, as filed; Score and Booking are not.

## Triage items G1–G10

| Item | Followed? | Note |
| --- | --- | --- |
| G1 ids | yes | minor id = filed §; table in Conventions |
| G2 supplier map | yes, updated | SFP ids follow the text to SimultaneousFeasibilityOfPricesPartII Layer 0; PL-IV composite C1 = §4.12(a); ATPF-X 2.5, 3.2, 3.3, 4.2(a), 4.3(b) |
| G3 hosts over every K, finite ι | yes | 4.16(c)(i), (ii) |
| G4 fees without Hospitality | yes | 4.17(d)(i), (ii); the filed (c) follows |
| G5 WAPI only in theorems | not followed | filed text and library put estates, hence houses and hosts, under WAPI (Decisions) |
| G6 ownership hinges | yes | 1.4(c), 1.5(o) stay here with "belongs with PressureLawsAndTaggedPacketsPartIV §5.10, in its Layer 5"; 4.17(b) with "PressureLawsAndTaggedPackets §2.12, in its Layer 2": both suppliers are open pull requests, and neither states them at its head (§5.10(a)–(h) read in full) |
| G7 names | yes | P(1/2); homonyms; no library name reused as a proposed Lean name |
| G8 no unconditional P(1/2) | yes | Conventions and Scope; RankAndOrderOfVanishing §4.1(c) not cited |
| G9 Checks | yes | dial and its negative control; stock with Fits; only signed table 0; Ready at D = ∅; Close at 0 |
| G10 statuses, locators | yes | statuses as filed; printed pages re-checked |

## Adversarial pass

The values were recomputed for this text by a script kept with the job, outside the package. It uses exact rationals at s = 10^(−6), d = 1000 (the extreme of a valid environment) and at the dial witness of 2.7. Rows marked "new" concern statements this text adds or changes; the others were recomputed and agree with the earlier text and its two reviews.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: c_d = Γ((d+2)/2)/π^(d/2), κ ≥ 10^(−(#ι+2)) (new formula) | d = 0…4999 | c_0 = 1, c_1 = 0.5, c_2 = 0.318310, min c_d = 0.189977 at d = 5; log10 c_d ≥ −(d + 2) for every d < 5000 | holds | formula cited from PL-IV §5.10(g) |
| Conventions: witness of 1.5(o) | one axis, [−1, 1] | dens(√2)·2 = 0.353553 ≤ mass = 0.707107 ≤ dens(1)·2 = 1 | holds | none |
| Conventions: prime count (new wording) | RH ⇒ P(1/2) | RankAndOrderOfVanishing §4.1(b) states it; no converse found on main | claim narrowed to the cited direction | sentence replaced |
| 1.1 Fits | stock of G9; brick with active tag 0, shifts e_0; active tag 1, shifts e_0 | |σ_0| = 1, shift at H = 1 (Fits fails); |σ_1| = 0 (not good) | holds | none |
| 1.2 Ready at D = ∅ | empty certificate, spec q = h = 10^(−6), δ = qh, P = 1/q, axes {∗} | APP-II §4.14(c): 0 < h ≤ q ≤ 10^(−6), δ ≤ qh, P ≥ 1/q, 1 ≤ 12 axes; claim 0 = (1 − tol)·log 2·mass(h) at D = ∅ | holds | none |
| 1.2 post/pre signed | cross-colour swap on τ_1 = 0, 1 | post(swap, G)(1, 1, y) = 1 asks 0 = 1 | colour clause needed | none |
| 1.3 (v) | Close(1, e, 1), b = 1 | |e − 1| = 1.718282 > 1 | a ≤ b/2 not weakenable | none |
| 1.4(c) | ι = ∅; ι = {1}, c = (0, 1), w = (1/2, 1) | {p_∗ ≥ 0}; contains (−1/4, 1) with p_∗ < 0 | w_∗ < c_∗ needed | none |
| 1.5(c) | s = 10^(−6), d = 1000 | (d + 8)s ≤ 1; s^498 + (2d + 12)s^5 ≤ s^4; s^498 + s^4 ≤ s^3 (all exact: true) | holds | none |
| 1.6 key estimate | s = 10^(−6), d = 1000 | s^10·d ≤ 1/2; s^4(2 + d) ≤ 1/10; 10s ≤ 1 (exact: true) | holds | none |
| 1.6(d) threshold | p_∗ = 3/10, 1/2, 1 − ε | gap (p_∗ − s^5/10)/2 − (p_∗(1 − s^5)/2 + s^5/10) = s^5(p_∗/2 − 3/20): 0, 10^(−31), 3.5·10^(−31) | strict iff p_∗ > 3/10; p_∗ ≥ 1 − ε | none |
| 1.6(e), (g) share window (new name) | ε = s^10000 | 2s^10 + ε/s ≤ s^8 (exact: true); travel 2 gives |T − 1| = 1 > ε/s | Pinned excludes T = 2; shares in [(1 − s^8)δ, (1 + s^8)δ] | "share" named |
| 2.7 dial | J = l = 2^30, L = 2^960, G = 2^30720, M_I = 2^1966080, d = 10^6, k = 2n | log₂H = 2.6134·10^42; log₂N = 3.072·10^8; log₂n = 3.072·10^12 ≤ log₂H; log₂ d^10000 = 199316; log(1/ε) = 1.8114·10^60, log₂ of its 10000th power = 2.0017·10^6 ≤ log₂N; width = 1.386294 | a dial exists | witness cited from SFP-II Conventions |
| 2.7 negative | J = 10^6 | 65536·log₂(10^6) = 1306235 > 10^6, so M_I > 2^J | no scale, no dial | none |
| 2.8 grid (new clause) | k ≥ n ≥ 10^6 | modulus 2^k > 1; masses ω·width/W > 0 | g(r) is a grid of SFP-II §0.1(a) | clause added |
| 2.10(a) window | d = 10^6 | ε^94 ≤ 10^(−564000000) ≤ κ, κ ≥ 10^(−1000008) | nonempty | none |
| 2.10(c) see_a (new) | one slot, r = one, rows 0 and 1 | images (1 at row 0) ≠ (1 at row 1); sums over rows both 1 | bijective, not a sum | Check added |
| 2.10(d) cap | per row | #r·2μ(a)·k·log 2/E(r) = vol(a)/N with E(r) = n·#r·2N·W, width·n = k·log 2; Σ over 2N rows of the row bounds = 2·vol(a) | consistent with the factor 2 of (a) | names air, cap |
| 2.11(a) core(ξ) (new name) | trimSite = rect(cen, (1 − s^5)span) | ⊆ site; (1 − s^3)·mass(site) ≤ mass(trimSite) | holds | "core(ξ)" named |
| 2.11(c), (d) | s = 10^(−6) | R/w = s^(−300) ≤ M; 1/R² = ε²s^400 ≥ ε³; s^99/2 ≤ s^40 (exact: true) | holds | none |
| 3.12(a) trims | band (1, 2) at trims 0 and log 1.2 | (1, 1.5) out; (1.1, 1.9) in at 0; out at log 1.2 (1.2 > 1.1) | holds | none |
| 3.12(b) packets of every flow (new generality) | the theater's flow; any flow F | library Flow.Packet (F : Flow) (A : Type); Gate/Script.lean Packet A := Flow.Packet t.P.flow A | general form agrees with the library | stated for every flow |
| 3.13 lift | ℤ/4 | valMinAbs 0, 1, 2, −1; 2·valMinAbs ∈ (−4, 4] | holds | none |
| 3.13(d) palette (route rewritten) | dial of 2.7, ρ = G | log₂ vol(Pair r) = 30721.47 ≤ log₂(2G²) = 61441 ≤ log₂M_I = 1966080; each clause of SFP-II §0.6(c) checked | holds | route written clause by clause |
| 3.14(b) add report | symbolic | last component v_Y + (0, v_A.2 + v_B.2 − v_C.2) | sign of c pinned | none |
| 4.16 | ℚ(√2), ℚ(2^(1/3)); chart with r = s | Galois without √−1; not Galois; gap 0 against 4 | (c) strictly more general; chart needs distinct lines | none |
| 4.17(b) (PL §2.12 re-read) | bands (1, 2), (1, 100) | ℓ = 0.693147, log(2/ℓ) = 1.059660; ℓ = 4.605170, log(2/ℓ) = −0.834032; the term m·discFactor(m)·R_F/2 has no C | b ≤ 2a needed; monotone in C | §1.10 cited |
| 4.17 constant | D = 5, 10^5 | K0 = 10^12, K0/10^8 = 10^4 ≥ 5; K0 = 10^13, K0/10^8 = 10^5 | D ≤ K0/10^8 | none |
| 4.17 step 3 (PL-X §4.11 re-read, new form) | GateStep with tripods on seven axes, Laws, F Galois | (b): PrismAPI, Local, DigitSupply, Layouts ⇒ GateStepAll ⇒ GateStep; (c): closed terms for the last three | step holds under PrismAPI | citation updated |
| 5.18(b) tiles | 2U = 4, θ = 1, w = 1 | n = 8, side = 1/2, knots −1.75, −1.25, …, 1.75 | cover [−2, 2] | none |
| 5.18(c) | s = 10^(−6), d = 1000 | 1 − s^59 ≥ (1 − s^40)(1 + s^50); (d + 8)s^40 ≤ s^30 (exact: true) | holds | none |
| 5.19(a) | A = θ, θ² | (1 − q)(1 + θ)(1 + A) + 1 ≤ (1 − s^30)²·A·θ (exact: true); exponent −300(d + 8) + 100(d + 7) = −201700 | holds | none |
| 5.19(c) claim | s = 10^(−6) | (1 − 10^4·q)(1 − s^30)² ≥ 1 − s^10 (exact: true); spec (s^20, ε^4, ε^6, ε^(−10)) valid for APP-II §4.14(c) | holds | none |

Context: every statement of Layers 1–2 carries its standing environment ("Let e be a valid environment", "Let t be a stage"). 4.16 and 4.17 carry WAPI and PrismAPI in their statements.

Generality: the cone criterion and 1.5(o) hold for every finite ι; hosts and fees for every number field (resp. Galois field with √−1) and every finite set of axes; packets for every flow. The six tags stay a parameter (G7).

Imported lemmas, grepped at the Mathlib pin 9a422c5: `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean 659), `Real.one_sub_le_exp_neg` (667), `Real.volume_Icc_pi` (MeasureTheory/Measure/Lebesgue/Basic.lean 236), `ZMod.valMinAbs` (Data/ZMod/ValMinAbs.lean 27), `ZMod.valMinAbs_mem_Ioc` (75), `PadicComplex.isAlgClosed` (NumberTheory/Padics/Complex.lean 252), `PadicComplex.charZero` (248), `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean 365), `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean 98), `Chebyshev.theta` (NumberTheory/Chebyshev.lean 76), `one_add_mul_le_pow` (Algebra/Order/Ring/Pow.lean 99), `Nat.ceil` and `Nat.floor` (Algebra/Order/Floor/Defs.lean 129, 125), `finsum` (Algebra/BigOperators/Finprod.lean). Nothing is taken from Tau Ceti.

Supplier sections re-read at the current heads:
- PressureLawsAndTaggedPackets (#7656): §§1.9, 1.10, 2.5 (Laws = Probing ∧ Grading ∧ Angular ∧ Sensors), 2.9 (Fit), 2.10 (Good, Engines), 2.12, 5.8.
- PressureLawsAndTaggedPacketsPartIII (#8415): §§1.2 (Arenas for C), 3.7, 3.8, 4.9(d).
- PressureLawsAndTaggedPacketsPartIV (#8422): §§2.2 (a), (c), 2.3, 2.12, 3.6, 3.7, 4.9, 4.12, 5.10 (a)–(h).
- PressureLawsAndTaggedPacketsPartXII (#8367): §4.15 (a), (b).
- ArithmeticTensorProductFormulaPartX (#8408): §§2.5, 3.2, 3.3, 4.2, 4.3.
- RankAndOrderOfVanishing (#7620): §4.1.
- ActivationOfProjectedProductsPartV (#8490): §3.14.
- SimultaneousFeasibilityOfPricesPartII (#8496): §§0.1, 0.2, 0.4, 0.5, 0.6, 0.7, 0.12(e), 5.17(e).
- PressureLawsAndTaggedPacketsPartV (#8425): §2.3(a), where the tripods datum is that of ArithmeticTensorProductFormulaPartX §4.3.

## Notions moved down from later roadmaps

None. Three general statements belong to suppliers that are open pull requests. Each is stated here with a sentence saying where it belongs: the cone criterion 1.4(c) and the comparison 1.5(o) (PressureLawsAndTaggedPacketsPartIV §5.10, its Layer 5), and the monotonicity 4.17(b) (PressureLawsAndTaggedPackets §2.12, its Layer 2). Neither supplier is later in the merge order.

## Proposed Part IIs

None is needed by the targets. A general tag count (1 to 10·log d tags, OAI26TSF Definition 8.1) would change the constants from 1.5(c) on; 5.20 records it.

## Gaps

None; plan.json has `"gaps": []`.

## Sources

- All three sources are certified and read: OAI26TSF, OAI26BSD, OAI26lib. No text was missing, and no needs-references.toml was written.
- Locators re-checked against the worker's extractions:
  - OAI26TSF Definition 8.1: p. 167 (line 8257, page marker 167).
  - Definition 8.8: p. 170 (line 8401).
  - Theorem 9.27 and Definition 9.28: p. 260 (lines 12961, 12981).
  - Definition 9.30: p. 262 (line 13046).
  - OAI26BSD Proposition 3.43: p. 63 (line 3077).
  - The other printed pages are those the two reviews confirmed.
- Library files re-read at commit 25d68c0: Gate/Measure.lean (Wire, air, focus, see, cap at lines 96–125), Gate/Script.lean (Packet at line 37), RankCircuits/Flow/Raw.lean (Flow.Packet at line 112), Housing/Pin.lean (Ride.end_height, Ride.end_height₂, Ride.transfer, Ride.transferTag, Gate.tag, Fits.good, Gate.range). The version note of OAI26lib in sources.toml lists them.
- *Classical citations.* Standard facts are cited to Mathlib or to supplier sections. The polyhedral-cone fact behind 1.4(c) and the box-mass fact behind 1.5 are proved in the routes. The equivalence of P(1/2) with the Riemann hypothesis is no longer asserted (change 7). Every other statement of the README is new with the source collection (OAI26TSF, OAI26BSD, OAI26lib), which is the only family of texts in its References: the geometry of cells, bricks and signed cell tables, the pins, dials, stages, theaters, scripts, voices, houses, hosts, the uniform fees and the activation supply.

## Ownership against open work

- **Searched** (`roadmaps grep`, main and the 496 open roadmap pull requests at their heads), by object: signed cell tables, Hospitality, uniform fees, activation supply, far targets, the cone criterion, Close(a, ·, ·), theaters, cellSector/brickSector, logarithmic comparison. The board packages were searched too.
- **Result: no second owner.**
  - "cone criterion" hits are other objects (Kostant's criterion, ample cones).
  - "theater" in ArithmeticTensorProductFormulaPartIV is a library locator (Theater.schedule) of another object.
  - PressureLawsAndTaggedPacketsPartXII names "the uniform fees of SimultaneousArithmeticRealization" as its consumer.
  - ActivationOfProjectedProductsPartV says "Hosts are SimultaneousArithmeticRealization's".
  - ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV name this roadmap as a consumer of the sections cited here.
  - SimultaneousArithmeticRealizationPartII (accepted design) owns packets of a flow *with their decks* and states that the definition is this roadmap's 3.12(b), now stated for every flow.
- **The SFP vocabulary** has its placed text in SimultaneousFeasibilityOfPricesPartII Layer 0, cited there (change 2); this roadmap states none of it.
- **Overlaps.** `roadmaps overlaps SimultaneousArithmeticRealization` answers that no such roadmap is on main or in an open pull request: no second copy, no dropped id, no open revision of this roadmap.

## Dependency check

Final output (README as submitted):

```
candidate: SimultaneousArithmeticRealization is not in the merge order yet; checked as if placed after SimultaneousFeasibilityOfPricesPartII (the intake inserts it when its design is accepted)
depcheck: 122 roadmaps, 566 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Section check

Final output (README as submitted):

```
UNRESOLVED: README.md:111: ActivationOfProjectedProductsPartII §4.14: no roadmap has that name
UNRESOLVED: README.md:325: ActivationOfProjectedProductsPartII §2.6: no roadmap has that name
UNRESOLVED: README.md:460: ActivationOfProjectedProductsPartII §1.1: no roadmap has that name
UNRESOLVED: README.md:460: ActivationOfProjectedProductsPartII §1.2: no roadmap has that name
UNRESOLVED: README.md:529: ActivationOfProjectedProductsPartII §2.6: no roadmap has that name
UNRESOLVED: README.md:529: ActivationOfProjectedProductsPartII §4.15: no roadmap has that name
UNRESOLVED: README.md:572: ActivationOfProjectedProductsPartII §2.6: no roadmap has that name
UNRESOLVED: README.md:572: ActivationOfProjectedProductsPartII §4.15: no roadmap has that name
UNRESOLVED: README.md:572: ActivationOfProjectedProductsPartIV §1.1: no roadmap has that name
UNRESOLVED: README.md:572: ActivationOfProjectedProductsPartIV §2.8: no roadmap has that name
UNRESOLVED: README.md:618: PressureLawsAndTaggedPacketsPartX §4.11: no roadmap has that name
UNRESOLVED: README.md:657: ActivationOfProjectedProductsPartII §4.14: no roadmap has that name
UNRESOLVED: README.md:683: ActivationOfProjectedProductsPartII §4.14: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ActivationOfProjectedProductsPartV (#8490 at d6fc2f4); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 13 finding(s) against 04c2a5ba2b7d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 13 lines are true of the tree. ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are not on main, not in an open pull request and not in the merge order. PressureLawsAndTaggedPacketsPartX is in the merge order with an accepted package but has no open pull request, so the check cannot read it. Every cited id was checked at those texts (Decisions). The section check flags no SimultaneousFeasibilityOfPrices citation (change 2), and there is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The lines go once the three suppliers have readable texts. Writing them without the sign would hide them from the checks; the review of the SimultaneousArithmeticRealizationPartII package raised that form as a finding.

`roadmaps resolve` lists the same three names (first occurrences at README lines 40 and 46) and no Lean name.

## Citations of the citing targets

The citers of the filed numbering map through the Conventions table: §n → minor id n, clause letters kept. SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIV, the two accepted citers, cite 1.1, 1.1(e), 1.2, 1.4, 1.6, 2.7–2.11, 3.12(b)–(d), 3.13(a)–(b), 3.14, 3.15(d). Each id exists here with the subject they give it (shares in 1.6(g); wires, air, see_a, cap in 2.10; core in 2.11). Parts III and V, ObstructionToMixing I–III, InterpolationAtRetainedPlaces I–V, VerticalFluxReduction II–III and RestrictionToSynchronizedIntervalsPartVIII cite filed numbers that map the same way (triage G1).

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope (family, chain, layers) | Summary, How to read the build, Scope and ownership | reworded; the chain is in Scope as prose pointers in the family's numbering |
| Deep terms | Conventions (WAPI, PrismAPI, prime count); *Deep terms* of 4.16, 4.17 | reworded |
| What the statuses mean | Conventions, Sources and status | reworded |
| Owned elsewhere | Scope and ownership, Exact supplier contracts | moved. Citations follow their texts: SFP-I §§1, 2, 5, 6, 7 → SimultaneousFeasibilityOfPricesPartII §§0.1, 0.2, 0.4, 0.5, 0.6, 0.7, the board having placed that text there (each section says it belongs in SimultaneousFeasibilityOfPrices Layer 1); SFP-I §12(e) → SimultaneousFeasibilityOfPricesPartII §0.12(e); "SFP §13" (inventory theorem) → SimultaneousFeasibilityOfPricesPartII §5.17(e), the base roadmap being named in words; PL-V §3(a) (tripods) → ArithmeticTensorProductFormulaPartX §4.3 (PressureLawsAndTaggedPacketsPartV §2.3(a) recalls it from there); PL §15(b) → Mathlib `Chebyshev.tendsto_theta_div_atTop` |
| Notation | Conventions | reworded; (A↑)/(A↓) as 1.5(o) |
| §1 | 1.1 | reworded; (a)–(e) kept |
| §2 | 1.2 | reworded; (a)–(e) and the Check kept |
| §3 | 1.3 | reworded; claims grouped (i)–(v); Check kept |
| §4 | 1.4 | reworded; (a)–(d) kept |
| §5 | 1.5 | reworded; (a)–(c), with (o) |
| §6 | 1.6 | reworded; (d)'s "if moreover" as "under the hypotheses of (c) on q"; the share named in (g) |
| §7 | 2.7 | reworded; scale cited at SimultaneousFeasibilityOfPricesPartII §0.5 |
| §8 | 2.8 | reworded; grid cited at SimultaneousFeasibilityOfPricesPartII §0.1(a) |
| §9 | 2.9 | reworded; clock at SimultaneousFeasibilityOfPricesPartII §0.1(c) |
| §10 | 2.10 | reworded; wires, site, label identification named W(a), air, see_a, cap; Check kept |
| §11 | 2.11 | reworded; the trimmed site of a wire named core(ξ) |
| §12 | 3.12 | reworded; packets stated for every flow, the filed packet (a desk of the kit's flow) being the theater's case; (a) T1 |
| §13 | 3.13 | reworded; (d) T1, proved in the collection's Lean development |
| §14 | 3.14 | reworded; (a) T1, proved in the collection's Lean development |
| §15 | 3.15 | reworded; (d), (e) under WAPI as filed |
| §16 | 4.16 | (a), (b) same, reworded; status as filed; tripods at ArithmeticTensorProductFormulaPartX §4.3 |
| §17 | 4.17 | (a)–(c) same, reworded; "P" written P(1/2) (RankAndOrderOfVanishing §4.1 at σ = 1/2); gate step at PressureLawsAndTaggedPacketsPartX §4.11(b), (c); status as filed |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded; (a), (b) T1, (c) T2 |
| §20 | 5.20 | reworded; printed numbers and pages; no status |
| Why it matters | Summary, first paragraph | reworded; end goal as filed. The claim that RankAndOrderOfVanishing and TateShafarevichFiniteness cite the uniform fees is not carried (their texts do not) |
| Known sources | References, sources.toml | printed numbers; no LaTeX or file line numbers |

## Beyond the filed text

- 1.1, 1.2 API bullets, among them that post and pre of a signed cell table by a scalar are signed, which makes the side conditions of the voice clauses post and pre automatic.
- 1.5(o) as a clause for every finite ι (from the filed Notation).
- 2.8: g(r) is a grid; adjust preserves volume.
- 2.10: the names W(a), air, see_a and cap, and the statement that see_a is an additive bijection (library `see`).
- 2.11: the name core(ξ) (library `focus`).
- 1.6(g): the name *share*.
- 3.12(b): packets of every flow (library `Flow.Packet`).
- 4.16(c) and 4.17(d) (triage G3, G4).
- Checks beyond the filing's two (the rows marked in the adversarial table).
- Route inputs named where the filing left them implicit:
  - PressureLawsAndTaggedPacketsPartIII §1.2 (Arenas for C);
  - PressureLawsAndTaggedPacketsPartIV §§4.9(b), 4.12(a);
  - PressureLawsAndTaggedPackets §1.10;
  - `Real.volume_Icc_pi`, `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `ZMod.valMinAbs_mem_Ioc`.
- The Conventions bullet on formal statements, and the sentence that no section asserts a Riemann hypothesis (triage G8).

## Doubts about the filed text

- **The composition behind §17(c).** The route of §17(c) is a composition whose unconditional form is a prime count of Riemann-hypothesis strength: PrismAPI and WAPI (PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9(d)), the hosts of 4.16(c)(ii) and the route through zeros compose to an unconditional P(1/2). The filed statuses keep every section conditional, and so does the README (G8). The whole chain rests on a machine-written, unrefereed manuscript and library.
- **"PL-III §§7–9" on the filed Needs of §17.** The route needs only §3.7, the definition of PrismAPI, which is a hypothesis there; §3.8 and §4.9 are named in prose. This changes no statement.
- **Plain slips.** None corrected. The filed route of §5(c) ends with (1 − s^498)·ε^10; the README writes (1 − s^490)·ε^10, from the stated consequence of the first claim; both bounds hold.
- **Triage G5 not followed** (Decisions): the filed text and the library put houses, hosts, Hospitality and Uniform(K0) under WAPI.
- **Unplaced suppliers.** The filed routes of §§2, 9, 13, 15, 16, 18 and 19 apply ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV, and §17 applies PressureLawsAndTaggedPacketsPartX. None of the three has a text the tools read. Their ids were checked at their designs; the statuses stay as filed.

No passage of a fetched text or of another roadmap asked for an action outside this job.
