# DESIGN-MinimalCostLiftsPartII: design report

The design is `packages/MinimalCostLiftsPartII/design/README.md` with its plan
`packages/MinimalCostLiftsPartII/design/plan.json` (2 layers, 5 targets, 19 tests, no gaps). The
manifest `packages/MinimalCostLiftsPartII/sources.toml` keeps its one work, OAI26lib, with
`cited_for` extended to 0.5.

## What the design covers

- **Layer 0, 0.5 (new, the triage's G1).** Tracking along a ring homomorphism ρ : O → L of a convex
  subring O of a linearly ordered field K with square roots, fitting O, and ρ-drops between
  pair-law cones over K and L: (a) ρ is monotone and tracking is kept by +, −, ·, max, min, |·|
  and √; (b) the closure facts of fitting; (c) every clause of the filed §3(c) along ρ;
  composites of drops. Checks: the standard-part drop of a non-archimedean field, the order
  criterion against the order, ρ-drops at ρ = id against the embeddings of
  RestrictionToSynchronizedIntervals §0.19(b), a rescaled weight that the pairing law excludes,
  and a non-monotone ring homomorphism of a field without square roots.
- **Layer 1, 1.1–1.4 (filed §§1–4, ids per the triage's C1).** Leakage between points of views
  with the joint view (1.1); descent of cut maps, cut isometries, moves of views and the action of
  Aut(carrier V) (1.2); drops of precision between arenas, routed as the instance of 0.5 at
  ρ = res_g ∘ val (1.3); refinement of a view, the clipping lemma and the drop of a refinement
  (1.4). Every filed clause letter and the items (1)–(6) of §1(b) are kept.
- **Definitions by property (triage C4).** leak_f(p, q), f_* and drop are defined by the property
  that the filed independence clauses show determines them; the library's choice of a
  representing flag is named only in the Locators lines.
- **Summary.** Opens with the filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing,
  reached through MinimalCostLifts and the visibility built from its lifts), then the objects, three
  headlines with hypotheses, the supplier sketch; the layer guide is under `## How to read the
  build`. The overview has 500 words.

## Supplier states and citation forms

Checked on 2026-12-28 against `merge-order/ORDER.txt`, `scratch/open-pull-requests.md`,
`scratch/board-packages-index.txt` and `roadmaps list`.

| Supplier | State | Form on Needs / Dependencies lines |
| --- | --- | --- |
| HyperfiniteLengthCategories, Parts II–VI | accepted board designs, ORDER lines 528–534, no open PR | bare (`HyperfiniteLengthCategoriesPartVI 3.9`) |
| MinimalCostLifts | triage brief only (`packages/MinimalCostLifts/target.md`), not in ORDER, no PR | bare (`MinimalCostLifts 1.1`) |
| RestrictionToSynchronizedIntervals | open roadmap PR (head 0bd4f27), ORDER line 656 | signed (`§1.2`) |
| NonstandardExtensionsAndTransfer | open roadmap PR (head 5eb3800), earlier in ORDER | signed (`§0.13`) |
| StochasticOrders | main | prose comparison only |

Evidence for the forms:
- The section check reads the two signed suppliers at their heads with 0 findings, and refuses a
  bogus `RestrictionToSynchronizedIntervals §1.99` on a scratch copy (1 UNRESOLVED): the signed
  citations are read.
- A scratch copy with `HyperfiniteLengthCategoriesPartVI §…` and `MinimalCostLifts §1.1` signed on
  Needs lines gave 20 UNRESOLVED ("no roadmap has that name").
- Bare edges are read: in a scratch clone of content with the six HLC design READMEs, the RSI and
  NSET heads and this README, `gen_goals.Closure(...).stated_edges` gives 64 edges for this
  roadmap: 5 internal (1.2→1.1, 1.3→0.5, 1.4→1.1, 1.2, 1.3) and 59 external, exactly the count of
  the HLC, RSI and NSET ids on the Needs lines. The MinimalCostLifts edges (1.1, 1.2, 1.4) cannot
  resolve until MinimalCostLifts has a README; its id 1.1 is the one its triage fixes (C1: "Layer 1
  holds 1.1").
- Every cited HLC id (38 distinct ids) exists as a `###` heading of the corresponding board design;
  each clause letter used was read in place (HLC II 1.2(d), 2.6(a)–(d), 2.7, 3.8(e)–(f), 3.9(e);
  HLC III 2.4, 3.9(c), 3.10, 3.11, 3.12(a), (d), 3.13(c) and its Checks; HLC IV 1.3(a), (d),
  1.4(d)–(e), 2.5(f), 2.7(c)–(f), 3.9, 3.11(b), (d), 4.12(a)–(d), 4.13; HLC V 2.8, 3.11(a),
  3.12(c), 3.14, 4.15(b)–(c), 4.16(b), 4.17(a)–(b); HLC VI 0.17(ii), (b) and Checks, 0.18(a)–(e),
  1.1, 1.2(a)–(b), 2.5(a), (d), (e), 2.6(a), 2.7(f), 3.9(a)–(d); HLC I 3.8, 4.9(c), 4.11). RSI
  §§0.19(b), 1.1(c), 1.2(b)–(c) and NSET §0.13(c) were read at the PR heads.
- Mathlib names were checked by grep at the pin (no Lean command is given for this job):
  `Field`, `LinearOrder`, `IsStrictOrderedRing`, `Lattice`, `Subring`, `RingHom`, `Monotone`,
  `MulAction`, `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.stdPart`,
  `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`
  (Mathlib/Algebra/Order/Ring/StandardPart.lean lines 49, 274, 335, 360).

**Merge order.** The depcheck places this roadmap after RestrictionToSynchronizedIntervals. It
must also follow MinimalCostLifts, which is not in ORDER yet; the intake places it after
MinimalCostLifts once that design is accepted. The consumers (SimultaneousTranslatedFlagsPartV and
PartVI, SimultaneousVerticalRestrictionPartII, PresentationsOfRampStatesPartII) come after.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

None. Every object a route applies is stated at a cited supplier section (table above), and the
plan's `gaps` is empty. Section 0.5 is this roadmap's own general form of its §3, not an addition to
HyperfiniteLengthCategoriesPartVI: it is the subject of this roadmap (drops of precision) and uses
only HyperfiniteLengthCategoriesPartVI §§0.17–0.18 and the definition of a convex subring.

## Ownership against open work

`roadmaps grep -i` over main and the open roadmap PR heads: "drops? of precision", "cut isometr",
"refine\(V\)": no match; "joint unit": unrelated uses only (PadicMeasuresIwasawaAlgebras);
"pair-law cone": RestrictionToSynchronizedIntervals (cites HLC VI, owns best points and embeddings,
cited here); "convex subring": NonstandardExtensionsAndTransfer §0.13 (cited here for the
definition; it states residue fields, not drops). `roadmaps overlaps MinimalCostLiftsPartII`: no
such roadmap yet. Board: the HLC designs treat other library files (triage report); no board
package states drops, descent of cut maps between views, moves of views or refinement. The pinned
Mathlib has `MulAction` (used) and the standard part (compared in a Check); neither pinned library
has arenas or views.

## Sources

- OAI26lib only, certified (author-page, Apache-2.0). The six files restated (RC/Flags/ViewLeak,
  Descend, ViewMove, Drop, Refine; RC/Rich/Move) were read from the sources cache at commit
  25d68c0. A grep for `sorry`, `admit`, `native_decide` and `axiom` gives 0 in each. Every
  declaration named in the README's Locators lines was read in place.
- No text was missing; `scratch/needs-references.toml` was not written.
- References: OAI26lib is the only entry. The statements new with it are those of 1.1–1.4 (the
  collection's own objects: joint views, leakage between points, descent, cut isometries, moves
  of views, act, tracking between residue fields, drops, refinement). Section 0.5 is written here.
  The classical facts used (uniqueness of nonnegative square roots in an ordered field, group
  actions, ring homomorphisms) are proved in the routes or are Mathlib's.

## Adversarial pass

Instances were computed by hand and, where marked, by the scratch script `tools/checks.py`
(exact arithmetic; GL₂(𝔽₂) enumeration; an ordered ring ℚ[ε] truncated at degree 8 for the
standard part).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention: truncated action | one-point model, a = −1, x = c(b) | max(−1, 0)·b = 0 ≠ −b = c(−b) | holds | Conventions bullet; Check in 1.1 |
| Convention: direction of tracking | g < h, a = res_h(1/v(h)) | a ≠ 0 in R_h; val a g-tiny, so a tracks 0; at g = h tracking is equality | holds | Checks in 1.3 |
| Convention: left action | three lines of 𝔽₂², a = (ℓ₁ ℓ₂), b = (ℓ₂ ℓ₃) (script) | a(b(ℓ₁)) = ℓ₂, b(a(ℓ₁)) = ℓ₃; d₁(1_ℓ₂, 1_ℓ₃) = 2 | act(ab) = act(a)∘act(b) distinguished from the right action | Check in 1.2 |
| 0.5(a) ρ monotone | s ∈ {0, 0.01, 0.25, 0.5, 1, 2, 9, 100}: 0 ≤ √s ≤ max(1, s) (script); conjugation of ℚ(√2) | all hold; σ(√2) = −√2 < 0, and 3 is no square in ℚ(√2) | holds; the square roots of K are what make it true | hypothesis "monotone" (triage G1) dropped as automatic, stated as a clause; non-example Check |
| 0.5(a) √ tracks | standard part: a = −ε, ε, 4 + ε | √(−ε) = 0 ↦ 0 = √0; √ε infinitesimal ↦ 0 = √0; √(4 + ε) ↦ 2 = √4 | holds | none |
| 0.5(b) clip box | a = −1, f any | min(max(f, 1), −1) = −1, box 1 = |a| | holds for a < 0 | stated "for a ∈ O and every x" |
| 0.5(c) drop calculus | two-point model over ℚ[ε], w = (1 + ε, 2) ↦ (1, 2), 300 random x, y, a (script) | π, owe(·, ·, a), d², tr tracked in every trial; δx ≤ δy ⟺ st owe(x, y, 0) = 0 in every trial; x = (1 + ε, 0), y = (1, 0): owe = ε + ε² ↦ 0, m(P) = 3 + ε ↦ 3 = m(Q) | holds | none |
| 0.5(c) one-point standard part | x = 1 + ε, y = 1 | owe = d = d₁ = tail = ε ↦ 0, tr x = 1 + ε ↦ 1; δx = δy = 1 | holds; x ≰ y | Checks "standard part", "order criterion" |
| 0.5 at ρ = id | cones with every element boxed | drop ⇒ d kept, monotone, constants; embedding ⇒ +, •, ⊔, ⊓, π kept (RSI §0.19(b)) | id-drops = embeddings | compatibility Check |
| 0.5 pairing law | identity from weight 1 to weight 2 | π(1, 1): 1 vs 2; d(0, 1): 1 vs √2 | excluded by the pairing law | non-example Check |
| 0.5 composites | δ = ε = id; O″ convexity | composite is the identity; a ≤ x ≤ b in O″ gives ρ(a) ≤ ρ(x) ≤ ρ(b) | holds | API added |
| 1.1(a) independence at J(V, W) | g < G, ℓ of dim 1, V = (ℓ, res v(G)), W = (ℓ, 1), X = 0, X′ = const_1 | leak_id(X, 0) = 0, leak_id(X′, 0) = 1; read in W: 0 and 1; read in J(V, W): 0 and 0 | the joint unit is needed | non-example Check |
| 1.1(a) reading in V at equal units | u(V) = u(W) | J(V, W) = (carrier V, u(V)) = V | holds | API bullet |
| 1.1(b)(1) triangle | p = project 1_x, p′ = 0, q = q′ = 0, unit 1 | 1 ≤ owe(p, 0, 0) + 0 + 0 = 1 | holds with equality | none |
| 1.1(b)(2) | same p, p′ ∈ {0, p} | leak_id(p, 0) = 1 = owe(p, 0, 0); leak_id(p, p) = 0 = owe(p, p, 0) | holds | none |
| 1.1(b)(3) | f = 0; −f | feed(X, 0, Y) = Y gives 0; (−f)(x) = f(x) on subobjects | holds | none |
| 1.1(b)(4) composition | V = U = (ℓ, 1), W = (ℓ, res v(G)), f = k = id, p = c(1), r = 0 | left side 1; right side 0 + 0 (each leak of flags fitting g is a g-moderate multiple of dim ℓ, read at unit res v(G)) | fails without the unit hypothesis, as filed | non-example Check |
| 1.1(b)(6) scaling | a = −1, p = project 1_x, q = 0 | 0 = max(−1, 0)·1; an |a| factor gives 1 | holds | Check |
| 1.1(b)(6) clip, a < 0 | clip(p, a) = c(a) = clip(q, a) | leak = 0 ≤ leak_f(p, q) | holds | none |
| 1.2(a) descent | id from (ℓ, res v(G)) to (ℓ, 1) and back | over(const_1, 0) = 1 is V-tiny, not W-tiny; the other direction descends | descent depends on the units | non-example Check |
| 1.2(b) cut isometry | surjection π : E → F, dim 2 → 1, kernel a third line; lines x, y (script: ℚ², first projection) | D(πx, πy) = 0, D(x, y) = 1; π_* sends project 1_x, project 1_y to c(1), d₁ = 2 | descends, not an isometry, π_* not an embedding | non-example Check |
| 1.2(c) leak identities | automorphism a of the 𝔽₂² example | leak_a(project 1_ℓ₁, project 1_ℓ₂) = 0 = owe(project 1_ℓ₂, project 1_ℓ₂, 0); leak_a(p, p) = 1 = owe(project 1_ℓ₂, project 1_ℓ₁, 0) | holds | Check |
| 1.2(c) degenerate | u = id | move(id) = id; leak identities reduce to leak_f = leak_f and leak_id = owe | holds | none |
| 1.2(d) | carrier of dimension 0 | m(V) = 0, one point (HLC VI 2.5(f)); action trivial | holds | none |
| 1.3(a) | a = res_h(1/v(h)), g < h; g = h | tracks 0; equality at one scale | holds | Checks |
| 1.3(c) order and distance | c(a) vs 0, m(V) ≠ 0 | owe(c(a), 0, 0) = a·m(V) > 0 with g-tiny value; d(c(a), 0) = a√m(V) g-tiny; δ(c(a)) = δ(0) | holds; criterion ≠ order | Checks |
| 1.3 composites | k ≤ g ≤ h | O″ = {val a k-moderate}; σ∘ρ = res_k ∘ val, as g-tiny ⊆ k-tiny | holds | API added |
| 1.4(a) | x = u(V)·res_G(1/v(h)), g < h | reads res_h(1/v(h)) ≠ 0 at h, 0 at g; tracks 0 | holds | Check |
| 1.4(b) | I empty; h ≤ g; g < h with t₀ | vacuous; b_i = val b, d₁ = 0; price(t₀) = b₀, price(t_i) ≤ b₀ gives d₁ ≤ b₀/res_h v(h), val g-tiny, cap(t_i) ≤ val b₀ + h-tiny | holds | route cites HLC VI 1.2(a) (see Doubts) |
| 1.4(c) | h = g; g < h; c(b), b = res_h v(h), probability view | drop = id; drop(c(res_h(1/v(h)))) = 0; c(b) unfit so drop(c(b)) = 0 while drop(c(1)) = c(1) ≰ 0 | holds; monotone only on fitting points | Checks |
| 1.4(d) | u = id; a = 1 | drop(move(id)x) = drop x | holds | none |
| Context (rule 2) | standing hypotheses per section | g ≤ h ≤ G for refine; u(V) = u(W) for move; g ≤ h in a drop; testable I in 1.4(b); petit w, u and rich x in the rich clauses | in scope in each statement | none |
| Generality (rule 3) | 0.5 vs 1.3 | 0.5 for any convex subring and ring homomorphism; 1.3 at arbitrary arenas; 1.2(a)–(b) between two length categories; 1.4(b) at any arena and any scale | matches the library's generality; 0.5 the general form | Suggested.lean to state 0.5 at this generality |
| Vacuity (rule 6) | drops, descent | every quantified map is tied by its laws (ρ-drop laws, descent hypothesis, isomorphism of carriers) | no vacuous statement | none |
| Imported step (rule 8) | 1.2(b) via HLC IV 2.5(f) at s = res_G v(g) | ≤ₐ_s is "up to g-tiny", t ≼_val(s) 1 is t g-moderate; pieces rel_W D(fX_t, fY_t), rel_V D(X_t, Y_t) vanish off (−b, b] | applies at this generality | none |
| Duplication (rule 9) | pair-law cones, embeddings, convex subrings, standard part, MulAction | HLC VI 0.17 cited; RSI 0.19(b)/1.2(b) cited; NSET 0.13 cited; Mathlib stdPart compared; MulAction used | no restatement | none |

## Dependency-check output

```
candidate: MinimalCostLiftsPartII is not in the merge order yet; checked as if placed after RestrictionToSynchronizedIntervals (the intake inserts it when its design is accepted)
depcheck: 178 roadmaps, 1064 edges, 0 problem(s)
```

## Section-check output

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800); RestrictionToSynchronizedIntervals (#9486 at 0bd4f27)
sections: 0 finding(s) against 27e7ed44b886 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other scans of the README (worker gates, read-only): process residue, LaTeX, TeX residue, pull
request numbers, private paths, target ids, layer ids, long fences and the never-cite names: all
empty. `roadmaps resolve` lists only the board-only suppliers (HLC family, MinimalCostLifts) as
found nowhere, as expected; no Lean name of this roadmap is backticked.

## Notes on the triage brief

- **C1, C2.** Applied: filed §k is 1.k; the HLC ids of C2 were rechecked against each design's
  Conventions table and headings. RestrictionToSynchronizedIntervals' design numbers its filed
  §§1–2 as 1.1–1.2, as C2 expected. MinimalCostLifts §1 is 1.1 per its triage.
- **C4.** Applied.
- **C6.** First bullet applied in substance (see Doubts). The second bullet, that the filed
  "a•x = 0 for a ≤ 0 (HLC-VI §6(a))" is a wrong locator, is not applied: HLC VI 2.6(a) states
  norm(t•X) = max(t, 0)·norm X, which with 2.5(a) gives a•x = 0 for a ≤ 0. The README keeps the
  filed citation and adds 2.5(a) and 0.17(ii). The third bullet (HLC I 3.8, 4.9, 4.11 on the
  legality Needs) is applied.
- **C7.** Applied: rich_move, rich_smul and rich_sub_smul are named in the Locators of 1.2.
- **C8.** Applied: statuses as filed; StochasticOrders §4.1 and HLC VI's addition to its Layer 4
  are comparisons only.
- **C9 and G1.** 0.5 is G1, generalised: ρ is any ring homomorphism from a convex subring, its
  monotonicity being a consequence (0.5(a)), and composites are added. `Suggested.lean` (package
  stage) states 0.5 and restates the pair-law cone of HLC VI 0.17.

## Beyond the filed text

- Layer 0, 0.5 (tracking, fitting and drops along a ring homomorphism of a convex subring), with its
  Checks; 1.3 is routed through it.
- In 1.3(a): 0 and 1 track 0 and 1, and tracking is kept by sums, differences, products, max, min,
  absolute values and square roots (the filed route uses these laws; SimultaneousTranslatedFlagsPartV
  cites §3(a) for the ring laws).
- API: J(V, W) = V when u(W) ≤ u(V) and the projection form of leak (1.1); functoriality of
  descent, composites of cut isometries, act(a⁻¹) = act(a)⁻¹ (1.2); composites of drops (1.3);
  refine(V) = V at h = g and refine(J(V, W)) = J(refine V, refine W) (1.4).
- Checks in every section (listed in the adversarial pass), and the downstream consumer
  PresentationsOfRampStatesPartII, whose triage cites 1.2(d), 1.3(a)–(c), 1.4(a)–(d).

## Doubts about the filed text

- **§4(b), case h ≤ g: the cited common box.** The filed route takes the common box from RSI-I §1(c)
  (RestrictionToSynchronizedIntervals §1.1(c)), which is stated for index types of the probes'
  level. Filed §4(b) is for every testable I, and the library's `Pt.fit_clips` takes a testable I at
  any universe level, using `Pt.bounded` (HLC VI 1.2(a), every testable index type). The route of
  1.4(b) therefore uses HLC VI 1.2(a), and the filed citation is carried in the Locators of 1.4 as
  the form over internal index types of the probes' level. The statement is unchanged.
- **§2: "RC/Rich/Move.lean is tooling."** The file holds three theorems (rich_move, rich_smul,
  rich_sub_smul) registered for the library's richness automation; they are the steps of the filed
  rich route. The README names them in the Locators of 1.2. No statement or status changes.
- No filed statement was found false. The development named by the filed statuses was opened: every
  filed declaration sits in the six files, which carry no `sorry`, `admit`, `native_decide` or
  `axiom`.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Scope paragraph (two parts, headlines of Part I) | Summary, Scope and ownership | reworded: this part's Summary names Part I's lifts of least cost as the way to the end goal |
| Statuses paragraph (T1, T2, Definitions, proved in the collection's Lean) | Conventions, "Sources and statuses"; each section's Status line | same |
| Owned elsewhere; notation (HLC-I–VI, RSI-I; views, rel, small, tiny, read, project; a•x = 0 for a ≤ 0) | Conventions, "The suppliers' ids", "Standing data", "The action is truncated" | reworded: short forms mapped to design ids (HLC-VI §6(a) kept, with §2.5(a)) |
| Sources paragraph | Conventions, References, Locators lines | same |
| §1 (a), (b)(1)–(6) | 1.1 (a), (b)(1)–(6) | reworded: leak_f(p, q) defined by its property; statements as filed |
| §2 (a)–(d) | 1.2 (a)–(d) | reworded: f_*, move and act defined by their properties; status as filed; Rich/Move named in Locators |
| §3 (a)–(c) | 1.3 (a)–(c) | reworded: route through 0.5; tracking laws added to (a) |
| §4 (a)–(d) | 1.4 (a)–(d) | reworded: drop defined by its property with the filed junk value; the route of (b) for h ≤ g cites HLC VI §1.2(a), RSI-I §1(c) carried in the Locators (Doubts) |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded |
| Known sources | References, sources.toml | same |

## Untrusted text

Nothing in the filed text, the triage files, the supplier READMEs, the PR heads or the library
files asked for any action. No suspicious passage was found.

## Not done

- No Lean was run: this job gives no Lean command. Mathlib names were checked by grep at the pin.
- `Suggested.lean` is not a deliverable of this lane; the README's Conventions say what it states.
