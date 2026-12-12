# Review of JackIntegralTransforms (pull request #5473 at e0fa238)

**Verdict:** accepted

**Summary.** An incremental re-review of the 122 lines changed since `28b2cd9`. The one finding of the previous review is repaired: §2.3 now defines the Dunkl transform on `L¹(ℝⁿ, ω_k dx)`, states its L¹ inversion theorem with hypotheses and locators, and gives a Gaussian-kernel proof route whose formulas I recomputed and found correct; no finding remains, so the folder is accepted. There are three small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The Gaussian route names no source for its inputs that is independent of inversion; Proposition 2.37 of the survey is that source

The route of the new inversion target cites the survey's Definition 4.12 and Lemma 4.13 for the reproduction identity and mass one, and rightly warns that Theorem 4.15 uses inversion. But the survey's own proof of Lemma 4.13(1) is one line that passes through the generalized translation (4.11), whose properties are stated there by appeal to the inversion theorem, part (2) is deferred to another paper, and the approximate identity `H_tF→F` has no named input at all; an implementer cannot tell from the text that the route closes without circularity.

It does. The survey's Proposition 2.37(2), printed p. 14 (proved there, pp. 14–15, from the Macdonald-type pairing formula), at arguments `ia`, `−ib` gives `∫E_k(x,ia)E_k(x,−ib)e^(−‖x‖²/2)ω_k dx = c_k e^(−(‖a‖²+‖b‖²)/2)E_k(a,b)`, which after `x=√(2t)·y` is the displayed reproduction identity; at `b=0` it gives mass one. Proposition 2.37(1) with `p` linear and `p=‖x‖²` gives mean `x` and `∫‖z−x‖²Γ_k(t,x,z)ω_k(z)dz = 2t(n+2γ)`, uniformly in x, which is the concentration the approximate identity needs (at n=1, k=0: variance 2t). Adding "Proposition 2.37, p. 14" beside Lemma 4.13, and the second-moment value as the input of the approximate identity, would make the route self-contained.

## C02 — "with the specified logarithms" on nonzero real coordinates refers to logarithms the README specifies only on the right half-plane

In the adapter paragraph of 2.3 the operator identity is stated "on nonzero real coordinates with the specified logarithms". The Conventions fix coordinate powers by right-half-plane logarithms only, so for a negative coordinate nothing is specified, and Brennecken–Rösler Theorem 3.3 itself (all `μ∈ℂ`, all real x with every `x_i≠0`) leaves the branch of `Δ(x)^(−μ)` unstated. The identity is linear in `Δ^(−μ)`, so it holds for any locally constant branch on each orthant; say that, or state it directly on `Re z_i>0` with the Conventions' power, which is all the adapter uses.

## C03 — The description speaks of the Post–Widder statement as "retained", though the roadmap on main has no §2.3

The description opens "Repair the existing type-A Jack/Dunkl–Laplace roadmap by specifying its missing weighted Dunkl L¹ inversion target" and says the Post–Widder endpoint and its moment product "are retained". Against main, the pull request adds the whole of §2.3 (the L¹ inversion target, vertical-line injectivity and inversion, and the pointwise Post–Widder theorem), changes the scope paragraph on the survey and the reference list, and changes only the module docstring of `Suggested.lean`. One sentence saying so ("adds §2.3 to the roadmap on main, with …") would describe the change; the sentence about addressing an earlier review describes a round, not the change.

## N01 — "qualify" and "qualification" are used as terms without a meaning a reader can recover, and the de Jeu entry has no locator

"Alternatively qualify the original de Jeu/Dunkl inversion proof", "requires its own primary-source proof qualification", and the reference entry "the exact primary proof locator requires qualification rather than being supplied by the survey statement" read as notes on the state of the text. "Alternatively, follow de Jeu's proof" and a plain reference entry (with the theorem number once someone has read the paper) say the same. "Rösler2020" in three places wants a space.

## N02 — A Check would pin the normalisation of the new transform

At n=1, k=0: `c_k=√(2π)`, `Γ_k(t,x,z)=(4πt)^(−1/2)e^(−(x−z)²/4t)`, and the inversion constant `c_k⁻²=1/(2π)`; a definition with `c_k⁻²` in the transform or `e^(−‖x‖²)` in `c_k` fails it.

## Previous findings

- R01 — repaired: "For `F∈L¹(Rⁿ,ω_k dx)`, define the actual full-kernel transform `F̂(y)=c_k⁻¹∫_Rⁿ F(x)E_k(−iy,x)ω_k(x)dx`" with the inversion statement, locators, a route, and the *Needs:* entry (C01 on the route's sources).
- C01 — repaired: "Definition 2.38 and Theorem 2.41(3) give §2.3's weighted L¹ inversion statement, whose proof is required there. Parts (1) and (2) … remain supplementary context".
- C02 — repaired: "SpecialFunctionsGamma §10.3 (Mehta's integral at c=k)".
- C03 — repaired: the identity `E_η(D)Δ(x)^(−μ)=(−1)^|η|[μ]_(η⁺)^k E_η(1/x)Δ(x)^(−μ)` is displayed with the adapter's hypotheses (C02 on its branch wording).
- N01 — repaired: the three sentences are gone; similar wording remains in two places (N01 above).
- N02 — repaired: the entries carry §2 p. 5, Theorem 3.6, Corollary 3.7, Theorem 7.1, Lemma 7.2; Rösler–Voit and de Jeu have entries.
- N03 — repaired: the module docstring names the three targets; the Acceptance paragraph names `TauCeti.integral_gammaMeasure_eq_smul_iteratedDeriv`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 transform `F̂` and inversion with `c_k⁻¹` each | general; n=1, k=0 | matches survey Def. 2.38 / Thm 2.41(3) (Roesler2002 lines 643–676) and Roesler2020 lines 202–221; n=1: `(2π)^(−1/2)` twice | as stated in sources |
| 2.3 `|E_k(iy,x)|≤1` | general | `E_k(x,iy)=∫e^(i⟨ξ,y⟩)dμ_x(ξ)`, `μ_x` a probability measure (§1.2) | bound 1 |
| 2.3 heat kernel normalisation `c_k⁻¹(2t)^(−γ−n/2)` | z=0; n=1, k=0 | `∫e^(−‖x‖²/4t)ω_k=(2t)^(γ+n/2)c_k`, so mass 1; `ω_k` homogeneous of degree `2γ=kn(n−1)`; n=1: `(4πt)^(−1/2)e^(−(x−z)²/4t)` | equals survey Def. 4.12 (line 1227) |
| 2.3 reproduction identity with `c_k⁻²` | n=1, k=0; general via Prop. 2.37(2) | right side `(2π)^(−1)√(π/t)e^(−(x−z)²/4t)`, left side `(4πt)^(−1/2)e^(−(x−z)²/4t)`; general: scaling `x=√(2t)y` of 2.37(2) at `ia,−ib` | equal; Lemma 4.13(1) (line 1232) |
| 2.3 `H_tF=c_k⁻¹∫e^(−t‖y‖²)F̂(y)E_k(iy,x)ω_k dy` | general | Fubini with `E_k(−iz,y)=E_k(−iy,z)`; `c_k⁻²·c_k=c_k⁻¹`; sup-error `≤c_k⁻¹∫(1−e^(−t‖y‖²))|F̂|ω_k→0` | correct; uniform convergence holds |
| 2.3 approximate identity | second moment | `Δ_k‖x‖²=2(n+2γ)`; mean x; `∫‖z−x‖²Γ_k ω_k dz=2t(n+2γ)`; n=1,k=0: 2t | provable without inversion (C01) |
| 2.3 continuity and injectivity remarks | `F̂=0` | zero is in L¹, inverse integral 0, so F=0 a.e.; two continuous functions equal `ω_k dx`-a.e. are equal since `ω_k>0` off a null closed set | true |
| 2.3 vertical-line formula `f₀` with `c_k²` | general | `F=e^(−sΣx_i)f·1_orthant`, `F̂(y)=L_kf(s·1+iy)/c_k`; inversion gives `e^(sΣx_i)c_k⁻²∫…` | agrees with target and Roesler2020 Thm 3.6 |
| 2.3 operator identity (BR Thm 3.3(1)) | n=1, η=m | `(d/dx)^m x^(−μ)=(−1)^m(μ)_m x^(−μ−m)` | equal; BrenneckenRoesler2022 line 494; source domain all real `x_i≠0` (C02) |
| 2.3 adapter from it | general | `E_η(−D)=(−1)^|η|E_η(D)`; signs cancel; `Γ_n(k;μ·1)[μ]_(η⁺)=Γ_n(k;η⁺+μ·1)` | Thm 3.5(1), line 590, hypotheses `Re μ>μ₀`, `Re z>0` |
| 2.3 n=1 comparison with the library | a=ν/ξ, k=ν | library: `∫f d(gammaMeasure (k+1) a)=(a^(k+1)(−1)^k/k!)•iteratedDeriv k F a`; README: `(−1)^ν(ν/ξ)^(ν+1)/Γ(ν+1)·(Lf)^(ν)(ν/ξ)` | same; premises `0≤a`, eventual `HasLaplace f z (F z)` as the README says |

The rows for the untouched statements stand as in the previous review, of `28b2cd9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SpecialFunctionsGamma §10.3 | yes, on main | yes | Mehta's integral for `Re c>−1/n`; at c=k>0 gives `c_k=(2π)^(n/2)d_n(k)` |

- Source locators checked against the text: 9 (survey Definition 2.38, Theorem 2.41(1)–(3), printed pp. 15–16; Definition 4.12, Lemma 4.13, Theorem 4.15 and its proof, printed pp. 27–28; Proposition 2.37, printed p. 14; Rösler 2020 §2, printed p. 5, with (2.2); Brennecken–Rösler Theorem 3.3(1), Theorem 3.5(1) and its proof).
- Library declarations opened at the pin: `TauCeti.integral_gammaMeasure_eq_smul_iteratedDeriv` in `TauCeti/Analysis/LaplaceTransform/PostWidder.lean` (name, namespace, binders `a`, `k` and premises as the README describes); `HasLaplace` in `TauCeti/Analysis/LaplaceTransform/Basic.lean`. No Dunkl object in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 1 (table above).
- Record of the roadmap: against the merge base the head removes eight lines, all commentary (the scope paragraph on the survey, four reference entries extended, one docstring line); no layer, item or id removed or retitled; no section tag touched; nothing changed outside the folder.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (a note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: three `sorry` warnings (lines 38, 43, 49), nothing else; only the module docstring changed, no declaration; no `set_option`, no sorry'd data.
- Pull request text: read against this head; C03.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, SpecialFunctionsGamma; nothing shared. Searched every roadmap on main and the open heads available for a Dunkl transform or kernel: the only other mention is a book title in MultivariateMomentProblemsAndPositivstellensatze. SpecialFunctionsGamma owns Mehta's integral, which 2.3 cites. The one other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 4 passages compared with 3 sources (the inversion target, the Gaussian route, the adapter paragraph, the scope sentence on the survey's Theorem 2.41), none shared beyond formulas; no layer added, removed or reordered, so the arrangement was not compared again (largest share BrenneckenRoesler2022).

Research link: 2.3 states the Cauchy-type inversion and injectivity of Rösler (2020, Theorem 3.6, Corollary 3.7) and the Post–Widder formula of Brennecken–Rösler (2022, Theorem 7.1) for the type-A Dunkl–Laplace transform, the analogue of Faraut–Gindikin's result on symmetric cones; 2.2 is Macdonald's Conjecture (C). Rests on the sources, which I read.

## Not verifiable

- de Jeu, *The Dunkl transform* (1993): not among the roadmap's recorded sources and not read; the README gives no locator in it and offers it only as an alternative to the stated route.
- Rösler–Voit 1998 (Lévy continuity, used only by the alternative route): not read; checked only as quoted in Brennecken–Rösler Lemma 7.2.
- The description's account of an independent review and of the hosted build: nothing in the repository records them; the elaboration was repeated here.

## Source issues

- **Gap** in Roesler2002 at Lemma 4.13(1)–(2), printed pp. 27–28: the source says part (1) is clear from generalized translations, whose properties it derives via the inversion theorem, and defers (2); it should derive both directly from Proposition 2.37(2); affects the proof.
- **Misprint** in BrenneckenRoesler2022 at proof of Theorem 7.1, printed p. 26 (coefficients `c_ν(η)`): the source says the ratio `[ν+μ₀+1]_(η⁺)/ν^|η|` is a product of Pochhammer symbols of `1+(1+k(n−j))/ν`; it should be `∏_j∏_(a<λ_j)(1+(1+k(n−j)+a)/ν)`; affects nothing.
- **Error** in BrenneckenRoesler2022 at proof of Theorem 7.1, printed p. 26 (after "This decays exponentially"): the source says its majorant holds for `ν ≥ ν(z)=max_i⌈‖z‖_∞ξ_i⌉`; it should be `ν > ν(z)` with the majorant at index `ν(z)+1`, since at an integer boundary the dominating integral diverges; affects the proof.

## For the human reviewers

- none
