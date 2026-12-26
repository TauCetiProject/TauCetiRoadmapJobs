# PKG-InterpolationAtRetainedPlacesPartIII

The accepted design is written out as `packages/InterpolationAtRetainedPlacesPartIII/README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`. The design is `design/README.md` with `design/plan.json`; REV-DESIGN~3 accepted it with 0 findings, two small corrections (C01, C02) and two format notes (N01, N02). `sources.toml` is checked and needs no change.

**This run.** An earlier run failed the worker's checks with `section-needs=122`. Every one of the 122 lines was `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name`, for nine suppliers that are board texts only. This run keeps every deliverable of that run and makes one change: those nine suppliers are now cited in the bare form, `Name id` with the full name before each id and no section sign, on the 26 *Needs:* lines and in the five Dependencies paragraphs (110 citations rewritten). One sentence in Conventions, at the end of the bullet "The family's suppliers", states the form. The results:
- section check: 0 findings (122 before);
- full gate on a scratch clone of content main: every counter 0, `OK`;
- dependency check: 0 problems, with the same edge count as the signed text;
- a content clone holding the suppliers' texts: identical section edges for the bare and signed forms (266 = 266, none lost and none read as this roadmap's own), 0 unresolved, and a planted bogus id caught.

The section "Section check" below gives the evidence.

Nothing in the design was dropped:
- all 28 sections, 1.1–1.2, 2.3–2.10, 2.29, 3.11–3.12, 4.13–4.19, 4.28 and 5.20–5.26 (minor id = filed §n, as triage C1 fixed);
- every clause, primed clause, route and status line;
- all 58 Check bullets and the five Examples paragraphs;
- the comparison section "What the manuscripts state", which carries the filed §27;
- Downstream consumers, Scope and ownership, Exact supplier contracts and References.

The README is already in the required order: the Summary first, then How to read the build, Conventions, the layers, the comparison, Downstream consumers, Scope and ownership, Exact supplier contracts and References. `design/plan.json` is unchanged: neither of its two `gaps` entries turned out to be stated already, so both stay as sections of this roadmap (below).

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| The premiere. Assume WAPI, the goal of the obstruction to mixing, Audience, Hospitality, some K0 ≥ 10^12 with uniform fees, Ready of the selection oracle and a delivery. If a predicate P on internal programs has Choreography(P) and Virtuosity(P), then Delivered holds. That is, there is one real K0 ≥ 10^12 such that every soundstage with ★-value K0 whose field has an internal square root of −1 is the sound of a playhouse with a showpiece b satisfying Premiere(b) and Gauges(plates_b(mid, big)). | 3.12(c), with Delivered 3.11(f); WAPI-free form 3.12(c′) | — | Not statable. It lacks the internal universe and transfer (HyperfiniteLengthCategories), scales and residues (Part II), Ready (Part V); soundstages, sceneries, productions, playhouses, premises, provisions and choreography (InterpolationAtRetainedPlacesPartII); chassis, printings, the pages, Sale, Watered and the gauge law (RestrictionSpacesOfStations, Parts II and III); mills and deliveries (GlobalAndLocalRegisters); Audience, Hospitality and fees (SimultaneousArithmeticRealization); the goal and the veto (ObstructionToMixingPartIII); and the world and tag rules (PressureLawsAndTaggedPackets). |
| The strict entropy bound. Let K be Galois, P a setup with Laws, e a separated finite family of entries, 0 < η ≤ 1/4 and w ≥ 1, and let f be a map on a desk x, tagged by every entry, with conjugates at most e^B (B ≥ 0). If breadth(e)·η ≤ 1, ℓ(e)·η ≤ 1 and B + 7 + w ≤ ℓ(e), then η²/(1 + η²)·wt_K·H_x(f) ≤ #J·100·e^(−w). | 4.14, and its unconditional form 4.14′ | — | Not statable. It lacks setups, worlds, flows and their entropy, desks with H_x, tags, entries with ℓ and breadth, separation and Laws (PressureLawsAndTaggedPackets), and PrismAPI (PressureLawsAndTaggedPacketsPartIII). |
| The action of the hall. Fix a performance of moderate volume and a mill of its input. Valid signed cell tables act on the hall by maps play(a) whose graphs are the lines of their gates, and scalars act by maps button(u). These maps satisfy the laws of 2.9 (additivity, the square law, post- and pre-composition, vanishing on missing tables, commutation with channels), and a table ready at a moderate tol ≥ 0 has dim ker play(a) ≤ res(tol)·dim hall. | 2.7, 2.9, 2.10(a) | — | Not statable. It lacks length categories at a scale (HyperfiniteLengthCategoriesPartIII); whole objects and byMap (RestrictionSpacesOfStations); performances, pads and notes (InterpolationAtRetainedPlacesPartII); mills and good worlds (GlobalAndLocalRegisters); signed cell tables, scalars and voices (SimultaneousArithmeticRealization); and actions of a stock (ObstructionToMixingPartII). |

None of the three is statable at the pins, so `Suggested.lean` declares nothing.

- **The file.** It has `module`, one import (`Mathlib.NumberTheory.NumberField.Basic`) and a module docstring. The docstring names each headline with its hypotheses and the carriers it lacks. The file closes with an empty namespace `TauCetiRoadmap.InterpolationAtRetainedPlacesPartIII`, as the family's other empty files do.
- **Statable but not headlines.** The docstring also names the integer table of 1.1(a), the dial inequalities of 4.13 and the count of 4.16(a). These are statable at the pins, but they are not headline theorems (the design's Conventions say why), so they stay README targets.
- **Pinned libraries searched.** Neither pinned library has the carriers. A grep for "length categor", "Hyperfinite", "showpiece", "playhouse", "TaggedPacket" and "PressureLaw" over TauCeti/ and Mathlib/ finds only two files: TauCeti/CategoryTheory/Abelian/HaradaSai.lean and TauCeti/RingTheory/TraceFunctional/CommutingSquare.lean.
  - HaradaSai.lean line 23 means by "length category" a Krull–Schmidt abelian category of finite length. That has no scale, no residue-valued dimension and no internal universe, so it is another notion; the docstring says so.

## What was corrected or added relative to the design

- **C01 (2.5, Check "Convexity of a two-point extra").** It now reads "each clause is an equality or an inequality between affine functions of the table, and both kinds are closed under convex combinations". The plain clause of Direct is an equality.
- **C02 (4.13, Check "(e) uses the bound on log(1/ε)").** It now reads "ε²/(1 + ε²)·ε^101 ≤ ε^103 = e^(−103N³) < 100·e^(−N²)". This uses the upper bound of the right-hand side, which is what shows that (e) fails.
- **N01 (4.28, closing paragraph).** The clause "which is still a pull request" is gone. The paragraph now says where the two statements belong: PressureLawsAndTaggedPacketsPartIV, at the end of its Layer 3 ("primes in windows, recurrence over periods, harvest and rebates"), beside its §3.6. That is the heading at its open head #8422 (9924448). This is the brief's sentence for an owner still in a pull request.
- **N02 (three pointers to later parts).** The family's section numbers are now given in prose, in the form "the family's §16(d) of that part" that the design already used for GlobalAndLocalRegistersPartV:
  - 3.12: Virtuosity in InterpolationAtRetainedPlacesPartV (the family's §27(a) of that part);
  - Downstream consumers: Span and Guard in Part IV (the family's §§11 and 26 of that part);
  - Downstream consumers: Launch and Virtuosity in Part V (the family's §23 and §27(a) of that part).

  The numbers are the filed text's. I checked them against those parts' texts:
  - InterpolationAtRetainedPlacesPartV's design has "5.23 Fairness of the boat of a coloured printing" and "5.27 Virtuosity, the schedule and the performance";
  - Part IV's filed text has "§11. The sections theorem" and "§26. The cold-slot theorem".

  No roadmap name stands directly before these ids, so they make no edge; the dependency and sign checks are unchanged (below).
- **Summary.**
  - The first sentence now reads "This roadmap serves three arithmetic results, which the source collection derives formally from named inputs: …". With the second sentence, it gives the end goal and the chain through InterpolationAtRetainedPlacesPartV and Part IV.
  - The design's third paragraph listed every supplier family. It now names four neighbouring groups, one clause each, as the shape asks:
    - InterpolationAtRetainedPlacesPartII, with Parts IV and V as consumers;
    - PressureLawsAndTaggedPackets with its Parts III and IV;
    - HyperfiniteLengthCategoriesPartIII;
    - SimultaneousArithmeticRealization.

    It refers to the supplier contracts for the rest.
- **Scope and ownership, and `### From TauCetiRoadmap.InterpolationAtRetainedPlacesPartII`.** The range "§§5.28–5.34" is now "§§5.28–5.30 and 5.32–5.34". Its §5.31 ("Free, mask, direct and clearance stock") is used by no section of this roadmap: no *Needs:* line, route or Check names it.
- **Citation form of the board-only suppliers (this run).** The nine suppliers are HyperfiniteLengthCategories and its Parts II, III and V, InterpolationAtRetainedPlaces and its Part II, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization. On the *Needs:* lines and in the Dependencies paragraphs they are now written `Name id`, the full name before every id and no sign. For example, `HyperfiniteLengthCategoriesPartIII §§2.4, 3.9–3.13` became `HyperfiniteLengthCategoriesPartIII 2.4, HyperfiniteLengthCategoriesPartIII 3.9, …, HyperfiniteLengthCategoriesPartIII 3.13`.
  - Ranges in the Dependencies paragraphs are written out id by id. They are the same ids as the *Needs:* lines.
  - Clause notes ("for the primed clauses only") are unchanged.
  - Prose citations keep the sign. Suppliers that are on main or in an open content pull request keep the sign everywhere: RestrictionSpacesOfStations and its Parts II, III and VI, GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets and its Parts III and IV, and ActivationOfProjectedProductsPartII.
  - The Conventions bullet "The family's suppliers" gained one sentence stating the form. It names the nine roadmaps and says that each such id is a section of the roadmap named before it, never one of this roadmap. It has no *Needs:* marker and no example in the bare form.
  - No id, section, statement or other line changed. `diff` against the earlier README has 32 changed lines: 26 *Needs:* lines, 5 Dependencies paragraphs and the Conventions line.

Every other line is the design's. The diff against `design/README.md` is these eleven passages and the citation form of this run; the line count stays 989.

## What the README could not support

- **Nine suppliers exist only on the board**, as accepted designs, design submissions or package submissions, not as content roadmaps or open content pull requests:
  - HyperfiniteLengthCategories and its Parts II, III and V;
  - InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartII;
  - ObstructionToMixingPartII and Part III;
  - SimultaneousArithmeticRealization.

  Signed citations of them are refused by the content repository's section check ("no roadmap has that name", 122 lines). So the README cites them in the bare form on the statements of dependency (above, and "Section check"). That form is read as a citation of the named roadmap once it is in the content repository, as the clone test shows. When one of them opens a content pull request, its citations take the sign again (Notes for the maintainer).
  - SimultaneousArithmeticRealization has three competing design submissions (board PRs #45010, #45034 and #45053), no accepted design and no line in `ORDER.txt`, so the dependency check sees no merge-order constraint from it, although 24 citations name it. The other eight are in `ORDER.txt` (lines 527–643), all above this roadmap (line 644).
- **The filed status** "proved in the collection's Lean development" is carried as filed for every theorem of 1.1–5.26. The library was read at commit 25d68c0 by the earlier lanes and not built by anyone.

## Notions moved down from later roadmaps

None. Every supplier on a *Needs:* line stands before this roadmap in the merge order (line 644 of `ORDER.txt`), except SimultaneousArithmeticRealization, which is not in it (above).

The later parts InterpolationAtRetainedPlacesPartIV and Part V are named only as consumers, in prose. Part V is on line 645; Part IV has a filed text only.

## Duplication sweep

**Removals: none.**

- **Open roadmap PRs and main.** `roadmaps grep -i --readme-only` over main and the 531 open heads:
  - no match for "showpiece", "strict entropy", "rank quer", "premiere", "cartzone|pairzone" or "released album";
  - "offer of rate" occurs only in PressureLawsAndTaggedPacketsPartIV (#8422), inside the route of its §3.6 (steps 2 and 4: "some σ has an offer of rate r on b", the moves). That is where 4.28 says it belongs; it is not stated there as a clause;
  - "graph criterion" occurs only in GeometricTopology (group colourings, another subject);
  - "integer table" and "Delivered" occur only in large unrelated multi-roadmap pull requests (#2772, #3027, #6810, #4629, #5447) as ordinary words.
- **Board packages and designs.** A grep for "dim X ≤ dim dom", "graph criterion", "offers on tubes" and "integer table" finds:
  - ContinuousRankLatticesAndFiltrations: "the graph criterion parallels the coordinatisation of complemented modular lattices", another subject;
  - PressureLawsAndTaggedPacketsPartIV: the route above;
  - ObstructionToMixingPartII's design: "integer tables recording which brick carries which cell", another object.
- **Supplier texts, by object.**
  - SimultaneousArithmeticRealization §2.7 (dials) states N, n, H, M, L, G ≥ 10^6, n ≤ k, s ≤ 10^(−6) and similar bounds. It does not state 4.13(a)–(e).
  - RestrictionSpacesOfStations §1.21 (#9131) states the regular representation `Algebra.leftMulMatrix` of one element. It does not state the block table of a matrix of 1.1.
  - RestrictionSpacesOfStationsPartIII §2.7 defines "represents"; 1.1(b) characterises it through the table.
  - HyperfiniteLengthCategoriesPartIII §3.11 states only the elementwise graph criterion (d); 2.29 is its dimension form.
  - ObstructionToMixingPartII §1.1 defines actions of a stock; links, repetition and pull-backs (2.4) are not there.
- **Pinned libraries.** The Mathlib names the README cites are those the design report and REV-DESIGN~3 read at the pin: `LinearMap.toMatrix'`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr`, `AlgHom.mapMatrix`, `Matrix.compAlgEquiv`, `convexHull_min`, `ge_of_tendsto`, `Real.tendsto_exp_atTop`, `Chebyshev.isEquivalent_theta_id`, `Asymptotics.IsEquivalent.comp_tendsto`, `NumberField.Embeddings.card`, `ZMod.valMinAbs` and `ZMod.coe_valMinAbs`.
  - They are cited, not restated, under "Already in the library" and `### From Mathlib`.
  - `Chebyshev.isEquivalent_theta_id` is at Mathlib/NumberTheory/LSeries/WeakPNT.lean (re-checked).

## Ownership against open work

Ownership against the open roadmap pull requests was checked with `roadmaps grep`, which reads every open head, for the objects above. This roadmap owns:
- tables of a kit, racks, rank queries, the hall and the booth, play and button;
- showpieces, Delivered and the premiere;
- the strict entropy bound with its tube steps;
- the objects of 4.15–4.19, panels, cables, Span, Guard, Launch and Ledger.

No open head or board text owns any of these.

The two general statements are owned here only because their owners are not on main:
- 2.29, the graph criterion in every length category: HyperfiniteLengthCategoriesPartIII is a board design;
- 4.28, offers on tubes and moves: PressureLawsAndTaggedPacketsPartIV is open content pull request #8422.

Each section says in a sentence where it belongs.

The closest open roadmaps that `roadmaps overlaps` lists share only homonyms, which Conventions records under "Homonyms in other roadmaps": RestrictionSpacesOfStationsPartIII, SimultaneousArithmeticRealizationPartV, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartII and RestrictionSpacesOfStationsPartVI. REV-DESIGN~3 read their scopes. `Suggested.lean` declares nothing, so no declaration name can collide.

## Supplier additions

The plan's two `gaps` entries are realised as sections of this roadmap. The brief allows this when the owner is a roadmap still in a pull request or not on main. `additions.json` has two records with `supplier` = InterpolationAtRetainedPlacesPartIII, and there are no unit files under `additions/`:

| slug | id | layer | owner it belongs with | why here |
| --- | --- | --- | --- | --- |
| graph-criterion-length-categories | 2.29, "The graph criterion in a length category" | Layer 2 | HyperfiniteLengthCategoriesPartIII, end of its Layer 3, beside §3.11 | board design (ORDER 530); its §3.11 at board main states only the elementwise criterion |
| offers-on-tubes-and-moves | 4.28, "Offers on tubes and moves" | Layer 4 | PressureLawsAndTaggedPacketsPartIV, end of its Layer 3, beside §3.6 | open content pull request #8422 (9924448); its §3.6 takes both inline in its route (steps 1, 2 and 4) |

Step 1 of the addition rule (is it stated already?): no supplier, other roadmap, Mathlib or Tau Ceti states either (Duplication sweep). So no entry leaves the plan. The README names no `gap:` token and no "must provide" line (grep: none). `additions.package_problems` returns `[]`.

## Elaboration

`lake env lean <absolute path of packages/InterpolationAtRetainedPlacesPartIII/Suggested.lean>` was run from the content checkout (c7070109f; `lake-manifest.json` unchanged, so the pins are the same). It exits 0 in 3.7 s with **0 `sorry` warnings and no other message**. The file is the earlier run's, byte for byte, and declares nothing.

There is no declaration to compare with `#check @`, so the binder check is empty and nothing changed for it. The worker's Lean scans on the file find nothing (full gate below: `set_option`, `sorry-data`, `sorry-examples`, `imports`, `no-imports`, `lean-lines`, `statement-hygiene` and `forbidden` are all 0).

## Adversarial pass

There is one row for each statement or passage written or changed in the package (the last row for this run), then the headlines and the two own sections, recomputed. The design report, REV-DESIGN, REV-DESIGN~2 and REV-DESIGN~3 hold computed tables for every other statement, and none of those statements changed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.5 Check, convexity (C01) | Direct's plain clause p(read) = c; an inequality clause q ↦ ⟨u, q⟩ ≤ b; tables p, q, midpoint | equality: c = c gives (c + c)/2 = c at the midpoint; inequality: ⟨u, p⟩, ⟨u, q⟩ ≤ b gives ⟨u, (p + q)/2⟩ ≤ b | both kinds closed under convex combinations | wording "equality or inequality" |
| 4.13 Check, (e) without the log bound (C02) | N = 10^6, ε = e^(−N³) | log(ε²/(1 + ε²)·ε^101) ≤ log ε^103 = −1.03·10^20, against log(100·e^(−N²)) = −999999999995.395 | right-hand side below left-hand side, so (e) fails | upper bound used |
| 4.13 (d) at the least N | N = 10^6 | N + 7 + N² = 1000001000007 ≤ N³ = 10^18; 2N^13 = 2·10^78 ≤ n; 4 ≤ N^88 | holds | none |
| 4.13 (e) route | ε ≤ 1/4 | 200·4^(−97) = 7.97·10^(−57) ≤ 1 | holds | none |
| 4.28 placement sentence (N01) | PressureLawsAndTaggedPacketsPartIV at #8422 | Layer 3 heading "primes in windows, recurrence over periods, harvest and rebates"; §3.6 "The harvest"; its route steps 2 and 4 say "some σ has an offer of rate r on b" and give the move with 0 ≤ e_x − e_y ≤ #J·ℓ_b and ht_y − ht_x + d·(e_x − e_y) ≤ #J·100·e^(−β)/a | the clauses of 4.28(a), (c) match; a route there, not a statement | sentence |
| 3.12 and Downstream pointers (N02) | filed text; InterpolationAtRetainedPlacesPartV design; Part IV filed text | "Virtuosity in Part V §27(a)", "Span and Guard … Part IV §§11, 26", "Launch … Part V §23"; Part V 5.23 (fairness of the boat), 5.27 (Virtuosity); Part IV §11 (sections theorem), §26 (cold-slot theorem) | numbers and subjects agree | prose added |
| Scope and contract range of InterpolationAtRetainedPlacesPartII | every *Needs:* line | ids used from 5.28–5.34: 5.28, 5.29, 5.30, 5.32, 5.33, 5.34; 5.31 nowhere | 5.31 unused | range narrowed |
| Summary, the premiere | 3.12(c) | hypotheses: goal, Audience, Hospitality, Uniform(K0) with K0 ≥ 10^12, Ready, a delivery, Choreography(P), Virtuosity(P), under WAPI; conclusion 3.11(f) with ∃K0 ∀s ∃z ∃b | same list and order | none |
| Summary, the strict bound | 4.14′; ℚ, order 26 on (1, 2), η = 1/32, B = 0, w = 10 | ℓ = 18.021827, ℓη = 0.563182, breadth·η = 0.8125, 17 ≤ 18.02; η²/(1 + η²) = 1/1025; bound 102500·e^(−10)·#J = 4.653493·#J; Harvest 100·log 48.021827 = 387.17, floor 100·log 4 = 138.63 | hypotheses of 4.14′; Check values as stated | none |
| Summary, the action of the hall | 2.7(b) at tol = 0 and tol = 1 | dim ker play(a) ≤ 0 (injective); ≤ dim hall (every map) | as 2.7(b) | none |
| 2.29 (own section) | K-vector spaces, X = Y = K: K × K, 0 × K, diagonal; X = 0 | (dim R, dim X, dim dom R) = (2, 1, 1), (1, 1, 0), (1, 1, 1); X = 0 gives dim R ≤ 0, R = ⊥ = graph of 0 | each hypothesis excludes a non-graph. Route: §3.9(c) gives dom R = ⊤; §3.11(b) gives dim vert R ≤ 0; §3.11(d) and §3.12(a) of HyperfiniteLengthCategoriesPartIII (board main) | none |
| 4.28(b) floor (own section) | η = 1/4, ℓ(e) = breadth(e) = 4; general ℓ ≥ 6 and ℓ < 6 | bill = 1.1875 ≤ 1.25; bill·(4 − 6) = −2.375 < 0; ℓ ≥ 6: bill(ℓ − 6) ≤ ℓ − 6 + ηℓ ≤ ℓ − 5 < ℓ − 4; ℓ < 6: bill(ℓ − 6) ≤ ℓ − 6 | strict inequality in both cases | none |
| 4.28(b) windows | log a_i + 2η < log p − t ≤ log b_i − 2η, k = 1 + η | p·e^(−t)/k > a_i·e^(2η − η) > a_i; p·e^(−t)(1 + η²)k ≤ b_i·e^(−2η + η² + η) < b_i, as η² < η | the expanded tube lies inside the band | none |
| 1.1 Check | ℚ(i), kit (1, i) | i·1 → (0, 1), i·i → (−1, 0): table(i) = [[0, −1], [1, 0]], whose square is [[−1, 0], [0, −1]] = table(−1) | multiplicative | none |
| 2.3 Check, add query | V = K, a = b = id, c = 0 | report (i − x, j − x, k − x, l − j, y, y + i + j); kernel needs 2x = 0: rank 6 > 5 if 2 ≠ 0; over 𝔽₂ rank 5 ≤ 5, and c = 0 = a + b | as stated | none |
| 4.15 Check | band (1, 2), thickness 1, trim 0.1; band (1, 1.2) | ℓ = 0.693147 > 0.2; core (1.105171, 1.809675), ℓ(core) = 0.493147; log 1.2 = 0.182322 < 0.2 | as stated | none |
| 4.16 Check | ℚ(i), #L = 3 | #(L × Arch K) = 3·2 = 6 = rods | as stated | none |
| 4.17 Check | ℤ/4 | valMinAbs 0, 1, 2, 3 = 0, 1, 2, −1 (val ≤ 2 kept, 3 − 4) | as stated | none |
| Conventions witness, tubes | η = 1/4, 1/8 | e^(−t)·μ_tube(−t) = η²/(1 + η²) = 0.058824, 0.015385 | as stated | none |
| `Suggested.lean` docstring | the three headlines; Tau Ceti HaradaSai.lean line 23 | hypothesis lists as in the rows above; "Krull–Schmidt length category, an abelian category whose …" | another notion than HyperfiniteLengthCategoriesPartIII's | none |
| Conventions sentence on the bare form; the 110 rewritten citations (this run) | content clone c7070109f plus the nine suppliers' texts (board main designs, SAR design submission 82ffd1f) and the open-PR heads; signed text against bare text; bogus id | stated edges: signed 266, bare 266, `diff` empty; edges to the nine = 5 + 5 + 18 + 1 + 11 + 54 + 2 + 2 + 24 = 122, the same 122 citations the section check had refused; internal edges 48 in both. Ids shared with this roadmap's own sections read as the supplier's: 2.4 → HyperfiniteLengthCategoriesPartIII 4.17 and 4.15, no 2.4 → 4.17; 3.12 → SimultaneousArithmeticRealization 4.16 and 4.17, no 3.12 → 4.16; 4.16 → SimultaneousArithmeticRealization 2.10, no 4.16 → 2.10. `HyperfiniteLengthCategoriesPartIII 3.97` on 2.3 gives exactly one `UNRESOLVED … §3.97: not in the README` | the sentence is true; no edge lost or gained | form changed, ids unchanged |

## Dependency check

    depcheck: 153 roadmaps, 810 edges, 0 problem(s)

That is the command of the brief on the final README. There is no UPWARD, CYCLE or `moved:` line.

The edge count moves with the open-PR index, not with the citation form. Three runs back to back, final README, then the earlier signed README, then the final README again, each printed `depcheck: 154 roadmaps, 820 edges, 0 problem(s)`. The tool's supplier reader (`depgraph.supplier_edges` with the names of `ORDER.txt`) gives this README the same 18 suppliers in both forms, at the same lines. The final text adds only line 32, the Conventions bullet, for the nine names it now lists; they are suppliers already.

The roadmap stands at line 644 of `ORDER.txt`, after all its suppliers in the merge order:

| Supplier | ORDER line |
| --- | --- |
| PressureLawsAndTaggedPackets | 62 |
| HyperfiniteLengthCategoriesPartII | 527 |
| HyperfiniteLengthCategories | 529 |
| HyperfiniteLengthCategoriesPartIII | 530 |
| HyperfiniteLengthCategoriesPartV | 532 |
| PressureLawsAndTaggedPacketsPartIII | 559 |
| PressureLawsAndTaggedPacketsPartIV | 562 |
| SimultaneousFeasibilityOfPrices | 564 |
| ActivationOfProjectedProductsPartII | 597 |
| ObstructionToMixingPartII | 599 |
| RestrictionSpacesOfStations | 624 |
| GlobalAndLocalRegisters | 625 |
| RestrictionSpacesOfStationsPartII | 633 |
| RestrictionSpacesOfStationsPartIII | 634 |
| RestrictionSpacesOfStationsPartVI | 636 |
| ObstructionToMixingPartIII | 641 |
| InterpolationAtRetainedPlaces | 642 |
| InterpolationAtRetainedPlacesPartII | 643 |

SimultaneousArithmeticRealization is not in `ORDER.txt` (no accepted design), so this check makes no edge to it.

## Section check

On the final README:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3)
    sections: 0 finding(s) against c7070109f2de (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All ten open-PR suppliers are still listed as read at their heads. Those heads are the same as in the earlier run.

Before the change, the same command printed `sections: 122 finding(s) against c7070109f2de`. All 122 were `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name`, for the nine board-only suppliers:

| Supplier | Lines |
| --- | --- |
| HyperfiniteLengthCategories | 5 |
| HyperfiniteLengthCategoriesPartII | 5 |
| HyperfiniteLengthCategoriesPartIII | 18 |
| HyperfiniteLengthCategoriesPartV | 1 |
| InterpolationAtRetainedPlaces | 11 |
| InterpolationAtRetainedPlacesPartII | 54 |
| ObstructionToMixingPartII | 2 |
| ObstructionToMixingPartIII | 2 |
| SimultaneousArithmeticRealization | 24 |

**The repair.** The board repairs this refusal with the bare form: `Name id`, the roadmap's full name before every id. It has been applied to the same kind of supplier in RestrictionSpacesOfStationsPartII (whose open content pull request cites HyperfiniteLengthCategories this way), ObstructionToMixingPartII, VerticalFluxReduction, SamplingFromExpandingNets, SimultaneousArithmeticRealizationPartIV and TwistedBundlesAndHermitianPencilsPartIII. Here it covers both kinds of statement of dependency, the *Needs:* lines and the Dependencies paragraphs. A signed citation of a name in either kind puts that name in the reader's unknown set, and the reader then flags its bare ids too.

**Proof that no edge is lost.** In a shared clone of content main c7070109f I added three kinds of text:
- the twelve open-PR suppliers' READMEs from `roadmaps show` (first line dropped);
- the board main design READMEs of HyperfiniteLengthCategories, its Parts II, III and V, InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII and ObstructionToMixingPartIII (board main fb1ab07ff; none of these folders and not `ORDER.txt` changed since the earlier run's board main 10297adf4);
- SimultaneousArithmeticRealization's design submission (board commit 82ffd1f).

Each folder got a minimal `metadata.toml`. In that clone:
- `.github/scripts/check_sections.py --roadmap InterpolationAtRetainedPlacesPartIII`:
  - signed text: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`;
  - bare text: the same line;
  - bare text with `HyperfiniteLengthCategoriesPartIII 3.13` on the *Needs:* line of 2.3 changed to `3.97`: exactly `UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:165: HyperfiniteLengthCategoriesPartIII §3.97: not in the README`, 1 error. So the bare ids are read and checked once the supplier is in the repository.
- `gen_goals.Closure(...).stated_edges` for this roadmap's units:
  - 266 edges for the signed text and 266 for the bare text, with an empty `diff` of the two sorted lists;
  - 122 edges go to the nine suppliers, one for each formerly refused citation, and 48 are internal, exactly the own ids of the *Needs:* lines;
  - no bare id is read as this roadmap's own. Many of the cited ids are also ids here (1.1, 1.2, 2.6, 2.7, 2.9, 2.10, 4.15, 4.16, 4.17), and each is read as the supplier's section. For example, 2.4 → HyperfiniteLengthCategoriesPartIII 4.17 with no edge 2.4 → 4.17, and 3.12 → SimultaneousArithmeticRealization 4.16 with no edge 3.12 → 4.16.
- `depgraph.sign_problems` and `depgraph.sign_notes` on the final README (names: `ORDER.txt` and the content folders): 0 and 0. No id follows a singular or bare opener, because every board-only id has its own name before it.

**The earlier run's reasons for keeping the signs, answered.**
- *The brief's sign rule.* That rule protects ids that follow an opener in a list (`Name §2.5, and 3.4`, `Name 1.3, 7.1`), which the reader may take as this roadmap's own. The bare form repeats the full name before every id, which the rule names as the safe shape. `sign_problems` is 0, and the clone shows that every such id reads as the named roadmap's section.
- *ObstructionToMixingPartII REV-PKG~2 F01.* That finding concerns ObstructionToMixing, the base roadmap, after it had opened a content pull request (#9253). For a supplier with an open head, signs resolve and the bare form is not read. The same finding says to leave SimultaneousArithmeticRealization and HyperfiniteLengthCategories and its Parts II and III bare, because signing them gives "no roadmap has that name". This roadmap cites no open-PR supplier in the bare form. It does not cite ObstructionToMixing at all.
- *RestrictionSpacesOfStationsPartVI's reviews.* They concern the same sequencing. The repair the board settled on in RestrictionSpacesOfStationsPartII FIX-PKG~3 is this form: open-PR suppliers signed, board-only suppliers bare on the *Needs:* lines and in the Dependencies together.

## Other checks

- **Full gate** on a scratch clone of content main c7070109f, with the three files committed under `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/` (`gate --base c7070109f… <clone> InterpolationAtRetainedPlacesPartIII`; the clone has no `.lake` link and is deleted afterwards). Every counter is 0 and the gate says `OK`:
  - set_option, blob, latex, tex, prnum;
  - sorry-data, sorry-examples, residue, private-paths;
  - imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped;
  - readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids;
  - depcheck, gaps, metadata, stray-files, dirty, outside-folder, source-material;
  - section-needs, section-check.
- **`depgraph.sign_problems` / `sign_notes`:** 0 / 0 (above). The pointers "the family's §§11 and 26 of that part" and "§23 and §27(a)" add no problem.
- **`additions.package_problems`:** `[]` (two records, both sections of this roadmap, no unit files).
- **`roadmaps resolve`** (the worker's list, main c707010 and 533 open heads): the only citations found nowhere are the nine board-only suppliers, at prose lines 32, 37, 39, 41, 48 and 182. No Lean name is found nowhere.
- **`metadata.toml`:** `topic = "math.NT"`, `core = true`. This is number theory over number fields, as the family's other packages have it.

## Citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | SimultaneousArithmeticRealization §§2.7, 3.13, 3.14 and 3.15 | design submission, board PR #45010 at 82ffd1f (headings 2.7 Dials, 3.13 Tones, casts, palettes and direct prices, 3.14 Lane and slot actions; lyrics, 3.15 Voices, shows, houses and Audience) | yes: Meets, Direct and Voice (3.13(c), 3.15(c)), the Echo of a lyric (3.14(b)), extra and Quality | Check C01 concerns Direct's plain clause, an equality |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | open content PR #8975 at a3ca37f | yes: Blanket (b), Prices with p in the convex hull of the extra (c) | unchanged head since REV-DESIGN~3 |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10 and 5.13 | open content PR #9167 at e7d3cee | yes: good worlds and (d); the bounded reader; the mill clause (v) | unchanged head |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.6; InterpolationAtRetainedPlacesPartII §§1.3 and 1.7 | board main designs (2.6 The residue field and the residue map; 1.3 Programs and productions; 1.7 The stencil, chords and notes) | yes: val reflecting order modulo ≈_G; productions; the bijections of contexts of 1.7(b) | |
| 3.12 | InterpolationAtRetainedPlacesPartII §§1.4, 1.8, 2.13, 2.14, 2.15 and 3.19 | board main design (accepted; ORDER 643) | yes: 2.13 the premises theorem, from the goal, Hospitality and Uniform, for a field with an internal square root of −1, with the veto at the level bell; 3.19 Choreography(Φ) over every internal scenery with Premises, runbits = Ejbits_30 − 1; 2.14 booking, 2.15 provisions, 1.8 playhouses, 1.4 snapshots | |
| 3.12 | ObstructionToMixingPartIII §6.21 | package submission, board PR #46471 at 707882f | yes: (b) Veto(L, e, S), (d) the goal | |
| 3.12 | SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17 | board PR #45010 at 82ffd1f | yes: Audience 3.15(e), Hospitality 4.16(a), Uniform 4.17(a) | the 3.12 prose also points to 4.16(b) and 4.17(c), where these are proved |
| 3.12 | HyperfiniteLengthCategoriesPartV §1.2 | board main design (1.2 Observers, nearness, the specification, ready) | yes: (d) Ready | |
| 3.12 | GlobalAndLocalRegisters §5.15; HyperfiniteLengthCategories §2.5; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §4.9 | #9167 e7d3cee; board main design; #7656 4300cfd; #8415 2c122f3 | yes: deliveries (d); transfer; the world rules, tag rule and WAPI; WAPI from PrismAPI (c) and WAPI holds (d) | 4.9 for the primed clauses only |
| 4.13 | SimultaneousArithmeticRealization §2.7 | board PR #45010 at 82ffd1f | yes: N ≥ 10^6 (the statement), N^10000 ≤ n ≤ H, H^10000 ≤ 1/s, ε ≤ s^(10^6) (the statement), (log 1/ε)^10000 ≤ N | each of 4.13(a)–(e) derived from these in the route |
| 4.28 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.5 and 2.6 | open content PR #7656 at 4300cfd | yes: worlds and tags, the simple tag, the tag rule, the sensor clause with rewards, entries, separation, ℓ, breadth, Harvest | unchanged head |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7 | #8415 at 2c122f3 | yes: PrismAPI | |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §§3.4 and 3.6 | #8422 at 9924448 | yes: 3.4(b) Σ (log p)/p over a window tends to max(0, y − x); 3.6(a) the shadow bound under the prism statement; route steps 1 (rewards), 2 (pigeonhole) and 4 (moves) | the placement sentence names its Layer 3 |
| Layers 1–5 (unchanged sections) | RestrictionSpacesOfStationsPartII §§1.1–1.4, 2.7, 3.8, 3.9, 3.13, 3.16, 4.18, 5.19 | now open content PR #9230 at c369113 (the design read it as a board design) | yes, re-read at that head: OK 1.2(b), natMat 1.2(a), act 1.3(a), motors and liners 1.4(a)–(b), printings 2.7, SectionPage 3.8, ColdPage with additivity of br as 3.9(4), MM 3.13, Pages 3.16(a), Gauges 4.18(c), plus slots and PlusPage 5.19(a) | the only open-PR supplier whose state changed since REV-DESIGN~3 |
| Layers 1–5 (unchanged sections) | the other open-PR suppliers | heads #7656 4300cfd, #8415 2c122f3, #8422 9924448, #9131 6d21986, #9112 cd41dea, #9166 befb4d3, #9167 e7d3cee, #8975 a3ca37f, #8982 63c359e | yes, as REV-DESIGN~3 verified at the same heads | heads unchanged (`roadmaps list` of 13:18Z) |
| Layers 1–5 (unchanged sections) | InterpolationAtRetainedPlaces §§1.1, 1.3, 1.4, 2.6, 2.7, 2.9, 6.21 | package submission, board PR #46553 at 6dbc420 | yes: marks 1.1; entry(n, s, σ) and the hue 1.3; spray, crayons and act(A)(v)(σ) = A(σ)·v(σ) on wires 1.4; finite subadditivity 2.6(a); integer boxes 2.7; Trim and separated profiles 2.9(a); orePi 6.21(a) | the design read the filed text; ids and clauses agree |
| Layers 1–5 (unchanged sections) | InterpolationAtRetainedPlacesPartII §§1.1–1.9, 2.13–2.15, 3.16, 3.17, 3.19, 5.28–5.30, 5.32–5.34 | board main design | yes: headings match the subjects named (1.7 notes with "Ready gives Valid" and Sharp; 5.34 Keeps, cubeKey, cardKey, cartKey) | |
| Layers 1–5 (unchanged sections) | ObstructionToMixingPartII §1.1 | package submission, board PR #46477 at 9c4a3a7 | yes: actions of a stock on an object | |
| Layers 1–5 (unchanged sections) | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 4.12; Part II §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14; Part III §§2.4, 2.7, 3.9–3.13, 4.15, 4.17 | board main designs | yes: headings and subjects as the Conventions name them; Part III 3.9(c), 3.11(b), (d), 3.12(a), (c) read in full for 2.3 and 2.29 | |

The *Needs:* clauses write the nine board-only suppliers in the bare form (`HyperfiniteLengthCategoriesPartIII 3.9`), and the table writes them with the sign for the section cited. The sections and what each states are unchanged by this run. In the clone test every one of the 122 board-only citations resolved to a heading of its supplier at these heads (0 UNRESOLVED, the same 266 stated edges in both forms; negative control 1).

## Sources

There is no new source and no `needs-references.toml`. The three entries (OAI26TSF, OAI26BSD, OAI26lib) keep their keys, files and certification; `cited_for` lists README ids that all still exist. `manifest_text_problems` reports none.

The References hold only the collection's two manuscripts and its formal library. New with them, as far as this roadmap is concerned, are all the collection's objects and statements restated here:
- the integer table in this form, racks, gauges and chassis of a view;
- rank queries, the hall and the booth, play and button, the concert and the recital;
- showpieces, souvenirs, Delivered and the premiere;
- the strict entropy bound with offers on tubes and moves;
- the still bound, quiet songs, recordings, released albums and sharp masks;
- panels, cables, Span, Guard, Launch and Ledger.

The classical facts used are cited to Mathlib declarations, or to the suppliers' sections:
- the matrix of a linear map, the regular representation and block matrices;
- convex hulls, least absolute residues and the count of embeddings;
- the qualitative prime number theorem;
- rank–nullity in a length category.

## Filed text

The filed text is one target (board issue #41810), with 27 numbered sections and four framing paragraphs (scope, statuses, "owned elsewhere", notation).

The filed supplier citations of the nine board-only roadmaps are carried by name and section in every row. On the statements of dependency they stand in the bare form, `Name id`, which the section check does not refuse. In prose they keep the sign. No filed citation is refused by the dependency check or the section check (0 findings, 0 problems), so no row records one.

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, "owned elsewhere", notation | Summary, How to read the build, Conventions, Scope and ownership | reworded, as in the design. Family ids are translated to the suppliers' k.n ids. "PL §15(b)" is Mathlib (triage C6(a)). The Summary's neighbour paragraph is shortened to four groups. The Conventions bullet on the family's suppliers states the citation form. |
| §1 | 1.1 | reworded (as the design) |
| §2 | 1.2 | same |
| §3 | 2.3 | reworded: shift(s, t), RankEcho. The added clause moved to 2.29. |
| §4 | 2.4 | same |
| §5 | 2.5 | reworded: p_w. In the package only an added Check changed (C01). |
| §6 | 2.6 | reworded: part_j |
| §7 | 2.7 | same |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 2.10 | reworded: stall, top |
| §11 | 3.11 | reworded: peg, pegs |
| §12 | 3.12 | reworded (as the design). In the package the "where each hypothesis is proved" paragraph gained the filed "§27(a)" pointer for Virtuosity (N02); the statement is unchanged. |
| §13 | 4.13 | same. In the package only an added Check changed (C02). |
| §14 | 4.14 | same statement and status (T2). The route cites 4.28 and Harvest. |
| §15 | 4.15 | same |
| §16 | 4.16 | reworded: attendance |
| §17 | 4.17 | reworded: lead, Within, drive |
| §18 | 4.18 | same |
| §19 | 4.19 | same |
| §20 | 5.20 | reworded: the single panel |
| §21 | 5.21 | same |
| §22 | 5.22 | reworded: Bare |
| §23 | 5.23 | same |
| §24 | 5.24 | same |
| §25 | 5.25 | reworded: carousel |
| §26 | 5.26 | reworded: Ledger |
| §27 | What the manuscripts state (after Layer 5) | moved: a comparison section, its nine items reworded |

No row is `corrected:`, because no earlier repair corrected a filed statement. No row is `NOT CARRIED`.

The filed end goal opens the Summary: zeros on the central line (ZerosOfEllipticLFunctions), rank equal to the order of vanishing (RankAndOrderOfVanishing) and finite Tate–Shafarevich groups (TateShafarevichFiniteness), reached through the family's performance in InterpolationAtRetainedPlacesPartV and Part IV.

## Beyond the filed text

These are the design's additions, carried:
- 2.29, the graph criterion in every length category;
- 4.28, offers on tubes and moves as statements;
- the primed clauses 3.12(a′)–(c′), 4.14′, 4.15(c′), 4.16(d′), 4.17(c′), 4.18(c′)–(d′), 4.19′, 5.24′, 5.25′ and 5.26(b′)–(c′);
- the Mathlib form of the integer table (1.1(a));
- the Checks, the Examples paragraphs and the convention witnesses;
- the disambiguation of names in Conventions.

The package adds nothing beyond them except prose:
- the placement sentence of 4.28;
- the family's section numbers for the later parts;
- the shortened neighbour paragraph of the Summary;
- the narrowed InterpolationAtRetainedPlacesPartII range.
- the Conventions sentence on the citation form of the nine board-only suppliers (this run).

## Doubts about the filed text

- None on the mathematics. The filed status "every theorem has a declaration with a closed term" is carried. The library was read by the earlier lanes at 25d68c0 and not built by anyone.
- The design report already corrected three plain slips, which stay corrected:
  - "PL §15(b), proved there": the prime number theorem is Mathlib's;
  - "HLC III §§9–17 (… zones …)": zones are HyperfiniteLengthCategoriesPartIII §2.6;
  - "GLR I §10": the bounded reader is GlobalAndLocalRegisters §3.10(ii).

## Suspicious text

None. No instruction was found in the filed text, the supplier texts, the board files or the reviews read.

## Notes for the maintainer

- **Put the signs back when a supplier gets a content pull request.** The nine board-only suppliers are cited in the bare form on the *Needs:* lines and in the Dependencies paragraphs: HyperfiniteLengthCategories and its Parts II, III and V; InterpolationAtRetainedPlaces and its Part II; ObstructionToMixingPartII and Part III; SimultaneousArithmeticRealization.
  - When one of them opens a content pull request (or is on main), sign its citations on those lines (`Name §x.y`) and take its name out of the Conventions sentence. Then check that a bogus signed id is refused against that head.
  - Signing a roadmap that is still board-only brings back "no roadmap has that name".
- **SimultaneousArithmeticRealization has no accepted design.** It has three competing design submissions (board PRs #45010, #45034 and #45053) and is not in `ORDER.txt`, although 24 citations here name it. This roadmap can merge only after it. Every id cited here resolves in the submission at 82ffd1f (clone test above).
