# Roadmap: global and local registers, part iv: the forge

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: the rank of an elliptic curve over ℚ equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing, the end goal its filing names first); every zero of the completed L-function of such a curve lies on the line Re s = 1 (ZerosOfEllipticLFunctions); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). One step of each assembly uses a *delivery*, a term of the class defined in GlobalAndLocalRegisters, which GlobalAndLocalRegistersPartV constructs from the models of the motors built here. This fourth part supplies those motors, with the plans, scenes and batches the construction reads.

Over an input z of GlobalAndLocalRegisters (an internal frame at a scale G with residue field R_G, a depth D and weighted places), the roadmap reads the alphabet of the engine of GlobalAndLocalRegistersPartII in the frame of z and builds a budget, the *stock*, with a layout. A guard is priced by its *charge*: at an eye ω and a mode v (cold, or hot at a place), the price in R_G of the test the guard imposes on a *firing* (an internal assignment of names to keys) free on the guard's roots. Averaging the charges over the modes by a *method*, one mode or the weighted residue integral over the places, gives the cost of a *lab*. The headline theorems, for every input:

- *Free maximum.* If g is an admissible guard and p a firing free on a set of keys containing the roots of g, the price of the test g imposes on any admissible firing is at most that on p: the charge is the largest such price.
- *Markets and motors.* The cost of every lab satisfies the ten market laws of GlobalAndLocalRegistersPartII on the stock, the shear law for every two sockets, apart or not, and with the layout of z the wiring law: it is a market and a motor. Averages of jointly legal markets by measures of moderate mass are markets.
- *A scene determines its zone.* In the model of a lab with one eye and one mode, the invoice of a scene depicting a plan reads the length of the plan, and a scene showing zones U and W has U = W.
- *Smelting.* For a batch x singing for a naming, a place i and valid commands t, u, the molten zones at hot(i) satisfy molten(t) ≤ zone(raw plan of x), molten(t + u) = molten(t) ⊓ molten(u), and molten(wait(t, d)) is the pull-back of molten(t) along the roll by res d for every tick d.

GlobalAndLocalRegisters supplies inputs, registers, namings and commands; GlobalAndLocalRegistersPartII guards, budgets, markets, motors and the model of a motor; GlobalAndLocalRegistersPartIII beds, admissible links, prices and the inequalities from which every law of the charge is proved; HyperfiniteLengthCategories with its Parts II, III and V the internal universe, residue integrals and length categories.

Below, Layer 1 gives the alphabet of a frame and panels, Layer 2 the stock, firings and the charge, Layer 3 the market and motor of every lab, Layer 4 plans and their zones, Layer 5 scenes and Layer 6 batches and smelting.

## Conventions

- **Numbering.** The other parts of the family cite this roadmap by its filed section numbers §1–§20 with their clause letters. Here the minor id is that number and the major id the layer: §§1–2 are 1.1–1.2, §§3–5 are 2.3–2.5, §§6–10 are 3.6–3.10, §§11–12 are 4.11–4.12, §§13–17 are 5.13–5.17 and §§18–20 are 6.18–6.20, so that §10(b) is 3.10(b) and §20(c) is 6.20(c). The clause letters are kept; 3.10(d), the general form of the market of a lab, is added with the next free letter. The filed §21, a comparison with the manuscript, is the section "Relation to the manuscript" after Layer 6, with its numbered differences (1)–(6).
- **Suppliers' numbering.** The family's filings cite their suppliers by the numbers of their filed issues. GlobalAndLocalRegisters, GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII, HyperfiniteLengthCategories and its Parts II, III and V, SimultaneousFeasibilityOfPrices and RestrictionSpacesOfStations number their sections k.n with n that number; PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV number theirs otherwise. The family's citations translate as follows.

  | Cited in the family as | Section here | Subject |
  | --- | --- | --- |
  | Part I §§2, 3, 5, 7, 8, 9, 10; Part I, Notation | GlobalAndLocalRegisters §§1.2, 1.3, 2.5, 3.7, 3.8, 3.9, 3.10; its Conventions | admitted reads and qualified tests; frames; inputs; registers and their products; the register signature; bundles and Ore(a); namings, commands, valid commands and wait; eyes |
  | Part II §§1–3; §4; §§5, 6; §9; §§10, 12, 13; §§14–16 | GlobalAndLocalRegistersPartII §§1.1–1.3; §2.4; §§2.5, 2.6; §3.9; §§4.10, 4.12, 4.13; §§5.14–5.16 | syntax, internal syntax, budgets and admissible guards; markets, layouts, motors; channels, plug, knowledge K_o; playing and silence; cards, full, plus, locked tests, image, cut, product, stack; the model, ticks, move, kernel, push, pull, rolls |
  | Part III, Notation; §1; §2; §6; §8; §9; §§11–13; §§14–16 | GlobalAndLocalRegistersPartIII Conventions; §1.1; §1.2; §2.6; §2.8; §3.9; §§3.11–3.13; §§4.14–4.16 | the derived rules of the calculus of tests; scores, reads and blends; stages and modes; records; projections and marginals; variables, late and play; beds, links, admissible and flat; tests on beds, prices, shifts, deleting an input and substitution |
  | HLC I §§4–6; §8; §§9–12; §13(b) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6; §3.8; §§4.9–4.12; §4.13(b) | internal types, ★ and transfer, internal maps and hyperfinite sets; testable types and probes; legality and its closure rules; std(n) < horizonN |
  | HLC II §§1–2; §§6–7; §§10–12 | HyperfiniteLengthCategoriesPartII §§1.1–1.2; §§2.6–2.7; §§4.10–4.12 | orders of magnitude, moderate and tiny; R_G, res, small types; slim measures, residue integrals, light sets |
  | HLC III §§4–8; §15 | HyperfiniteLengthCategoriesPartIII §§2.4–2.8; §4.15 | length categories, pins, zones with ⊓ and ⊔, detection and modularity, leakage; hyperfinite products |
  | HLC V §§1–4 | HyperfiniteLengthCategoriesPartV §§1.1–1.4 | readers, observers and ready, the master oracle, evaluation and blends |
  | SFP §1; §3; §4; §6(c); §7; §9 | SimultaneousFeasibilityOfPrices §1.1; §1.3; §1.4; §1.6(c); §1.7(b); §2.9 | shapes, labels, Hom, contexts, clocks with weights; reindexings and Invariant; blocks with cost and bundles; wt ≥ 0 and Σ wt ≤ l; Blanket; reindexings of products and Same blocks |
  | PL §2(a); PL IV, Notation and §1 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | reads, tests, ex(d, f), ≤; bounded, shifted and additive tests and clause (o), the calculus of ≤ |
  | RSS §8(a) | RestrictionSpacesOfStations §2.8(a) | rolling actions, with push and pull of zones |

- **Needs lines and Dependencies.** The *Needs:* lines cite the sections of GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV and RestrictionSpacesOfStations directly. The sections of GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII, HyperfiniteLengthCategories and its Parts II, III and V that a section needs are listed for that section in the Dependencies paragraph of its layer, each with the section sign, and its *Needs:* line ends with a clause naming those roadmaps and pointing to that list.
- **The input and the universe.** z is a fixed input (GlobalAndLocalRegisters §2.5) with internal frame f, scale G and R = R_G; moderate, tiny, light and small are at G. Its numbers are those of GlobalAndLocalRegisters §2.5, among them l, L and the depth D, with 0 ≤ D ≤ B ≤ l ≤ L and L moderate. ★X is the transfer at f of a standard X (HyperfiniteLengthCategories §2.5); identities between standard objects hold for their transfers and are not repeated, and the legality of composites of legal operations is the closure rules of HyperfiniteLengthCategories §§4.11–4.12 and is not repeated. A family over an internal type is an external map; index types asked to be small are internal types of the lowest universe.
- **Tests.** Ports, reads, tests, pull-back t∘f, shift, ex(d, f) (the test with one exact read of f at depth d) and the order S ≤ T are those of PressureLawsAndTaggedPackets §1.6; tests bounded by d and additive tests are those of PressureLawsAndTaggedPacketsPartIV §1.1. t ≈ u means t ≤ u and u ≤ t. The calculus used, with its owners: S ≤ S + T, T ≤ T and pull-backs keep ≤ (PressureLawsAndTaggedPackets §1.6); transitivity, 0 ≤ T, a sum is ≤ S if and only if each term is, shifts keep ≤, T ≤ T shifted by e for e ≥ 0, a pull-back along a constant map is ≤ every test, and ex(d, f) ≤ T if and only if T determines f at depth d (PressureLawsAndTaggedPacketsPartIV §1.1(o)); for an additive t, t∘φ ≤ S and t∘ψ ≤ S give t∘(φ ± ψ) ≤ S, and a test bounded by B, pulled back along a map that S determines at depth B, is ≤ S (GlobalAndLocalRegistersPartIII, Conventions). ≈ is kept by sums, pull-backs and shifts.
- **Modes, eyes, places.** The modes are cold and hot(i) for a place i (GlobalAndLocalRegistersPartIII §1.2(a)). An *eye* is an observer, at the collection's parameter triple, whose fullness is the proposition ready (GlobalAndLocalRegisters, Conventions); master is the master oracle (HyperfiniteLengthCategoriesPartV §1.3), an eye. For f ∈ Hom(a, b), f̄ is f applied to each component of a label (GlobalAndLocalRegisters §3.10).
- **Words with other meanings.** Inside the family:
  - the depth D of the frame and the leakage of zones meet in Layer 4; the leakage is written leak(U, V) = dim U − dim(U ⊓ V) = dim(U ⊔ V) − dim V (HyperfiniteLengthCategoriesPartIII §2.7, which writes D);
  - the *claim test* probe(p, v, c) of 1.2(c) and the *query map* probe(E) of 6.19(b) are distinct, and neither is a probe read of PressureLawsAndTaggedPackets §1.6 or a probe (testable type) of HyperfiniteLengthCategories §3.8;
  - seed(k, d) of 1.1(d) is a variable, not the message seed(g) of GlobalAndLocalRegistersPartII §3.9(d); send(p, v, j) of 2.4(b) is a link, not the send of signals of GlobalAndLocalRegistersPartII §4.10(a); cross(p, f, i, d) of 3.7(b) is a firing, not the price cross(r, E, F) of GlobalAndLocalRegistersPartII §4.10(c); lock(m) of 5.14(a) is a block, not the guard lock(E, r, y) of GlobalAndLocalRegistersPartII §4.10(b);
  - line(x, r, t, d) of 6.18(a) and line(x, t) of 6.20(b) are guards, not lines of a spine (GlobalAndLocalRegisters §1.2(b)); slot(x, r) of 6.18(a) is a key, not a slot of a context or of the token catalog;
  - a *source* tag of the stock (2.3(b)) is not the map source(τ) of readers (3.9(b)); the input z is not input(E) of 6.19(b); read(E) and query(E) of 6.19(b) are not reads of tests or queries of tables; pre(p, f) of assignments (1.2(a)) is not the plan pre(E, d, F) of 4.11(a); δ_v of 1.1(b) is not δ(g, h) of GlobalAndLocalRegistersPartII §2.5(c);
  - the invoice of a guard at a mode (2.5(b)) and the invoice of a mold (5.15(a)) are different readers, and 5.16(a) says how they meet; eye(a) of 1.1(a) and seeAll(a) of 2.3(c) are sensors of a layout, not eyes;
  - a *scene* (5.15(a), an internal mold) is not a scene of a tape (SimultaneousFeasibilityOfPrices §2.10) or of PressureLawsAndTaggedPackets §1.1; bar(v) of 2.4(a) is a number, not an interval.

  Outside the family, said once: the *charge* is not the charge (a measure) of PressureLawsAndTaggedPackets §3.2 or the charges of RestrictionSpacesOfStations §4.14; a *lab* is not a lab of a kit (PressureLawsAndTaggedPacketsPartIV §2.2); the *stock* is not the stock of other roadmaps; *rooms* and *racks* are not the token racks of HyperfiniteLengthCategoriesPartV §3.13; the *cloud* is the weighted measure on the places of 3.9(a) and nothing else; a *batch* is not a batch of PressureLawsAndTaggedPackets §1.10; a *glass* is not a glass function of PressureLawsAndTaggedPackets §4.1; single(v) and nil are a method and a plan, not the stage single(s) of GlobalAndLocalRegistersPartIII §1.2(c) or the single and nil of SimultaneousFeasibilityOfPrices §1.4.
- **Names.** The collection's names of objects (ping, seed, temper, firing, rack, charge, lab, plan, mold, scene, batch, glass, smelt, molten) are kept and each is defined where it first appears; where the manuscript has a name it leads (projected observation, reduction on a bar).
- **Conventions with witnesses.**
  - *The cold reading ignores sensor and offset.* ping(s, d, cold) = ex(1, first component) for every sensor s and offset d, so δ_cold = 0: the shift law ping(s, d + e, cold) = ping(s, d, cold) shifted by δ_cold(e) holds with 0, and with δ_cold = id it would assert ex(1, fst) = ex(1 + e, fst), false for e ≠ 0.
  - *The hurdle.* hurdle(cold) = 1 and hurdle(hot i) = D. With D = 2, s(i) = ex(0, id) and d = 1, ping(s, 1, hot i) = ex(3, second component), bounded by hurdle + δ(1) = 3, and by no smaller number.
  - *Waiting shifts down.* wait(t, d) shifts each t(i) by −d (GlobalAndLocalRegisters §3.10(c)); so melted(wait(t, d), i, 0) = melted(t, i, −d), the hear of shift(line t, −d) (6.20).
  - *Free firings attain the maximum, admissible ones need not.* The zero firing of a ready bed is admissible (its sends are zero links, GlobalAndLocalRegistersPartIII §3.12(c)) and its panel on every guard is ≈ 0, every claim test being a pull-back along the constant map 0; it prices 0 ≤ charge(v, g).
  - *The direction of leakage.* leak(U, ⊥) = dim U and leak(⊥, U) = 0, so leak(U, W) = 0 says U ≤ W (HyperfiniteLengthCategoriesPartIII §2.7(a)), as used in 4.12(d) and 5.16(c).
- **Sources and statuses.** OAI26TSF (M2) is the manuscript on Tate–Shafarevich groups, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with FG = lean/OAI/NumberTheory/EllipticRank/FQ/Forge; these are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed, and serve as comparisons and locators, never as route inputs. Every section carries its filed status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections, with every inequality it uses written out. Every statement of 1.1–6.20 has a declaration with a closed term at its locator, in files with no sorry, axiom or native_decide: it is proved in the collection's Lean development, and nothing is built here; the constructions of 2.3 and 3.10(b)–(c) are definitions whose fields are such statements. Clause 3.10(d) is written here. A statement only the manuscript makes is one that the manuscript states.

## Layer 1: the alphabet of a frame

The engine of GlobalAndLocalRegistersPartII works over an abstract alphabet. This layer gives a frame its alphabet: variables for bundles with a naming, coefficients with a cold and a hot channel, sensors that are commands. It defines the readings of a sensor at a mode, and the rendering of expressions under an assignment of names, with the panel, the test a guard imposes, and its calculus up to ≈.

### 1.1 The alphabet of a frame and its readings

Let F be a frame (GlobalAndLocalRegisters §1.3(c)) with its token catalog, clock and depth D.

(a) *The alphabet.* A *tag* is a triple k = (a, lot, r) of a shape a, a bundle lot of the token catalog on a (SimultaneousFeasibilityOfPrices §1.4(b)) and a naming r of a (GlobalAndLocalRegisters §3.10); a *target* is a pair t = (a, r). The coefficients from k to t are C(k, t) = Hom(k.a, t.a) × (the additive maps N_k.r → N_t.r), and the sensors of t are Sen(t), the commands for t.r (GlobalAndLocalRegisters §3.10(b)). This is an alphabet in the sense of GlobalAndLocalRegistersPartII §1.1(a), the *alphabet of F*. The *readings* of t are Amp(t) = Label(t.a) × N_t.r, a cold and a hot component. port(a) = (a, the standard naming of a), and the sensor eye(a) ∈ Sen(port a) is, at every place, the exact read at depth 0 of the identity. For c = (φ, ψ) ∈ C(k, t), amp(c) : N_k.r → Amp(t) sends n to (φ̄(cast n), ψ(n)), and amp is additive in c. For f ∈ Hom(a, b), route(f) is the wire map port(a) → port(b) acting on coefficients by (φ, ψ) ↦ (f∘φ, f̄∘ψ), and wire(f) = f̄ × f̄ : Amp(port a) → Amp(port b).

(b) *Readings at a mode.* δ_v : ℝ → ℝ is 0 at the cold mode and the identity at a place; hurdle(cold) = 1 and hurdle(hot i) = D. For s ∈ Sen(t), d ∈ ℝ and a mode v, ping(s, d, v), a test at the ports of v on Amp(t), is at the cold mode the exact read at depth 1 of the first component, and at hot(i) the test s(i) shifted by D + d and pulled back along the second component. Prove that ping(s, d + e, v) = ping(s, d, v) shifted by δ_v(e), and that d ≤ e gives ping(s, d, v) ≤ ping(s, e, v).

(c) *Valid sensors.* s is *valid* if it is a valid command (GlobalAndLocalRegisters §3.10(b)); eye(a) is valid. Prove that for valid s, ping(s, d, v) is additive, qualified for admits(book, v) (GlobalAndLocalRegisters §1.2) and bounded by hurdle(v) + δ_v(d); that ping(eye a, d, hot i) = ex(D + d, second component); and that ping(eye b, d, v)∘wire(f) ≤ ping(eye a, d, v) for f ∈ Hom(a, b).

(d) *Seeds and tempers.* seed(k, d) is the variable (GlobalAndLocalRegistersPartIII §3.9(a)) with the context of the bundle of k, the group N_k.r, the coding code_k.r, the decoding cast_k.r and every start equal to d; its dawn test is a sum of exact reads of additive maps pulled back along cast, hence additive. For a key j with tag k and time τ, temper(v, j) = seed(k, δ_v(τ)).

Route (T1).
- (b) At the cold mode both sides are the one exact read at depth 1, and δ = 0. At a place, shifts add and commute with pull-backs. Monotonicity: ping(s, e, v) = ping(s, d, v) shifted by δ_v(e − d) ≥ 0, and T ≤ T shifted by a nonnegative amount.
- (c) An exact read of an additive map is additive (GlobalAndLocalRegisters §3.10, route of (i)). s(i) is additive, bounded by 0 and qualified for book(i), and these are kept by a shift (bounded by D + d after the shift by D + d) and by the pull-back along the additive second projection (GlobalAndLocalRegisters §1.2(a); PressureLawsAndTaggedPacketsPartIV §1.1(o)); the cold read is exact, so qualified, and bounded by 1 = hurdle(cold) + 0. At a place, eye(a)(i) = ex(0, id) shifted by D + d is ex(D + d, id), pulled back along the second projection. Wire: both sides are exact reads at the same depth e (1, or D + d), of f̄∘pr and of pr; f̄∘pr is a function of pr, so ex(e, f̄∘pr) ≤ ex(e, pr).
- (d) The dawn test is reveals(starts)∘cast (GlobalAndLocalRegistersPartIII §3.9(a)); reveals is the sum over the slots of the exact reads of the coordinates of the bundle (SimultaneousFeasibilityOfPrices §1.1(c)), additive maps on labels; sums and pull-backs along additive maps of additive tests are additive (PressureLawsAndTaggedPacketsPartIV §1.1(o)).

*Needs:* GlobalAndLocalRegisters §§1.2, 1.3 and 3.10; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; SimultaneousFeasibilityOfPrices §§1.1 and 1.4; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Letters.lean (letters, Amp, port, eye, amp, route, wire, δ, hurdle, ping, ping_shift, ping_mono, SensorOk, ok_eye, SensorOk.additive, SensorOk.qualified, SensorOk.bounded, ping_eye_some, ping_wire, seed, temper).

*Status:* definitions; T1.

**Checks.**

- *The cold reading.* ping(s, d, cold) = ex(1, first component) for every s and d; so at the cold mode the shift law holds only because δ_cold = 0, and the monotonicity in d is an equality.
- *The bound at a place.* For D = 2, s(i) = ex(0, id) and d = 1, ping(s, 1, hot i) = ex(3, second component), whose bound hurdle(hot i) + δ(1) = 2 + 1 = 3 is attained; the plausible hurdle 1 at a place would give 2 < 3.
- *The wire inequality is one-sided.* For f = 0 and a shape a with Label(a) ≠ 0, ping(eye b, d, cold)∘wire(0) is the exact read of a constant map, ≤ every test, while ex(1, first component) ≤ ex(1, constant) fails: a constant determines no non-constant map.

### 1.2 Assignments, rendering and panels

Let X be a variable over the token catalog of F (GlobalAndLocalRegistersPartIII §3.9(a)) with group A_X. Keys j = (tag, time, store), expressions X(t), claims ⟨s, d, x⟩, guards, sockets, ren(i, d), post(i, d), peek(i), cut(U), the action u ▷ g of an operation, shift(g, d) and move(g, i, d) are those of GlobalAndLocalRegistersPartII §1.1 for the alphabet of F.

(a) An *assignment* p of X gives for every key j an additive map p(j) : A_X → N_r, where r is the naming of the tag of j; assignments add pointwise. For f ∈ Hom(Y, X), pre(p, f)(j) = p(j)∘f. For a set U of stores, cut(p, U)(j) = p(j) if the store of j lies in U, and 0 otherwise. For a socket i and d ∈ ℝ: inner(p, i, d)(j) = p(ren(i, d)j); outer(p, i, d)(ren(i, d)j) = p(j), and outer(p, i, d) is 0 at the keys whose store is off the range of i. Prove that inner(outer(p, i, d), i, d) = p.

(b) *Rendering.* render(p)(x) = Σ_j amp(x(j))∘p(j) : A_X → Amp(t) for x ∈ X(t), the sum over the support of x. Prove that render(p)(x) is additive in x and in p and depends on p only at the support of x, and that render(pre(p, f))(x) = render(p)(x)∘f; render(p)(route(f)x) = wire(f)∘render(p)(x); render(p)(post(i, d)x) = render(inner(p, i, d))(x); render(p)(cut(U)x) = render(cut(p, U))(x); render(p)(peek(i)x) = render(outer(p, i, 0))(x).

(c) *Panels.* roots(g) = ⋃_(c∈g) support(expr c). For c = ⟨s, d, x⟩ and a mode v, the *claim test* is probe(p, v, c) = ping(s, d, v)∘render(p)(x), and the *panel* is panel(p, v, g) = Σ_(c∈g) probe(p, v, c), a test on A_X at the ports of v. Prove: panel(∅) = 0; panel({c}) = probe(c); panel(g) ≤ T if and only if every probe(c) ≤ T; g ⊆ h gives panel(g) ≤ panel(h); panel(g ∪ h) ≈ panel(g) + panel(h); panel(pre(p, f), g) = panel(p, g)∘f; panel(p, g) = panel(q, g) if p and q agree on roots(g); if render(p)(u x) = render(q)(x) for all x, then panel(p, u ▷ g) ≈ panel(q, g); hence panel(p, cut(U) ▷ g) ≈ panel(cut(p, U), g), panel(p, post(i, d) ▷ g) ≈ panel(inner(p, i, d), g), panel(p, shift(g, d)) ≈ panel(p, g) shifted by δ_v(d), and panel(p, move(g, i, d)) ≈ panel(inner(p, i, d), g) shifted by δ_v(d).

Route (T1).
- (a) The socket i is injective, so a key ren(i, d)j has the unique preimage j.
- (b) Finite sums over the support (Mathlib `DFinsupp.sumAddHom`). Route: amp(f∘φ, f̄∘ψ) = wire(f)∘amp(φ, ψ). post: post(i, d)x has the value x(j) at ren(i, d)j and 0 off the range of i. peek: post(i, 0)(peek(i)x) = cut(range i)x and cut(outer(p, i, 0), range i) = outer(p, i, 0); each identity by induction on x (Mathlib `DFinsupp.induction`).
- (c) The calculus of tests of the Conventions; panel(g ∪ h) and panel(g) + panel(h) have the same upper bounds, as a sum is ≤ T exactly when each term is; the shift by 1.1(b); move = shift∘post (GlobalAndLocalRegistersPartII §1.1(b)).

*Needs:* §1.1; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1; Mathlib `DFinsupp`, `DFinsupp.single`, `DFinsupp.sumAddHom`, `DFinsupp.sumAddHom_single`, `DFinsupp.induction`, `AddMonoidHom`, `Finset.sum`; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Render.lean (Assign, Assign.pre, Assign.cut, Assign.inner, Assign.outer, outer_rename, inner_outer, render, render_single, render_sum, render_agree, render_pre, render_add, render_map, render_post, render_cut, render_peek) and FG/Panel.lean (Ties, Ties.add, Ties.pull, Ties.shift, roots, probe, panel, panel_empty, panel_single, panel_le, panel_mono, panel_union, panel_pre, panel_agree, panel_load, panel_cut, panel_post, panel_shift, panel_move).

*Status:* definitions; T1.

**Checks.**

- *outer is a right inverse of inner, not a left one.* If the range of i misses the store of a key j with p(j) ≠ 0, then outer(inner(p, i, d), i, d)(j) = 0 ≠ p(j), while inner(outer(p, i, d), i, d) = p always.
- *peek renders through outer, not inner.* Let k be a key, i a socket with i(i(σ)) ≠ σ for the store σ of k, A_X = N_r for the naming r of the tag of k, p the assignment equal to the identity at k and 0 elsewhere, and x = single(ren(i, 0)k, c) with amp(c) ≠ 0. Then peek(i)x = single(k, c) renders to amp(c) ≠ 0, which is render(outer(p, i, 0))(x), while render(inner(p, i, 0))(x) = amp(c)∘p(ren(i, 0)ren(i, 0)k) = 0.
- *The union rule is ≈, not =.* For g = h = {c}, panel(g ∪ h) = probe(c) and panel(g) + panel(h) = probe(c) + probe(c), a test with two copies of each read: not equal, but each is ≤ the other.

### Examples

The cold reading and the bound at a place for D = 2 (1.1); the renderings of a single term under outer and inner, and the panel of a repeated claim (1.2).

### Dependencies

1.1 needs GlobalAndLocalRegisters §§1.2, 1.3 and 3.10, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1, SimultaneousFeasibilityOfPrices §§1.1 and 1.4, GlobalAndLocalRegistersPartII §1.1 and GlobalAndLocalRegistersPartIII §3.9. 1.2 needs 1.1, PressureLawsAndTaggedPackets §1.6, PressureLawsAndTaggedPacketsPartIV §1.1, GlobalAndLocalRegistersPartII §1.1, GlobalAndLocalRegistersPartIII §3.9 and the Conventions of GlobalAndLocalRegistersPartIII, and Mathlib.

## Layer 2: the stock, firings and the charge

Fix the input z. This layer transfers the alphabet of its frame and makes it a budget, the stock, with a layout of the register signature. It assigns names to keys by firings of beds, defines admissible and free firings, and prices a guard by its charge, the price of its panel on a free firing, which is the largest price over admissible firings.

### 2.3 The stock and the layout of an input

This section is a construction: a budget and a layout whose fields are proved here.

(a) abc(z) = ★(the alphabet of the frame f, 1.1(a)), an internal alphabet (GlobalAndLocalRegistersPartII §1.2(a)). For a tag k: rawShape(k) = ★(the shape of k); raw(k, d) = ★seed(k, d), a bed (GlobalAndLocalRegistersPartIII §3.11) for d ∈ ℝˢ; and a sensor s is *safe* if ★(s is valid).

(b) *The stock.* The stock of z is the budget at G for abc(z) (GlobalAndLocalRegistersPartII §1.3(a)) in which a tag k is a source if and only if rawShape(k) is a register (GlobalAndLocalRegisters §3.7) and raw(k, d) is flat at ω (GlobalAndLocalRegistersPartIII §3.13) for every eye ω and every moderate d; a sensor s of a target t is sensed if and only if the shape of t is a register and s is safe; and every pool is the whole of C(k, t). So a key is open if and only if its tag is a source and its time is moderate, and an expression is good if and only if its support fits (GlobalAndLocalRegistersPartII §1.3(b)).

(c) *The layout.* For registers a, b: socket(a) = ★port(a), seeAll(a) = ★eye(a) and patch(f) = ★route(f) for f ∈ Map(a, b). The layout of z is the layout of the stock for the register signature sig(z) (GlobalAndLocalRegisters §3.8; GlobalAndLocalRegistersPartII §2.4(b)) with port = socket, eye = seeAll and route = patch. Prove its fields: seeAll(a) is sensed; patch(f) sends pools into pools; socket, seeAll and patch are legal; patch(id) = id, patch(g∘f) = patch(g)∘patch(f) and patch(f + g) = patch(f) + patch(g) on coefficients; and patch is faithful: for an index type I small at G, a legal family W of registers and a coefficient v of socket(Π W) with patch(eval_i)v = 0 for all i, v = 0.

Route (T1).
- (b) The pools are whole groups, so they are closed under hyperfinite sums; the consequences are GlobalAndLocalRegistersPartII §1.3(b) for these predicates.
- (c) Sensed: socket(a) has the register a as shape, and eye(a) is valid (1.1(c)), so seeAll(a) is safe. Pools are whole. Legality: each is given by ★ from its arguments (HyperfiniteLengthCategories §§4.11–4.12). The three identities hold for (φ, ψ) ↦ (f∘φ, f̄∘ψ) before transfer. Faithful: unpack W to an internal family of active shapes (GlobalAndLocalRegisters §3.7(c)), so Π W is the transfer of a finite product (GlobalAndLocalRegisters §3.7(b)); then v = (φ, ψ) with eval_i∘φ = 0 and ēval_i∘ψ = 0 for every i, and a map into a finite product, or into the labels of one, whose coordinates all vanish is 0.

*Needs:* §1.1; GlobalAndLocalRegisters §§2.5, 3.7 and 3.8; the sections of GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII and HyperfiniteLengthCategories that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Stock.lean (abc, rawShape, raw, targetShape, Safe, stock, socket, seeAll, patch, layout, with the fields sense_eye, safe_route, legal_port, legal_eye, legal_route, route_id, route_comp, route_add, route_faithful).

*Status:* constructions; their fields T1.

**Checks.**

- *The empty product.* For I empty, Π W is the empty register; its labels and its standard names form the zero group, so every coefficient of socket(Π W) is 0 and faithfulness holds with a vacuous hypothesis.
- *A shape that is no register.* A tag whose shape has volume Γ, which is not moderate at G (GlobalAndLocalRegisters §2.5), is not a source, so none of its keys is open, whatever its time.
- *Pools are everything.* An expression is good exactly when its support fits; this is why the claims added in the routes of 3.10 are safe with no condition on their coefficients.

### 2.4 Firings; admissible and free firings

(a) gap(v, d) = ★δ_v(d) for d ∈ ℝˢ; prove |gap(v, d)| ≤ |d|, and gap(v, d) ≥ 0 for d ≥ 0. bar(v) = ★hurdle(v) ∈ {1, D} is moderate (0 ≤ D ≤ L). fuel(v, j) = ★temper(v, j) = raw(tag j, gap(v, time j)), a bed; prove that for an open key j, fuel(v, j) is flat at every eye. root(g) = ★roots(g); prove that root(g) fits for admissible g.

(b) A *firing* p of a bed x is an internal assignment of x (★1.2(a)). send(p, v, j) : x → fuel(v, j) is the link p(j) (GlobalAndLocalRegistersPartIII §3.12(a)); pre(p, f) is defined for a link f : y → x; panel(p, v, g) = ★panel is a test on x at v (GlobalAndLocalRegistersPartIII §4.14(a)), with panel(pre(p, f), v, g) = panel(p, v, g)∘f. Prove that if x is ready and g is admissible, panel(p, v, g) is good. Agree(s, p, q) means p(j) = q(j) for j ∈ s; prove that it gives panel(p, v, g) = panel(q, v, g) when root(g) ⊆ s.

(c) p is *admissible* at (ω, v) (the library's Ok) if x is ready and send(p, v, j) is admissible at ω (GlobalAndLocalRegistersPartIII §3.12(b)) for every open key j. p is *free* on a hyperfinite set s of keys at (ω, v) if x is flat at ω, p is admissible, and for every bed y and every admissible firing q of y some admissible link f : y → x has Agree(s, pre(p, f), q).

Route (T1).
- (a) δ_v(d) is 0 or d. For an open j the time is moderate, so gap(v, time j) is moderate (|gap(v, time j)| ≤ |time j| and the definition of moderate elements, HyperfiniteLengthCategoriesPartII §1.2(d)), and the tag is a source; so fuel(v, j) is flat by 2.3(b). root(g) is the splice over the light g of the supports of its safe claims, which fit; hence it fits (GlobalAndLocalRegistersPartII §1.3(c)).
- (b) Clear: each claim test is additive and qualified (1.1(c), the rendering being additive; pull-backs along additive maps keep both), and so is a hyperfinite sum of them. Bounded: probe(p, v, c) is bounded by span(v, c) = bar(v) + gap(v, d_c), which is moderate since |gap(v, d_c)| ≤ |d_c| and d_c is moderate (c is safe); the largest span over the hyperfinite g, or 0 if g = ∅, is a moderate bound of the panel. Agree: 1.2(c), transferred.

*Needs:* §§1.1, 1.2 and 2.3; GlobalAndLocalRegisters §§1.2 and 2.5; the sections of GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Firing.lean (gap, bar, gap_cases, bar_mod, fuel, mirror_fuel, root, fits_root, firings, Firing, send, panel, pre, panel_pre, span, good_panel, Agree, agree_iff, panel_agree, Ok, Free).

*Status:* definitions; T1.

**Checks.**

- *gap at a negative time.* gap(hot i, −3) = −3 < 0 and gap(cold, −3) = 0: the modulus bound holds at both modes, and the sign clause needs d ≥ 0.
- *Fuel at the cold mode.* fuel(cold, j) = raw(tag j, 0) whatever the time of j: the cold mode starts every variable at 0.
- *The empty guard.* panel(p, v, ∅) = 0 is good on a ready bed with the bound 0.

### 2.5 Racks and the charge of a guard

Fix an eye ω and a mode v.

(a) For a hyperfinite set s of keys, room(v, s) = Π_(j∈s) fuel(v, j), the product bed indexed by idx(s) (GlobalAndLocalRegistersPartII §1.2(e)), and the *rack* rack(v, s) is its firing that sends j ∈ s to the projection onto the coordinate of j and every other key to 0. Prove that if s fits, rack(v, s) is free on s.

(b) back(v, g) = rack(v, root g), free on root(g) for admissible g. The *charge* is charge_ω(v, g) = price_ω(panel(back(v, g), v, g)) (GlobalAndLocalRegistersPartIII §4.14(a)), and for admissible g the reader invoice(v, g) of that test reads it (GlobalAndLocalRegistersPartIII §1.1(a)). Prove that the charge is legal in (v, g, the admissibility of g) and, for a fixed admissible g, in v.

(c) *Free maximum.* Prove that if p (a firing of x) is free on s, q (a firing of y) is admissible, g is admissible and root(g) ⊆ s, then price(panel(q, v, g)) ≤ price(panel(p, v, g)). Hence price(panel(q, v, g)) ≤ charge(v, g) for every admissible q, with equality if q is free on a superset of root(g).

(d) Prove: if g and h are admissible and panel(p, v, g) ≤ panel(p, v, h) for every bed x and firing p of x, then charge(v, g) ≤ charge(v, h); charge(v, ⊥) = 0; g ⊆ h with h admissible gives charge(v, g) ≤ charge(v, h); and good tests t ≈ u have equal prices.

Route (T1).
- (a) s is light, so idx(s) is small; its keys are open, so the fuels are flat (2.4(a)) and so is the room (GlobalAndLocalRegistersPartIII §3.13). Admissible: for an open j ∈ s the coordinate projection is a face into a flat bed, hence admissible (GlobalAndLocalRegistersPartIII §3.13); for j ∉ s, the zero link (GlobalAndLocalRegistersPartIII §3.12(c)). Lifts: for an admissible q of y, the link f : y → room with coordinates q(j), j ∈ s, has admissible coordinates (sends of open keys), so f is admissible (GlobalAndLocalRegistersPartIII §3.13), and pre(rack, f)(j) = q(j) for j ∈ s.
- (b) The price of a good test (GlobalAndLocalRegistersPartIII §4.14(b)). Legality: the invoices form a plot of readers reading the charges (GlobalAndLocalRegistersPartIII §1.1(d)).
- (c) Lift q to an admissible f : y → x with pre(p, f) = q on s ⊇ root(g); then panel(q, g) = panel(p, g)∘f (2.4(b)), and substitution (GlobalAndLocalRegistersPartIII §4.16(d)) gives price(panel(p, g)∘f) ≤ price(panel(p, g)). The consequences: p = back(v, g), and both directions of the inequality.
- (d) The price is monotone on good tests (GlobalAndLocalRegistersPartIII §4.14(b)), so charge(g) ≤ price(panel(back g, h)) ≤ charge(h) by (c); price(0) = 0; the panel is monotone in the guard (1.2(c)), and subsets of admissible guards are admissible (GlobalAndLocalRegistersPartII §1.3(c)). Equal prices: monotonicity both ways.

*Needs:* §§1.2, 2.3 and 2.4; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Rack.lean (scatter, racked, racked_at, racked_off, shelf, room, rack, free_rack), FG/Charge.lean (back, free_back, charge, invoice, reads, legal_charge, Free.max, Ok.le, Free.charge_eq, compare, empty, mono, Equal, price_eq) and FG/Method.lean (legal_charge, the legality of v ↦ charge for a fixed admissible guard).

*Status:* definitions; T1.

**Checks.**

- *The empty guard.* root(⊥) = ∅, room(v, ∅) is the empty product and back(v, ⊥) = 0; its panel on ⊥ is 0, so charge(v, ⊥) = price(0) = 0.
- *Admissible firings need not attain the charge.* The zero firing of a ready bed x is admissible, since its send at an open key is the zero link into a flat, hence ready, fuel (GlobalAndLocalRegistersPartIII §3.12(c)); every claim test of it is a pull-back along the constant map 0, so its panel is ≈ 0 and prices 0 ≤ charge(v, g), strictly below the charge whenever that is positive. Freeness, not admissibility, gives equality.
- *Charges are nonnegative.* ⊥ ⊆ g gives charge(v, g) ≥ charge(v, ⊥) = 0 for admissible g, by (d).

### Examples

The empty product and a shape of volume Γ (2.3); gap at a negative time and fuel at the cold mode (2.4); the empty guard, the zero firing and the nonnegativity of charges (2.5).

### Dependencies

2.3 needs 1.1, GlobalAndLocalRegisters §§2.5, 3.7 and 3.8, GlobalAndLocalRegistersPartII §§1.2, 1.3 and 2.4, GlobalAndLocalRegistersPartIII §§3.11 and 3.13 and HyperfiniteLengthCategories §§2.5, 4.11 and 4.12. 2.4 needs 1.1, 1.2, 2.3, GlobalAndLocalRegisters §§1.2 and 2.5, GlobalAndLocalRegistersPartII §§1.2 and 1.3, GlobalAndLocalRegistersPartIII §§3.11, 3.12, 3.13 and 4.14 and HyperfiniteLengthCategoriesPartII §1.2. 2.5 needs 1.2, 2.3, 2.4, GlobalAndLocalRegistersPartII §§1.2 and 1.3 and GlobalAndLocalRegistersPartIII §§1.1, 3.12, 3.13, 4.14 and 4.16.

## Layer 3: the laws of the charge and the market of a lab

The market laws of GlobalAndLocalRegistersPartII are proved for the charge at each eye and mode, from the inequalities of GlobalAndLocalRegistersPartIII for deleting an input and substituting admissible links. A method then averages the charges over the modes, and the averages are the markets and motors of labs. Fix an eye ω and a mode v in 3.6–3.8.

### 3.6 Moving sockets

(a) Prove: if f : x → y is admissible, the beds a and b are ready, stage(b) = stage(y), mix(g) is marginal to mix(f) (GlobalAndLocalRegistersPartIII §2.8(c)), and f timely implies g timely, then the link g : a → b is admissible.

(b) The dawn test of temper(v, ren(i, d)j) is that of temper(v, j) shifted by δ_v(d). For a firing p of x, a socket i and moderate d: stepIn(p, i, d) = ★inner(p, i, d), a firing of late(x, −gap(v, d)), and stepOut(p, i, d) = ★outer(p, i, d), a firing of late(x, gap(v, d)) (GlobalAndLocalRegistersPartIII §3.11). Prove that both are admissible if p is.

(c) *Move.* Prove that for admissible g, every socket i and moderate d, charge(v, move(g, i, d)) = charge(v, g).

Route (T1).
- (a) The entropy of mix(g) equals that of mix(f) (GlobalAndLocalRegistersPartIII §2.8(c)), which is ≤ rate(y) = rate(b), the rate being that of the stage.
- (b) late(x, ±gap) is ready (GlobalAndLocalRegistersPartIII §3.11; gap is moderate by 2.4(a)); renamed open keys are open (GlobalAndLocalRegistersPartII §1.3, route); send(stepIn p, v, j) = send(p, v, ren(i, d)j), a link into a fuel of the same stage, with the same mix; timeliness shifts by −δ_v(d), as the dawn test of late(x, e) is that of x shifted by e. stepOut: a key with store in range(i) is ren(i, d)j′, and the same argument with +δ applies; other keys are sent to 0, the zero link being admissible.
- (c) ≤: let p = back(v, move(g, i, d)). Then charge(move g) = price(panel(p, move g) shifted by −gap) (GlobalAndLocalRegistersPartIII §4.15(b)), and that test is ≈ panel(stepIn p, g) (1.2(c)), so it is ≤ charge(g) by 2.5(c). ≥: let p = back(v, g); panel(p, g) shifted by gap is ≈ panel(stepOut p, move(g, i, d)), by 1.2(c) for outer(p, i, d) and inner∘outer = id; then 2.5(c).

*Needs:* §§1.2, 2.4 and 2.5; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Slide.lean (dawn_rename, like, stepIn, stepOut, Ok.stepIn, Ok.stepOut, move).

*Status:* T1.

**Checks.**

- *The plug law.* move(g, i, 0) = shift(plug(i) ▷ g, 0) = plug(i) ▷ g, so (c) at d = 0 gives charge(v, plug(i) ▷ g) = charge(v, g), the instance at this charge of the plug law of GlobalAndLocalRegistersPartII §2.5(c).
- *The cold mode.* At v = cold, gap = 0 and late(x, 0) = x, so stepIn and stepOut are firings of x itself.

### 3.7 Shears

(a) By transfer from assignments, which add pointwise, a bed x has the zero firing 0 and, for firings p, q, r of x, the firing p − q + r; 0 is admissible for ready x. Prove that if g is admissible and p, q, r are admissible firings of x, then price(panel(p − q + r, v, g)) ≤ charge(v, g).

(b) cross(p, f, i, d) = ★outer(inner(p, i, d), f, 0) copies p from the socket i with delay d onto the range of the socket f, and is 0 off it. Prove that for admissible p, moderate d ≥ 0 and any sockets f and i, it is admissible.

(c) Prove that for admissible g, moderate d and any sockets f, i, the guards (1 ± post(i, d)·peek(f)) ▷ g are admissible, and that for d ≥ 0, charge(v, (1 + post(i, d)·peek(f)) ▷ g) ≤ charge(v, g) and charge(v, (1 − post(i, d)·peek(f)) ▷ g) ≤ charge(v, g). The sockets f and i need not be apart.

Route (T1).
- (a) The zero firing sends every key to the zero link (GlobalAndLocalRegistersPartIII §3.12(c)). a = back(v, g) is free on root(g); lift p, q, r to admissible f, e, k : x → room; pre(a, f − e + k) agrees with p − q + r on root(g), so the panel is panel(a, g)∘(f − e + k) (2.4(b)), and the three-input substitution (GlobalAndLocalRegistersPartIII §4.16(e)) applies, the room being flat (2.5(a)).
- (b) For an open j with store in range(f), j = ren(f, 0)j′ and the send is send(p, v, ren(i, d)j′); apply 3.6(a), with timeliness from dawn(fuel(ren(i, d)j′)) = dawn(fuel(j′)) shifted by δ_v(d) ≥ dawn(fuel(j′)) = dawn(fuel(j)), as δ_v(d) ≥ 0 for d ≥ 0. Off the range, the zero link.
- (c) x + post(i, d)peek(f)x is good (GlobalAndLocalRegistersPartII §1.3(c)). Put h = (1 + post(i, d)·peek(f)) ▷ g, p = back(v, h) and q = cross(p, f, i, d). Then render(p)(x + post(i, d)peek(f)x) = render(p + q)(x) (1.2(b)), so panel(p, h) ≈ panel(p − 0 + q, g) (1.2(c)), and 2.5(d) with (a) give charge(h) ≤ charge(g). For the sign −, use p − q + 0.

*Needs:* §§1.2, 2.4, 2.5 and 3.6; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Exchange.lean (the zero firing, ok_zero, tern, tern_le, cross, Ok.cross, ok_plus, shear_plus, ok_minus, shear_minus).

*Status:* T1.

**Checks.**

- *Two of the three inputs equal.* For q = r, p − q + r = p, and for q = p it is r; both instances of (a) are the free maximum 2.5(c).
- *One socket.* For f = i and d = 0, post(i, 0)·peek(i) = cut(range i). For g = {⟨s, 0, x⟩} with x on range i, the guard (1 − cut(range i)) ▷ g = {⟨s, 0, 0⟩} has charge price(0) = 0 ≤ charge(v, g), and (1 + cut(range i)) ▷ g = {⟨s, 0, 2x⟩}, whose claim test ping∘(render(p)(x) + render(p)(x)) lies under every test that lies over ping∘render(p)(x), by the derived rule for the additive ping; so the law for a socket and itself, which the market laws do not ask, agrees with 2.5(d).

### 3.8 Joins: triangle and separation

Let U be a region (GlobalAndLocalRegistersPartII §1.2(a)).

(a) For firings p of x and q of y, join(U, p, q) is the firing of x ⊔ y with join(j) = p(j)∘fst if the store of j is in U, and q(j)∘snd otherwise. Prove: pre(join, (id, 0)) = cut(p, U); if p and q are admissible, so is the join; if p is free on s, q on t, and each key j of r lies in s when its store is in U and in t otherwise, the join is free on r; for g on U, panel(join, v, g) ≈ panel(p, v, g)∘fst, and for g on Uᶜ, panel(join, v, g) ≈ panel(q, v, g)∘snd.

(b) *Triangle.* Prove that for admissible g and h with g on Uᶜ, charge(v, g) + charge(v, cut(U) ▷ h) ≤ charge(v, g ⊔ h).

(c) *Separation.* Prove that for admissible g on U and h on Uᶜ, charge(v, g ⊔ h) = charge(v, g) + charge(v, h).

Route (T1).
- (a) x ⊔ y is ready, and flat when x and y are (GlobalAndLocalRegistersPartIII §§3.11 and 3.13); f∘fst and f∘snd are admissible for admissible f, and pair(f, e) for admissible f, e (GlobalAndLocalRegistersPartIII §3.12(c)); lifts: pair the two lifts. Panels: cut(U) ▷ g = g for g on U (GlobalAndLocalRegistersPartII §1.2(c)) and 1.2(c).
- (b) Let p = back(v, cut(U) ▷ h), q = back(v, g), r = join(U, p, q), t = panel(r, h) and s = panel(q, g), both good. Deleting an input (GlobalAndLocalRegistersPartIII §4.16(a)) gives price(t∘(id, 0)) + price(s) ≤ price(t + s∘snd). Here t∘(id, 0) = panel(cut(p, U), h) ≈ panel(p, cut(U) ▷ h), of price charge(cut(U) ▷ h), and t + s∘snd ≈ panel(r, h) + panel(r, g) ≈ panel(r, h ⊔ g), of price ≤ charge(g ⊔ h) (2.5(c)).
- (c) Let p = back(v, g ⊔ h), free on root(g ⊔ h) = root(g) ∪ root(h) (roots are unions of supports); b = join(U, p, p) is free there. By 2.5(c) the three charges are the prices of panel(b, g ⊔ h), panel(p, g) and panel(p, h), and panel(b, g ⊔ h) ≈ panel(p, g)∘fst + panel(p, h)∘snd = panel(p, g) ⊠ panel(p, h), whose price is the sum (GlobalAndLocalRegistersPartIII §4.14(c)).

*Needs:* §§1.2, 2.4 and 2.5; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Join.lean (Assign.join, cut_join, pre_join, join, Ok.join, Free.join, join_panel, join_panel′, triangle, root_mono, separate).

*Status:* T1.

**Checks.**

- *Triangle meets separation.* For g on Uᶜ and h on U, cut(U) ▷ h = h, so (b) reads charge(g) + charge(h) ≤ charge(g ⊔ h), and (c), with the roles of U and Uᶜ exchanged, gives equality.
- *Separation needs complementary regions.* For an admissible g on U with charge(v, g) ≠ 0, the pair (g, g) violates the identity of (c): g ⊔ g = g, so charge(g ⊔ g) = charge(g) ≠ 2·charge(g). The hypothesis that h is on Uᶜ cannot be dropped.

### 3.9 Methods, labs and costs

(a) cloud(z) = ★(the measure on the places of f with weight wt(i) at i), an internal finite-support measure (HyperfiniteLengthCategoriesPartII §4.10(b)). Prove that it has moderate mass (0 ≤ Σ wt ≤ l ≤ L; SimultaneousFeasibilityOfPrices §1.6(c), GlobalAndLocalRegisters §2.5) and is slim (HyperfiniteLengthCategoriesPartII §4.10(c), the places being testable), and that the modes form a testable type: |modes| = |places| + 1 ≤ horizonN^n + 1 ≤ horizonN^(n+1), where |places| ≤ horizonN^n.

(b) A *method* τ is single(v) for a mode v, or all. For φ : modes → R, apply(single(v), φ) = φ(v) and apply(all, φ) = ∫ φ(hot i) dcloud(i), the residue integral (HyperfiniteLengthCategoriesPartII §4.11(c)). Prove: apply(τ, 0) = 0; for legal φ and ψ, φ ≤ ψ pointwise gives apply(τ, φ) ≤ apply(τ, ψ), and apply(τ, φ ± ψ) = apply(τ, φ) ± apply(τ, ψ). source(τ) sends an internal family r of readers over the modes to r(v), resp. to the blend of i ↦ r(hot i) by cloud(z) (HyperfiniteLengthCategoriesPartV §1.4(e)); prove that if r(v) reads φ(v) for every v, then source(τ)(r) reads apply(τ, φ).

(c) A *lab* L = (ω, τ) is an eye and a method; single(ω, v) is the lab (ω, single(v)), the *cold lab* is single(master, cold), and the *hot lab* is (master, all). The *cost* is cost_L(g) = apply(τ, v ↦ charge_ω(v, g)), and the *bill* is bill_τ(g) = source(τ)(v ↦ invoice(v, g)). Prove: bill_τ(g) reads cost_L(g) at ω for admissible g; cost_L is legal in (g, the admissibility of g); for admissible g and h, charge_ω(v, g) ≤ charge_ω(v, h) for every v gives cost(g) ≤ cost(h), in particular when panel(p, v, g) ≤ panel(p, v, h) for every mode, bed and firing; and cost(g) + cost(h) = apply(τ, v ↦ charge(v, g) + charge(v, h)).

Route (T1).
- (a) The mass is the sum of the weights, transferred. Testable (HyperfiniteLengthCategories §3.8(b)): horizonN > std(2), so horizonN ≥ 2 (HyperfiniteLengthCategories §4.13(b)), and horizonN^(n+1) ≥ 2·horizonN^n ≥ horizonN^n + 1.
- (b) HyperfiniteLengthCategoriesPartII §4.11(e) for the residue integral of legal integrands; blends: GlobalAndLocalRegistersPartIII §1.1(d).
- (c) (b) with 2.5(b) and 2.5(d).

*Needs:* §2.5; GlobalAndLocalRegisters §2.5; SimultaneousFeasibilityOfPrices §1.6; the sections of GlobalAndLocalRegistersPartIII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Method.lean (rain, eval_rain, cloud, the ModMass and Testable instances, Method, Method.apply, Method.zero, Method.mono, Method.add, Method.sub, Method.source, Method.reads, Lab, Lab.single, Lab.cold, Lab.hot, Lab.cost, Method.bill, Lab.reads, Lab.legal_cost, legal_charge, Lab.mono, Lab.compare, Lab.cost_add).

*Status:* definitions; T1.

**Checks.**

- *The count of modes.* For horizonN = H ≥ 2 and |places| ≤ H^n, H^(n+1) − (H^n + 1) = H^n·(H − 1) − 1 ≥ 0. At H = 1 with one place, |modes| = 2 > 1 = 1^(n+1): the bound needs H ≥ 2.
- *Weights, not counts.* For a constant φ = c, apply(all, c) = res(Σ_i wt(i))·c (HyperfiniteLengthCategoriesPartII §4.11(e)); with two places of weight 1/2 this is c, while an unweighted sum over the places would give 2c.
- *The hot lab ignores the cold mode.* For φ equal to 1 at the cold mode and 0 at every place, apply(all, φ) = 0 while apply(single(cold), φ) = 1.

### 3.10 The market and the motor of a lab

This section is a construction: for every lab, a market and a motor whose fields are proved here, and their general form.

(a) *Close.* Prove that for a sensed s, tiny d and good x, charge(v, {⟨s, 0, x⟩}) ≤ charge(v, {⟨s, d, x⟩}).

(b) For every lab L, the *market of L* is the market on the stock of z (GlobalAndLocalRegistersPartII §2.4(a)) with price cost_L. Prove its fields: legality (3.9(c)); (1) cost(⊥) = 0; (2) monotone; (3) null; (4) difference; (5) earlier; (6) close; (7) triangle; (8) separation; (9) move, for every socket; (10) shear: the law asks it of apart sockets, and the construction supplies it for every two sockets (3.7(c)), without using apartness.

(c) The *motor of L* is the motor for sig(z) (GlobalAndLocalRegistersPartII §2.4(c)) made of the market of (b) and the layout of z (2.3(c)). Prove its field (11), wiring: if g is admissible, ⟨seeAll(a), 0, x⟩ ∈ g and f ∈ Map(a, b), then cost(g ⊔ {⟨seeAll(b), 0, patch(f)x⟩}) ≤ cost(g).

(d) *General form.* Let (M_v) be a family, indexed by the modes, of markets on the stock of z whose prices M_v(g) are legal jointly in (v, g, the admissibility of g), and let μ be an internal finite-support measure of moderate mass on the modes. Prove that g ↦ ∫ M_v(g) dμ(v) (the residue integral) is the price of a market on the stock of z, and that if each M_v with the layout of z is a motor, then so is the averaged market with the layout of z. The method single(v) is the Dirac measure at v and the method all is the image of cloud(z) under i ↦ hot(i), so on legal integrands apply(τ, ·) is the integral against the measure of τ; for each mode v the charges g ↦ charge_ω(v, g) satisfy the laws (1)–(11) and are jointly legal (2.5(b)), and (b) and (c) are (d) applied to them.

Route (T1).
- (a) Let p = back(v, {⟨s, 0, x⟩}) and e = gap(v, |d|), tiny (|e| ≤ |d|) and ≥ 0. Then probe(p, ⟨s, 0, x⟩) = ping(s, 0)∘render ≤ ping(s, d + |d|)∘render = (ping(s, d) shifted by e)∘render, as 0 ≤ d + |d| (1.1(b)); tiny shifts (GlobalAndLocalRegistersPartIII §4.15(c)) and 2.5(c) give charge({⟨s, 0, x⟩}) ≤ price(panel(p, {⟨s, d, x⟩})) ≤ charge({⟨s, d, x⟩}).
- (b), (c) At each mode: (1) and (2) by 2.5(d); (6) by (a); (7) and (8) by 3.8(b)–(c); (9) by 3.6(c); (10) by 3.7(c). (3)–(5) and (11) compare panels (2.5(d)) by adding a claim: probe(p, v, c) ≤ panel(p, v, g) gives panel(p, v, g ∪ {c}) ≤ panel(p, v, g) (1.2(c)). (3): render(p)(0) = 0, so the claim test is a pull-back along a constant map. (4): ping(s, d, v) is additive (1.1(c)), render(p)(x − y) = render(p)x − render(p)y, and both claim tests lie under the panel, so the derived rule for additive tests applies. (5): ping is monotone in the offset (1.1(b)). (11): render(p)(patch(f)x) = wire(f)∘render(p)(x) (1.2(b)) and the wire inequality of 1.1(c). The added claims are safe, the pools being everything (2.3(b)). Then pass to the lab by 3.9(b)–(c), v ↦ charge being legal (2.5(b)).
- (d) Each of the laws (1)–(11) is a linear equality or inequality among the prices of at most three guards. ∫ 0 dμ = 0; the residue integral against a slim measure of moderate mass is monotone and additive on legal integrands (HyperfiniteLengthCategoriesPartII §4.11(e)), μ being slim as the modes are testable (3.9(a); HyperfiniteLengthCategoriesPartII §4.10(c)); so each law passes from every M_v to the average, (7) and (8) by additivity, and the legality of the average in g is the plot clause of HyperfiniteLengthCategoriesPartII §4.11(d). Dirac and image: ∫ φ dδ_v = φ(v) and ∫ φ d(image of cloud by hot) = ∫ φ(hot i) dcloud(i), with images of measures of moderate mass of moderate mass (HyperfiniteLengthCategoriesPartII §4.11(a), (e)).

Compared, not applied: read as the joint entropy of the observations of a guard, (2) has the shape of the monotonicity of EntropyAndSourceCoding §1.1, (1) that of the entropy 0 of the empty family (EntropyAndSourceCoding, Conventions), and (8) that of the additivity of entropy for independent labels (ProbabilisticAndMetricNumberTheory §5.1a). Here every law is proved from GlobalAndLocalRegistersPartIII §§4.14–4.16, that is, from Invariant, LocalCore and Adds on the tables of the frame, which Blanket at every world and the tickets the frame's price reader honours impose (GlobalAndLocalRegisters §1.3; SimultaneousFeasibilityOfPrices §§1.3 and 1.7): hypotheses carried by the frame, with no probability space.

*Needs:* §§1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8 and 3.9; the sections of GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIII and HyperfiniteLengthCategoriesPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Motor.lean (Assign.add_claim, Firing.close, Lab.market with the fields cost_empty, mono, null, diff, earlier, close, triangle, separate, move, shear; Lab.motor with the field wire). Clause (d) is written here; the library proves the laws for the two methods directly (Lab.market).

*Status:* constructions; their fields T1; (a) T1; (d) T1.

**Checks.**

- *A single mode.* For μ the Dirac measure at v, (d) returns M_v itself; the market of single(ω, v) is the charge at (ω, v).
- *The shear law for one socket.* (10) with f = i, which the market laws do not ask, holds: it is 3.7(c) with f = i (see the second Check of 3.7).
- *The close law at a negative offset.* For tiny d < 0, e = gap(v, |d|) is |d| at a place and 0 at the cold mode, and d + |d| = 0: the route compares ping(s, 0) with ping(s, 0) shifted by e ≥ 0. The law earlier (5) with g = {⟨s, 0, x⟩} and the monotonicity (2) give the reverse inequality charge({⟨s, d, x⟩}) ≤ charge({⟨s, 0, x⟩}), so the two claims have equal charges for tiny d ≤ 0.

### Examples

The plug law as a move by 0 (3.6); the shear law for one socket (3.7); triangle and separation for complementary guards (3.8); the count of modes and a constant integrand (3.9); a single mode and the close law at a negative offset (3.10).

### Dependencies

3.6 needs 1.2, 2.4, 2.5, GlobalAndLocalRegistersPartII §1.3 and GlobalAndLocalRegistersPartIII §§2.8, 3.11, 3.12 and 4.15; its first Check uses GlobalAndLocalRegistersPartII §2.5. 3.7 needs 1.2, 2.4, 2.5, 3.6, GlobalAndLocalRegistersPartII §§1.2 and 1.3 and GlobalAndLocalRegistersPartIII §§3.12 and 4.16. 3.8 needs 1.2, 2.4, 2.5, GlobalAndLocalRegistersPartII §1.2 and GlobalAndLocalRegistersPartIII §§3.11, 3.12, 3.13, 4.14 and 4.16. 3.9 needs 2.5, GlobalAndLocalRegisters §2.5, SimultaneousFeasibilityOfPrices §1.6, GlobalAndLocalRegistersPartIII §1.1, HyperfiniteLengthCategories §§3.8 and 4.13, HyperfiniteLengthCategoriesPartII §§4.10 and 4.11 and HyperfiniteLengthCategoriesPartV §1.4. 3.10 needs 1.1, 1.2, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 3.9, GlobalAndLocalRegistersPartII §2.4, GlobalAndLocalRegistersPartIII §4.15, the Conventions of GlobalAndLocalRegistersPartIII and HyperfiniteLengthCategoriesPartII §§4.10 and 4.11.

## Layer 4: plans and their zones

The model of the motor of a lab is a length category at G with the register signature (GlobalAndLocalRegistersPartII §5.14). This layer names the cards that present its zones, plans, with ten operations built from the layout alone. It computes their zones in every lab, defines lengths, and integrates them over the places.

### 4.11 Plans and their zones in a lab

(a) The *model* of a lab L is M(motor of L) (GlobalAndLocalRegistersPartII §5.14), a length category at G with signature sig(z) (HyperfiniteLengthCategoriesPartIII §2.4). A *plan* of a register a is a card of target socket(a) for the stock (GlobalAndLocalRegistersPartII §4.10(b)): an admissible guard E.g and a good expression E.x. With add = fst + snd and sub = fst − snd in Map(pair(a, a), a): nil(a) = (⊥, 0); map(E, f) = image(E, f); ker(E, f) = cut(E, f); pair(E, F) = product(E, F) (GlobalAndLocalRegistersPartII §4.13); either(E, F) = map(pair(E, F), add); both(E, F) = map(ker(pair(E, F), sub), fst); for a tick d, run(E, d) = move(E, d) and lost(E, d) = kernel(E, d) (GlobalAndLocalRegistersPartII §5.15(b)), and pre(E, d, F) = both(E, either(H, lost(either(E, H), d))) with H = move(F, −d); for an index type I small at G, a legal family w of registers and a legal family of plans E_i of w(i), planPi(E) = stack(E) (GlobalAndLocalRegistersPartII §4.13(c)). These use the layout only, not the lab, and are legal.

(b) zone_L(E) is the zone of E in the model of L, legal in E. Prove: every legal family of zones over a testable index is (zone_L(E_i)) for a legal family of plans, every zone is zone_L(E) for some plan E, and dim zone_L(E) = cost_L(full(E, seeAll a)) − cost_L(E.g).

(c) Prove: zone_L(nil) = ⊥; zone_L(map(E, f)) is the image of zone_L(E) under f; zone_L(ker(E, f)) = ker(zone_L(E), f); zone_L(pair(E, F)) = zone_L(E) × zone_L(F); zone_L(either(E, F)) = zone_L(E) ⊔ zone_L(F); zone_L(both(E, F)) = zone_L(E) ⊓ zone_L(F); zone_L(run(E, d)) = push(zone_L(E), res d); zone_L(lost(E, d)) = ker(d, zone_L(E)); zone_L(pre(E, d, F)) = pull(zone_L(E), res d, zone_L(F)); zone_L(planPi(E)) = Π_i zone_L(E_i).

Route (T1).
- (b) GlobalAndLocalRegistersPartII §§4.12(b) and 5.14 (Rules); the dimension is the width of GlobalAndLocalRegistersPartII §4.12(b) for the market of L.
- (c) GlobalAndLocalRegistersPartII §5.14 (Rules) for image, cut, product and stack; ⊔ and ⊓ by HyperfiniteLengthCategoriesPartIII §2.6(b), as U ⊔ V = add(U × V) and U ⊓ V = fst(ker(U × V, sub)). run: the roll by res d is push(d, ·), and push(d, zone E) = zone(move(E, d)) (GlobalAndLocalRegistersPartII §§5.15(c) and 5.16). lost: GlobalAndLocalRegistersPartII §5.15(c). pre: push(d, zone H) = zone(F), and pull(d, U, push(d, V)) = U ⊓ (V ⊔ ker(d, U ⊔ V)) (GlobalAndLocalRegistersPartII §5.15(c)) is zone_L(pre(E, d, F)) by the rules, pull being the pre-image of the roll (GlobalAndLocalRegistersPartII §5.16; RestrictionSpacesOfStations §2.8(a)). nil: every element of zone(nil) is the point of 0.

*Needs:* §§2.3, 3.9 and 3.10; GlobalAndLocalRegisters §3.8; RestrictionSpacesOfStations §2.8; the sections of GlobalAndLocalRegistersPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Plan.lean (Lab.model, Plan, Plan.nil, Plan.map, Plan.ker, Plan.pair, Plan.either, Plan.both, Plan.run, Plan.lost, Plan.pre, Lab.zone, Lab.legal_zone, Lab.present, Lab.rep, Lab.length_eq, Lab.zone_map, Lab.zone_ker, Lab.zone_pair, Lab.zone_either, Lab.zone_both, Lab.zone_run, Lab.zone_lost, Lab.zone_pre, Lab.zone_nil, planPi, Lab.zone_planPi, and the legality lemmas of the operations).

*Status:* definitions; T1.

**Checks.**

- *Either of a plan with itself.* zone_L(either(E, E)) = zone_L(E) ⊔ zone_L(E) = zone_L(E).
- *pre at the tick 0.* pull(U, 0, V) = U ⊓ V, the roll by 0 being the identity (RestrictionSpacesOfStations §2.8(a)); and the formula of the route gives U ⊓ (V ⊔ ker(0, U ⊔ V)) = U ⊓ (V ⊔ ⊥) = U ⊓ V, as run(0, ·) is the identity (GlobalAndLocalRegistersPartII §5.15(a)).
- *The length of nil.* dim zone_L(nil) = cost_L({⟨seeAll a, 0, 0⟩}) − cost_L(⊥) = 0: the law null (3) at g = ⊥ gives cost_L({⟨seeAll a, 0, 0⟩}) ≤ 0, and monotonicity (2) gives ≥ 0; this agrees with zone_L(nil) = ⊥ and dim ⊥ = 0.

### 4.12 Lengths and integration over the places

(a) lockup(E) = full(E, seeAll a), an admissible guard; lengthRead_τ(E) = bill_τ(lockup E) − bill_τ(E.g). Prove that lengthRead_τ is legal and reads dim zone_L(E) at ω.

(b) length_ω(v, E) = dim zone_single(ω, v)(E) = charge_ω(v, lockup E) − charge_ω(v, E.g); prove that it is legal.

(c) Prove that dim zone_L(E) = apply(τ, v ↦ length_ω(v, E)) and leak(zone_L E, zone_L F) = apply(τ, v ↦ leak(zone_single(ω, v)(E), zone_single(ω, v)(F))).

(d) localAt(i) = single(master, hot i); the *ambient lab* is the hot lab. Prove: dim zone_ambient(E) = ∫ length_master(hot i, E) dcloud(i); if zone_localAt(i)(E) ≤ zone_localAt(i)(F) for every place i, then zone_ambient(E) ≤ zone_ambient(F); and equality at every place gives equality.

Route (T1).
- (a) 3.9(c) and the difference rule of GlobalAndLocalRegistersPartIII §1.1(c). (b) 4.11(b).
- (c) apply is linear on legal families (3.9(b)); leak(U, V) = dim U − dim(U ⊓ V), and both gives ⊓ (4.11(c)).
- (d) The leakage is 0 at every place, so its integral is 0, and leak = 0 if and only if ≤ (HyperfiniteLengthCategoriesPartIII §2.7(a)); equality from ≤ both ways.

*Needs:* §§3.9 and 4.11; the sections of GlobalAndLocalRegistersPartIII, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Collect.lean (Plan.lockup, Plan.ok_lockup, Method.lengthRead, Method.legal_lengthRead, Lab.length_reads, Lab.length, Lab.length_eq_cost, Lab.legal_length, Lab.integrate, Lab.integrate_leak, localAt, ambient, ambient_dim, ambient_le, ambient_eq).

*Status:* definitions; T1.

**Checks.**

- *A single mode.* For L = single(ω, v), (c) reads dim zone_L(E) = length_ω(v, E), the definition (b).
- *Constant local lengths.* If length_master(hot i, E) = c at every place, then dim zone_ambient(E) = res(Σ_i wt(i))·c (HyperfiniteLengthCategoriesPartII §4.11(e)); counting places instead of weighting them would give (number of places)·c.
- *The direction of (d).* leak(U, W) = 0 says U ≤ W and not W ≤ U: for zones ⊥ ≤ W with W ≠ ⊥, leak(⊥, W) = 0 while leak(W, ⊥) = dim W > 0 (HyperfiniteLengthCategoriesPartIII §§2.7(b) and 2.8(a)).

### Examples

Either of a plan with itself, pre at the tick 0 and the length of nil (4.11); constant local lengths integrated with weights (4.12).

### Dependencies

4.11 needs 2.3, 3.9, 3.10, GlobalAndLocalRegisters §3.8, RestrictionSpacesOfStations §2.8, GlobalAndLocalRegistersPartII §§4.10, 4.12, 4.13, 5.14, 5.15 and 5.16 and HyperfiniteLengthCategoriesPartIII §§2.4 and 2.6. 4.12 needs 3.9, 4.11, GlobalAndLocalRegistersPartIII §1.1 and HyperfiniteLengthCategoriesPartIII §2.7; its Checks use HyperfiniteLengthCategoriesPartII §4.11 and HyperfiniteLengthCategoriesPartIII §2.8.

## Layer 5: scenes

A scene is an internal mold: a block of the token catalog with an output label. Firing a plan on a firing free on its footprint gives its shoot, and a scene depicts a plan if it is a shoot up to reindexing and equivalent tests. This layer proves that the invoice of a depicting scene reads the length of the plan, the counterpart of the manuscript's projected observation, and that a scene determines the zone it shows. Fix an eye ω and a mode v in 5.13, 5.16 and 5.17.

### 5.13 Footprints and stitched firings

(a) print(i, s) is the image of a hyperfinite set s of keys under ren(i, 0). Prove: it is monotone in s, and its keys have stores in range(i); root(g ⊔ h) = root(g) ∪ root(h); root({⟨s, d, x⟩}) = support(x); support(plug(i)x) ⊆ print(i, support x); and root(plug(i) ▷ g) ⊆ print(i, root g).

(b) Prove that a firing free on s is free on every t ⊆ s. inside(p, i) = ★inner(p, i, 0) and outside(p, i) = ★outer(p, i, 0); prove that they are admissible when p is, and that if p is free on s, outside(p, i) is free on print(i, s).

(c) stitch(i, j, p, q) = join(range i, outside(p, i), outside(q, j)) (3.8(a)). Prove that if p is free on s, q is free on t and the sockets i, j are apart (GlobalAndLocalRegistersPartII §1.2(b)), the stitch is free on print(i, s) ∪ print(j, t).

Route (T1).
- (a) plug(i) moves each key k to ren(i, 0)k (GlobalAndLocalRegistersPartII §1.2(b)); roots are unions of supports.
- (b) inside = cross(p, id, i, 0) and outside = cross(p, i, id, 0) (3.7(b)). Free: lift inside(q, i), which is admissible, to f with pre(p, f) = inside(q, i) on s; then pre(outside(p, i), f)(ren(i, 0)k) = p(k)∘f = q(ren(i, 0)k) for k ∈ s.
- (c) 3.8(a): the keys of print(i, s) have stores in range(i), and those of print(j, t) in range(j), which is disjoint from range(i).

*Needs:* §§2.4, 3.7 and 3.8; the sections of GlobalAndLocalRegistersPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Roots.lean (printFoot, printFoot_mem, printFoot_mono, printFoot_range, root_sup, root_see, support_plug, root_plug, Free.down, inside, outside, Ok.inside, Ok.outside, Free.outside, stitch, Free.stitch).

*Status:* definitions; T1.

**Checks.**

- *The identity socket.* print(id, s) = s, and inside(p, id) = outside(p, id) = p, every store being in the range of the identity; (b) then says only that p is free on s.
- *Why the sockets are apart.* For i = j, every key of print(i, t) has its store in range(i), where the stitch takes the values of outside(p, i); so the stitch is outside(p, i) on print(i, s) ∪ print(i, t), and freeness on print(i, t) would ask p, not q, to lift the admissible firings there.

### 5.14 Molds

Let F be a frame, v a mode and a, b shapes.

(a) A *mold* m of a at v is a block m.block = (c, s, t) (SimultaneousFeasibilityOfPrices §1.4(a)) over the symbols of the token catalog at the ports of v, with an output m.out : Ω_c → Label(a). map(m, f) = (block, f̄∘out); pair(m, n) = (block_m ⊔ block_n, the output whose label is (out_m(ω₁), out_n(ω₂)) componentwise); stamp(m, T) adds T∘out to the test; ker(m, f) = stamp(m, ex(hurdle v, f̄)); lock(m) is the block of stamp(m, ex(hurdle v, id)). m ~ n if some reindexing (α, β) of contexts (SimultaneousFeasibilityOfPrices §1.3(a)) has the starts of m equal to those of n along α, test_m ≈ test_n∘β and out_m = out_n∘β. Prove that ~ is reflexive and transitive, gives Same blocks (SimultaneousFeasibilityOfPrices §2.9(b)), and is kept by map, stamp, ker, lock and pair.

(b) printOut(v) : Amp(port a) → Label(a) is the first component at the cold mode and the second at a place. Prove printOut(wire(f)u) = f̄(printOut u) and ping(eye a, 0, v) = ex(hurdle v, printOut(v)).

(c) For a variable X, an assignment p, a guard g and x ∈ X(port a): mold(p, v, g, x) = ((c_X, s_X, panel(p, v, g)∘code_X), printOut(v)∘render(p)(x)∘code_X). Prove: mold(g, route(f)x) = map(mold(g, x), f); mold(g ∪ {⟨eye b, 0, route(f)x⟩}, x) ~ ker(mold(g, x), f); and the block of mold(g ∪ {⟨eye a, 0, x⟩}, x) is Same as lock(mold(g, x)).

(d) Prove: for sockets i and j with disjoint ranges, assignments p of X and q of Y, and r = join(range i, outer(p, i, 0), outer(q, j, 0)) (3.8(a), before transfer), the mold under r at v of the guard post(i, 0) ▷ g ∪ post(j, 0) ▷ h and the expression route(inl)(post(i, 0)x) + route(inr)(post(j, 0)y) is ~ pair(mold(p, v, g, x), mold(q, v, h, y)).

Route (T1).
- (a) Compose reindexings (SimultaneousFeasibilityOfPrices §2.9(a)); ≈ is kept by sums and pull-backs.
- (b) 1.1(c): ping(eye a, 0, cold) = ex(1, first component) and ping(eye a, 0, hot i) = ex(D, second component).
- (c) The map identity follows from 1.2(b) and (b). Put o = printOut(v)∘render(p)(x)∘code_X. For c = ⟨eye b, 0, route(f)x⟩, 1.2(b) and (b) give probe(p, v, c)∘code_X = ex(hurdle(v), f̄∘o). By 1.2(c), panel(p, v, g ∪ {c})∘code_X ≈ panel(p, v, g)∘code_X + ex(hurdle(v), f̄∘o), the test of ker(mold(p, v, g, x), f); contexts, starts and output coincide. For lock take b = a and f = id, as route(id) = id.
- (d) inner(r, i, 0) = pre(p, fst) and inner(r, j, 0) = pre(q, snd), the stores in range(j) lying off range(i); 1.2(c) for the test; printOut(wire(inl)u + wire(inr)u′) = (printOut u, printOut u′) componentwise.

*Needs:* §§1.1, 1.2 and 3.8; GlobalAndLocalRegisters §3.10; SimultaneousFeasibilityOfPrices §§1.3, 1.4 and 2.9; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Mold.lean (Mold, Mold.map, Mold.pair, Mold.stamp, Mold.ker, Mold.lock, Mold.Same, Same.refl, Same.block, Same.trans, Same.map, Same.stamp, Same.ker, Same.lock, Same.pair, printOut, printOut_wire, ping_eye, Assign.mold, mold_map, mold_ker, mold_lock) and FG/MoldPair.lean (mold_pair).

*Status:* definitions; T1.

**Checks.**

- *ker by the zero map.* ker(m, 0) stamps the exact read of a constant map, which is ≤ every test, so test_m + ex(hurdle v, constant)∘out ≈ test_m and ker(m, 0) ~ m along the identity reindexing.
- *lock is ker by the identity.* lock(m) = the block of ker(m, id); so (c) for f = id is the lock clause.
- *printOut picks the channel of the mode.* For the naming of ℤ/2 by ℤ of GlobalAndLocalRegisters §3.10 (Checks), amp(id, cast)(n) = (cast n, cast n) and printOut gives cast n at both modes; for the coefficient (0, cast) the cold printOut is 0 and the hot one is cast n.

### 5.15 Scenes and depictions

(a) The *invoice* of a mold m is the reader w ↦ cost_table(w)(v, lock m) − cost_table(w)(v, block m) (SimultaneousFeasibilityOfPrices §1.4(a); GlobalAndLocalRegisters §1.3(a)). A *scene* of a register a at v is an internal mold (★ of the molds of a at v); map, ker, pair, ~ and the invoice are taken by transfer. For a firing p, rawShoot(p, v, g, u) = ★mold(p, v, g, u).

(b) For a plan E: foot(E) = root(E.g) ∪ support(E.x), which fits; shoot(E, p, v) = rawShoot(p, v, E.g, E.x). A scene m *depicts* E at ω if some bed x has a firing p free on foot(E) at (ω, v) with shoot(E, p, v) ~ m.

(c) Prove: shoot(E, p, v) depicts E when p is free on foot(E); if m depicts E and m ~ n, then n depicts E; if m depicts E, then map(m, f) depicts map(E, f) and ker(m, f) depicts ker(E, f); and if m depicts E and n depicts F, then pair(m, n) depicts pair(E, F).

Route (T1).
- (b) foot(E) fits: root(E.g) fits (2.4(a)) and the support of a good expression fits; unions of fitting sets fit (GlobalAndLocalRegistersPartII §1.3(c)).
- (c) map: support(patch(f)x) ⊆ support(x), so foot(map E) ⊆ foot(E); 5.13(b) and 5.14(c). ker: root(E.g ⊔ {⟨seeAll b, 0, patch(f)E.x⟩}) ∪ support(E.x) ⊆ foot(E) (5.13(a)) and 5.14(c). pair: the stitch of the two firings along the apart sockets L, R (GlobalAndLocalRegistersPartII §2.5(b)) is free on print(L, foot E) ∪ print(R, foot F) (5.13(c)), which contains foot(pair(E, F)) by 5.13(a); then 5.14(d).

*Needs:* §§1.2, 2.3, 2.4, 2.5, 4.11, 5.13 and 5.14; GlobalAndLocalRegisters §1.3; SimultaneousFeasibilityOfPrices §1.4; the sections of GlobalAndLocalRegistersPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Picture.lean (Mold.invoice, scenes, Scene, Scene.map, Scene.ker, Scene.pair, Scene.Same, Scene.invoice, rawShoot, Plan.foot, Plan.fits_foot, Plan.shoot, Depicts, Depicts.shoot, Depicts.same, Depicts.map, Depicts.ker, Depicts.pair).

*Status:* definitions; T1.

**Checks.**

- *The plan nil.* foot(nil) = ∅, and the rack on ∅ is free on ∅ (2.5(a)); its shoot is the scene with the empty context, the test 0 and the output 0, which depicts nil.
- *Depiction forgets the firing.* Two firings free on foot(E) give two shoots of E; both depict E, and nothing asks them to be ~ each other: 5.16(a) shows that their invoices read the same length.

### 5.16 A scene reads a length and determines its zone

(a) Prove that if m depicts E, the invoice of m reads length_ω(v, E) (4.12(b)).

(b) m *shows* a zone U of the model of single(ω, v) if m depicts some E with zone(E) = U; this is the counterpart of the manuscript's projected observation (OAI26TSF, Definition 10.18, p. 282). Prove: the zones of depicted plans are shown; if m shows U, its invoice reads dim U; if m shows U and W, then dim U = dim W; showing passes along ~; and if m shows U and n shows V, then map(m, f) shows the image of U, ker(m, f) shows ker(U, f), pair(m, n) shows U × V, and, for n of the same register, map(pair(m, n), add) shows U ⊔ V.

(c) *A scene determines its zone.* Prove that if m shows U and W, then U = W.

Route (T1).
- (a) Let p be free on foot(E) with shoot ~ m. Tables are invariant (Blanket, SimultaneousFeasibilityOfPrices §1.7(b)), so the costs of Same blocks agree (SimultaneousFeasibilityOfPrices §2.9(b)). By 5.14(c), lock(m) is Same as the block of mold(p, v, lockup E, E.x), and block(m) as that of mold(p, v, E.g, E.x); these blocks are the plays of panel(p, lockup E) and panel(p, E.g) (GlobalAndLocalRegistersPartIII §3.9(b)), so the invoice is reader(panel(p, lockup E)) − reader(panel(p, E.g)), the plays of 0 cancelling (GlobalAndLocalRegistersPartIII §4.14(a)). foot(E) contains root(lockup E) and root(E.g), so these readers read charge(lockup E) and charge(E.g) (2.5(c); GlobalAndLocalRegistersPartIII §4.14(b)); subtract (GlobalAndLocalRegistersPartIII §1.1(c)).
- (b) A reader reads only its score (GlobalAndLocalRegistersPartIII §1.1(c)); the rest by 5.15(c) and 4.11(c).
- (c) map(pair(m, m), add) shows U ⊔ W and W ⊔ W = W, so dim(U ⊔ W) = dim W by (b), and leak(U, W) = dim(U ⊔ W) − dim W = 0 (HyperfiniteLengthCategoriesPartIII §2.7(d)), so U ≤ W (HyperfiniteLengthCategoriesPartIII §2.7(a)); symmetrically W ≤ U.

*Needs:* §§2.5, 4.11, 4.12, 5.14 and 5.15; SimultaneousFeasibilityOfPrices §§1.7 and 2.9; the sections of GlobalAndLocalRegistersPartIII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Unique.lean (Depicts.reads, Slice, Shows, Depicts.shows, Shows.reads, Shows.dim_eq, Shows.same, Shows.image, Shows.ker, Shows.prod, Shows.sup, Shows.eq).

*Status:* definitions; T1.

**Checks.**

- *Equal lengths do not identify zones; the sum does.* In the length category of the subspaces of K² with the dimension (HyperfiniteLengthCategoriesPartIII §2.22(c)), two distinct lines U and W have dim U = dim W = 1, while dim(U ⊔ W) = 2 ≠ 1 = dim(W ⊔ W). The route of (c) compares exactly these two sums, which a scene showing both U and W would show with one dimension by (b).
- *A scene of nil.* The scene of the first Check of 5.15 has the invoice w ↦ cost(v, lock) − cost(v, block) with both blocks on the empty context; it reads length_ω(v, nil) = dim ⊥ = 0.

### 5.17 Sparks

For a key j and a mode v, spark(v, j) is the assignment of temper(v, j) equal to the identity at j and 0 elsewhere, and coal(v, j) = ★spark(v, j).

(a) Prove: if j is open, coal(v, j) is free on {j} at every (ω, v); an expression x with ★(x is a single term at j) has support ⊆ {j}, and is good if j is open.

(b) Prove: if j is open, g and k are admissible with root(g), root(k) ⊆ {j}, and internally panel(spark, v, k)∘code ≤ panel(spark, v, g)∘code, with code the coding of temper(v, j), then K_o(g, k) (GlobalAndLocalRegistersPartII §2.6(a)) at every precision o for the motor of single(ω, v).

Route (T1).
- (a) fuel(v, j) is flat (2.4(a)), so its identity is admissible; other open keys go to the zero link. Lifts: f = send(q, v, j) has pre(coal, f)(j) = f. {j} is light with an open key.
- (b) charge(g ⊔ k) and charge(g) are the prices of panel(coal, g ⊔ k) and panel(coal, g) (2.5(c)); reveals + panel(g ∪ k)∘code ≈ reveals + panel(g)∘code + panel(k)∘code ≤ reveals + panel(g)∘code, so the records compare (GlobalAndLocalRegistersPartIII §2.6(c)); subtracting gross(0), charge(g ⊔ k) ≤ charge(g), which gives K_o(g, k) (GlobalAndLocalRegistersPartII §2.6(a)).

*Needs:* §§1.2, 2.4, 2.5 and 3.10; the sections of GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Spark.lean (spark, spark_self, coal, free_coal, single_support, good_single, sparks, sparks_knows).

*Status:* definitions; T1.

**Checks.**

- *Subguards are known.* For k ⊆ g, panel(spark, v, k) ≤ panel(spark, v, g) (1.2(c)), so (b) gives K_o(g, k), in accordance with the rule "h ⊆ g gives K_o(g, h)" of GlobalAndLocalRegistersPartII §2.6(a).
- *The empty guard.* For k = ∅ the hypothesis reads 0 ≤ panel(spark, v, g)∘code, true, and K_o(g, ∅) holds for every admissible g.

### Examples

The identity socket (5.13); ker by the zero map and the two channels of printOut (5.14); the scene of nil (5.15, 5.16); two lines of equal dimension (5.16); subguards (5.17).

### Dependencies

5.13 needs 2.4, 3.7, 3.8 and GlobalAndLocalRegistersPartII §1.2. 5.14 needs 1.1, 1.2, 3.8, GlobalAndLocalRegisters §3.10 (for the third Check), SimultaneousFeasibilityOfPrices §§1.3, 1.4 and 2.9, GlobalAndLocalRegistersPartII §1.1 and GlobalAndLocalRegistersPartIII §3.9. 5.15 needs 1.2, 2.3, 2.4, 2.5, 4.11, 5.13, 5.14, GlobalAndLocalRegisters §1.3, SimultaneousFeasibilityOfPrices §1.4 and GlobalAndLocalRegistersPartII §§1.3 and 2.5. 5.16 needs 2.5, 4.11, 4.12, 5.14, 5.15, SimultaneousFeasibilityOfPrices §§1.7 and 2.9, GlobalAndLocalRegistersPartIII §§1.1, 3.9 and 4.14 and HyperfiniteLengthCategoriesPartIII §2.7; its first Check uses HyperfiniteLengthCategoriesPartIII §2.22. 5.17 needs 1.2, 2.4, 2.5, 3.10, GlobalAndLocalRegistersPartII §2.6 and GlobalAndLocalRegistersPartIII §2.6.

## Layer 6: batches and smelting

A batch is an internal bundle of the token catalog on a register; with a naming it gives one key, its slot, and a plan, its raw plan, whose expression outputs the label through the naming. This layer depicts the raw, glazed and lost plans by glasses, depicts every plan at the cold mode by the batch of its footprint, and smelts a batch with a command: the zone a valid command cuts out of the raw plan at a place, with its three rules.

### 6.18 Glasses and batches; raw and glazed plans

(a) For a bundle x of the token catalog on a shape a, a naming r of a and a mode v: glass(x, v, T) is the mold ((x.ctx, 0, T), id) for a test T on Label(a) at the ports of v. slot(x, r) is the key with tag (a, x, r), time 0 and store (the owner with time, level and nonce 0 and handle 0; local name 0), 0 being the natural number in Fund (GlobalAndLocalRegistersPartII §1.1(a)). rod(x, r) ∈ X(port a) is the single term at slot(x, r) with coefficient (id, cast_r); cord(x, r) ∈ X((a, r)) is the single term with coefficient (id, id); line(x, r, t, d) = {⟨t, d, cord⟩} for a command t for r. hear(x, r, v, g) = panel(spark(v, slot), v, g)∘code_r. Prove: printOut(v)(render(spark)(rod)(code_r u)) = u; hear(∅) = 0; hear(g ∪ h) ≈ hear(g) + hear(h); hear({⟨eye a, d, rod⟩}) = ex(hurdle(v) + δ_v(d), id); at a place i, hear(line(x, r, t, d)) = melted(r, t, i, d) = (t(i) shifted by D + d)∘code_r; and if hear(g) ≈ T, then mold(spark, v, g, rod) ~ glass(x, v, T).

(b) For the input z, a *batch* on a register a is an internal bundle of the token catalog on a (GlobalAndLocalRegisters §3.9(c), whose Ore(a) holds the bundles of the catalog itself). scene(x, v) = ★glass(x, v, 0); for an internal naming r of a, slot and rod are taken by transfer, with support(rod) ⊆ {slot}. x *sings* for r if slot(x, r) is open, that is, its tag is a source (2.3(b)). For x singing for r: rawPlan(x, r) = (⊥, rod(x, r)), a plan; glazed(x, g) = plus(rawPlan, g) for admissible g (GlobalAndLocalRegistersPartII §4.12(d)), with guard g; both are legal.

(c) Prove: if x sings for r, E.g = g, E.x = rod, root(g) ⊆ {slot} and ★(m = glass(x, v, T) for some T ≈ hear(x, r, v, g)), then m depicts E; scene(x, v) depicts rawPlan(x, r); and for a tick d, after(x, v, d) = ★glass(x, v, ex(hurdle(v) − δ_v(d), id)) depicts lost(rawPlan, d).

Route (T1).
- (a) render(spark)(rod) = n ↦ (cast n, cast n), and cast∘code = id. hear of the eye: 1.1(b) and 5.14(b). line: the second component of render(spark)(cord) is the identity of N_r. The mold: temper(v, slot) has the context x.ctx and the starts δ_v(0) = 0.
- (c) coal(v, slot) is free on {slot} ⊇ foot(E) (5.17(a)), and its shoot is ~ m by (a). Raw: hear(∅) = 0. Lost: lost(rawPlan, d) = ({⟨seeAll a, −d, rod⟩}, rod) (GlobalAndLocalRegistersPartII §5.15(b)), whose hear is ex(hurdle + δ_v(−d), id).

*Needs:* §§1.1, 1.2, 2.3, 4.11, 5.14, 5.15 and 5.17; GlobalAndLocalRegisters §§3.9 and 3.10; the sections of GlobalAndLocalRegistersPartII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Batch.lean (Kiln.glass, Kiln.slot, Kiln.rod, Kiln.cord, Kiln.line, render_rod, Kiln.hear, hear_empty, hear_union, hear_eye, Kiln.melted, hear_line, hear_mold, batches, Batch, Batch.scene, Batch.slot, Batch.rod, footprint, Sings, rawPlan, glazed, glazed_g, depicts_single, depicts_raw, after, depicts_lost).

*Status:* definitions; T1.

**Checks.**

- *A naming whose code is not additive.* For the naming of ℤ/2 by ℤ of GlobalAndLocalRegisters §3.10 (Checks), render(spark)(rod)(code u) = (cast(code u), cast(code u)) = (u, u), so printOut returns u at both modes, although code(1 + 1) = 0 ≠ 2 = code(1) + code(1).
- *The cold mode forgets the delay.* hear({⟨eye a, d, rod⟩}) = ex(1, id) at the cold mode for every d, so after(x, cold, d) = glass(x, cold, ex(1, id)) for every tick d; at a place it is ex(D − d, id), which depends on d.
- *Glazing by the empty guard.* glazed(x, ⊥) = plus(rawPlan, ⊥) = rawPlan, and (c) for g = ⊥ asks T ≈ hear(∅) = 0, which glass(x, v, 0) = scene(x, v) satisfies: the depiction of the raw plan is the case g = ⊥ of the first clause.

### 6.19 Parcels; the cold depiction of every plan

(a) For a finite set s of keys with a fixed enumeration j_1, …, j_n: src(s) = Π_k shape(tag j_k); load(s) = Π_k lot(tag j_k), a bundle on src(s); view(s) is the reindexing of the context of Π_k temper(cold, j_k) onto load(s).ctx (SimultaneousFeasibilityOfPrices §2.9(a)); select(s, j) ∈ Hom(src s, shape(tag j)) is the k-th projection if j = j_k, and 0 otherwise; dataMap(s)(x) = Σ_j x(j)₁∘select(s, j) for x ∈ X(t), where x(j)₁ is the first component of the coefficient; and for a guard g enumerated as c_1, …, c_m, testMap(s, g) = (dataMap(s)(expr c_l))_l ∈ Hom(src s, Π_l shape(target c_l)). Let racked be the reference assignment of Π_k temper(cold, j_k) (2.5(a)). Prove: the first component of render(racked)(x)(code u) is the image of the label view(u) under dataMap(s)(x), applied to each component; panel(racked, cold, g)∘code ≈ ex(1, u ↦ the image of view(u) under testMap(s, g)); and mold(racked, cold, g, x) ~ map(ker(glass(load s, cold, 0), testMap(s, g)), dataMap(s)(x)) for x ∈ X(port a).

(b) For the input z: the stage of a batch x is ★x.ctx (GlobalAndLocalRegistersPartIII §1.2), and x is *ready* if its stage is sound. For a plan E of a: input(E) = ★src(foot E) and query(E) = ★Π_l shape(target c_l), over the claims of E.g, are registers; load(E) = ★load(foot E) is a batch on input(E); the query map probe(E) = ★testMap(foot E, E.g) ∈ Map(input E, query E); read(E) = ★dataMap(foot E)(E.x) ∈ Map(input E, a); all are legal. Prove that load(E) is ready, and that for every eye ω, map(ker(scene(load E, cold), probe E), read E) depicts E at the cold mode.

Route (T1).
- (a) The cold ping reads the first component at depth 1 (1.1(b)); racked sends j_k to the k-th evaluation and the other keys to 0, and cast∘code = id, so the label identity holds by induction on x. panel∘code = Σ_l ex(1, e_l), with e_l the image of the label under dataMap(s)(expr c_l), and Σ_l ex(1, e_l) ≈ ex(1, (e_l)_l), a tuple being determined by its coordinates. The mold: reindex by view, the starts being 0 on both sides as δ_cold = 0; ker stamps ex(1, testMap) since hurdle(cold) = 1.
- (b) Registers: products over small index types of registers (GlobalAndLocalRegisters §3.7(a)), namely of the shapes of the tags of the open keys of foot(E) and of the targets of the safe claims of E.g. Ready: rack(cold, foot E) is admissible (2.5(a)), so its room has a sound stage, and the stage of load(E) is a reindexing of it, hence a projection, and sound (GlobalAndLocalRegistersPartIII §2.8(a)–(b)). Depiction: rack(cold, foot E) is free on foot(E) for every ω, and its shoot is the transfer of (a).

*Needs:* §§1.1, 1.2, 2.5, 4.11, 5.14, 5.15 and 6.18; GlobalAndLocalRegisters §3.7; SimultaneousFeasibilityOfPrices §2.9; the sections of GlobalAndLocalRegistersPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Parcel.lean (Parcel.src, Parcel.load, Parcel.view, Parcel.select, Parcel.dataMap, Parcel.take, Parcel.label, Parcel.testSrc, Parcel.testMap, Parcel.event, Parcel.result, Parcel.ties, Parcel.represent) and FG/Split.lean (Batch.stage, Batch.Ready, Plan.legal_foot, Plan.srcRaw, Plan.testRaw, active_src, active_test, Plan.input, Plan.query, Plan.load, Plan.probe, Plan.read, the legality lemmas, ready_load, Plan.depicts).

*Status:* definitions; T1.

**Checks.**

- *The empty footprint.* For E = nil, foot(nil) = ∅ and E.g = ∅: input(nil) and query(nil) are the empty product, load(nil) the empty bundle, probe(nil) = 0 and read(nil) = 0. The kernel by a map into the empty product stamps the exact read of a constant, ≈ 0, so the scene of (b) is ~ glass(∅, cold, 0) with output 0, which depicts nil (first Check of 5.15).
- *Coordinates determine a tuple.* For m = 2 claims with e₁ = e₂ = e, Σ_l ex(1, e_l) = ex(1, e) + ex(1, e) ≈ ex(1, (e, e)) ≈ ex(1, e): the diagonal map is a function of e and conversely; for m = 0 both sides are ≈ 0.

### 6.20 Smelting

Fix a batch x on a register a, an internal naming r of a with x singing for r, an eye ω and a place i.

(a) Prove: for a lab L, a plan E and admissible g, k with K_o(lockup E, g) at every precision o for the motor of L, zone_L(plus(E, g ⊔ k)) = zone_L(plus(E, g)) ⊓ zone_L(plus(E, k)); and for a tick d, zone_L(plus(E, shift(g, −d))) = pull(zone_L(E), res d, zone_L(plus(E, g))).

(b) medium(r) = ★(a, r), a target; cord(x, r) is taken by transfer; for an internal command t for r, heat(t) = ★t ∈ Sen(medium r) and line(x, t) = {⟨heat(t), 0, cord⟩}, with root ⊆ {slot}. Prove: for valid t, line(x, t) is admissible, and smelt(x, t) = glazed(x, line(x, t)) = (line(x, t), rod(x, r)) is a plan, legal; and charm(x, t, i) = ★glass(x, hot i, melted(r, t, i, 0)) depicts smelt(x, t) at hot(i).

(c) Prove: for valid t, K_o(lockup(rawPlan), line(x, t)) at every precision o for the motor of single(ω, hot i). The local zone molten(x, t, i) = zone_single(ω, hot i)(smelt(x, t)) satisfies: molten(t) ≤ zone(rawPlan); molten(t + u) = molten(t) ⊓ molten(u) for valid u; and molten(wait(t, d)) = pull(zone(rawPlan), res d, molten(t)) for a tick d.

Route (T1).
- (a) An element of zone(plus(E, g ⊔ k)) at o is the point of plug(σ)E.x for a ready socket σ with plug(σ) ▷ (E.g ⊔ g ⊔ k) silent (GlobalAndLocalRegistersPartII §5.14, Rules), and silence of a union is silence of its parts (GlobalAndLocalRegistersPartII §3.9(c)): this gives ⊆. Conversely, an element of both has such a σ for plus(E, k); plug(σ) plays (GlobalAndLocalRegistersPartII §3.9(b)), so by locked tests (GlobalAndLocalRegistersPartII §4.12(d), with full(E, seeAll) = lockup E) membership in zone(plus(E, g)) makes plug(σ) ▷ g silent. Roll: zone(plus(E, ·)) ≤ zone(E), and for p in zone(E) the roll of p by res d lies in zone(plus(E, g)) if and only if p lies in zone(plus(E, shift(g, −d))) (GlobalAndLocalRegistersPartII §5.16).
- (b) heat(t) is sensed (medium(r) has the register a as shape, and t is valid); the offset is 0; cord is good (5.17(a)); depiction by 6.18(a) and 6.18(c).
- (c) Knowledge: 5.17(b) with j = slot, g = lockup(rawPlan) = {⟨seeAll a, 0, rod⟩} and k = line(x, t). Here hear(line) = (t(i) shifted by D)∘code_r and hear(lockup) = ex(D, id) (6.18(a)); t(i) is bounded by 0, so t(i) shifted by D is bounded by D, and code_r is a function of the label, so the pull-back is ≤ ex(D, id) (Conventions). The molten zone lies in the zone of the raw plan by GlobalAndLocalRegistersPartII §5.16. Sum: melted(t + u) = melted(t) + melted(u) ≈ hear(line t ∪ line u), so charm(t + u) depicts both smelt(t + u) and plus(rawPlan, line t ⊔ line u) (6.18(c)), whose zones are therefore equal (5.16(c)); then (a). Wait: wait(t, d)(i) is t(i) shifted by −d, so melted(wait(t, d), i, 0) = melted(t, i, −d), the hear of shift(line t, −d); the same argument with the second rule of (a).

*Needs:* §§2.3, 4.11, 4.12, 5.16, 5.17 and 6.18; GlobalAndLocalRegisters §3.10; the sections of GlobalAndLocalRegistersPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section.

Locators: OAI26lib FG/Smelt.lean (plus_inf, plus_pre, Batch.medium, Batch.cord, Batch.heat, Batch.line, cord_foot, line_foot, line_ok, smelt, charm, depicts_smelt, lock, molten, molten_le, molten_add, molten_pre).

*Status:* definitions; T1.

**Checks.**

- *The zero command smelts nothing.* For t = 0, the claim test of line(x, 0) at hot(i) is the shift of the empty test, 0, so the charge at hot(i) of line(x, 0) is price(0) = 0. By (c) at t = 0, K_⊤(lockup(rawPlan), line(x, 0)), so dim molten(0) = dim zone(rawPlan) − 0 (GlobalAndLocalRegistersPartII §4.12(d)), and molten(0) ≤ zone(rawPlan) gives molten(0) = zone(rawPlan) (HyperfiniteLengthCategoriesPartIII §2.7(b)). The sum rule at u = 0 then reads molten(t) = molten(t) ⊓ zone(rawPlan), consistent with the first rule.
- *Waiting for the tick 0.* wait(t, 0) = t and pull(U, 0, V) = U ⊓ V, so the third rule at d = 0 reads molten(t) = zone(rawPlan) ⊓ molten(t), again the first rule.
- *The cold mode is excluded.* At the cold mode the claim test of line(x, t) is ex(1, first component of the rendering) whatever t is, so a smelt at the cold mode would not see the command; the molten zone is a zone of the model of a hot mode only.

### Examples

A naming whose code is not additive, and the cold mode forgetting the delay (6.18); the empty footprint (6.19); the zero command and the tick 0 (6.20).

### Dependencies

6.18 needs 1.1, 1.2, 2.3, 4.11, 5.14, 5.15, 5.17, GlobalAndLocalRegisters §§3.9 and 3.10 and GlobalAndLocalRegistersPartII §§1.1, 4.12 and 5.15. 6.19 needs 1.1, 1.2, 2.5, 4.11, 5.14, 5.15, 6.18, GlobalAndLocalRegisters §3.7, SimultaneousFeasibilityOfPrices §2.9 and GlobalAndLocalRegistersPartIII §§1.2 and 2.8. 6.20 needs 2.3, 4.11, 4.12, 5.16, 5.17, 6.18, GlobalAndLocalRegisters §3.10 and GlobalAndLocalRegistersPartII §§3.9, 4.12, 5.14 and 5.16; its first Check uses HyperfiniteLengthCategoriesPartIII §2.7.

## Relation to the manuscript

The manuscript (OAI26TSF, Section 10.2.3, pp. 283–286) states the triangular inequality and substitution into an additive test ("The effect of deleting an input" and "Substitution into an additive test", p. 283), closure of admissible maps under composition and addition (the identity arrow and the addition of arrows, p. 284), and the realisation of positive primitive formulas (p. 284; Definition 10.21, p. 285; "Graphs and substitutions", p. 286), building the local categories from variables on bars and the global one from native active wire variables observed at depth one on [0, 1]; in Section 10.2.2 it states Definition 10.18 (a projected observation, whose length is |x| + Q(A(0, y)) − Q(A(x, y))) and Definition 10.19 (reduction on a bar), both on p. 282, and its Theorem 10.14 (p. 280) is the statement whose counterpart in the collection the family restates. The differences:

1. The manuscript derives its rules from four laws of a test value with convexity and homogeneity (Section 10.2.1, pp. 278–279); here a guard is priced by its panel on a free firing (2.5) and the market laws are proved from the inequalities of GlobalAndLocalRegistersPartIII §4.16, with no convexity.
2. The manuscript has one local category at each retained place and one global category; here every lab has a market, and the hot lab integrates over the places with their weights (3.9–4.12).
3. The global observations at depth one correspond to the cold mode, which reads the label component at depth 1 and ignores the sensor and the offset (1.1(b)); a hot reading is a command shifted by the depth of the frame.
4. The length of Definition 10.18 becomes cost(E.g ⊔ {⟨seeAll, 0, E.x⟩}) − cost(E.g), read by the invoice of any depicting scene (5.16(a)), and a scene determines its zone (5.16(c)).
5. The manuscript's shears are invertible arrows preserving test values; here the shear law is an inequality for any two sockets (3.7(c)).
6. Definition 10.19 reduces a token by the identity on native labels; here the raw plan of a batch outputs its label through the decoding of the naming, and smelting adds one command claim on the naming channel (6.18, 6.20).

## Downstream consumers

- GlobalAndLocalRegistersPartV, the kiln, constructs a delivery of the class of GlobalAndLocalRegisters from the models of the cold and the hot lab. It uses 1.1(b) (the hurdle), 2.3(b) (the stock and its open keys), 3.9 and 3.10 (the cloud, labs, and the market and the motor of the cold and the hot lab), 4.11(a)–(c) (plans, every zone the zone of a plan, the zone rules), 4.12 and 4.12(d) (lengths, the local-to-ambient comparison and the integral of local lengths), 5.15 and 5.16(b)–(c) (scenes, showing, a scene determines its zone), 6.18(a)–(c) (glasses, singing, the depictions of raw and lost plans), 6.19 and 6.19(b) (load, probe, read, readiness and the cold depiction) and 6.20(b)–(c) (smelting and the molten zone with its rules).
- GlobalAndLocalRegistersPartII names 3.6(c), 3.7(c), 3.8(b) and 3.10(b) as the instance of its market laws, in a comparison; GlobalAndLocalRegisters and GlobalAndLocalRegistersPartIII name 3.10(b)–(c) in their scopes.
- Through GlobalAndLocalRegistersPartV and the delivery, the three results named in the overview use this roadmap; the collection's formal assemblies of those results are the files EllipticRank/FQ/Kiln/Pane.lean, EllipticRank/FQ/Finish.lean, EllipticRank/Ambient/Perform.lean, EllipticRank/Production.lean and EllipticRank/Main.lean of OAI26lib.

## Scope and ownership

This roadmap owns: the alphabet of a frame, its readings ping with their shift, monotonicity, validity and wire laws, seeds and tempers (1.1); assignments, rendering, claim tests and panels with their calculus up to ≈ (1.2); the stock and the layout of an input (2.3); gap, bar, fuels, roots, firings, admissible and free firings (2.4); rooms, racks, the charge of a guard with its invoice, the free maximum and the comparison of charges (2.5); the move, shear, triangle and separation laws of the charge (3.6–3.8); the cloud, methods, labs, costs and bills (3.9); the close law, the market and the motor of every lab, and their general form for jointly legal families of markets averaged by measures of moderate mass (3.10); plans with their ten operations and their zones in every lab (4.11); lockups, length readers, lengths, their integration over the modes and the local-to-ambient comparison (4.12); footprints, inside, outside and stitched firings (5.13); molds with map, pair, stamp, ker, lock and ~, printOut and the mold of a guard (5.14); scenes, shoots and depictions (5.15); showing, the reading of lengths by invoices and the uniqueness of the shown zone (5.16); sparks and coals with the knowledge they give (5.17); glasses, slots, rods, cords, lines, hear, batches, raw and glazed plans with their depictions (6.18); parcels, the stage and readiness of a batch, input, query, load, the query map and read of a plan, and the cold depiction of every plan (6.19); and smelting with the molten zone and its three rules (6.20).

Left to named roadmaps:

- the delivery class is GlobalAndLocalRegisters' (its §5.15); the construction of a delivery is not treated here, and Downstream consumers above names the roadmap that makes it;
- the definitions of markets, layouts and motors with the laws (1)–(11), cards, full and plus, locked tests, image, cut, product and stack, the model of a motor with its Rules, ticks, move, kernel, push, pull and the rolls are GlobalAndLocalRegistersPartII's (its §§2.4, 4.10–4.13 and 5.14–5.16); this roadmap constructs instances of the first three and applies the rest;
- reads, scores and blends, stages, records, projections and marginals, variables, beds, links, admissible links, flat beds, tests on beds, prices, shifts, deleting an input and substitution are GlobalAndLocalRegistersPartIII's (its §§1.1, 1.2, 2.6, 2.8, 3.9, 3.11–3.13 and 4.14–4.16); this roadmap applies them;
- inputs, registers, the register signature, bundles, namings, commands and their validity are GlobalAndLocalRegisters'; internal types, transfer and legality HyperfiniteLengthCategories'; scales, residue fields, small types, measures and residue integrals HyperfiniteLengthCategoriesPartII's; length categories, zones, leakage and hyperfinite products HyperfiniteLengthCategoriesPartIII's; readers, observers, the master oracle and blends HyperfiniteLengthCategoriesPartV's; shapes, contexts, clocks, reindexings, blocks, bundles, palettes, Blanket and Same blocks SimultaneousFeasibilityOfPrices'; reads, tests and ≤ PressureLawsAndTaggedPackets'; the calculus of ≤ and additive tests PressureLawsAndTaggedPacketsPartIV's; rolling actions RestrictionSpacesOfStations'. This roadmap cites them at the sections named above.

Already in the library and cited, not restated: Mathlib's finitely supported dependent functions with their sums and induction principle, additive homomorphisms with their products, and the linear maps proj and pi, named under Exact supplier contracts below.

Compared, not used in any route: EntropyAndSourceCoding (its Conventions and §1.1) and ProbabilisticAndMetricNumberTheory §5.1a, compared in 3.10; and OAI26TSF, compared in 5.16 and in "Relation to the manuscript" above. This roadmap does not treat probability, the manuscript's abelian categories or its formulas and models.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Data/DFinsupp/Defs.lean`: `DFinsupp` (the expressions of an alphabet are finitely supported), `DFinsupp.single`, `DFinsupp.induction` (1.2(b)).
- `Mathlib/Data/DFinsupp/BigOperators.lean`: `DFinsupp.sumAddHom`, `DFinsupp.sumAddHom_single` (the rendering, 1.2(b); dataMap, 6.19(a)).
- `Mathlib/Algebra/Group/Hom/Defs.lean`: `AddMonoidHom` (assignments, coefficients, amp, 1.1–1.2); `Mathlib/Algebra/Group/Prod.lean`: `AddMonoidHom.prod`, `AddMonoidHom.prodMap` (amp and wire, 1.1(a)).
- `Mathlib/Algebra/Module/Pi.lean`: `LinearMap.proj`, `LinearMap.pi` (select and testMap, 6.19(a)); `Mathlib/Algebra/Group/Pi/Hom.lean`: `Pi.evalAddMonoidHom` (the rack, 2.5(a)); `Mathlib/Algebra/Notation/Pi/Basic.lean`: `Pi.single`, the additive form of `Pi.mulSingle` (sparks, 5.17); `Finset.sum` (panels, 1.2(c)).

### From TauCetiRoadmap.GlobalAndLocalRegisters

- §1.2: admitted reads and qualified tests, closed under shifts, pull-backs and sums; books and admits(book, v) (1.1(c), 2.4(b)).
- §1.3: frames with their price reader, tables table(w) with Blanket at every world, depth D and clock with weights (1.1, 5.15(a)).
- §2.5: inputs, with 0 ≤ D ≤ B ≤ l ≤ L, L moderate and testable places (2.3, 2.4(a), 3.9(a)).
- §3.7: registers, Map(a, b), products over index types small at G, with the unpacking of legal families (3.7(b)–(c)) (2.3(c), 6.19(b)).
- §3.8: the register signature sig(z) (2.3(c), 4.11(a)).
- §3.9: bundles and Ore(a) (6.18(b)).
- §3.10: namings (N, code, cast) with cast∘code = id, the standard naming, commands, valid commands (additive, bounded by 0, qualified), wait(t, d), and the additivity of exact reads of additive maps (route of (i)) (1.1, 6.18, 6.20).
- Conventions: eyes (Conventions above).

### From TauCetiRoadmap.GlobalAndLocalRegistersPartII

Cited at the ids of the family's numbering (Conventions above):

- §1.1: alphabets, Fund, owners, stores, sockets, keys, expressions, claims, guards, wire maps, ren, post, peek, cut, operations, shift and move (1.1, 1.2, 6.18).
- §1.2: internal alphabets and their rules (post(i, 0)·peek(i) = cut(range i), plug), regions and being on a region, supports, splices and idx(s), apart sockets (2.3–2.5, 3.8, 5.13).
- §1.3: budgets, open keys, fitting sets, good expressions, safe claims and admissible guards with their closure rules (2.3–3.7, 5.15).
- §2.4: markets with the laws (1)–(10), layouts, motors with (11) (2.3(c), 3.10).
- §2.5: the channels L and R, apart, and the plug law (5.15; a Check of 3.6). §2.6: knowledge K_o and its rules (5.17).
- §3.9: playing operations and silence (6.20(a)).
- §§4.10, 4.12, 4.13: cards with full and plus, widths, locked tests, image, cut, product and stack (4.11, 6.18, 6.20).
- §§5.14–5.16: the model M(H) with its Rules, ticks, move, kernel, push, ker(d, ·), pull and the rolls with their further claims (4.11, 6.18, 6.20).

### From TauCetiRoadmap.GlobalAndLocalRegistersPartIII

Cited at the ids of the family's numbering (Conventions above):

- Conventions: the two derived rules of the calculus of tests (Conventions above; 3.10, 6.20).
- §1.1: scores, "r reads x", the difference rule and blends (2.5(b), 3.9(b), 4.12(a), 5.16).
- §1.2: stages and modes (6.19(b)). §2.6: records and their comparison (5.17(b)). §2.8: projections and marginals (3.6(a), 6.19(b)).
- §3.9: variables with dawn tests, late and play (1.1(d), 1.2, 5.14, 5.16).
- §§3.11–3.13: beds, ready beds, late, products; links, faces, mix, admissible links; flat beds (2.3–3.8).
- §§4.14–4.16: tests on beds, good tests, gross values, prices and their readers, ⊠; shifts and tiny shifts; deleting an input, substitution and three-input substitution (2.4–3.10, 5.16).

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.5: transfer and the quotation ★ (2.3). §3.8(b): testable types (3.9(a)). §4.13(b): std(n) < horizonN for every n (3.9(a)). §§4.11–4.12: the closure rules of legality and packing (2.3(c)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.2(d): moderate and tiny elements, given by bounds |x| ≤ v(G)ⁿ and |x| < v(G)^(−n) (2.4(a)).
- §4.10(b)–(c): internal finite-support measures and slim measures (3.9(a), 3.10(d)).
- §4.11(a), (c)–(e): moderate mass, residue integrals, the plot clause and their laws, among them ∫ c dμ = res(mass μ)·c, Dirac measures and images (3.9(b), 3.10(d), 4.12).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §2.4: length categories at G (4.11(a)). §2.6(b): ⊓ and ⊔ of zones (4.11(c)). §2.7: leakage, its vanishing exactly on ≤, and modularity leak(U, V) = dim(U ⊔ V) − dim V (4.12, 5.16(c)). §2.8(a) and §2.22(c) are used in Checks only.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

- §1.4(e): blends of readers by a slim measure and their evaluation (3.9(b)).

### From TauCetiRoadmap.SimultaneousFeasibilityOfPrices

- §1.1: shapes, labels, Hom, contexts with reveals, clocks with places and weights (1.1).
- §1.3(a): reindexings of contexts (5.14(a)). §1.4(a)–(b): blocks with cost_p(v, ·) and bundles with x.ctx (1.1(a), 5.14, 5.15(a)).
- §1.6(c): wt(v) ≥ 0 and Σ_v wt(v) ≤ l (3.9(a)). §1.7(b): Blanket, which contains Invariant (5.16(a)).
- §2.9(a)–(b): reindexings of products and Same blocks, with equal costs for Invariant tables (5.14, 5.16(a), 6.19(a)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.6: ports, reads, tests, pull-back, shift, ex(d, f), determination and the order ≤, with T ≤ T, S ≤ S + T and the preservation of ≤ by pull-backs (1.1, 1.2).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

- §1.1: tests bounded by d and additive tests, and clause (o): transitivity, 0 ≤ T, the sum rule, invariance under shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T if and only if T determines f at depth d, pull-backs along constant maps, and the closure of additive tests under sums, shifts and pull-backs along additive maps (1.1, 1.2).

### From TauCetiRoadmap.RestrictionSpacesOfStations

- §2.8(a): rolling actions on a length category, with ρ_t = id for t ≤ 0, push(U, t) and pull(U, t, V) (4.11(c)).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, edition of December 19, 2026, in the authors' repository openai/math at commit 25d68c0 (Apache License 2.0), machine-written and not refereed: Section 10.2.1 with the four laws of a test value (pp. 277–279); Section 10.2.2 (p. 279); Theorem 10.14 "Categories of global and local registers" (p. 280); Definitions 10.18 "Projected observation" and 10.19 "Reduction on a bar" (p. 282); Section 10.2.3 with "The effect of deleting an input" and "Substitution into an additive test" (p. 283), the identity arrow, the addition of arrows and "Realizing positive primitive formulas" (p. 284), Definition 10.21 (p. 285) and "Graphs and substitutions" (p. 286). Compared only; no route uses it.
- [OAI26lib] OpenAI, formal library of the repository openai/math, folder lean/OAI/NumberTheory/EllipticRank/FQ/Forge, at commit 25d68c0 (Apache License 2.0), machine-written and not refereed, consulted as text and cited by file and declaration: Letters, Render, Panel, Stock, Firing, Rack, Charge, Slide, Exchange, Join, Method, Motor, Plan, Collect, Roots, Mold, MoldPair, Picture, Unique, Spark, Batch, Parcel, Split and Smelt (.lean). Located only: EllipticRank/FQ/Kiln/Pane.lean, EllipticRank/FQ/Finish.lean, EllipticRank/Ambient/Perform.lean, EllipticRank/Production.lean and EllipticRank/Main.lean.
- Mathlib at the pinned commit: the declarations named under Exact supplier contracts.
