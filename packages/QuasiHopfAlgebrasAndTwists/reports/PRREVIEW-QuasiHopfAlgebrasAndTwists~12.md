# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 513f2e7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `885728a`. Accepted: the previous review had no finding, its corrections C01–C03 and both format notes are repaired, and the changed passages state nothing false (the new supplier citations were opened on `main`, and the `α=1` specialization, the finite root-of-unity extension and the Frobenius–Schur gloss were recomputed). There are three small corrections (one on the description, one carried on untouched text) and one format note, none blocking; the [Kassel] pages and the journal pages of Dong–Lin–Ng remain for the human reviewers.

## C01 — The contract credits InductionRestriction §7.4 with a finite extension of a factor set that §7.4 does not state

In the InductionRestriction contract, "Section 7.4 supplies finite central-extension/factor-set and finite Schur-cover linearization comparisons" and "For finite-root factor sets use the corresponding finite central extension" (lines 562–565) send a reader to §7.4 for a finite extension attached to a `μ_s`-valued factor set. §7.4 on `main` states two things: the extension `E_α = kˣ × G` with kernel `kˣ` (infinite over ℂ, as the new sentence itself says), and the finite stem extension through which projective representations lift. The group 4.3 uses for the field of the `S`/`T` entries (line 417) is neither: it is the subgroup `μ_s × H` of `E_b`, which is closed because `b` takes values in `μ_s`, has order `s|H|` and exponent dividing `s·exp(H)`. Saying so in one clause ("the subgroup `μ_s × H` of §7.4's `E_b`, formed here") makes the contract exact; nothing needs adding to the supplier.

## C02 — The description does not name the two suppliers the pull request adds

The description now lists the sections added and says the original scope is kept, but it names only InductionRestriction among the suppliers. The head adds two supplier contracts that `main` lacks: CohomologyOfGroups §6.1 (normalized cochains, used by 4.4) and BraidedFusionAndModularData §§2.3 and 3.1 (modular centre and Gauss sums, used by 4.3). One sentence naming them would complete it.

## C03 — Untouched text: NonsymmetricTannakaReconstruction is named as a supplier (2.2, 2.3 and the supplier contracts) but is not on `main`

Unchanged since the earlier reviews: the citations of NonsymmetricTannakaReconstruction §4.2 resolve only at the head of an open pull request, where §4.2 states what is used; the description lists it as a dependency. The change does not touch these sentences and nothing is asked of this pull request.

## N01 — Two new sentences whose reference is unclear

"The proof here is the same independent class-equation argument" (4.4, lines 457–458): "same" has no referent, since HopfBraidingAndDoubles §§3.1–3.2 state no bound; "The bound is proved here, for every `α`" would do. "the certificate roadmaps take kernel containment and Galois laws as hypotheses" (4.3, lines 401–402) names no roadmap; a reader cannot find them.

## Previous findings

- none: the previous report (at `885728a`) was an acceptance with no finding (no R01). Its small corrections and format notes at this head:
- C01 (previous) — repaired: "*Needs:* §§1.2 and 4.2; InductionRestriction §§7.2–7.4" and the contract "Sections 7.2–7.4 supply …"; the contract's wording about §7.4 is C01 here.
- C02 (previous) — repaired: "At α=1 this is the bound for the ordinary double D(kG) of HopfBraidingAndDoubles §§3.1–3.2"; the contract no longer mentions an open revision.
- C03 (previous) — repaired: "its normalization is `α_S=1`, `β_S=Σ_g ω(g,g⁻¹,g)⁻¹p_g`. Here (α_S,β_S) are the quasi-antipode elements, distinct from the cocycle parameter α."
- C04 (previous) — partly repaired: the description now names the added sections and says nothing is removed; the two added suppliers are still unnamed (C02 here).
- C05 (previous) — untouched; carried as C03.
- N01, N02 (previous) — repaired: "Dependency order", "[GM] §2, printed p. 3", "μ_n-valued 3-cochains", "pp. 375–376", "No pivot equal to 1", "coproduct, antipode, R-matrix", VVMF and FSexp expanded.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4: "At α=1 this is the bound for the ordinary double" | `b_a≡1` at `α=1`; trivial group, `C₂`, `S₃` | rank `Σ_a k(C_G(a))`: 1, 4, 8; `Q`: 1, 2, 4; bound `Q^(2^(Q−1))`: 1, 4, 65536 against `|G|` 1, 2, 6 | holds; equals rank of `D(kG)` |
| 4.3 route / contract: finite extension of a `μ_s`-valued factor set | `(a,g)(b′,h)=(ab′b(g,h),gh)` on `μ_s×H`; `C₂`, `b(g,g)=−1` | closed; order `s|H|`; `(a,g)^(e)∈μ_s×1`, so exponent divides `se`; `C₂`: `μ₂×C₂≅C₄`, `(1,g)²=(−1,1)` | holds; not stated in §7.4 (C01) |
| 4.3: `N=FSexp(A)`, "order of its category twist" | DLN arXiv v7 §1 (definition via the twist matrix); `Z(Vec_{C₂})`, twisted `C₃` | `T=diag(1,1,1,−1)`, order 2 = `exp(C₂)`; `C₃` twist: `ord T=9`, `n=N=9`, `N∣n∣12N` | gloss correct |
| 4.2: `(α_S,β_S)` at `ω=1` | `ω=1` | `β_S=Σ_g p_g=1`, `t=1`, `α_S=1`: ordinary antipode | consistent with 4.1 |

Rows for the untouched statements stand as in the previous review, of `885728a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | HopfBraidingAndDoubles §§1.2, 3.1–3.2 | on main | yes: §1.2 recovers `R` from the braiding on the regular module; §3.1 states the half-braiding inversion comparison and its `(R_E)₂₁⁻¹` R-matrix; §3.2 the braided `Rep_fd(D(H)) ≃ Z(Rep_fd(H))` for the `ω=1` comparison | all for finite-dimensional `H` over any field, which covers `k[G]` |
| 4.3 | InductionRestriction §§7.2–7.3 | on main | yes: factor sets with `ρ(g)ρ(h)=α(g,h)ρ(gh)`, twisted group algebra and its modules | |
| 4.3 | InductionRestriction §7.4 | on main | yes for `E_α` and the finite stem-extension lift; the `μ_s`-kernel subgroup is not stated | C01 |
| 4.3 | PivotalSpherical §8.1 | on main | yes (unchanged since the previous review) | |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main | yes (unchanged) | §3.2 there states no congruence theorem |
| 4.3 | HopfBraidingAndDoubles §§1.1, 2.2 | on main | yes (unchanged) | |
| 4.3 | [DLN] Theorem II (assumed) | no roadmap | n/a: a stated hypothesis | |
| 4.4 | HopfBraidingAndDoubles §§3.1–3.2 | on main | yes: the coordinate double `D(H)` and `Rep_fd(D(H)) ≃ Z(Rep_fd(H))`; no bound is taken from it | |
| 4.4 | CohomologyOfGroups §6.1 | on main | yes (unchanged) | |
| 4.4 | Tau Ceti `groupCohomology.natCard_nsmul_eq_zero` | pin, `RepresentationTheory/Homological/GroupCohomology/Corestriction.lean` | yes | |
| 4.4 | Mathlib `sum_conjClasses_card_eq_card` | pin, `Mathlib/GroupTheory/ClassEquation.lean` | yes | |

- Source locators checked against the text: 1 in this round (DLN arXiv v7, definition of the Frobenius–Schur exponent, DLN line 302); the [GM] §2 printed p. 3 locator stands from the previous review.
- Library declarations opened: 2 (above). Cross-roadmap citations resolved on main: 10 sections in 5 roadmaps.
- Record: no layer, heading or `Suggested.lean` declaration removed; `Suggested.lean` unchanged; nothing changed outside the folder.
- Seeded sample: of the sampled targets only 2.2 (a spacing fix), 4.2, 4.3 and 4.4 fall in the changed lines; checked above.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 73 and 82).
- Overlap facts: one other open pull request touches this roadmap (the core-roadmap marking) and merges cleanly; no cited id dropped, none defined only by an open revision.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles owns the untwisted finite-group simples and rank bound; 4.3–4.4 here own the twisted family, whose `α=1` case is that one.

Source independence: changed passages only; 2 passages compared with 1 source ([DLN]), none shared; largest share [Kassel], about 20 of 55 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Drinfeld's quasi-Hopf algebras and gauge twists (Etingof–Gelaki–Nikshych–Ostrik 2015; Kassel 1995); the twisted double of Dijkgraaf–Pasquier–Roche 1990 with its modular data as in Coste–Gannon–Ruelle 2000 and the congruence property of Dong–Lin–Ng 2015; consumed by finite quasi-Hopf reconstruction. Rests on the README's sources and the three texts read.

## Not verifiable

- [Kassel] Proposition XV.3.2 to Theorem XV.3.9 (pp. 373–376), Exercises XV.6.1 and XV.6.4, equations (5.3)–(5.7) (p. 380): the book is behind the publisher's paywall. The description's statement that printed p. 376 holds XV.3.5 (end of proof) to XV.3.9 was not checked.
- [DLN] printed pp. 2124 and 2128: only arXiv:1201.6644v7 was read; the description's statement about the journal pages was not checked.
- The description's statement that the hosted build passed: not opened; the local elaboration passes.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV has the largest share of the locators (about 20 of 55) and could not be read; its numbers, pages and wording were not compared.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request (the description lists it as a dependency). Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound `|G|≤k^(2^(k−1))`, here for all `α`, there for `α=1`. Which one keeps it after both merge is yours to decide.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (lines 397–402). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 (lines 460–481) describes a bounded family with a rank filter and disclaims a runtime claim. Whether this is mathematical background or a computational procedure is yours to judge.
