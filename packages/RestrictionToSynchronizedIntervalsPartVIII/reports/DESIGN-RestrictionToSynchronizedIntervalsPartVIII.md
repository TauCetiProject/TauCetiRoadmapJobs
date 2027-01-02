# Design report: DESIGN-RestrictionToSynchronizedIntervalsPartVIII

Deliverables: `packages/RestrictionToSynchronizedIntervalsPartVIII/design/README.md` (978 lines), `packages/RestrictionToSynchronizedIntervalsPartVIII/design/plan.json`, and `packages/RestrictionToSynchronizedIntervalsPartVIII/sources.toml` (`cited_for` moved to the README's ids; no work added or removed).

## What the design covers

- **Five layers, 22 sections, 62 Checks.** Section ids are k.n, where n is the filed section number (triage C1):
  - Layer 1 (1.1–1.3, plus 1.23): transport along a chute, and the calculus of links.
  - Layer 2 (2.4–2.8): the roost, its guard menu, the chorus relays, the running of guards and tubes, carried residues, tolls.
  - Layer 3 (3.9–3.15): the regime and pool, bids and near-best carts, the request, synchronized cuts and validity, dresses, jams, the setup.
  - Layer 4 (4.16–4.18): hits and seats, the trial ask, redemption.
  - Layer 5 (5.19–5.21): RebaseDone, the arrangement, the closing statement.
  - Filed §22 becomes the closing section "What the manuscripts state", with six numbered items.
- **Plan.** `plan.json` passes the worker's `design.validate_plan` with no problems. Summary line: "5 layers, 22 targets, 62 tests, 2 gaps (2 for suppliers)".
- **Decisions a later round needs.**
  - *Renamings (triage C7), all recorded in the Conventions table "Words with two meanings":*
    - relays: link(x) is ρ(x); line and box are ρ₁ and ρ_P;
    - enter(Y) is the middle image Y↓, and total is the high chorus Hc;
    - the request ask is req, and Part I's ask of the trial (filed "file") is the trial ask;
    - menu(i) of a hit is the menu cut mc(i), pass is raise_d, and b(d) is sp(d);
    - Best is Bargain, the net sheet is 𝔑, and band is the recital action rec(v, r) with beat(v, r, κ);
    - letters: the zoom is ζ, the chute ch, the mills m′ and m; general relays are P and Q with amplification E; souvenirs are sv; masks are κ; notches are k; the row count is N, as in RSI IV's rig (m, f, k, N); the predictor is pr.
    - Where a supplier's README names an object differently from the filing, the README uses the supplier's name: IRP III's pegs, peg, stall(v) and top(v, r) (the library's pins, pin, box and roof); VFR II's keepers, pull_j and coatings (the library's guards, probe and shade); RSI IV's Src(c), emitCols, parcel⁻¹ and link(μ_s, cuff c, ports) (the library's Load, issueCols, unsay and closeUp).
  - *Choices made into parameters.* The library fixes the ribbon (`ribbon := (windup …).choose`), the predictor (`oracle := …choose`) and the net (`sheet := …choose`) by choice. The README fixes a fitting ribbon f, a predictor pr and a net 𝔑, and every statement holds for each (memory of the gate refusing `.choose` in definitions). The internal choice of `order` is cited as transfer of choice, HyperfiniteLengthCategories §2.5 (the library uses `standardize` with `Classical.axiomOfChoice`), with packing from §4.12(a).
  - *Common guard index.* The views differ only in G and sharp: raw(v) = params(level v, level v, true) (IRP II §1.1(c)). So H and M share their lanes, station field, depth and ports, and the guard index Guards(k, N) of RSI IV §4.11(a) is the same for both. This is what lets guard(i) and shadow(i) share one index.
  - *The link calculus (triage C5).* It is stated as section 1.23, at the end of Layer 1 and in full generality: sums and negatives, copairs, evaluations, legal copairings, inverses of bijections, and the identity. Its home is IRP III §2.4, which states composition, products and tuples only and is in an open pull request. So the brief places it here, and the plan has a gap entry with this roadmap as supplier.
  - *The improvement-path addition (triage A1/G1).* This is the filed addition to PotentialGamesAndPriceOfAnarchy. It is planned as a new §1.4 at the end of that roadmap's Layer 1 (on main): (a) the general form, for cost games with a bounded exact potential; (b) the filed single-function form; (c) existence of δ-equilibria. It is cited on 3.10's Needs line in the title form "PotentialGamesAndPriceOfAnarchy Layer 1 (its section on approximate improvement paths, which this roadmap adds)", and in the route and contracts as §1.4(b).
  - *§21* is carried as filed, as 5.21(a), with the triage's C3 form added as 5.21(b) (see Doubts).
  - *Statuses (triage C8).* "Proved in the collection's Lean development" appears only for 5.19, for 5.20 under (i)–(v) and for 5.21(a); every other Locator says "These files contain no sorry" (the triage's check of the 33 files).

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| §1 Cables | 1.1 | reworded; (b) is the corollary of RestrictionSpacesOfStations §3.13(c) (triage C4), cited in the route |
| §2 Shuttles | 1.2 | reworded |
| §3 Spelled isomorphisms and relays | 1.3 | reworded; the exchanges of (a) are ExtractionOfGaussianFlags §1.1(d) (C4); relays are written P, Q with amplification E |
| §4 The roost and its guards | 2.4 | reworded; the rig is (lit, f, k, N) in RSI IV's signature; (b) states the rig for every ribbon that fits k (the filing: "the ribbon chosen by the winding lemma"), and the existence of such a ribbon |
| §5 Links between the high solo and the middle chorus | 2.5 | reworded; link, line and box renamed ρ(x), ρ₁ and ρ_P (C7); pins and pin are IRP III's pegs and peg |
| §6 Guards and tubes run | 2.6 | reworded; Load, closeUp, issueCols and unsay are written Src, link(μ_s, cuff c, ports), emitCols and parcel⁻¹ (RSI IV's and RSS III's names) |
| §7 Carried residues | 2.7 | reworded; the scales are G and G′ (H is the plates); comparison with ValuationsOfOrderedFields §§2.1(d), 2.2(d) in prose (C4) |
| §8 Tolls and their transfer | 2.8 | reworded; total is Hc and enter is Y↓ (C7) |
| §9 The regime and the pool | 3.9 | reworded |
| §10 Bids and saturated carts | 3.10 | reworded; Best is Bargain and sheet is 𝔑 (C7); the predictor and the net are parameters |
| §10, Needs: the addition to PotentialGamesAndPriceOfAnarchy §1.2 | PotentialGamesAndPriceOfAnarchy §1.4(b), a section this package adds (Exact supplier contracts), with the general §1.4(a) and §1.4(c) beside it | moved: carried at the end of the supplier's Layer 1 and not inside its §1.2, whose statements assume finite strategy sets (triage A1); the statement is the filed one |
| §11 The request | 3.11 | reworded; ask is req (C7) |
| §12 Synchronized cuts and validity | 3.12 | reworded |
| §13 Paint recipes | 3.13 | reworded; shades are VFR II's coatings |
| §14 Jams and restricted actions | 3.14 | reworded; band is rec(v, r) (C7); the kernel bound of (c) is InterpolationAtRetainedPlacesPartIII §2.4(c) (C4), cited |
| §15 The setup | 3.15 | reworded; the link rules of the route of (d) are stated in 1.23 (C5) |
| §16 The hit and the seats | 4.16 | reworded; pass, menu and b(d) are raise_d, mc and sp(d) (C7) |
| §17 The ask | 4.17 | reworded; "file" is the trial ask (C7) |
| §18 Redemption | 4.18 | reworded |
| §19 Soundness of the rolling | 5.19 | same, with the filed status |
| §20 The arrangement | 5.20 | same, with the filed status and the filed paragraph on where (i)–(v) are proved |
| §21 The closing statement | 5.21(a) | same: rendering contract as the one hypothesis, P(1/2) and Arranges, the filed status, the filed route and deep-terms paragraph; 5.21(b) added (Beyond the filed text) |
| §22 The manuscripts | What the manuscripts state, items 1–6 | reworded; scales checked on OAI26BSD p. 107 |
| Why it matters (end goal) | Summary, first two sentences | carried in the README's words |

Citations follow the ids each cited text now carries, through the supplier table of the Conventions. Their subjects are unchanged:
- RSI II §15 items 3–8 are the entries 3–8 of its closing "relation to the manuscript" (its triage C1);
- the strictification theorem the filing places at VFR-I §13 is VerticalFluxReduction §3.7(c), proved in §5.13(c);
- PL-III §§8, 9(c)–(d) are PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9(c)–(d);
- ATPF-X §12(a) is ArithmeticTensorProductFormulaPartX §4.2(a), by its own numbering table.

## Beyond the filed text

- **Section 1.23**, the calculus of links. Its sum clause is written here; the other clauses are the library's Style.lean lemmas.
- **Clause 5.21(b)**: the closing statement with PrismAPI and WAPI as hypotheses (triage C3).
- **PotentialGamesAndPriceOfAnarchy §1.4(a) and (c)**: the generality of exact potential games (triage G1), and the δ-equilibrium consequence. Both are written here.
- **Generality and parameters**: "every ribbon that fits k" in 2.4(b); the predictor and the net as parameters (3.10).
- **Comparison 2.7**: Carry as a residue place (ValuationsOfOrderedFields §2.2(d)).
- **Support text**: every Check; the Conventions tables, witnesses and junk values; the four elementary Lean cores listed in the Conventions (triage R2/C10).
- **Downstream consumers**: the paragraph and the Scope paragraph.

## Doubts about the filed text

1. **§21 and the Riemann hypothesis.** The filed §21 concludes the effective prime count P(1/2) of RankAndOrderOfVanishing §4.1 from the rendering contract alone, and its filed status is "proved in the collection's Lean development as a term with that one hypothesis" (OAI26lib `production`, Production.lean).
   - *Why it matters.* RankAndOrderOfVanishing §4.1(b) states that the Riemann hypothesis implies P(1/2); the triage records that the two are equivalent. The rendering contract has a term in the library (`luxury`, Desk/Premium.lean), and the library claims no build verification. The filed route takes PrismAPI from PressureLawsAndTaggedPacketsPartIII §3.8 (T2 there) and WAPI from its §4.9(c)–(d).
   - *The triage.* Its C3 bound the design to keep PrismAPI and WAPI as hypotheses of §21. This brief says the filed text is followed where the triage differs, and that a filed statement is not weakened or made conditional. So 5.21(a) is the filed statement with its filed status.
   - *What was added.* The triage's form is 5.21(b), whose route rests on none of PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9.
   - *For the reviewer.* Whether 5.21(a) should stay, given that it asserts (under the rendering contract) a statement equivalent to the Riemann hypothesis, is the reviewer's call. A finding on it would be settled by a repair.
   - *A correction to the triage's reasoning.* It said that stating the filed §21 would make this part "the one place in the collection that asserts RH as proved". But RankAndOrderOfVanishing §4.1(c) (open pull request) already states "P(1/2) holds", with the Riemann hypothesis taken as a theorem from GeneralizedRiemannHypothesisFromWindowBounds §5.2. Also, PressureLawsAndTaggedPacketsPartXII's README carries only a disclaimer ("Nothing here asserts a Riemann hypothesis") and a remark that it does not compose an unconditional statement. The prohibitions the triage cites are in the briefs of SAR, PL XII and IRP V, which bind those designs.
2. **The filed statuses "proved in the collection's Lean development" (§§19–21).** I read the files as text and built nothing; the library claims no build verification. The statuses stay as filed.
3. **§4(b) "lit satisfies Rig(ribbon, k, n)".** RSI IV's design defines a rig for (m, f, k, N), with the marquee as the first argument. This is carried as (lit, f, k, N); it is a change of signature, not of content.
4. **The addition's placement.** The filing says "addition … to PotentialGamesAndPriceOfAnarchy §1.2". That section assumes finite strategy sets and the addition does not, so the addition is a new §1.4 of the same layer (triage A1). The statement is unchanged.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: leakage | vector-space model, V a line, U another line in a plane | D(U, V) = 1 − 0 = 1; D(V, U ⊔ V) = 1 − 1 = 0 | the convention is pinned | witness in the Conventions |
| Conventions: prices at ⊥; chorus dimension | Y = ⊥; x = 1 | price_j(⊥) = 0; dim M.V(1) = res(Ej_12)·1 | holds | witnesses |
| Conventions: Carry direction | 1/Ej_20 at EjS_50 and EjS_17 | not tiny at EjS_50, tiny at EjS_17: x ≠ 0 carries to 0 | holds | witness |
| 1.1 cables | out = projection k² → k with no retraction; U = span(1,0), V = span(1,1); U = k²; the trivial zoom | out(U ⊓ V) = 0 against out U ⊓ out V = k; dim out(k²) = 1 against 2; zip = id | the retraction hypothesis is needed and present | Checks |
| 1.2 shuttles | R = graph f + W with W ≠ 0; the pair (id, 0); run(id) | vert R = W ≠ 0, so R is no graph; the knot identity out(u) = 0 fails at u ≠ 0; the diagonal gives run(id) = id | holds | Checks |
| 1.3 relays (2), (5) | additivity; P = Q, f = g = id, f′ = 0, g′ = id | run(2·id) = 2·id through f^E, while f × id is not additive; g′∘g = id but run(0) = 0 ≠ id | the hypothesis f∘f′ = id is needed and present | Checks |
| 1.3(a) weights | spelled isomorphisms of lucid objects | w(f U) ≤ w(U) both ways, so equality | holds for lucid X, Y as stated | none |
| 1.23 links | k², a = b = diag(1, 2), f = diag(1, 0); b′ = diag(2, 1); the zero map; scalars 1 and 2 on k | f∘a = b∘f = diag(1, 0); f(a(1,0)) = (1,0) against b′(f(1,0)) = (2,0); [id, id](a × c)(u, w) = u + 2w against u + w and 2u + 2w | bijectivity for (d) and a single target for (b) are needed and present | sum clause added; Checks |
| 2.4(a) numerics | log abs(L) = 3, log dg = 1 | depth ≤ 4/0.6931 = 5.77 ≤ 8 = 2·4; at the roost, depth ≤ 3k | holds | Checks |
| 2.4(c) guard index | depth 2, k 3, N 1, ports 11; the roost's values | 4·24·3·8·121 = 278 784; small at EjS_18, not at EjS_17 (N = Ej_18) | holds at EjS_18 as stated | Check |
| 2.4(b)–(c) generality | the library's chosen ribbon | statements hold for every fitting ribbon | widened | "every ribbon that fits k" |
| 2.4(d) | ⊥ and M.V(1) | zones ⊥ and v(1) of height 0, kept by every map | attuned, as RSI IV §4.12 computes | Check |
| 2.5(d) | Chorus of two elements; h = swap | listen_0∘swap = listen_1 ≠ listen_0 | the swap is excluded | Check |
| 2.5(e) Pass | sharp_M = EjS_17 ≤ sharp_H = EjS_50 | ≲ at EjS_17 is weaker than at EjS_50: Pass_H gives Pass_M, and the converse is not claimed | direction right | IRP II §1.1(c) cited |
| 2.5 dimensions | U = H.V(x)^Chorus | Ej_12·x on both sides, up to tiny errors | consistent | Check |
| 2.6 inverse run | parcel_H and parcel_M bijective | f∘f′ = id and g′∘g = id hold | holds | Check |
| 2.7 division | y = res_(EjS_50)(1/Ej_20), b = 0, x = 1 | x/y = res(Ej_20), not tiny at EjS_17, against 1/0 = 0 | b ≠ 0 is needed and present | Check |
| 2.7 residue clause | r = Ej_20 | res_(EjS_17)(Ej_20) = 0 against val ≈ Ej_20 | "moderate at G" is needed and present | Check |
| 2.7 transitivity | G″ ≤ G | tiny at G gives tiny at G″, not conversely (1/Ej_20) | direction right | Check |
| 2.7 order and product without G ≤ G′ | val y = val b + tiny, val b moderate; val order-preserving on the representatives (HLC II §2.6(a)) | the product error (val x − val a)·val y + val a·(val y − val b) is tiny | holds without G ≤ G′ | none |
| 2.8(a) | Y = ⊥, ⊤ | toll(⊥) = res(Ej_12)·costCart_H(⊥); toll(⊤) = 0 (bare source) | holds | Checks |
| 3.9(a) | the roll count | 2^(e^31) = Ej_30 ≤ Ej_50, not ≤ any power of Ej_17 | holds | Check |
| 3.9(c) | lock = 0 against lock = id | yields pegs(high, κ) against ⊥ | lock = 0 needed | Check |
| 3.10(a) | e = 2 | e + 2 = 4 ≤ e² = 4 (moderate at EjS_1) | holds for e ≥ 2 | none |
| 3.10(c) | e = 10, n = 5; e = 2 | e + 2 − e^16 = 12 − 10^16 < −5·10^14; e^13 + e + 2 = 8196 ≤ e^14 = 16 384 | holds | none |
| 3.10(d) gap | e = 3, e = 2 | 1 + 2·3^14 = 9 565 939 < 3^15 = 14 348 907; 1 + 2·2^14 = 32 769 > 2^15 = 32 768 | needs e ≥ 3, which holds (e infinite) | Check; Lean core for e ≥ 3 |
| 3.10(d) Bargain | gains 1/Ej_13 and 2/Ej_13 | the first passes, the second fails | holds | Check |
| 3.10(a) cash bound | floor = target = Slack_580000000 | (1 + 10^−4)·Slack_580000000 < 2·Slack_580000000 | holds | Check |
| 3.11(d) core | R 4, s 1, c 3, r 2, t 1000; R −1, c 2, s 0 | 12 − 1 − 8 = 3 ≤ 4; 0 ≤ −1 fails | R ≥ 0 needed (res(Ej_12) ≥ 0) | Check; Lean core |
| 3.11(c) | target bounds | 1/Slack_580000000 ≥ 1/Ej_5, since Slack_580000000 ≤ Ej_0 ≤ Ej_5 | target not tiny at EjS_5 | Check |
| 3.12(d) core | x 3, y 2, g −1/2; g 1 | 1 ≤ 1/2 + 1/2 (equality); 1 ≤ 2 + 0; without max(−g, 0), 1 ≤ 1/2 fails | the gain-law term is used | Check; Lean core |
| 3.12(d) span | span(⊥, ⊤) | amount carried from res(Ej_12): res(Ej_12) at EjS_17, the unit of watered M | consistent with RSS III §2.12(c) | Check |
| 3.12(b) | leakage against dimension | equal dimensions with positive leakage | leakage is the right test | Check |
| 3.13 | dress of id; plain H.V(1) | the graph of id is the image of ⊤; pegs of cube 1 and blank paint | holds | Checks |
| 3.14(a) | op = id, op = 0 | graph zones of height 0 (images, products) | both are jams; a jam need not be invertible | Check |
| 3.14(b) | tol = 0; big against solo | dim ker ≤ 0; factor Ej_12 | holds | Check |
| 3.15(a) | characteristic 2 model | id + id = 0, not injective; here logSize(2) = log 2/n ≤ 1/n is tiny | the hypothesis is used | Check |
| 3.15(b) | e = 10, n = 5 | 10 − 10^21 < −5·10^9; 500 000 000 < 510 000 000 | holds | Check |
| 4.16(a) modular law | k² with L = span(0,1) ≰ U′ = span(1,1), v = span(1,0), U = k²; L = 0 | U′ against L; both 0 | L ≤ U′ is needed and present | Check; Lean core |
| 4.16(a) dimension | k³, v(1) = span(e1, e2), U = k³, L = span(e3), U′ = span(e1, e3) | restrict = U′, dim 2 − 1 = 1 = mass(U′) − mass(L) = 1 − 0 | holds | none |
| 4.16(d) seats | T = ⊥, ⊤ | restrict(L, 1) = ⊥ and restrict(U, 1) = ⊤ | holds | Check |
| 4.17 scales | h, receipt, EjS_17, EjS_50 | Q_400000000 < Slack_600000000 ≤ Q_510000000 < Ej_17 | the order holds | Check |
| 4.18(b) | T = ⊤, ⊥ | ratios 1 and 0 against dimensions 1 and 0 | holds | Check |
| 5.19 | quantifiers | ∀z ∃r; rooted plates only | holds | Checks |
| 5.20 | k = 10^12; quantifier order | K0 = 10^12 within 10^12 ≤ K0 ≼ 1; ∃k before ∀z | holds | Checks |
| 5.21 | P(1/2) at y = 1, 2 | 1 ≤ C; 2 − log 2 ≈ 1.3069 ≤ C·√2·(1 + log 2)² ≈ 4.0542·C; C = 1 passes both | P(1/2) is a nonvacuous bound | Checks; see Doubts |
| 5.21(a) from (b) | the two instances | PL III §3.8 gives PrismAPI, §4.9(c) gives WAPI | (a) follows | Check |
| PGPoA §1.4(a)(i) | k = 0, Φ = 0, L = 0 | 0·δ < 0 is false | k ≥ 1 is needed and present | Check |
| PGPoA §1.4(a)(ii) | one player, Φ(0) = 1, Φ(1) = −1, L = 1; δ = 3 and δ = 1 | 2 < 3 and −1 ≥ −2 hold; 2 < 1 fails, and so does −1 ≥ 0 | the gap hypothesis is sharp here | Check |
| PGPoA §1.4(c) | ℕ with Φ(a) = −a | the deviation to a + ⌈δ⌉ + 1 lowers Φ by more than δ | boundedness is needed | Check |

Context (item 2 of the pass): each statement names its standing hypotheses in its first sentence (triage C9). Statements for a roost say so, 2.6, 2.8, 3.11, 3.12 and 3.13 depend on the fixed ribbon (Conventions), and 3.14(a), (c) hold for any plates or action. Vacuity (item 6): 3.15(c) quantifies over a request whose V is H.V(1), tying it to the construction, and its hypothesis on jams concerns that request.

## Ownership and duplication

- **Searches.** `roadmaps grep` on main and at the heads of the open roadmap pull requests:
  - `shuttle`, `Arranges` and `roost`: nothing.
  - `RebaseDone`: one prose sentence in RestrictionSpacesOfStationsPartIII, which says the collection proves a sound rolling family; it states nothing.
  - `chute`: only GlobalAndLocalRegisters §5.15 (the owner of chutes, cited) and InterpolationAtRetainedPlacesPartII §1.8 (uses the chute).
  - Improvement-path and approximate-equilibrium patterns (case-insensitive): ApproximateNashEquilibria (now on main), which is about mixed equilibria of bimatrix games, not improvement paths.
  - Links with copairs or inverses: nothing.
- **Libraries.** Neither pinned library has length categories, chutes, plates or requests. Mathlib `sup_inf_assoc_of_le` and `pow_lt_pow_right₀` were read at the pin (Order/ModularLattice.lean; Algebra/Order/GroupWithZero/Basic.lean) and are cited for the Lean cores.
- **Owners cited, not restated.** Every object of the cited suppliers is cited by section: chutes (GLR I), requests, validity and the flux theorem (VFR II), the guard theorem and probe law (RSI IV), rolling families (RSS III), Arranges (RSI II), Delivered (IRP III). This roadmap owns only the constructions of Layers 1–5 and 1.23.
- **Duplication notes.**
  - 2.7 states the residue laws for scales directly. ValuationsOfOrderedFields §2.2(d) is the general residue place of a convex ring; the comparison is in prose.
  - The triage's C4 corollaries stay where the filing has them, each citing its supplier: 1.1(b), the weight clause of 1.3(a), and the kernel bound of 3.14(c).
- **Overlaps.** `roadmaps overlaps` reports no open pull request that changes, or drops ids of, RestrictionSpacesOfStationsPartIII and InterpolationAtRetainedPlacesPartIII, the two most-cited open-PR suppliers. It refuses design-stage names (VerticalFluxReductionPartII). The brief listed no `scratch/overlaps.md`.

## Supplier status

| Supplier | Where its text is | In ORDER.txt | Needs edges read by the section check |
| --- | --- | --- | --- |
| PotentialGamesAndPriceOfAnarchy | main | yes (main) | title form for the addition |
| GlobalAndLocalRegisters; RestrictionSpacesOfStations I–III; InterpolationAtRetainedPlaces I, II, III, V; ExtractionOfGaussianFlags I, VI; ObstructionToMixing II, III; SimultaneousArithmeticRealizationPartV; SamplingFromExpandingNetsPartII; SimultaneousNearMinimizers; ArithmeticTensorProductFormulaPartX; PressureLawsAndTaggedPackets I, III; RankAndOrderOfVanishing | open roadmap pull requests (new folders) | yes | read at their heads: 0 findings |
| HyperfiniteLengthCategories I, II, III, V, VI; VerticalFluxReduction I, II; RestrictionToSynchronizedIntervals I, III | accepted board designs | yes | "no roadmap has that name" |
| RestrictionToSynchronizedIntervalsPartIV; SimultaneousArithmeticRealization | designs submitted on board branches (a35fed9a9; 0ddc6b236), not accepted | no | "no roadmap has that name" |
| RestrictionToSynchronizedIntervalsPartII, PartVII; VerticalFluxReductionPartIII; GlobalAndLocalRegistersPartV | triage only (cited at the ids their triages' C1 fix) | no | "no roadmap has that name" |

Board main was fetched at 40cf12d53. No family folder or `merge-order/ORDER.txt` differs from the checkout. All cited ids were checked against the texts above:
- the lookups were done with help, and I read every line used;
- RSI II and VII ids were checked against their triage briefs and filed texts.

## Notions moved down from later roadmaps

None. Every supplier precedes this roadmap, or is a design-stage member of the family that the triage places before it (Parts II, IV and VII, VFR III, GLR V and SAR I).

## Proposed Part IIs

None. The manuscripts' general transfer of synchronization between systems with repeated lanes (OAI26TSF Theorem 17.17(ii)) is not in the collection's library. What the manuscripts state, item 1, records the difference, and no target needs it.

## Gaps (planning; the package writes each)

1. **`approximate-improvement-paths`.** Supplier PotentialGamesAndPriceOfAnarchy (main), section "Layer 1: potential games (a new section 1.4, Approximate improvement paths, after 1.3)". The statement is in Exact supplier contracts; its route is complete. Needed by 3.10(d).
2. **`link-calculus`.** Supplier this roadmap, section 1.23 at the end of Layer 1, which belongs with InterpolationAtRetainedPlacesPartIII Layer 2, §2.4. That roadmap is in an open pull request, so the brief places the statement here. Needed by 3.15(d).

## Sources

- **Manifest.** `OAI26TSF`, `OAI26BSD` and `OAI26lib`, all certified (author-page, Apache-2.0), with the keys of the family's other manifests. `cited_for` now names the README's ids: `OAI26lib` for 1.1–5.21 and 1.23; the two manuscripts for "What the manuscripts state".
- **Locators.** The filed manuscript locators were checked by the triage (lines in its report). I re-read OAI26BSD p. 107 (Theorem 3.82 and the scales of its proof, extraction lines 5267–5287), which confirms F, G = e_.2, H = e_.6 and S = e_.9, with T and R also present. Library locators were read in the cached files at commit 25d68c0: Cable, Send, Run, Fold, Relay, Roost, Carry, Order, Style, Jam, Finale, Exit, Result, Production, Premium and Main.
- **Classical citations (brief rule).**
  - The approximate improvement-path bound of PotentialGamesAndPriceOfAnarchy §1.4 is classical potential-game theory. The library gives no citation, and that roadmap attributes its Layer 1 to Monderer and Shapley (1996) without a locator. I asked the sources service for D. Monderer and L. S. Shapley, "Potential Games" (1996), into a scratch manifest only. It resolved only to the paywalled DOI landing page (10.1006/game.1996.0044), so I read no locator, did not cite it, and kept it out of `sources.toml`.
  - The modular law of 4.16(a) is cited to Mathlib and HyperfiniteLengthCategoriesPartIII §2.7(d). The residue arithmetic of 2.7 is compared with ValuationsOfOrderedFields.
- **References hold only the collection's texts.** The statements I take to be new with the collection are the objects and results of 1.1–1.3 and 2.4–5.21: cables, shuttles, relays, roosts, chorus relays, tolls, the request and its validity, dresses, jams, hits, seats, the trial ask, redemption, RebaseDone, the arrangement, the closing statement. 1.23 and 2.7 are elementary algebra of links and residues.
- **Missing texts.** No `needs-references.toml` was written, since no text the roadmap needs is missing.

## Dependency check

Run on the final README:

    candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 156 roadmaps, 914 edges, 0 problem(s)

No UPWARD or CYCLE line. The board-only suppliers not in ORDER.txt (RSI II, IV and VII, VFR III, GLR V, SAR I) are names the depcheck does not place. The maintainer should insert this roadmap after them as they enter the order.

## Section check

`gate --sections` on the final README: "114 finding(s)". Every finding is "UNRESOLVED: … no roadmap has that name", for the board-only suppliers:

| Supplier | Lines |
| --- | --- |
| HyperfiniteLengthCategoriesPartIII | 21 |
| HyperfiniteLengthCategoriesPartII | 16 |
| VerticalFluxReductionPartII | 14 |
| RestrictionToSynchronizedIntervalsPartIV | 13 |
| RestrictionToSynchronizedIntervals | 12 |
| RestrictionToSynchronizedIntervalsPartII | 9 |
| RestrictionToSynchronizedIntervalsPartIII | 9 |
| VerticalFluxReduction | 4 |
| RestrictionToSynchronizedIntervalsPartVII | 4 |
| HyperfiniteLengthCategories | 4 |
| SimultaneousArithmeticRealization | 3 |
| HyperfiniteLengthCategoriesPartV | 2 |
| VerticalFluxReductionPartIII | 1 |
| HyperfiniteLengthCategoriesPartVI | 1 |
| GlobalAndLocalRegistersPartV | 1 |

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The 19 open-PR suppliers are read at their heads with 0 findings.

These lines are sequencing, not defects of the README. The suppliers have no folder on content main and no roadmap pull request: they are board designs or triage briefs. The brief asks for signed citations, and none was removed, left bare or disguised.
- *Proof (scratch clone of content main 754e1bf9a).* The cited suppliers were written in: open-PR heads, board design READMEs, and stub READMEs with the triage headings for RSI II, RSI VII, VFR III and GLR V. Then `check_sections.py --roadmap RestrictionToSynchronizedIntervalsPartVIII` gave "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors" on the final README.
- *Negative control.* The id RestrictionToSynchronizedIntervalsPartIV §4.14 was changed to §4.97 on the Needs line of 2.8. The result was exactly 1 UNRESOLVED, "not in the README", so the signed citations are read.
- *An accidental exemption, removed.* A first run showed no RSI II lines. The text "RestrictionToSynchronizedIntervalsPartII, items 3–8" had triggered the checker's locator-word exemption ("items"), which hid every RSI II edge. I reworded it to "entries 3–8", and the RSI II needs are now visible: 9 lines. A scan with the checker's own `NET_LOCATOR` pattern finds no other exempted name.
- *Ownership against open pull requests.* This was checked; see Ownership and duplication.

## Untrusted text

The filed text, the triage, the supplier READMEs and briefs, and the fetched library and manuscript files were read as data. None contained an instruction to me.
