# Review of PerfectAndChordalGraphs (pull request #7215 at 44427b4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `f50dae0`. The change inserts one word, "nonempty", in the reduction of the route of 4.2 and re-wraps the paragraph. The reduction without it fails on the empty graph and nowhere else among perfect graphs; with it, the reduction and every later step of the route were re-derived by hand and confirmed on every perfect graph with at most five vertices. The statement of 4.2 and `Suggested.lean` are unchanged, and the file elaborates. Accepted with no findings; three small corrections (one in text the change affects, two in untouched text for a separate pull request) and one format note in untouched text, none blocking. For a human: Diestel's Chapter 5, which the changed route cites, could not be opened, so the route was not compared with it.

## C01 — Untouched text: the overview (lines 32–33) and Scope and ownership (line 484) call GraphColouring an open roadmap that is not on main; it is on main, and it does not hand perfect graphs to this roadmap

A reader is told that GraphColouring is still a pull request and that it "leaves perfect graphs to this one". GraphColouring is on main, and its scope paragraph (line 524 of `TauCetiRoadmap/GraphColouring/README.md`) lists perfect graphs among the topics it does not treat, naming no owner. The repair: "GraphColouring proves bounds on the chromatic number and lists perfect graphs outside its scope" at lines 32–33, and the same without the parenthesis "(an open roadmap, not on main)" at line 484. The previous review raised this; it is not repaired, and it lies outside the change.

## C02 — The Examples of Layer 4 (lines 446–447) describe the route of 4.2 as covering "a perfect graph's complement by cliques"; the route covers the perfect graph itself

The route, as the changed paragraph states it, covers `H` by `α(H)` cliques of `H`, which is a colouring of `Hᶜ`. The Examples line, read literally, is a cover of `Hᶜ` by cliques of `Hᶜ`, that is, a colouring of `H`, which the route does not use. On `H = cycleGraph 4` the route covers `H` by the cliques `{0, 1}` and `{2, 3}`, a 2-colouring of `Hᶜ` (two disjoint edges). One repair: "the covering of a perfect graph by `α` of its cliques, that is, a colouring of its complement, in the route of 4.2".

## C03 — Untouched text: Scope and ownership (lines 470–475) says Tau Ceti has no chordal, perfect or comparability graphs and no minimal separators; the pinned Tau Ceti has them and proves 1.2, 1.3, 1.4, 3.2 and 4.1

A reader of the record would conclude that nothing of Layers 1–4 is formalised. At the pin, under `TauCeti/Combinatorics/SimpleGraph/`: the definitions `SimpleGraph.IsChordal` (`Chordal/Basic.lean`), `SimpleGraph.IsSimplicial` (`Chordal/Simplicial.lean`), `SimpleGraph.IsPerfectEliminationOrder` (`Chordal/EliminationOrder.lean`), `SimpleGraph.IsMinimalSeparator` (`Connectivity/Separator.lean`), `SimpleGraph.IsPerfect` (`Perfect/Basic.lean`), `SimpleGraph.IsComparabilityGraph` (`Perfect/Comparability.lean`) and `SimpleGraph.replicate` (`Perfect/Replicate.lean`); and the theorems `SimpleGraph.isChordal_iff_forall_isMinimalSeparator_isClique` (`Chordal/Separator.lean`), `SimpleGraph.IsChordal.exists_isSimplicial_not_adj`, `SimpleGraph.isChordal_iff_exists_isPerfectEliminationOrder`, `SimpleGraph.IsComparabilityGraph.isPerfect`, `SimpleGraph.IsComparabilityGraph.isPerfect_compl` and `SimpleGraph.IsPerfect.replicate`. The pin has no statement of 2.2, 3.3, 4.2 or 4.3.

A separate pull request would correct the two sentences, add an `*In Tau Ceti:*` line naming these declarations to 1.1–1.4, 2.1, 3.1, 3.2 and 4.1 (their statements stay), and take the theorems the pin proves out of `Suggested.lean`.

## N01 — Untouched text: the Checks of 3.3 and 4.3 (and others) report random samples (4000 and 5000 families, 800 graphs) that a reader cannot recompute

The exhaustive parts of these Checks are statable facts; the sampled parts describe an experiment. The previous review raised this; it is not repaired, and it lies outside the change.

## Questions for the author

- The route of 4.2 is attributed to "Diestel, proof of Theorem 5.5.4, p. 143, discussed on p. 144". The route written here is direct (one copy of each maximum independent set, the transversal clique read off a maximum clique of the replicated graph). Does Diestel's proof proceed this way, or by contradiction, choosing for each clique an independent set it misses? In the second case "a variant of Diestel's proof" would be the accurate attribution. The chapter could not be opened (see below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 route, reduction as changed: a nonempty finite perfect `H` has a clique meeting every independent set of size `α(H)` | empty `H`; `K₁`; `C₄`; `C₅`; all labelled graphs on 0–5 vertices | empty: `α = 0`, `∅` is maximum independent, no clique meets it; `C₄`: `{0,1}` meets `{0,2}`, `{1,3}`; holds on 1, 2, 8, 64, 1012 perfect graphs (n = 1..5) | false only on empty `H`; perfection needed (fails on the 12 labelled 5-cycles) | none: "nonempty" is the needed hypothesis |
| 4.2 route, replicated graph `H′` on pairs (set, vertex) | by hand; all perfect graphs on 1–4 vertices and the 927 on 5 vertices with `#H′ ≤ 9` | independent sets of `H′` project injectively, so `α(H′) = α(H)`; `#H′ = mα` gives `χ ≥ m`; computed `α(H′) = α`, `χ(H′) = ω(H′) = m` in all 1002 | holds; needs `α ≥ 1`, which nonemptiness gives; a maximum clique projects to a clique of `H` meeting every set | none |
| 4.2 route, removing transversal cliques | all 1088 perfect graphs on 0–5 vertices | each removal lowers `α` by exactly one; vertex set exhausted after exactly `α(H)` removals; empty `H`: zero removals, `χ = 0 = ω` | the reduction is applied only to nonempty induced subgraphs | none |
| 4.2 `isPerfect_compl_iff` (statement unchanged) | `C₅`; `C₇`; `s = ∅` | `C₇`: `χ = 3`, `ω = 2`, complement `χ = 4`, `ω = 3`; `C₅` self-complementary, 12 imperfect graphs on 5 vertices closed under complement; `0 = 0` | holds; Checks true | none |
| Layer 4 Examples line | the route on `H = C₄` | cover of `C₄` by `{0,1}`, `{2,3}`; colours `C₄ᶜ` with 2 colours | the route covers `H`, not `Hᶜ` | C02 |
| Scope sentences on Tau Ceti (lines 470–475) | grep of the pinned Tau Ceti by object | seven definitions and six theorems found, files as in C03; none for 2.2, 3.3, 4.2, 4.3 | sentences out of date | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | no other roadmap (2.1, 4.1 and Mathlib only) | — | — | the change adds and drops no citation |

- Previous review (same head): no findings. Its C01, C02, C03 and N01 stand as written here; none is repaired, since the head has not moved.
- The change: lines 398–406 differ from the merge base by the word "nonempty" (line 399) and line wrapping; same 4 layers, headings and ids; nothing changed outside the folder; `Suggested.lean` identical to main's.
- Source locators checked against the text: none of the changed passage's (Diestel's Chapter 5 unreadable); VandenbergheAndersen2014 §5.3 (line 2102) opens the perfect-graph section and carries no proof to compare; Diestel6Contents line 55 confirms §5.5 begins on p. 139.
- Library declarations opened at the pins: the thirteen Tau Ceti declarations of C03 (files named there); Mathlib `SimpleGraph.cliqueNum_compl` is as the README's supplier contract quotes it.
- Cross-roadmap citations resolved on main: GraphColouring (present on main; scope line 524); consumers of 4.2, StrongPerfectGraphTheorem (§2.1 states its dual transversal for nonempty sets, consistent with the new hypothesis) and LovaszThetaFunction (Scope), use the statement only, which is unchanged.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd`.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else; the elaborated signatures of `IsPerfect`, `replicate`, `IsPerfect.replicate` and `isPerfect_compl_iff` agree with the README and lose no binder.
- Pull request text: title and description agree with the head (a revision of a roadmap on main, changing the route of 4.2 only, no section, declaration or supplier added or removed; the description's instance, `α = 0` on the empty vertex type, is the computed one). No other open pull request changes this folder.

Downstream use: `isPerfect_compl_iff`, 3 clauses: `G : SimpleGraph V` → Mathlib; `IsPerfect` → 2.1 (`Suggested.lean`; `SimpleGraph.IsPerfect` at the Tau Ceti pin); `Gᶜ` → Mathlib's complement of a simple graph.

Overlap check: read StrongPerfectGraphTheorem, GraphColouring and LovaszThetaFunction (on main) and CocliquesColouringsAndTheta; nothing shared with two owners. Perfect graphs, replication and the perfect graph theorem are owned here and cited by the others; StrongPerfectGraphTheorem owns its stable-set transversal of maximum cliques (§2.1); GraphColouring lists perfect graphs outside its scope.

Source independence: changed passages only: 1 passage (the route of 4.2) compared with 1 source (VandenbergheAndersen2014 §5.3, which gives no proof), nothing shared; its cited source, Diestel6Ch5, could not be read; largest share Diestel6Ch5, 20 of 33 locators (count of the previous review, README unchanged since); arrangement not compared (no layer added, removed or reordered).

Research link: Layer 4 is Lovász's perfect graph theorem (1972), which the strong perfect graph theorem of Chudnovsky, Robertson, Seymour and Thomas (2006) builds on; StrongPerfectGraphTheorem on main consumes 2.1, 4.1 and 4.2. Layer 1 is the chordal-graph theory behind Vandenberghe–Andersen (2014). Rests on the README and VandenbergheAndersen2014 §§3–5.

Scope: mainstream mathematics — Diestel, Graph Theory, 6th ed., Springer GTM 173, 2025, carries 2.1–4.3 (venue as the previous review verified it on the publisher's page); Vandenberghe–Andersen, Foundations and Trends in Optimization 1(4), 2014 (the source's first page), carries 1.2–1.4. No source author matches the pull request's. The change adds no target or source.

## Not verifiable

- Diestel6Ch5 (Diestel, *Graph Theory*, sixth edition, Chapter 5 preview on the author's site): the cached file asks for a password and has no text extraction. The attribution of the 4.2 route (proof of Theorem 5.5.4, pp. 143–144) and the other locators of the seeded sample into this chapter (2.1, 2.2, 3.1–3.3, 4.1–4.3) were not checked against it; only that §5.5 begins on p. 139 (Diestel6Contents line 55).
- The seeded-sample locators of 1.1–1.4 lie in untouched text the change does not affect and were not re-read in this review of the change.

## Source issues

- none

## For the human reviewers

- **Not tested.** Diestel6Ch5, the source with the largest share of locators (20 of 33) and the one the changed route of 4.2 cites, could not be read: the author's preview file is password-protected. The changed passage was not compared with it.
