# FIX-PKG-InterpolationAtRetainedPlacesPartII~2

Repair of the package round 2 review (`REV-PKG-InterpolationAtRetainedPlacesPartII`). It has one finding (F01, called R01 in the review's summary), two small corrections (C01, C02) and three format notes (N01–N03). The only file changed is `packages/InterpolationAtRetainedPlacesPartII/README.md`. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## F01 (P2) — applied

The finding is right. At the head of its open pull request, RestrictionSpacesOfStationsPartV §1.5 ("Pulses, heights and plays") defines pulses, beats, plays and rhythm(r), and nowhere mentions a load. RestrictionSpacesOfStationsPartII §1.2(a) ("Matrices at a station") defines "the *load* load(e) = e/n", next to fare(p, e) = e·log p/n. RestrictionSpacesOfStationsPartV's own contract with Part II gives load to Part II §1.2. Part V §1.5 is still needed by 5.32, because the route uses rhythm(1) (dusk ≥ rhythm(1)).

Changes:
- 5.32: "load of RestrictionSpacesOfStationsPartV §1.5" → "the load load(e) = e/n of RestrictionSpacesOfStationsPartII §1.2(a)".
- 5.32 *Needs:*: "RestrictionSpacesOfStationsPartII §§1.1 and 3.13" → "§§1.1, 1.2 and 3.13".
- Supplier contracts: Part V "§1.5 (pulses, loads)" → "§1.5 (pulses, beats and rhythm)"; Part II §1.2 gains "and (a) the load load(e) = e/n".

The pattern elsewhere:
- The two lists of what RestrictionSpacesOfStationsPartII supplies now include "the load": the Conventions table row "RSS II §§1–4…" and the Scope and ownership bullet.
- "load" also names the parent's load of a mark (InterpolationAtRetainedPlaces §2.6(c), used in 4.20, checked in that roadmap's accepted design). The "Letters with two meanings" bullet now says the two are different.
- Every other mention of a load (Summary line, 4.20, the 4.24 locators, Scope, the InterpolationAtRetainedPlaces contract) refers to the parent's notion. Each is attributed correctly.

## Small corrections and format notes

- **C01, applied.** In the accepted design, HyperfiniteLengthCategoriesPartII §5.14(d) defines Slackbits_i = ⌊Qbits_K/idx^i⌋ and Slack_i = 2^(Slackbits_i). The route of 2.12 now reads "Slack_(6.3·10^8) = 2^⌊Qbits_K/idx^(6.3·10^8)⌋ ≤ 2^(Qbits_K/idx^(6.3·10^8)) ≤ N0^40". No other occurrence writes Slack without the floor. The other two `idx^` formulas (2.10, 2.11) are Qbits_i = 2^(idx^(i+1)), which has no floor in the supplier.
- **C02, applied.** The last Downstream consumers bullet now says that the collection's formal proofs of the results stated by ZerosOfEllipticLFunctions and RankAndOrderOfVanishing apply the construction, and that its formal proof of the finiteness stated by TateShafarevichFiniteness repeats it with more data. This follows the filed "Why it matters" paragraph.
- **N01, applied.** In 1.3(b), "(mask(u), mark(table G), win(j), nil(a))" became "(the marks mask(u) and gate(g) of a table g, win(j), nil(a))". This matches 1.7(c)'s gate and the library's `countable_key` (OAI26lib AM/Production.lean, the `mark (.gate g)` constructor, extraction lines 53–58).
- **N02, applied.** The Conventions bullet on the universe now says "hlog = ★log and hexp = ★exp (HyperfiniteLengthCategories §3.7(c))". In that roadmap's accepted design, §3.7(c) gives ℝˢ "★ of exp and of log".
- **N03, nothing to apply.** None of the six board-only suppliers (InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization, ObstructionToMixingPartIII, HyperfiniteLengthCategories and its Parts II and V) is on main or among the open roadmap pull requests listed for this job. So the convention the note describes still holds, and no ids move onto *Needs:* lines yet.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.32 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a): load(e) = e/n |
| 5.32 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | yes | (c): rhythm(1) beats bar/4, used for dusk |

## Checks run

Dependency check:

```text
depcheck: 156 roadmaps, 824 edges, 0 problem(s)
```

Section check (pull-request numbers and commit ids left out):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartII; PressureLawsAndTaggedPacketsPartIV; GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartXI; RestrictionSpacesOfStationsPartV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check printed an UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Lean: `lake env lean packages/InterpolationAtRetainedPlacesPartII/Suggested.lean`, run from the content checkout, printed one message: `declaration uses 'sorry'` at line 101 (the theorem `finite_setOf_commonPrice_lt`). The file is unchanged, so its elaborated signatures are the six recorded for this job. No `#check @name` comparison was needed.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 5.32, lint with load(e) = e/n | ℚ(i), p = 2, diff(2) = log 2, toy n = 10, m = 3, bar = dg = 1 | sepBill = 2·3·⌈log 2/log 2⌉ = 6; load = 0.6; lint = 0.6·(2·log 2 + 0.1)·e^(−10) = 0.6·1.486·4.54·10^(−5) ≈ 4.0·10^(−5) | lint ≈ (sepBill/n)·(moderate)·hexp(−n). With sepBill ≤ floorWide·n, load(sepBill) ≤ floorWide, so lint is tiny, as stated | attribution only |
| same, wrong variant (load = identity) | same | 6·1.486·4.54·10^(−5) ≈ 4.0·10^(−4) | the factor n differs, which the Part II §1.2 citation now fixes. In the hyperreal statement, hexp(−n) makes both tiny, so the statement's truth does not depend on the attribution | none |
| 2.12 route, Slack with floor | toy Qb = 2^20, idx^i = 2^10; also Qb = 10, idx^i = 3 | ⌊2^20/2^10⌋ = 1024, so 2^1024 ≤ 2^1024 ≤ 2^(40·2^20/2^13) = 2^5120; ⌊10/3⌋ = 3, so 2^3 = 8 ≤ 2^3.33 = 10.08 | floor ≤ value always. The last step needs idx^i ≥ 2^13/40 ≈ 205, which holds because idx is infinite | C01 |
| 1.3(b), keys | `Option U ⊕ Table ⊕ J ⊕ Stub` | none ↦ mask(none) = full; u ↦ mask(u); g ↦ gate(g); j ↦ win(j); a ↦ nil(a) | surjective onto the four kinds of key, as in `countable_key` | N01 |
| Conventions, hlog = ★log, hexp = ★exp | 1, 0, e | hlog(1) = ★log(std 1) = std 0 = 0; hexp(0) = 1; hlog(hexp(1)) = 1 | std commutes with the transferred functions (HyperfiniteLengthCategories §3.7) | N02 |
| Letters with two meanings, the two loads | 4.20 batch; 5.32 lint | 4.20: a load of a mark is a finite nonempty set of blocks with a desk and a map (InterpolationAtRetainedPlaces §2.6(c)); 5.32: load(e) = e/n ∈ ℝˢ | different objects, so the bullet is needed | added clause |

## Notes for the maintainer

- No Lean name changed. No id this roadmap defines changed. Other roadmaps are not affected.
- The review's "Not verifiable" item still stands: SimultaneousArithmeticRealization is a board design that is not yet accepted and is not in the merge order. No edit to this package can settle it.
- Ownership against open pull requests: no new statement was added, so no new ownership question arises.

## Beyond the filed text

- In Conventions, one clause separating the parent's load of a mark from load(e) = e/n.
- "The load" added to the two lists of what RestrictionSpacesOfStationsPartII supplies.

## Filed text

| Filed section | Here | Comparison |
| --- | --- | --- |
| §3 | 1.3(b) route | reworded: the filed "(mask, table, win, nil)" now names the table's mark gate(g). The statement is unchanged |
| §12 | 2.12 route | reworded: the Slack identity now has the supplier's floor. The statement is unchanged |
| §32 | 5.32 | same statement. The filed text writes load without a source, and the README's attribution now points to RestrictionSpacesOfStationsPartII §1.2(a) |
| Why it matters (unnumbered) | Downstream consumers, last bullet | reworded to the filed sense (the formal proofs apply the construction) |
| Notation (unnumbered) | Conventions | reworded: hlog and hexp cited to HyperfiniteLengthCategories §3.7(c), and the clause on the two loads added |
