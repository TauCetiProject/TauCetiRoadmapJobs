# Review of LocalGaloisDeformationRingsPartII (pull request #5289 at a9e64ea)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 52 lines changed since `e8a2a56`, which replace the six remaining supplier gaps by citations of six new supplier sections. Two findings: the Hodge-bound criterion of 1.1 (minors alone, on every `𝒪`-flat `R`) is false and now contradicts `LocalGaloisDeformationRings` §6.36, which 1.1 cites for it; and the new route of 5.6 asserts a crystalline lift in every weight of `W(ρ̄)` on a citation that proves only a potentially crystalline one, with no section stating it. One small correction and one format note do not block; nothing is left for a human to decide.

## R01 (P2) — The criterion of 1.1 for the Hodge bound, by divisibility of minors alone on `𝒪`-flat `R`, is false, and is not what the newly cited `LocalGaloisDeformationRings` §6.36 states

An implementer of 1.1 is asked to prove an equivalence that fails, and the README now states two different criteria for the same imported object. 1.1 (line 118) says that on `𝒪`-flat `p`-complete `R` the bound `𝔐 ∈ Y^{≤λ,τ}(R)` "holds exactly when, for `1 ≤ i ≤ n`, the `i × i` minors of `A^(j)` are divisible by `(v+p)` to the sum of the `i` smallest entries of `λ_j`"; its API bullet (line 123) and its third Check (line 129, "`det A^(j)` by `(v+p)³`", "only `det A^(j)` is constrained") repeat this. The change makes §6.36 the owner of `Y^{≤λ,τ}` and of its criterion (the Needs line of 1.1, and the contract at line 771, which says "by the determinant and the minors"), and §6.36 states it for reduced `𝒪`-flat complete Noetherian local `R` with the determinant equal to `(v+p)^{|λ_j|}` times a unit of `R⟦v⟧` and the minors for `1 ≤ i < n`.

The two differ. Take `n = 1`, `τ` trivial, `R = 𝒪`, `h = 2`, Frobenius `(v+p)²`, `λ = (1)`: the `1 × 1` minor is divisible by `(v+p)¹`, so 1.1 puts the module in `Y^{≤(1),τ}(𝒪)`; its Hodge type is `(2)`, and `det = (v+p)²` is not `(v+p)¹` times a unit, so §6.36 (whose first Check is this instance) excludes it. In rank two, multiplying the Frobenius of a module of type `(1,0)` by `v+p` gives type `(2,1)`, which passes 1.1 for `λ = (2,0)` (determinant `(v+p)³`, divisible by `(v+p)²`). LLHLM18, Proposition 4.18 (p. 41) has the unit condition and the hypothesis "flat reduced"; BHHMS23 p. 19 words the criterion as 1.1 does, but uses `det A ∈ R^×(v+p)³` on p. 28, as this README's 5.2 does (lines 454, 459), so no later target changes.

The smallest change: in 1.1 state the criterion as §6.36 does (reduced `𝒪`-flat `R`; `det A^(j)` is `(v+p)^{|λ_j|}` times a unit of `R⟦v⟧`; minors for `1 ≤ i < n`) and cite §6.36 for it, with the same wording in the API bullet, and in the third Check "`det A^(j)` is `(v+p)³` times a unit". If the non-reduced flat case is wanted it is a target of this roadmap with its own proof, since §6.36 does not cover it. The description's note "A point about existing text, not changed here" then goes.

## R02 (P2) — The route of 5.6 takes a crystalline lift of the dual of `ρ̄` in each weight of `W(ρ̄)` from the proof of GHLS17 Lemma 2.1.12, which does not give one, and no cited section states it

`LocalGaloisDeformationRings` §8.20 has the hypothesis "`r̄` has a crystalline lift of an extended Fontaine–Laffaille weight `F`", so the nonemptiness of the `2^f` profile loci rests on this step. The contract that the change removes asked a supplier for exactly it ("the crystalline extended-Fontaine–Laffaille lift of `ρ̄` in every 3-deep weight of `W(ρ̄)`"); §8.20 does not state it, and the new sentence of 5.6 (line 514) asserts it with the locator "GHLS17, proof of Lemma 2.1.12, pp. 12–13".

That lemma gives, for irreducible `r̄` and arbitrary prescribed Hodge–Tate weights, a lift `Ind(χθ)` with `θ` the Teichmüller lift of `ψ χ̄^{−1}`, whose restriction to a totally ramified extension `L` is a sum of crystalline characters (GHLS17 lines 591–613): the lift is potentially crystalline, and crystalline only when `χ` can be chosen with `χ̄ = ψ` on inertia. That this is possible for the weights of `W(ρ̄)` is the statement that they are the obvious weights of `ρ̄` (BHHMS23, proof of Proposition 2.4.2, p. 16, after Gee–Herzig–Savitt), together with the reduction on inertia of a crystalline character of given labelled weights. `ModpRepresentationsOfGL2OverLocalFields` §3.4, which 5.6 does cite, defines `W(ρ̄)` by the formula `F(t_{μ−η}(sω))` and compares it with the Buzzard–Diamond–Jarvis set through `ρ̄|_{I_K}`; it states no lift. `LocalGaloisDeformationRings` §8.10 is for reducible representations of `G_{ℚ_p}`.

The smallest change: state the step as a target, in 5.6 or in a unit of its own (it is a statement about tame `ρ̄`, so a new unit at the end of Layer 8 of `LocalGaloisDeformationRings`, cited from 5.6, would also do): for tame `ρ̄` with `ρ̄|_{I_K} ≅ τ(s,μ)`, `μ − η` 1-deep, and `F(a,b) ∈ W(ρ̄)`, `ρ̄` has a crystalline lift with labelled weights `(a_j+1, b_j)` for `HT(ε) = +1`, a sum of two crystalline characters or induced from a crystalline character of the unramified quadratic extension. Its route has three inputs, each to be cited: the inertial formula of `ModpRepresentationsOfGL2OverLocalFields` §3.4, the classification of crystalline characters by their restriction to units in `PadicLocalLanglandsForGL2Qp` §0.2, and the induction of GHLS17 Lemma 2.1.12 with `θ` unramified. The dualization that follows in 5.6 is right: I recomputed it (table below).

## C01 — "Cancel the `2f` and `4` formal variables" in 6.3 is not an application of `DeformationAndDerivedPatchingAlgebra` §1.17 as that section is stated

§1.17 compares the same number of variables on both sides, and its first Check (`k⟦Z⟧⟦X⟧ ≅ k⟦Y₁,Y₂⟧`) shows that this matters; 6.3 (line 574) has `2f` variables on one side and `4` on the other. The application is available after a regrouping: the target `(⊗̂_j 𝔽⟦Z₁,…,Z_{3+m_j}⟧/(Z₁Z₂,…))⟦Y₁,…,Y₄⟧` has `3f − m + 4` variables in no relation, and `3f − m + 4 ≥ 2f` because `m ≤ f`, so it is `S⟦W₁,…,W_{2f}⟧` with `S = 𝔽⟦U₁,…,U_{f+4+m}⟧/(U₁U₂,…,U_{2m−1}U_{2m})`, and §1.17 with `n = 2f` gives the stated ring. A clause saying so would make the route match its supplier.

## N01 — The list of imports in Scope and ownership does not name the new imports

The bullets (lines 721–728) name none of `LocalGaloisDeformationRings` §§6.36, 6.37, 8.20, `PadicLocalLanglandsForGL2Qp` §4.12, `ModpRepresentationsOfGL2OverLocalFields` §5.7, `DeformationAndDerivedPatchingAlgebra` §1.17, `ClassicalArithmeticCompletion` §1.14 and `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §R07.4.42, which the supplier contracts carry; the bullet on Kisin modules with tame descent still gives §6.9 alone.

## Previous findings

The previous report had no finding. Its other remarks:

- C01 — repaired: the description's table of declarations that stay open no longer concerns this roadmap; the relative monodromy criterion is cited as `LocalGaloisDeformationRings` §6.37 in 2.1, 2.2 and 5.7.
- C02 — repaired: the README has no gap token and no "must provide" contract; the six are citations of §§6.36, 6.37, 8.20, §4.12, §5.7 and §1.17 (two of them incompletely: R01, R02).
- N01 — not repaired: the imports list of Scope and ownership is unchanged; N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Hodge-bound criterion against §6.36 | `n=1`, `τ` trivial, `R=𝒪`, `h=2`, Frobenius `(v+p)²`, `λ=(1)` | 1.1: minor divisible by `(v+p)¹`, in. §6.36: `det=(v+p)²≠(v+p)·unit`, out; Hodge type `(2)` | 1.1 false | R01 |
| same, rank two | `(v+p)·A₀`, `A₀` of type `(1,0)`; `λ=(2,0)`, `h=2` | minors: `1×1` by `(v+p)⁰`, `det=(v+p)³·unit` divisible by `(v+p)²`; type `(2,1)`, `|λ|=2≠3` | 1.1 false | R01 |
| same, downstream | 5.2, lines 454 and 459 | finite-height equations are the lower coefficients of `det A − unit·z³`: the unit form | unaffected | none |
| 5.6 lift in a weight of `W(ρ̄)` | GHLS17 Lemma 2.1.12, `f=1`, `ρ̄|_I=ω⁶⊕1`, `p=17` | lemma: `Ind(χθ)`, crystalline over `L` only. Example: `ε⁶⊕1` lifts weight `F(5,0)`, weights `(6,0)`; needs `χ̄=ψ` | step not supplied | R02 |
| 5.6 dualization of §8.20 | `F(a,b)∈W(ρ̄)`; `λ′=λ−(1,0)` | `ρ̄` lift `(a+1,b)` at `HT(ε)=+1` ⇔ `ρ̄^∨` lift `(a+1,b)` at `−1`: weight `F_a` of GHLS17. §8.20 lift of `ρ̄^∨`, type `λ′`; dual has weights `λ` | consistent with BHHMS23 (26) | none |
| 5.6 hypotheses of §8.20 | `n=2`, weights of `W(ρ̄)` regular | `p≠2` (genericity); `a−b≤p−2=p−n`: extended Fontaine–Laffaille; `λ_j=(3,0)↔L(2,0)`, `(2,1)↔det`, product over `j` is `N∘det` | covered | none |
| 6.3 through §1.17 | chart `j` with `m_j∈{0,1}`; `m=Σm_j≤f` | free variables of target `3f−m+4`; source side needs `2f`; `3f−m+4−2f=f+4−m≥4`; `S` has `f+4+m` variables, dimension `f+4` | applies after regrouping | C01 |
| 6.3 `𝔽`-linearity | `A=R^{λ,τ}/ϖ`, `S=𝔽⟦U⟧/(U₁U₂,…)` | residue field `𝔽` finite, characteristic `p`; relations are monomials in `𝔽_p⟦U⟧`: second paragraph of §1.17 applies | `𝔽`-linear | none |
| 0.5 through §4.12 and §5.7 | `f=1`, `p=17`, `s=w=1`, `ν=η`, `μ=(6,0)` | `μ−ν−η=(4,0)` 1-deep; `R₁((5,0))=Ind([σ₀⁵]⊗1)`; constituents `Sym⁵`, `Sym^{11}⊗det⁵`; dimensions `6+12=18=p+1` | as 0.5 states | none |
| 0.5, `σ(τ)` convention | scalar `τ=χ⊕χ` | BHHMS23 §2.2: `σ(τ)=χ∘det`; §4.12: `σ^cr(τ)=θ∘det`, `σ(τ)=st⊗θ∘det` | contract's "`σ(τ)` is `σ^cr(τ)`" right | none |
| 2.1–2.2 through §6.37 | `h≤1`; `R` complete local, `Λ` finite flat | §6.37: existence, uniqueness and criterion over `Λ`; ring `𝒪^rig_R` and specialization for `R`. Existence over `R` is 2.1's own target | covers the use | none |
| headline `crossing_prime` | unchanged file | elaborates; one `sorry` warning at line 49 | as before | none |

The rows of the previous review for untouched statements stand as in the review of `e8a2a56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | `PadicLocalLanglandsForGL2Qp` §4.12 | this head, "4.12 Tame types of `GL₂(O_F)` and their finite models" | yes: `σ(τ)`, `σ^cr(τ)` inflated from `Ind_B(θ₁⊗θ₂)`, `Θ(θ)`; twist rule; lattice independence | geometric Artin maps, as BHHMS23 |
| 0.5 | `PadicLocalLanglandsForGL2Qp` §4.4 | this head | yes (unchanged) | |
| 0.5 | `ModpRepresentationsOfGL2OverLocalFields` §5.7 | this head, "5.7 Reductions of generic tame types" | yes: `R_s(ν)`, its inflation, the `2^f` constituents, each once | same hypotheses (`ν−η` in the root lattice, 1-deep) |
| 0.5 | `ModpRepresentationsOfGL2OverLocalFields` §§3.1, 3.2 | main | yes (unchanged) | |
| 1.1 | `LocalGaloisDeformationRings` §6.36 | this head, "6.36 Kisin modules with tame descent in every rank" | no, for the Hodge criterion: determinant a unit multiple, reduced `R` | R01; yes for `Y^{[0,h],τ}`, eigenbases, `C^(j′)` |
| 1.1 | `LocalGaloisDeformationRings` §6.9; `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §§R07.4.2, R07.4.36 | main | yes (unchanged) | |
| 1.2, 1.3, 1.4 | `LocalGaloisDeformationRings` §6.36 | this head | yes: category, eigenbases, transformation law, Iwahori tuples | |
| 2.1 | `LocalGaloisDeformationRings` §§6.36, 6.37 | this head, "6.37 The monodromy condition on Kisin modules with tame descent" | yes: `𝒪^rig_R`, `λ`, `N_∇`, base change, uniqueness and specialization | |
| 2.1 | `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §§R07.4.1, R07.4.6 | this head | yes (unchanged) | |
| 2.2 | `LocalGaloisDeformationRings` §6.37 | this head | yes: the criterion over finite flat `Λ` | |
| 4.2 | `LocalGaloisDeformationRings` §6.36 | this head | yes: `Y^{≤λ,τ}(𝔽)`, `T*_dd` over `𝔽` | |
| 4.3 | `PadicLocalLanglandsForGL2Qp` §4.12 | this head | yes: `σ(τ)` inflated from `GL₂(k)` | |
| 5.6 | `LocalGaloisDeformationRings` §8.20 | this head, "8.20 Potentially crystalline lifts of prescribed type from extended Fontaine–Laffaille lifts" | yes for the implication; its hypothesis is not supplied | R02 |
| 5.6 | `LocalGaloisDeformationRings` §§3.4, 8.10; `ModpRepresentationsOfGL2OverLocalFields` §§3.4, 5.5 | main | §3.4, §5.5 yes; neither §3.4 nor §8.10 states the lift | R02 |
| 5.7 | `LocalGaloisDeformationRings` §§6.36, 6.37 | this head | yes | |
| 6.3 | `DeformationAndDerivedPatchingAlgebra` §1.17 | this head, "1.17 Power-invariance of local and complete semilocal rings" | yes, for equal numbers of variables; coefficient field | C01 |
| 7.3 | `LocalGaloisDeformationRings` §6.36 | this head | yes | |
| Dependencies of Layers 0, 2, 4, 5, 6 | the same sections | this head | yes | |

- Change read in full: 26 lines replaced in 0.5, the opening of Layer 1, 1.1–1.4, 2.1, 2.2, 4.2, 4.3, 5.6, 5.7, 6.3, 7.3, five Dependencies paragraphs and the contracts of four suppliers. No heading, layer, item or Check is removed; the 8 layers of the merge-base README are at the head with their titles.
- Sources: 11 locators read against the text. BHHMS23 p. 19 (line 846), p. 28 (line 1357), §2.2 p. 13 (lines 588–600), Propositions 2.4.2–2.4.3 p. 16 (lines 716–740), equation (26) p. 32 (lines 1524–1536); LLHLM18 Proposition 4.18 (lines 1585–1594); GHLS17 Theorem D p. 4 (line 174), §1.2 pp. 4–6 (lines 190–274), Lemma 2.1.12 pp. 12–13 (lines 591–613), Theorem 3.1.5 p. 21 (lines 1041–1058); Hamann75 Theorems 4, 5, 8, pp. 155, 156, 158 (lines 101, 157, 235); LLHL19 Corollary 2.3.5 p. 15 (line 549). Of the seeded sample, 0.5, 1.1, 2.1, 4.3, 5.6 and 6.3 lie in the changed text.
- Cross-roadmap: 18 rows of citations resolved at this head or on main (table above). `ModpRepresentationsOfGL2OverLocalFields` at the head of the open revision that edits it has no §5.7 of its own.
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the README has no gap token.
- Lean: `Suggested.lean` is unchanged since the merge base; `lake env lean` gives the `sorry` warning at line 49 only, and the elaborated type of `crossing_prime` keeps every binder.
- Pull-request text: title and prose read against the head. The rows of the table of new units for this roadmap (§R07.4.42, §4.12, §§6.36, 6.37, 8.20, §5.7, §1.17) and the sentence on `ClassicalArithmeticCompletion` §1.14 match the head; the note on 1.1 is true of the head and is the subject of R01. The description has no summary block.

Overlap check: read the scope of HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII, ModpRepresentationsOfGL2OverLocalFields and LocalGaloisDeformationRings (the third closest-roadmap list is empty); nothing shared beyond the Hodge-bound criterion, owned by `LocalGaloisDeformationRings` §6.36 and restated differently in 1.1 (R01). The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 6 passages compared with 5 sources (BHHMS23 pp. 16, 19, 32; GHLS17 pp. 4, 12–13, 21; LLHLM18 Proposition 4.18; Hamann75 pp. 155–158; LLHL19 p. 15), none shared; largest share BHHMS23 (unchanged by the change); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–7 give the single- and multiple-type potentially crystalline deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2020/2023), used there with patching to bound the Gelfand–Kirillov dimension of mod `p` cohomology for `GL₂`; the gauge method is Le–Le Hung–Levin–Morra (2018, 2023). Rests on the README summary and BHHMS23.

## Not verifiable

- Kisin06 (cited in 2.1) is settled as uncertified; the change does not alter what it is cited for.
- LLHLM23 Theorem 7.1.1 and Proposition 7.1.3 (pp. 97–98), named in the new contract line for §6.37, were not re-read here: they are locators of the supplier's section, which has a review of its own.
- The seeded-sample targets outside the changed text were not re-read against their sources.

## Source issues

- **Error** in BHHMS23 at §3.1.1, the paragraph before Definition 3.1.4, p. 19: the source says membership in the Hodge-bounded substack, for flat coefficients, is equivalent to divisibility of the minors; it should also require the determinant to be the full power of `v+p` times a unit, for reduced flat coefficients; affects nothing; the paper uses the unit form on p. 28.

## For the human reviewers

- none
