# FIX-DESIGN-MinimalCostLiftsPartII~2

Repair of the design of MinimalCostLiftsPartII after the review REV-DESIGN-MinimalCostLiftsPartII (one finding, two small corrections, two format notes). Files changed: `packages/MinimalCostLiftsPartII/design/README.md` and `packages/MinimalCostLiftsPartII/design/plan.json`. `sources.toml` is unchanged.

## REV-DESIGN-MinimalCostLiftsPartII/F01 (P1) — not actionable in this package: MinimalCostLifts has no design yet; admitting it (design, review, intake into the merge order) is outside this package, and restating its filed §1 here would depart from the filed citation

No edit. The three contract entries match MinimalCostLifts' filed §1(a)–(c) clause by clause. Its triage gives that section the id 1.1 (Layer 1) and cites no section of this part, so there is no cycle. Once its design is accepted, recheck the contract against its §1.1 as written. Evidence below.

## REV-DESIGN-MinimalCostLiftsPartII/C01 (small correction) — applied

Route of 0.5(a): "ρ(s) = ρ(√s)² ≥ 0. Hence x ≤ y in O gives ρ(y) − ρ(x) ≥ 0" → "s = (√s)² is a square in O; O is an ordered ring (`Subring.toIsStrictOrderedRing`), so ρ is monotone by `ringHom_monotone`". The convexity step stays. Both names are added to the Needs line, the Dependencies, "From Mathlib" and the plan.

## REV-DESIGN-MinimalCostLiftsPartII/C02 (small correction) — applied

First Check of 0.5: it now writes out the element, ε = res_G(1/v(G)) = 1/res_G(v(G)) (HyperfiniteLengthCategoriesPartII §2.6(b)). ε lies below every 1/n because res_G(v(G)) exceeds every n; that section's Check "R_G is archimedean only at ⊥" computes this, and it does treat G above ⊥. Also "every 1/n, n ∈ ℕ" → "n ≥ 1", since 1/0 = 0.

## REV-DESIGN-MinimalCostLiftsPartII/N01 (format note) — disputed

Kept bare. The note's own condition ("once the suppliers can be resolved") does not hold: HyperfiniteLengthCategories I–VI exist only as board designs, MinimalCostLifts only as a triaged target. A signed copy gives 60 blocking UNRESOLVED lines ("no roadmap has that name"). The bare form gives 0 and is read as an edge once the name is admitted (below).

## REV-DESIGN-MinimalCostLiftsPartII/N02 (format note) — applied

The isomorphism of carriers is now φ (φ′, φ_i) in: the definition of move, 1.2(c), the routes and status of 1.2, 1.4(d) and its route, the Conventions entry on move, and the plan's statements. The arena objects of 1.4(b) are now V_i. u now names only the unit of a view.

## Evidence for F01

- **State of MinimalCostLifts.** On board main (fetched at repair time), `packages/MinimalCostLifts/` holds `filed.md`, `target.md` (verdict: design), `sources.toml` and the triage report, and no `design/`. A search of the board's pull requests for "MinimalCostLifts" finds only the merged target submission and this design. It is not in the branch ORDER or the board-main ORDER, not on the content main, and not among the open roadmap pull requests.
- **No cycle.** The MinimalCostLifts triage lists "MinimalCostLiftsPartII's leakage, descent, moves, drops and refinement" as not in that part, and the consumer table of its triage report lists this part as a consumer of §1 only. Its filed text says that Part II's sections "rest on Part I §1 and are used by no section of Part I". Its own suppliers (the HyperfiniteLengthCategories family, RestrictionToSynchronizedIntervals, ExtractionOfGaussianFlags) are all in ORDER.
- **The filed citation stands.** The filed text of this roadmap cites "Part I §1" in §§1, 2 and 4, and "Citations as filed" carries it. Restating readings and representing flags here would plan a second time what MinimalCostLifts' filed §1 plans. The review leaves that choice to the maintainers.
- **Simulated admission.** I wrote a scratch ORDER: the branch ORDER with MinimalCostLifts appended after all of its suppliers. Against it, the dependency check places this roadmap "after MinimalCostLifts" with one more edge (1031 against 1030) and 0 problems, for both the base and the edited README. So the bare citation `MinimalCostLifts 1.1` is read as an edge once the name is admitted.
- **The clauses used and where the filed text of MinimalCostLifts states them** (its §1 = the id 1.1 that its triage assigns):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | MinimalCostLifts §1.1(a)–(b) | filed §1(a), §1(b) first sentences | yes | "reads" and "represents" as defined there |
| 1.1 | MinimalCostLifts §1.1(a) | filed §1(a) | yes | additive, monotone; z·x reads e·a; a nonnegative x reads at most a at a larger unit |
| 1.1 | MinimalCostLifts §1.1(b) | filed §1(b) | yes | every point represented; order via over; over reads owe(·, ·, 0); operations, including clip with no sign condition |
| 1.1 | MinimalCostLifts §1.1(c) | filed §1(c), second sentence | yes | legal family of representing flags over a testable index |
| 1.2 | MinimalCostLifts §1.1(a)–(c) | filed §1(a)–(c) | yes | order criterion, const, shift and scale at t = val a, legal lifting, reading of tiny differences |
| 1.4 | MinimalCostLifts §1.1(a)–(b) | filed §1(a)–(b) | yes | readings in refine(V) and V; a box t of X gives the box of p; d₁ criterion |
| 1.4 | MinimalCostLifts §1.1(c) | filed §1(c), third sentence | yes | a representing flag with a prescribed box t ≥ 0, t − val a g-tiny |

## Evidence for N01

The probe signs every HyperfiniteLengthCategories* and MinimalCostLifts id on the Needs lines and in the Dependencies paragraphs of a scratch copy (120 ids). Section check on that copy: 60 findings, every one `UNRESOLVED: … no roadmap has that name`. By name: HyperfiniteLengthCategories 10, PartII 10, PartIII 5, PartIV 9, PartV 6, PartVI 17, MinimalCostLifts 3. The edited README (bare): 0 findings. Dependency check of the signed copy: same placement and 0 problems. The two suppliers that are open pull requests (RestrictionToSynchronizedIntervals, NonstandardExtensionsAndTransfer) were already signed.

## Checks

Dependency check, edited README (run back to back with the unedited copy, which gave the same line; counts drift between runs with the index of open pull requests):

```
candidate: MinimalCostLiftsPartII is not in the merge order yet; checked as if placed after RestrictionToSynchronizedIntervals (the intake inserts it when its design is accepted)
depcheck: 161 roadmaps, 1030 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check, edited README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800); RestrictionToSynchronizedIntervals (#9486 at 0bd4f27)
sections: 0 finding(s) against 812d9d84ec71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's sign check (`depgraph.sign_problems`) gives no problem on the changed lines and none in the whole file. `plan.json` parses as JSON. A design has no `Suggested.lean`, so nothing was elaborated and no `#check` file was needed.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.5(a) route: s ≥ 0 in O is a square in O | s = 0, 1/4, 4 | √0 = 0 ∈ O; √(1/4) = 1/2 ≤ max(1, 1/4) = 1; √4 = 2 ≤ max(1, 4) = 4; each (√s)² = s | holds | C01 |
| `ringHom_monotone` at R = O, S = L | O ordered by `Subring.toIsStrictOrderedRing`; L linearly ordered field (IsOrderedAddMonoid, PosMulMono) | the hypothesis `∀ r ≥ 0, IsSquare r` is the line above, with witness √r ∈ O | applies | C01 |
| Convexity is used (negative control) | K = ℝ, O = ℤ[√2] (not convex), ρ the conjugation into ℝ | √2 − 1 > 0 ↦ −√2 − 1 < 0; 3 ≥ 0 is no square in ℤ[√2] | not monotone, and the square hypothesis fails | none (prose only) |
| 0.5 Check: ε = res_G(1/v(G)), G > ⊥ | v(G) moderate at G (v(G) ≤ v(G)¹), not tiny (v(G) ≥ 2 > v(G)⁻¹); res_G(v(G)) − n = res_G(v(G) − n) > 0 for standard n | ε = 1/res_G(v(G)) ∈ (0, 1/n) for every n ≥ 1 | holds | C02 |
| Same at G = ⊥ (outside the claim) | v(⊥) = 2 | ε = 1/2, not below 1/3 | excluded by "above the least one" | none |
| "below every 1/n" at n = 0 | 1/0 = 0 (Conventions) | ε > 0 = 1/0 fails | the old "n ∈ ℕ" was false at n = 0 | "n ≥ 1" |
| 1.2(c) after renaming | φ : ℓ₁ ↦ ℓ₂ on 𝔽₂² (1.2 Checks), u(V) = u(W) = 1 | leak_φ(p, p) = D(ℓ₂, ℓ₁) = 1 = owe(move(φ)p, p, 0) | unchanged; u now only the unit | N02 |
| 1.4(b) after renaming | I empty; h ≤ g; g < h, with objects V_i | vacuous; d₁(z_i, z_i) = 0; d₁ ≤ b₀/res_h v(h), g-tiny | unchanged | N02 |

## For the maintainer

- MinimalCostLiftsPartII cannot be admitted before MinimalCostLifts has an accepted design. The review's human note asks for that decision, and F01 will come back to it if re-raised. When the design of MinimalCostLifts lands, check that its §1.1 keeps the clause letters (a)–(c), clip with no sign condition, the box clause of (b), and the third sentence of (c).
- No id of this roadmap changed. The renaming of the isomorphism (u → φ) changes no clause that a consumer cites.
- Ownership against open work: this round adds no construction. It only adds two Mathlib citations and the explicit element in a Check.

## Beyond the filed text

Section 0.5 is not in the filed text. In it, this round adds the Mathlib citations `ringHom_monotone` and `Subring.toIsStrictOrderedRing` (C01), and the explicit element ε with the bound n ≥ 1 in its first Check (C02).

## Filed text

| Filed section | Here | Outcome |
| --- | --- | --- |
| §2 (descent of cut maps, moves, the action of automorphisms) | 1.2 | reworded: the isomorphism of carriers is written φ (φ′, φ_i) instead of u (N02); statement unchanged |
| §4 (refinement of a view and its drop) | 1.4 | reworded: φ in (d), arena objects V_i in (b) (N02); statement unchanged |

§§1 and 3 are not touched.
