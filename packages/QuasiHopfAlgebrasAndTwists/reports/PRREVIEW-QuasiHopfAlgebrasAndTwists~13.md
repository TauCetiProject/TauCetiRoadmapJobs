# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 14e5a67)

**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `513f2e7`. Accepted: the previous review had no finding, and its corrections C01 and C02 and its format note N01 are repaired; the new subgroup `μ_s×H` of the factor-set extension was recomputed (closure, order, exponent, and that it differs from the stem cover) against InductionRestriction §7.4 on `main`, and nothing false is stated. One small correction is carried on untouched text, not blocking; the [Kassel] pages and the journal pages of Dong–Lin–Ng remain for the human reviewers.

## C01 — Untouched text: NonsymmetricTannakaReconstruction is named as a supplier (2.2, 2.3 and the supplier contracts) but is not on `main`

Unchanged since the earlier reviews, and already present in the README on `main`: the citations of NonsymmetricTannakaReconstruction §4.2 resolve only at the head of an open pull request, where §4.2 ("Twisting fiber functors") states what is used; the description lists it as a dependency. The change does not touch these sentences and nothing is asked of this pull request.

## Previous findings

- none: the previous report (at `513f2e7`) was an acceptance with no finding (no R01). Its small corrections and format note at this head:
- C01 (previous) — repaired: "Section 7.4 supplies the scalar factor-set extension E_b=kˣ×H and finite Schur-cover linearization comparisons … §4.3 here forms the closed subgroup μ_s×H of E_b"; 4.3 says "form here the subgroup μ_s×H".
- C02 (previous) — repaired: the description now names CohomologyOfGroups §6.1 (used by 4.4) and BraidedFusionAndModularData §§2.3, 3.1 (used by 4.3) as added suppliers, beside InductionRestriction §§7.2–7.4.
- C03 (previous) — untouched; carried as C01.
- N01 (previous) — repaired: "The bound is proved here, for every α, by the independent class-equation argument"; the sentence on unnamed certificate roadmaps is gone, and "The conclusion here requires that theorem itself" stays.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.3 and the contract: `μ_s×H ⊆ E_(b_a)` is a subgroup of order `s|H|`, exponent dividing `s·exp(H)` | product `(a,g)(b′,h)=(ab′b(g,h),gh)` of §7.4; `H=1`; `s=1`; `C₂` with `b(g,g)=−1` | closed; inverse `(a⁻¹b(g,g⁻¹)⁻¹,g⁻¹)∈μ_s×H`; `(a,g)^exp(H)∈μ_s×1`; `H=1`: `μ_s`; `s=1`: `H`; `C₂`: `C₄`, `(1,g)²=(−1,1)` | holds over ℂ |
| Contract: "distinct from the finite stem Schur cover" | `C₂`, `s=2`, `b(g,g)=−1` | `μ₂×C₂≅C₄` of order 4; the Schur multiplier of `C₂` is trivial, stem cover `C₂` of order 2 | holds |
| 4.3: `S`/`T` entries in `ℚ(ζ_(se))`, `T^(se)=1` | exponent of `μ_s×C_G(a)` divides `s·exp(C_G(a))`, which divides `se`; `ρ(a)=λ`; twisted `C₃` | characters in `ℚ(ζ_(se))`; `λ^ord(a)∈μ_s`, so `λ^(s·ord(a))=1`; `C₃`: `s=e=3`, `se=9=ord T` | holds; bound attained |
| 4.4: "The bound is proved here, for every α" | `r_α≥2k(G)−1`; trivial group, `C₂`, `S₃` at `α=1` | rank 1, 4, 8; `Q` 1, 2, 4; `Q^(2^(Q−1))` 1, 4, 65536 against `|G|` 1, 2, 6 | holds; argument uses only `k(G)≤Q`, independent of α |

Rows for the untouched statements stand as in the previous review, of `513f2e7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | InductionRestriction §7.4 | on main | yes: `E_α = kˣ × G` with `(a,g)(b,h)=(abα(g,h),gh)` as a group extension, and the finite stem extension; the `μ_s×H` subgroup is formed in 4.3 itself | previous C01 repaired |
| 4.3 | InductionRestriction §§7.2–7.3 | on main | yes (unchanged since the previous review) | |
| 4.3 | [DLN] Theorem II (assumed) | no roadmap | n/a: a stated hypothesis | |
| 4.3 | PivotalSpherical §8.1 | on main | yes: `VecTwisted R G ω` for a normalized 3-cocycle with values in `Rˣ`, rigid, and monoidal equivalence for cohomologous cocycles | citation unchanged by the diff |
| 4.3 | BraidedFusionAndModularData §§2.3 and 3.1 | on main | yes: §2.3 gives modularity of the centre of a spherical fusion category over `ℂ`; §3.1 gives `τ±`, `τ+τ- = dim(C)` and the positive square root; neither states [DLN] Theorem II, which 4.3 keeps as a hypothesis | citation unchanged by the diff |
| 4.3 | HopfBraidingAndDoubles §§1.1 and 2.2 | on main | yes: §1.1 the R-matrix and the braiding on modules; §2.2 the ribbon element `v` with twist the action of `v⁻¹`, used only for the matched ordinary convention | citation unchanged by the diff |
| 4.4 | HopfBraidingAndDoubles §§3.1–3.2 | on main | yes: the double `D(H)` for the `α=1` comparison; no bound is taken from it | |
| 4.4 | CohomologyOfGroups §6.1 | on main | yes: the normalized cochains are a subcomplex of the inhomogeneous cochains whose inclusion is a quasi-isomorphism, natural in `M`; the `U(1)`/finite-root adapter is 4.4's own | citation unchanged by the diff |

- Source locators checked against the text: 0 new in this round (the diff changes no locator); the seeded sample falls in the changed lines only at 4.3 and 4.4, checked above.
- Library declarations opened: 0 new (the diff names none); Mathlib `sum_conjClasses_card_eq_card` stands from the previous review.
- Cross-roadmap citations resolved: InductionRestriction §7.4, HopfBraidingAndDoubles §§1.1, 2.2 and 3.1–3.2, PivotalSpherical §8.1, BraidedFusionAndModularData §§2.3 and 3.1 and CohomologyOfGroups §6.1 on main; NonsymmetricTannakaReconstruction §4.2 at its open head.
- Record: no layer, heading or `Suggested.lean` declaration removed; `Suggested.lean` unchanged; nothing changed outside the folder.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 73 and 82).
- Pull request text: title and description read against the head; the description states the change of this round and the added suppliers; no sentence contradicted.
- Overlap facts: one other open pull request touches this roadmap (the core-roadmap marking) and merges cleanly; no cited id dropped, none defined only by an open revision.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles owns the untwisted finite-group simples and rank bound; 4.3–4.4 here own the twisted family, whose `α=1` case is that one.

Source independence: changed passages only; 3 passages compared with 0 sources (the changed sentences are the roadmap's own construction and cite only InductionRestriction §7.4, whose wording they do not repeat), none shared; largest share [Kassel], about 20 of 55 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Drinfeld's quasi-Hopf algebras and gauge twists (Etingof–Gelaki–Nikshych–Ostrik 2015; Kassel 1995); the twisted double of Dijkgraaf–Pasquier–Roche 1990 with its modular data as in Coste–Gannon–Ruelle 2000 and the congruence property of Dong–Lin–Ng 2015; consumed by finite quasi-Hopf reconstruction. Rests on the README's sources and the three texts read.

## Not verifiable

- [Kassel] Proposition XV.3.2 to Theorem XV.3.9 (pp. 373–376), Exercises XV.6.1 and XV.6.4, equations (5.3)–(5.7) (p. 380): the book is behind the publisher's paywall.
- [DLN] printed pp. 2124 and 2128: only arXiv:1201.6644v7 was read; the description's statement about the journal pages was not checked.
- The description's statement that the hosted build passed: not opened; the local elaboration passes.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV has the largest share of the locators (about 20 of 55) and could not be read; its numbers, pages and wording were not compared.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request (the description lists it as a dependency). Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound `|G|≤k^(2^(k−1))`, here for all `α`, there for `α=1`. Which one keeps it after both merge is yours to decide.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (lines 397–403). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 (lines 462–483) describes a bounded family with a rank filter and disclaims a runtime claim. Whether this is mathematical background or a computational procedure is yours to judge.
