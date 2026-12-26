# PKG-ObstructionToMixingPartII

This package expands the accepted design (REV-DESIGN-ObstructionToMixingPartII~3, 0 findings) into the roadmap folder:

- `packages/ObstructionToMixingPartII/README.md`
- `packages/ObstructionToMixingPartII/Suggested.lean`
- `packages/ObstructionToMixingPartII/metadata.toml`
- `packages/ObstructionToMixingPartII/additions.json`, which is `{"additions": []}`

`sources.toml` is unchanged; `sources check` reports 0 problems. `design/plan.json` is unchanged, since its `gaps` list is empty.

The README is the design text with the review's four notes applied, one duplication removed (the matrix clauses of 4.17 now cite Mathlib), the Downstream consumers line brought up to date with the accepted design of ObstructionToMixingPartIII, and the citations of the five board-only suppliers rewritten in the bare form on the needs lines and in the Dependencies paragraphs. Every target, Check and worked example of the design is kept, and so is every section id (1.1–4.22).

## Headline theorems

| Headline | README | Stated? | What it lacks at the pins |
| --- | --- | --- | --- |
| Panel activation: a packed piece leaving out at most a factor e^(tol/2) of the payload has a table ready at tol, for s ≤ tol | 1.7(c) | not statable | `Ready` (SimultaneousArithmeticRealization §1.2(e)) is built from activation problems and matrix certificates (ActivationOfProjectedProductsPartII §4.14), sectors of slopes with the angular measure (PressureLawsAndTaggedPacketsPartIV §5.10), and cells, bricks and stocks (SimultaneousArithmeticRealization §1.1). Mathlib has Lebesgue measure on Euclidean space but none of these. Tau Ceti has none of them either: a grep of the pinned tree for these terms finds only unrelated uses (finite-length abelian categories, Ocneanu compactness) |
| The fit: Fits(e(p), stock(p)) for every stage and medium | 2.10(c) | not statable | environments, cells, bricks, stocks and Fits (SimultaneousArithmeticRealization §1.1); stages, rises, y-tiles and media (ObstructionToMixing) |
| Bridges, padded parades, the walk: ready at 1/L | 3.12, 3.14, 3.15 | not statable | `Ready`, as for 1.7(c), and the stock of a stage, as for 2.10(c) |
| Stakes: Close(s^450, stake(scene s), scale·price(s)), coin/2 ≤ stake ≤ 2·coin; lost stake of a regular suite ≤ A^(−100), and such suites exist | 4.16(c), 4.21(b), (d) | not statable | the stages, shapes, dials, prices, unit, boards, media (lanes, cylinders), rises, designs and regular suites of ObstructionToMixing. The share counts behind a stake are sums over nodes, whose lanes are those of a medium. Restating these would mean declaring again a large part of ObstructionToMixing's own `Suggested.lean` (MixingStage, CountShape, the dials and prices, GlyphBoard with its compatibility relation, TapeMedium, OneBitRise, the designs and suites), far more than "a few simple definitions", and it would plan another roadmap's objects again |

So `Suggested.lean` states no theorem. Its module docstring names each headline and what it lacks, and also the actions of 1.1 (which need length categories at a scale). It keeps one import, `Mathlib.Data.Matrix.PEquiv` (the module of the matrix calculus that 4.17 cites), because a file with no import is refused. It holds no definitions.

The design and its accepted review reached the same verdict (Conventions, Formal statements; REV-DESIGN~3: "That reason holds at the pins"). The calculus lemmas 1.2, 1.3(d) and 4.17(a) are not headlines. They stay in the README, as the design decided.

Mechanical check of signatures: `Suggested.lean` declares nothing, so there is no `#check @name` comparison to make.

## Elaboration

`lake env lean packages/ObstructionToMixingPartII/Suggested.lean`, run from the content checkout: exit status 0, no output.

- 0 `sorry` warnings (nothing uses `sorry`);
- no other message.

## Review notes applied (REV-DESIGN~3)

- **C01** (applied). The Summary's panel-activation bullet now reads "a valid certificate claiming at least (1 − tol)·log 2 times its mass". This matches Ready (SimultaneousArithmeticRealization §1.2(e): "activates at (N, (1 − tol)·log 2·mass(h))") and "activates" (ActivationOfProjectedProductsPartII §4.14(c): a valid certificate with claim ≥ c).
- **C02** (applied). In the 1.3 Check "A panel with no columns", "(take T empty, or the scores f_y continuous)" now follows "vacuous or numerical".
- **N01** (applied).
  - 4.18 now lists 3.13 on its needs line and in the Layer 4 Dependencies.
  - 4.20 now lists 2.8 and 3.13 in both places.
  - The section check gives no cycle (0 findings).
- **N02** (applied). Words with other meanings: a *piece* (1.3(a)) is not the piece of a signal along a face of ActivationOfProjectedProductsPartII §3.12, and a *pack* (1.3(c)) is not the pack of ActivationOfProjectedProductsPartV §3.13. I read both sections at their open heads (#8982 and #8490): §3.12(a) defines "y is a piece of x along f" for signals, and §3.13 defines a pack as a pair (f, g) of typed maps.

## Duplication sweep and removals

- **Searched by object**, on main and at the heads of the open roadmap pull requests (`roadmaps grep`), for:
  - packed pieces, panels, panel activation, drum panels, bobbins and padded pieces;
  - share counts, stakes and baskets;
  - actions of a stock, signed cell tables, partial bijections and partial permutations, colour-preserving maps, diag(P).

  Results:
  - Nothing states the objects of this roadmap.
  - "Signed cell table" occurs only in SimultaneousArithmeticRealizationPartII and PartV, as the cited object of SimultaneousArithmeticRealization §1.2(a).
  - The "basket" hits (RestrictionSpacesOfStationsPartVI, SimultaneousFeasibilityOfPrices and its Part II, ArithmeticTensorPricesPartII) are other objects, baskets of prices.
  - The diag(p) hits on main are diagonal matrices of a vector (LaplacianSpectraAndSpanningTrees, MathematicalStatisticsAsymptotic, TraceInequalitiesAndQuantumEntropy).
  - SimultaneousArithmeticRealization Parts II–V state no switch and no closure of scalars.
- **Removal: the matrix clauses of 4.17.** Mathlib has the matrix calculus of partial equivalences (Mathlib/Data/Matrix/PEquiv.lean and Mathlib/Basic/PEquiv.lean). Write f_π for the partial equivalence x ↦ π(x) on src. Then op(π) is `PEquiv.toMatrix` of its inverse, op(rev π) that of f_π, and diag(P) that of `PEquiv.ofSet P`. With that reading, these clauses are Mathlib lemmas:
  - mul(op π, u) is `PEquiv.toMatrix_mul_apply`;
  - mul(u, op π) is `PEquiv.mul_toMatrix_apply` with `PEquiv.symm_symm`;
  - mul(op rev π, op π) = diag(src) and mul(op π, op rev π) = diag(dst) are `PEquiv.toMatrix_trans` with `PEquiv.self_trans_symm` and `PEquiv.symm_trans_self`;
  - diag(all) = identity is `PEquiv.ofSet_univ` with `PEquiv.toMatrix_refl`;
  - row and column selection by diag(P), and so mul(diag P, diag Q) = diag(P ∩ Q), are `PEquiv.toMatrix_mul_apply` and `PEquiv.mul_toMatrix_apply` at `PEquiv.ofSet P`.

  These clauses are no longer proof targets of 4.17(a). They stand in 4.17 as a paragraph citing those lemmas, and are listed in Scope and ownership and under "From Mathlib". Still proved in 4.17(a): op(π) and diag(P) are scalars (the colour clause); the formulas for pre and post on tables; diag(∅) = 0; additivity of diag on disjoint sets; selection on tables; and restrict. Mathlib has none of these, since a table has three indices and a scalar carries a colour condition. Every name was elaborated at the pin (`#check`). The identities were also tested numerically: 300 random partial bijections and matrices on 4 slots (adversarial table).
- **No other removal.** 1.2(c)–(d) and the sum law of 1.4 already cite SimultaneousArithmeticRealization §§1.2 and 1.3, as in the design. No item of 1.1–4.22 is stated by Mathlib, Tau Ceti or another roadmap.

## Notions moved down from later roadmaps

None.

**The merge order needs attention.** SimultaneousArithmeticRealization (Part I) is cited in 19 sections, because the filed text cites it as the owner of §§1–6. It is not in the merge order: its design has had two needs_changes reviews and has no accepted text. Its own suppliers include ActivationOfProjectedProductsPartIV (line 601 of ORDER.txt), ActivationOfProjectedProductsPartV (602) and PressureLawsAndTaggedPacketsPartX (607), all after this roadmap's line 599. So once its design is accepted and inserted after its last supplier, this roadmap has to move after it. This is the `moved:` the worker performs, and it is harmless:
- this roadmap's other suppliers all lie at or above line 598;
- its first consumer, ObstructionToMixingPartIII, is at line 636.

The citations are kept as filed ("Citations as filed"). The depcheck cannot see a roadmap that is neither on main nor in an open pull request, so it reports nothing about this in either form.

## Proposed Part IIs

None.

## Supplier additions

None. The plan's `gaps` list is empty, and the package found no missing supplier statement. `additions.json` is `{"additions": []}`. `additions.package_problems` returns `[]`.

## Ownership against open pull requests

Checked with the tools on main and at the heads of the 529 open roadmap pull requests; the five closest roadmaps of the overlap report were read in the design rounds and again for N02. Nothing this roadmap owns is owned by another roadmap. Its consumers' and suppliers' objects are cited, not restated.

## Suppliers, where read, and what was checked

| Supplier | Read at | Cited sections checked |
| --- | --- | --- |
| ObstructionToMixing | its package after FIX-RT~1 (board branch head c30b01f; ids as in the accepted package, plus a new 2.30 not cited here) | §§0.28, 1.1(a)–(c), 1.3(c), 1.5, 1.6(a), (c), 1.7(a)–(b), 2.8(a), 3.13(a), (c), 3.14(b), 3.15, 3.17, 3.18(a), 4.19(a), 4.20(a), 4.21(a), 5.24, 5.26(b)–(e), 5.27(c)–(d) all state what the routes use (e.g. 4.20(a) fine n ≤ s^(−10000); 5.26(c) source and target cylinders with one pool; 3.15 Close(s^500, C, R/(1 + t)^8)) |
| SimultaneousArithmeticRealization | its three design submissions (82ffd1f, 0a2018a, d96a925; §§1.1–1.6 identical but a sentence of §1.6(g)) | §1.1(a)–(e) (Valid, stocks, Fits with "there is a slot"), §1.2(a)–(e) (scalars, Ready with #D·N ≤ s^(−10), the closure API), §1.3(i)–(v), §1.4(a), (b), (d), §1.5(a)–(c), §1.6(g) |
| ActivationOfProjectedProductsPartII | open head #8982 (63c359e) | §4.14(a), (c) (row clause (1 + t)^(#axes)·(1 + (R_y/R_x)^(d+2)/t^(d+1)), at most 12 axes, claim #I·#J·dens(R_x)·Π w_k), (e) knots; §3.12 for N02 |
| PressureLawsAndTaggedPacketsPartIV | open head #8422 (9924448) | §5.10 (density c·‖dir x‖^(−(#ι+2)), mass positive) |
| HyperfiniteLengthCategories, Parts II and III | accepted board designs | §§2.4, 2.5, 4.9, 4.10; Part II §§1.2, 5.14(e) (EjS); Part III §§1.2, 2.4, 3.9, 3.12(a)–(b) |
| ObstructionToMixingPartIII (consumer) | accepted board design | cites 1.1, 1.3(a), (b), (d), 1.4, 2.8(a)–(b), 2.9(a)–(b), 2.10(a), (c), 3.13–3.15, 4.16(a), (c), 4.17–4.21; the Downstream consumers line now lists these |

`roadmaps resolve` lists only the five board-only suppliers (ObstructionToMixing, SimultaneousArithmeticRealization, HyperfiniteLengthCategories and Parts II and III), which I read in the texts above. Its listed Lean names: none.

## Citation form of the board-only suppliers

The design cited these five roadmaps with section signs on the needs lines and in Dependencies. The section check refused them with 90 `UNRESOLVED … no roadmap has that name` lines (REV-DESIGN~3), a defect at the package stage. They are now in the bare form, `ObstructionToMixing 5.26`, with the name repeated before each id: `;` on needs lines, "Name a, Name b and Name c" in Dependencies. A Conventions bullet, "Citing the roadmaps read from their designs", says so without the needs marker and with no signed example. Prose keeps the section signs.

Evidence:
- Section check: 90 findings before, 0 after.
- Clone test. I made a shared clone of content with the READMEs of the five suppliers and of ActivationOfProjectedProductsPartII and PressureLawsAndTaggedPacketsPartIV added, and read the edges with `gen_goals.Closure(...).stated_edges`:
  - both the bare and the signed text give 152 stated edges, identical, and 0 unresolved;
  - by target: 47 to ObstructionToMixing, 34 to SimultaneousArithmeticRealization, 4, 1 and 4 to the three length-category roadmaps, 4 to ActivationOfProjectedProductsPartII, 2 to PressureLawsAndTaggedPacketsPartIV, and 56 internal;
  - no false internal edge, though ObstructionToMixing's ids 2.8, 3.13, 4.19–4.21 coincide with ids here.
- Bogus-id probe. A scratch copy with `ActivationOfProjectedProductsPartII §4.99` on the 1.7 needs line gave exactly `UNRESOLVED: …:260: ActivationOfProjectedProductsPartII §4.99: not in the README`, so the check reads the signed open-PR citations.

## Dependency check

```text
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- **Full gate.** Run on a scratch clone of content with the folder committed (`gate --base <content head> --supplier-gaps add`): `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0`.
- **Mathlib names.** All 27 backticked Mathlib names of the README, the new `PEquiv` ones included, elaborate at the pin (`#check` file). The `Fintype.card_fun` and `finsum_eq_sum_of_fintype` signatures are as the contracts describe.
- **metadata.toml.** `topic = "math.CO"` and `core = true`: finite combinatorics and inequalities serving number theory, as for ObstructionToMixing.

## Adversarial pass

These rows cover the statements I wrote or changed, plus a recomputed sample of carried statements. The design's full table (REV-DESIGN~3) covers every other section, and no statement of those sections changed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, panel activation "claiming at least" (C01) | tol = 0.5, a = 10^4·s² at s = 10^(−6) | bound 1 − tol = 0.5 against (1 − a)(1 − 3tol/4) = 0.625: the claim exceeds the bound, so "claiming" alone would be false as an identity | true as reworded | C01 |
| 1.3 Check, panel with no columns (C02) | I = ∅; T = {u} with f_y(u) the indicator of a half-space; T = ∅ | (cols): #{j : tile j = u} ≤ s^21000·0 = 0, so J = ∅; with T = {u} and a discontinuous f_y(u) the panel is not valid; with T = ∅ or f_y continuous it is | true as reworded | C02 |
| 4.18 and 4.20 needs (N01) | load(X) of a mask; knots of the grid cells g of a node | 3.13 < 4.18 and 2.8, 3.13 < 4.20 in build order; section check 0 findings, no cycle | true | N01 |
| Words: piece, pack (N02) | APP II §3.12(a); APP V §3.13 | piece of a signal: Half(f, y) and x ≡ y + z; pack: (f, g) of typed maps; neither is a triple of sets with an edge relation or a family of pieces with panels | true | N02 |
| 4.17 setup: op(π) = matrix of f_π⁻¹, op(rev π) = matrix of f_π, diag(P) = matrix of ofSet P | 300 random partial bijections on 4 slots; Mathlib convention toMatrix(f)(i, j) = 1 iff f(i) = j | all three equalities hold in every trial | true | new paragraph |
| 4.17 matrix identities (now cited) | same 300 trials, random integer u | mul(op π, u)(z, x) = u(π⁻¹z, x) or 0; mul(u, op π)(z, x) = u(z, πx) or 0; mul(op rev π, op π) = diag(src); mul(op π, op rev π) = diag(dst); mul(diag P, diag Q) = diag(P ∩ Q): all hold | true | cited to Mathlib |
| 4.17(a) table clauses | same trials, random tables g with entries in {−1, 0, 1} and 2 labels | pre(g, op π)(z, x, y) = g(z, πx, y) or 0; post(op π, g)(z, x, y) = g(π⁻¹z, x, y) or 0; post by diag P keeps target in P; pre by diag P keeps source in P; restrict(Q, g, P) keeps x ∈ P, z ∈ Q: all hold | true | wording "target/source slot" made explicit |
| 4.17 witnesses | swap of slots 1, 2 among 3; empty switch; swap across colours | op = [[0,0,0],[0,0,1],[0,1,0]], op·op = diag{1,2}; op(∅) = 0 = diag(∅); across colours the entries join two colours, so op(π) is not a scalar | true | Check reworded to cite the identity |
| Order of a product (Conventions witness) | a(1, 0) = 1, b = diag{0} | mul(a, b) = [[0,0],[1,0]] = a, mul(b, a) = 0 | true | none |
| Citation-form bullet (Conventions) | bare against signed, clone test | 152 = 152 stated edges, 0 false internal edges; 90 → 0 UNRESOLVED | true | new bullet |
| Downstream consumers, ObstructionToMixingPartIII | its accepted design, every "ObstructionToMixingPartII id" | ids cited: 1.1, 1.3(a), (b), (d), 1.4, 2.8(a)–(b), 2.9(a)–(b), 2.10(a), (c), 3.13–3.15, 4.16(a), (c), 4.17–4.21 | true as updated | list completed |
| 1.7 row clause (carried) | t = 1/2 | (1 + t)^7·(1 + t^(k+1)/t^k) = 25.62890625 = (3/2)^8 | true | none |
| 1.7 specification (carried) | s = 10^(−6) | q = 10^(−12), h_e = ε·10^(−60) ≤ q, δ = ε·10^(−120) ≤ q·h_e = ε·10^(−72), θ = 10^600 ≥ 10^12 | true | none |
| 1.7 chain (carried) | tol ∈ {10^(−6), 0.01, 0.5, 0.99} | 1 − tol against (1 − 10^(−8))(1 − 3tol/4): 0.999999 ≤ 0.99999924; 0.99 ≤ 0.9925; 0.5 ≤ 0.625; 0.01 ≤ 0.2575 | true | none |
| 1.5 radius factor (carried) | d = 1000, s = 10^(−6) | log10((d + 8)·s^500) = −2997.0 < log10(s^498) = −2988 | true | none |
| 2.8 echo and H ≤ 17L (carried) | j = 1, 2; L = 1/32 | echo₁ = 65536 = lift₁^8; echo₂ = 4294967296 = 16^8; ⌈16/32⌉ = 1 > 17/32 = 0.53 | true; L ≥ 1 needed, as the Check says | none |
| 3.12 ratio (carried) | L = 1, 10, 1000 | H/(H − 1) = 1.0667, 1.00629, 1.0000625 against 1 + 1/(2L) = 1.5, 1.05, 1.0005 ≤ e^(1/(2L)) = 1.6487, 1.0513, 1.0005001 | true | none |
| 3.13 jumps (carried) | P = 3/2, 5/2 | down jumps 1/2, 3/2; up 4/P − 1 = 5/3, 3/5; over 3; all in [1/4, 10] | true | none |
| 4.18 Advance (carried) | shares {1, 2, 3, 4}; (b, c) = ({1,2}, {3}) and ({1,2,3}, {2,3}) | a = {1,2,3}, #a = 3 = #b + #c; a = {3}, #v = 2 = #(complement of c), #a = 1 = #b + #c − 4 | true | none |
| 4.19 constants (carried) | N = 2^40 | 2·10^7 ≤ N ≈ 1.1·10^12; (log 2)^3 = 0.33302 ≥ 2/N | true | none |
| 1.4 overlap Check (carried) | c = 2 | weight(X) = 2 < 4 = weight(Y₁) + weight(Y₂) | true | none |

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope, Deep terms, statuses, Owned elsewhere, Notation | Summary, How to read the build, Conventions | reworded, as in the design; the owners SimultaneousArithmeticRealization, ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPacketsPartIV, HyperfiniteLengthCategories and its Parts II–III, and ObstructionToMixing carried as filed, the board-only ones in the bare form on needs lines |
| §1 Actions of a stock on an object | 1.1 | reworded (design) |
| §2 Closure | 1.2 | reworded; (c) in part and (d) cited: SimultaneousArithmeticRealization §1.2 (design) |
| §3 Pieces, panels, packs | 1.3 | reworded; filed Check kept (design); the Check "A panel with no columns" made exact (C02), not a filed statement |
| §4 Weights | 1.4 | reworded; last sentence cited: SimultaneousArithmeticRealization §1.3 (design) |
| §5 Frame boxes | 1.5 | reworded (design) |
| §6 Panels at frames | 1.6 | reworded (design) |
| §7 Certificate and panel activation | 1.7 | reworded (design); the Summary's wording of (c) made exact (C01) |
| §8 Layers, nodes, slots | 2.8 | reworded (design) |
| §9 Tags and cells | 2.9 | reworded (design) |
| §10 Labels, bricks, stock | 2.10 | reworded (design) |
| §11 Bobbins and cable panels | 3.11 | reworded (design) |
| §12 Bridges | 3.12 | same |
| §13 Masks, attics, halls | 3.13 | reworded (design) |
| §14 Parades | 3.14 | reworded; filed Check kept (design) |
| §15 The walk | 3.15 | same |
| §16 Stakes | 4.16 | reworded (design) |
| §17 Switches and diagonal masks | 4.17(b), with the general 4.17(a) | reworded. The clauses on scalars, pre and post, diag(∅), additivity of diag, selection on tables and restrict are proved in (a) and hold in (b). The matrix clauses cite Mathlib, carried as `PEquiv.toMatrix_mul_apply`, `PEquiv.mul_toMatrix_apply`, `PEquiv.toMatrix_trans` with `PEquiv.self_trans_symm`/`PEquiv.symm_trans_self`, and `PEquiv.ofSet_univ`/`PEquiv.toMatrix_refl`. These are the filed identities for the matrix of the partial equivalence underlying the switch. They differ from the filed form only in the carrier: Mathlib states them for any `PEquiv` and matrices over any non-associative semiring, so they need no colour condition |
| §18 Baskets | 4.18 | reworded; filed Check kept; 3.13 added to the needs (N01) |
| §19 Stakes of scenes | 4.19 | same |
| §20 Clips, flags, heads | 4.20 | reworded; 2.8 and 3.13 added to the needs (N01) |
| §21 Balance and the chosen suite | 4.21 | reworded; (d) as filed (design) |
| §22 The manuscript | 4.22 | reworded (design) |
| Why it matters (end goal) | Summary, first two sentences | reworded (design) |

No row reads `corrected:`. No earlier report records a correction of a filed statement.

## Beyond the filed text

Everything the design added stays: Layers 2–4 for every medium; 4.17(a) for every stock; the API of 1.1; atlas sizes; the written-out T2 side conditions; the Checks and witnesses; the words with other meanings. This package adds:
- the Conventions bullet on the citation form of the board-only suppliers;
- the paragraph in 4.17 identifying op(π), op(rev π) and diag(P) with matrices of Mathlib `PEquiv`s, with the Mathlib citations for the matrix identities;
- the two words of N02;
- the completed list of the sections ObstructionToMixingPartIII uses;
- the Mathlib `PEquiv` lines in Scope and ownership and under "From Mathlib".

No source beyond the two keys was needed.

## Doubts about the filed text

- The filed text cites SimultaneousArithmeticRealization §§1–6 as owned elsewhere. That roadmap has no accepted design and is not in the merge order, and its suppliers lie after this roadmap's line in ORDER.txt (see "The merge order needs attention" above). The citations are carried as filed; the placement is for the intake.
- The design report's two weaker filed bounds (§18 "0 ≤ density ≤ 1", §20(b) "stake(input) ≤ A/rows") stay as filed; the Checks record the stronger values.
- No plain slip was found.

## Sources

`OAI26TSF` and `OAI26lib` are the only references; both are the collection itself, and `sources check` gives 0 problems. Every statement of 1.1–4.21 is a construction or an estimate that is new with the collection: actions of a stock, packed pieces and panels, the certificate of a pack, the stock of a stage, bobbins, parades, stakes and baskets. The classical inputs are Mathlib declarations, named on the needs lines and in the contracts: floors and ceilings, finite sums, finite cardinalities, partial equivalences and their matrices. The rest are supplier sections. I added no citation to the classical literature, because no fact cited only to the collection is classical. The elementary inequalities in the routes (e^a ≥ 1 + a, (1 + x)^m ≤ e^(mx)) carry no citation, as in the design. No text was fetched, and `needs-references.toml` was not written.

## Untrusted text

Nothing read in the filed text, the reviews, the supplier READMEs or the library files asked for anything outside this job.
