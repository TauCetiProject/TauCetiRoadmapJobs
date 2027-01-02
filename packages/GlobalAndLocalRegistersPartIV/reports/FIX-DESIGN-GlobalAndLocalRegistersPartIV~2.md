# FIX-DESIGN-GlobalAndLocalRegistersPartIV~2

One review, REV-DESIGN-GlobalAndLocalRegistersPartIV (head 4195d2e), with one finding, F01 (P1). It lists no small corrections and no format notes. Its question for the human reviewers (the scope of the added clause 3.10(d)) is not a finding, and nothing was changed for it.

## F01 (P1) — not actionable in this package: four of the six suppliers are accepted designs, earlier in the merge order, and state every id cited here; the other two are sibling targets of the same filing (Part III's design is under review, Part II is triaged but not yet designed), and placing them ahead of this roadmap is an intake and merge-order decision

**What changed.** In `design/plan.json`, the supplier notes for GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII went from "(triage ids; no roadmap text)" to the true status of each: Part II as a filed target whose triage fixes the ids, and Part III as a board design under review. The README is unchanged. The `gaps` list stays empty (reason below).

**The HyperfiniteLengthCategories half of the finding is wrong.** The review says that none of HyperfiniteLengthCategories and its Parts II, III and V "has an entry in the supplied board-package index or a readable package here". In fact all four are accepted designs on board main: `packages/<Name>/design/README.md`, each with its `design/review.json`, identical in this checkout. All four are in `merge-order/ORDER.txt`, at lines 528, 526, 529 and 531, ahead of GlobalAndLocalRegisters at line 623, after which the dependency check places this roadmap. The board-package index lists only packages under review, and it is empty in this round, so it does not list accepted designs. That is why the review missed them. Every id cited here was read at those designs:

| supplier | ids cited here | where each is, and what it states |
| --- | --- | --- |
| HyperfiniteLengthCategories | §§2.4, 2.5, 3.6, 3.8(b), 4.9–4.12, 4.13(b) | §2.5: transfer and ★. §3.8(b): testable types and probes. §4.11: the closure rules of legality. §4.12: packing. §4.13(b): std(n) < horizonN for every n. |
| HyperfiniteLengthCategoriesPartII | §§1.1, 1.2(d), 2.6, 2.7, 4.10(b)–(c), 4.11(a), (c)–(e), 4.12 | §1.2(d): moderate means abs(x) ≤ v(G)ⁿ and tiny means abs(x) < v(G)^(−n). §4.10(b): internal finite-support measures. §4.10(c): slim, and every measure on a testable type is slim. §4.11(a): moderate mass of Dirac measures and of images. §4.11(c): residue integrals. §4.11(d): the plot clause. §4.11(e): monotone and additive, `∫ᴿ c dμ = res(mass μ)·c`, Dirac measures and images. |
| HyperfiniteLengthCategoriesPartIII | §§2.4–2.8, 2.22(c), 4.15 | §2.4: length categories at G with a signature. §2.6(b): `U ⊓ V = fst(ker(U × V, sub))` and `U ⊔ V = add(U × V)`. §2.7: `D(U, V) = dim U − dim(U ⊓ V)`; (a) D = 0 if and only if U ≤ V; (b) dim ⊥ = 0, and U ≤ V with dim V ≤ dim U gives U = V; (d) `D(U, V) = dim(U ⊔ V) − dim V`. §2.8(a): D(⊥, U) = 0 and D(U, ⊥) = dim U. §2.22(c): subspaces with the dimension. |
| HyperfiniteLengthCategoriesPartV | §§1.1–1.4, 1.4(e), 3.13 | §1.3(d): the master oracle. §1.4(e): blend(μ, r), with `ω.eval blend(μ, r) = ∫ ω.eval r(i) dμ(i)` for slim μ. §3.13: token racks, named in the Conventions only. |

The review asked for the same check on "transfer, legality, residue integration, leakage and reader evaluation" in these four contracts. The rows above are that check. In particular, leakage, its vanishing exactly on ≤ and its modular form are HLC III §2.7(a) and (d), as 4.12, 5.16(c) and the Conventions cite them.

**GlobalAndLocalRegistersPartIII has a readable design that states every cited id.** Its design is the board pull request "[Design] GlobalAndLocalRegistersPartIII" (head b7ab0a2), read with `gh api` at that head. All of these are present:
- the Conventions' rules (R1) and (R2);
- §1.1(a)–(d): reads, the difference rule, blends and plots;
- §1.2(a) and (c): modes and stages;
- §2.6(c): records;
- §2.8(a)–(c): projections and marginals;
- §3.9(a)–(b): variables, dawn tests and play;
- §3.11: beds and late;
- §3.12(a)–(c): links, admissible links and the zero link;
- §3.13: products and flat beds;
- §4.14(a)–(c): good tests, prices and ⊠;
- §4.15(b)–(c): shifts and tiny shifts;
- §4.16(a), (d) and (e).

The review's first example is there as used. §4.16(d) says: for an admissible link f : x → y and a good test t on y, price(t∘f) ≤ price(t). Its locator is OAI26lib FP/Shear.lean, Song.dpi, the very declaration the review names. Part III's *Needs:* lines cite GlobalAndLocalRegisters, HyperfiniteLengthCategories and its Parts II and V, SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV. They cite no other part of this family, so there is no cycle. Its Downstream consumers list this roadmap for exactly these sections.

**GlobalAndLocalRegistersPartII's ids are fixed by its filing and its triage.** Its board package holds `filed.md` (the filed text) and `target.md` (its triage). Its convention C1 binds its design to the filed numbering §§1–16 with clause letters. Its Scope puts filed §§1–3 in Layer 1, §§4–7 in Layer 2, §§8–9 in Layer 3, §§10–13 in Layer 4 and §§14–16 in Layer 5. Under the family's L.k numbering those are exactly the ids this README cites (Conventions table).

The review's second example is filed §14, which is §5.14 here. It constructs the model M(H) of a motor (on a budget at G with a layout of a signature K) as a length category at G with signature K, with its Rules. That is what 4.11(a)–(c) use for the motor of 3.10(c), on the stock (a budget at G, 2.3(b)) with the layout of sig(z) (2.3(c)). The other cited sections are also in the filed text:
- §4: markets with the laws (1)–(10), layouts, and motors with (11);
- §5(b): channels, with L and R apart;
- §5(c): the plug law;
- §6: K_o;
- §9: silence;
- §§10, 12 and 13: cards, full and plus, locked tests, image, cut, product and stack;
- §15: ticks, move, kernel, push and pull;
- §16: the rolls.

By the triage's C3 and C4, Part II's design may cite no part of this family, and Part II goes after HyperfiniteLengthCategories and its Parts II and III, RestrictionSpacesOfStations and ValuationsOfOrderedFields, before Parts IV and V.

**Why no edit of this package settles the rest.** Each repair the brief allows was checked against this case:
- *A supplier addition.* An addition can only go to a roadmap on main under `TauCetiRoadmap/`, and none of the six is on main.
- *Stating the statements here.* Writing the markets, motors and model of a motor, or the prices, deletion and substitution, in this roadmap would plan again what Part II's filing and triage and Part III's design own. That breaks the principle that what another roadmap plans is imported by name and section. It would also undo the filed text of this roadmap, which cites both parts by name and section.
- *A `gaps` entry.* Nothing used here is missing from its planned owner, so there is nothing to plan for a roadmap on main, and the list stays empty.

What remains is the order: Part II's design and its acceptance, Part III's acceptance, and the insertion of both into `merge-order/ORDER.txt` after GlobalAndLocalRegisters. That is the intake's and the maintainers' decision, as the review itself says ("their readable designs and a valid supply order must be available before this design can be accepted"). A valid order exists. With a scratch copy of the merge order that inserts GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII after GlobalAndLocalRegisters, the dependency check places this roadmap after GlobalAndLocalRegistersPartIII with 0 problems (output below). Its edge count rises from 785 to 795, because the Dependencies citations of the two parts are read once the names are in the order.

**Hypotheses of the two examples, computed.** No statement of the roadmap was added or changed in this round. The pass below checks that the supplier statements the review named cover their use.

| statement used | instance | computed | result |
| --- | --- | --- | --- |
| 2.5(c) through GlobalAndLocalRegistersPartIII §4.16(d) | p free on s ⊇ root(g), q admissible on y, f : y → x the lift (2.4(c)), t = panel(p, v, g) | f is admissible (lift clause of freeness). x is flat (part of freeness), hence ready (Part III §3.13: flat includes ready). With g admissible, t is good (2.4(b)). These are exactly the hypotheses of §4.16(d). | hypotheses covered; no change |
| same, degenerate | g = ⊥ | panel = 0, t∘f = 0, price(0) = 0 on both sides | 0 ≤ 0; no change |
| 4.11(a) through GlobalAndLocalRegistersPartII §5.14 (filed §14) | the motor of a lab L (3.10(c)) | the market of L on the stock, a budget at G for abc(z) (2.3(b)), with the layout of sig(z) (2.3(c)): a motor on a budget at G with a layout of a signature, as filed §14 requires | hypotheses covered; no change |
| same, degenerate | E = nil | zone_L(nil) = ⊥; dim = cost_L({⟨seeAll a, 0, 0⟩}) − cost_L(⊥) = 0 − 0 (Check of 4.11) | dim ⊥ = 0 = HLC III §2.7(b); no change |

## Checks

Dependency check (`gate --candidate … --order merge-order/ORDER.txt`), after the edit:

```text
candidate: GlobalAndLocalRegistersPartIV is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 149 roadmaps, 785 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The totals differ from the review's (152 roadmaps, 792 edges) because the pull-request index has moved. The README is unchanged.

Section check (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStations (#9131 at 6d21986)
sections: 0 finding(s) against f69b32ec39c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Simulated admission: the same dependency check against a scratch copy of the merge order with GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIII inserted after GlobalAndLocalRegisters. The tooling and the merge-order file were not edited.

```text
candidate: GlobalAndLocalRegistersPartIV is not in the merge order yet; checked as if placed after GlobalAndLocalRegistersPartIII (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 795 edges, 0 problem(s)
```

`design/plan.json` parses: 6 layers, `gaps` empty.

## For the maintainer

- This roadmap can enter the merge order only after GlobalAndLocalRegistersPartII is designed and accepted and GlobalAndLocalRegistersPartIII's design is accepted, both inserted after GlobalAndLocalRegisters. This roadmap then goes after GlobalAndLocalRegistersPartIII, the placement the simulation gives with 0 problems.
- The citations of GlobalAndLocalRegistersPartII here assume that its design keeps the numbering its triage binds it to (C1: filed §k is k's layer . k, Layers 1–5 as above). If that design renumbers, these citations must follow it.
- The board-package index lists only packages under review, so accepted designs on board main (here the HyperfiniteLengthCategories family) are not in it. A review that relies on the index alone will report them missing.
- No name that another roadmap cites changed.

## Filed text

none touched
