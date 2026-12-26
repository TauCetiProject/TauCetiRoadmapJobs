# PKG-InterpolationAtRetainedPlacesPartII: package report

The accepted design (five layers, 36 sections, no planned supplier addition) is written out as
`packages/InterpolationAtRetainedPlacesPartII/README.md`, with the four small corrections and the
question of the accepting review applied, a few slips of my own corrected, and the Lean acceptance
test `Suggested.lean`, `metadata.toml` and `additions.json` added. `design/plan.json` is unchanged
(its `gaps` list is empty, so there is no entry to remove and no unit to write). `sources.toml` is
unchanged: no new source was cited, and its `cited_for` lists still match the sections that cite
each key.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Premises: under WAPI, the goal of the obstruction to mixing, Hospitality and Uniform(K0) make every soundstage z with z.K0 = ★K0 and an internal square root of −1 the snapshot of an internal scenery with Premises | 2.13 | not statable: internal types, transfer and scales (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII), dials, stocks, theaters, hosts, Hospitality, Uniform (SimultaneousArithmeticRealization), the goal and the veto (ObstructionToMixingPartIII), WAPI (PressureLawsAndTaggedPackets) |
| Finite menus: for a number field K, finite ι, κ, σ and r ∈ ℝ, the families σ → Matrix ι κ K of common clearing price below r form a finite set | 3.19(a) | **stated**: `finite_setOf_commonPrice_lt`, with `rowSumSize`, `logHouse`, `rowHt`, `Clears`, `commonPrice` written out in the form of RestrictionSpacesOfStations §§1.1, 1.2, 1.20 |
| Retail of the program of codes, the item of least regret, the choreography of Retail | 3.18, 3.19(b)–(c) | not statable: SKUs with stripes, items, Print (SimultaneousArithmeticRealization §3.12); internal programs |
| The four supplies (cube, direct, generic, rebate) | 4.27 | not statable: setups, desks, tags, Grading, Harvest, Packets (PressureLawsAndTaggedPackets), PrismAPI (PressureLawsAndTaggedPacketsPartIII), loads, paints, discounts (InterpolationAtRetainedPlaces), Supply (SimultaneousArithmeticRealization) |
| Stock at a playhouse (5.31, through the stock theorem 5.36), nil sales (5.32), keys (5.34) | 5.31–5.34, 5.36 | not statable: playhouses and adverts (internal productions), the scales of HyperfiniteLengthCategoriesPartII, the selection oracle of HyperfiniteLengthCategoriesPartV, the berths of RestrictionSpacesOfStationsPartV, the shows of SimultaneousArithmeticRealization |

The count of retained places 1.2(c) is no longer presented as a headline (review C04): it is the
count of embeddings `NumberField.Embeddings.card` taken over a finite set of primes, one step from
Mathlib, and stays in the README only. The Summary now lists the premises, finite menus, the four
supplies and the stock at a playhouse (5.31(ii) and (iv), with 5.30(d)).

## The accepting review's notes, applied

- **C01** (5.35, the field): now "its degree D, R = D⁻¹·log|disc K| and the row norms of the matrix of
  its integral basis and of the inverse matrix independent of the internal scales".
- **C02** (5.36): the route reads "the transferred Score supplies Laws (SimultaneousArithmeticRealization
  §4.17(a)), hence Grading (PressureLawsAndTaggedPackets §2.5)", and PressureLawsAndTaggedPackets §2.5
  is on the *Needs:* line of 5.36. I checked both at the sources: PressureLawsAndTaggedPackets §2.5 at
  its pull-request head defines Laws(P) = Probing ∧ Grading ∧ Angular ∧ Sensors; SimultaneousArithmeticRealization
  §4.17(a) (its board design) defines Score as Laws, Harvest and Packets(P, K0/10^8). The review also
  asked for the prerequisite in `plan.json`; the brief keeps the plan read-only except for the removal
  of a `gaps` entry, so the plan is not edited.
- **C03** (RestrictionSpacesOfStationsPartII): cited with ids on the *Needs:* lines of 1.9 (§1.4),
  3.16 (§1.3), 4.22 (§1.3), 5.29 (§1.2), 5.30 (§§1.1, 1.2, 1.3), 5.32 (§§1.1, 3.13) and 5.33
  (§§1.1, 1.2, 5.19), and taken out of the Dependencies paragraphs and of the Conventions bullet. The
  sentence "the family's suppliers that have no roadmap text in the repository" is replaced in all
  five Dependencies paragraphs by "Each section also uses, section by section, these sections of the
  suppliers that its Needs line names without ids", which describes the README and not the repository.
  The other six suppliers (InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization,
  ObstructionToMixingPartIII, HyperfiniteLengthCategories and its Parts II and V) stay in the
  Dependencies paragraphs: I tested them with ids on a *Needs:* line of a scratch copy, and the
  section check refuses each as `UNRESOLVED: … no roadmap has that name` (they are board designs, read
  by neither main nor the open pull requests). A first wording of mine put the literal `*Needs:*` marker
  into the Dependencies paragraphs and the check then read them as needs (63 UNRESOLVED lines); the
  final wording has no marker.
- **C04**: the Lean file states 3.19(a) only; 1.2(c) is named in the README's Formal-statements bullet
  as following from Mathlib in one step. The Summary's first headline (the count) is replaced; the
  count is said in the Summary's description of a scenery.
- **Question** (4.27, m(n) > 0 and N ≥ 1): a paragraph after the theorem says that both hold for every
  flyer of a scenery (every dial has N, n ≥ 10^6 by SimultaneousArithmeticRealization §2.7, read in its
  board design; a stamp has s.t > 0, so m(n) = ⌈n·s.t⌉ ≥ 1), so that (ii)–(iv) apply under Packets
  alone, and that they are listed because the route passes through 4.21(d) and 4.24(vii), stated for a
  general n and g.

## Further corrections of my own

- 4.22, Check "the log(#J + 1) term is needed": e^8 = 2980.958, so the bound without the term fails
  from #J = 2980 on (2981 > 2980.958), not from 2981; corrected to "≈ 2980.96, false once #J ≥ 2980".
- Conventions, statuses: "Every theorem of 1.1–5.34" omitted the stock theorem 5.36, which is the
  library's `stock` (AM/Offers/Ticket.lean); now "1.1–5.34 and 5.36".
- Conventions, Formal statements: the design's "under names that the formal library does not use" was
  false for the restated definitions (the formal library itself uses commonPrice and rowHt, as the
  locators of RestrictionSpacesOfStations §§1.1–1.2 show); the phrase is gone.
- Conventions, Universes: the Lean statement is universe-polymorphic; the bullet now says that 3.19(a)
  holds, and is stated, in any universes (README and Lean of the same generality).
- How to read the build: Layer 5 ends with 5.35 and then 5.36; the guide now says so.
- Scope: "the algebraic closure of ℂ_p" (the name of an object) replaced by "the fact that ℂ_p is
  algebraically closed".
- Scope and supplier contracts: a bullet saying that the five definitions of the Lean file are
  RestrictionSpacesOfStations §§1.1, 1.2 and 1.20 written out, and §1.20 added to the contract.

## What the README could not support

- Signed citations of the six board-design suppliers on *Needs:* lines (above, C03).
- Five of the six headline groups in Lean (table above).
- GlobalAndLocalRegistersPartV §6.16(d), named once under Downstream consumers (where the filed text
  places the construction of a delivery), could not be opened: that package has no design in the
  board checkout. No statement of this roadmap needs it; the id follows the family's numbering rule
  (its filed text puts §16 in its Layer 6).
- The prerequisite of C02 in `plan.json` (above).

## Notions moved down

None. No section cites a roadmap later in the merge order.

## Duplication sweep and ownership

Searched by object over main and the open roadmap pull requests (`roadmaps grep`, README text):
soundstage, playhouse, flyer, "blurred by", the curtain, nil sales, the guest ceiling, the finiteness
of families of bounded clearing price, retained places. No other roadmap states any of them:
soundstage, playhouse, blurring, the curtain, nil sales and the guest ceiling have no match at all;
"flyer" matches only unrelated text; "retained places" matches roadmaps that use the family's theaters
(SimultaneousArithmeticRealizationPartV, RestrictionSpacesOfStationsPartVI, SimultaneousFeasibilityOfPrices)
or unrelated text, none defining the places of a scenery; the bounded-price match is
RestrictionSpacesOfStations §1.2(c), which gives a clearing scalar below the price and states no
finiteness of families (read at its head). The pinned Mathlib and Tau Ceti have no `commonPrice`,
`rowHt`, `logHouse` or `rowSumSize`; Mathlib's `NumberField.Embeddings.finite_of_norm_le`
(Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean, line 109) is finiteness of elements,
cited in the route of 3.19(a). **Removals: none.** The ownership against the 156 open roadmap pull
requests listed for this job was checked by these searches; the closest open roadmaps of the overlap
report (RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV,
SimultaneousArithmeticRealizationPartIII, RestrictionSpacesOfStations) own the objects that Scope and
ownership attributes to them; this roadmap cites them and owns none. No declaration of
`Suggested.lean` has the fully qualified name of a declaration of a roadmap I read: the five restated
definitions are in the namespace `TauCetiRoadmap.InterpolationAtRetainedPlacesPartII`, while
RestrictionSpacesOfStations declares its own in `TauCetiRoadmap.RestrictionSpacesOfStations`.

## Suppliers and the merge order

InterpolationAtRetainedPlacesPartII is the last line (640) of the merge order, after every supplier it
names that the order lists. **SimultaneousArithmeticRealization is not in the merge order**: its design
is still under review on the board (the latest review of it asks for changes). This roadmap cites it
throughout, as the filed text and the accepted design do, in its Dependencies paragraphs, its prose
and its supplier contracts; the dependency check reports no problem for it. When that design is
accepted the intake places it after its own last supplier, which must come before this roadmap.
Re-planning its objects here would re-plan another roadmap, which the brief forbids.

Supplier citations of the sections this package changed, checked at the heads named:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes (#9230 head) | yes: motors, chassis and sheets | |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes: (a) coeff, act, coord_L over every field and for kits | |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes: (b) surcharge = log[K : ℚ] + cost + 1 and the coordinate–conjugate comparison | |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes: priceB = common price / n | |
| 5.30 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.3 | yes | yes: dyadic slots; priceB; (c) overhead ≥ 0 moderate at u | |
| 5.32 | RestrictionSpacesOfStationsPartII §§1.1, 3.13 | yes | yes: live slots, floorWide; booking = ⌈floorWide·n⌉ | |
| 5.33 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 5.19 | yes | yes: widths and live slots; Cheap; plus slots | |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes (#7656 head) | yes: Laws contains Grading | C02 |
| 4.27 (remark) | SimultaneousArithmeticRealization §2.7 | yes (board design) | yes: N, n ≥ 10^6 for every dial | prose, not a need |
| Downstream consumers | SimultaneousNearMinimizers §4.21; SimultaneousArithmeticRealizationPartV §5.24; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9; RestrictionSpacesOfStationsPartVI §1.2 | yes (#9204, #9168, #8415, #9166 heads) | headings as named | not needs |

The board-design ids cited in the Dependencies paragraphs were confirmed against the designs in the
board checkout: InterpolationAtRetainedPlaces 1.1, 1.3, 2.6, 2.7, 2.9–2.11, 3.12–3.14, 5.19, 6.20;
HyperfiniteLengthCategories 2.4, 2.5, 3.6–3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartII 1.1, 1.2
(with (e) testability), 4.12 (with (a) small types and light sets), 5.14 (with (b)–(e)); 
HyperfiniteLengthCategoriesPartV 1.1 (with (c) the width), 1.2 (with (d) Ready);
ObstructionToMixingPartIII 6.20, 6.21; SimultaneousArithmeticRealization 1.1, 1.2, 2.7–2.9,
3.12–3.15, 4.16, 4.17 (design at 0a2018a).

## Supplier additions

None: the plan's `gaps` list is empty, and no statement was found missing from a supplier at this
stage. `additions.json` is `{"additions": []}`; there is no `additions/` folder.

## Suggested.lean

`module`, one import (`Mathlib.NumberTheory.NumberField.House`), the module docstring, the namespace
`TauCetiRoadmap.InterpolationAtRetainedPlacesPartII`, five definitions with real bodies and one theorem
with `sorry`. No `set_option`, no sorry'd data, no `variable` block.

Elaboration, `lake env lean` on the file from the content checkout: **1 warning**, `declaration uses
'sorry'` at line 101 (`finite_setOf_commonPrice_lt`); no other message.

`#min_imports` (appended to a scratch copy): `Imports are minimal.`

`#check @name` for every declaration, in one scratch file, compared with the README:

- `rowSumSize : {K} [Field K] [NumberField K] {m n} [Fintype m] [Fintype n] → Matrix m n K → NNReal`
- `logHouse : {K} [Field K] [NumberField K] → K → ℝ`
- `rowHt : {K} [Field K] [NumberField K] {m n} [Fintype m] [Fintype n] → Matrix m n K → ℝ`
- `Clears : {K} [Field K] [NumberField K] {m n} [Fintype m] [Fintype n] → K → Matrix m n K → ℝ → Prop`
- `commonPrice : {K} [Field K] [NumberField K] {α m n} [Fintype m] [Fintype n] → (α → Matrix m n K) → ℝ`
- `finite_setOf_commonPrice_lt : ∀ {K} [Field K] [NumberField K] {σ ι κ} [Finite σ] [Fintype ι] [Fintype κ] (r : ℝ), {A | commonPrice A < r}.Finite`

Every binder the statements need is in the signature; nothing changed after the comparison. The README's
3.19(a) (a number field, finite ι, κ, σ, real r) has the same generality; the Universes bullet says the
Lean statement is universe-polymorphic.

## Adversarial pass (statements written or changed here)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.19(a) / `finite_setOf_commonPrice_lt` | K = ℚ, σ = ι = κ = one point, r = 1 | b ∈ {±1, ±2} as \|b\| ≤ e = 2.718; b·a ∈ ℤ with \|b·a\| ≤ e: a ∈ {0, ±1, ±2, ±1/2}, each of price ≤ log 2 = 0.693 < 1 | 7 families, finite | none |
| same | r = log 2 | price((2)) = max(logHouse 1, rowHt(2)) = 0.693, not < 0.693; price 0 needs b = ±1, a ∈ ℤ, \|a\| ≤ 1 | 3 families {0, ±1} | none |
| same | σ nonempty, r ≤ 0 | price ≥ 0 (RestrictionSpacesOfStations §1.2(c)) | empty set | none |
| same | σ empty | commonPrice = sInf ℝ = 0 (Mathlib `Real.sInf_of_not_bddBelow`); the family type has one element | ≤ 1 element | none |
| same | ι empty (or κ empty) | `Matrix ι κ K` has one element | ≤ 1 element | none |
| same, hypothesis `Finite σ` | σ = ℕ, ι = κ = one point, r = 1 | every family with values in {0, ±1} is cleared by b = 1 at 0, so has price 0 < 1; there are 3^ℕ of them | infinite: `Finite σ` is needed | none |
| same, the clearing condition | (2^(−k)) over ℚ | every conjugate ≤ 1; 2^k \| b forces logHouse b ≥ k·0.693, so price ≥ k·0.693 | without clearing infinite, with it finite below every r | docstring remark |
| `rowSumSize`, `Clears`, `commonPrice` junk values | m empty; b = 0; α empty | sup over an empty set = 0; b = 0 excluded by `b ≠ 0`; set of levels all of ℝ | agree with RestrictionSpacesOfStations §§1.1, 1.2, 1.20 | none |
| Summary, stock at a playhouse (5.31(ii), (iv); 5.30(d)) | stamp band (1, 2), s.t = 1; advert x = 0, y = 0, A = 0, w = 0 | μ = log 2 = 0.693, ν = 1/2, self = 0.5·log(2/0.693) = 0.530; earn = −0.693; m(n) = n = Q_(10^9) a power of 2, so dyadic, factor 1; cancellation needs y ≥ μ: 0 ≥ 0.693 false | the cancellation clause correctly does not apply | none |
| same | y = 1, w = y = 1 | earn = 0.307; fare(1) = 0.5 + coeff·0.530 + 0.25·rd; with nil-sale savings ≳ 0.25·rd the height is 0.5 + coeff·0.530 = y·ν + coeff·self, the cash of 5.31(iv) | agrees with 5.31(iv) | none |
| Summary, retained places | ℚ(i), p = 2 | two ring maps into ℂ_2, each of weight 1/2 | as stated | none |
| 4.27, remark on m(n) > 0 and N ≥ 1 | a dial: N ≥ d^10000 ≥ 10^60000, n ≥ N^10000; n = 10^6, s.t = 10^(−9) | n·s.t = 0.001, ⌈0.001⌉ = 1 | m(n) ≥ 1 for every stamp; s.t = 0 is no stamp | remark added |
| 5.35, C01 | ℚ(i) | D = 2, \|disc\| = 4, R = (1/2)·log 4 = 0.693, equal to rd in the Check of 5.32 | consistent | corrected |
| 5.36, C02 | Score = Laws ∧ Harvest ∧ Packets; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors | Grading is the second conjunct of Laws, which is the first of Score | the route's step holds | needs line extended |
| 4.22 Check, threshold | #J = 2979, 2980 | 1 + #J = 2980 ≤ 2980.958; 2981 > 2980.958 | fails from #J = 2980 | corrected |
| Formal-statements bullet, 1.2(c) | ℚ(i), Π = {2, 3} | `Fintype.card (ℚ(i) →+* ℂ_p) = 2` for p = 2, 3; total 4, weights 2·(1/2) = 1 | one application of `NumberField.Embeddings.card` per prime | moved out of the Lean file |
| Universes bullet | the `#check` of the theorem | `K : Type u_1`, `σ : Type u_2`, `ι : Type u_3`, `κ : Type u_4` | README now says any universes | corrected |

The sections no edit touched keep the computed rows of the design's reviews (the accepting review
recomputed those of 1.2, 1.3, 1.5–1.7, 1.9, 2.10–2.13, 3.17–3.19, 4.20–4.22, 4.24, 4.26, 4.27,
5.28–5.30, 5.32, 5.33 and 5.36). Re-reading them for this package I found only the threshold of the
4.22 Check above.

## Dependency check

```text
depcheck: 155 roadmaps, 816 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

## Section check

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line; RestrictionSpacesOfStationsPartII is now read at its head (C03).

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Sources

`## References` holds only the three texts of the OpenAI collection (the two manuscripts and their
formal library), from which the roadmap is written. Every object and statement of the roadmap is new
with that collection (views, soundstages, sceneries, programs, productions, playhouses, the drum and the
pitch, premises, booking, provisions, flyers, Retail, finite menus of codes, batches, rollers, looms,
discounts at primes, the guest ceiling, the four supplies, adverts, stock, nil sales, keys), except the
classical facts the routes use, which the README cites to Mathlib, Tau Ceti and
DiophantineApproximationAndTranscendence §0.3, never to the collection: the number of embeddings of a
number field into an algebraically closed field of characteristic 0, that ℂ_p is algebraically closed
of characteristic 0, the order of a Galois group, the finiteness of algebraic integers of bounded
conjugates and of algebraic numbers of bounded degree and height (Northcott), and the elementary bounds
1 + x ≤ e^x and log x < √x. The collection cites no classical work for these, so no further text was
fetched; `sources.toml` and `needs-references.toml` are unchanged (none was created).

## Filed text

| Filed section | Here | Comparison |
| --- | --- | --- |
| Scope (unnumbered) | Summary, Downstream consumers, Scope and ownership | reworded; the six hypotheses of the family's headline and their suppliers carried with the suppliers' own ids (the Conventions table maps the family's numbers); GlobalAndLocalRegistersPartV §16(d) carried as §6.16(d) by the family's rule (unverified, above) |
| Statuses (unnumbered) | Conventions, Sources and statuses | same statuses (T1, T1 given cited, T2, definitions); carried as filed |
| Owned elsewhere (unnumbered) | Conventions, Scope and ownership, Exact supplier contracts | reworded, with section ids |
| Notation (unnumbered) | Conventions, Notation | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; 1.2(c), the count for every number field, added beside it |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded |
| §8 | 1.8 | reworded |
| §9 | 1.9 | reworded |
| §10 | 2.10 | reworded; 2^⌊Qbits_K/2^20⌋ written with the exact quotient, the same number |
| §11 | 2.11 | reworded |
| §12 | 2.12 | reworded |
| §13 | 2.13 | reworded |
| §14 | 2.14 | reworded |
| §15 | 2.15 | reworded |
| §16 | 3.16 | reworded |
| §17 | 3.17 | reworded |
| §18 | 3.18 | reworded |
| §19 | 3.19 | reworded; (a) also stated in the Lean file |
| §20 | 4.20 | reworded |
| §21 | 4.21 | reworded |
| §22 | 4.22 | reworded; (d), the general form, added beside (a)–(c) |
| §23 | 4.23 | reworded |
| §24 | 4.24 | reworded |
| §25 | 4.25 | reworded |
| §26 | 4.26 | reworded |
| §27 | 4.27 | reworded; a remark that m(n) > 0 and N ≥ 1 hold for every flyer added after the theorem |
| §28 | 5.28 | reworded |
| §29 | 5.29 and 5.36 | moved: the theorem stands in 5.36, its statement unchanged; 5.36's route and Needs now name Laws ⊇ Grading (C02) |
| §30 | 5.30 | reworded |
| §31 | 5.31 | reworded |
| §32 | 5.32 | reworded |
| §33 | 5.33 | corrected: F05. Filed: "with NilSale (§32), Stock(earn, cashBound(c))"; now "under OffBook and PrismAPI, with NilSale (5.32), Stock(earn, cashBound(c))" |
| §34 | 5.34 | reworded |
| §35 | 5.35 | reworded comparison; the field line now reads R = D⁻¹·log\|disc K\| and the row norms of the basis matrices (C01), as the filed "D, R" intends |
| Why it matters | Summary | the end goals (zeros on Re s = 1, rank = order of vanishing, finite Ш) and the roadmaps through which they are reached carried in the Summary's first two sentences; the filed route of coordinates against conjugates through LinearFormsInLogarithms §3.2 is carried as RestrictionSpacesOfStationsPartII §1.3(b), the section of the supplier that states it, since LinearFormsInLogarithms is not to be cited as a supplier |
| Known sources | References, sources.toml | carried by printed number and page, never by lines of the LaTeX source |

Filed text: 35 numbered sections and four unnumbered paragraphs compared; NOT CARRIED: none.

## Beyond the filed text

- 1.2(c): the count of retained places for every number field and finite set of primes (Galois not
  needed).
- 4.22(d): the general form of the coordinate laws over every number field (and the blurring laws over
  every field), L possibly empty.
- 5.36 as a section of its own, and the remark on m(n) > 0 and N ≥ 1 in 4.27.
- The Checks, worked examples and Conventions with witnesses throughout; the Downstream consumers.
- The Lean acceptance test: 3.19(a) with the definitions of RestrictionSpacesOfStations §§1.1, 1.2,
  1.20 written out.
- The Summary's fourth headline (stock at a playhouse), selected from 5.31(ii) and (iv) with 5.30(d).
- The Mathlib and Tau Ceti contracts (`NumberField.Embeddings.card`, `PadicComplex.isAlgClosed`,
  `PadicComplex.charZero`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.finite_of_norm_le`,
  `TauCeti.finite_setOf_absMulHeight₁_le`, `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow`), each checked
  at the pin.

## Doubts about the filed text

- The filed status says that every theorem has a declaration with a closed term at its source line.
  The worker's cache holds one file of the formal library, AM/Premises.lean: I opened it (OAI26lib
  lines 21–39) and its `premises` has exactly the hypotheses of 2.13 (WAPI as an instance variable, the
  goal, Hospitality, Uniform K0, a soundstage z with z.K0 = ★K0 and an internal square root of −1);
  the other files were read by the design's reviews, not by me. The status stays as filed.
- No filed statement seems false to me; the slips corrected are those listed above (C01's reading of
  R, and the 4.22 Check threshold, which is the design's, not the filer's).

## Untrusted text

No instruction was found in the fetched or read texts.
