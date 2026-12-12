# Review of ReductiveGroupsPartII (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 56 lines changed since `4276caa`. All of them are `main`'s text, merged in: citations of AdelicAlgebraicGroups, ChevalleyGroups, ModularCurves and LocalFieldsRamification rewritten to the ids their headings carry; the pull request's own change to this folder is still §RG2.3.10 and the restated declarations of `Suggested.lean`, both unchanged since the previous review. Every rewritten citation resolves to a section that states what is used, the dependency check and the elaboration are clean, and the previous review left no open remark. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the previous review (at `4276caa`) accepted with no finding, small correction or format note. §RG2.3.10 and `Suggested.lean` are identical at this head.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.1 *generating root datum*: `ν : N/T ≃* W(Φ)`, `n U_a n⁻¹ = U_{ν(n)a}`; split case cited as ChevalleyGroups §3.3 | `SL₂`, `T` diagonal, `n = [[0,1],[−1,0]]` | `n x_α(u) n⁻¹ = [[1,0],[−u,1]] = x_{−α}(−u)`: `U_α ↦ U_{−α} = U_{s_α α}`; `N/T` of order 2 = `|W(A₁)|`; §3.3 has `n_α ↦ s_α` | agrees | none |
| RG2.5 dual group, conjugation equation cited as ChevalleyGroups §2.6 | `SL₂`, `t = diag(t,t⁻¹)` | `t x_α(u) t⁻¹ = x_α(t²u)`, exponent `⟨α,α^∨⟩ = 2`; §2.6 states `t x_α(u) t⁻¹ = x_α(α(t)u)` for every root (formerly cited under the torus section, which does not state it) | citation now exact | none |
| RG2.5 fibres cited as ChevalleyGroups §4.3 | `SL₂`, `G₂` | relative dimension `rank + |Φ|`: `1+2 = 3`, `2+12 = 14`; §4.3 states smooth, geometrically connected fibres of that dimension | agrees | none |
| RG2.3 ordered product over `Ψ_nd`, split case cited as ChevalleyGroups §3.2 | `SL₃`, `Φ⁺` of size 3, reduced | `Φ_nd = Φ`; `U(k) = ∏_{α>0} x_α(u_α)` uniquely, 3 coordinates = `dim U`; §3.2 states the unique ordered product | agrees | none |
| Tame ramification, cited as `TauCeti.IsTamelyRamified` | `e = 1`; `e = p` | definition at the pin: residue characteristic does not divide `e`; `e = 1` tame, `e = p` wild | the intended notion | none |
| RG2.0a Weil restriction against ModularCurves layer 0.6 | `k' = k`; `k' = k×k` | `Res = A'`; `Res = A'₁ ⊗ A'₂` (points `Hom(A'₁,R) × Hom(A'₂,R)`); §0.6 is "Hom-schemes and closed loci" and holds the affine Weil restriction | agrees | none |
| RG2.4 integral Iwasawa form against AdelicAlgebraicGroups Layer 3 | `GL₂`, `K = GL₂(O)`, `B` upper triangular | `GL₂(E) = K·B(E)` (column reduction), `K ∩ B(E) = B(O)`; Layer 3 §3.1 is "Rational parabolics and Iwasawa integration" | agrees | none |

The rows of the previous review for the untouched statements (§RG2.3.10, the Lang and Haar statements) stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.0 layer introduction; Downstream consumers | AdelicAlgebraicGroups Layers 0–1 | yes, at this head | yes: §§1.1–1.2 use the point topology and compact open integral points, by the Tau Ceti declarations `TauCeti.PointTopology.*` that realise RG2.0; §0.1 cites the analytic charts | consumer citation |
| RG2.0a layer introduction; Downstream consumers | AdelicAlgebraicGroups Layer 1 | yes | yes: §1.4 "Restriction of scalars and concrete groups" uses `TauCeti.Algebra.WeilRestriction.homEquiv` and `pointsMulEquiv`, the declarations that realise RG2.0a | consumer citation |
| RG2.4 *iwasawa* integral form; Downstream consumers | AdelicAlgebraicGroups Layer 3 | yes | yes: §3.1 cites RG2.3 *reductive-model*, *hyperspecial-vertices* and RG2.4 *iwasawa-parabolic-integral* | consumer citation |
| RG2.4 *kneser-tits-local*; Downstream consumers | AdelicAlgebraicGroups Layer 4 | yes | yes: §4.2 "Strong approximation and arithmetic closures" cites RG2.4 (*kneser-tits-local*) | consumer citation |
| Downstream consumers | AdelicAlgebraicGroups §2.4 | yes | yes: gauge forms; its *Needs:* cite RG2.0 *smooth-group-analytic-charts* | consumer citation |
| Downstream consumers | AdelicAlgebraicGroups §2.2 | yes | yes: parabolic modulus; cites RG2.4 *parabolic-adjoint-determinant* | consumer citation |
| RG2.0a representability | ModularCurves layer 0.6 | yes, on `main` | yes: Hom-schemes and Weil restriction over an affine base; its table maps the former "Layer 0F" to "Layer 0.6" | the untouched "layer 0F" resolves through that table |
| RG2.1 *steinberg* H¹ vanishing; RG2.3 quasi-tame groups; RG2.3 tame descent; RG2.3 Dependencies; contract "From TauCetiRoadmap.LocalFieldsRamification" | LocalFieldsRamification, *Exact supplier contracts* (*Finite extensions*, *Unramified extensions*, *Ramified extensions*, `TauCeti.IsTamelyRamified`) | yes, on `main` (completed roadmap) | yes: the three bullets exist under "From Tau Ceti" and list `TauCeti.maximalUnramifiedExtension`, `TauCeti.frobeniusAlgEquiv`, `TauCeti.IsTamelyRamified` | the predicate is listed in the bullet *Valuations and `e`, `f`*; the contract names it directly, so nothing is misdirected |
| RG2.1 *generating root datum* | ChevalleyGroups §3.3 | yes, on `main` | yes | split special case |
| RG2.3 ordered product | ChevalleyGroups §3.2 | yes | yes | split reduced case |
| RG2.5 *langlands-dual-group* | ChevalleyGroups §§2.4, 2.5, 2.6, 4.3 ("Generality" is its Convention 8) | yes | yes: root subgroups as closed immersions; the torus `T_D`; the pinning equation; smooth with geometrically connected fibres | semisimple special cases |
| RG2.1.2 | ChevalleyGroups §3.3 (The Weyl group); §C4 / Points | yes, on `main`: `### 3.3 The Weyl group`; `### 4.4 Points`, "C4" being Layer 4 by that README's table of former layer names | yes: §3.3 has `n_α ↦ s_α` and `N/T ≅ W` for the split group; §4.4 the root-plus-torus generation of the points | split special cases of *root-datum-in-a-group* and *rational-points-root-datum* |
| RG2.3.1 | ChevalleyGroups §3.2 (The unipotent radical and Borel subgroup); §C4 / The big cell and Generality | yes: `### 3.2`; `### 4.2 The big cell`; "Generality" is Convention 8 | yes: §3.2 states the unique ordered product over the positive roots; §4.2 the open cell over `ℤ`; Convention 8 the points over every ring | split reduced special cases |
| RG2.4.4 | ReductiveGroups layer 7; layers 4, 6–7; §§9B, 9B.3, 9B.9; Layer 9D | yes: Layer 4 (Jordan decomposition, diagonalizable groups, tori), Layer 6 (reductive and semisimple groups), Layer 7 with §7.3 (parabolics and Levi decompositions), §9B, §9B.3 (Pinned comparison), §9B.9, Layer 9D (classification, relative groups and forms) | yes: §7.3 gives `P = M ⋉ U`; §9B the Chevalley–Demazure construction; §9B.9 has the item on diagram automorphisms through §9B.3; Layer 9D the étale forms of a split model as torsors | citations untouched by the change |
| RG2.5.1 | ChevalleyGroups §2.4 (Root subgroups for every root), §2.5 (The torus), §2.6 (The pinning equation), §4.3 (Fibres) and Generality; §C3 / Centralizer and centre; §C4 / Points | yes: `### 2.4`, `### 2.5`, `### 2.6`, `### 4.3 Fibres`, Convention 8; `### 3.5 Centralizer and centre`, `### 4.4 Points` through the table of former layer names | yes: closed root subgroups; the torus `T_D`; `t x_α(u) t⁻¹ = x_α(α(t)u)` for every root; smooth, geometrically connected fibres | semisimple special cases; the conjugation equation is now cited at the section that states it |
| RG2.5.1 | ReductiveGroups layer 7; §§9B, 9B.1, 9B.2, 9B.3; Layer 9D | yes: Layer 7 (§7.2 Root datum and Weyl group), §9B, §9B.1 (Integral open cells), §9B.2 (Central quotients and realizations), §9B.3 (Pinned comparison), Layer 9D | yes: §9B constructs the split group over `ℤ` for each root datum, which is what the dual group and the reconciliation with ChevalleyGroups §4.3 use; §9B.3 the pinned isomorphism theorem; Layer 9D the automorphism sheaf with its inner/outer and pinned interfaces | the changed sentence cites §9B; the rest untouched |

- Source locators checked against the text: 4, for the sampled target "Generating root datum in an abstract group", the one seeded target a changed line falls in. Bruhat–Tits I (Numdam): 6.1.1 with (DR 1)–(DR 6) and "génératrice", printed p. 107 (BruhatTitsI lines 3967–3979); 6.1.2 (3), p. 108; 6.1.2 (10), the epimorphism `ν : N → W` with `n U_a n⁻¹ = U_{ν(n)a}`, p. 109 (lines 4035–4038); 6.1.11 (ii), `ν⁻¹(1) = T`, p. 115 (line 4269). The source supports the statement as written. The other 14 seeded targets lie in no changed passage.
- Library declarations opened at the pin: `TauCeti.IsTamelyRamified` (`TauCeti/NumberTheory/LocalField/RamificationIndex.lean`), defined as the residue characteristic not dividing the ramification index.
- Cross-roadmap citations resolved: 21 (table above); the consumer's citations of §RG2.3.10 in ShimuraVarietiesPartII §5.4 are still there.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and no error; the file is byte-identical to the one the previous review probed, so its `#check` and one-tactic results stand.
- Automatic checks: all passed; the note on the bare `import Mathlib` is no remark.
- Record: against the merge base the folder's change is still the one added heading (§RG2.3.10, after RG2.3.9 and before the layer's Examples) and the restated declarations; no layer or item is removed or retitled. The pull request's changes outside this folder all lie in the roadmap folders it names as its own.
- Pull request text: the sentences of the description that could be read say nothing this head contradicts; the lines changed since `4276caa` are `main`'s and need no statement in the description.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroupsPartIII, ReductiveGroups; nothing shared. The three ids that two open pull requests both add (in AlgebraicModuliForArithmeticGeometry, AutomorphicLFunctionsAndLocalFactors and SmoothRepresentationsOfLocalGroups) are not cited by this roadmap. The other open pull requests that touch this folder's README conflict with this one elsewhere or rewrite citation ids tree-wide; this head already carries the citation ids of `main`.

Source independence: 1 passage compared with 1 source (changed passages only: the *generating root datum* statement against Bruhat–Tits I 6.1.1–6.1.2), none shared; the changed lines themselves are cross-roadmap citations and carry no source prose; largest share of the change's locators Bruhat–Tits I, 4 of 4; contents not compared, as no layer is added, removed or reordered.

Research link: §RG2.3.10 gives the lattice that Kisin–Zhou (2021 preprint, §4.3.5) use to extend the Siegel map of integral models of abelian-type Shimura varieties at very special level; the layer's fixer and parahoric schemes are those of Bruhat–Tits (1984). Rests on the README's references and on Kisin–Zhou §4.3.5, read.

## Not verifiable

- The later part of the pull request's description (after its paragraph on CountingBundlesAndHallAlgebrasOfCurves) was not available in full, so its table row for this roadmap, which the previous review read and found correct, was not read again.

## Source issues

- none

## For the human reviewers

- none
