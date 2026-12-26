# FIX-PKG-InterpolationAtRetainedPlaces~2

One review, `REV-PKG-InterpolationAtRetainedPlaces`: two findings (F01, F02; its Summary calls them R01, R02), three small corrections (C01–C03) and two format notes (N01, N02). All were applied. The two "Questions for the author" and the section "For the human reviewers" list no finding; the first question is answered by the F01 repair (below).

## F01 (P2) — applied

Scope and ownership, Boundaries, second bullet. Old: "the goal of the mixing obstruction (ObstructionToMixingPartIII §6.21(d)); … Hospitality (SimultaneousArithmeticRealization §4.16);". New: "… (ObstructionToMixingPartIII §6.21(d), proved by the theorem of that section); … Hospitality (SimultaneousArithmeticRealization §4.16(a), proved in SimultaneousArithmeticRealization §4.16(b) from the modular prices of the star scene, which ArithmeticTensorProductFormulaPartX §4.2(a) proves);".

Verification. ObstructionToMixingPartIII (accepted board design, `packages/ObstructionToMixingPartIII/design/README.md`), §6.21: clause (d) is the goal, and the section's **Theorem** says NeedsSampling implies the goal, SamplingFromExpandingNetsPartII §4.19(b) proves NeedsSampling, "so the goal holds". The filed status is borne out. SimultaneousArithmeticRealization §4.16, read in all three candidate board designs (branches of chris-x63, chris-x64 and chris-x65): (a) defines Hospitality. (b) is the **Theorem** "if the star scene over ℕ has modular prices, Hospitality holds", and its *Deep terms* line says ArithmeticTensorProductFormulaPartX §4.2(a) proves that hypothesis. I read ArithmeticTensorProductFormulaPartX §4.2(a) at the head of its pull request: "The star scene over ℕ has modular prices", T1 given its 2.8 and 3.11, with no hypothesis. The review's smallest change ("proved in its §4.16(b)") would leave out the hypothesis that the reviewer's own question points to. So the repair names that hypothesis and the section that discharges it. The filed status, "proved", still holds, so the filed status is carried, not weakened. "its §4.16(b)" is written out as "SimultaneousArithmeticRealization §4.16(b)", because the tools would read a bare "its §x" as one of this roadmap's own ids.

Pattern: the six hypotheses are named only in this sentence. The Summary says "six named hypotheses" without listing them, and `Suggested.lean` does not mention them. No other occurrence.

## F02 (P2) — applied

5.16, the definition of the hearing. Old: "hears(h, w, x) = {r ∈ R^N : Hit_w(label, 0, h, a ↦ map(r·x(a)))}, the integer coordinates of x being read in R;". New: the same, followed by ", an R-submodule of R^N;". A new first route bullet gives the proof, and the status line now reads "that the hearing is an R-submodule, and (a), (c) and (d), T2". The Locators gain RP/ScalarHit.lean (hit_zero, hit_smul) and RC/W/Slope.lean (World.Hit.add).

Verification. OAI26lib RP/Ray.lean at commit 25d68c0 (fetched by the sources service, extraction lines 52–58) declares `hears … : Subspace P ι`. Its carrier is the Hit set, zero_mem' comes from hit_zero, add_mem' from World.Hit.add, and smul_mem' from tone_smul (tone(c·r) = map(c)·tone(r), lines 33–35) with hit_smul. hit_zero and hit_smul are in RP/ScalarHit.lean (lines 31 and 38). World.Hit.add is in RC/W/Slope.lean (line 242), from the closure of Deep under sums. No supplier states that Hit is closed under sums: I read PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 at its head. So the route is T2, naming the library's steps. The one T1 input it uses from a supplier is the Check "Deep_k(h, 0) holds" of PressureLawsAndTaggedPackets §1.4, and §1.4 is already on the *Needs:* line of 5.16.

Pattern: 5.16(d) applies dual to Y = {y : a·y ∈ X} and did not say that Y is a submodule. It now reads "the R-submodule Y = {y : a·y ∈ X} (the preimage of X under multiplication by a)". The other place that applies dual, step 2 of the route of 5.22, already says that Y_i is an R-submodule. coef(h, w) is a dual, so it is a submodule by definition.

## Small corrections and format notes (applied)

- C01: the Summary's discount bullet now reads "X a land such that X and its preimage under r contain the canonical berth of s and X contains p^m and U^dusk times the separated berth". This matches 5.19, hypotheses 2–3.
- C02: the last sentence of the definition in 1.4 gains "(the record tags of M2 Definition 8.14, p. 173, which tag every lane of the output minus a matrix combination of the inputs)". I checked this against OAI26TSF lines 8575–8582: each record's tag is imposed on every lane of y − Σ_j A_ji·x_j.
- C03: the Comparison of 2.9 now opens "the paragraph after M2 Theorem 8.19 (p. 175) bounds … and, under the theorem's third condition, every output with (w − µ)⁺ in place of w − µ". OAI26TSF lines 8655–8662 hold the theorem's display (the lower bound with −ϵ∗). The upper bound and its (w − µ)⁺ form are in the paragraph "An entropy bound for wide outputs" (lines 8663–8683). The Comparison of 5.19, "Theorem 8.19 … subtracts Σ_v n_v gap_v", is in the theorem's own height display (line 8662), so it stays.
- N01: Conventions, Fields and colours, now has "R_K = log|d_K|/D the root discriminant logarithm, d_K the discriminant of K (PressureLawsAndTaggedPackets, Conventions)". This is PressureLawsAndTaggedPackets' definition (its Conventions, R_K = log abs(d_K)/n_K).
- N02: the OAI26lib locator in `sources.toml` now lists Rectangle/Probe/ScalarHit and Rectangle/Probe/Tune, and also W/Slope (World.Hit.add), which the F02 route cites. The References entry for OAI26lib names RankCircuits/W/Slope.lean. Every library file the README names (42 paths, checked by grep) is now in the locator.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| hears(h, w, x) is an R-submodule | r = 0; a label with k = 0; N = ∅; c = 0 | Deep_k(c, 0) holds, so 0 ∈ hears; Deep_0 holds always, so hears = R^N; R^∅ = {0} = hears; c·r = 0 ∈ hears | true; agrees with the library's `Subspace` | added with T2 route |
| Y = {y : a·y ∈ X} is a submodule | a = 0; a = 1 | a = 0: Y = R^N (0 ∈ X); a = 1: Y = X | true (preimage of a submodule under a linear map) | wording only |
| Summary, discount hypothesis 2 | r = 0; r = id | r = 0: r^*(X) = everything, so the condition is B ≤ X, as in 5.19; the old reading would force X = everything. r = id: B ≤ X | new wording equals 5.19 | C01 |
| R_K | ℚ; ℚ(i) | ℚ: log 1/1 = 0; ℚ(i): log 4/2 = 0.693147 | positive for a nontrivial discriminant | N01 |
| Scope, Hospitality | the three candidate SAR designs; ATPF X §4.2(a) | 3 of 3 designs: (b) assumes the modular prices of the star scene; ATPF X §4.2(a) proves them with no hypothesis | the combination proves Hospitality, as filed | F01 |
| Scope, goal of the mixing obstruction | OTM III §6.21 theorem | NeedsSampling ⇒ goal; NeedsSampling from SamplingFromExpandingNetsPartII §4.19(b) | proved, as filed | F01 |

No Check uses the changed objects as computed values. The 5.16 Check "pane with k_D = 0" (𝔡 = R, so dual(X) = R^N) is unaffected.

## Checks

Dependency check:

```text
depcheck: 156 roadmaps, 823 edges, 0 problem(s)
```

(No UPWARD, CYCLE or moved line. The review's run had 155 roadmaps and 815 edges. The difference is the citation of ArithmeticTensorProductFormulaPartX §4.2(a) in the Boundaries bullet, a roadmap earlier in the merge order.)

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at e7d3cee)
sections: 0 finding(s) against c45d5ef01637 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Elaboration: `lake env lean packages/InterpolationAtRetainedPlaces/Suggested.lean`, run from the content checkout, gives four warnings `declaration uses 'sorry'` (lines 62, 71, 84, 95) and nothing else. `Suggested.lean` is unchanged in this round, so its declarations and elaborated signatures are as `signatures.md` records. No README statement mirrored in Lean changed, so `#check @name` had nothing new to compare.

`sources check packages/InterpolationAtRetainedPlaces/sources.toml`: 0 problem(s). `roadmaps resolve` lists the same seven leads as the worker's list, each one line lower because of the line added in Conventions: HyperfiniteLengthCategoriesPartIII §2.4, HyperfiniteLengthCategories §§4.9, HyperfiniteLengthCategoriesPartII §2.6, SimultaneousArithmeticRealization §2.8, ObstructionToMixingPartIII §6.21, HyperfiniteLengthCategoriesPartV §1.2 and GlobalAndLocalRegistersPartV §6.16. Each resolves to a board design. The new citation ArithmeticTensorProductFormulaPartX §4.2 resolves. Lean names found nowhere: none.

## For the maintainer

- No name that other roadmaps cite changed. No section id changed. The Lean file is unchanged.
- The review's second question (whether 6.20(a), the finiteness of codes of bounded volume on the grids of SimultaneousFeasibilityOfPrices §1.1, is owned here) is not a finding, and this round leaves it alone. The Scope list already names "RichAt, Rich, dyadic rolls, lines and broad scripts (6.20)" as owned here.
- Hospitality is proved only from ArithmeticTensorProductFormulaPartX §4.2(a) together with SimultaneousArithmeticRealization §4.16(b). The Boundaries bullet now says this, and it remains prose (no *Needs:* line), as before.

## Filed text

| Filed section | Here | Disposition |
| --- | --- | --- |
| Scope paragraph | Scope and ownership, Boundaries, second bullet | reworded. Hypotheses (1) and (3) now carry their filed statuses: "proved by the theorem of" ObstructionToMixingPartIII §6.21 (filed §21) and "proved in" SimultaneousArithmeticRealization §4.16(b) (filed §16(b)), with the clause letter (a) of Hospitality restored. The ids follow the numbering those texts now carry, as in the package report |
| Layer 5 preamble (§§16–19), the hearing | 5.16 | reworded; the filed assertion "an R-submodule" is now carried, with its route |
| §4 | 1.4 | reworded; the filed comparison "(the record tags of M2 Definition 8.14)" is now carried |

No row reads `corrected:`. This round made no departure from a filed statement.

## Beyond the filed text

- In the Boundaries bullet, the hypothesis of SimultaneousArithmeticRealization §4.16(b) (modular prices of the star scene) and its proof in ArithmeticTensorProductFormulaPartX §4.2(a). The filed text says only "proved in its §16(b)".
- In 5.16, the route of the submodule assertion (T2, the library's steps), and the remark that Y in (d) is a submodule.
- In Conventions, the definition of R_K, cited to PressureLawsAndTaggedPackets.

## Doubts about the filed text

None. The filed status of Hospitality ("proved in its §16(b)") holds: §4.16(b) in every candidate design is conditional on modular prices of the star scene, and ArithmeticTensorProductFormulaPartX §4.2(a) proves them unconditionally.
