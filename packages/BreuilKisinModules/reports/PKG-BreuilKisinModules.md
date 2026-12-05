# PKG-BreuilKisinModules: report

The accepted design (`packages/BreuilKisinModules/design/README.md`, accepted by REV-DESIGN~4 with the
conditional gaps `bk-twist-frobenius-pole` and `breuil-ast-general-K`) is written out as
`packages/BreuilKisinModules/README.md`, with `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, as
FiniteFlatGroupsAndIntegralPadicHodgeTheory) and an updated `sources.toml`. `design/plan.json` is unchanged:
its `gaps` already declare the two slugs the README names, and both gaps still hold on content main
(788c7afa): FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15 still writes the Frobenius of `𝔖{1}` as
`x ↦ c_E Eφ(x)`, and PadicHodgeTheory §0.6 still opens "For finite `K/ℚ_p`".

Every target, Check and worked example of the design is kept (27 `**Checks.**` blocks before and after, 49
`###` sections before and after); the changes are listed below.

## Headline theorems

| Headline (README) | Lean | What it lacks at the pins |
|---|---|---|
| 1.2: a `G_∞`-stable lattice in a semistable `V` with weights in `[−a, b]` has a Breuil–Kisin module with zero order `≤ a`, pole order `≤ b`, both optimal | not statable | semistable representations (`B_st`, `D_st`, the predicate; PadicPeriodRings §4), Hodge–Tate weights, the `G_∞`-action on `W(C♭)` needed for the étale realisation |
| 2.1: recognition of `𝔐_ι(T)` inside `W(C♭) ⊗ T` | not statable | the `G_∞`-action on `W(C♭)` from the Galois action on the completed algebraic closure and its tilt; the map `W(k)⟦u⟧ → A_inf`, `u ↦ [π♭]` (no `(p, [π♭])`-adic topology on Mathlib's `WittVector` to evaluate the series); the étale realisation |
| 2.2: de Rham description of `M₁(T)` for crystalline `T` | not statable | crystalline predicate (`B_cris`), Galois action on `BDeRham`, `D_dR(V)`, plus the carriers of 2.1 |
| 5.4 with 5.5: `(φ, Ĝ)`-classification and crystalline criterion | not statable | semistable predicate, δ-rings and prismatic envelopes (`A^{(2)}`, `A^{(2)}_st`), `G_K`-action on `A_inf` |
| 6.2: Liu's independence of the uniformiser | not statable | semistable lattices, `A_cris`, `B⁺_cris`, `G_K`-action on `A_inf` |
| 7.3: log prismatic classification | not statable | log prisms, the absolute log prismatic site of `𝒪_K`, crystals on it, semistable predicate |

`Suggested.lean` therefore states nothing. Its module docstring names the six headlines and what each
lacks, as the README on main for AdmissiblePairsAndPadicHodgeStructures does in the same situation. I
checked the pins directly. Mathlib has `PreTilt`, `Tilt`, `WittVector.fontaineTheta`, `BDeRhamPlus` and
`BDeRham`, but no topology or Galois action on them. The pinned Tau Ceti has no prism, δ-ring,
`A_cris`/`B_st`, crystalline or semistable predicate, Breuil–Kisin module or Galois action on a tilt: I
grepped `TauCeti/` for `Prism`, `DeltaRing`, `Kisin`, `Breuil`, `Acris`, `crystalline`, and for `PreTilt`
next to `AlgEquiv`/`MulAction`.

Making 2.1 statable would take more than a few simple definitions. It would need the Galois action on
`UniformSpace.Completion` of the algebraic closure, then on `𝒪_C`, `ModP`, `PreTilt`, `Tilt` and
`WittVector`, each with proofs. It would also need `G_∞` as a stabiliser, an evaluation map for power
series into `A_inf`, a structure for Breuil–Kisin modules with localised Frobenius, and the semilinear
tensor Frobenius. That is a long ad hoc encoding of carriers owned by PadicPeriodRings §1, by
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 and by PrismaticCohomologyPartIII §7.4. AInfCohomology's
`Suggested.lean` on main makes the same call for its realisation functor. The supporting algebraic
statements are README targets, not headlines: Breuil's recovery theorem (3.1) and the ring statements of
Layer 4.

## What the README could not support

Nothing of the design was dropped for lack of support. The two declared gaps stay as conditions.

## Notions moved down from later roadmaps

None. Every supplier is on content main: FiniteFlatGroupsAndIntegralPadicHodgeTheory, PrismaticCohomology,
PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, AInfCohomology,
PadicPeriodRings, PadicHodgeTheory and PadicLocalLanglandsForGL2Qp. The consumers named under *Downstream
consumers* are not suppliers.

## Duplication removals and kept variants

- **Removed as a target: the full faithfulness of `𝔐 ↦ T(𝔐)` on Breuil–Kisin modules (design 1.1).**
  PrismaticCohomologyPartIII §7.23 (2)–(3) states that `Vect^φ(𝔖) → Vect^φ(𝒪_ℰ)` is fully faithful on all
  Breuil–Kisin modules, poles allowed, and that the target is equivalent to `G_{K∞}`-lattices. §7.25 (1)–(2)
  identifies this with Fontaine's covariant functor through `ι_K = ι₀`, and shows that Hom groups do not
  change when a module is made effective. The design asked to prove the composite, which is a second plan
  of the same statement.
  - 1.1 now defines `T(𝔐)`, finite `E`-height and `𝔐(T)` through those statements and proves only its API.
  - The deferral is listed in *Scope and ownership* (*Stated by other roadmaps and used above*). The exact
    content assumed is written under *Exact supplier contracts → From PrismaticCohomologyPartIII*.
- **Kept variant: 1.2 (b).** It is FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.13 (b), stated there
  contravariantly for `T^∨`, read through `V_𝔖(𝔐) = T(𝔐)^∨`. It stays because the proof route of 1.2
  starts from it. The README now says this in one clause, and *Scope* records it.
- **Kept, distinguished: 2.1 against §R07.4.12 (1).** §R07.4.12 (1) is uniqueness of an effective lattice
  inside an étale `φ`-module. 2.1 recognises the module inside `W(C♭) ⊗ T`: it adds the Galois condition
  (i) and allows poles. *Scope* says so.
- **Kept, extended: 1.2 (a) and 1.3 against §R07.4.16.** They extend the crystalline functor and its
  `A_inf[1/μ]` comparison to semistable lattices. *Scope* says so.
- **References pruned.** These locators were listed under *References* but cited nowhere in the body:
  - BMS Example 4.2, Proposition 4.3, Theorem 4.28, Corollary 4.33;
  - Bhatt–Scholze Theorem 5.6, Theorem 7.9, Remark 7.12.

  These Du–Liu locators were cited in the body but missing from *References*, and are now added:
  Remarks 2.2.4, 2.4.2, Example 5.0.9, Theorem 1.1.3.
- **No Mathlib or Tau Ceti duplicate.** At the pins I searched by object (prisms, δ-rings, period rings
  with Galois action, Kisin and Breuil modules); none of the roadmap's objects exists there.

Ownership against open work:

- The 46 open pull requests the brief lists and all 322 open heads were searched with
  `roadmaps grep`, together with main, for Breuil–Kisin, Kisin module, `(φ, Ĝ)`, `A^{(2)}_st`, log
  prismatic F-crystal, Liu's compatibility or independence of the uniformiser, strongly divisible
  modules, `R_{K₀}`/`R̂`, and `S_{K₀}`/Breuil modules.
- The only open hits are in RationalAnalyticPrismatization. That roadmap is about analytic prismatization
  and Breuil–Kisin twists of Gelfand stacks, which is a different object.
- CrystallineRepresentationsAndKisinModules, which the overlap list gives as #3533, is on main as
  `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules`. Its *Not owned here* says that it
  compares `N(L)` with no Breuil–Kisin module (its §7.6 says the same), so nothing is owned twice. The
  README names it only under *Downstream consumers*. The sections cited there (§§5.6, 5.8, 5.9, 7.6, and
  SelmerBoundsForAnticyclotomicTwists §3.3a, which defines the localised value-field module) exist on
  main.
- No board package carries `(φ, Ĝ)` or `A^{(2)}_st`.
- No declaration of `Suggested.lean` takes the name of another roadmap's declaration: it has none.

## Review notes applied (REV-DESIGN~4)

- **C01 (7.1).** After the definition, the README now says: Du–Liu, Definition 5.0.17, defines the
  effective crystals of height `≤ h`; the general notion is the logarithmic form of PrismaticCohomologyPartIII
  §7.5; the two agree after twisting by `O_Δ{−b}`, because the Breuil–Kisin log prism covers the final
  object (4.6 (c)) and effectivity descends along covers.
- **N01 (`χ`).** *Conventions* now introduces `χ = χ_cyc` with `g(ε) = ε^{χ(g)}`, `g(μ) = [ε]^{χ(g)} − 1`
  and `g(t) = χ(g)t`. It also gives `ε(g) = ε^{c(g)}` and the cocycle law `c(gh) = c(g) + χ(g)c(h)`, with
  `c` vanishing exactly on `G_∞`.
- **"For the human reviewers".** The scope questions (Gao's `G_K`-modules and Gee's theorem left out; the
  gap form of the `𝔖{1}` sign) are untouched. The exclusions now stand under *Outside this roadmap*, each
  with its reason and, for the six works on relative and imperfect bases, the locator. I read each of
  those six locators in the cached texts:
  - BrinonTrihan2008 line 564;
  - Kim2015 line 1576;
  - GaoImperfect line 890;
  - LiuMoon2020 line 42;
  - DuLiuMoonShimizu2024 line 88;
  - CaisLiu2016 line 82.

## Other corrections

- **Overview.**
  - Shortened to 475 words. The layer guide moved to `## How to read the build`, which the brief allows
    for a long guide.
  - The `(φ, Ĝ)`-module headline now names the two normalising axioms (fixed by `H_K`, trivial modulo
    `I₊`) and the element `τ`.
  - The crystalline recognition headline now says `T` is `G_K`-stable and that it is the
    Frobenius-twisted copy (`M₁`) whose span is described. This is what 2.2 (a) states.
- **Two Checks of 2.1 were false for `T = 0`**, and now assume `T ≠ 0`.
  - The `u^k𝔐` Check: for `T = 0`, `A_inf·N = A_inf·𝔐_ι(T)` holds.
  - The `𝔐 + v𝔐` Check: for `T = 0`, `N` has the right rank.
  - The `u^k` Check also spoke of "the cokernel" of a module whose Frobenius may have poles. Its argument
    is now: `E^m N ⊆ 𝔖·φ(N)` gives `E^{m+b}𝔐 ⊆ u^{(p−1)k}𝔐`, which is impossible because `E(0) ≠ 0`.
- **1.1 API.** "Sends injective maps with torsion-free cokernel to injective maps" had a hypothesis it
  does not need. It now reads "sends injective maps to injective maps". It also says the functor is not
  exact, because on crystalline lattices it is the functor of §R07.4.16.
- **Supplier contracts.**
  - Mathlib: added `WittVector.teichmuller` and `WittVector.frobenius`, and said that Mathlib's
    `BDeRhamPlus`/`BDeRham` carry no topology or Galois action.
  - PrismaticCohomologyPartIII: §§7.23 and 7.25 are now spelled out as what is assumed.
  - The two gap lines read `What <Supplier> must provide (gap:<slug>): <needs>`.
- **Format.** Four code spans that wrapped across a line break made the gate's `tex` scanner fire; they
  are rewrapped. One more such span, which the scanner did not flag, is rewrapped too.

## Adversarial pass

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| *Conventions*, twist `𝔖{1}` | `ℤ_p(±1)` | `φ(μ) = [ε]^p − 1 = μ·Σ_{j<p}[ε]^j = μξ̃`; `φ(μ^{−1} ⊗ ε) = ξ̃^{−1}(μ^{−1} ⊗ ε)`; `θ̃(ι₁(E)) = θ(ι₀(E)) = E(π) = 0`; `ι₀(E) ≡ [π♭]^e·unit mod p` has the valuation of `p`, so it generates `ker θ` | pole order 1 for `𝔖{1}`, zero order 1 for `𝔖{−1}` | none |
| *Conventions*, monodromy | `u ↦ [π♭](1+X)^{−1}` | `N(u) = [π♭]·(−(1+X)^{−2})(1+X) = −u`; `N(log(1+X)) = 1`; PadicHodgeTheory §0.6: `N_abs = −N_π/e`, `N_abs(u_π) = −1/e`, so `N = N_π = −e·N_abs` | consistent with §0.6 on main | none |
| *Conventions*, `χ` and `c` (N01) | `g, h ∈ G_K`; `g ∈ G_∞` | `gh(π♭) = g(ε(h))g(π♭) = ε(h)^{χ(g)}ε(g)π♭`, so `c(gh) = c(g) + χ(g)c(h)`; `c(g) = 0` iff `g` fixes every `π_n` | true | added |
| 1.1, finite `E`-height with poles | `ℤ_p(1)`; pole order `b` | `T(𝔐 ⊗ 𝔖{−b})`: Frobenius times `(c^{−1}E)^b`, effective; `𝔐(ℤ_p(1)) = 𝔖{1}` not effective | true; matches Gao Definition 1.1.15 (Gao2023 line 216) | full faithfulness cited, not restated |
| 1.1 API | `T(𝔖) = W(C♭)^{φ=1}`; duals | `C♭` a field, so `x^p = x` has `p` roots and `W(C♭)^{φ=1} = ℤ_p`; `T(𝔐^∨) = Hom(W(C♭) ⊗ 𝔐, W(C♭))^{φ=1} = T(𝔐)^∨` | true | torsion-free-cokernel hypothesis dropped |
| 1.1 Check `u𝔖` | `p = 2, 3` | cokernel `u𝔖/u^p𝔖 ≅ 𝔖/u^{p−1}`; `u ∤ E^m` since `E(0) = p·unit ≠ 0` | true | none |
| 1.1 Check unramified | `φ(e) = ae`, `a ∈ W^×` | `T = {x : φ(x) = a^{−1}x}` solved in `W(k̄)^×` (Lang); Galois acts through `Gal(k̄/k)`; `φ(𝔐) = 𝔐`, orders `0, 0` | true | none |
| 1.2 bounds (headline) | weights `{1, 2}`; `{1, −1}`; rank 0 | `{1, 2}`: `V(−2)^∨` jumps `{0, 1}`, `𝔑` height `≤ 1`, `φ(𝔐) = E^{−2}φ(𝔑) ⊇ E^{−1}𝔑 ⊇ 𝔐` (zero order 0), `φ(𝔑) ⊄ E𝔑` (pole order exactly 2 = `w_max`); `{1, −1}`: orders `(1, 1)`; rank 0: `(0, 0)` | true | none |
| 1.2 optimality | weight `−a` present | `V(−b)^∨` has jump `a + b`, `h_{a+b} ≥ 1`, so `E^{a+b−1}` does not kill `coker`; `E^{a′}𝔐 ⊆ φ(𝔐) ⟺ E^{a′+b}𝔑 ⊆ φ(𝔑) ⟺ a′ ≥ a` | true | none |
| 1.2 (b) | weights `[−h, 0]` | `= §R07.4.13 (b)` for `T^∨` through `V_𝔖 = T(·)^∨` (PCIII §7.25 (2)) | true | marked as kept variant |
| 1.2 Check `T_π` | Kummer class of `π` | `c|_{G_∞} = 0`, so split over `G_∞`; `π ∉ K^{×p}`, so non-split over `G_K`; module `𝔖{1} ⊕ 𝔖` | true | none |
| 1.3 (b), (c) | `ℤ_p(−1)`, `h = 1, 2`; `ℤ_p(1)`; `ℤ_p` | `M₀(ℤ_p(−1)) = φ^{−1}(μ)(A_inf ⊗ T)`: `φ^{−1}(μ)^2 ⊆ φ^{−1}(μ) ⊆ 1`; `M₀(ℤ_p(1))[1/φ^{−1}(μ)] = (A_inf ⊗ T)[1/φ^{−1}(μ)]`; `M₁/M₀` ratio `ξ`, a non-unit | true | none |
| 1.4 | `ℤ_p(1)` | Gao `HT(χ) = −1`: `χ^{−1}` has Gao weight 1, covariant module `𝔖{−1}`, effective height 1 | dictionary true | none |
| 2.1 (a)/(b) route | `ι₀`, `ι₁` | `W(C♭) ⊗ N → W(C♭) ⊗ T` surjective between free rank `d`, hence iso; `𝒪_ℰ ∩ A_inf = 𝔖` since `k((π♭)) ∩ 𝒪_C♭ = k⟦π♭⟧`; det in `𝔖 ∩ A_inf^× = 𝔖^×` since `𝔖 → A_inf` is local | true | none |
| 2.1 Check `u^k𝔐` | `T ≠ 0`; `T = 0` | `T ≠ 0`: `E^m u^k𝔐 ⊆ u^{pk}E^{−b}𝔐 ⇒ u^{(p−1)k} ∣ E^{m+b}`, false at `u = 0`; `T = 0`: `N = 0 = 𝔐`, hypothesis of (a) holds | false for `T = 0` | `T ≠ 0` added; argument rewritten |
| 2.1 Check rank | `T ≠ 0`; `v = [π♭]^{1/p}` | `X^p − u` Eisenstein at `u`, so `1, v` independent over `Frac 𝔖`; `N` free of rank `2d`; for `T = 0`, rank `0 = d` | needs `T ≠ 0` | `T ≠ 0` added |
| 2.1 Check (ii) | `N = 𝔖(1 + [π♭]^{1/p})` | `φ(1 + [π♭]^{1/p}) = 1 + [π♭]`; quotient in `ι₀(𝔖[1/E])` would put `[π♭]^{1/p}` in `Frac ι₀(𝔖)` | true | none |
| 2.1 Check (i) | `k` finite, `a ∈ ℤ_p^×` non-torsion | `φ^f(x) = a^f x ≠ x`; `ι₀(𝔖) ∩ W(k̄) = W(k)` by reducing mod `p` (`π♭`-adic valuation) | true | none |
| 2.2 (a) (headline) | `ℤ_p(1)`: `μ^{−1}`, `(μφ^{−1}(μ))^{−1}`; `ℤ_p` | `θ(φ^j(ξ)) = p` for `j ≥ 1`, `θ(φ^{−1}(μ)) = ζ_p − 1 ≠ 0`; `v_ξ(φ^n(μ)) = 1`; `v_ξ(μφ^{−1}(μ)) = 1` at `n = 0`, `v_ξ(φ(μ)μ) = 2` at `n = 1`; `ℤ_p`: set is `A_inf` by AI.0.2 | true | none |
| 2.2 (c) | `ℤ_p(−1)` | `Ξ = ξ(T ⊗ B⁺_dR)`; `φ^{−1}(μ)` a unit of `B⁺_dR`, so not in `Ξ` at `n = 0`; `μ ∈ ξB⁺_dR` at `n = 1` | true | none |
| 3.1 recursion | jump at 0; jump at 1 | `Fil^{i+1}S_{K₀} = {s : s(π) = 0, N(s) ∈ Fil^i}` since `N = −u d/du`, `u(π) ≠ 0`; jump at 1: `Fil¹ = 𝒟`, `Fil² = Fil¹S·e` | true | none |
| 3.1 Check, constant filtration | `𝒟 = S_{K₀}`, `Fil^i = 𝒟` | axioms hold, `det φ = 1`; `f_π(Fil^i) = K` for all `i` | excluded by the essential-image condition | none |
| 3.2 (c) Checks | `ℤ_p(−1)`, `h = 2`; `ℤ_p ⊕ ℤ_p(−1)`, `h = 1` | `B = cE`, `y = s/(cE) ∈ E^{−2}Fil² ⟺ s ∈ Fil¹`; `f = Σ p^{⌊m/2⌋}γ_{p^m}(E) ∈ Fil¹S`, `E·Σb′_jγ_j = Σ(j+1)b′_jγ_{j+1}` forces `b′_{p^m−1} = p^{⌊m/2⌋−m}`, unbounded denominators (also `p = 2`) | `α` not a basis of `Fil¹`; criterion true | none |
| 3.3 sign | `N²y = 0` | `s(y) = y − ℓN(y)`, `N(s(y)) = 0`; `g(s(y)) = s(y) − log[ε(g)]N(y)` = term `i = 1` of (a); with `N_abs`: `s(y) + e·log[ε(g)]N_abs(y)` | true | none |
| 4.1 (a), Check | `c = φ(E)/p` | `c = δ(E) + p^{p−1}(E/p)^p`, `δ(E)` a unit; `O_max/p = k⟦u⟧[x]/(u^e)`, `c − x^p ≢ 0` | unit; not a Frobenius lift | none |
| 4.2 Checks | `φ(w)`; diagonal | `((1+𝔶)^p − 1)/(pc) = c^{−1}Σ_{i<p}((p choose i)/p)𝔶^i + c^{−1}E^pw^p/p`; `𝔶, w ↦ 0`, `x ↦ u` respects `Ew = 𝔶`, `φ(𝔶)` and `δ(u) = 0` | true | none |
| 4.3 (d), Check | `g(E)/E`; `ι_A(z)` | Taylor `E(uq) = Σ E^{(i)}(u)u^i(q−1)^i/i!`; `(q−1)/E = w·((1+μ)^c − 1)/μ`; `ι_A(z) = [π♭]μ/ι₀(E) = ι_st(xw)`; `ε ∈ k((π♭))` would put all `ζ_{pⁿ}` in `K_∞` | true | rewrapped only |
| 4.4 Checks | `p = 2, 3`; `μ = exp(t) − 1` | `t^n/n! = t^{{n}}·p^{q}q!/n!` with `n = (p−1)q + r`; valuation `(q − s(q) + s(n) − r)/(p−1)` (`s` = base-`p` digit sum) is `≥ 0` because `s(n) ≡ n ≡ r mod p − 1` and `0 ≤ r < p − 1`, and `→ ∞` with `q`; `p = 3`: `n = 1` gives `0`, `n = 2` gives `1`; `p = 2`: `t^n/n! = 2^n t^{{n}}` | true | none |
| 4.7 Check | `M₂` | `(m, n)`, `m + n = s ≥ 0`: `s(1,0) + n(−1,1)` for `n ≥ 0`, `s(1,0) + (−n)(1,−1)` for `n < 0`; `(1,−1) ↦ x/(x(1+𝔶)) = (1+𝔶)^{−1}` | true | none |
| 5.1 Check axiom (3) | `K = ℚ_p(ζ_p)`, `π = ζ_p − 1` | `μ_p ⊂ K`: `K₁ = K(π^{1/p})` Kummer, Galois, `⊂ K_∞`; `H_K` fixes `T`; `Gal(K₁/K)` acts nontrivially on `W(k) ⊗ T`; `K₁/K` totally ramified | (3) fails; `T[1/p]` not semistable | none |
| 5.2 Check `ℤ_p(−1)` | `g ∈ G_∞` | `g(𝔱 ⊗ ε^∨) = χ(g)^{−1}g(𝔱) ⊗ ε^∨`; fixed, so `g(𝔱) = χ(g)𝔱` | true | none |
| 5.3 sign | `D̄ = K₀e₀ ⊕ K₀e₁` | `exp(−tN)`: `τ(e₁ + ℓe₀) = e₁ − te₀ + (ℓ + t)e₀ = e₁ + ℓe₀`; `exp(tN)`: `e₁ + (ℓ + 2t)e₀` | sign as stated | none |
| 5.4 Check | `T_π` vs `ℤ_p(1) ⊕ ℤ_p` | `χ|_{G_∞}` nontrivial (`K_∞ ∩ K(μ_{p^∞})` finite over `K`), so both `Hom_{G_∞}` vanish | true | none |
| 5.5 (headline) Check | `T_π(−1)` | `(τ − 1)s(y₁) = γ_1(−t)s(y₀) + γ_2(−t)s(N²y₁) = −t·s(y₀) ≠ 0` | true | none |
| 6.1 Checks | roots only; `π = [ν̄]π′`; `ℚ_p`, `π = p(1+p)`, `p` odd | `ν = ε^{−a}`, `log[ν] = −at`; `π_n^p = [ν̄^{1/p^{n−1}}]π′_{n−1}`, `[π♭] = [ν̄][π′♭] ∈ S_{π′}`; `θ` gives `1 + p = [ν̄]`, not a root of unity; `H¹((ℤ/p^m)^×, μ_p) = 0` by Hochschild–Serre (`Δ = 𝔽_p^×` acts on `μ_p` faithfully, `p − 1 ≥ 2`) | true | none |
| 6.2 (headline) Check | `ℤ_p(1)` | both sides `μ^{−1}(A_inf ⊗ ℤ_p(1))`, independent of `π` | true | none |
| 6.3 Checks | `ℤ_p`, `ℤ_p(−1)` | `t ⊗ ε^∨` invariant (`χ·χ^{−1}`), in `Fil¹` not `Fil²`: jump `1 = −weight` | true | none |
| 7.1 (C01) | `O_Δ{1}`; pole order `b` | value `𝔖{1}`; `E^bφ(φ*𝔐) ⊆ 𝔐` at the cover descends: for `A → C` `(p, I)`-completely faithfully flat, `A/dⁿ → C/dⁿ` injective (derived Nakayama), so `a ∈ A[1/I]` integral in `C` is integral in `A` | true | clause added |
| 7.2 Check | diagonal of `A^{(3)}_st` | cocycle `p₁₃*f = p₂₃*f ∘ p₁₂*f` pulled back gives `f_Δ = f_Δ²`, `f_Δ` invertible | `f_Δ = id` | none |
| 7.3 (headline) Checks | `T_π`; ramified finite character | semistable, not crystalline, so not a pullback (PCIII §7.22); finite image and semistable forces unramified | true | none |

Context and generality: `Suggested.lean` states nothing, so there is no `variable` context to audit and no
Lean generality to compare. The README keeps one generality throughout: `K` complete discretely valued of
characteristic `0` with perfect residue field, every `p`, every weight. Its special cases (`p` odd, `K = ℚ_p`,
finite `k`) occur only in Checks, which say so.

## Elaboration

- `lake env lean` on `Suggested.lean`, run in the content checkout: exit 0, 8.3 s. **0 `sorry`
  warnings, and no other message** (empty output). The file has no declarations.
- `#check @`: `Suggested.lean` declares nothing, so there were no declaration types to compare. I did
  run a scratch file pinning the library names the README cites; all exist at the pin with the
  expected types: `PreTilt`, `WittVector.fontaineTheta`, `WittVector.teichmuller`, `WittVector.frobenius`,
  `BDeRhamPlus`, `BDeRham`, `PowerSeries`, `WittVector`, `Polynomial.IsEisensteinAt`, `Tilt`.
- The gate's own scanner (`scan_folder` plus `gap_reference_problems`, run with the tool's Python):
  everything 0, `OK`, after the four `tex` hits were rewrapped.

## Dependency check

```
depcheck: 52 roadmaps, 238 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line: BreuilKisinModules sits at line 145 of the merge order, and all
nine suppliers are on content main.

`roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name found nowhere. It did
not check names outside TauCetiRoadmap on this host, so I checked the Mathlib names by hand (above). Every
cross-roadmap section the README cites was resolved on content main (788c7afa) by its heading:

- FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.12, R07.4.13, R07.4.15, R07.4.16 (read in full);
- PrismaticCohomologyPartIII §§7.4–7.6, 7.12, 7.14, 7.23, 7.24, 7.25 (read);
- PrismaticCohomologyPartIV §8.20 (read), §§8.73–8.74 (headings);
- AInfCohomology §AI.2.3 (read);
- PadicHodgeTheory §0.6 (read);
- PadicPeriodRings §§1–4 (headings).

## Sources

No new text was fetched, and there is no `needs-references.toml`. `sources check` reports `0 problem(s)`.
Manifest edits:

- Gao2023: locator `Theorem 7.1.7` → `Definition 1.1.15` (the former is cited nowhere).
- BhattScholze2023: locator `Theorem 7.9` → `Theorem 7.2` (the former is no longer cited).
- Liu2007 (uncertified, settled): locator `Theorem 3.2.2` → `Lemma 7.1.2`, the lemma actually cited.
  The version note now says it is cited through Liu2010: Remark 2.2.2 at Liu2010 line 216, and §3.1 at
  lines 390–394.
- `cited_for` aligned with the sections that cite each work: Conventions for Liu2010, Gao2023 and
  DuLiu2026; 3.3 for Liu2010; 3.1 and Scope for Liu2018.

## Notes for the maintainer

- The disk had 16 GB free during this run. `Suggested.lean` imports only Mathlib, so the 20 GB threshold
  of the targeted Tau Ceti build does not apply.
- No text read during the job asked for any action: the reviews, the roadmaps and the sources were read
  as data only.
