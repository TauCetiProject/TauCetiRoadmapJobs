# DESIGN-SimultaneousArithmeticRealization: report

## What the design covers

The design writes Part I of the five-part family SimultaneousArithmeticRealization in the README shape. The files are packages/SimultaneousArithmeticRealization/design/README.md (about 830 lines) and design/plan.json (20 targets in 5 layers, one per README section, no gaps). sources.toml has three entries; their locators and `cited_for` now carry the README ids.

- **Layers and ids.** The minor id is the filed § (triage G1): §§1–6 → 1.1–1.6, §§7–11 → 2.7–2.11, §§12–15 → 3.12–3.15, §§16–17 → 4.16–4.17, §§18–19 → 5.18–5.19, and §20 → 5.20 (comparison). New clauses take free letters: 1.5(o), 4.16(c) and 4.17(d). Conventions carries the mapping table, so the fifteen citing targets can map their citations.
- **What is stated.**
  - Layer 1: environments, cells, bricks, stocks; signed cell tables, scalars, Missing, Vote and the square law; chosen sectors; the activation problem of a table and Ready; the Up/Close calculus; sectors of cells and bricks with the cone criterion; the angular-mass-versus-volume comparison and the masses of cell sectors; the pins.
  - Layer 2: dials, stages, theaters, site masses and wire capacities, hops and the intermediate cones.
  - Layer 3: SKUs, items, demands, scripts, tones, casts, palette(x), Direct, slot and lane actions, lyrics, voices, shows, Booking, houses, Audience.
  - Layer 4: hosts, Hospitality, hosts over every number field and finite set of axes, Score, Uniform(K0), monotonicity of Packets in its constant, and the uniform fees with and without Hospitality.
  - Layer 5: far targets, tiles, radii, rows, the fuel sector, the activation supply, and the comparison with OAI26TSF and OAI26BSD.
- **End goal.** The Summary opens with the end goal as filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. It names SimultaneousArithmeticRealizationPartV (the realization theorem, through Parts II–IV) as the roadmap that stands between.

## Decisions

- **Supplier citations.**
  - *Signed form.* These suppliers have open pull requests and are in the merge order, so the section check reads them at their heads: PressureLawsAndTaggedPackets (#7656), PressureLawsAndTaggedPacketsPartII (#8410), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartIV (#8422), PressureLawsAndTaggedPacketsPartXII (#8367), ArithmeticTensorProductFormulaPartX (#8408) and RankAndOrderOfVanishing (#7620).
  - *Bare form.* These suppliers are board-only and appear on *Needs:* lines and in Dependencies paragraphs as `Name 4.14`, with the full name before each id: ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, SimultaneousFeasibilityOfPrices and PressureLawsAndTaggedPacketsPartX have designs on board branches, and ActivationOfProjectedProductsPartV has only its target. This follows the family's practice (ActivationOfProjectedProductsPartIV design, PressureLawsAndTaggedPacketsPartIII design) and the triage's R1/G2. Prose uses §.
  - *Ids of the board-only suppliers.*
    - ActivationOfProjectedProductsPartII: 1.1, 1.2, 2.6, 4.14, 4.15 (its design README).
    - ActivationOfProjectedProductsPartIV: 1.1(d), 2.8(b) (design).
    - SimultaneousFeasibilityOfPrices: 1.1, 1.2, 1.5, 1.6, 1.7 (design).
    - PressureLawsAndTaggedPacketsPartX: 4.11(b)–(c) (FIX-DESIGN r3 head).
    - ActivationOfProjectedProductsPartV: 3.14(d) (the id its target fixes; it has no design yet).
- **Placement for the intake.** The depcheck cannot see board-only suppliers, so it places this roadmap after ArithmeticTensorProductFormulaPartX. The intake must place it after ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPrices and PressureLawsAndTaggedPacketsPartX once their designs are accepted. ActivationOfProjectedProductsPartV has no design yet, and its id 3.14(d) must be re-checked when it has one. Each bare citation should get its sign back once its supplier has an open pull request.
- **ArithmeticTensorProductFormulaPartX mapping.** Its Conventions table was read at the head of #8408:
  - filed §5 → 2.4–2.5 (modular prices of a scene: 2.5);
  - §7 → 3.1–3.3 (charts: 3.2; the star scene: 3.3);
  - §12(a) → 4.2(a);
  - §12(b) → 4.3(b) (the tripods datum on J = {0, …, 6}).
- **Composite of PressureLawsAndTaggedPacketsPartIV.** The triage's "composite C1" is PressureLawsAndTaggedPacketsPartIV §4.12(a) at its head: Laws, Harvest, Rebates, Gaussian and Destruction for the setup of a kit with an estate. 4.17 cites it together with §§2.3, 3.6(b), 3.7(a) and 4.9(b).

## Triage items G1–G10

| Item | Followed? | Note |
| --- | --- | --- |
| G1 ids | yes | minor id = filed §; table in Conventions |
| G2 supplier map | yes, with heads | PL-IV composite = §4.12(a); ATPF-X ids as above; APP/SFP/PL-X bare |
| G3 hosts over every K and finite ι | yes | 4.16(c)(i), (ii) |
| G4 fees without Hospitality | yes | 4.17(d)(i), (ii); the filed 4.17(c) said to follow |
| G5 WAPI only in theorems | **not followed** | Filed text followed instead. In OAI26lib, RC/DeskTheory/Estate.lean declares `variable [WAPI]` before `structure Estate`, whose field `lab` uses `hotLab`. RC/DeskTheory/Translator.lean declares `hotLab` under `variable [World.Rules S v.1]` (file lines 132, 163 and 169). PressureLawsAndTaggedPacketsPartIV §2.2 defines estates "under WAPI", because the hot lab is a lab only under the world rules. So houses, hosts, Hospitality, Uniform(K0) and Audience are defined under WAPI, as filed; Score and Booking are WAPI-free |
| G6 ownership hinges | yes | §4(c) and (A↑)/(A↓) stay here: PL-IV at its head states neither. (A↑)/(A↓) become clause 1.5(o) instead of a Convention, so that the routes cite a target. §17(b) stays here with a "belongs with PL §2.12" sentence. Tripods = ATPF-X §4.3. §16 cites APP IV 2.8(b) and APP V 3.14(d) |
| G7 names | yes | `P(1/2)`; homonyms listed in Conventions; no library name reused in plan.json |
| G8 no unconditional P(1/2) | yes | Conventions and Scope sentences; RankAndOrderOfVanishing §4.1(c) not cited |
| G9 Checks | yes | dial exists plus its negative control; stock with Fits; only signed table 0; Ready at D = ∅; Close at 0 |
| G10 statuses, locators | yes | statuses as filed; printed pages checked; library file line numbers dropped in favour of declaration names (the brief forbids line references in the README) |

## Adversarial pass

The values were computed in pure Python. Exact rationals were used at s = 10^(−6), d = 1000, the extreme a valid environment allows (d²s ≤ 1); the script is kept with the job, outside the package.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: angular constant κ ≥ 10^(−(#ι+2)) | d = 0…3000 | min c_d = 0.18998 at d = 5; c_0 = 1, c_1 = 0.5, c_2 = 0.31831; log10 c_d ≥ −(d + 2) for all d | holds | none |
| Conventions: witness of (A↑)/(A↓) | one axis, [−1, 1] | dens(√2)·2 = 0.353553 ≤ mass = 0.707107 ≤ dens(1)·2 = 1 | holds | witness added |
| 1.1 Fits | the stock of G9; the brick with shifts e_0 | good cell (|c − z| = 0, 1/M ≤ s^1000); shift at H = 1 for e_0 | Fits holds; e_0 fails it | negative control added |
| 1.1 Valid | d = 999 | 1000 ≤ d fails | not valid | Check |
| 1.2 signed tables, scalars | the stock of G9; a cross-colour swap | the only signed table is 0 (0 ≠ 1 = σ_1); post(swap, G)(1, 1, y) = 1 asks 0 = 1 | colour clause needed | API "post/pre of signed are signed" added, with Check |
| 1.2 Ready at D = ∅ | the empty matrix certificate | claim 0; spec q = h = 10^(−6), δ = qh, P = 1/q valid; range vacuous | holds for every table | Check as filed |
| 1.2 Square(0,0,0,0) | c = 0 | agree, apart vacuous; cover only for c ≠ 0 | holds | API |
| 1.3 (i) | e^(b/2) ≤ 1 + b on b ∈ [0, 1] (101 points) | max at b = 1: 1.6487 ≤ 2 | holds | none |
| 1.3 (v), first claim | (1 − a/2)e^a ≥ 1 on [0, 1] | minimum 1.0 at a = 0 | holds | none |
| 1.3 (v), second claim | Close(1, e, 1), b = 1 | e ≤ e, 1 ≤ e²; |e − 1| = 1.718282 > 1 | a ≤ b/2 cannot become a ≤ b | Check added |
| 1.3 inverse with 1/0 = 0 | x = 0 | Close forces y = 0; both inverses 0 | holds | none |
| 1.3 Close(0, x, y) | x = y, x ≠ y | iff x = y ≥ 0 | holds | Check as filed |
| 1.4(a) volume | solid cell | vol·((1 − t)ε)^6 via `Real.volume_Icc_pi` | holds | none |
| 1.4(b) | s = 10^(−6), d = 1000 | first centre ≥ s^(−1000) − s^1000 ≥ s^(−500); 2M ≤ M^10 ≤ 1/ε | holds | none |
| 1.4(c) cone criterion | ι = ∅, f = p_∗, c_∗ = 1, w_∗ = 1/2; ι = {1}, f = p_1, c = (0, 1), w = (1/2, 1) | first: {p_∗ ≥ 0}; second contains (−1/4, 1) with p_∗ < 0 | w_∗ < c_∗ needed | two Checks added |
| 1.4(d) | d = 1000, s = 10^(−6) | 8dεs^20 ≤ 8·10^3·10^(−120) < 1; brick slopes ≥ 10^120/2 vs cell slopes ≤ 2000 | holds | Check |
| 1.5(o) | ι = ∅ | mass = vol = 1, dens(1) = 1 | equality | Check |
| 1.5(a) | s = 10^(−6) | √(2d)·s^(−10) ≤ √d·s^(−450) since √2 ≤ s^(−440); 2d ≤ s^(−10) | holds | none |
| 1.5(b) | d = 1000, z = 2 | log10(√1000·2)^1008 = 1815.438236 on both sides | holds | Check (z^(d+6) off by z² = 4) |
| 1.5(c) | s = 10^(−6), d = 1000 | (d + 8)s ≤ 1; s^498 + (2d + 12)s^5 ≤ s^4; s^498 + s^4 ≤ s^3 (exact) | holds | none |
| 1.6 key estimate | s = 10^(−6), d = 1000 | 10s ≤ 1; s^10·d ≤ 1/2; s^4(2 + d) ≤ 1/10; T > 2 gives 1/s³ ≤ 1/s, false | holds | none |
| 1.6(d) | p_∗ ≥ 1/2 against the threshold 3/10 | p_∗(1 − s^5)/2 + s^5/10 < (p_∗ − s^5/10)/2 iff p_∗ > 3/10 | holds | "if moreover" written as "under the hypotheses of (c) on q" |
| 1.6(e) | travel 1 vs 2 | 2s^10 + ε/s ≤ s^8; travel 2 gives |T − 1|·|σ_a| = 1 > ε/s | Pinned excludes T = 2 | Check |
| 2.7 dial | the scale of G9 | log₂H = 2.613·10^42; log₂N = 3.072·10^8; log₂ n = 3.072·10^12; log₂ d^10000 = 199316; log(1/ε) = 1.8114·10^60, log₂ of its 10000th power = 2.0017·10^6; width = 1.386294; J^4 ≥ 10^5 | all inequalities hold | Check |
| 2.7 negative | J = 10^6 | no scale (SFP 1.5, Checks) | no dial | Check |
| 2.8 vol(S(r)) | one colour, one slot, one lane | mass ω·width/W = ρ·width | holds | Check |
| 2.9 units | r = one; doubled shard | E = 2nNW, Z = 2n²NW; D/Z halves | holds | Check |
| 2.10(a) window | d = 1000, ε ≤ s^(10^6) | ε^94 ≤ 10^(−5.6·10^8) ≤ κ (κ ≥ 10^(−1008)) | nonempty | Check |
| 2.10(b) | ρ ∈ [1, G] | M/s ≤ M² ≤ 1/ε; ρ ≤ G ≤ 1/ε | holds | none |
| 2.10(c), (d) | finite sums | per row #r·2μ·k log 2/E = vol/N; the row bounds sum to 2·vol | consistent with the factor 2 of (a) | Check as filed |
| 2.11(a) | N = 1 | offsets half, −half; prev(0) = 1 | alternate cyclically | Check |
| 2.11(c) | s = 10^(−6), d = 1000 | 2s^(−100) + s^100/2 ≤ s^(−199); (d + 6)s² ≤ 1/2; R/w = s^(−300) ≤ M; 1/R² = ε²s^400 ≥ ε³ | holds | none |
| 2.11(d), (e) | the brick ride at H and at the active tag | |r_H − r_∗·offset| ≤ 2εs^10 + 4δ ≤ s^5ε/10; |q_k − q_∗cen_k| ≤ εs^100 + 4Mε² ≤ s^5ε/10 | holds | routes written out |
| 3.12(a) | band (1, 2) at trims 0 and log 1.2 | (1, 1.5) out, (1.1, 1.9) in at trim 0; out at log 1.2 (1.2 > 1.1) | holds | Check |
| 3.13 lift | ℤ/4 | valMinAbs: 0, 1, 2, −1 | holds | Check against the representative 3 |
| 3.13(d) palette | ρ = width = G = 10^6 | vol(Pair r) = 2·10^12 ≤ G^64 ≤ M_I | holds | Check |
| 3.14(a) | cross-colour swap | u′ = 0, so slotMul = 0 | colour trim needed | Check |
| 3.14(b) add report | symbolic | last component v_Y + (0, v_A.2 + v_B.2 − v_C.2) | sign of c pinned | Check |
| 3.15 house | space(r) = spaceAt(n, Z(r)) | n > 0, Z(r) > 0 | covers every shard | Check |
| 4.16(b), (c) | ℚ(√2), ℚ(2^(1/3)), ℚ(i) | Q(√2): Galois, no √−1; Q(2^(1/3)): not Galois; route uses neither | (c) strictly more general | Check |
| 4.16 chart | r = s on an axis | 1 and −1 map to one grove; gap 0 vs 4 | not an apartment | Check |
| 4.17(b) | bands (1, 2) and (1, 100) | ℓ = 0.693147, log(2/ℓ) = 1.059660; ℓ = 4.605170, log(2/ℓ) = −0.834032 | b ≤ 2a needed | Check |
| 4.17(c), (d) constant | D = 5 and D = 10^5 | K0 = 10^12 and K0/10^8 = 10^4; K0 = 10^13 and K0/10^8 = 10^5 | D ≤ K0/10^8 | Check |
| 4.17(d) generality | hosts on ι ≠ Axis(d) | Score reads only the estate and the tripods (AM/Fees.lean, supply) | holds | added as (d) |
| 5.18(b) | 2U = 4, θ = 1, w = 1 | n = 8, side = 0.5, knots −1.75…1.75, cover [−2, 2] | holds | Check |
| 5.18(b) at the dial | s = 10^(−6) | 2s^(−80) ≥ 3s^(−20); m_Z ≤ (1 + s^10)·2ε^(−4100) ≤ ε^(−5000) | holds | Check |
| 5.18(c) | s = 10^(−6), d = 1000 | (1 − s^59) ≥ (1 − s^40)(1 + s^50) exact; (d + 8)s^40 ≤ s^30; 1 + (d + 6)U² ≤ s^(−42) | holds | none |
| 5.19(a) | A = θ and A = θ² | (1 − q)(1 + θ)(1 + A) + 1 ≤ (1 − s^30)²Aθ exact at s = 10^(−6) | holds | none |
| 5.19(a) exponent | Ry/Rx = s^(−300) | −300(d + 8) + 100(d + 7) = −(200d + 1700) = −201700 at d = 1000 | A ≥ θ | Check |
| 5.19(b) | c_i = s^(−500); c_i = 0 | q·c_i ≥ 10F, 4s^30 ≤ q; at c_i = 0 β is unconstrained | far coordinate needed | Check |

Context. Every statement of Layers 1–2 carries its standing environment ("Let e be a valid environment", "Let t be a stage") in its sentence. 4.16 and 4.17 carry WAPI and PrismAPI in their statements.

Generality. Two clauses were widened:
- the cone criterion 1.4(c) and the comparison 1.5(o) are stated for every finite ι;
- hosts and the fees (4.16(c), 4.17(d)) are stated for every number field (respectively every Galois field with a square root of −1) and every finite set of axes.

The six tags stay a parameter, as G7 says.

Imported lemmas. Every route input is a target here, a supplier section at its head (or in its board design for the bare-cited ones) or a Mathlib declaration grepped at the pin. Grepped: `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg` (Analysis/Complex/Exponential.lean 659, 667), `Real.volume_Icc_pi` (MeasureTheory/Measure/Lebesgue/Basic.lean 236), `ZMod.valMinAbs`, `ZMod.valMinAbs_mem_Ioc` (Data/ZMod/ValMinAbs.lean 27, 75), `one_add_mul_le_pow` (Algebra/Order/Ring/Pow.lean 99), `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean 98), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (NumberTheory/Padics/Complex.lean 252, 248), `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean 365), and `finsum`, `Nat.ceil`, `Nat.floor`.

## Notions moved down from later roadmaps

None. Three general statements belong to suppliers that are still open pull requests, so they cannot receive an addition on main; each is stated here with a sentence saying where it belongs:
- the cone criterion 1.4(c) (with PressureLawsAndTaggedPacketsPartIV §5.10);
- the angular-mass comparison 1.5(o) (with PressureLawsAndTaggedPacketsPartIV §5.10);
- the monotonicity of the packet estimates 4.17(b) (with PressureLawsAndTaggedPackets §2.12).

None of these suppliers is later in the merge order.

## Proposed Part IIs

None is needed by the targets. A general tag count (between 1 and 10·log d tags, as in OAI26TSF Definition 8.1) would change the constants of 1.5(c) and the later layers. The triage's G7 does not ask for it, and 5.20 records it.

## Gaps

None. plan.json has `"gaps": []`.

## Sources

- All three sources are read and certified: OAI26TSF, OAI26BSD and OAI26lib. No text was missing, and no needs-references.toml was written.
- Locators checked against the extractions:
  - OAI26TSF Definitions 8.1 and 8.2: p. 167 (worker extraction lines 8257, 8274; page marker 167, running head "Finiteness of Tate–Shafarevich groups 167");
  - Definitions 8.3 and 8.4: p. 168 (8296, 8314);
  - Definitions 8.5 and 8.6: p. 169 (8346, 8371);
  - Definitions 8.7 and 8.8: p. 170 (8397, 8401);
  - Theorem 9.9: p. 238 (11824);
  - Theorem 9.27 and Definition 9.28: p. 260 (12961, 12981);
  - Definitions 9.29 and 9.30: p. 262 (13043, 13046);
  - OAI26BSD Proposition 3.43: p. 63 (3077, running head "… elliptic curves 63").
- Thirty-one further files of OAI26lib were read through the sources service, each into a scratch manifest, so the package manifest keeps its single key OAI26lib. They are Housing, Gate, Arrow, ANG/SKU and Apex/Huge (the version note now lists them), plus Housing/Ops.lean.
- The routes are the filing's own, checked against these files.
- *Classical citations.* No classical fact outside Mathlib is used. The polyhedral-cone fact behind 1.4(c) and the box-mass fact behind 1.5 are proved in the routes. Every statement of the README is new with the source collection (OAI26TSF, OAI26BSD, OAI26lib), except the Mathlib facts and the cited supplier sections.

## Ownership against open work

- **What was searched.** `roadmaps grep` covered main and the open roadmap pull requests at their heads (480 pull requests in the index of 2026-12-24) for: logarithmic comparison / Close(a, x, y), signed cell tables, Hospitality, uniform fees, far targets and the cone criterion. The board packages were searched for the same objects.
- **Result: no second owner.**
  - The hits on "logarithmic comparison" and "cone criterion" are other objects: AutomorphicBundles, ShimuraData §3.11 (the Kostant cone criterion), ToroidalSemistableReduction §0.1 and AbelianSchemesAndArithmeticModuli (ample cones).
  - PressureLawsAndTaggedPacketsPartXII names "the uniform fees of SimultaneousArithmeticRealization" as a consumer.
  - The ActivationOfProjectedProductsPartV target says that hosts belong to this roadmap's §16.
  - ActivationOfProjectedProductsPartII §3.10 (polyhedral cones and the sandwich) does not state the cone criterion.
- **Overlaps.** `roadmaps overlaps SimultaneousArithmeticRealization` answers that no such roadmap is on main or in an open pull request, so this text has no second copy and no dropped ids to report.
- **Stability of the cited ids.** For PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV, `roadmaps overlaps` lists no other open pull request that changes the roadmap, no dropped id and no id that only an open revision defines. Every signed supplier is a new roadmap in a single open pull request, cited at that head.

## Dependency check

```
candidate: SimultaneousArithmeticRealization is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 497 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

A probe confirms that the check reads the signed citations. On a scratch copy, the *Needs:* line of 1.5 was given `PressureLawsAndTaggedPacketsPartIV §5.99` and `PressureLawsAndTaggedPacketsPartXII §4.99`, and the check returned 2 UNRESOLVED ("not in the README").

`roadmaps resolve` lists only the five board-only names (ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPacketsPartX). It lists no Lean names.

The worker's scans of the README return [] for process residue, private paths, LaTeX, pull-request numbers, TeX residue, layer ids and target ids. No dropped name (dropped-names list of the brief) occurs.

## Citations of the citing targets

The citers of the filed numbering map through the Conventions table: §n → minor id n, with every clause letter kept. Read off the triage's G1 table:
- SimultaneousArithmeticRealizationPartII cites 1.1(a), 1.2(a)–(c), (e), 1.4(b), (d), 1.6(g), 2.7–2.11, 3.12(b), 3.13(b), 3.14(a)–(b) and 3.15(d).
- SimultaneousArithmeticRealizationPartV cites 1.2(a), (e), 1.6(g), 2.7–2.9, 2.10(b), 2.11(d), 3.12(b)–(d), 3.13(a), (b), (d), (e), 3.14(a), 3.15(b)–(d), 4.16(b) and 4.17, 4.17(c).
- ObstructionToMixing cites 1.1(a) and 1.3.
- InterpolationAtRetainedPlacesPartIV and InterpolationAtRetainedPlacesPartV cite 3.15(e), 4.16(a)–(b), 4.17(a) and 4.17(c).
- RestrictionToSynchronizedIntervalsPartVIII cites 3.15(e), 4.16(b) and 4.17(c).

The new clauses 4.16(c) and 4.17(d) may be cited where only the general forms are needed.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope (the family, the chain, the layers) | Summary, How to read the build, Scope and ownership | reworded. The chain is given in Scope with the family's numbering, as prose pointers. The headline is the realization theorem of SimultaneousArithmeticRealizationPartV |
| Deep terms | Conventions (WAPI and PrismAPI; the prime count), 4.16 and 4.17 (*Deep terms*) | reworded |
| What the statuses mean | Conventions, Sources and status | reworded |
| Owned elsewhere | Scope and ownership, Exact supplier contracts | moved. The filed citations follow to the owners' ids (Decisions). "PL-V §3(a) (tripods)" follows the text to ArithmeticTensorProductFormulaPartX §4.3, where it is now: PressureLawsAndTaggedPacketsPartV 2.3(a) itself recalls the datum from there. "PL §15(b)" (the qualitative prime number theorem) is Mathlib `Chebyshev.tendsto_theta_div_atTop` |
| Notation | Conventions (axes, momenta, rectangles, angular measure, words with other meanings, two frames, two banks) | reworded. (A↑) and (A↓) moved to 1.5(o) |
| §1 | 1.1 | reworded; clauses (a)–(e) kept |
| §2 | 1.2 | reworded; clauses (a)–(e) and the Check kept |
| §3 | 1.3 | reworded; the claims are grouped (i)–(v); the Check kept |
| §4 | 1.4 | reworded; (a)–(d) kept |
| §5 | 1.5 | reworded; (a)–(c) kept, with the Notation's (A↑)/(A↓) as (o) |
| §6 | 1.6 | reworded. In (d), "If moreover" is written "under the hypotheses of (c) on q (Ride(q, a, T) with T ≤ 2)", which is how the filed route reads it (|q_∗| ≤ s^5/10 from (c)); its "in particular" keeps the hypotheses of (d) |
| §7 | 2.7 | same, reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded |
| §10 | 2.10 | reworded; the Check kept |
| §11 | 2.11 | reworded |
| §12 | 3.12 | reworded; the statement of (a) kept as T1 |
| §13 | 3.13 | reworded; (d) T1, proved in the collection's Lean development |
| §14 | 3.14 | reworded; (a) T1, proved in the collection's Lean development |
| §15 | 3.15 | reworded; (d) and (e) under WAPI, as filed |
| §16 | 4.16 | (a), (b) same, reworded, under WAPI as filed; status of (b) as filed. The tripods datum is cited at ArithmeticTensorProductFormulaPartX §4.3 (see "Owned elsewhere") |
| §17 | 4.17 | (a)–(c) same, reworded. In (c), "P" is written P(1/2), the statement of RankAndOrderOfVanishing §4.1 at σ = 1/2. Status as filed |
| §18 | 5.18 | reworded |
| §19 | 5.19 | reworded; statuses (a), (b) T1 and (c) T2, as filed |
| §20 | 5.20 | reworded in own words; printed numbers and pages; no status |
| Why it matters | Summary, first paragraph | reworded. The end goal is as filed. The filing's claim that RankAndOrderOfVanishing and TateShafarevichFiniteness cite the uniform fees is not carried: their READMEs at their heads do not mention the fees (triage) |
| Known sources | References, sources.toml | carried by printed number. LaTeX line numbers and file line numbers are not written |

## Beyond the filed text

- 1.1 and 1.2: API bullets, among them that post(u, G) and pre(G, u) are signed for every scalar u and signed G. This makes the side conditions of the clauses post and pre of Voice automatic, and 3.15(b) says so.
- 1.5(o): the comparison of angular mass with volume as a clause, for every finite ι; it was in the filed Notation.
- 2.8: adjust preserves volume.
- 4.16(c): hosts of (K, ι) for every number field and finite set of axes, (i) given cited and (ii) with no hypothesis (triage G3).
- 4.17(d): the uniform fees without Hospitality over every finite set of axes, and P(1/2) at every host of a Galois field with a square root of −1 (triage G4). The filed (c) is said to follow.
- Checks beyond the filing's two: those of the adversarial table marked "Check" (the triage's G9 list plus the controls above).
- Route inputs named explicitly where the filing left them implicit:
  - PressureLawsAndTaggedPacketsPartIII §1.2 (Arenas for C) in 4.16;
  - PressureLawsAndTaggedPacketsPartIV §§4.9(b) and 4.12(a) in 4.17;
  - `Real.volume_Icc_pi` in 1.4;
  - `IsAlgClosed.lift`, `PadicComplex.isAlgClosed` and `PadicComplex.charZero` in 4.16;
  - `ZMod.valMinAbs_mem_Ioc` in 3.13.
- The Conventions bullet on formal statements: what the Lean file is to state from Mathlib alone.
- The sentence that no section asserts a Riemann hypothesis, or composes 4.17(c)/(d)(ii) with the sections that discharge their hypotheses (triage G8).

## Doubts about the filed text

- **ActivationOfProjectedProductsPartV has no design.** The route of §16(b), whose status is "T1 given cited" as filed, applies its §14(d) (3.14(d) here), an id fixed only by its target. The status stays as filed; the id is to be re-checked when that design exists.
- **The route of §17(c) has a composition that equals the Riemann hypothesis.** The theorems it depends on (the prism statement and WAPI of PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d), T2; the hosts of 4.16(c)(ii); the destruction route through zeros) compose to an unconditional P(1/2). The filed statuses keep every section conditional, and so does the README (G8). The whole chain rests on a machine-written, unrefereed manuscript and library.
- **The filed Needs of §17 lists "PL-III §§7–9".** The route needs only §3.7, the definition of PrismAPI, because PrismAPI and WAPI are hypotheses there. §3.8 and §4.9 are named in prose. This is not a change to a statement.
- **Plain slips.** None was corrected. The filed route of §5(c) ends with (1 − s^498)·ε^10. The README writes (1 − s^490)·ε^10, from the stated consequence |mass − factor·payload| ≤ s^490·factor·payload; both bounds hold.
- **The triage's G5 is not followed (see the G1–G10 table).** The filed text puts houses, hosts, Hospitality and Uniform(K0) under WAPI, and the library bears this out.
