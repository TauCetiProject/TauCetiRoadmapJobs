# Review of LocalGaloisDeformationRingsPartII (pull request #5289 at 25bb393)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `a9e64ea`. Both findings of the previous report are repaired: 1.1 now states the Hodge-bound criterion as `LocalGaloisDeformationRings` §6.36 does (reduced `𝒪`-flat `R`, determinant a unit multiple of `(v+p)^{|λ_j|}`), and the new 4.4 states and derives the crystalline lift in each weight of `W(ρ̄)` that 5.6 needs; I recomputed its reductions on inertia and its two Checks. No finding remains. Two small corrections do not block, and nothing is left for a human to decide.

## C01 — 4.4 and the scope paragraph do not say how the new target relates to the general crystalline-lift criterion of `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2

A reader finds two targets on one subject with no pointer between them. `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2, on main, has the target "for every continuous ρ over unramified K and p>2, … σ∈W(ρ) if and only if ρ^∨ has a crystalline lift of Hodge type σ", with the same weights `{t_j, t_j+s_j+1}` for `HT(ε) = +1` as 4.4 (`{b_j, a_j+1}`), including nonsplit `ρ` and nonregular weights. The new 4.4 is the existence direction for semisimple `r̄` with a 1-deep tame presentation, with the lift made explicit, and the scope paragraph (line 728) lists "the crystalline lifts … in the weights of `W(ρ̄)`" as owned here without qualification.

4.4 cannot cite that section: that roadmap consumes 6.1–6.3, 7.2–7.3 and 7.5 of this one (line 720) and follows it in the merge order, so the citation would close a cycle; stating the elementary case here is the right direction of supply. One clause in the scope paragraph would settle the ownership, for instance: the equivalence for every `ρ`, with nonsplit extensions and nonregular weights, is `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2; 4.4 is its semisimple tame case with the lift written as a sum of characters or an induction, stated here because 5.6 needs it.

## C02 — In the route of 4.4, "of dimension `2` over `K`" miscounts the crystalline invariants of the induced lift

The sentence (line 405) reads "its `B_cris`-invariants under `G_K` are those of the character under `G_{K₂}`, of dimension `2` over `K`". The lift has coefficients in `E ⊋ ℚ_p`, so the invariants of the character are free of rank one over `K₂ ⊗_{ℚ_p} E`, which is free of rank two over `K ⊗_{ℚ_p} E`; their dimension over `K` is `2[E:ℚ_p]`, which is what crystallinity of a two-dimensional `E`-representation requires. "Free of rank `2` over `K ⊗_{ℚ_p} E`" would be right; the argument is unaffected.

## Previous findings

- R01 — repaired: 1.1 reads "on reduced `𝒪`-flat `R` … `det A^(j)` is `(v+p)^{|λ_j|}` times a unit of `R⟦v⟧` … and, for `1 ≤ i < n`, the `i × i` minors", citing §6.36 and LLHLM18, Proposition 4.18; API bullet and third Check agree.
- R02 — repaired: new 4.4 proves the crystalline lift with weights `{a_j + 1, b_j}` from `ModpRepresentationsOfGL2OverLocalFields` §3.4 and `PadicLocalLanglandsForGL2Qp` §0.2; 5.6 reads "by 4.4 each weight of `W(ρ̄)` is …" and lists 4.4 in its Needs.
- C01 — repaired: 6.3 counts `3f − m + 4 ≥ 2f` free variables, writes the target as `S⟦W₁, …, W_{2f}⟧` and applies §1.17 "with `n = 2f`".
- N01 — repaired: the imports list of Scope and ownership names §§6.36, 6.37, 8.20, §§0.2, 4.12, §5.7, §1.17, `ClassicalArithmeticCompletion` §1.14 and §R07.4.42.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 criterion against §6.36 | `n=1`, `τ` trivial, `R=𝒪`, Frobenius `(v+p)²`, `λ=(1)` | 1.1 now: `det=(v+p)²≠(v+p)·unit`, out; §6.36: out; Hodge type `(2)` | agree | none |
| 1.1 third Check | `A=diag((v+p)³, v+p)`, `λ_j=(3,0)` | `1×1` minors: exponent `0`, pass; `det=(v+p)⁴`, divisible by `(v+p)³` but not `(v+p)³·unit`; type `(3,1)`, `|λ|=3≠4` | Check true, separates | none |
| 1.1 Check at `(2,1)` | `λ_j=(2,1)`, `n=2` | `i=1`: smallest entry `1`, entries divisible by `v+p`; `det=(v+p)³·unit` | as stated | none |
| 4.4 reducible case | `f=1`, `p=17`, `ω⁶⊕1`; `F(5,0)`, `F(15,6)` | `A={0}`: `n=6`, other `0`: `ε⁶⊕1→ω⁶⊕1`. `F(15,6)`: `{16,6}`, `ε¹⁶⊕ε⁶→1⊕ω⁶` (`ω¹⁶=1`) | lifts `r̄` | none |
| 4.4 reduction formula | geometric Artin, `u∈𝒪_K^×`, `κ_j` lifting `σ₀∘Frob^j` | `∏κ_j(u)^{n_j}` reduces to `σ₀(ū)^{Σn_jp^j}`; `ω_f∘Art=σ₀(ū)`; `ε`: `u↦u`, `n=1` | `ω_f^{Σn_jp^j}` | none |
| 4.4 irreducible case | `f=1`, `p=17`, `ω₂⁶⊕ω₂¹⁰²`; `F(5,0)`, `F(16,5)` | `A={0}`: `(6,0)`, exponent `6`. `A={1}`: `(5,17)`, `5+289=294≡6 (288)`; weights `{6,0}`, `{17,5}={a+1,b}` | both reduce to `ω₂⁶` | none |
| 4.4 twist `ω_f^{Σb_ip^i}` in niveau `2f` | `ω_f=ω_{2f}^{1+q}`, `b` periodic | `Σ_{i<f}b_ip^i(1+p^f)=Σ_{j<2f}b_jp^j` | matches `n_j` | none |
| 4.4 other representative of `F(λ)` | `λ+(c_j,c_j)`, `Σc_jp^j≡0 (q−1)` | twist by a crystalline character of weights `c_j`, trivial on inertia modulo `ϖ` | statement holds | none |
| 4.4 negative controls | weights `{a,b}`; `HT(ε)=−1` undualized | `ε⁵⊕1→ω⁵⊕1≠ω⁶⊕1`; `ε^{−6}→ω^{−6}=ω¹⁰` | controls true | none |
| 4.4 against §8.20 | `n=2`, `r̄^∨`, `HT(ε)=−1` | §8.20 weights `a_1+1>a_2`: `{a_j+1,b_j}`; `a_j−b_j≤p−2=p−n`; `p≥5` from 1-deep, so `p≠2` | hypothesis of §8.20 met | none |
| 4.4 invariants of the induction | `E`-coefficients | rank 1 over `K₂⊗E` = rank 2 over `K⊗E`; over `K`: `2[E:ℚ_p]`, not `2` | wording | C02 |
| 6.3 regrouping | `m_j∈{0,1}`, `m≤f` | variables `3f+m+4`, in relations `2m`, free `3f−m+4≥2f`; `S`: `2m+(f+4−m)=f+4+m` | §1.17 applies with `n=2f` | none |
| headline `crossing_prime` | unchanged file | elaborates; one `sorry` warning at line 49 | as before | none |

The rows of the previous review for untouched statements stand as in the review of `a9e64ea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | `LocalGaloisDeformationRings` §6.36 | this head | yes: determinant-and-minors criterion on reduced `𝒪`-flat complete Noetherian local `R` | same wording as 1.1 |
| 1.1 | `LocalGaloisDeformationRings` §6.9; `FiniteFlatGroupsAndIntegralPadicHodgeTheory` §§R07.4.2, R07.4.36 | main | yes (unchanged) | |
| 4.4 | `ModpRepresentationsOfGL2OverLocalFields` §3.1 | main | yes: `F(λ)`, regular weights | |
| 4.4 | `ModpRepresentationsOfGL2OverLocalFields` §3.4 | main | yes: `W_BDJ` by subsets `A`; `W(ρ̄)` its regular members for 1-deep `μ − η` | geometric Artin, as here |
| 4.4 | `PadicLocalLanglandsForGL2Qp` §0.2 | main | yes: crystalline characters, units to `∏σ(u)^{n_σ}` geometrically, `HT(ε)=+1`, existence by Lubin–Tate characters | |
| 4.4 | `PadicLocalLanglandsForGL2Qp` §0.3 | main | yes: fundamental characters of every niveau, Teichmüller lifts | |
| 4.4 | `LocalGaloisDeformationRings` §8.20 | this head | yes: weight of a crystalline lift, extended Fontaine–Laffaille | |
| 5.6 | `LocalGaloisDeformationRings` §8.20 | this head | yes; its hypothesis is now 4.4 | |
| 5.6 | `LocalGaloisDeformationRings` §§3.4, 8.10; `ModpRepresentationsOfGL2OverLocalFields` §§3.4, 5.5 | main | yes (unchanged) | |
| 6.3 | `DeformationAndDerivedPatchingAlgebra` §1.17 | this head | yes: equal numbers of variables, `n = 2f`; `𝔽`-linearity for relations over `𝔽_p` | |
| 6.3 | `DeformationAndDerivedPatchingAlgebra` §§1.12, 1.13, 6.8 | main | yes (unchanged) | |
| Dependencies of Layer 4 | `LocalGaloisDeformationRings` §§6.36, 8.20; `PadicLocalLanglandsForGL2Qp` §§0.2, 0.3, 4.12 | as above | yes | |

- Change read in full: lines 19, 116, 118, 123, 129, the new 4.4 with its two Checks, the Dependencies of Layer 4, 5.6, 6.3, the scope paragraph, six bullets of the imports list and four contract lines. One heading added (4.4, at the end of Layer 4), none removed; the 8 layers of the merge-base README keep their ids and titles.
- Sources: 5 locators read against the text. LLHLM18 Proposition 4.18 (lines 1585–1594); BHHMS23 p. 19 (lines 842–848), p. 28 (lines 1356–1357), Proposition 2.4.2 and its proof, p. 16 (lines 716–721); GHLS17 Lemma 2.1.12, pp. 12–13 (lines 591–613). Of the seeded sample, 1.1, 4.4 and 6.3 lie in the changed text.
- Cross-roadmap: 12 rows of citations resolved at this head or on main (table above).
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed on this head; the README has no gap token and no "must provide" contract.
- Lean: `Suggested.lean` is unchanged; `lake env lean` gives the `sorry` warning at line 49 only.
- Pull-request text: the paragraph "LocalGaloisDeformationRingsPartII beyond its citations" describes the changes to 1.1, 4.4, 5.6 and 6.3 as they are at this head; the rows of the table of new units for this roadmap are unchanged and right. The description has no summary block.

Overlap check: read the scope of HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII, ModpRepresentationsOfGL2OverLocalFields and LocalGaloisDeformationRings; one shared subject, crystalline lifts in Serre weights: the general equivalence is owned by `HilbertModularVarietiesAndShimuraCurvesPartII` §0.2, a consumer of this roadmap, and its semisimple tame case with explicit lifts is stated here in 4.4 (moved down, since a citation would be a cycle; C01). The Hodge-bound criterion is owned by `LocalGaloisDeformationRings` §6.36 and cited in 1.1. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 4 passages compared with 3 sources (BHHMS23 pp. 16, 19, 28; LLHLM18 Proposition 4.18; GHLS17 pp. 12–13), none shared; largest share BHHMS23 (unchanged by the change); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–7 give the single- and multiple-type potentially crystalline deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2020/2023), used there with patching to bound the Gelfand–Kirillov dimension of mod `p` cohomology for `GL₂`; the gauge method is Le–Le Hung–Levin–Morra (2018, 2023). Rests on the README summary and BHHMS23.

## Not verifiable

- Kisin06 (cited in 2.1) is settled as uncertified; the change does not touch what it is cited for.
- Conrad's Appendix B, the source of `PadicLocalLanglandsForGL2Qp` §0.2, was not read: it is a locator of the supplier's section, which 4.4 cites as stated.
- The seeded-sample targets outside the changed text were not re-read against their sources.

## Source issues

- **Error** in BHHMS23 at §3.1.1, the paragraph before Definition 3.1.4, p. 19: the source says membership in the Hodge-bounded substack, for flat coefficients, is equivalent to divisibility of the minors; it should also require the determinant to be the full power of `v+p` times a unit, for reduced flat coefficients; affects nothing; the paper uses the unit form on p. 28.

## For the human reviewers

- none
