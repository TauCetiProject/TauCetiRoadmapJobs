# Review of CategoricalOperatorAlgebras (pull request #8038 at f7f90fd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `d6212b7`. The new section CA2e, the sentence added to the CA2 Examples and the clause added to the PivotalSpherical supplier contract were checked statement by statement against PivotalSpherical §9.2 (added by this pull request), CA2a, the Conventions and the five Tau Ceti declarations CA2e cites, with computed instances for each clause. The blocking finding of the previous review is repaired and no finding remains. There are two small corrections (one in untouched text) and two format notes (one in untouched text), none blocking; nothing is left for a human to decide.

## C01 — The functoriality bullet of CA2e does not say that F is ℂ-linear or what D is, and PivotalSpherical §9.2 gives the restriction only for linear functors between categories of its kind

The last bullet (line 644) reads "A fully faithful dagger tensor functor F:C→D with unitary tensorator restricts to a unitary monoidal equivalence ⟨X⟩≃⟨F(X)⟩." The Functoriality clause of PivotalSpherical §9.2, which is the route, is for a fully faithful `k`-linear monoidal functor between two categories satisfying §9.2's hypotheses. `TauCeti.DaggerTensorFunctor`, which the bullet names, is a dagger-preserving lax monoidal functor with unitary comparison maps and carries no linearity; CA1a writes "linear dagger functors" where it means them (lines 152 and 166). An implementer who states the bullet against the named structure cannot apply §9.2, and ⟨F(X)⟩ is defined only when D is itself a unitary tensor category.

No stated result is false. A fully faithful dagger functor preserves the zero object (`End(F0)` has one element) and orthogonal sums (the projection `1−F(vv†)−F(ww†)` is `F(s)` for a projection `s` killed by `vv†+ww†=1`, so it is 0), so the restriction is still an equivalence of dagger monoidal categories. But it need not be linear: complex conjugation `H↦H̄` on `Hilb_fd` is a fully faithful dagger tensor functor with unitary tensorator and acts on `End(ℂ)=ℂ` by `λ↦λ̄`.

The smallest change: "A fully faithful ℂ-linear dagger tensor functor F:C→D between unitary tensor categories restricts …".

## C02 — Untouched text: the module docstring of `Suggested.lean` says Tau Ceti has no dagger category or C*-category, and CA2e now cites both from the pin

`TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean`, line 17, says that neither library "has a dagger category, C*-category or W*-category". The pinned Tau Ceti has `TauCeti.DaggerMonoidalCategory` and `TauCeti.DaggerTensorFunctor` (`TauCeti/CategoryTheory/Dagger/Monoidal.lean`) and a C*-category with its full subcategories and unitary splittings (`TauCeti/Analysis/CStarAlgebra/Category/Subcategory.lean` and `Idempotent.lean`), and the needs line of CA2e lists five of these declarations. The W* part of the sentence is still right, and no headline becomes statable (there is no unitary dual functor at the pin). A separate pull request could restrict the sentence to W*-categories and to what each headline still lacks; the README's Summary (line 60) says "the rest of Tau Ceti" and can stay.

## N01 — Untouched text: three citations of OperatorKTheory use a label its headings do not carry

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` cites "OperatorKTheory K2.3" at lines 1242 and 1318 and "K2.3's" at line 1243. That roadmap has the layer `K2` and the section `### 2.3`, so `OperatorKTheory §2.3` is the form its headings carry. For a separate pull request.

## N02 — The Dependencies paragraph of CA2 does not name what CA2e adds

The paragraph at line 674 covers §9.2 through "PivotalSpherical Layers 0–6 and 9" but not the five Tau Ceti declarations of CA2e's needs line. A clause "and, for CA2e, the C*-category and dagger monoidal declarations of its needs line" would complete it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2e input: unitary multitensor with simple unit, as input of PivotalSpherical §9.2 and CA2a | Conventions (lines 113–116) against §9.2's hypotheses; `Hilb(ℤ/4)`; finite-support `Hilb(ℤ)` | semisimple, idempotent-complete, finite sums of simples, `dim Hom ≤ 1` between simples, `End(1)=ℂ`; §9.2 asks abelian, ℂ-linear, finite semisimple, finite-dimensional Homs, simple unit: all met | sound | none (previous R01 repaired) |
| ⟨X⟩ closed under orthogonal sums and ranges of projections; subobjects unitarily equivalent to ranges | ⟨δ_2⟩ ⊂ `Hilb(ℤ/4)`; `i=(a,b)ᵀ: δ_2→δ_2⊕δ_2` | `End(δ_0⊕δ_2)=ℂ²`, both ranges in ⟨δ_2⟩; `i†i=|a|²+|b|²>0` iff `i≠0` iff split mono; `v=i/√(|a|²+|b|²)`, `v†v=1` | sound; matches the two cited declarations | none |
| ⟨X⟩ unitary fusion iff finitely many simple classes occur in words in X, X∨; each then in some `X^⊗n` | `Hilb(ℤ/4)`, δ_2; unitary `Rep(S₃)`, V; X=0; `Hilb(ℤ)`, δ_1 | {δ_0,δ_2}={δ_2^⊗0,δ_2^⊗1}; `V⊗V=1⊕ε⊕V`, ε in `V^⊗2`; ⟨0⟩=sums of 1=`0^⊗0`; `δ_1^⊗n=δ_n`, n≥0, misses δ_(−1), infinitely many simples | sound; finiteness needed | none |
| balanced unitary dual functor restricts, same solutions, traces, dimensions | unitary Fibonacci τ; `Rep(SU(2))`, V; δ_2 | d(τ)=(1+√5)/2, d(V)=2, d(δ_2)=1 in C and in ⟨X⟩; balance involves only `End(Y)` and `Hom(1,Y∨⊗Y)`, unchanged in a full dual-closed subcategory | sound | none |
| fully faithful dagger tensor F restricts to a unitary monoidal equivalence ⟨X⟩≃⟨F X⟩ | `Hilb(ℤ/2)→Hilb(ℤ/4)`, δ_1↦δ_2; fibre functor `Hilb(ℤ/2)→Hilb_fd`; conjugation on `Hilb_fd` | 2 simples each side, equivalence; not full: 2 simples against 1; conjugation: equivalence, but `λ↦λ̄` on `End(ℂ)` | true; linearity and D unstated | C01 |
| Check: ⟨δ_2⟩ in `Hilb(ℤ/4)` is `Hilb({0,2})`, fusion, dimensions 1 | trivial associator | `δ_2⊗δ_2=δ_0`, `δ_2∨=δ_2`; support {0,2}; d=1,1 | true | none |
| Check: ⟨δ_1⟩=`Hilb(ℤ)`, not fusion, δ_(−1) in no `δ_1^⊗n` | finite-support `Hilb(ℤ)` | words in δ_1, δ_(−1) give every δ_n; `δ_1^⊗n=δ_n` only for n≥0 | true | none |
| Contract clause: §9.2 supplies the generated subcategory with its inherited pivotal structure | PivotalSpherical §9.2 at this head | Closure, Simple objects, Duals from tensor powers, Inherited structure (pivotal restricts), Functoriality all stated there | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2e | PivotalSpherical §9.2 | yes, at this head (added by this pull request) | yes: ⟨X⟩, its simples, duals from tensor powers under finitely many simple classes, restricted pivotal structure; functoriality for `k`-linear functors | C01: the bullet's F is not said to be linear |

- Previous review, finding by finding. R01 (semisimplicity not assumed): repaired, "a unitary multitensor category in the sense of the Conventions whose unit is simple. So C is semisimple with finite-dimensional Hom spaces". C01 (two clauses already in Tau Ceti): repaired, the declarations are cited in the text and on the needs line. C02 (contract): repaired, "Section 9.2 supplies the subcategory generated by an object". N02 (Examples): repaired, "Those of CA2e compute ⟨δ_2⟩ in `Hilb(ℤ/4)`". C03 and N01 lie in untouched text and are not repaired: C02 and N01 here.
- Record: 50 insertions, 3 deletions; the 3 deleted lines are rewrapped sentences of the Examples paragraph and of the PivotalSpherical contract entry, each kept with an added clause. No layer, item or id of the README at `d6212b7` is removed or renamed. Fingerprint: CA2 is recorded `strengthened`, which is right (a section was added). No change outside the pull request's two folders and its two record files. `metadata.toml`: `core = true`, math.OA.
- Library at the pin, opened: `CategoryTheory.ObjectProperty.instCStarCategoryFullSubcategory` (`Analysis/CStarAlgebra/Category/Subcategory.lean`); `CategoryTheory.End.isStrictlyPositive_self_comp_dagger_iff` (`f ≫ dagger f` strictly positive iff `f` split mono) and `TauCeti.CStarCategory.exists_split_iff` (`.../Category/Idempotent.lean`); `TauCeti.DaggerMonoidalCategory`, `TauCeti.DaggerTensorFunctor` (`CategoryTheory/Dagger/Monoidal.lean`). All five exist under the names cited and say what CA2e uses.
- Sources: CA2e adds no locator and the seeded sample named no target. Penneys, Definition 3.6 (`Penneys2018` lines 512–515) was opened: "unitary tensor category" there is a semisimple tensor C*-category with simple unit, which is CA2e's use of the term.
- Cross-roadmap citations of the changed text: 1 of 1 resolved (table).
- Checks: `depcheck: 155 roadmaps, 813 edges, 0 problem(s)`; `sections: 0 finding(s) against d6212b789d01`. The automatic checks all passed. `lake env lean` on `Suggested.lean` exits 0 with no output; the file is unchanged, declares nothing, and CA2e is not a headline, so there is nothing to probe.
- Downstream use: CA2e, 6 clauses: C unitary tensor → Conventions, CA1a, CA2a; C abelian, semisimple, finite-dimensional Homs → Conventions; ⟨X⟩ and its simples → PivotalSpherical §9.2; C*-structure and unitary splittings → the three cited C*-category declarations; balanced dual functor → CA2a; functoriality → PivotalSpherical §9.2 with `TauCeti.DaggerTensorFunctor` (C01).
- Pull request text: the description names CA2e and why it is placed here, and its shared-folder paragraph states the order against the other open change to this folder (which adds CA2c and CA2d; the ids do not collide). "No existing section changes" holds for statements; the two rewrapped paragraphs gain one clause each.
- Filed text: none found.

Overlap check: read Subfactors, PivotalSpherical, QuantumGroups; also BraidedFusionAndModularData. Nothing shared: PivotalSpherical §9.2 owns ⟨X⟩ and is cited; BraidedFusionAndModularData Layer 0 owns centralizers of fusion subcategories; the fusion subcategory in CA10 is the commutant's and is another object.

Source independence: changed passages only. 4 passages of CA2e compared with 2 sources (Penneys; PivotalSpherical §9.2's EGNO citations), none shared beyond the term "unitary tensor category"; CA2e adds no locator, so no source has a share; the diff adds no layer, so the arrangement was not compared.

Research link: CA2e is the unitary form of the subcategory generated by an object. Henriques–Penneys–Tener (2023, §1) define finite depth by it, and CA10 rests on that definition. Its algebraic part is the generated fusion subcategory of Etingof–Gelaki–Nikshych–Ostrik (2015), through PivotalSpherical §9.2. This rests on the README and the sources read.

Scope: mainstream mathematics — CA2e is the unitary generated fusion subcategory: Penneys, Higher Structures 4 (2020), for unitary tensor categories (venue from the pinned Tau Ceti citation; arXiv lists none); EGNO, *Tensor Categories*, AMS (2015), for generated subcategories; Henriques–Penneys–Tener (preprint) use it. The pull request's author wrote none.

## Not verifiable

- EGNO, Lemma 4.11.3 and Corollary 4.11.4, which PivotalSpherical §9.2 cites for duals from tensor powers: not read here; they belong to that folder's review. The clause was checked on the instances above.
- The journal venues of Penneys (1808.00323) and Henriques–Penneys–Tener (2307.13822): the arXiv records list no journal reference.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
