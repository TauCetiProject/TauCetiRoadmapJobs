# Review of GL2ModularityLiftingPartII (pull request #9241 at 3f9a091)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `3388d22`. I checked the rewritten supplier-contract paragraph against the pinned Tau Ceti, the three sections that cite it (§§6.3, 6.4, 7.1), the pull request's text, and the automatic checks and elaboration. One finding: the new clause says `HeckeRing.GL2.IsEigenformAwayFromLevel` requires a nonzero form, but at the pinned Tau Ceti commit the zero cusp form satisfies it (checked in Lean). The description itself says the library change has not landed. Two small corrections (one in untouched text, one in the description) and four format notes carried over on untouched text; none blocks, and nothing is left for a human to decide.

## R01 (P2) — The new clause says `HeckeRing.GL2.IsEigenformAwayFromLevel` requires a nonzero form, but at the pinned Tau Ceti the zero cusp form satisfies it at every level and weight

In the From Tau Ceti paragraph of the supplier contracts (line 1259), the clause "the predicate requires the form to be nonzero, as an eigenvector is, so the zero form is not an eigenform" describes a definition that is not the one at the pin. An implementer of the uniqueness steps of §§6.3, 6.4 and 7.1 who takes nonzeroness from this predicate will not get it.

At the pinned Tau Ceti, `HeckeRing.GL2.IsEigenformAwayFromLevel` (in `TauCeti/NumberTheory/ModularForms/Eigenform.lean`) is `∃ a : ℕ+ → ℂ, ∀ n, Nat.Coprime n N → heckeTCuspNat k n f = a n • f`, with no `f ≠ 0` conjunct. For f = 0, any a works, since both sides are 0. A Lean probe importing that module proves `IsEigenformAwayFromLevel k (0 : CuspForm ((Gamma1 N).map (mapGL ℝ)) k)` for every `N` with `[NeZero N]` and every `k`, with the one-line proof `(isEigenformAwayFromLevel_def k _).2 ⟨0, fun n _ => by simp⟩`, and it elaborates with no error. The description agrees: the change to the Tau Ceti definition "waits for this to merge". The clause the pull request replaced ("this predicate alone does not require nonzeroness") was true at the pin.

Any of these smallest changes would make the sentence true:
- keep main's clause until the pin moves to a Tau Ceti commit with the new definition, then change it;
- if the nonzero notion is wanted now, cite the bundled `HeckeRing.GL2.EigenformAwayFromLevel` in `TauCeti/NumberTheory/ModularForms/Newforms/Newform.lean`, whose field `ne_zero` requires a nonzero form. Its eigen-equations are stated on the nebentypus space through the Γ₀(N) Hecke ring rather than through `heckeTCuspNat`;
- say what holds at the pin: the predicate admits the zero form, and the uses here pair it with a normalized (a₁ = 1), hence nonzero, form.

The title would then follow the repair.

## C01 — Untouched text: the strong-multiplicity-one file named in the From Tau Ceti paragraph is not there at the pin (README line 1259)

The paragraph places `HeckeRing.GL2.Newform.eq_of_forall_prime_eigenvalue_eq` in `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne.lean`. At the pinned Tau Ceti, `StrongMultiplicityOne` is a directory (`Basic.lean`, `LFunction.lean`, `Nebentypus.lean`), and the declaration is in `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Basic.lean`, in namespace `HeckeRing.GL2`. Its statement matches the README's. The pull request did not change this clause; a separate pull request could correct the path.

## C02 — The description's "MaassForms §'s mention of the predicate" has lost its section number

The mention is MaassForms §4.2 (its README, "Adjoints and simultaneous diagonalization"). "MaassForms §4.2's mention of the predicate" would let a reader find it.

## N01 — Untouched text: 67 lines of the README carry locators of the form "cg18 line N" (for example in the Conventions, line 28)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the lemma number and printed page, which are enough; a separate pull request could drop the clauses.

## N02 — Untouched text: in the route of §5.2 (line 839), "rather than the stronger supplier statement" calls AutomorphyLiftingBeyondTaylorWiles §3.5 stronger, though it has the stronger hypothesis and is the weaker theorem

Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## N03 — Untouched text: one supplier layer goes by two names, "Layer 1" in six `*Needs:*` lines (§§0.1, 0.6, 0.7, 1.1, 1.3, 1.4) and "§R15.1" in the Layer 0 and Layer 1 dependency paragraphs (lines 360 and 492)

Both resolve through the legacy mapping in the supplier contracts. Using "Layer 1" in the two paragraphs would let a reader match them.

## N04 — Untouched text: sixteen supplier contracts inherited from `main` stay declared (for example `gap:conductor-rigidified-descent` and `gap:localized-three-primary-stabilizers`)

They are not new and do not block. The repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it, or state it here when it is special to this roadmap.

## Previous findings

- The previous report (of pull request #4856 at `8a7eb93`, which this pull request does not continue) had no finding and no small correction.
- Its N01 ("cg18 line N" locators): not repaired, untouched text; repeated as N01.
- Its N02 ("the stronger supplier statement" in §5.2): not repaired, untouched text; repeated as N02.
- Its N03 (two names for one supplier layer): not repaired, untouched text; repeated as N03.
- Its N04 (sixteen inherited contracts): not repaired, untouched text; repeated as N04.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| New clause: the predicate requires f ≠ 0 (line 1259) | f = 0, any N ≥ 1, any k | pin: T_n(0) = 0 = a(n)•0 for every a, so the predicate holds; README: fails. Lean probe elaborates | false at the pin | R01 |
| Same clause, nonzero form | Δ, N = 1, k = 12 | T₂Δ = −24Δ, T₃Δ = 252Δ: holds with a(n) = τ(n) under both readings; the readings differ only at f = 0 | consistent away from 0 | none |
| `Newform` description (same line, words unchanged) | fields of the structure at the pin | χ, mem_charSpace, eigenvalue, isEigen, ne_zero (via `EigenformAwayFromLevel`), isNew, isNorm (a₁ = 1): the five README items | holds | none |
| `Newform.eq_of_forall_prime_eigenvalue_eq` | hypotheses at the pin | hχ : f.χ = g.χ; equal eigenvalues at primes coprime to N ⇒ f = g; matches README | holds; file path stale | C01 |
| §6.3 uniqueness step (cites the predicate) | f = 0 against a₁ = 1 | a₁(0) = 0 ≠ 1; pinned `heckeTCuspNat_eq_qExpansion_coeff_smul_of_isEigenformAwayFromLevel` carries h1 : a₁ = 1 | normalization excludes 0; no stated result changes | none |
| §7.1 (sampled; cites the predicate) | CG18 Cor. 1.5, §3.9.2 | Cor. 1.5 on offprint page 8 = printed p. 304; §3.9.2 ends on p. 354 with Theorem 1.4's deduction; README hypotheses stricter (genuine minimality) | locators hold | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` | elaboration at the pins | `sorry` warnings at lines 142 and 180 only; conclusion uses `HeckeRing.GL2.Newform` (nonzero by `ne_zero`), not the predicate | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| From Tau Ceti (line 1259) | Tau Ceti `HeckeRing.GL2.IsEigenformAwayFromLevel` | yes, `ModularForms/Eigenform.lean` | no: carries no nonzeroness | R01 |
| From Tau Ceti (line 1259) | Tau Ceti `HeckeRing.GL2.Newform` | yes, `Newforms/Newform.lean` | yes | — |
| From Tau Ceti (line 1259) | Tau Ceti `HeckeRing.GL2.Newform.eq_of_forall_prime_eigenvalue_eq` | yes, `Newforms/StrongMultiplicityOne/Basic.lean` | yes | path stale, C01 |

- Changed passages: one clause of one README line, which cites no source and no other roadmap. Affected passages: the `*Needs:*` lines of §§6.3, 6.4, 7.1 and the Layer 6 and Layer 7 Dependencies paragraphs, which cite the predicate. Files outside the folder: none in the net diff (the branch added four compiled Python files and removed them in its last commit).
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `IsEigenformAwayFromLevel`, `isEigenformAwayFromLevel_def`, `heckeTCuspNat`, `heckeTCuspNat_eq_qExpansion_coeff_smul_of_isEigenformAwayFromLevel`, `EigenformAwayFromLevel` (structure), `Newform`, `Newform.eq_of_forall_prime_eigenvalue_eq`. Lean probe: zero form satisfies the predicate; `#check @HeckeRing.GL2.IsEigenformAwayFromLevel` shows no further binders.
- Source locators checked against the text: 2 (CG18 Corollary 1.5, p. 304; §3.9.2, p. 354). The rest of the seeded sample lies in untouched, unaffected text and stands as in earlier reviews.
- Cross-roadmap citations resolved: none added or changed. MaassForms §4.2 (the description's reference) opened on main.
- Overlap check: read SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, AlgebraicModularFormsAndSerreWeights, GSp4NonregularModularityLifting; nothing shared (the change adds no object; the predicate is Tau Ceti's). The other open pull request that changes this folder keeps main's clause ("this predicate alone does not require nonzeroness") and merges cleanly with this one. No cited id is dropped by an open pull request.
- Dependency check: `depcheck: 156 roadmaps, 824 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 3388d22e5af6 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed (the bare `import Mathlib` is noted and is never a finding). Elaboration of `Suggested.lean`: two `sorry` warnings only. Fingerprints: no unit changes. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Filed text: none found.

Downstream use: §7.1 / `minimal_weight_one_modularity`, 4 clauses: minimal odd lift → `IsMinimalLift`, `IsWeightOneResidual` (Suggested.lean); level prime to p and newform → Tau Ceti `HeckeRing.GL2.Newform`; trace and determinant at good primes → Mathlib `IsArithFrobAt`, `qExpansion`, `Newform.dirichletLift`; R = T input → §6.2. None rests on the predicate's nonzeroness.

Source independence: changed passages only; 1 passage compared (the rewritten clause), which cites no source, so nothing is shared; largest share cg18, 64 of 66 parenthesised locators; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4, Corollaries 1.5–1.6). This rests on the README summary and on CG18 §1, read at Corollary 1.5 this round.

Scope: mainstream mathematics — the headline targets are theorems of Calegari–Geraghty, Invent. math. (Springer, DOI 10.1007/s00222-017-0749-x, accepted 2017, published 2018; venue read from the paper's first page), with their Duke Math. J. paper beside it. The revision adds no target; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The audit and the Lean confirmation the description mentions: not available to this review (the zero-form instance was checked independently at the pin).

## Source issues

- none

## For the human reviewers

- none
