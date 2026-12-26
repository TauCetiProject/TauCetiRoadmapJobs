# FIX-PKG-ObstructionToMixingPartII~2

The review REV-PKG-ObstructionToMixingPartII has two findings, F01 and F02. In its tables it calls them R01 and R02. It lists no small corrections and no format notes.

## F01 (P1) — not actionable in this package: SimultaneousArithmeticRealization states every cited section in its design submission, which awaits review; admitting it to the merge order is the intake's decision, and restating its Layer 1 here would plan another roadmap's sections twice, against the filed text

The finding's premise is wrong. It says that "there is no roadmap README or design README for that supplier". In fact SimultaneousArithmeticRealization has a design README on the board, in three open `[Design] SimultaneousArithmeticRealization: submission` pull requests:
- #45010, head 82ffd1f;
- #45034, head d96a925;
- #45053, head 0a2018a.

Each is labelled `needs-review`, and each carries `packages/SimultaneousArithmeticRealization/design/README.md`. The review read only the worker's board checkout, which holds the target alone (`target.md`, `filed.md`, `reports/`). The three submissions have the same headings and the same Layer 1 text, apart from the sign style on two of their own lines. #45053 also appends one sentence to §1.6(g) that names the window a "share"; that sentence does not affect the use here. That README's Downstream consumers (line 727 at 82ffd1f) names this roadmap: "ObstructionToMixing and ObstructionToMixingPartII use environments, logarithmic comparison, stocks, tables, Ready, sectors, masses and pins (1.1–1.6)". None of its *Needs:* lines cites this roadmap, so the dependency has no cycle.

The table below gives every citation of that supplier, read at 82ffd1f (line numbers of that file). The two places the review singles out are both there:
- the universal repetition quantifier of Ready is §1.2(e), line 102: "for every finite D, every h : D → ℝ with |h_j| ≤ 1 … and every real N ≥ 1 with #D·N ≤ s^(−10)";
- the range estimate used in 1.7 is §1.6(g), line 241: q_∗ ∈ [(1 − s^8)·δ, (1 + s^8)·δ] at a nonzero entry of a signed cell table of a stock with Fits.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | SimultaneousArithmeticRealization §1.1(a) | heading line 55, (a) line 57 | yes | environment, δ = ε·s^20, Valid: 1000 ≤ d, d²·s ≤ 1, s^(−1000) ≤ zmin ≤ M, ε·M^10 ≤ 1. This gives the README's d ≤ s^(−1/2), s ≤ 10^(−6), ε ≤ M^(−10) ≤ 1 |
| Conventions | SimultaneousArithmeticRealization §1.1(e) | line 65 | yes | stock, place, Fits |
| Conventions | SimultaneousArithmeticRealization §§1.1–1.2 | lines 55–121 | yes | slots, labels, colours, cells, bricks, payload, Good, CellCone, BrickCone, travel, rectangles, core, Apart, tables, signed cell tables, scalars, identity, mul, post, pre, Missing, Square, cellSector, brickSector, activation(G, h), mass(h), Ready |
| Conventions | SimultaneousArithmeticRealization §1.3 | line 123 | yes | Up, Close and their calculus (i)–(v), including finite sums at a common width |
| Conventions | SimultaneousArithmeticRealization §1.2(e) | line 102 | yes | Ready (Words with other meanings) |
| Conventions | SimultaneousArithmeticRealization §2.8 | line 299 | yes | its stage, distinguished here only |
| Conventions | SimultaneousArithmeticRealization §3.13 | line 443 | yes | pitch(i, z, v), distinguished here only |
| Conventions | SimultaneousArithmeticRealization §3.14 | line 470 | yes | lane actions, distinguished here only |
| 1.1 | SimultaneousArithmeticRealization 1.1 | line 55 | yes | the types of environments and stocks, read internally |
| 1.1 | SimultaneousArithmeticRealization 1.2 | lines 89–93 | yes | scalar, signed cell table, Missing (b), Vote and Square (c) |
| 1.2 | SimultaneousArithmeticRealization 1.2 | API, line 104 ff. | yes | identity and products of scalars are scalars; 0 and negatives of signed cell tables are signed cell tables; post and pre of a signed cell table by a scalar are signed cell tables |
| 1.3 | SimultaneousArithmeticRealization 1.1, 1.2, 1.3 | lines 55, 85, 123 | yes | cells, tables, the tag rule, Up |
| 1.4 | SimultaneousArithmeticRealization 1.1, 1.3, 1.4 | lines 55, 123, 160 | yes | Fits gives good cells and a slot; finite sums of Up/Close; §1.4(b): payload(x) > 0 for good x |
| 1.5 | SimultaneousArithmeticRealization 1.1–1.5 | lines 55–198 | yes | §1.5(a), line 194: the norm bound at z ≥ s^50·zmin, used at z ≥ s^10·zmin. §1.4(a), (b), (d), lines 158–164: the cones are {CellCone} and {BrickCone} |
| 1.6 | SimultaneousArithmeticRealization 1.1, 1.4 | lines 55, 160 | yes | §1.4(b): x^h is good for \|h\| ≤ 1 |
| 1.7 | SimultaneousArithmeticRealization 1.2 | line 102 | yes | activation(G, h), mass(h), Ready with its universal quantifier |
| 1.7 | SimultaneousArithmeticRealization 1.3 | line 132 | yes | (iii)–(v): composition and the passage to an absolute bound |
| 1.7 | SimultaneousArithmeticRealization 1.4 | line 160 | yes | (b): payloads of good cells |
| 1.7 | SimultaneousArithmeticRealization 1.5 | lines 196–198 | yes | (b): factor·V/z^(d+8) = dens(√d·z)·V·ε^6; (c): Close(s^498, mass(cellSector x), factor·payload(x)) |
| 1.7 | SimultaneousArithmeticRealization 1.6 | line 241 | yes | (g): the range window |
| 2.8, 3.12, 3.13, 4.16, 4.19, 4.20, 4.21 | SimultaneousArithmeticRealization 1.3 | line 123 | yes | Close calculus, (v) for absolute bounds |
| 2.9, 2.10, 3.11 | SimultaneousArithmeticRealization 1.1 | line 55 | yes | cells, bricks, Good, Fits |
| 3.11 | SimultaneousArithmeticRealization 1.3 | line 123 | yes | Close |
| 4.17 | SimultaneousArithmeticRealization 1.1, 1.2 | lines 65, 89 | yes | stock, scalars, post/pre; its Check cites the colour-preservation Check of §1.2 (line 121 ff.) |
| 4.22 | SimultaneousArithmeticRealization §1.2(c) | line 93 | yes | votes |
| Exact supplier contracts | SimultaneousArithmeticRealization §§1.1(a)–(e), 1.2(a)–(e), 1.3, 1.4(a), (b), (d), 1.5(a)–(c), 1.6(g) | as above | yes | each bullet matches the clause it names |

**Why this package cannot settle it.**

1. *The supplier is not yet admitted.* The supplier is a board design under review, and it is not in `merge-order/ORDER.txt`. Its design names suppliers that the merge order puts after this roadmap (line 599): ActivationOfProjectedProductsPartIV (601), ActivationOfProjectedProductsPartV (602), PressureLawsAndTaggedPacketsPartX (607) and, in #45053, SimultaneousFeasibilityOfPricesPartII (622). So the intake will place it after this roadmap, and this roadmap then moves after it. Accepting that design and placing it are decisions of the supplier's review and the intake, not edits of this package.
2. *What happens on admission.* I simulated the admission with a scratch copy of the merge order, inserting SimultaneousArithmeticRealization after SimultaneousFeasibilityOfPricesPartII. The depcheck then printed:
   - `moved: ObstructionToMixingPartII moved in the merge order from #599 to #623, right after its last supplier SimultaneousArithmeticRealization; checked as moved (the worker moves it there when it submits)`;
   - `depcheck: 155 roadmaps, 811 edges, 0 problem(s)`.

   That is 5 more edges than the real order gives, and no problem. The bare `SimultaneousArithmeticRealization 1.x` citations on the Needs lines therefore become edges as soon as the name is admitted. No roadmap at positions 600–622 cites this one (a grep of their texts finds only ObstructionToMixingPartIII), so the move breaks nothing.
3. *The suggested repair would contradict the filed text and the principles.* The review suggests restating the foundations here, "explicitly retaining their intended ownership". But the filed text says, under "Owned elsewhere and not restated": "SAR = SimultaneousArithmeticRealization: §1 (environments …), §2 (tables …)", and so on through §6. The principles say that what another roadmap plans is imported by name and section, never planned again. A restatement would also create a second owner of objects that other roadmaps cite to SimultaneousArithmeticRealization:
   - its Parts II–V (merge order 623 and 632–634);
   - ObstructionToMixingPartIII (636), whose §4.11 cites SimultaneousArithmeticRealization §1.2(e);
   - InterpolationAtRetainedPlacesPartII.

   The rule for statements a supplier lacks does not apply. Its first step ("check that the supplier … does not already state it; if one does, cite that and add nothing") ends at the design above.
4. *This is not a gap.* No `gap:` token or "must provide" contract occurs in the package, and the accepted plan has no `gaps` entries. The citations are of sections that exist.

No file was changed for F01.

## F02 (P2) — applied

The README's 1.1, Checks, "Gates may vanish": the old last clause, "activity … is what excludes it", is replaced. The new text says three things:
- activity does not exclude gate ≡ 0 on V = 0, where ker 0 = ⊤ = ⊥ and the zero action is active;
- on an object of length 1 (⊤ ≠ ⊥, as dim ⊤ = 1 and dim ⊥ = 0, HyperfiniteLengthCategoriesPartIII §3.9(c)) it excludes it as soon as some internal table g has ★Ready(1/L, g), because ker 0 = 0⁻¹(⊥) = ⊤ (HyperfiniteLengthCategoriesPartIII §3.12(b));
- for the internal stock of an internal stage, the walk is such a table (3.15 and transfer, HyperfiniteLengthCategories §2.5).

The reviewer's wording was not taken word for word. "The walk is ready by 3.15" needs transfer to give ★Ready at an internal stage, and the condition that actually excludes gate ≡ 0 is a ★-ready table on an object with ⊤ ≠ ⊥. The new text says both. The pattern search found no other place with the error: the README's lines 3, 84, 650 and 676, the module docstring of `Suggested.lean` and the plan's test `gates_may_vanish` ("activity is not a law of an action") all describe activity correctly.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| On V = 0, gate ≡ 0 is active | V = 0, the zero action of the first Check | ker gate(g) = ker 0 = ⊤; on V = 0, dim ⊤ = 0, so ⊤ = ⊥ (HyperfiniteLengthCategoriesPartIII §3.9(c): dim U = 0 iff U = ⊥) | active: the old clause was false here | reworded |
| On length 1, gate ≡ 0 is not active once a ★-ready table exists | dim V = 1, g = ★walk | ker 0 = 0⁻¹(⊥) = ⊤; dim ⊤ = 1 ≠ 0 = dim ⊥, so ⊤ ≠ ⊥, against activity's ker = ⊥ | excluded | added |
| With no ★-ready table, activity is vacuous | a stock with no ready table | activity quantifies over ready g only, and with no such g it holds for gate ≡ 0 on any V | this is why the new text says "as soon as some internal table g has ★Ready(1/L, g)" | condition stated |
| The walk is ★-ready at an internal stage | 3.15: Ready(1/L, walk) for every stage and medium; transfer of the universally quantified statement | ★Ready(1/L_p, ★walk_p) for internal p | holds | cited 3.15 and HyperfiniteLengthCategories §2.5 |
| The ready table is nonzero (sanity) | the table 0 with D nonempty | Ready(tol, 0) fails for tol < 1 (1.7, Checks: claim 0 < (1 − tol)·log 2·mass(h)) | ready tables are nonzero, but the argument does not need this | none |

## Checks run

- **Lean.** `lake env lean packages/ObstructionToMixingPartII/Suggested.lean`, run from the pinned content checkout: exit 0, no output, 4 s. No `TauCeti.*` module is imported. The file declares nothing, so the `#check @name` signature probe has no declarations to check, and `Suggested.lean` is unchanged.
- **Depcheck**, with the real merge order:

  ```text
  depcheck: 155 roadmaps, 806 edges, 0 problem(s)
  ```

  It printed no UPWARD, CYCLE or `moved:` line.
- **Depcheck, simulated admission** (scratch order with SimultaneousArithmeticRealization after SimultaneousFeasibilityOfPricesPartII; evidence for F01 only):

  ```text
  moved: ObstructionToMixingPartII moved in the merge order from #599 to #623, right after its last supplier SimultaneousArithmeticRealization; checked as moved (the worker moves it there when it submits)
  depcheck: 155 roadmaps, 811 edges, 0 problem(s)
  ```

- **Sections:**

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
  sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Gate failures:** none were listed for this round.
- **Untouched files:** `plan.json`, `additions.json` (still `{"additions": []}`), `metadata.toml` and `sources.toml` are unchanged. No source was fetched.

## For the maintainer

- **Three submissions of one design.** SimultaneousArithmeticRealization has three parallel open design submissions (#45010, #45034, #45053), all awaiting review. Whichever is accepted, the sections this roadmap cites are the same.
- **The merge order after admission.** When the intake admits it, this roadmap moves after it (#599 → #623 in the simulation). The same holds for every family member that cites it: ObstructionToMixingPartIII and SimultaneousArithmeticRealizationPartII–V are already in the merge order.
- **Signs on the Needs lines.** The bare `SimultaneousArithmeticRealization 1.x` form stays. It is read as edges once the name is admitted, and the section check passes on it now. Signing the citations is a step for the port.
- **No names changed.** No Lean name and no section id of this roadmap changed, so no other roadmap's citation is affected.

## Filed text

| filed section | here | status |
| --- | --- | --- |
| §1 (actions) | 1.1 | same. The filed statement is unchanged; only the added Check "Gates may vanish", which is not filed text, is reworded (F02) |

No other filed section was touched.

## Beyond the filed text

- The reworded Check of 1.1. It adds the case V = 0 and the condition under which activity excludes zero gates.

## Doubts about the filed text

None.
