# Roadmap: simultaneous arithmetic realization

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). One step of each assembly is the *realization theorem*, which SimultaneousArithmeticRealizationPartV proves through the Parts II–IV of this family: under the world rules and the prism statement, every script whose theater has a house has a booking. This first part supplies the geometry and the vocabulary of that theorem and two further terms of the assemblies, hosts and the uniform fees; it proves none of the three results.

Its objects live over an *environment*: a dimension d ≥ 1000, small reals s and ε, and levels between s^(−1000) and M. Momenta lie in ℝ^({∗} ⊔ Axis(d)), Axis(d) being d ballast coordinates and six tags, and sets of slopes carry the angular measure. A *cell* is a rectangle of slopes with a level and tags, a *brick* the multiplier sector of a unit shift of one tag, and a *signed cell table* records which brick carries which cell to which. *Dials*, *stages* and *theaters* add scales, repetitions, a number field Galois over ℚ, costs, a kit and a chart; a *house* of a theater is an estate of its kit with the activation inequality in every studio of the theater.

Its headline theorems:
- *Pins.* In a valid environment, if p lies in the cone of a good cell x, q in the cone of a good brick B, and p + q, at level 1, in the cone of a cell whose tag at B's active tag exceeds that of x by B's shift, then the travel of q is within ε/s of 1 and q_∗ lies within relative error s^8 of δ = ε·s^20.
- *Hosts.* Under the world rules, if the star scene has modular prices, every number field K and every finite set ι of axes have a host on the star scene: costs, a kit with an estate, a chart on ι, a tripods datum and the activation inequality in every studio; as both hypotheses are theorems of the suppliers, hosts exist outright.
- *Uniform fees.* Under the prism statement and the world rules, one K0 ≥ 10^12 gives the pressure laws, the harvest and the packet estimates with constant K0/10^8 for the kit of every host of every number field Galois over ℚ containing a square root of −1, and each such host gives the effective prime count P(1/2), the bound |θ(y) − y| ≤ C·√y·(1 + log y)² that the Riemann hypothesis gives; no section asserts it without these hypotheses.
- *Activation supply.* For a dial, every rectangle of slopes with one centre coordinate at least s^(−500), all centre coordinates at most 1/ε and all widths in [ε, 1] has a multiplier sector Y such that the problem feeding copies of a broad source through Y into the rectangle pins the vertical share of the multipliers to within relative error s^20 and activates.

PressureLawsAndTaggedPackets and its Parts II, III, IV and XII supply setups and their interfaces, costs, the prism statement, the world rules, kits, estates, sectors and the packet estimates; ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV and ActivationOfProjectedProductsPartV supply studios, activation problems and the activation inequality from banks; SimultaneousFeasibilityOfPricesPartII supplies, in its Layer 0, the grids, shapes, catalogs, scales, palettes and inventory contract of its family; ArithmeticTensorProductFormulaPartX supplies the star scene, its modular prices and its tripods. The other four parts of this roadmap, and the families that read cells, theaters and hosts, build on it.

## How to read the build

Layer 1 builds environments, cells, bricks and stocks, signed cell tables with the square law and activation problems, the calculus of logarithmic comparison, the sectors and masses of cells and bricks, and the pins. Layer 2 builds dials, stages with their register, theaters with their spaces, the masses and capacities of sites and wires, and the hops of a stage with their intermediate cones. Layer 3 builds items, demands and scripts, tones, casts and palettes, lane and slot actions with lyrics, and voices, shows, houses and the statement Audience. Layer 4 treats hosts with Hospitality and the uniform fees. Layer 5 treats far targets and their activation supply, and compares the part with the manuscripts.

## Conventions

- **Sources and status.**
  - OAI26TSF (*Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*) and OAI26BSD (*On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*) are the manuscripts, cited by printed numbers and pages. OAI26lib is their formal library at commit 25d68c0; its locators are paths followed by declaration names in plain type, abbreviated ER = lean/OAI/NumberTheory/EllipticRank, HO = ER/Housing, GA = ER/Gate, AM = ER/Ambient, HU = ER/Apex/Huge, WI = ER/Apex/Wind and RC = lean/OAI/NumberTheory/RankCircuits. They are the library's names, not Lean names of this roadmap. All three texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections; "T1 given cited" when a cited section on the route has a weaker status. *T2*: the statement is exact, the route names the library's steps in order, and the detailed proof is the collection's at the files named. *Definitions*: the section only defines. 5.20 is a *comparison*. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here, and no statement rests on the library being free of sorry.
  - The library closes inequalities among powers of s and ε by a tactic that displays none; every such inequality that a T1 route below uses is written out.
- **Numbering.** The other parts of this family and the roadmaps that use this one cite its sections as §1–§20; here the minor id is that number, and every clause keeps its letter.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–6 | 1.1–1.6 | environments, cells, bricks, stocks; signed cell tables, the square law, sectors, activation problems; logarithmic comparison; sectors of cells and bricks; masses of cells; pins |
  | §§7–11 | 2.7–2.11 | dials; stages and the register; theaters and spaces; site masses and capacities; hops |
  | §§12–15 | 3.12–3.15 | items, demands, scripts; tones, casts, palettes, direct prices; lane and slot actions, lyrics; voices, shows, houses, Audience |
  | §§16–17 | 4.16–4.17 | hosts and Hospitality; scores and uniform fees |
  | §§18–19 | 5.18–5.19 | far targets; the activation supply |
  | §20 | 5.20 | what the manuscripts state |
  | — | 1.5(o) | the angular mass against the volume |
  | — | 4.16(c) | hosts over every number field and every finite set of axes |
  | — | 4.17(d) | the uniform fees without Hospitality |

  A citation "§n" or "§n(x)" of this roadmap, for n from 1 to 20, means the section with minor id n here and its clause (x).
- **The suppliers' numbering.** Every supplier is cited by the ids of its sections, the minor number of an id being the number by which the supplier's family cites the section: for instance ActivationOfProjectedProductsPartII §4.14 is the section on activation problems and certificates, ActivationOfProjectedProductsPartV §3.14 the section that proves the activation inequality from a bank, with its clauses (d), (e) and (f), and PressureLawsAndTaggedPacketsPartX §4.11 the gate step. The grids, shapes, contexts, clocks, tables, catalogs, tokens, bundles, scales, rolls, coupons, palettes and the inventory contract of the family of SimultaneousFeasibilityOfPrices are stated in Layer 0 of SimultaneousFeasibilityOfPricesPartII, whose sections 0.1, 0.2, 0.4, 0.5, 0.6 and 0.7 carry the family's numbers 1, 2, 4, 5, 6 and 7, and are cited there (SimultaneousFeasibilityOfPricesPartII §0.1, and so on).
- **Axes, momenta and rectangles.** Axis(d) = Fin d ⊔ Fin 6: the ballast coordinates ball i (i ∈ Fin d) and the six tags tag i (i ∈ Fin 6), tag 0 being called H. For a finite set ι: Mom = ℝ^({∗} ⊔ ι), the slopes are ℝ^ι, dir(x) = (1, x), p_∗ is the coordinate at ∗ and |p| the Euclidean norm; for cells and bricks ι = Axis(d). rect(c, w) = {x : |x_k − c_k| ≤ w_k/2 for every k}, w being the full widths; for w > 0 it is a sector whose cone is {p : p_∗ ≥ 0, |p_k − p_∗c_k| ≤ p_∗w_k/2 for every k}, and a slope x lies in a sector K exactly when dir(x) lies in cone(K) (PressureLawsAndTaggedPacketsPartIV §5.10(a)); on that cone p_∗ = 0 forces p = 0.
- **The angular measure.** Sectors, their cones, the angular measure on the slopes and mass(K) are those of PressureLawsAndTaggedPacketsPartIV §5.10. κ = c_ι is its angular constant for d = #ι, equal to Γ((d + 2)/2)/π^(d/2) (PressureLawsAndTaggedPacketsPartIV §5.10(g)), and dens(r) = κ/r^(#ι+2), so that the angular measure has the density dens(|dir x|); κ ≥ 10^(−(#ι+2)), the total mass is 1, and convex sets of slopes have null boundary (PressureLawsAndTaggedPacketsPartIV §5.10(b)). For cells, #ι = d + 6 and dens(r) = κ/r^(d+8). *Witness:* for one axis, κ = 1/2 and mass([−1, 1]) = 1/√2 ≈ 0.707107, which lies between dens(√2)·vol([−1, 1]) = (1/2)·2^(−3/2)·2 ≈ 0.353553 and dens(1)·vol([−1, 1]) = 1, as 1.5(o) asks, |dir x| ranging over [1, √2] on [−1, 1].
- **Powers, logarithms, sums.** s^k is a real power of s; logarithms are natural. Σ over a finite type is a finite sum; mass(h) and the wire sums of 2.10 are such sums (Mathlib `finsum` in the library).
- **The hypotheses WAPI and PrismAPI.** WAPI is the conjunction of the world rules and the tag rule (PressureLawsAndTaggedPackets §2.1), and the prism statement PrismAPI is that of PressureLawsAndTaggedPacketsPartIII §3.7; both hold (PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d)). An estate (PressureLawsAndTaggedPacketsPartIV §2.2) is defined under WAPI, because the hot lab of an arena is a lab only under the world rules; so houses (3.15(d)), Audience (3.15(e)), hosts and Hospitality (4.16) and Uniform(K0) (4.17(a)), which contain estates, are defined under WAPI, while Score (4.17(a)) and Booking (3.15(c)) are not. Theorems carry WAPI and PrismAPI where their routes use them.
- **The prime count.** θ is Mathlib's `Chebyshev.theta` and P(σ) the statement of RankAndOrderOfVanishing §4.1: some C > 0 has |θ(y) − y| ≤ C·y^σ·(1 + log y)² for every y ≥ 1. The Riemann hypothesis implies P(1/2) (RankAndOrderOfVanishing §4.1(b)), and P(1/2) is a prime count of that strength. It appears here only as a conclusion of 4.17(c) and 4.17(d)(ii) under their hypotheses; no section asserts a Riemann hypothesis, and no section composes those two with the sections that discharge their hypotheses.
- **Words with other meanings.** In this roadmap a cell and a site are those of 1.1 and 2.8, not those of PressureLawsAndTaggedPackets §1.1; a request is that of 3.12(d), not the request of PressureLawsAndTaggedPackets §1.7; Fit and Good are those of 3.12(a) and 1.1, not the predicates of PressureLawsAndTaggedPackets §§2.9–2.10; a dial and a voice are those of 2.7 and 3.15, not those of the local worlds of ActivationOfProjectedProductsPartIV (its section numbered 5 in its family); a stage is that of 2.8, not the stage of that roadmap (its section numbered 4) nor a stage over a field in PressureLawsAndTaggedPacketsPartV; a stock is that of 1.1, not that of PressureLawsAndTaggedPacketsPartIV §2.2; Ready is that of 1.2(e), not the Ready of an activation problem in ActivationOfProjectedProductsPartII §4.15(b); Fits is that of 1.1(e), not the fitting of tokens in SimultaneousFeasibilityOfPricesPartII §0.2(b); Adds is the lyric relation of 3.14(b), not the joint law of SimultaneousFeasibilityOfPricesPartII §0.7(g); a wire is that of 2.10(c), not a wire of an activation problem; good is said of cells and bricks only. A *frame* is the theater's chart in 2.9 and 3.13(b), and a frame of a scene (PressureLawsAndTaggedPackets §1.1) in 3.12(a). A *bank* is an arena with the bank property (ActivationOfProjectedProductsPartIV §1.1(d)) in 4.16; the wallet bank of SimultaneousFeasibilityOfPricesPartII §0.12(e) is named only in Scope and ownership. The *share* of a step (1.6(g)) is the vertical coordinate of its brick momentum, as the share θ = q_∗ of an edge of an activation problem.
- **Choices and junk values.** cellSector and brickSector (1.2(d)) choose a sector with a given cone; two sectors with the same cone have the same slopes, and every statement below holds for every choice. prev(i) = i − 1 is taken in the cyclic group Fin 2N, so prev(0) = 2N − 1. In 1.3, 1/0 = 0. λ, m_Z and n_i of 5.18 are ceilings and rows(k) of 5.19 a floor (Mathlib `Nat.ceil`, `Nat.floor`).
- **Formal statements.** The roadmap's Lean file is to state, with `sorry`, from Mathlib alone and under names that the formal library does not use, the headline that is statable at the pins: the pins 1.6(a)–(f), with momenta as functions on {∗} ⊔ Axis(d) and the definitions of 1.1 they use. The calculus of 1.3, the consequences of a dial 2.7 and the arithmetic of tiles 5.18(b) are short steps and numerical side conditions, stated in this README only; the cone criterion 1.4(c) is about sectors, which the pinned libraries lack, and could be stated in Lean only with a native definition of a sector. The other headlines, hosts, the uniform fees and the activation supply, rest on scenes, costs, kits, estates, studios, activation problems, sectors, grids, catalogs and palettes, which are carriers of other roadmaps and not of the pinned libraries, so they are stated in this README only.
- **Universes.** Number fields, sets of labels, alphabets and the index sets of problems lie in the lowest universe, as in the library.

## Layer 1: cells, bricks and signed cell tables

The geometry of slopes on which the realization theorem works: environments and their validity, cells, bricks and stocks; signed cell tables with scalars, Missing and the square law; the sectors of cells and bricks and the activation problem of a table; the calculus of logarithmic comparison; the cone criterion and the slope bounds of sectors; the masses of cell sectors against their payload; and the pins, which fix the travel of a brick on every one-step path between good cells.

### 1.1 Environments, cells, bricks and stocks

(a) An *environment* e is a natural number d and reals s, zmin, M and ε; δ = ε·s^20. e is *valid*, Valid(e), when 1000 ≤ d, s > 0, d²·s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε > 0 and ε·M^10 ≤ 1. Momenta are taken over Axis(d).

(b) A *rectangle* on Fin d is a pair (c, w) of centres and widths in ℝ^d, with no sign condition; vol = Π_i w_i; core(R, σ) has centres c and widths (1 − σ)·w; Apart(R, R′) holds when some i has (w_i + w′_i)/2 ≤ |c_i − c′_i|.

(c) A *cell* x is a level z ∈ ℝ, tags τ ∈ ℝ^6 and a ballast rectangle (c, w) on Fin d. x^h replaces τ_H by h; core(x, σ) replaces the rectangle by its core; x is *solid* if every w_i > 0. Good(x) means zmin ≤ z ≤ M, |τ_i| ≤ d for every tag i, and |c_i − z| ≤ s^1000 and 1/M ≤ w_i ≤ s^1000 for every i ∈ Fin d. center(x) ∈ ℝ^(Axis d) is c on the ballast and τ on the tags; width(x, t) is w on the ballast and (1 − t)·ε on each tag. CellCone(x, p, t), for p ∈ Mom and a real t (t = 0 when it is omitted), means p_∗ ≥ 0 and |p_k − p_∗·center(x)_k| ≤ p_∗·width(x, t)_k/2 for every k ∈ Axis(d). payload(x) = vol/z^(d+8).

(d) A *brick* b is an active tag a, shifts σ ∈ ℝ^6 and a ballast rectangle (c, w). Good(b) means |σ_a| = 1, |σ_i| ≤ 2d for every tag i, and |c_i| ≤ M and 1/M ≤ w_i ≤ s^1000 for every i ∈ Fin d. travel(b, p) = σ_a·p_(tag a). BrickCone(b, p), with T = travel(b, p), means T ≥ 0, |p_∗ − Tδ| ≤ Tδs^10, |p_(tag i) − Tσ_i| ≤ Tεs^10 for every tag and |p_(ball i) − Tc_i| ≤ Tw_i/2 for every i.

(e) A *stock* (the manuscript's stack of cells with its multiplier labels) consists of finite types of colours, labels and slots, a cell for each colour, a brick for each label and a colour for each slot; place(i) is the cell of the colour of the slot i. Fits(e, S) means: every cell and every brick of S is good; the tag H of every cell is 0; the shift at H of every brick is 0; there is a slot; and there are at most M colours, at most M labels and at most M slots.

API.
- core(R, 0) = R, vol(core(R, σ)) = (1 − σ)^d·vol(R), and Apart is symmetric.
- (x^h)^(h′) = x^(h′); core(x^h, σ) = core(x, σ)^h; center(x^h) differs from center(x) at H only; width(x^h, t) = width(x, t) and payload(x^h) = payload(x).
- CellCone(x, ·, t) and BrickCone(b, ·) are closed under multiplication by reals r ≥ 0.

Route (T1): from the definitions; the last bullet because every condition is homogeneous of degree 1 in p (travel is linear).

*Needs:* nothing beyond Mathlib (finite products for vol).

Locators: OAI26lib HO/Basic.lean (Rect, Rect.vol, Rect.core, Env, Env.delta, Env.Valid, Axis, Momentum, Cell, Cell.withH, GoodCell, Brick, GoodBrick, CellCone, Brick.travel, BrickCone, Cell.payload, Stock, Stock.place, Fits), HO/Bounds.lean, HO/Cell.lean (center, width). OAI26TSF Definitions 8.1–8.3 (pp. 167–168) are compared in 5.20.

*Status:* definitions; the API T1.

**Checks.**

- *A stock with Fits.* Take a valid environment and one colour, one label and one slot; the cell has level z = M, all tags 0, ballast centres M and widths s^1000; the brick has active tag 1, shifts e_1 (1 at tag 1, 0 elsewhere), ballast centres 0 and widths s^1000. The cell is good (zmin ≤ M, |c_i − z| = 0, 1/M ≤ s^1000 because M ≥ s^(−1000)), the brick is good (|σ_1| = 1, |c_i| = 0 ≤ M), the tag H of the cell and the shift at H of the brick are 0, and 1 ≤ M: Fits holds. With active tag 0 and shifts e_0 instead, the brick is still good (|σ_0| = 1) but Fits fails, the shift at H being 1; with active tag 1 and shifts e_0 the brick would not be good, as |σ_1| = 0.
- *Validity is not vacuous.* d = 999 with any s, zmin, M, ε is not valid; and for a valid environment s ≤ 1/d² ≤ 10^(−6), M ≥ zmin ≥ s^(−1000) ≥ 10^6000 and ε ≤ M^(−10).

### 1.2 Signed cell tables, scalars and the square law; sectors; activation problems

Let S be a stock.

(a) A *table* of S is a map G : slots × slots × labels → ℤ, read G(z, x, y) with z the target slot, x the source slot and y the label. G is a *signed cell table* if |G| ≤ 1 everywhere and G(z, x, y) ≠ 0 forces τ_i(place z) − τ_i(place x) = σ_i(brick y) for all six tags i. A *scalar* is a map u : slots × slots → ℤ with |u| ≤ 1, at most one nonzero entry in each row and in each column, and nonzero entries only between slots of one colour: a signed colour-preserving partial permutation. identity(z, x) is 1 for z = x and 0 otherwise; mul(u, v)(z, x) = Σ_i u(z, i)·v(i, x); post(u, G)(z, x, y) = Σ_i u(z, i)·G(i, x, y); pre(G, u)(z, x, y) = Σ_i G(z, i, y)·u(i, x).

(b) Missing(G) means: G(z, x, y) = 0 whenever, for some real h with |h| ≤ 1, there are p, q ∈ Mom with CellCone(place(x)^h, p), BrickCone(brick y, q), CellCone(place(z)^h, p + q) and (p + q)_∗ = 1.

(c) For tables F, G, slots z, x, labels v, y and an integer c, Vote(F, G, z, x, v, y, c) means:
- (agree) every slot i with F(z, i, v) ≠ 0 and G(i, x, y) ≠ 0 has F(z, i, v)·G(i, x, y) = c;
- (apart) two distinct such slots have Apart ballast rectangles;
- (cover) if c ≠ 0, then for every real h with |h| ≤ 1 and all p, q, r ∈ Mom with CellCone(place(x)^h, p, s^5), BrickCone(brick y, q), BrickCone(brick v, r), CellCone(place(z)^h, p + q + r, s^5) and (p + q + r)_∗ = 1, some such slot i has CellCone(place(i)^h, p + q).

The *square law* Square(F, G, F′, G′) means that for all z, x, v, y some integer c has Vote(F, G, z, x, v, y, c) and Vote(F′, G′, z, x, y, v, c).

(d) cellSector(x, t) is a sector whose cone is {p : CellCone(x, p, t)} if such a sector exists (a chosen one), and a fixed sector otherwise; brickSector(b) is a sector whose cone is {p : BrickCone(b, p)} if one exists, and the fixed sector otherwise. cellSector(x) is cellSector(x, 0).

(e) For a table G, a finite set D and h : D → ℝ, activation(G, h) is the activation problem on Axis(d) (ActivationOfProjectedProductsPartII §4.14(a)) with inputs and outputs slots × D, multipliers the labels, input and output sectors s_X(x, j) = s_Z(x, j) = cellSector(place(x)^(h_j)), multiplier sectors s_Y(y) = brickSector(brick y), and an edge ((x, j), y, (z, j′)) exactly when j = j′ and G(z, x, y) ≠ 0. mass(h) = Σ_((x, j) ∈ slots × D) mass(cellSector(place(x)^(h_j))). Ready(tol, G), for a real tol, means: G is a signed cell table with all entries ≥ 0, and for every finite D, every h : D → ℝ with |h_j| ≤ 1 for all j and every real N ≥ 1 with #D·N ≤ s^(−10), activation(G, h) activates at (N, (1 − tol)·log 2·mass(h)) (ActivationOfProjectedProductsPartII §4.14(c)).

API.
- 0 is a signed cell table, and the negative of one is one. 0 satisfies Missing, and Square(0, 0, 0, 0) holds with c = 0, the clauses agree and apart being vacuous and cover asked only for c ≠ 0.
- identity is a scalar; mul of two scalars is a scalar; mul is associative with identity as unit; post(identity, G) = G = pre(G, identity); post(u, post(v, G)) = post(mul(u, v), G), pre(pre(G, u), v) = pre(G, mul(u, v)) and post(u, pre(G, v)) = pre(post(u, G), v).
- For a scalar u and a signed cell table G, post(u, G) and pre(G, u) are signed cell tables.

Route (T1). Finite sums. A row of mul(u, v) has at most one nonzero term u(z, i)·v(i, x), i being the one index with u(z, i) ≠ 0, and similarly for columns; colours are preserved along the composition. For the last bullet, post(u, G)(z, x, y) = u(z, i)·G(i, x, y) for the one i with u(z, i) ≠ 0, of absolute value ≤ 1; if it is nonzero, G(i, x, y) ≠ 0 and place(i) = place(z), i and z having one colour, so the tag differences of (z, x) are those of (i, x). For pre(G, u) use the column of u.

*Needs:* §1.1; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII §4.14.

Locators: OAI26lib HO/Basic.lean (Stock.Table, Gate), HO/Ops.lean (Stock.Scalar, Stock.identity, Stock.mul, Stock.post, Stock.pre, Rect.Apart, Missing, Vote, Square), HO/Region.lean (cellSector, brickSector), HO/Ready.lean (activation, activationMass, Ready). OAI26TSF Definitions 8.5–8.8 (pp. 169–170) are compared in 5.20.

*Status:* definitions; the API T1.

**Checks.**

- *An empty repetition set.* For D empty the problem activation(G, h) has no input and no edge and mass(h) = 0. A matrix certificate with no block is valid at every N with claim 0 (ActivationOfProjectedProductsPartII §4.14(c): the range is vacuous, a specification with q = h = 10^(−6), δ = qh, P = 1/q and axes {∗} is valid, and the grouping with E empty is valid), so the clause on activation holds at D = ∅ for every table.
- *The only signed cell table of the stock of 1.1 (Checks) is 0.* A nonzero entry would force τ_1(place z) − τ_1(place x) = 0 to equal σ_1(brick y) = 1.
- *Colour preservation keeps post signed.* Let slot 1 have a colour whose cell has τ_1 = 0 and slot 2 a colour whose cell has τ_1 = 1, all other tags 0, and let the brick have shifts e_1. G with G(2, 1, y) = 1 and 0 elsewhere is signed. The swap u(1, 2) = u(2, 1) = 1 is a signed partial permutation but moves between colours; post(u, G)(1, 1, y) = 1 would ask τ_1(place 1) − τ_1(place 1) = 0 to equal 1. So without the colour clause the last API bullet fails.

### 1.3 Logarithmic comparison

For reals a, x and y, Up(a, x, y) means 0 ≤ x ≤ e^a·y, and Close(a, x, y) means Up(a, x, y) and Up(a, y, x).

**Statement.**
- (i) Up(a, x, y) gives y ≥ 0 and (1 − a)·x ≤ y, and gives x ≤ (1 + b)·y whenever 0 ≤ b ≤ 1 and a ≤ b/2.
- (ii) Up(a, ·, ·) widens: Up(a, x, y) and a ≤ a′ give Up(a′, x, y). 0 ≤ x ≤ y gives Up(0, x, y); x, y ≥ 0 and x ≤ (1 + a)·y give Up(a, x, y).
- (iii) Up(a, x, y) and Up(b, y, w) give Up(a + b, x, w); Up(a, x, y) and Up(b, x′, y′) give Up(a + b, x·x′, y·y′); Up(a, x_j, y_j) for j in a finite set give Up(a, Σ_j x_j, Σ_j y_j); Up(a, x, y) gives Up(n·a, x^n, y^n) for n ∈ ℕ and, if x > 0, Up(a, 1/y, 1/x).
- (iv) Close(a, ·, ·) is reflexive on x ≥ 0 at every a ≥ 0 and symmetric; Close(a, x, y) and Close(b, y, w) give Close(a + b, x, w); Close widens in a; Close(a, x, y) and Close(b, x′, y′) give Close(a + b, x·x′, y·y′) and Close(a + b, x/x′, y/y′); Close(a, x, y) gives Close(n·a, x^n, y^n) and Close(a, 1/x, 1/y) (with 1/0 = 0); Close(a, x_j, y_j) for j in a finite set gives Close(a, Σ_j x_j, Σ_j y_j).
- (v) If y ≥ 0, 0 ≤ a ≤ 1 and |x − y| ≤ (a/2)·y, then Close(a, x, y). If Close(a, x, y), 0 ≤ b ≤ 1 and a ≤ b/2, then |x − y| ≤ b·y.

Route (T1). e^a ≥ 1 + a and e^(−a) ≥ 1 − a (Mathlib `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`), and e^a > 0.
- (i) y ≥ e^(−a)·x ≥ 0, and e^(−a)·x ≥ (1 − a)·x as x ≥ 0. For the last claim, a ≤ b/2 ≤ 1/2 gives 1 − a > 0 and (1 + b)(1 − a) ≥ (1 + b)(1 − b/2) = 1 + (b/2)(1 − b) ≥ 1, so x ≤ y/(1 − a) ≤ (1 + b)·y.
- (ii), (iii) Monotonicity of e^a and of products and sums of nonnegative reals; e^a·e^b = e^(a+b); for x > 0, Up gives y > 0, and 1/y ≤ e^a/x is x ≤ e^a·y.
- (iv) From (iii) in both directions. The inverse: if x = 0 then y ≤ e^a·0 = 0, so y = 0 and both inverses are 0; otherwise x, y > 0. Quotients are products with inverses.
- (v) From |x − y| ≤ (a/2)·y: x ≥ (1 − a/2)·y ≥ y/2 ≥ 0, x ≤ (1 + a/2)·y ≤ (1 + a)·y ≤ e^a·y, and y ≤ x + (a/2)·y ≤ x + a·x = (1 + a)·x ≤ e^a·x. The converse: x ≤ (1 + b)·y by (i), and (1 − a)·y ≤ x by (i) for Up(a, y, x), so y − x ≤ a·y ≤ b·y.

*Needs:* Mathlib `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`.

Locators: OAI26lib HO/Ratio.lean (Up, Close, and the lemmas lower, upper, widen, of_le, of_linear, trans, mul, add, pow, inv, sum, symm, of_abs, abs, div); proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *Zero tolerance.* Up(0, x, y) is 0 ≤ x ≤ y, and Close(0, x, y) is x = y ≥ 0.
- *The factor 1/2 in (v).* Close(1, e, 1) holds (e ≤ e·1 and 1 ≤ e·e), but |e − 1| ≈ 1.718282 > 1 = b·y at b = 1: the hypothesis a ≤ b/2 of the second claim of (v) cannot be weakened to a ≤ b. At a = 1/2, Close(1/2, x, 1) gives x ≤ e^(1/2) ≈ 1.648721 and x ≥ e^(−1/2) ≈ 0.606531, so |x − 1| ≤ 0.648721 ≤ 1, as (v) asserts.
- *Zero against positive.* Close(a, 0, y) with y > 0 fails at every a, since y ≤ e^a·0 is false; this is why the inverse clause of (iv) needs no hypothesis.

### 1.4 Sectors of cells and bricks

Let e be a valid environment.

**Statement.**

(a) For a solid cell x and t < 1: cellSector(x, t) = rect(center(x), width(x, t)); its cone is {p : CellCone(x, p, t)}; it contains center(x); and its volume is vol·((1 − t)·ε)^6. CellCone(core(x, σ), p, t) with σ ≥ 0 and u ≤ t gives CellCone(x, p, u); and for σ, t ∈ [0, 1), cellSector(core(x, σ), t) ⊆ cellSector(x).

(b) A good cell x is solid with z > 0, vol > 0 and payload(x) > 0; x^h is good for |h| ≤ 1; and cellSector(x, s^5) ⊆ cellSector(x). Every slope q of cellSector(x) satisfies |q_(ball i) − c_i| ≤ w_i/2, |q_(tag i) − τ_i| ≤ ε/2, |q_(tag i)| ≤ 2d, |q_(ball i) − z| ≤ 2s^1000 and |q_k| ≤ 2M for every k. center(x) has a coordinate ≥ s^(−500), |center(x)_k| ≤ 1/ε for every k, and width(x, 0)_k ∈ [ε, 1] for every k. Two good cells with Apart ballast rectangles have sectors with disjoint interiors.

(c) *The cone criterion.* For a finite set ι, a linear form f on Mom and c, w ∈ Mom with f(c) = 1, w_k > 0 for every k ∈ {∗} ⊔ ι and w_∗ < c_∗, some sector has the cone {p : f(p) ≥ 0 and |p_k − f(p)·c_k| ≤ f(p)·w_k for every k ∈ {∗} ⊔ ι}.

(d) For a good brick b, the cone of brickSector(b) is {p : BrickCone(b, p)}; BrickCone(b, p) gives p_∗ ≤ 2δ·travel(b, p); and every slope q of brickSector(b) has |q_(tag a)| > 4d, a the active tag, so brickSector(b) is disjoint from the sector of every good cell.

Route (T1). Two sectors with the same cone have the same slopes.
- (a) is then the cone of a rectangle (PressureLawsAndTaggedPacketsPartIV §5.10(a)), its widths being positive because x is solid, t < 1 and ε > 0, with the volume of a box (Mathlib `Real.volume_Icc_pi`). For the core, the tag widths (1 − t)ε ≤ (1 − u)ε and the ballast widths (1 − σ)w_i ≤ w_i, w_i > 0; the inclusion is that of the rectangles.
- (b) M ≥ zmin ≥ s^(−1000) ≥ 1, as s ≤ 1/d² ≤ 10^(−6); ε ≤ M^(−10) ≤ 1/M ≤ w_i; |h| ≤ 1 ≤ d; ε/2 + d ≤ 2d; s^1000/2 + s^1000 ≤ 2s^1000; z + 2s^1000 ≤ 2M and 2d ≤ 2M, since M ≥ s^(−1000) ≥ d; the first ballast centre is ≥ z − s^1000 ≥ s^(−1000) − s^1000 ≥ s^(−500); |c_i| ≤ 2M ≤ M^10 ≤ 1/ε and |τ_i| ≤ d ≤ 1/ε; at an Apart coordinate, interior points r of both rectangles would have |r_i − c_i| < w_i/2 and |r_i − c′_i| < w′_i/2, against (w_i + w′_i)/2 ≤ |c_i − c′_i|.
- (c) The slope set {x : P(dir x)}, P the defining condition, is cut out by the forms −f, (c_k − w_k)·f − p_k and p_k − (c_k + w_k)·f. At k = ∗, |1 − f(dir x)·c_∗| ≤ f(dir x)·w_∗ gives f(dir x)·(c_∗ − w_∗) ≤ 1, so |x_i| ≤ (|c_i| + w_i)/(c_∗ − w_∗) and the set is compact; the strict inequalities define an open set containing the slope of c, because c_∗ > w_∗ > 0 and the defining inequalities at c/c_∗ are strict. So the set is a sector (PressureLawsAndTaggedPacketsPartIV §5.10, with these forms), and its cone is the set of p with the face inequalities (PressureLawsAndTaggedPacketsPartIV §5.10(a)). Conversely P is positively homogeneous, f(p) = 0 forces p = 0, and f(p) > 0 gives p_∗ ≥ f(p)·(c_∗ − w_∗) > 0, so p = p_∗·dir(slope p) lies in the cone.
- (d) (c) with f(p) = travel(b, p), c = (δ at ∗, σ on the tags, c on the ballast) and w = (δs^10 at ∗, εs^10 on the tags, w_i/2 on the ballast): f(c) = σ_a² = 1 and δs^10 < δ. Then p_∗ ≤ Tδ(1 + s^10) ≤ 2δT; at a slope, 1 = (dir q)_∗ ≤ 2δ·travel ≤ 2δ·|q_(tag a)|, and 8dδ = 8dεs^20 < 1, so |q_(tag a)| ≥ 1/(2δ) > 4d, while every slope of a good cell has |q_(tag a)| ≤ 2d by (b).

Known behind (c): a polyhedral cone with interior points that meets {p_∗ ≤ 0} only in 0 is the cone of its set of slopes, a sector; the case used is proved above. The criterion belongs with the sectors of PressureLawsAndTaggedPacketsPartIV §5.10, which states the case of rectangles only; it is stated here at the generality of every finite ι.

*Needs:* §§1.1 and 1.2; PressureLawsAndTaggedPacketsPartIV §5.10; Mathlib `Real.volume_Icc_pi`.

Locators: OAI26lib HO/Cell.lean (sector, cone, center_mem, volume, CellCone.of_core, guard_cone, slope_tag, slope_ball, slope_all, center_far, center_bdd, width_range, apart), HO/Brick.lean (GoodBrick.cone, BrickCone.vertical_hi, GoodBrick.far_slope, GoodBrick.disjoint), HO/Bounds.lean (GoodCell.solid, GoodCell.vol_pos, GoodCell.payload_pos, GoodCell.withH), WI/Rect.lean (rect, Sector.ofRect, Sector.cone_rect), WI/Sector.lean (rectangles, linear forms, cones). OAI26TSF Definitions 8.2 and 8.3 (pp. 167–168).

*Status:* T1.

**Checks.**

- *The criterion at no slopes.* For ι empty, f(p) = p_∗, c_∗ = 1 and w_∗ = 1/2, the set is {p : p_∗ ≥ 0, |p_∗ − p_∗| ≤ p_∗/2} = {p_∗ ≥ 0}, the cone of the one sector.
- *The criterion needs w_∗ < c_∗.* For ι = {1}, f(p) = p_1, c = (0, 1) and w = (1/2, 1), so that f(c) = 1 and w_∗ > c_∗: the set contains p = (−1/4, 1) (f(p) = 1 ≥ 0, |p_∗| ≤ 1/2, |p_1 − p_1| = 0), a point with p_∗ < 0, which no cone of a sector contains.
- *Good cells against bricks.* For d = 1000, every slope of a good cell has |q_(tag a)| ≤ 2000, while every slope of a good brick has |q_(tag a)| ≥ 1/(2δ) = 1/(2εs^20) ≥ 10^120/2; the two sectors are far apart.

### 1.5 Masses of cells

Let e be a valid environment. Here ι = Axis(d), so #ι = d + 6, dens(r) = κ/r^(d+8) with κ = c_ι, and factor = dens(√d)·ε^6.

**Statement.**

(o) *Angular mass against volume.* For every finite ι and every measurable set A of slopes of finite volume: if |dir x| ≥ R > 0 on A, then mass(A) ≤ dens(R)·vol(A) (A↑); if |dir x| ≤ R on A, then dens(R)·vol(A) ≤ mass(A) (A↓). Here mass(A) is the angular measure of A and vol(A) its Lebesgue measure.

(a) If z ≥ s^50·zmin and |p_(ball i) − z|, |p_(tag i)| and |p_∗| are at most s^(−10) for all i, then ||p| − √d·z| ≤ s^500·√d·z. This holds for p = dir(q), q a slope of the sector of a good cell of level z.

(b) For z ≠ 0 and every V, factor·V/z^(d+8) = dens(√d·z)·V·ε^6.

(c) For a good cell x: Close(s^498, mass(cellSector x), factor·payload(x)), and hence |mass(cellSector x) − factor·payload(x)| ≤ s^490·factor·payload(x). For σ, t ∈ [0, s^5], (1 − s^3)·mass(cellSector x) ≤ mass(cellSector(core(x, σ), t)). If M^(100000d) ≤ 1/ε, then ε^100 ≤ mass(cellSector x).

Route (T1).
- (o) The angular measure has the density dens(|dir x|) (PressureLawsAndTaggedPacketsPartIV §5.10), and dens is decreasing on (0, ∞); integrate the pointwise bound over A.
- (a) The momentum with z on the ballast and 0 elsewhere has norm √d·z. The difference from p has d + 7 coordinates of absolute value at most s^(−10), so norm ≤ √(d + 7)·s^(−10) ≤ √(2d)·s^(−10) ≤ s^500·√d·s^(−950), as √2 ≤ s^(−440); and z ≥ s^50·zmin ≥ s^(−950). For a slope of a good cell, |q_(ball i) − z| ≤ 2s^1000 ≤ s^(−10), |q_(tag i)| ≤ 2d ≤ 2s^(−1/2) ≤ s^(−10) and (dir q)_∗ = 1 (1.4(b)).
- (b) (√d·z)^(d+8) = (√d)^(d+8)·z^(d+8).
- (c) For a sector K with Close(a, dens(|dir q|)·vol(K), m) at every q ∈ K, Close(a, mass(K), m) follows from (A↑) and (A↓) at points of the compact set K that minimise and maximise |dir q|. By (a) and 1.3(v), Close(s^499, |dir q|, √d·z), since s^500 ≤ s^499/2; powers and inverses (1.3(iv)) give Close((d + 8)·s^499, dens(|dir q|), dens(√d·z)), and (d + 8)·s^499 ≤ s^498 because (d + 8)·s ≤ 2d·s ≤ 2s^(1/2) ≤ 1. With vol(cellSector x) = vol·ε^6 (1.4(a)) and (b) this is the first claim; then 1.3(v) with b = s^490, as s^498 ≤ s^490/2. Cores: the volume of cellSector(core(x, σ), t) is (1 − σ)^d·vol·((1 − t)ε)^6, and Close(2s^5, 1 − t, 1) for t ∈ [0, s^5] (1.3(v)), so the core sector is Close(s^498 + (2d + 12)s^5, ·, factor·payload(x)); s^498 + (2d + 12)s^5 ≤ s^4 since (2d + 12)·s ≤ 4s^(1/2) ≤ 1/2; and s^498 + s^4 ≤ s^3 gives Close(s^3, mass of the core sector, mass(cellSector x)), whence the bound with e^(−s^3) ≥ 1 − s^3. The lower bound: a^k ≤ 1/ε for 0 < a ≤ M and k ≤ 100000d; vol ≥ M^(−d) ≥ ε and z^(d+8) ≤ 1/ε give payload(x) ≥ ε²; κ ≥ 10^(−(d+8)) ≥ ε (PressureLawsAndTaggedPacketsPartIV §5.10(b), 10 ≤ M) and √d^(d+8) ≤ 1/ε give factor ≥ ε^8; so mass ≥ (1 − s^490)·ε^10 ≥ ε^100.

Known: the mass of a small box under a continuous density; the comparison (o) gives what is used. (o) belongs with the angular measure of PressureLawsAndTaggedPacketsPartIV §5.10 and is stated here at the generality of every finite ι.

*Needs:* §§1.1, 1.3 and 1.4; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib HO/Mass.lean (GoodCell.radius, Env.factor, factor_eq, dens_close, mass_of_close, mass_close, core_mass, guard_mass, mass_lower), WI/Angular.lean (dens, angular, Sector.mass), WI/Mass.lean. OAI26TSF Definition 8.1 (p. 167).

*Status:* T1.

**Checks.**

- *No slopes.* For ι empty the slope space is a point of volume 1 and mass 1, |dir x| = 1 and dens(1) = c_0 = 1: both inequalities of (o) are equalities at R = 1.
- *The factor identity at one point.* For d = 1000, z = 2 and V = 1: factor·V/z^1008 = κ·1000^(−504)·ε^6·2^(−1008) and dens(√1000·2)·ε^6 = κ·(2√1000)^(−1008)·ε^6 agree; a payload with z^(d+6) in place of z^(d+8) would be off by the factor z² = 4.

### 1.6 Pins

Let e be a valid environment; x and y are cells, p, q, r and z momenta, and a, b ∈ ℝ^6.
- Ride(q, a, T) means T ≥ 0, 0 ≤ q_∗ ≤ Tεs^10 and |q_(tag i) − T·a_i| ≤ Tεs^9 for every tag i.
- Locked(a, i, T) means T ≤ 2 and |T − 1|·|a_i| ≤ ε/s.
- Bridge(x, y, p, q, r, z) means |τ_i(x)| ≤ d for all i, CellCone(x, p), CellCone(y, z), p + q + r = z and z_∗ = 1.
- Mark(x, y, a, b, i) means ε/s³ ≤ |a_i|, τ_i(y) − τ_i(x) = a_i and b_i = 0.

**Statement.**

(a) Bridge(x, y, p, q, r, z), Ride(q, a, T), Ride(r, b, U), Mark(x, y, a, b, i) and Mark(x, y, b, a, j) give Locked(a, i, T) and Locked(b, j, U).

(b) For good x: CellCone(x, p), CellCone(y, z), p + q = z, z_∗ = 1, Ride(q, a, T), ε/s³ ≤ |a_i| and τ_i(y) − τ_i(x) = a_i give Locked(a, i, T).

(c) Ride(q, a, T) with T ≤ 2 gives |q_∗| ≤ s^9·ε; then (p + q)_∗ = 1 gives |p_∗ − 1| ≤ ε, and so does (p + q + r)_∗ = 1 when r is a second such ride.

(d) Under the hypotheses of (c) on q (Ride(q, a, T) with T ≤ 2), let k ∈ {∗} ⊔ Axis(d), c ∈ ℝ and w > 0 with |q_k − q_∗c| ≤ s^5·w/10, |p_∗ − 1| ≤ ε and |p_k − p_∗c| ≤ p_∗(1 − s^5)·w/2. If z = p + q or z + q = p, then |z_k − z_∗c| < z_∗·w/2. In particular, if |p_∗ − 1| ≤ ε, z = p + q or z + q = p, CellCone(x, p, s^5), a_i = 0 and |τ_i(x)| ≤ d, then |z_(tag i) − z_∗τ_i(x)| < z_∗·ε/2.

(e) For a good brick B with active tag a, BrickCone(B, q) gives Ride(q, σ(B), travel(B, q)). Pinned(B, q) := Locked(σ(B), a, travel(B, q)) gives |travel(B, q) − 1| ≤ ε/s and, with BrickCone(B, q), q_∗ ∈ [(1 − s^8)·δ, (1 + s^8)·δ].

(f) For a good cell x and a good brick B with active tag a: CellCone(x, p), BrickCone(B, q), CellCone(y, p + q), (p + q)_∗ = 1 and τ_a(y) − τ_a(x) = σ_a(B) give Pinned(B, q).

(g) Let G be a signed cell table of a stock with Fits and G(z, x, y) ≠ 0. For every h, τ_i(place(z)^h) − τ_i(place(x)^h) = σ_i(brick y) for all i; place(x)^h is good for |h| ≤ 1; and, for |h| ≤ 1, momenta p, q and p + q in the cones of cellSector(place(x)^h), brickSector(brick y) and cellSector(place(z)^h) with (p + q)_∗ = 1 give q_∗ ∈ [(1 − s^8)·δ, (1 + s^8)·δ]. The vertical coordinate q_∗ of the brick momentum of such a step is its *share*: the shares of the steps of a nonzero entry lie in that window.

Route (T1).
- *The key estimate.* Under (a) with T, U ≤ L for some L ≥ 1, at k = tag i,

      (T − 1)·a_i = (z_k − z_∗τ_i(y)) − (q_k − T·a_i) − (p_k − p_∗τ_i(x)) − (p_∗ − 1)·τ_i(x) − r_k,

  using z_∗ = 1 and τ_i(y) − τ_i(x) = a_i. Each term has absolute value at most εL: the first ≤ ε/2 (CellCone(y, z)); the second ≤ Tεs^9; the third ≤ p_∗ε/2 ≤ ε/2, as p_∗ = 1 − q_∗ − r_∗ ≤ 1; the fourth ≤ (q_∗ + r_∗)·d ≤ 2Lεs^10·d ≤ εL, as s^10·d ≤ 1/2; the fifth ≤ Uεs^9, as b_i = 0. So |T − 1|·|a_i| ≤ 5εL ≤ (ε/s)·L/2.
- (a) If U ≤ T and T > 2, take L = T: |T − 1| ≥ T/2 and |a_i| ≥ ε/s³ give (T/2)·ε/s³ ≤ εT/(2s), false as s < 1. By the symmetry q ↔ r (with the second mark), T, U ≤ 2; then L = 2 gives |T − 1|·|a_i| ≤ 10ε ≤ ε/s, and likewise for U.
- (b) Bridge(x, y, p, q, 0, z) (good x has |τ_i(x)| ≤ d), Ride(0, 0, 0) and Mark(x, y, a, 0, i) hold; the key estimate uses only the first mark, U = 0 ≤ T gives T ≤ 2 as above, and then L = 2. (a) itself does not apply, its second mark failing for b = 0.
- (c) q_∗ ≤ Tεs^10 ≤ 2εs^10 ≤ s^9·ε; then |p_∗ − 1| ≤ q_∗ (+ r_∗) ≤ 2s^9·ε ≤ ε.
- (d) |q_∗| ≤ s^9ε ≤ s^5/10 by (c) and p_∗ ≥ 1 − ε ≥ 1/2. In both cases |z_k − z_∗c| ≤ p_∗(1 − s^5)w/2 + s^5w/10, and z_∗ ≥ p_∗ − s^5/10, so the bound is < (p_∗ − s^5/10)·w/2 ≤ z_∗w/2 exactly when p_∗ > 3/10. For the tag case, c = τ_i(x), w = ε and |q_k − q_∗c| ≤ |q_k| + q_∗·d ≤ 2εs^9 + s^9εd ≤ s^5ε/10, as s^4(2 + d) ≤ 1/10.
- (e) q_∗ ≥ Tδ(1 − s^10) ≥ 0 on the cone, q_∗ ≤ 2δT = 2Tεs^20 ≤ Tεs^10, and |q_(tag i) − Tσ_i| ≤ Tεs^10 ≤ Tεs^9: a ride. Locked with |σ_a| = 1 gives |T − 1| ≤ ε/s, and |q_∗ − δ| ≤ |q_∗ − Tδ| + |T − 1|·δ ≤ 2δs^10 + δε/s ≤ s^8δ, as ε ≤ M^(−10) ≤ s^10000.
- (f) (b) with z = p + q, the ride of (e) and ε/s³ ≤ 1 = |σ_a|.
- (g) Away from H the tags of x^h are those of x, and the table is signed; at H both tags are h and σ_H(brick y) = 0 (Fits). place(x)^h is good by 1.4(b). The cones are those of 1.4(a) and 1.4(d), and (f) at the active tag of brick y, which is not H since σ_H = 0 and |σ_a| = 1, with (e).

*Needs:* §§1.1, 1.2 and 1.4.

Locators: OAI26lib HO/Pin.lean (Ride, Locked, Bridge, Mark, Bridge.swap, pin_two, pin_one, Ride.small, Ride.end_height, Ride.end_height₂, Ride.transfer, Ride.transferTag, BrickCone.ride, GoodBrick.far_step, Pinned, Pinned.tight, Pinned.vertical, pin_step, Gate.tag, Fits.good, Gate.range). OAI26TSF Definition 8.4 and the paragraphs after it (p. 168) are compared in 5.20.

*Status:* T1.

**Checks.**

- *Locked against Pinned.* For a brick with |σ_a| = 1, travel T = 2 satisfies the clause T ≤ 2 of Locked, but |2 − 1|·1 = 1 > ε/s, so a brick ride of travel 2 is not pinned; travel 1 is.
- *The vertical window.* At travel 1 a brick ride has q_∗ within δs^10 of δ, inside [(1 − s^8)δ, (1 + s^8)δ]; with s = 10^(−6) the window has relative half-width 10^(−48), and 2s^10 = 2·10^(−60) is well inside it.

### Examples

The stock with Fits of 1.1 (Checks), whose only signed cell table is 0 (1.2, Checks); the problem of a table at an empty repetition set (1.2, Checks); Close at tolerance 0 (1.3, Checks); the interval of mass 1/√2 between its two volume bounds (Conventions).

### Dependencies

1.1 needs nothing beyond Mathlib. 1.2 needs 1.1, PressureLawsAndTaggedPacketsPartIV §5.10 and ActivationOfProjectedProductsPartII §4.14. 1.3 needs Mathlib only. 1.4 needs 1.1, 1.2 and PressureLawsAndTaggedPacketsPartIV §5.10. 1.5 needs 1.1, 1.3, 1.4 and PressureLawsAndTaggedPacketsPartIV §5.10. 1.6 needs 1.1, 1.2 and 1.4.

## Layer 2: dials, stages, theaters and hops

The scales of the realization: a dial fixes an environment, a scale and three naturals; a stage adds a stock, a set of lanes and a ratio, and defines rows with alternating offsets, sites, the grid of a shard and its register; a theater adds a number field, a scene, costs, a kit, a chart and retained places, and defines the units and spaces in which entropies and heights are read. The layer proves the bounds on site masses and wire capacities and the intermediate cones at the hops between consecutive rows.

### 2.7 Dials

A *dial* consists of an environment (d, s, zmin, M, ε) (1.1); a scale I = (J, l, L, G, M_I, B) (SimultaneousFeasibilityOfPricesPartII §0.5(a), whose M is written M_I here), with H = M_I^(J^4) and dust = 1/H; and naturals N, n and k; such that 10^6 ≤ d; s > 0 and ε > 0; d^10000 ≤ N, G^10000 ≤ N and (log(1/ε))^10000 ≤ N; N^10000 ≤ n ≤ H; H^10000 ≤ 1/s; s^(−1000) ≤ zmin ≤ M; M^(100000d) ≤ 1/ε; and 1 ≤ width ≤ G, where width = k·log 2/n. Put v = ε² (the translator share) and half = ε/s^100.

**Statement.** For a dial: N, n, H, M, L and G are at least 10^6; n ≤ k; s ≤ 10^(−6); M^10000 ≤ 1/ε; ε ≤ s^(10^6); 0 < half ≤ 1; d^100000 ≤ 1/s; M_I^100000 ≤ H; and the environment is valid.

Route (T1). N ≥ d^10000 ≥ 10^60000; n ≥ N^10000; H ≥ n; L ≥ l^32 and G ≥ L^32 with l ≥ J ≥ 10^6 (SimultaneousFeasibilityOfPricesPartII §0.5(b)); k ≥ n/log 2 ≥ n, since width ≥ 1; s ≤ H^(−10000) ≤ 10^(−6); M ≥ s^(−1000) ≥ 10^6000. As M ≥ 1 and 10000 ≤ 100000d, M^10000 ≤ M^(100000d) ≤ 1/ε, so ε ≤ M^(−10000) ≤ s^(10^7) ≤ s^(10^6) and half = ε/s^100 ≤ s^(10^7 − 100) ≤ 1. d ≤ N^(1/10^4) ≤ n^(1/10^8) ≤ H^(1/10^8), so d^100000 ≤ H^(1/1000) ≤ H ≤ H^10000 ≤ 1/s. J^4 ≥ 10^24 ≥ 10^5 and M_I ≥ 1 give M_I^100000 ≤ M_I^(J^4) = H. Validity: 1000 ≤ d; s > 0; d² ≤ d^100000 ≤ 1/s; s^(−1000) ≤ zmin ≤ M; ε > 0; ε·M^10 ≤ ε·M^10000 ≤ 1.

*Needs:* §1.1; SimultaneousFeasibilityOfPricesPartII §0.5.

Locators: OAI26lib GA/Dial.lean (Dial, width, N_large, n_large, H_large, k_large, s_small, M_large, M_eps', eps_s, half, half_range, Dial.valid), GA/Bound.lean (v, M_H), GA/Cast.lean (Dial.G_large).

*Status:* definitions; the statement T1.

**Checks.**

- *A dial exists.* Take the scale J = l = 2^30, L = l^32 = 2^960, G = L^32 = 2^30720, M_I = G^64 = 2^1966080 and B = 1, a scale as 1966080 ≤ 2^30 (the witness of the Conventions of SimultaneousFeasibilityOfPricesPartII), d = 10^6, H = M_I^(J^4) = 2^(1966080·2^120), s = H^(−10000), zmin = M = s^(−1000), ε = M^(−100000d), N = G^10000 = 2^307200000, n = N^10000 = 2^(3.072·10^12) and k = 2n. Then d^10000 = 10^60000 ≈ 2^199316 ≤ N; G^10000 = N; log(1/ε) = 10^18·log H ≈ 1.81·10^60, so (log(1/ε))^10000 ≈ 2^(2.0·10^6) ≤ N; N^10000 = n ≤ H, as log₂ H ≈ 2.6·10^42; H^10000 = 1/s, s^(−1000) = zmin = M and M^(100000d) = 1/ε; and width = 2·log 2 ≈ 1.386294 ∈ [1, G].
- *No dial at J = 10^6.* No scale has J = 10^6: M_I ≥ G^64 ≥ J^65536 and 65536·log₂(10^6) > 10^6, so M_I > 2^J (SimultaneousFeasibilityOfPricesPartII §0.5, Checks); hence no dial.

### 2.8 Stages and the register

A *shard* is a finite nonempty set (of repetitions); *one* is a singleton. A *stage* consists of a dial (2.7); a stock S on d with Fits (1.1(e)); a finite nonempty set D of *lanes* with #D ≤ 1/s; and a ratio ρ ∈ [1, G]. Its *rows* are the elements of Fin 2N; offset(i) = half for even i and −half for odd i; site(i, c) = cellSector(cell(c)^(offset i)) for a colour c; ω(c) = (1/2N)·Σ_(rows i) mass(site(i, c)); and W = (1/ρ)·Σ_((l, j) ∈ slots × D) ω(colour l). For a shard r, the *grid* g(r) (SimultaneousFeasibilityOfPricesPartII §0.1(a)) has the colours of S with masses ω(c)·width/W, modulus 2^k and hidden repetitions r × rows, the *row labels*; R = ℤ/2^k. The *register* S(r) is the standard shape of g(r) on the slots slots × D, the slot (l, j) having the colour colour(l); Pair(r) = S(r) × S(r). A shape a of g(r) is read at another shard s as the shape adjust_s(a) of g(s) with the same slots, signals and coordinates.

**Statement.** width, ρ, every ω(c) and W are positive, so g(r) is a grid, its masses being positive and its modulus 2^k > 1; vol(S(r)) = ρ·width for every shard r; and adjust_s preserves the volume.

Route (T1). Sector masses are positive (PressureLawsAndTaggedPacketsPartIV §5.10(b)), N ≥ 1, there is a slot (Fits) and D is nonempty; k ≥ n ≥ 10^6 (2.7), so 2^k > 1; vol(S(r)) = Σ_((l, j)) ω(colour l)·width/W = (ρ·W)·width/W = ρ·width. The masses of g(r) do not depend on r.

*Needs:* §§1.1, 1.2 and 2.7; PressureLawsAndTaggedPacketsPartIV §5.10; SimultaneousFeasibilityOfPricesPartII §0.1.

Locators: OAI26lib GA/Stage.lean (Shard, Shard.one, Stage, Row, RowLabel, offset, site, ω, W, width_pos, ratio_pos, ω_pos, W_pos, g, R, S, vol, adjust).

*Status:* definitions; the statement T1.

**Checks.**

- *One slot, one lane.* With one colour c, one slot and D a singleton, W = ω(c)/ρ and the one slot of S(r) has mass ω(c)·width/W = ρ·width. Dividing by Σ_rows instead of averaging (omitting 1/2N in ω) would leave this unchanged, since W scales with ω; the averaging matters only through 2.10, where the row sums of masses equal 2N·ω.

### 2.9 Theaters and spaces

A *theater* consists of a stage (2.8); a number field K Galois over ℚ; a scene S (PressureLawsAndTaggedPackets §1.1); costs C over (S, K) (PressureLawsAndTaggedPacketsPartII §1.3); a kit of C (PressureLawsAndTaggedPacketsPartIV §2.2); a chart of S on Axis(d), called the *frame* (PressureLawsAndTaggedPacketsPartIV §5.10(f)); and a finite set retain of finite places of K with #retain·wt_K ≤ l. Its units are E(r) = n·#(r × rows)·W and Z(r) = n·E(r) for a shard r. Its *clock* (SimultaneousFeasibilityOfPricesPartII §0.1(c)) has the places retain, each of weight wt_K, and at a place v the ports of PressureLawsAndTaggedPackets §1.9 at v, whose labels are those of PressureLawsAndTaggedPackets §1.5 with values in A_inf at the prime of v (PressureLawsAndTaggedPackets §1.4). P is the setup of the kit (PressureLawsAndTaggedPacketsPartIV §2.2). For reals D, Z > 0 (units, not the stage's set of lanes), spaceAt(D, Z) is the studio (K, S, C, kit, frame, D, Z) (ActivationOfProjectedProductsPartII §2.6(a)); space(r) = spaceAt(n, Z(r)); lab(r) and Ω_r are the environment E.lex and the symbol space Ω_E of that studio.

**Statement.** E(r) > 0, Z(r) > 0, and the ratio D/Z of space(r) is 1/E(r).

Route (T1). n > 0 and W > 0 (2.7, 2.8), r × rows is nonempty, and n/(E(r)·n) = 1/E(r).

*Needs:* §§1.1, 2.7 and 2.8; PressureLawsAndTaggedPackets §§1.1, 1.4, 1.5 and 1.9; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10; SimultaneousFeasibilityOfPricesPartII §0.1; ActivationOfProjectedProductsPartII §2.6.

Locators: OAI26lib GA/Theater.lean (Stage.E, Stage.Z, n_pos, E_pos, Z_pos, Theater, clock, P), GA/Space.lean (spaceAt, space, lab, DZ). OAI26TSF Definition 9.28 (p. 260) is compared in 5.20.

*Status:* definitions; the statement T1.

**Checks.**

- *Units at the shard one.* For r = one, #(r × rows) = 2N, so E = 2nN·W and Z = 2n²N·W, and space(one) has D/Z = 1/(2nNW). Doubling the shard doubles E(r) and Z(r) and halves D/Z.

### 2.10 Site masses and wire capacities

Let t be a stage and κ = c_(Axis d).

**Statement.**

(a) ε^100 ≤ mass(site(i, c)) ≤ κ·ε^6, so ε^100 ≤ ω(c) ≤ κ·ε^6; and mass(site(i, c)) ≤ 2·mass(site(j, c)) and mass(site(i, c)) ≤ 2·ω(c) for all rows i, j.

(b) ε^101 ≤ W ≤ κ·ε^5.

(c) For a shape a of g(r), μ(a) = Σ_(slots z of a) ω(cell z) equals vol(a)·W/width, and Σ_z mass(site(i, cell z)) ≤ 2·μ(a) for each row i. The *wires* of a form the set W(a) (written with its argument, unlike the real W of 2.8) of pairs ξ = (ξ₁, ξ₂) of a row label ξ₁ ∈ r × rows and a slot ξ₂ of a; the *site* of a wire, written air(ξ), is site(row of ξ₁, cell ξ₂); and see_a : Label(a) → (W(a) → R) sends a label to the map taking each wire ξ to the coordinate at ξ₂ of the label's signal in the repetition ξ₁. Then see_a is an additive bijection; Σ_(ξ ∈ W(a)) mass(air ξ) = #(r × rows)·μ(a); and (Σ_ξ mass(air ξ))·k·log 2 = E(r)·vol(a).

(d) The *capacity* of a sector K at r is cap(r, K) = mass(K)·log #R/E(r), with log #R = k·log 2. The capacities cap(r, air ξ) of the wires of a sum to vol(a), and those of the wires of one row i (the wires with ξ₁ ∈ r × {i}) to at most vol(a)/N.

Route (T1).
- (a) The cells cell(c)^(offset i) are good (1.4(b), as |offset| = half ≤ 1, 2.7). Lower bound: 1.5(c) with M^(100000d) ≤ 1/ε. Upper bound: (A↑) of 1.5(o) at R = 1 gives mass ≤ κ·Π_i w_i·ε^6 ≤ κ·ε^6, as every w_i ≤ 1. Two rows of one colour are both within s^490 of factor·payload (1.5(c); the payload does not see H), and 1 + s^490 ≤ 2(1 − s^490); then average over the rows.
- (b) W ≤ #slots·#D·κε^6 ≤ (M/s)·κε^6 ≤ κε^5, as ρ ≥ 1 and M/s ≤ M² ≤ 1/ε (1/s ≤ M^(1/1000)). W ≥ ε^100/ρ ≥ ε^101, as ρ ≤ G ≤ 1/ε.
- (c), (d) see_a is additive because the coordinates of a shape are (SimultaneousFeasibilityOfPricesPartII §0.1(a)) and labels are added repetition by repetition; it is bijective because a label is a map from the repetitions to signals and coord is a bijection from signals to the maps on the slots. Finite sums: μ(a)·width/W = vol(a); Σ_rows mass(site(i, c)) = 2N·ω(c); E(r) = n·#r·2N·W and width·n = k·log 2; per row, #r·2μ(a)·k·log 2/E(r) = vol(a)/N.

*Needs:* §§1.1, 1.4, 1.5, 2.7, 2.8 and 2.9; PressureLawsAndTaggedPacketsPartIV §5.10; SimultaneousFeasibilityOfPricesPartII §0.1; Mathlib `finsum`.

Locators: OAI26lib GA/Measure.lean (rows_mass, site_two, site_le, W_upper, W_lower, labs_mass, mu, mu_eq, mass_single, Wire, air, see, mass_total, mass_vol, log_ring, cap, caps, cap_row), GA/Hop/Mass.lean (site_lower, site_upper), GA/FSum.lean (finite sums). OAI26TSF Definition 9.28 (p. 260).

*Status:* T1.

**Checks.**

- *The factor 2.* Over the 2N rows the row bounds of (d) sum to 2·vol(a), twice the exact total of (d); the factor is the 2 of (a).
- *see_a keeps the repetitions apart.* For a shape with one slot and r = one there are 2N ≥ 2 row labels, hence #W(a) = 2N wires. The label whose signal has coordinate 1 in row 0 and 0 elsewhere and the label with coordinate 1 in row 1 and 0 elsewhere have different images under see_a, while their coordinate sums over the rows agree: a reading that summed over the repetitions would not be injective.
- *The window of (a) is not empty.* ε^100 ≤ κ·ε^6 asks ε^94 ≤ κ. For d = 10^6, the least d of a dial (2.7), κ ≥ 10^(−(10^6 + 8)) (Conventions), while ε ≤ s^(10^6) ≤ 10^(−6·10^6) (2.7), so ε^94 ≤ 10^(−5.64·10^8) ≤ κ.

### 2.11 Hops

Let t be a stage. prev(i) = i − 1 in Fin 2N; node(i, c) = cell(c)^(offset i); hop(i) ∈ ℝ^(Axis d) is 2·offset(i) at H and 0 elsewhere; cen(i, c) = center(node(i, c)); span(c) = width(cell c, 0); trimSite(i, c) = cellSector(core(node(i, c), s^5), s^5); fuelSite(i) = rect(hop(i)/v, all widths εs^100/v); burner(b) = brickSector(brick b) for a label b; the *trimmed site* of a wire ξ of a shape (2.10(c)), written core(ξ), is trimSite(row of ξ₁, cell ξ₂).

**Statement.**

(a) offset(prev i) = −offset(i) and |offset(i)| = half ≤ 1; node(i, c) is good; cen(i, c) = cen(prev i, c) + hop(i), so cen depends on the row only at H; |cen(i, c)_k| ≤ 2M and ε ≤ span(c)_k ≤ 1 for every k; site(i, c) = rect(cen(i, c), span(c)); trimSite(i, c) = rect(cen(i, c), (1 − s^5)·span(c)) ⊆ site(i, c), its cone lies in {p : CellCone(node(i, c), p, s^5)}, and (1 − s^3)·mass(site(i, c)) ≤ mass(trimSite(i, c)).

(b) The cone of fuelSite(i) is {q : q_∗ ≥ 0, |q_k − (q_∗/v)·hop(i)_k| ≤ (q_∗/v)·εs^100/2 for every k}; each of its points q has Ride(q, a, q_∗/v), a being hop(i) on the tags; ε/s³ ≤ 2·half; and τ_H(node(i, c′)) − τ_H(node(prev i, c)) = 2·offset(i) for all colours c, c′.

(c) κ·ε^4 ≤ mass(fuelSite(i)).

(d) If p, q and p + q lie in the cones of site(prev i, c), fuelSite(i) and site(i, c) and (p + q)_∗ = 1, then |q_∗/v − 1| ≤ s^40.

(e) *Intermediate cones.* Let G be a signed cell table of the stock and L, R slots and b a label with G(R, L, b) ≠ 0. If p, q, r and p + q + r lie in the cones of trimSite(prev i, colour L), fuelSite(i), burner(b) and trimSite(i, colour R), and (p + q + r)_∗ = 1, then p + q lies in the cone of site(i, colour L) and p + r in the cone of site(prev i, colour R).

(f) W ≤ ε·mass(fuelSite(i)) and W ≤ ε.

Route (T1) from 1.4–1.6.
- (a) 2N is even, so i and i − 1 have opposite parities, also at i = 0. The rest is 1.4(a)–(b) and 1.5(c) at σ = t = s^5, with 1.4(a) for the cone of the core.
- (b) The cone of a rectangle (PressureLawsAndTaggedPacketsPartIV §5.10(a)). With T = q_∗/v: q_∗ = Tv = Tε² ≤ Tεs^10, as ε ≤ s^10; Tεs^100/2 ≤ Tεs^9; 2ε/s^100 ≥ ε/s³.
- (c) On the fuel site |x_k| ≤ 2·half/v + εs^100/(2v) = 2/(εs^100) + s^100/(2ε) ≤ R·s, R = 1/(εs^200); so |dir x|² ≤ 1 + (d + 6)·R²s² ≤ R². With w = εs^100/v = s^100/ε, (A↓) of 1.5(o) gives mass ≥ κ·w^(d+6)/R^(d+8); R/w = s^(−300) ≤ M, so (w/R)^(d+6) ≥ M^(−(d+6)) ≥ ε, and 1/R² = ε²s^400 ≥ ε³.
- (d) 1.6(b) at H, with x = node(prev i, c), y = node(i, c) and the ride of (b): |T − 1|·2·half ≤ ε/s, so |T − 1| ≤ s^99/2 ≤ s^40.
- (e) Bridge from node(prev i, colour L) to node(i, colour R) with the fuel ride (b) and the brick ride (1.6(e)); Mark at H (ε/s³ ≤ 2·half, σ_H(brick b) = 0 by Fits) and at the brick's active tag a (a ≠ H as σ_H = 0 and |σ_a| = 1; the table gives the tag change; hop(i) vanishes at a). 1.6(a) locks both rides, and 1.6(c) gives |p_∗ − 1| ≤ ε. For p + q apply 1.6(d): at H from the end p + q + r through r (σ_H = 0; the nodes of row i have H-tag offset(i), and |r_H − r_∗·offset(i)| ≤ 2εs^10 + 4δ ≤ s^5ε/10); at every other coordinate k from p through q, with |q_k − q_∗cen_k| ≤ |q_k| + q_∗·2M ≤ εs^100 + 4Mε² ≤ s^5ε/10 (q_∗ = Tv ≤ 2ε²), cen_k being the same in both rows. For p + r: at H from p through r, and at the other coordinates from p + q + r through q.
- (f) (b) of 2.10 and (c): W ≤ κε^5 = ε·κε^4 ≤ ε·mass(fuelSite(i)), and masses are at most 1 (PressureLawsAndTaggedPacketsPartIV §5.10(b)).

*Needs:* §§1.1, 1.2, 1.4, 1.5, 1.6, 2.7, 2.8 and 2.10; PressureLawsAndTaggedPacketsPartIV §5.10.

Locators: OAI26lib GA/Hop/Basic.lean (prev, offset_prev, offset_abs, node, goodNode, hop, cen, span, cen_prev, cen_bdd, span_bdd, site_rect, trimSite, trim_le, trim_rect, trim_mass, fuelSite, fuel_cone), GA/Hop/Mass.lean (fuel_radius, fuel_lower), GA/Hop/Equilibrium.lean (ride, far_H, shift_H, site_cellCone, hop_range, burner, splice, active_mark, intermediate), GA/Measure.lean (W_fuel, W_le, focus). OAI26TSF Definition 8.4 and the paragraphs after it (p. 168).

*Status:* T1.

**Checks.**

- *The wrap at row 0.* prev(0) = 2N − 1, which is odd as 2N is even, so offset(0) = half and offset(prev 0) = −half: the offsets alternate cyclically, hop(0) = 2·half at H and hop(2N − 1) = −2·half, and at H the identity cen(0, c) = cen(2N − 1, c) + hop(0) reads half = −half + 2·half. With prev(0) = 0, as subtraction in ℕ would give, the identity would ask hop(0) = 0, false as half > 0.
- *The fuel ratio.* On the fuel site the vertical share q_∗ of a hop at level 1 is v·(1 ± s^40) = ε²(1 ± s^40) by (d), while a brick's is δ(1 ± s^8) = εs^20(1 ± s^8) by 1.6(e): up to these factors the fuel's vertical share is ε/s^20 times the brick's, and ε/s^20 ≤ s^(10^6 − 20) < 1 (2.7).

### Examples

The dial of 2.7 (Checks); a stage with one slot and one lane (2.8, Checks); the wrap of the rows at row 0 (2.11, Checks).

### Dependencies

2.7 needs 1.1 and SimultaneousFeasibilityOfPricesPartII §0.5. 2.8 needs 1.1, 1.2, 2.7, PressureLawsAndTaggedPacketsPartIV §5.10 and SimultaneousFeasibilityOfPricesPartII §0.1. 2.9 needs 1.1, 2.7, 2.8, PressureLawsAndTaggedPackets §§1.1, 1.4, 1.5 and 1.9, PressureLawsAndTaggedPacketsPartII §1.3, PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10, SimultaneousFeasibilityOfPricesPartII §0.1 and ActivationOfProjectedProductsPartII §2.6. 2.10 needs 1.1, 1.4, 1.5, 2.7, 2.8, 2.9, PressureLawsAndTaggedPacketsPartIV §5.10 and SimultaneousFeasibilityOfPricesPartII §0.1. 2.11 needs 1.1, 1.2, 1.4, 1.5, 1.6, 2.7, 2.8, 2.10 and PressureLawsAndTaggedPacketsPartIV §5.10.

## Layer 3: scripts, voices and houses

The vocabulary of the realization statement: stock-keeping units with their stripes, items, packets and sidecars; demands and scripts with their marks, keys, catalogs, reading and requests; tones, lifts and tuning, casts with their palette, and direct prices; slot and lane actions and the lyrics with their four relations; voices, shows and bookings; houses; and the statement Audience.

### 3.12 Items, demands and scripts

(a) For a number field K and a type A, an *SKU* is a family of widths A → ℝ and a set of *stripes*, a stripe c being an additive map form_c : (A → ℤ) → O_K, a ring map ι_c : K → K, a band b_c (PressureLawsAndTaggedPackets, Conventions) and m_c ∈ ℕ. A band j lies in the stripe c at trim τ, In(c, τ, j), if a′·e^τ < a_j and b_j < b′, where b_c = (a′, b′). For a setup P over (K, S) (PressureLawsAndTaggedPackets §1.9), a desk d of P on α and x : α → (A → ℤ):
- Short(w, x(α′)) if |x(α′)_a| ≤ e^(width(a) + w) for every a;
- TrueOn(τ, d, x): at every finite place v = (p, ι_v) of K, for every stripe c, every frame G of S (PressureLawsAndTaggedPackets §1.1) and every band j with In(c, τ, j), the world of d at v has Tag(G, slab_G(j), ι_v ∘ ι_c, m_c, form_c ∘ x) (PressureLawsAndTaggedPackets §1.5);
- Fit(w, τ, d, x): every letter x(α′) is Short at w and TrueOn(τ, d, x);
- Supply(P, h, e): for some finite nonempty set I, some desk d on some α and some injective x : α → (I → A → ℤ), ht_d ≤ h·#I, e·#I ≤ e_d, and Fit(0, 0, d, x(·)(i)) for every i ∈ I.

**Statement.** TrueOn(0, d, x) holds exactly when every stripe c has PowerTag(ι_c, b_c, m_c, d, form_c ∘ x) (PressureLawsAndTaggedPackets §1.9).

Route (T1). In(c, 0, j) says a′ < a_j and b_j < b′, that is, j lies inside b_c (PressureLawsAndTaggedPackets, Conventions), which is the range of bands of PowerTag.

(b) For a theater, base = n·#D/ρ. An *item* is an SKU on the lanes D ⊔ D with every width ≤ n·(width − N^(−100)) and every stripe with b ≤ 2a, together with reals h and e with Supply(P, h·base·n, e·base), h ≤ G^4 and 0 ≤ e ≤ G^4. For a flow F (PressureLawsAndTaggedPackets §1.7) and a type A, a *packet* of F on A is a desk of F with an injective map, its *signal*, from the symbols of the desk to A. A packet of a theater is a packet of the flow of the setup of its kit; at a shard r its *rate* is e_desk/E(r) and its *height* ht_desk/Z(r). A *sidecar* at r is a type of auxiliaries, each with a finite nonempty alphabet and a packet on it whose rate and height are at most M_I^4.

(c) For a stage, a type U and a roll (SimultaneousFeasibilityOfPricesPartII §0.6(a)), a *demand* consists of shapes src and dst(j) of g(one) for j in the roll, a slot list (SimultaneousFeasibilityOfPricesPartII §0.1(b)) of *noise keys* in U ⊔ {none}, and homomorphisms test_j : src × Π_(noise) Pair(one) → dst(j) (SimultaneousFeasibilityOfPricesPartII §0.1(a)), with vol(src) ≤ M_I, vol(dst(j)) ≤ M_I and at most M_I noise keys.

(d) A *script* consists of a theater; a finite set U with an item for each u ∈ U; a roll; a finite set J with a demand for each j ∈ J; and a sidecar at every shard. Its *marks* are mask(u) for u ∈ U ⊔ {none} and table(G) for every table G of the stock, signed or not. Its *keys* are mark(m) for marks m, win(j) for j ∈ J, and nil(a) for the codes a of g(one) of volume at most M_I. The *catalog* cat(r) (SimultaneousFeasibilityOfPricesPartII §0.1(d)) has the key shapes Pair(r) for marks, src(j) for win(j) and the shape of a for nil(a), all read at r, and the auxiliaries of the sidecar at r. read(r) is the renaming (SimultaneousFeasibilityOfPricesPartII §0.1(b)) that puts each mark, with alphabet Label(Pair r), at the slot of the token seed(mark) of the token catalog of cat(r) (SimultaneousFeasibilityOfPricesPartII §0.2(a), (c)). request(r, j, S) is the coupon (SimultaneousFeasibilityOfPricesPartII §0.6(b)) with source src(j), fog Π_(noise) Pair(r), noise the bundle (SimultaneousFeasibilityOfPricesPartII §0.4(b)) of the mask marks of the noise list, targets dst(j), tests test_j and value S, all read at r.

*Needs:* §§1.2, 2.7, 2.8 and 2.9; PressureLawsAndTaggedPackets §§1.1, 1.5, 1.7 and 1.9; PressureLawsAndTaggedPacketsPartIV §2.2; SimultaneousFeasibilityOfPricesPartII §§0.1, 0.2, 0.4 and 0.6.

Locators: OAI26lib ER/ANG/SKU.lean (Stripe, SKU, In, Short, TrueAt, TrueOn, Fit, Supply, trueOn_zero), GA/Script.lean (Stage.Pair, base, Item, Packet, Pe, Ph, Sidecar, Demand, Script, Mark, Stub, Key, source, cat, read, request), RC/Flow/Raw.lean (Flow.Packet, the packet of every flow, of which GA/Script.lean's Packet is the case of the kit's flow). OAI26TSF Definitions 9.29 and 9.30 (p. 262) are compared in 5.20.

*Status:* definitions; the statement of (a) T1.

**Checks.**

- *Trim 0 is "inside".* For a stripe with band (1, 2), the band (1, 3/2) is not in it at trim 0 (a′ = 1 is not < a_j = 1), while (1.1, 1.9) is; at trim τ = log 1.2 the band (1.1, 1.9) is not in it either, since 1·1.2 > 1.1. A definition with a′ ≤ a_j would let TrueOn(0) ask more than PowerTag, whose bands are those strictly inside.
- *Supply is monotone.* Supply(P, h, e) with h ≤ h′ and e′ ≤ e gives Supply(P, h′, e′): the same I, d and x.

### 3.13 Tones, casts, palettes and direct prices

Let t be a script and r a shard.

(a) For a row label i, a slot z of a shape a and a label v of a, pitch(i, z, v) ∈ R is the coordinate of v at z in the repetition i. For a stock slot l, line(l, inl j) = inl(l, j) and line(l, inr j) = inr(l, j) are slots of Pair(r); lift(i, l, v) assigns to each lane of D ⊔ D the least absolute representative in ℤ (Mathlib `ZMod.valMinAbs`) of pitch(i, line(l, lane), v).

(b) A packet p on Label(a) has *tone* if, for every row label i and every slot z, pitch(i, z, ·) ∘ signal has the type site(row of i, cell z) on the station of p's desk, for the frame (ActivationOfProjectedProductsPartII §§1.1 and 1.2). A packet p on Label(Pair r) is *tuned* to an item T if it has tone and Fit(N^10, s^5, desk, lift(i, l, ·) ∘ signal) for every row label i and every stock slot l. Limit(T, b) means that every packet tuned to T has rate ≤ b.

(c) A *cast* x at r is a packet on the alphabet of every slot of cat(r) and a score for each demand; the rate and cost of a slot are the rate and height of its packet; award(j) = request(r, j, score j); the accepted coupons are the awards and pad(a) for vol(a) ≤ M_I (SimultaneousFeasibilityOfPricesPartII §0.6(b)). Meets(x) means: 0 ≤ rate ≤ M_I^4 and 0 ≤ cost ≤ M_I^4 at every slot; rate = cost = 0 at the nil keys; and |score j| ≤ M_I^5 for every demand. A slot is *plain* unless it is a key mark(table G).

(d) **Statement.** Under Meets, (g(r), cat(r), the clock, I, rate, cost, the roll, acceptance) is a palette (SimultaneousFeasibilityOfPricesPartII §0.6(c)), written palette(x).

Route (T1), clause by clause of SimultaneousFeasibilityOfPricesPartII §0.6(c). The clock: wt_K ≥ 0 and Σ_retain wt_K = #retain·wt_K ≤ l. Keys: vol(Pair r) = 2ρ·width ≤ 2G² ≤ M_I (2.8, G ≥ 10^6, G^64 ≤ M_I), and vol(src j) ≤ M_I and vol(nil a) ≤ M_I, reading at r changing no volume. Rates and costs: Meets. Shapes of small volume: for a shape α with vol(α) ≤ M_I, the code of α has a shape isomorphic to α (SimultaneousFeasibilityOfPricesPartII §0.1(a)), its volume is vol(α) ≤ M_I, so it is the shape of a nil key, where rate = cost = 0. Acceptance: pads of shapes of volume ≤ M_I are accepted by definition; accepted coupons have vol(src) ≤ M_I, at most M_I noise keys and |S| ≤ M_I^5, pads having no noise and S = 0.

(e) A *table at r* is a table (SimultaneousFeasibilityOfPricesPartII §0.1(c)) on the token catalog of cat(r) with the clock, as in SimultaneousFeasibilityOfPricesPartII §0.7. For a query q = (c, v, s, test) of cat(r): physical(q) = Q_(cues c)(v, n·s, test retimed by n and pulled back along the signals of the packets)/Z(r) + Σ_i s_i·rate(slot i), where cues(c) is the context of the kit's flow formed by the desks of the packets of the slots of c (PressureLawsAndTaggedPackets §1.7). Direct(x, p) means: p(offer(q)) = physical(q) for every query q with at most M_I^5 slots, all plain (offer sends a key k to seed(k), SimultaneousFeasibilityOfPricesPartII §0.2(c)); and score(j) ≤ −cost(win j) + L·rkey_p(seed(win j)) − 2L·ask(award j, offer, p, single seed(win j)) + dust for every demand j (ask: SimultaneousFeasibilityOfPricesPartII §0.6(b); rkey: SimultaneousFeasibilityOfPricesPartII §0.7; dust: SimultaneousFeasibilityOfPricesPartII §0.5(a)).

*Needs:* §§2.7, 2.8, 2.9 and 3.12; PressureLawsAndTaggedPackets §§1.6 and 1.7; PressureLawsAndTaggedPacketsPartIV §2.2; ActivationOfProjectedProductsPartII §§1.1 and 1.2; SimultaneousFeasibilityOfPricesPartII §§0.1, 0.2, 0.5, 0.6 and 0.7; Mathlib `ZMod.valMinAbs`.

Locators: OAI26lib GA/Tone.lean (Lane, line, pitch, lineLift, Tone, Tuned, Limit), GA/Cast.lean (Script.plain, Cast, rate, cost, award, Meets, palette), GA/Plain.lean (cues, physical, Direct); (d) proved in the collection's Lean development.

*Status:* definitions; (d) T1, proved in the collection's Lean development.

**Checks.**

- *Least absolute representatives.* For k = 2 (R = ℤ/4) the lift sends 0, 1, 2, 3 to 0, 1, 2, −1, twice the least absolute representative lying in (−4, 4]; the representative in {0, 1, 2, 3} would send 3 to 3. At width(a) + w = log 2 the bound of Short is 2, which −1 meets and 3 does not.
- *The register pair fits a key.* With the dial of 2.7 (Checks), where G = 2^30720, M_I = G^64 = 2^1966080 and width = 2·log 2, and the ratio ρ = G, vol(Pair r) = 2ρ·width = 4·log 2·2^30720 ≈ 2^30721.47, below 2G² = 2^61441 and far below M_I: the mark keys meet the palette's bound vol(shape k) ≤ M_I with room to spare.

### 3.14 Lane and slot actions; lyrics

(a) For u : slots × slots → ℤ, slotMul(u) sends a signal x of S(r) to the signal with coordinate Σ_i u′(z, i)·x(i, j) at (z, j), u′ being u with its entries between slots of different colours set to 0; for A : D × D → ℤ, laneMul(A) sends x to the signal with coordinate Σ_k A(j, k)·x(z, k) at (z, j).

**Statement.** slotMul(u) and laneMul(A) are homomorphisms of S(r) (SimultaneousFeasibilityOfPricesPartII §0.1(a)); for a scalar u, slotMul(u) has coordinates Σ_i u(z, i)·x(i, j); slot and lane actions commute; slotMul(identity) = id; slotMul is additive in u; and slotMul(mul(u, u′)) = slotMul(u) ∘ slotMul(u′) when u, u′ and mul(u, u′) are scalars.

Route (T1). Finite sums. The ring of colour functions acts on the slot (z, j) through colour(z) (SimultaneousFeasibilityOfPricesPartII §0.1(a)); u′ mixes only slots of one colour and A only lanes of one slot, so both maps commute with that action. A scalar is colour-preserving, so u′ = u.

(b) For a shape S, Duo(S) = S × S. A *lyric* consists of homomorphisms ua, ub, uc : Duo(S) → S, ac : S → S, x : Duo(S) → Duo(S) and a, b, c, d : S → Duo(S), each 0 unless it is given. For v = (v_X, v_Y, v_A, v_B, v_C, v_D) ∈ Duo(S)^6, with components v_•.1 and v_•.2,

      report(v) = (((v_A.1 − ua(v_X), v_B.1 − ub(v_X)), (v_C.1 − uc(v_X) − ac(v_A.2), v_D.1 − v_B.2)),
                   v_Y + x(v_X) + a(v_A.2) + b(v_B.2) + c(v_C.2) + d(v_D.2)).

For a table p on contexts whose slots are marks with alphabet Label(Duo S), and marks X, Y, A, B, C, D: ent(L, p; X, …, D) is ent_p of the report applied in each repetition, on the context with these six slots (contexts and ent_p: SimultaneousFeasibilityOfPricesPartII §0.1(b), (c)); Echo(L, p, err; X, Y, A, B, C, D) means ent(L, p; X, …, D) ≤ 4·vol(S) + rate_p(Y) + err. The lyrics are:
- mask: ua = first, ub = second, a = first inclusion, b = second inclusion;
- add: ua = ub = uc = first, a = b = second inclusion, c = −second inclusion;
- slide(φ, ψ): ua = first, ub = ψ ∘ first, a = second inclusion ∘ φ, b = −second inclusion;
- square: ua = ub = first, ac = id, c = second inclusion, d = −second inclusion.

face(p, A, f) = ent_p(single A, f in each repetition). IsGraph(p, err, A) means rate_p(A) ≤ vol(S) + err and vol(S) ≤ face(p, A, first) + err; Active(p, err, A) means vol(S) ≤ face(p, A, second) + err. Keeps(X, Y, A, B) = Echo(mask; X, Y, A, B, A, A); Adds(A, B, C) = Echo(add; A, A, A, B, C, A); Slides(φ, ψ, A, B) = Echo(slide(φ, ψ); A, A, A, B, A, A); Squares(A, B, C, D) = Echo(square; A, A, A, B, C, D).

*Needs:* §§1.2 and 2.8; SimultaneousFeasibilityOfPricesPartII §0.1.

Locators: OAI26lib ER/Arrow/Lane.lean (slotMul, laneMul, slotMul_coord, laneMul_coord, slot_lane_comm, slotMul_identity, slotMul_add, slotMul_mul), ER/Arrow/Lyric.lean (Duo, Report, Lyric, ent, Echo, mask, add, slide, square, face, IsGraph, Active, Keeps, Adds, Slides, Squares); (a) proved in the collection's Lean development.

*Status:* definitions; the statement of (a) T1, proved in the collection's Lean development.

**Checks.**

- *A colour-mixing u acts as its colour part.* For two slots of different colours and u the swap, u′ = 0 and slotMul(u) = 0; the definition without the colour trim would not commute with the action of the colour ring, since the indicator of one colour would be moved onto the other.
- *The add report.* For add, report(v) = (((v_A.1 − v_X.1, v_B.1 − v_X.1), (v_C.1 − v_X.1, v_D.1 − v_B.2)), v_Y + (0, v_A.2 + v_B.2 − v_C.2)): the term in the second coordinate is the defect of additivity of the second coordinates of A, B and C. With c the second inclusion instead of its negative, it would be v_A.2 + v_B.2 + v_C.2, which no table of a + b makes small.

### 3.15 Voices, shows, houses and Audience

Let t be a script, r a shard and p a table at r.

(a) lyr(p) = p ∘ read(r) is a table on contexts of marks. PlainSum(p, u, φ) is the ent of lyr(p), on two copies of mask(u), of the map (x, y) ↦ y + (slotMul(φ)x.1, slotMul(φ)x.2) applied in each repetition.

(b) Voice(p), with error s unless another error is said, means, for all signed cell tables a, b, c, d:
- graph: IsGraph(lyr p, s, table(a));
- add: Adds(table a, table b, table(a + b)) whenever a + b is a signed cell table;
- lane: Slides(laneMul A, laneMul A, table a, table a) for every A : D × D → ℤ;
- post: Slides(slotMul φ, id, table a, table post(φ, a)) for every scalar φ with post(φ, a) signed;
- pre: Slides(id, slotMul φ, table pre(a, φ), table a) for every scalar φ with pre(a, φ) signed;
- missing: Slides(id, 0, table a, table a) whenever Missing(a);
- square: Squares(table a, table b, table c, table d) whenever Square(c, a, d, b);
- keeps: for u ∈ U and b with Limit(item u, b), Keeps(lyr p, b − rate_(lyr p)(mask u) + s; mask u, mask u, table a, table a);
- keepsSlot: PlainSum(p, u, φ) ≤ b + s for every scalar φ and such u and b;
- active: Active(lyr p, tol·vol(S r) + s, table a) whenever tol ≥ 0 and Ready(tol, a).

By 1.2 (API), post(φ, a) and pre(a, φ) are signed for every scalar φ, so the clauses post and pre apply to every scalar.

(c) For a cast x with Meets, extra(x) gives every menu the set {p : Direct(x, p) and Voice(p)}. Quality(x) means: every key's packet has tone; the auxiliary packets are those of the sidecar; mask(none) has rate vol(Pair r) and cost 0; every table mark has rate vol(S r) and cost 0; and for u ∈ U the packet of mask(u) is tuned to item u, with e_u ≤ rate + 1/N and cost ≤ h_u + 1/N. A *show* of t is a shard r, a cast x at r with Quality and Meets, and the contract of (palette(x), extra(x)) (menus, extras and the contract: SimultaneousFeasibilityOfPricesPartII §0.7(a), (h)). Booking(t) means that t has a show.

(d) Assume WAPI. A *house* of a theater is an estate of its kit (PressureLawsAndTaggedPacketsPartIV §2.2) together with, for all reals D, Z > 0, the activation inequality (ActivationOfProjectedProductsPartII §4.15(c)) in spaceAt(D, Z); so the activation inequality holds in every space(r).

(e) Assume WAPI. *Audience* is the proposition that every script whose theater has a house has a booking. The realization theorem, stated in SimultaneousArithmeticRealizationPartV in its section 24(c) of the family's numbering, proves Audience under WAPI and PrismAPI; a script's only hypothesis there is a house.

*Needs:* §§1.2, 2.8, 2.9, 3.12, 3.13 and 3.14; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIV §2.2; ActivationOfProjectedProductsPartII §§2.6 and 4.15; SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.7.

Locators: OAI26lib GA/Voice.lean (Voice and its clauses), GA/Contract.lean (Cast.extra, Cast.Quality, Show, Booking), GA/House.lean (Theater.House, Theater.House.atSpace, Audience). OAI26TSF Theorem 9.27 (p. 260) is compared in 5.20.

*Status:* definitions.

**Checks.**

- *A house reaches every shard.* space(r) = spaceAt(n, Z(r)) with n > 0 and Z(r) > 0 (2.9), so the clause of (d) at (D, Z) = (n, Z(r)) gives the activation inequality in space(r) for every shard r.
- *Quality pins the register rates.* A table mark has rate vol(S r) = ρ·width (2.8), half the rate vol(Pair r) = 2ρ·width of mask(none); a cast giving every mark the rate of the pair would violate Quality.

### Examples

The bands of a stripe at trims 0 and log 1.2 (3.12, Checks); the lift on ℤ/4 (3.13, Checks); the report of the lyric add (3.14, Checks).

### Dependencies

3.12 needs 1.2, 2.7, 2.8, 2.9, PressureLawsAndTaggedPackets §§1.1, 1.5, 1.7 and 1.9, PressureLawsAndTaggedPacketsPartIV §2.2 and SimultaneousFeasibilityOfPricesPartII §§0.1, 0.2, 0.4 and 0.6. 3.13 needs 2.7, 2.8, 2.9, 3.12, PressureLawsAndTaggedPackets §§1.6 and 1.7, PressureLawsAndTaggedPacketsPartIV §2.2, ActivationOfProjectedProductsPartII §§1.1 and 1.2 and SimultaneousFeasibilityOfPricesPartII §§0.1, 0.2, 0.5, 0.6 and 0.7. 3.14 needs 1.2, 2.8 and SimultaneousFeasibilityOfPricesPartII §0.1. 3.15 needs 1.2, 2.8, 2.9, 3.12, 3.13, 3.14, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIV §2.2, ActivationOfProjectedProductsPartII §§2.6 and 4.15 and SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.7.

## Layer 4: hosts and uniform fees

Two further terms of the collection's top-level assemblies. A host of a number field is the data a house needs, with a tripods datum: costs, a kit with an estate, a chart and the activation inequality in every studio; hosts exist on the star scene once it has modular prices. Scores collect the pressure laws, the harvest and the packet estimates of the setup of a kit; one constant serves every host of every Galois field containing a square root of −1, and each such host carries the effective prime count.

### 4.16 Hosts and hospitality

Assume WAPI throughout this section (estates are defined under it).

(a) For a number field K Galois over ℚ and d ∈ ℕ, a *host of (K, d)* consists of a scene S, costs C over (S, K) (PressureLawsAndTaggedPacketsPartII §1.3), a kit of C, a chart of S on Axis(d) (PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10(f)), a tripods datum on S on the seven axes {0, …, 6} (ArithmeticTensorProductFormulaPartX §4.3), an estate of the kit (PressureLawsAndTaggedPacketsPartIV §2.2), and, for all reals D, Z > 0, the activation inequality (ActivationOfProjectedProductsPartII §4.15(c)) in the studio (K, S, C, kit, chart, D, Z) (ActivationOfProjectedProductsPartII §2.6(a)). A host of (K, d) gives a house (3.15(d)), its estate and its activation inequalities, to every theater whose field, scene, costs, kit and chart are those of the host. *Hospitality* is the proposition that for every number field K Galois over ℚ containing a square root of −1 and every d ∈ ℕ, a host of (K, d) exists.

(b) **Theorem.** If the star scene over ℕ (ArithmeticTensorProductFormulaPartX §3.3) has modular prices (ArithmeticTensorProductFormulaPartX §2.5), Hospitality holds.

(c) **Hosts over every number field and every finite set of axes.** For a number field K, not necessarily Galois, and a finite set ι, a *host of (K, ι)* is defined as in (a) with a chart of S on ι in place of a chart on Axis(d); a host of (K, d) is a host of (K, Axis(d)) for K Galois.
- (i) If the star scene over ℕ has modular prices, every number field K and every finite set ι have a host of (K, ι) whose scene is the star scene over ℕ.
- (ii) Every number field K and every finite set ι have a host of (K, ι) whose scene is the star scene over ℕ, WAPI being the theorem PressureLawsAndTaggedPacketsPartIII §4.9(d).

(b) is the case of (i) where K is Galois over ℚ with a square root of −1 and ι = Axis(d).

Route.
- (b), (c)(i) (T1 given cited). Fix K and ι. ActivationOfProjectedProductsPartIV §2.8(b) gives costs C over (star scene, K) such that, at every prime p and every ring map v : K → ℂ_p, some arena of C at v is a bank (ActivationOfProjectedProductsPartIV §1.1(d)); a choice of one at each (p, v) gives Arenas for C (PressureLawsAndTaggedPacketsPartIII §1.2), and PressureLawsAndTaggedPacketsPartIV §2.2(a) gives a kit of C with an estate. The chart is the chart of ArithmeticTensorProductFormulaPartX §3.2 along an injection of ι into ℕ, with the lines line_(0,1) on every axis; it is an apartment of the star scene (ArithmeticTensorProductFormulaPartX §3.2(ii)), hence a chart. The tripods datum is that of ArithmeticTensorProductFormulaPartX §4.3(b). ℂ_2 is algebraically closed of characteristic 0, so K has a ring map v into ℂ_2 (Mathlib `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`); ActivationOfProjectedProductsPartV §3.14(d) at v and the bank arena there gives the activation inequality in every studio with field K, scene the star scene and costs C, for every kit, every chart and all D, Z > 0, by one proof. Neither the Galois hypothesis nor the square root of −1 is used.
- (c)(ii) (T1). (i), with WAPI from PressureLawsAndTaggedPacketsPartIII §4.9(d) and the modular prices of the star scene from ArithmeticTensorProductFormulaPartX §4.2(a).

*Deep terms:* WAPI; the hypothesis on the star scene, which ArithmeticTensorProductFormulaPartX §4.2(a) proves and the collection's top-level production supplies (ER/Production.lean).

*Needs:* §§1.1, 2.9 and 3.15; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9; PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10; ArithmeticTensorProductFormulaPartX §§2.5, 3.2, 3.3, 4.2 and 4.3; ActivationOfProjectedProductsPartII §§2.6 and 4.15; ActivationOfProjectedProductsPartIV §§1.1 and 2.8; ActivationOfProjectedProductsPartV §3.14; Mathlib `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`.

Locators: OAI26lib AM/Host.lean (ConcertHost, Hospitality), ER/Apex/Hospitality.lean (hospitality, and its chart along an enumeration of any finite type), ER/Star/Spec.lean (Goal, tripods), ER/Production.lean. No statement of the manuscripts names hosts (5.20).

*Status:* (a) and the host of (c) definitions; (b) T1 given cited, proved in the collection's Lean development; (c)(i) T1 given cited; (c)(ii) T1.

**Checks.**

- *Fields outside Hospitality.* ℚ(√2) is Galois over ℚ and contains no square root of −1, since it has a real embedding: Hospitality says nothing about it, while (c)(ii) gives it a host on every finite set of axes. ℚ(2^(1/3)) is not Galois over ℚ; it has hosts by (c)(ii), but no theater has it as its field (2.9).
- *The chart needs two lines per axis.* The chart with r = s on an axis sends 1 and −1 to the same grove and is no apartment (ArithmeticTensorProductFormulaPartX §3.2, Checks); the route takes the lines line_(0,1).

### 4.17 Scores and uniform fees

Let P be a setup over (K, S) (PressureLawsAndTaggedPackets §1.9).

(a) Score(P, K0) means Laws(P) (PressureLawsAndTaggedPackets §2.5), Harvest(P) (PressureLawsAndTaggedPackets §2.6) and Packets(P, K0/10^8) (PressureLawsAndTaggedPackets §2.12). Assume WAPI. Uniform(K0) means: for every number field K Galois over ℚ containing a square root of −1, every d ∈ ℕ and every host h of (K, d) (4.16(a)), Score(setup of h's kit, K0).

(b) Packets(P, C) and C ≤ C′ give Packets(P, C′).

(c) **Theorem.** Assume PrismAPI and WAPI. Hospitality gives: some K0 ≥ 10^12 has Uniform(K0); and P(1/2) (RankAndOrderOfVanishing §4.1).

(d) **The uniform fees without Hospitality.** Assume PrismAPI and WAPI.
- (i) There is K0 ≥ 10^12 such that, for every number field K Galois over ℚ containing a square root of −1, every finite set ι and every host h of (K, ι) (4.16(c)), Score(setup of h's kit, K0). In particular Uniform(K0).
- (ii) For every number field K Galois over ℚ containing a square root of −1, every finite set ι and every host of (K, ι), P(1/2) holds.

(c) follows from (d): (i) gives Uniform(K0), and Hospitality gives a host of (ℚ(i), Axis(1)), where ℚ(i) is the splitting field of X² + 1 over ℚ, Galois with a square root of −1 (PressureLawsAndTaggedPacketsPartXII §4.15(a)), at which (ii) gives P(1/2).

Route.
- (b) (T1). In both clauses of PressureLawsAndTaggedPackets §2.12 the constant enters only the bound on the height h of the batch (PressureLawsAndTaggedPackets §1.10), through m²μ_b·C·log(2/ℓ_b) and m·μ_b·C·g⁶/ℓ_b (times n_F in the second clause), with m > 0, μ_b > 0, ℓ_b > 0 and g ≥ 1; and log(2/ℓ_b) ≥ 0, since ℓ_b = log(b/a) ≤ b/a ≤ 2 when b ≤ 2a. So a batch that serves C serves C′.
- (d)(i) (T1 given cited), the library's steps in order.
  1. For every Galois F, every scene and every setup with Laws and Harvest: Rebates (PressureLawsAndTaggedPacketsPartIV §3.7(a), under PrismAPI; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors (PressureLawsAndTaggedPackets §2.5) contains Probing, and the flow laws through Grading).
  2. Laws, Harvest and Rebates give Gaussian (PressureLawsAndTaggedPacketsPartIV §4.9(b), from Sensors) and, under WAPI, Destruction (PressureLawsAndTaggedPackets §5.8).
  3. The gate step: some C ≥ 1 has Engines(P, C) (PressureLawsAndTaggedPackets §2.10) for every number field F Galois over ℚ, every scene with a tripods datum on seven axes and every setup over it with Laws (PressureLawsAndTaggedPacketsPartX §4.11(b), from PrismAPI and its three other premises Local, DigitSupply and Layouts, which have closed terms by PressureLawsAndTaggedPacketsPartX §4.11(c)).
  4. PressureLawsAndTaggedPacketsPartXII §4.15(b) at this C gives D ≥ 1, depending on C only; put K0 = max(10^8·D, 10^12).
  5. At a host h of (K, ι), K Galois with a square root of −1: Laws for the setup of h's kit from the four classes of its estate (PressureLawsAndTaggedPacketsPartIV §2.3, Sensors using that K is Galois); Harvest by PressureLawsAndTaggedPacketsPartIV §3.6(b), with the qualitative prime number theorem (Mathlib `Chebyshev.tendsto_theta_div_atTop`); steps 1–3 with h's tripods datum; then PressureLawsAndTaggedPacketsPartXII §4.15(b) gives Packets(P, D) and P(1/2), and (b) with D ≤ K0/10^8 gives Score(P, K0).

  Laws, Harvest, Rebates, Gaussian and Destruction for the setup of a kit with an estate are together PressureLawsAndTaggedPacketsPartIV §4.12(a), whose arenas are those of the estate.
- (d)(ii) Step 5 at the host.
- (c) (T1 given cited) as said after (d).

Of a host, the route uses only the estate, with its arenas, and the tripods datum: the chart and the activation inequality do not enter, which is why (d) holds over every finite set of axes. Uniform(K0) still asks K Galois with a square root of −1: PressureLawsAndTaggedPacketsPartXII §4.15(b) gives one constant D only over the fields with a ring map from ℚ(i), and Sensors and the harvest need K Galois.

*Deep terms:* PrismAPI and WAPI; Hospitality, which 4.16(b) proves from the star scene; the step on the zeros of the library's own zeta functions inside Destruction (PressureLawsAndTaggedPackets Layers 3–5) and in PressureLawsAndTaggedPacketsPartXII §4.15(b), on which P(1/2) rests. P(1/2) is carried out of (c) and (d)(ii); it is not proved by this roadmap. The collection's top-level production applies (c) to the term of 4.16(b) (ER/Production.lean).

The monotonicity (b) belongs with the packet estimates of PressureLawsAndTaggedPackets §2.12; it is stated here.

*Needs:* §4.16; PressureLawsAndTaggedPackets §§1.9, 1.10, 2.1, 2.5, 2.6, 2.7, 2.8, 2.10, 2.11, 2.12 and 5.8; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §§2.3, 3.6, 3.7, 4.9 and 4.12; PressureLawsAndTaggedPacketsPartX §4.11; PressureLawsAndTaggedPacketsPartXII §4.15; RankAndOrderOfVanishing §4.1; Mathlib `Chebyshev.tendsto_theta_div_atTop`.

Locators: OAI26lib AM/Score.lean (Score, Uniform), AM/Toll.lean (toll_log, toll), AM/Fees.lean (fees), RC/Sharp/Flowering.lean (the statements of the four steps). OAI26BSD Proposition 3.43 (p. 63) is compared in 5.20.

*Status:* (a) definitions; (b) T1; (c) T1 given cited, proved in the collection's Lean development; (d) T1 given cited.

**Checks.**

- *Why b ≤ 2a.* For the band (1, 2), ℓ_b = log 2 ≈ 0.693147 and log(2/ℓ_b) ≈ 1.059660 ≥ 0. For the band (1, 100), which b ≤ 2a excludes, ℓ_b ≈ 4.605170 and log(2/ℓ_b) ≈ −0.834032 < 0: for large m the coefficient m·μ_b·(m·log(2/ℓ_b) + g⁶/ℓ_b) of C would be negative, and a larger constant would give a smaller height bound.
- *The uniform constant.* For D = 5, K0 = max(5·10^8, 10^12) = 10^12 and K0/10^8 = 10^4 ≥ D; for D = 10^5, K0 = 10^13 and K0/10^8 = 10^5 = D. In both cases D ≤ K0/10^8, which step 5 needs.

### Examples

The fields ℚ(√2) and ℚ(2^(1/3)) against Hospitality (4.16, Checks); the uniform constant at D = 5 and D = 10^5 (4.17, Checks).

### Dependencies

4.16 needs 1.1, 2.9, 3.15, PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartII §1.3, PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9, PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10, ArithmeticTensorProductFormulaPartX §§2.5, 3.2, 3.3, 4.2 and 4.3, ActivationOfProjectedProductsPartII §§2.6 and 4.15, ActivationOfProjectedProductsPartIV §§1.1 and 2.8 and ActivationOfProjectedProductsPartV §3.14; its clause (c)(ii) is the one that needs PressureLawsAndTaggedPacketsPartIII §4.9 and ArithmeticTensorProductFormulaPartX §4.2. 4.17 needs 4.16, PressureLawsAndTaggedPackets §§1.9, 1.10, 2.1, 2.5, 2.6, 2.7, 2.8, 2.10, 2.11, 2.12 and 5.8, PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartIV §§2.3, 3.6, 3.7, 4.9 and 4.12, PressureLawsAndTaggedPacketsPartX §4.11, PressureLawsAndTaggedPacketsPartXII §4.15 and RankAndOrderOfVanishing §4.1; its clause (b) needs PressureLawsAndTaggedPackets §§1.10 and 2.12 only.

## Layer 5: far targets

A rectangle of slopes far from the vertical, fed by a broad source cut into tiles: the targets of a sector, the problem that feeds λ copies of a source through a multiplier sector into the sector, the tiles of the source with their radii and mass bounds, the rows of each tile, the fuel sector and its range, and the activation supply, which gives every sector with a target a multiplier sector that activates. The layer closes with the comparison of this part with the manuscripts.

### 5.18 Far targets

Let e be a dial (2.7); ι = Axis(d); U = s^(−20), θ = s^(−100), q = s^20, ν = ε^6 and λ = ⌈ε^(−4000)⌉; for a sector Z, m_Z = ⌈λ/mass(Z)⌉.

(a) source = rect(0, all widths 2U). For sectors Y and Z, problem(Y, Z) is the activation problem on ι (ActivationOfProjectedProductsPartII §4.14(a)) with inputs Fin λ, multipliers Fin m_Z × Fin λ, outputs Fin m_Z, input sectors source, multiplier sectors Y and output sectors Z, and an edge (x, y, z) exactly when y = (z, x). A *target* for Z is a pair c, w ∈ ℝ^ι with Z = rect(c, w), some c_i ≥ s^(−500), every |c_i| ≤ 1/ε and every w_i ∈ [ε, 1]. Good(Y, Z) means that problem(Y, Z) has range [(1 − q)ν, (1 + q)ν] and activates at (ε^(−100), (1 − s^10)·λ·mass(source)·log 2) (ActivationOfProjectedProductsPartII §4.14(c)).

**Statement.**

(b) ε^(−4000) ≤ λ ≤ 2ε^(−4000); λ ≤ m_Z·mass(Z) ≤ (1 + s^10)·λ; and m_Z ≤ ε^(−5000) if mass(Z) ≥ ε^100. For a target (c, w) let n_i = ⌈2U(1 + θ)/w_i⌉, keys k ∈ Π_i Fin n_i, side_i = 2U/n_i, centre(k)_i the knot k_i of (2U, n_i) (ActivationOfProjectedProductsPartII §4.14(e)) and tile(k) = rect(centre(k), side). Then (1 + θ)·side_i ≤ w_i; side_i ≤ s^100; (1 − s^40)·w_i ≤ θ·side_i; ε² ≤ side_i; |centre(k)_i| + side_i/2 ≤ U; source ⊆ ⋃_k tile(k), so mass(source) ≤ Σ_k mass(tile(k)); the tiles have pairwise disjoint interiors, and Σ_k mass(tile(k)) ≤ 1.

(c) over(c) = (1 + s^50)·|dir c|. If |p_k − dir(c)_k| ≤ s^60·|dir c| for every k ∈ {∗} ⊔ ι, then (1 − s^40)·over(c) ≤ |p| ≤ over(c). If K = rect(c, w) with w > 0 and every slope x of K has dir(x) so close to dir(c), then dens(over c)·Π_i w_i ≤ mass(K) and (1 − s^30)·mass(K) ≤ dens(over c)·Π_i w_i. For a target, Rx(k) = over(centre k) ≤ s^(−25), Ry = over(c), |dir c| ≥ s^(−500) and Ry/Rx(k) ≥ s^(−300); (1 − s^30)·mass(Z) ≤ dens(Ry)·Π_i w_i; and tile(k) has the two bounds of K with over(centre k) = Rx(k).

Route (T1).
- (b) λ ≤ ε^(−4000) + 1; λ ≤ m_Z·mass(Z) ≤ λ + mass(Z) ≤ λ + 1 ≤ (1 + s^10)·λ, as λ ≥ s^(−10); (1 + s^10)·2ε^(−4000)/ε^100 ≤ ε^(−5000). The ceiling gives n_i·w_i ≥ 2U(1 + θ) and n_i·w_i ≤ 2U(1 + θ) + w_i; so side ≤ w/(1 + θ) ≤ 1/θ = s^100; (1 − s^40)·w·n ≤ 2Uθ because s^40·2Uθ = 2s^(−80) ≥ 3U ≥ 2U + w; θ·side ≥ (1 − s^40)·w ≥ ε/2 gives side ≥ εs^100/2 ≥ ε². Knots: ActivationOfProjectedProductsPartII §4.14(e) at width 2U (the bound, the cover and the separation of knots, coordinate by coordinate). Masses are those of interiors, boundaries being null (PressureLawsAndTaggedPacketsPartIV §5.10(b)), and the angular measure has total mass 1.
- (c) ||p| − |dir c|| ≤ |p − dir c| ≤ √(d + 7)·s^60·|dir c| ≤ s^59·|dir c|, as d + 7 ≤ s^(−2); and (1 − s^59) ≥ (1 − s^40)(1 + s^50), 1 + s^59 ≤ 1 + s^50. (A↓) of 1.5(o) at R = over(c); (A↑) at R = (1 − s^40)·over(c), with dens((1 − s^40)R′) = dens(R′)·(1 − s^40)^(−(d+8)) and (1 − s^40)^(d+8) ≥ 1 − (d + 8)s^40 ≥ 1 − s^30 (Mathlib `one_add_mul_le_pow`). |dir(centre k)| ≤ √(1 + (d + 6)U²) ≤ s^(−1)·U = s^(−21), so Rx(k) ≤ 2s^(−21) ≤ s^(−25); |dir c| ≥ c_i ≥ s^(−500), so Ry/Rx(k) ≥ s^(−475); for Z, |x_i − c_i| ≤ 1/2 ≤ s^60·|dir c|, and for a tile, side_i/2 ≤ s^100 ≤ s^60·|dir(centre k)|.

*Needs:* §§1.5 and 2.7; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII §4.14; Mathlib `Nat.ceil`, `one_add_mul_le_pow`.

Locators: OAI26lib HU/API.lean (U, source, l, m, q, problem, Target, Good, l_lower, l_upper, m_lower, m_upper, m_bdd), HU/Tiles.lean (n, Key, side, center, tile, side_upper, side_small, side_lower, side_eps, center_le, cover, apart, tiles_lower, tiles_upper), HU/Radii.lean (over, near, sandwich, Rx, Ry, rx_small, far_c, ratio_min, target_upper, tile_mass), ER/Apex/ACT/Knot.lean (knot, tangent). OAI26TSF Definition 8.8 (p. 170) is compared in 5.20.

*Status:* definitions; (b) and (c) T1.

**Checks.**

- *Tiles in one coordinate.* For the arithmetic alone (outside the dial's range), take 2U = 4, θ = 1 and w_i = 1: n_i = ⌈4·2/1⌉ = 8, side_i = 1/2 = w_i/(1 + θ), the knots are −7/4, −5/4, …, 7/4, and the eight intervals [knot − 1/4, knot + 1/4] cover [−2, 2] with disjoint interiors.
- *The count.* At mass(Z) = ε^100, m_Z ≤ (1 + s^10)·2ε^(−4100) ≤ ε^(−5000), as 2(1 + s^10) ≤ ε^(−900).

### 5.19 The activation supply of a far target

Fix a target (c, w) of a sector Z (5.18).

(a) A(k) = (Ry/Rx(k))^(d+8)/θ^(d+7) ≥ θ; (1 − s^30)²·A(k)·θ·mass(Z) ≤ mass(tile(k)); rows(k) = ⌊λ·mass(tile k)/mass(Z)⌋ ≥ (1 − q)·λ·(1 + θ)·(1 + A(k)); and Σ_k rows(k) ≤ m_Z, so a chosen injection rowMap sends the pairs (k, r) with r < rows(k) into Fin m_Z.

(b) Put F = s^(−30) and fuel = rect(c/ν, all widths 2F/ν), whose cone is {p : p_∗ ≥ 0, |p_i − (p_∗/ν)·c_i| ≤ (p_∗/ν)·F for every i}. problem(fuel, Z) has range [(1 − q)ν, (1 + q)ν].

(c) **Theorem (activation supply).** Good(fuel, Z). So every sector with a target has some Y with Good(Y, Z). For a good cell x of the dial's environment, (center(x), width(x, 0)) is a target for cellSector(x).

Route.
- (a) (T1). Ry/Rx(k) ≥ s^(−300) ≥ θ gives A(k) ≥ θ. (1 − s^30)·mass(Z) ≤ dens(Ry)·Π w (5.18(c)); (1 − s^30)·Π w ≤ θ^(d+6)·Π side, by (1 − s^40)·w_i ≤ θ·side_i and (1 − s^40)^(d+6) ≥ 1 − s^30 (Mathlib `one_add_mul_le_pow`); dens(Ry)·A(k)·θ^(d+7) = dens(Rx(k)); and dens(Rx(k))·Π side ≤ mass(tile(k)) (5.18(c)). Then (1 − q)(1 + θ)(1 + A) + 1 ≤ (1 − s^30)²·A·θ, from (1 − s^30)² ≥ 1 − q/2 (4s^30 ≤ q), qθ = s^(−80) ≥ 10 and A ≥ θ ≥ 1, and the floor loses at most 1. Σ_k rows(k) ≤ λ·Σ_k mass(tile k)/mass(Z) ≤ λ/mass(Z) ≤ m_Z by 5.18(b).
- (b) (T1). The cone of a rectangle (PressureLawsAndTaggedPacketsPartIV §5.10(a)). At the coordinate i with c_i ≥ s^(−500), a point x of the source cone and y of the fuel cone with x + y in the cone of Z and (x + y)_∗ = 1 have |x_i| ≤ x_∗U ≤ U ≤ F (x_∗ ≤ 1), |y_i − β·c_i| ≤ β·F with β = y_∗/ν, and |x_i + y_i − c_i| ≤ 1/2. With q·c_i ≥ s^(−480) ≥ 10F this gives β(c_i − F) ≤ c_i + 2F ≤ (1 + q)(c_i − F) and β(c_i + F) ≥ c_i − 2F ≥ (1 − q)(c_i + F).
- (c) (T2, the side conditions among powers of s and ε being the library's). The matrix certificate (ActivationOfProjectedProductsPartII §4.14(c)) has the trivial grouping; the specification (q, h = ε^4, ν, P = ε^(−10), axes {∗}); and for each key k a block with columns Fin λ, rows Fin rows(k), one lane, groups x(i) = i, y(r, i) = (rowMap(k, r), i), z(r) = rowMap(k, r), t = θ, C = dir(centre k), D = (ν, c − centre(k)), widths (h, (1 − s^40)·side), radii Rx(k) and Ry, χ(p) = p_∗/ν, and scores Σ_i (2·centre(k)_i·p_i − centre(k)_i²) on inputs and outputs and Σ_i 2·centre(k)_i·p_i on multipliers, so that the score identity holds. Then θ ≤ P; the radii by 5.18(c); on the multiplier box |p_∗ − ν| ≤ (h/8)·ν (its width at ∗ is 6h/P), which gives the clauses on χ and on the vertical; the boxes lie in the cones of source, fuel and Z; P^200·ε^(−100) ≤ λ; the rows by (a); a violating triple selects one tile (rowMap injective gives equal multiplier and output blocks, and then the tangent scores at the knots give the input block, ActivationOfProjectedProductsPartII §4.14(e)); the claim of a block is λ·dens(Rx(k))·Π((1 − s^40)·side) ≥ (1 − s^30)²·λ·mass(tile(k)), and (1 − 10^4·q)(1 − s^30)² ≥ 1 − s^10 with Σ_k mass(tile k) ≥ mass(source) gives the claim of Good. The target of a good cell is 1.4(a)–(b).

*Needs:* §§1.4, 1.5 and 5.18; PressureLawsAndTaggedPacketsPartIV §5.10; ActivationOfProjectedProductsPartII §4.14; Mathlib `Nat.floor`, `one_add_mul_le_pow`.

Locators: OAI26lib HU/Rows.lean (A, Amin, prod_width, relative, rows, rows_ge, rowMap), HU/Fuel.lean (F, source_cone, fuel, fuel_cone, share, range_problem), HU/Plan.lean (spec, the boxes and their covers), HU/Jump.lean (cert, block, valid, claim, good, exists_good), HU/Cell.lean (targetCell); (c) proved in the collection's Lean development. OAI26TSF Definition 8.8 (p. 170).

*Status:* (a), (b) T1; (c) T2, proved in the collection's Lean development.

**Checks.**

- *The far coordinate is needed.* At a coordinate with c_i = 0, the three bounds of the route of (b) say |x_i| ≤ U, |y_i| ≤ βF and |x_i + y_i| ≤ 1/2, which hold for every β ≥ 0 at y_i = −x_i: they do not bound β. The target asks one c_i ≥ s^(−500) for this reason.
- *A(k) at the least ratio.* At Ry/Rx(k) = s^(−300), A(k) = s^(−300(d+8) + 100(d+7)) = s^(−(200d + 1700)) ≥ s^(−100) = θ.

### 5.20 What the manuscripts state

OAI26TSF by printed number; one line for each difference; no status.

1. Definition 8.2, "Cells, boxes and stacks" (p. 167), with Definition 8.1, "Slope and angular mass" (p. 167), which allows between 1 and 10·log d tags: cubes of side ε, the H-interval [0, ε], other tags centred at integers of size at most d, ballast endpoints on the ε-grid. A cell here (1.1(c)) has a real level, six real tags with |τ| ≤ d, and a ballast rectangle with widths in [1/M, s^1000] within s^1000 of the level; the constants of 1.5(c) depend on the six tags (the route of 1.5(c) gives ε^100 for at most 95 tags).
2. Definition 8.3, "Multiplier sector" (p. 168): vertical δ(1 ± S^(−1/2)), active tag within ε of a signed unit, inactive tags within ε·S^(−1/2). A brick here (1.1(d)) has the vertical within δs^10 and the tags within εs^10, relative to the travel.
3. Definition 8.4, "Paths between cells", and the paragraphs after it (p. 168): factors 1 + O(ε) and trimmed intermediate slopes. 1.6 gives |T − 1| ≤ ε/s with the vertical within relative error s^8, and 2.11(e) the intermediate cones.
4. Definition 8.5, "Scalar and gate arrows" (p. 169): integer linear forms in labels of bit length O(e_21) and integer matrices as scalar arrows. Here a table has one coefficient in {−1, 0, 1} per label (≥ 0 in Ready), and scalars are signed colour-preserving partial permutations (1.2(a)).
5. Definition 8.6, "Square law for two multipliers" (p. 169): a coefficient test on tiles cut at all cell boundaries. Vote (1.2(c)) asks a common coefficient, Apart intermediate rectangles and coverage of trimmed two-step paths, and the identity itself is the clause square of a voice (3.15(b)).
6. Definitions 8.7, "Activation test", and 8.8, "Terminal batch" (p. 170). Ready (1.2(e)) asks matrix activation for every set of repetitions D, recentring h ∈ [−1, 1]^D and N with #D·N ≤ s^(−10). Definition 8.8 takes copies of an input and an output box in a fixed ratio and labels of width t times the input widths, with d^(−2) ≤ t ≤ 2; the blocks of 5.19 have t = θ = s^(−100), one far rectangle being fed by a broad source cut into tiles.
7. Theorem 9.27, "Simultaneous arithmetic realization" (p. 260): for all large ordinary d, one finite list of pressure systems and one repetition count with the hypotheses of Theorem 9.9 (p. 238), its condition Q7 and an absorption bound. Audience (3.15(e)) is per script, with one kit and a house, returns a show (the conclusion of Theorem 9.9 composed in), allows any dial (the manuscript takes e_99 ≤ n ≤ e_101 and M = exp(d^0.001)), and asks #retain·wt_K ≤ l, where the manuscript asks at most M places of total weight at most e_14 with weights [K_v : ℚ_q]/[K : ℚ] and bounds on the degree, the root discriminant and the costs of a basis, none of which a theater has.
8. Definition 9.28, "Wires on angular cells" (p. 260): volume ω/W and capacity volume·k·log 2/n. The grid mass ω·width/W of 2.8 is that capacity, with ω averaged over 2N rows with H-offsets ±ε/s^100, entropies divided by E(r) = n·#(r × rows)·W and heights by n·E(r) (the manuscript: nrW and n²rW).
9. Definitions 9.29, "Bounded gates", and 9.30, "Graph primitive of a gate" (p. 262), and the tiers of Section 9.4: a script here has a table mark for every table and voice clauses at signed cell tables only; the definitions of 3.12–3.15 have no tiers.
10. No statement of the manuscripts names hosts. OAI26BSD Proposition 3.43, "Uniformity in the coefficient field" (p. 63), checks the field bounds of OAI26TSF Theorem 9.27 and transfers the packet estimate with the field as a parameter. Uniform(K0) (4.17(a)) is one constant for every Galois K with a square root of −1, every d and every host; the fees also return P(1/2); and the proof of 4.16(b) does not use the square root of −1.

*Needs:* §§1.1, 1.2, 1.5, 1.6, 2.8, 2.11, 3.15, 4.16, 4.17 and 5.19.

*Status:* comparison.

### Examples

The tiles of one coordinate (5.18, Checks); the coordinate with c_i = 0, at which the fuel range fails to be pinned (5.19, Checks).

### Dependencies

5.18 needs 1.5, 2.7, PressureLawsAndTaggedPacketsPartIV §5.10 and ActivationOfProjectedProductsPartII §4.14. 5.19 needs 1.4, 1.5, 5.18, PressureLawsAndTaggedPacketsPartIV §5.10 and ActivationOfProjectedProductsPartII §4.14. 5.20 compares 1.1, 1.2, 1.5, 1.6, 2.8, 2.11, 3.15, 4.16, 4.17 and 5.19 with the manuscripts.

## Downstream consumers

The roadmaps below are planned consumers; they cite this roadmap by the numbering of the Conventions.
- *SimultaneousArithmeticRealizationPartII* uses cells, signed cell tables, scalars, Missing, Square and Ready (1.1, 1.2), the sectors of cells and bricks (1.4), the shares of a table term (1.6(g)), dials, stages, theaters, wires with their sites, see_a and capacities, and hops with their trimmed sites and intermediate cones (2.7–2.11), packets with their rate and height, which it reads for every flow, tone, slot and lane actions and lyrics (3.12–3.14), and names houses (3.15(d)).
- *SimultaneousArithmeticRealizationPartIV* uses dials, stages and theaters (2.7–2.9), items, packets, demands and scripts (3.12(b)–(d)), lines, lifts, tone and tuning (3.13(a)–(b)), and names stock slots and houses (1.1(e), 3.15(d)).
- *SimultaneousArithmeticRealizationPartIII* uses stocks, dials, stages, theaters, site masses, items, pitches and houses (1.1(e), 2.7–2.10, 3.12, 3.13(a), 3.15(d)), and far targets with their activation supply (5.18, 5.19(c)).
- *SimultaneousArithmeticRealizationPartV* uses the vocabulary of Layers 1–3, Hospitality and the uniform fees (4.16(b), 4.17), and proves Audience under WAPI and PrismAPI.
- *ObstructionToMixing, ObstructionToMixingPartII and ObstructionToMixingPartIII* use environments, logarithmic comparison, stocks, tables, Ready, sectors, masses and pins (1.1–1.6).
- *InterpolationAtRetainedPlaces and its Parts II–V* use dials, stages, theaters, scripts, casts, voices, Audience, Hospitality and the uniform fees (1.1, 1.2, 2.7–2.10, 3.12–3.15, 4.16, 4.17); the later Parts use 4.16(a)–(b) and 4.17(a), (c).
- *VerticalFluxReductionPartII and VerticalFluxReductionPartIII* use stocks, signed cell tables and Ready (1.1, 1.2).
- *RestrictionToSynchronizedIntervalsPartVIII* uses 3.15(e), 4.16(b) and 4.17(c) in the chain of the collection's top-level production.
- Through the realization theorem, the uniform fees and the production chain, the source collection's assemblies for the three results named in the Summary (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness).

## Scope and ownership

This roadmap owns:
- environments, rectangles, cells, bricks and stocks with Fits (1.1); tables, signed cell tables, scalars, Missing, Vote and the square law, the chosen sectors of cells and bricks, the activation problem of a table and Ready (1.2); the calculus of Up and Close (1.3); the sectors of cells and bricks with the cone criterion (1.4); the comparison of angular mass with volume and the masses of cell sectors (1.5); rides, locks, bridges, marks and pins (1.6);
- dials (2.7); shards, stages, rows, offsets, sites, ω, W, the grids and registers (2.8); theaters, their units, clock and spaces (2.9); site masses, wires with their sites air(ξ), the identification see_a and capacities (2.10); hops, trimmed sites, the trimmed sites core(ξ) of wires, fuel sites and the intermediate cones (2.11);
- SKUs, stripes, Short, TrueOn, Fit and Supply, items, packets of every flow and the rate and height of a packet of a theater, sidecars, demands and scripts with their marks, keys, catalogs, reading and requests (3.12); pitches, lifts, tone, tuning, Limit, casts with Meets and their palette, tables at a shard and Direct (3.13); slot and lane actions, lyrics, reports, Echo and the four lyric relations (3.14); lyr, PlainSum, Voice, extras, Quality, shows, Booking, houses and Audience (3.15);
- hosts of (K, d) and of (K, ι), and Hospitality (4.16); Score, Uniform(K0), the monotonicity of the packet estimates in their constant, and the uniform fees (4.17);
- far targets, the source and its tiles, radii, rows, the fuel sector and the activation supply (5.18, 5.19); and the comparison 5.20.

The cone criterion 1.4(c) and the comparison 1.5(o) belong with the sectors of PressureLawsAndTaggedPacketsPartIV §5.10, in its Layer 5, and the monotonicity 4.17(b) with the packet estimates of PressureLawsAndTaggedPackets §2.12, in its Layer 2; each is stated here, at the generality its subject asks for (every finite set of axes for 1.4(c) and 1.5(o), every setup for 4.17(b)). The definition of a packet (3.12(b)) is stated for every flow, as the library's is; SimultaneousArithmeticRealizationPartII reads it so for its packets of a flow and their decks.

It leaves:
- scenes, frames, worlds, tags, setups, desks, flows and contexts, the world rules and the tag rule, the pressure laws, harvest, rebates, Gaussian coupons, engines, destruction and the packet estimates to PressureLawsAndTaggedPackets §§1.1–1.10, 2.1–2.12 and 5.8; costs to PressureLawsAndTaggedPacketsPartII §1.3; arenas, the prism statement and the proofs of the prism statement and of WAPI to PressureLawsAndTaggedPacketsPartIII §§1.2, 3.7, 3.8 and 4.9; kits, estates, the four classes, the harvest, the rebates, the Gaussian coupons and sectors with their angular measure to PressureLawsAndTaggedPacketsPartIV §§2.2, 2.3, 3.6, 3.7, 4.9, 4.12 and 5.10; the gate step to PressureLawsAndTaggedPacketsPartX §4.11; the propagation theorem with its uniform constant to PressureLawsAndTaggedPacketsPartXII §4.15;
- the star scene, its modular prices and its tripods datum to ArithmeticTensorProductFormulaPartX §§2.5, 3.2, 3.3, 4.2 and 4.3;
- booths, sector types, studios, activation problems, certificates, knots and the activation inequality to ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 4.14 and 4.15, banks and banks from scenes to ActivationOfProjectedProductsPartIV §§1.1 and 2.8, and the activation inequality from a bank at ℂ_2 to ActivationOfProjectedProductsPartV §3.14;
- grids, shapes, slot lists, contexts, renamings, clocks, queries, tables, catalogs, tokens, bundles, scales, rolls, coupons, pads, palettes and the inventory contract to SimultaneousFeasibilityOfPricesPartII §§0.1, 0.2, 0.4, 0.5, 0.6 and 0.7, where they are stated as the vocabulary of the family of SimultaneousFeasibilityOfPrices; wallet banks (SimultaneousFeasibilityOfPricesPartII §0.12(e)), the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e), which the base roadmap SimultaneousFeasibilityOfPrices recalls in its section 13 of the family's numbering) and the wallet bank of a ready expedition (SimultaneousFeasibilityOfPricesPartIV, in its section 20) to those roadmaps; this part uses none of these three;
- the statement P(σ) to RankAndOrderOfVanishing §4.1;
- the realization theorem and everything after this vocabulary to SimultaneousArithmeticRealizationPartII–SimultaneousArithmeticRealizationPartV. In the family's numbering of sections, its chain runs: under WAPI and PrismAPI a house gives every item an initial supply (Part III, section 16(b)), hence a play (Part V, section 15; Part IV, section 11), whose piles are steady (Part V, section 14) and whose cast has Quality and Meets (Part V, section 13); its trip, with the translation machine (Part II, section 13) and the table operator (Part II, sections 14–17), absorbs and pays (Part V, sections 18–19; Part IV, sections 8(e) and 10(d)) and is ready (Part V, section 20); quotes give Direct and Voice (Part V, sections 21–23); and the wallet bank of a ready expedition with the inventory theorem gives the booking (Part V, section 24(b) and (c)). This part proves no step of that chain.

No section asserts a Riemann hypothesis. P(1/2) appears only as the conclusion of 4.17(c) and 4.17(d)(ii), under PrismAPI, WAPI and Hospitality or a host; PressureLawsAndTaggedPacketsPartIII proves PrismAPI and WAPI and 4.16(c)(ii) gives hosts, and no section composes these. The route to P(1/2) passes through the step on the zeros of the library's own zeta functions inside Destruction (PressureLawsAndTaggedPackets Layers 3–5) and through PressureLawsAndTaggedPacketsPartXII §4.15(b), and rests on a machine-written, unrefereed manuscript and its formal library.

## Exact supplier contracts

### From Mathlib

- `Real.add_one_le_exp` and `Real.one_sub_le_exp_neg` (Mathlib/Analysis/Complex/Exponential.lean): x + 1 ≤ e^x and 1 − x ≤ e^(−x) for every real x (1.3).
- `Real.volume_Icc_pi` (Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean): the Lebesgue measure of a box is the product of its side lengths (1.4(a)).
- `finsum` (Mathlib/Algebra/BigOperators/Finprod.lean): sums over finite types (2.8, 2.10).
- `ZMod.valMinAbs` and `ZMod.valMinAbs_mem_Ioc` (Mathlib/Data/ZMod/ValMinAbs.lean): the least absolute representative, 2·valMinAbs(x) ∈ (−n, n] (3.13).
- `IsAlgClosed.lift` (Mathlib/FieldTheory/IsAlgClosed/Basic.lean), `PadicComplex.isAlgClosed` and `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean): a ring map from a number field into ℂ_2 (4.16).
- `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean): θ(x)/x → 1, the qualitative prime number theorem (4.17).
- `Nat.ceil`, `Nat.floor` (Mathlib/Algebra/Order/Floor/Defs.lean) and `one_add_mul_le_pow` (Mathlib/Algebra/Order/Ring/Pow.lean): 1 + n·a ≤ (1 + a)^n for a ≥ −2 (5.18, 5.19).

### From Tau Ceti

Nothing is taken from the pinned Tau Ceti.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

§1.1 (scenes, frames, slabs), §1.4 (A_inf), §1.5 (worlds, labels, Tag), §1.6 (reads and tests), §1.7 (flows, contexts, Q, ent), §1.9 (setups, desks, ht, e, ports, PowerTag of a ring map, a band and an order), §1.10 (batches, with their heights h = ht_x/N), §2.1 (the world rules, the tag rule, WAPI), §2.5 (Laws = Probing ∧ Grading ∧ Angular ∧ Sensors), §§2.6–2.8 (Harvest, Rebates, Gaussian), §2.10 (Engines), §2.11 (Destruction), §2.12 (Packets, used through the shape of its two height bounds in 4.17(b): the constant C enters only through m²μ_b·C·log(2/ℓ_b) and m·μ_b·C·g⁶/ℓ_b, times n_F in the second clause, for bands with b ≤ 2a), §5.8 (Destruction under WAPI for every setup with Laws, Harvest and Rebates), and its Conventions (bands, ℓ_b, μ_b, bands inside a band, finite places, wt_K). Its Layers 3–5 are named in prose only.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

§1.3: costs over a scene and a number field.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

§1.2 (arenas for costs at a finite place, and Arenas for C: an arena at every prime p and every v : K → ℂ_p), §3.7 (the prism statement PrismAPI), §4.9(d) (WAPI holds). §3.8 (the prism statement holds) is named in prose only.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIV

§2.2 (kits, the setup of a kit, estates, defined assuming the world rules; (a): under WAPI, costs with Arenas for C have a kit with an estate), §2.3 (the flow laws, Grading, Probing, Angular and, for K Galois, Sensors for the setup of a kit with an estate), §3.6(b) (Harvest for every setup with Laws over a Galois field, under the prism statement and the qualitative prime number theorem), §3.7(a) (Rebates for every setup whose flow satisfies the flow laws and which has Probing, under the prism statement), §4.9(b) (Gaussian for every setup with Sensors), §4.12(a) (every interface for the setup of a kit with an estate over a Galois field), §5.10 (sectors, cones, the angular measure with density c_d·|dir x|^(−(d+2)), c_d = Γ((d + 2)/2)/π^(d/2) ≥ 10^(−(d+2)), total mass 1 and null boundaries of convex sets, the cone of a rectangle, charts).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartX

§4.11: GateStep, some C ≥ 1 with Engines(P, C) for every number field F Galois over ℚ, every scene with a tripods datum on seven axes and every setup over it with Laws; its clause (b) derives it from PrismAPI, Local, DigitSupply and Layouts, and its clause (c) gives the last three closed terms.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII

§4.15(a) (the splitting field of X² + 1 over ℚ is Galois, has a square root of −1 and a ring map into every number field that has one) and §4.15(b) (under WAPI, for every C ≥ 1 some D ≥ 1, depending on C only, gives Packets(P, D) and P(1/2) for every setup over a Galois field with a square root of −1, every scene, with Laws, Harvest, Gaussian, Destruction and Engines(P, C)).

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartX

§2.5 (scenes with modular prices, the definition of PressureLawsAndTaggedPacketsPartII §1.13(e) recalled), §3.2 (groves, apartments and charts of the star scene: a chart with distinct lines on every axis is an apartment), §3.3 (the star scene over a nonempty set of axes), §4.2(a) (the star scene over ℕ has modular prices), §4.3(b) (the tripods datum of the star scene over ℕ on the seven axes {0, …, 6}).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartII

§1.1 (booths and solo prices) and §1.2 (sector types on a station), §2.6 (studios on a finite set ι with their environment E.lex and symbol space Ω_E), §4.14 (activation problems and ranges (a), matrix certificates with groupings, specifications and blocks, and "activates at (M, c)" (c), knots and tangent scores (e)), §4.15 (Ready of a problem (b) and the activation inequality of a studio (c)).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartIV

§1.1(d) (the bank property of an arena for costs at a finite place) and §2.8(b) (for a scene with modular prices and a number field K, costs over them with, at every prime p and every ring map K → ℂ_p, an arena that is a bank).

### From TauCetiRoadmap.ActivationOfProjectedProductsPartV

§3.14(d): under WAPI, every studio whose costs have, at an embedding of its field into ℂ_2, an arena that is a bank satisfies the activation inequality. Its clauses (e), without WAPI, and (f), from modular prices, are the unconditional forms; 4.16 composes (d) as its route does, and (f) alone would not give the arenas that an estate needs.

### From TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartII

§0.1 (grids, shapes, labels, homomorphisms, volumes, codes (a); slot lists, contexts and renamings (b); clocks, queries, tables, ent and rate (c); catalogs (d)), §0.2 (tokens, seeds, the token catalog and offer), §0.4(b) (bundles), §0.5(a) (scales, H, dust) and its Checks (no scale has J = 10^6), §0.6 (rolls, coupons, padding coupons, ask (a), (b); palettes (c)), §0.7 (menus, extras, rkey and the contract (a), (h)). These sections state the vocabulary of the family of SimultaneousFeasibilityOfPrices; the witness scale J = l = 2^30 of its Conventions is used in the Checks of 2.7.

### From TauCetiRoadmap.RankAndOrderOfVanishing

§4.1: the statement P(σ), used at σ = 1/2 as a conclusion only; its clause (c) is not cited.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math (machine-written, not refereed). Section 8.1 with Definitions 8.1–8.8 (pp. 167–170); Theorem 9.9 (p. 238); Section 9.4 with Theorem 9.27 and Definition 9.28 (p. 260) and Definitions 9.29 and 9.30 (p. 262).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math (machine-written, not refereed). Proposition 3.43 (p. 63).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory (Lean 4 with Mathlib; machine-written, unrefereed), consulted as text and cited by path and declaration name.
