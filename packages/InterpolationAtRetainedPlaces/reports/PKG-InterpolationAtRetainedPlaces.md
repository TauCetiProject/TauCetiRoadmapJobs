# PKG-InterpolationAtRetainedPlaces

The package expands the accepted design (REV-DESIGN~3: accepted, 0 findings, two small corrections C01 and C02) of `InterpolationAtRetainedPlaces`, Part I of a five-part family. Files written: `packages/InterpolationAtRetainedPlaces/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as in the sibling packages RestrictionSpacesOfStationsPartIII, SimultaneousArithmeticRealizationPartV and SimultaneousFeasibilityOfPricesPartIV) and `additions.json`. `sources.toml` is unchanged: no new work is cited. `design/plan.json` is unchanged; its `gaps` list is empty.

The README keeps every layer, section id, target, Check and worked example of the design (Layers 1–6; sections 1.1–1.4, 2.5–2.11, 3.12–3.14, 4.15, 5.16–5.19, 5.22, 6.20, 6.21; minor id = filed §). The changes are listed under "Corrections".

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Entropy ceiling of tagged trimmed signals | 2.9(b) | not statable: setups, desks with H_x, Harvest, kits with coordinates and surcharge, stamps and Tagged entries are in neither the pinned Mathlib nor the pinned Tau Ceti |
| Masked cap and the coat | 2.10(b)–(c) | not statable: also needs the dye mask on desks and the envelope of 2.6(c) |
| Direct load | 3.12(d) | not statable: batches and the packet estimates Packets(P, c) |
| Spin | 3.13(b) | not statable: wheels on desks, batches, Copy and spreads |
| Dial of a wise restriction system | 4.15(b)–(c) | not statable: station slots, length categories at a scale, legality, residue field R_G |
| Value of a letter | 5.18(b) | not statable: prisms, the ring T = R ⊗ O_K with its lattices, cabins, realisations, Witt-vector worlds |
| Discount | 5.19 | not statable: atlases, lands, berths, pens, notes, PowerTag, flow costs Q |
| Price of a mesh coupon | 5.22 | not statable: meshes, panes, scanners, values, Probing |
| Product of a small legal family of ores | 6.21(a) | not statable: inputs, registers, ores, mills, internal families |
| Counting bounds of integer boxes | 2.7(b) | stated: `side`, `log_card_le_mul_log_side`, `log_card_le_mul_add_two` |
| Separation of granules | 2.11(a) | stated: `chunk`, `eq_of_chunk_eq_of_modEq` |
| Finiteness of codes of bounded volume | 6.20(a) | stated: `finite_setOf_codeVolume_le` |

The design's Formal statements paragraph fixed this split, and REV-DESIGN~2 C01 removed the elementary ceiling API of 2.7(a) from it. The module docstring names every not-statable headline with what it lacks. The searches below found none of these carriers at the pins: Tau Ceti's `Combinatorics/Network/Flow.lean` (bounded s–t assignments) and `RingTheory/Prismatic/Prism.lean` (Bhatt–Scholze prisms) are other objects.

The fine bound of 2.11(a), log side(w) ≤ w + e^(−g) for g ≤ w, is a real inequality in two free scalars, so the Lean file does not state it.

## What the README could not support

Nothing of the design was dropped. The README cites SimultaneousArithmeticRealization §§2.8, 3.12, 3.13 and 3.15 (6.20) by a named pointer on the Needs line and signed in the Layer 6 Dependencies. That roadmap has three competing board designs, no content pull request, and is not in `ORDER.txt`. The four ids have the same headings in all three designs: fork branches `chris-x63/DESIGN-SimultaneousArithmeticRealization` (0a2018a), `chris-x64/…` (d96a925) and `chris-x65/…` (0ddc6b2), with 2.8 "Stages and the register", 3.12 "Items, demands and scripts", 3.13 "Tones, casts, palettes and direct prices" and 3.15 "Voices, shows, houses and Audience". The x63 copy of §2.8 states that every ω(c) and W are positive, so that g(r) is a grid with positive masses, as 6.20(b) uses. Its merge-order placement is the open human question of REV-DESIGN~3. The depcheck reports nothing for it.

## Notions moved down

None.

## Corrections made in the package

1. **C01 (REV-DESIGN~3).** 5.22 route step 3 now reads "(RP/Wave.lean, Ray.hear_extended)". Checked at OAI26lib commit 25d68c0: `RankCircuits/Rectangle/Probe/Wave.lean` declares `WPrism.Ray.hear_extended`. Under `R.Fits h` and `waves … ∈ extend X …`, it gives `R.D.dual (flat b X) ≤ R.hears h w (stave b ∘ x)`.
2. **C02 (REV-DESIGN~3).** The 6.21 locator now reads "Book, Pool, Pool.Paint, Paint.read, Prediction; Dye there is the raw recipe on shapes and bundles, and Pool.Paint is the paint of this section". Checked at 25d68c0, `EllipticRank/Flux/Pool.lean`:
   - `Dye` has fields src : Shape, batch : Bundle, trap, out and lock;
   - `Pool.Paint` has register src and trap, `batch : z.Ore src`, `fine`, and `allowed` (every slot in the book);
   - `Pool.Paint.read` is the image under out of the kernel of lock.
3. **RestrictionSpacesOfStationsPartII now has a content pull request.** It has `roadmaps list` entry #9230 at c369113. It is now signed on the Needs lines of 2.9, 3.12, 3.14 and 5.19 (§1.3) and of 4.15 (§1.1). Before, it sat in the named-pointer clause. The Conventions bullet now names four pointer suppliers instead of five. Its §1.1 (live slots, s′ ≤ s live gives s′ live, moderation of a, 1/a and t at d) and §1.3 (coeff, act, coord_L, surcharge = log[K : ℚ] + cost + 1 and its three size bounds) were read at that head and state what the sections use. The section check now lists the roadmap among those "read against the head" (#9230 at c369113).
4. **A false supplier edge.** In Scope and ownership, the bullet on the family's headline read "the collection's production theorem supplies the eight arguments". Through the word "supplies", `depgraph.supplier_edges` took GlobalAndLocalRegistersPartV, HyperfiniteLengthCategoriesPartV, ObstructionToMixingPartIII, SimultaneousArithmeticRealizationPartV and SimultaneousNearMinimizers as suppliers. None of them is one; GlobalAndLocalRegistersPartV is not in the merge order. The bullet now says "gives". After the change `supplier_edges` returns exactly the 16 suppliers of the contracts.
5. **2.9 Check "No stamps".** Its numerical value was taken at one stamp: slush(3, 1, 1, 0, 1) = 1 + 100·log 13 ≈ 257.494936. For I empty the slush is slush(n, b, 0, 0, 1) = 1 + 100·log 5 ≈ 161.943791, which matches the 2.9(b) row of REV-DESIGN~3. The Check now gives the empty case and the one-stamp value side by side.
6. **5.22, where it belongs.** The sentence now says that the statement belongs in PressureLawsAndTaggedPacketsPartIV at the end of its Layer 3 (primes in windows, recurrence over periods, harvest and rebates). `additions.json` records 5.22 as a section of this roadmap: slug `mesh-coupon-price`, this roadmap as supplier, no unit file. That roadmap is in a pull request, so per addition rule 2 the statement stays here.
7. **Formal statements.** The Conventions bullet and sections 2.7, 2.11 and 6.20 name the six declarations of `Suggested.lean`. The bullet's list of not-statable headlines now matches the module docstring (2.10(b), 3.12(d) and the registers added).

## Duplication sweep

Searched by object in the pinned Mathlib and Tau Ceti, on main and at the open pull-request heads (`roadmaps grep --readme-only`: dye mask, orePi, mesh coupon, wise restriction systems; no match outside this roadmap), and in the board packages' READMEs (dye mask, orePi, wise restriction system, mesh coupon, side(x) = ⌈e^x⌉, chunk(m, b, clasp(x, f), RichAt(E, Envelope(r, R, wheels; only this package). In Tau Ceti, `⌈exp …⌉₊` occurs only inside proofs (`Analysis/SpecificLimits/LogarithmicTauberian.lean`, `NumberTheory/LSeries/WienerIkehara/BoundaryGrowth.lean`). `TauCeti.CompTree.exists_clog_card_le_cost` is a comparison-tree count, not a box count.

**Removals: none new.** The design already cites, rather than restates:
- common denominators: Mathlib `IsLocalization.exist_integer_multiples_of_finite` (Mathlib/RingTheory/Localization/Integer.lean:105) and `exists_integral_multiples` (Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean:115);
- the elementary facts of 2.7(a): `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`.

Every Mathlib name cited by the README was pinned with `#check` at the pin: the two above, `Ideal.absNorm_mem`, `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`, `Real.log_le_sub_one_of_pos` and `Algebra.TensorProduct.basis`.

**Ownership against open pull requests** was checked with the tools above and the three closest-roadmap lists of the worker's overlap report. RestrictionSpacesOfStationsPartV, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartVI, PressureLawsAndTaggedPacketsPartIV and GlobalAndLocalRegisters each own other objects, as the README's Scope says; no object is owned twice. No declaration of `Suggested.lean` has the qualified name of a declaration in a readable roadmap: SimultaneousFeasibilityOfPrices' Lean declares `Shape` and its counting lemmas, not codes of bounded volume.

## Supplier citations

Changed or re-signed supplier citations were read at the heads the section check names:
- RestrictionSpacesOfStationsPartII §§1.1 and 1.3 at c369113 (above);
- PressureLawsAndTaggedPacketsPartIV §3.7 at 9924448: its route step 3 states the coupon bound #(L × basis)·k·(h·log p·(1 + err) + μ) − r, which 5.22 isolates;
- RestrictionSpacesOfStations §1.6 at 6d21986: stamps with b ≤ 2a, order ⌈nt⌉;
- PressureLawsAndTaggedPackets §2.6 at 4300cfd: Harvest's second clause with the constant 100;
- the scope-only citations GlobalAndLocalRegisters §5.15, SimultaneousNearMinimizers §4.21, SimultaneousArithmeticRealizationPartV §5.24 and RestrictionSpacesOfStationsPartVI §§1.2 and 5.31, at their open heads;
- ObstructionToMixingPartIII §6.21 ("The veto") and HyperfiniteLengthCategoriesPartV §1.2, in their board designs.

The worker's citation list has seven citations found nowhere: the HyperfiniteLengthCategories family, SimultaneousArithmeticRealization, ObstructionToMixingPartIII, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegistersPartV. All are board-only texts, cited in pointer form or in prose only. InterpolationAtRetainedPlacesPartII (board design, ORDER line 639, after this roadmap at 638) cites only ids this README has: §§2.6, 2.7, 2.9, 2.10, 2.11, 3.12, 3.13, 5.19 and 6.20 with their clauses.

## Adversarial pass

Values recomputed in this job; the rows marked (Lean) are the statements written for `Suggested.lean`.

| Statement | Instances tried | Values computed | Result / change |
| --- | --- | --- | --- |
| 2.7 side (Lean `side`) | x = 0, 1, 2, 2.5, −10 | side = 1, 3, 8, 13, 1; log side = 0, 1.098612, 2.079442, 2.564949, 0. Also `side 0 = 1` proved by `simp` in the check file | agrees with the 2.7 Checks; ≥ 1 for every x |
| 2.7(b) first bound (Lean) | α = X(1)², I two points; I empty; x = −10 | log 9 = 2.197225 = 2·log 3 (equality); I empty forces #α = 1 and 0 ≤ 0; at x = −10 all differences are 0, #α = 1, 0 ≤ #I·log 1 = 0. Box X(x) at x = 0.5, 1, 2.5, 3 has maximal difference 1, 2, 12, 20 < e^x | true and sharp; strict < is what keeps the residues injective |
| 2.7(b) second bound (Lean) | x ∈ [0, 10] step 0.01, worst box [−e^x, e^x]; x = −10, #I = 1 | max of log(2⌊e^x⌋ + 1) − (x + 2) is −0.901388; at x = −10, LHS log 1 = 0 > RHS −8 | true for x ≥ 0; the hypothesis x ≥ 0 is necessary |
| 2.11(a) separation (Lean) | brute force m = 1..7, b ∈ [−2, 3.9] step 0.1, i, j ∈ [−40, 40] | 0 counterexamples in 2 721 600 pairs. Distance needed: m = 3, b = 2 gives side(2 − log 3) = 3, and 10 and 1 are congruent mod 3 with chunks 3 ≡ 0 ≡ 0, distance 9 > e² = 7.389. Congruence needed: i = 1, j = 0, chunks 0, 0, \|1\| < e², distinct | true. At m = 0 the congruence mod 0 is equality, so m > 0 is not needed for truth; kept as filed (Doubts) |
| 2.11(a) fine bound | w ∈ [−3, 8], g ≤ w on a grid | max of log side(w) − (w + e^(−g)) is −0.0000236 | true (near-sharp just above an integer value of e^w) |
| 2.11(b) granule cost | m = 0; g = log 2 | chunk constant at m = 0; w − log m + 2e^(−g) ≥ g + 2e^(−g) ≥ log 2 + 1 > 0 | bound nonnegative; no change |
| 6.20(a) (Lean) | masses 1/2, 1/3, x = 1; a colour of mass 0, x = 0; C = ℕ, masses 1, x = 1; x < 0 | 8 codes (n ≤ 6 = x·m, m = 1 + 2 + 3); infinitely many codes of volume 0; infinitely many one-slot codes; empty set | true; positivity and a finite colour type are both necessary, both in the Lean signature |
| 2.9(a) profile | ℚ(i), stamps ((1, 1.5), 1/2), ((1.5, 2), 1), n = 4, b = 1 | m = (2, 4); ℓ = 1.961659 = n·Σ t_iℓ_i = 1.961659; breadth 6 ≤ 10 | agrees |
| 2.9(b) no stamps | I empty, w = 0, o = 1 | slush(n, b, 0, 0, 1) = 161.943791; slush(3, 1, 1, 0, 1) = 257.494936 | Check value corrected (Corrections 5) |
| 2.9(b) ceiling | algebra of the route | max(0, o + w − ℓ) ≤ o + max(0, w − nΣt_iℓ_i) as ℓ ≥ nΣt_iℓ_i, o ≥ 0; 4 + B + breadth + ℓ ≤ 4 + (o + w) + 2#I(nb + 1) | route sound; no change |
| 2.10 mcap | n = 2, stamp ((1, 2), 1), b = u = v = o = 1 | 1 − 2 log 2 = −0.386294 → max 0; mcap = 252.490665 | agrees |
| 2.10(c) empty sum | J empty, u + d, v + d ≥ 0 | the log argument is ≥ 6, so slush > 0 and mcap > 0 ≥ entropy 0 | agrees |
| 2.8(a) exponent step | w = z = 3 | 2e³ = 40.171 ≤ e⁴ = 54.598; without + 1 it fails (2e^w > e^w) | agrees |
| 2.8(b) cube | A = ℤ, I a point, w = 1 | support {0, 1, 2}; entropy log 3 = 1.098612 ≥ 1; 2 < e | agrees |
| 3.12(a) radius | ℚ(i), basis (1, i), B = 0 | 10·D·e^0 = 20; tiling radius 1 + (1 + 1) = 3, r ≤ 4; kit clause needs e^(1+w) ≥ 10, true for w ≥ 1.31 | agrees |
| 3.12 discFactor | m = 3 | m·Δ = 3·(4R_K/2) = 3·2R_K | agrees |
| 3.13 readiness 4 | D = 2, #L = 1, m = 1, ℓ = log 2, g = 1, u = v = 0, w = 10 | 2·(20 − log 2 − 2e^(−1)) = 37.142188 | agrees |
| 3.13(a) fresh desk | w = 2.5; w = −1 | log 13 = 2.564949 ≥ 2.5; side(−1) = 1, e_x = 0 ≥ −C | agrees |
| 3.14 twist | ℚ, A = (1/2), cost 0 | Denom(A, 1) fails, Denom(A, 2) holds; twist 2p₂ − p₁ ∈ [−3, 3]; flare = 12.693147; e^(flare − 4) = 5961.915974 | agrees |
| 4.15 fine lengths | slot ((1, 2), 1), notch 1.5 | log 1.5 + log(4/3) = 0.405465 + 0.287682 = 0.693147 = log 2 | agrees |
| 4.15(b) convention | x ≤ s.a < s.b ≤ y, reversed convention | id ∘ 0 = 0 ≠ id = dial(min(x, y)) when X(s) ≠ 0 | stated convention forced |
| 5.16(d) windows | μ = 0.1, e = 2, band (1, 1.5) | t ≤ 0.2/1.5 = 0.133333; t ≥ 0.2/1 = 0.2 | agrees |
| 5.16 pane k_D = 0 | 𝔡 = R | dual = R^N; a submodule containing (1, U^d)^L is T^L, of length 0; Value iff ρ ≤ 0 | agrees |
| 5.19 allowance | D = 2, #L = m = b = n = 1, p = 2, err = μ_v = e^(−1) | 9.056652 = 5.545177 + 3.511475 | agrees |
| 5.19 no saving | X = B_s(sep), saving = −lint | fee = 0; ρ = −lint; allowance h·m·log p·D²#L + lint | agrees |
| 5.22 depth sum | p = 2, N = 10, h = 1, μ = 0.01; p = 3, N = 5, h = 2, μ = 0.3 | depths (108, …, 200), sum 0.720167 ≤ 0.752897, N·err 0.717735 ≤ 0.742897; depths (9, 11, 13, 17, 20), sum 2.562739 ≤ 3.037151; depth 21 at the last cell adds 0.024573 | agrees (the last cell's endpoint is exactly 3) |
| 6.20 dyadic(0) | bits = 0 | #Ω = 2 = 2^1 | agrees |
| 6.21 empty family | I empty | count = cap = 0, empty product of dimension 0 | agrees |

Context: every declaration of `Suggested.lean` carries its binders in its own signature (no `variable` block). A scratch file with `#check @name` for all six declarations was elaborated once. Each type matches its README statement: finite I, finite nonempty α and injective f in 2.7(b); x ≥ 0 only in the second bound; m > 0, the distance, the chunk equality and the congruence in 2.11(a); `[Finite C]` and positive masses in 6.20(a). Nothing changed after the comparison. Generality: the README states 2.7(b) for every finite I and α, and 6.20(a) for a grid, which has a finite colour type (SimultaneousFeasibilityOfPrices §1.1(a)). The Lean signatures are the same.

## Elaboration

`lake env lean packages/InterpolationAtRetainedPlaces/Suggested.lean`, run from the content checkout, gave 4 warnings `declaration uses 'sorry'` (lines 62, 71, 84, 95) and no other message.

The header came from `#min_imports`, which suggested one module, `Mathlib.Analysis.SpecialFunctions.Log.Basic`. The `#min_imports` line was removed and the file re-elaborated with the same 4 warnings. The file has no `set_option`, no sorry'd data, and imports no roadmap's or other package's module.

## Dependency check

```text
depcheck: 154 roadmaps, 809 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at e7d3cee)
sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- Full gate on a scratch clone of content main (388f2c8) with the three package files: `gate InterpolationAtRetainedPlaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`. The content checkout was left clean.
- `additions.package_problems`: `[]`. `depgraph.sign_problems`: 0. The gate scans for process residue, TeX and LaTeX: none.
- `depgraph.supplier_edges` gives the 16 suppliers of the contracts and nothing else (Corrections 4).

## Sources

`sources.toml` keeps its three entries (OAI26TSF, OAI26BSD, OAI26lib); nothing new is cited. To confirm C01 and C02, two more files of the formal library were read online at the recorded commit 25d68c0: `RankCircuits/Rectangle/Probe/Wave.lean` and `EllipticRank/Flux/Pool.lean`. Both are inside the manifest's OAI26lib locator; this added no entry.

`## References` holds only the collection's texts (two machine-written manuscripts and their formal library). The statements new with that collection are, as the README states them, all of Layers 1, 3, 5 and 6, and 2.5, 2.6, 2.8–2.11 and 4.15:
- marks, dyes, hues and the dye mask;
- packet operations, sinks, envelopes and loads;
- small decks and cubes;
- the entropy ceiling, the masked cap and the coat;
- granules;
- swatches, the spin and twists;
- the dial of a wise restriction system;
- hearing, dispatch, weaves, the discount and the price of mesh coupons;
- rich palettes and product ores.

Classical facts in the text are cited to Mathlib (common denominators, ceilings, divisibility, Galois counts, number-field embeddings, tensor bases) or compared with EntropyAndSourceCoding §1.1 and UnboundedOperators §1.5 on main. The counting of 2.7 is elementary and its route is written out.

## Filed text

Each row refers to the filed text of board issue #41808.

| Filed section | Here | Disposition |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership, Boundaries | reworded. The family citations follow the ids the cited texts now carry: ObstructionToMixingPartIII §21 → §6.21, SimultaneousArithmeticRealization §§15(e), 16, 17 → §§3.15(e), 4.16, 4.17, SimultaneousArithmeticRealizationPartV §24(c) → §5.24(c), HyperfiniteLengthCategoriesPartV §2(d) → §1.2(d), SimultaneousNearMinimizers §21 → §4.21, GlobalAndLocalRegisters §15(d) → §5.15(d), GlobalAndLocalRegistersPartV §16(d) → §6.16(d), RestrictionSpacesOfStationsPartII §§8, 9, 19(a) → §§3.8, 3.9, 5.19(a), RestrictionSpacesOfStationsPartVI §§2, 31 → §§1.2, 5.31. Only the verb of the production-theorem sentence changed ("gives") |
| Statuses (T1, T2) | Conventions, Sources and status; every section | same |
| Notation, owned elsewhere | Conventions; Exact supplier contracts | reworded; the homonyms are disambiguated (wire(sh), coef, spot, Reach, yield, mcap, 𝔪, Θ, ℒ) |
| §1 | 1.1 | reworded; four mark laws, acceptance and both clauses |
| §2 | 1.2 | reworded. The filed classification cites LinearFormsInLogarithms §3.3, a roadmap this brief forbids as a supplier; the fact is cited: Mathlib `IsLocalization.exist_integer_multiples_of_finite`, which states it for every localisation (here O_K → K at the nonzero elements) |
| §3 | 1.3 | reworded; (a), (b) under PrismAPI and K Galois as filed, with the primed forms added |
| §4 | 1.4 | reworded; palette written wire(sh); (a)–(c) as filed, with the primed forms added |
| §5 | 2.5 | same |
| §6 | 2.6 | same; Sink for every I, finite and nonempty I where the filed clauses ask |
| §7 | 2.7 | same; (b) also in Lean (`log_card_le_mul_log_side`, `log_card_le_mul_add_two`) |
| §8 | 2.8 | same |
| §9 | 2.9 | same; the "No stamps" Check value corrected (not a filed statement) |
| §10 | 2.10 | reworded; cap written mcap |
| §11 | 2.11 | same; the separation of (a) also in Lean (`eq_of_chunk_eq_of_modEq`), with m > 0 as filed |
| §12 | 3.12 | reworded; both width regimes, Copy, alignment and the direct load |
| §13 | 3.13 | same |
| §14 | 3.14 | reworded. The filed Needs item LinearFormsInLogarithms §3.3 is cited: Mathlib `exists_integral_multiples` and `Ideal.absNorm_mem` (that roadmap is one this brief forbids as a supplier) |
| §15 | 4.15 | same; the length category written ℒ |
| §16 | 5.16 | reworded; the palette written coef, Fits written Reach, flare written spot; all five clauses |
| §17 | 5.17 | reworded; the pane depth d_D kept apart from the natural denominator d |
| §18 | 5.18 | reworded; the submodule written Θ |
| §19 | 5.19 | same; route through 5.22 |
| §20 | 6.20 | same; (a) also in Lean (`finite_setOf_codeVolume_le`) |
| §21 | 6.21 | reworded; read written yield; locator per C02 |
| Why it matters (end goal) | Summary, first two sentences | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through InterpolationAtRetainedPlacesPartV and Parts II–IV |

No row reads `corrected:`: no earlier repair corrected a filed statement.

## Beyond the filed text

- Section 5.22, the mesh coupon and its price. It is the coupon bound inside the route of PressureLawsAndTaggedPacketsPartIV §3.7, stated as a section here, with the sentence on where it belongs. 5.19 uses it.
- The primed clauses (the clause without PrismAPI, from PressureLawsAndTaggedPacketsPartIII §3.8).
- The Checks and worked examples.
- The comparisons with OAI26TSF Definitions 8.12–8.20 and Theorem 8.19.
- The Lean statements of 2.7(b), 2.11(a) and 6.20(a), and the `additions.json` record of 5.22.

## Doubts about the filed text

- §11(a): "If m > 0" is not needed for the separation. At m = 0 the congruence modulo 0 is equality, so the conclusion follows at once, and integer division by 0 gives the chunk 0. The hypothesis is carried as filed, in the README and in Lean.
- §2 and §14 cite LinearFormsInLogarithms §3.3. That roadmap is on this brief's list of roadmaps never cited as suppliers, so the citation is carried as the Mathlib declarations that state the fact (rows above).
- The filed status "proved in the collection's Lean development" rests on OAI26lib at commit 25d68c0, which was read as source text and not rebuilt; this job reopened Wave.lean and Pool.lean.
