# Repair of the design of SimultaneousArithmeticRealization, round 2

One review: REV-DESIGN-SimultaneousArithmeticRealization. It raises one finding (F01, which its summary also calls R01), five small corrections (C01–C05) and one format note (N01). Files changed: `packages/SimultaneousArithmeticRealization/design/README.md` and `packages/SimultaneousArithmeticRealization/design/plan.json` (the test entries that mirror the changed Checks). `sources.toml` is unchanged.

## F01 (P2) — applied

The finding is right. By 1.1(d), a good brick has |σ_a| = 1. With active tag a = 1 and shifts e_0 we get σ_1 = 0, so that brick is not good, and Fits fails for two reasons instead of one. In the Check "A stock with Fits" of 1.1, "With shifts e_0 instead, the brick is still good" → "With active tag 0 and shifts e_0 instead, the brick is still good (|σ_0| = 1) … ; with active tag 1 and shifts e_0 the brick would not be good, as |σ_1| = 0". The plan's test "stock with Fits" changes with it.

Recomputed: with active tag 0 (= H) and σ = e_0, |σ_0| = 1, |σ_i| ≤ 1 ≤ 2d, |c_i| = 0 ≤ M and widths s^1000 ∈ [1/M, s^1000] (since M ≥ s^(−1000)). So the brick is good. The cell is unchanged and good, its τ_H is 0, there is a slot, and 1 ≤ M. The only clause of Fits that fails is "the shift at H of every brick is 0", since σ_H = 1. The added clause is a negative control on |σ_a| = 1.

Searched for the same pattern. The 1.2 Check "The only signed cell table of the stock of 1.1 (Checks) is 0" uses the first stock (active tag 1, e_1) and is unchanged. The 1.2 Check "Colour preservation keeps post signed" needs only a signed table, not a good brick. The 1.6 Check takes |σ_a| = 1 as given. The route of 1.6(g) (the active tag is not H under Fits) agrees with the new instance, whose active tag is H and which fails Fits.

## Small corrections and the note

None is disputed. Each is listed here so the next review can find it.

- **C01.** Not applied this round, because its condition does not hold yet. None of the five suppliers (ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPacketsPartX) is on main, in an open roadmap pull request, in the merge order, or has a design folder in this board checkout. I checked whether the signed form would be accepted now. In a scratch copy, the single Needs line of 1.2 was written `ActivationOfProjectedProductsPartII §4.14`. The section check then printed `UNRESOLVED: … ActivationOfProjectedProductsPartII §4.14: no roadmap has that name` and `sections: 9 finding(s)`. Today the bare form is the only one the checks accept. The bare ids that coincide with ids of this roadmap (1.1, 1.2, 1.5, 1.6, 2.8, 3.14) all point to earlier sections from the sections that cite them, so a reading as this roadmap's own creates no cycle. The section check reports 0 findings.
- **C02.** Applied. In Scope and ownership, "the inventory theorem (SimultaneousFeasibilityOfPricesPartII, its §5.17(e))" → "the inventory theorem (recalled in SimultaneousFeasibilityOfPrices, its §3.13, and stated with its proof in SimultaneousFeasibilityOfPricesPartII, its §5.17(e))". The filed text of SimultaneousFeasibilityOfPrices puts its §§11–13 in Layer 3, and its §13 is "The inventory theorem, recalled", without a status. Its Part II puts §§13–17 in Layer 5 and states the theorem at §17(e). I wrote "recalled" rather than the review's "stated", because the supplier's filed text says that §13 only recalls the theorem. The `## Filed text` row is below.
- **C03.** Applied, and the same pattern repaired in one more place.
  - 2.10, second Check: d = 1000 → d = 10^6, the least d of a dial. Values: κ ≥ 10^(−(10^6 + 8)); ε ≤ 10^(−6·10^6); ε^94 ≤ 10^(−5.64·10^8) ≤ κ.
  - 3.13, second Check: "ρ = width = G = 10^6 (at the bottom of the allowed range)" → the dial of 2.7 (Checks), with G = 2^30720, width = 2·log 2, ρ = G and M_I = 2^1966080. Then vol(Pair r) = 4·log 2·2^30720 ≈ 2^30721.47 ≤ 2G² = 2^61441 ≤ M_I. I did not use the review's G = 10^6144, because 2.7 (Checks) says that no scale has J = 10^6, so the lower bound G ≥ 10^6144 need not be attained. The dial of 2.7 is an instance the roadmap itself exhibits.
  - Same pattern: the 2.11 Check "Two rows" was computed at N = 1, but a stage's dial has N ≥ d^10000 ≥ 10^60000. It is restated at every N as "The wrap at row 0": prev(0) = 2N − 1 is odd, the offsets are half and −half, and at H the identity cen(0, c) = cen(2N − 1, c) + hop(0) reads half = −half + 2·half. With prev(0) = 0, as subtraction in ℕ would give, the identity would ask hop(0) = 0, which is false. The Layer 2 Examples line follows ("the wrap of the rows at row 0"), and so does the plan's test.
  - Checked and kept: 1.4 Check (d = 1000 is a valid environment); 1.5 Check (z = 2 is allowed by 1.5(b), which holds for every z ≠ 0); 5.18 Check (already marked as outside the dial's range); 5.19 Check (the worst case of the stated bound Ry/Rx(k) ≥ s^(−300), which proves A(k) ≥ θ for every larger ratio).
- **C04.** Applied. In 5.20 item 1, "(ε^100 needs at most 96 tags)" → "(the route of 1.5(c) gives ε^100 for at most 95 tags)". With g tags the route gives factor ≥ ε^(g+2), payload ≥ ε² and mass ≥ (1 − s^490)·ε^(g+4). At g = 95 this is ≥ ε^100, since ε ≤ 1/2 ≤ 1 − s^490. At g = 96 it is (1 − s^490)·ε^100 < ε^100. This parenthesis is a design addition, not filed text.
- **C05.** Applied. In the 2.11 Check "The fuel ratio", "the fuel is ε/s^20 times lighter in the vertical" → "up to these factors the fuel's vertical share is ε/s^20 times the brick's, and ε/s^20 ≤ s^(10^6 − 20) < 1 (2.7)". The ratio is v/δ = ε²/(εs^20) = ε/s^20.
- **N01.** Applied. The Conventions bullet "Formal statements" now plans only the headline that can be stated at the pins: the pins 1.6(a)–(f), with the definitions of 1.1 they use. It names 1.3, 2.7 and 5.18(b) as README-only steps and side conditions, says that the cone criterion 1.4(c) would need a native definition of a sector, and names the other headlines (hosts, the uniform fees, the activation supply) as resting on carriers of other roadmaps. 1.6(g) is left out because it uses cellSector, that is, sectors.

## Checks run

Dependency check (`gate --candidate … --only SimultaneousArithmeticRealization`), output:

    candidate: SimultaneousArithmeticRealization is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
    depcheck: 111 roadmaps, 510 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check (`gate --sections … --name SimultaneousArithmeticRealization`), output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); RankAndOrderOfVanishing (#7620 at 12317da)
    sections: 0 finding(s) against 5417c4d6ebdd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`Suggested.lean`: a design has no Lean file, so no elaboration or `#check` comparison was run. `plan.json` still parses as JSON after the edit. Its `gaps` list is still empty, and no `gap:` prerequisite was added.

## For the maintainer

- No name that other roadmaps cite has changed. No section, layer or id was added, removed or renumbered. Only Check texts, one Examples line, one Conventions bullet, one parenthesis of 5.20 and one Scope citation changed.
- C01, second point: the review asks for this roadmap to be placed after all five unreadable suppliers, not where the dependency check puts it (after ArithmeticTensorProductFormulaPartX). That is a merge-order decision outside this package. When those suppliers get readable texts, their citations should be rewritten in signed form (`ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 4.14 and 4.15`, and so on).
- No new construction was added, so no new ownership question arises. The C02 citation is in Scope and ownership, not on a Needs line.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, brick with active tag 0, shifts e_0 | valid environment; centres 0, widths s^1000 | abs(σ_0) = 1; abs(σ_i) ≤ 1 ≤ 2d; abs(c_i) = 0 ≤ M; 1/M ≤ s^1000 as M ≥ s^(−1000); σ_H = 1 ≠ 0 | good brick; Fits fails at the H-shift clause only | F01 |
| 1.1 Check, brick with active tag 1, shifts e_0 | same | abs(σ_1) = 0 ≠ 1 | not good (negative control) | F01 |
| 2.10 Check, window ε^94 ≤ κ | d = 10^6 (the dial of 2.7, Checks) | κ ≥ 10^(−1000008); ε ≤ s^(10^6) ≤ 10^(−6·10^6); ε^94 ≤ 10^(−564000000) | holds | C03 |
| 2.11 Check, wrap at row 0 | any N ≥ 10^6; i = 0 | prev(0) = 2N − 1 odd; cen_H: half at 0, −half at 2N − 1; hop(0)_H = 2·half; half = −half + 2·half; with prev(0) = 0: hop(0) = 0 against 2·half > 0 | holds; the wrong variant fails | C03 (pattern) |
| 2.11 Check, fuel ratio | v = ε², δ = εs^20 | v/δ = ε/s^20 ≤ s^(10^6 − 20) ≤ 10^(−5999880) | below 1, as worded | C05 |
| 3.13 Check, register pair | dial of 2.7 (Checks), ρ = G = 2^30720, width = 2·log 2 = 1.386294 | vol(Pair r) = 2·G·1.386294 = 2^30721.471; 2G² = 2^61441; M_I = 2^1966080 | holds; agrees with 3.15 Check (vol(S r) = ρ·width is half of vol(Pair r)) | C03 |
| 5.20 item 1, tag count | g = 6, 95, 96 | mass ≥ (1 − s^490)·ε^(g+4): ε^10-level at g = 6; at g = 95, (1 − s^490)·ε^99 ≥ ε^100 as ε ≤ 1/2; at g = 96, (1 − s^490)·ε^100 < ε^100; κ ≥ 10^(−(d+g+2)) ≥ ε needs d + g + 2 ≤ 100000d | 95 is what the route gives | C04 |
| Scope, inventory theorem citation | supplier filed texts | SimultaneousFeasibilityOfPrices Layer 3 = §§11–13, §13 "recalled", no status → §3.13; Part II Layer 5 = §§13–17, theorem at §17(e) → §5.17(e) | ids follow the Conventions' rule for these suppliers | C02 |
| Conventions, formal statements | carriers of 1.6(a)–(f), 1.6(g), 1.4(c), 4.16, 4.17, 5.19(c) | 1.6(a)–(f): reals and functions on {∗} ⊔ Axis(d), Fin 6 (Mathlib); 1.6(g): cellSector (sectors, not at the pins); 1.4(c): existence of a sector; 4.16, 4.17: scenes, costs, kits, setups; 5.19(c): activation problems and the angular measure | only 1.6(a)–(f) can be stated at the pins | N01 |

## Beyond the filed text

The rewritten Checks of 1.1, 2.10, 2.11 (two) and 3.13, the parenthesis of 5.20 item 1, and the Conventions bullet on formal statements are all design additions, not filed text. Each is true as computed above.

## Doubts about the filed text

None from this round.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Statement or topic, Scope paragraph: "the inventory theorem (SimultaneousFeasibilityOfPrices §13)" | Scope and ownership, fourth item of "It leaves" | cited: SimultaneousFeasibilityOfPrices, its §3.13 (the filed §13, by that supplier's layer numbering), with SimultaneousFeasibilityOfPricesPartII, its §5.17(e), where the theorem is stated and proved, beside it; the filed citation is now carried |
| §1 (1.1) | 1.1 | same: only a Check changed, and it is not filed text |
| §10 (2.10) | 2.10 | same: only a Check changed, and it is not filed text |
| §11 (2.11) | 2.11 | same: only two Checks changed, and they are not filed text |
| §13 (3.13) | 3.13 | same: only a Check changed, and it is not filed text |
| §20 item 1 (5.20) | 5.20 item 1 | same: the changed parenthesis is a design addition; the filed comparison is unchanged |
