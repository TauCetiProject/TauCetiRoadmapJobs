# Review of JackIntegralTransforms (pull request #5473 at 3067883)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `e0fa238`. The previous review had no finding; its three small corrections and two format notes are repaired, and the new text of §2.3 (the Gaussian route through the survey's Proposition 2.37, the moment and concentration formulas, the branch condition on `Δ^(−μ)`, and the n=1 normalisation) is correct on recomputation, so the folder is accepted. There are two small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The survey's "Macdonald-type" formula is (2.5), not Proposition 2.37(2), which is what the route applies at `ia`, `−ib`

In the Gaussian route of 2.3 (line 322) the text says "apply the proved Macdonald-type pairing identity at ia and −ib", and the reference entry (line 522) says Proposition 2.37 "proves the Macdonald-type pairing and reproduction formulas". A reader who looks for a Macdonald-type identity in the survey finds formula (2.5) of its §2.3 (Proposition 2.19), a statement about two polynomials with no arguments to set to `ia`, `−ib`; Proposition 2.37 proves the two reproducing formulas *from* (2.5) (Roesler2002 lines 610–639), and the identity evaluated at `ia`, `−ib` is 2.37(2). "Apply the reproducing formula 2.37(2) at ia and −ib" and "Proposition 2.37 proves, from the Macdonald-type formula (2.5), the reproducing formulas" would be accurate. No formula changes.

## C02 — The description mixes an account of the change with an account of one round

The first paragraph describes the change against main correctly (§2.3 added, scope and reference list updated, module docstring of `Suggested.lean` updated). The last line then says "Suggested.lean 不變", which holds only for the latest commit, and the second paragraph ("修正 review… 的 C01–C03／N01–N02") and "本輪只修改 README" narrate a round rather than the change. Against main the pull request changes four lines of the module docstring of `Suggested.lean` and no declaration; saying that once, and dropping the round narration, would leave a description that is true of the pull request as a whole.

## N01 — Two reference entries read as instructions, and de Jeu still has no locator

"its full argument must be read before using this alternative" (de Jeu) and "prove the primary theorem's complete hypotheses before using that alternative route" (Rösler–Voit; one proves a theorem, not its hypotheses) are notes to an implementer inside a bibliography. A plain entry ("alternative proof of the inversion theorem", with the theorem number once it is known) says what is needed.

## N02 — Two wordings in the new text invite a misreading

"then scale x=√(2t)y" (line 323) uses `x` for the integration variable of Proposition 2.37 while `x` is the first argument of `Γ_k(t,x,z)` two lines earlier; "substitute `u=√(2t)y` in the integral" avoids the clash. The normalisation control is stated "at n=1 and k=0" while 2.3 retains `k>0`; at n=1 the weight is 1 and `γ=0` for every k, so "at n=1 (where k does not enter)" keeps it inside the section's hypotheses.

## Previous findings

The previous report (of `e0fa238`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: "Derive the reproduction and mass-one inputs directly from survey Proposition 2.37(2), printed pp. 14–15 … For the moments use Proposition 2.37(1) with linear and quadratic polynomials" (naming slip: C01 above).
- C02 — repaired: "on the S_n-invariant domain where every x_i≠0, with logarithm branches compatible with coordinate permutations … an S_n-invariant locally constant branch multiplier preserves it".
- C03 — repaired: the description now opens by saying the pull request adds the whole of §2.3 to the roadmap on main (remaining round narration: C02 above).
- N01 — partly repaired: "qualify" is gone and "Rösler 2020" is spaced; the de Jeu and Rösler–Voit entries are still notes without a locator (N01 above).
- N02 — repaired: "At n=1 and k=0 prove `c_k=√(2π)`, `Γ_k(t,x,z)=(4πt)^(−1/2)exp(−(x−z)²/(4t))`, and `c_k⁻²=1/(2π)`".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 reproduction identity from Prop. 2.37(2) | general; n=1, k=0 | 2.37(2) at `ia,−ib`: `c_k e^(−(‖a‖²+‖b‖²)/2)E_k(a,b)`; `y=u/√(2t)`, `a=x/√(2t)`, `b=z/√(2t)` gives `c_k⁻¹(2t)^(−γ−n/2)e^(−(‖x‖²+‖z‖²)/4t)E_k(…)` | equals `Γ_k` |
| 2.3 mass one | b=0 | `c_k⁻¹e^(−‖x‖²/4t)·c_k e^(‖x‖²/4t)=1` | 1 |
| 2.3 first moment | p linear in 2.37(1) | `e^(−Δ_k/2)p=p`; `∫zΓ_kω_k=√(2t)·x/√(2t)=x` | x |
| 2.3 second moment `2t(n+2γ)` | p=‖u‖²; n=1,k=0 | `e^(−Δ_k/2)‖u‖²=‖u‖²−(n+2γ)`; `∫‖z‖²Γ=‖x‖²+2t(n+2γ)`; centred: `2t(n+2γ)`; n=1: 2t | as stated |
| 2.3 concentration bound | Chebyshev, `Γ_k≥0` | `∫_(‖z−x‖≥δ)Γ ≤ 2t(n+2γ)/δ²`, uniform in x | as stated |
| 2.3 L¹ contractivity and approximate identity | F in `C_c`, then density | Tonelli with `Γ(t,x,z)=Γ(t,z,x)` and mass 1: `‖H_tF‖₁≤‖F‖₁`; on enlarged support error `≤(ε+4‖g‖∞t(n+2γ)/δ²)·ω_k(K')`; outside `≤‖g‖∞ω_k(K)·2t(n+2γ)/δ²` | tends to 0; no use of inversion |
| 2.3 operator identity with branch multiplier | n=1, x<0; n=2 mixed signs, degree 1 | `(d/dx)^m|x|^(−μ)=(−1)^m(μ)_m|x|^(−μ)x^(−m)`; `D_i(cf)=cD_if` iff `c∘s_ij=c`; `D_1|x₁x₂|^(−μ)=−μ|x₁x₂|^(−μ)/x₁` | holds for `S_n`-invariant locally constant c; constant on each sign component of Δ is one |
| Normalization control | n=1, k=0 | `∫e^(−x²/2)=√(2π)`; `(2π)^(−1/2)(2t)^(−1/2)e^(−(x²+z²)/4t)e^(xz/2t)=(4πt)^(−1/2)e^(−(x−z)²/4t)`; variance 2t | as stated |

The rows for the untouched statements stand as in the previous review, of `e0fa238`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SpecialFunctionsGamma §10.3 | yes, on main | yes | Mehta's integral for `Re c>−1/n`; unchanged by this diff |

- Source locators checked against the text: 5 (Roesler2002 Proposition 2.37(1)–(2) and its proof, printed pp. 14–15, lines 610–639; formula (2.5), line 359; Definition 4.12 and Lemma 4.13 with its proof, printed pp. 27–28, lines 1226–1252; the translation paragraph using inversion, line 1217; Theorem 4.15, line 1266).
- Library declarations opened at the pin: none new; the diff touches no library claim.
- Cross-roadmap citations resolved: 1 (table above).
- Record of the roadmap: against the merge base no layer, item or id is removed or retitled; the diff since `e0fa238` adds one heading (`## Normalization control`) and removes none; nothing changed outside the folder.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (a note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: three `sorry` warnings (lines 38, 43, 49), nothing else; the file is unchanged since `e0fa238`; no `set_option`, no sorry'd data.
- Pull request text: title and description read against this head; C02.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, SpecialFunctionsGamma; nothing shared (SpecialFunctionsGamma owns Mehta's integral, which 2.3 cites). The one other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 4 passages compared with 1 source (the Proposition 2.37 route, the moment and density argument, the heat-kernel caveat, the reference entry, against Roesler2002), none shared beyond formulas; no layer added, removed or reordered, so the arrangement was not compared again (largest share BrenneckenRoesler2022).

Research link: 2.3 states the Cauchy-type inversion and injectivity of Rösler (2020, Theorem 3.6, Corollary 3.7) and the Post–Widder formula of Brennecken–Rösler (2022, Theorem 7.1) for the type-A Dunkl–Laplace transform, the analogue of Faraut–Gindikin's result on symmetric cones; 2.2 is Macdonald's Conjecture (C). Rests on the sources, which I read.

## Not verifiable

- de Jeu, *The Dunkl transform* (1993): not among the roadmap's recorded sources and not read; the README offers it only as an alternative to the stated route and gives no locator.
- Rösler–Voit 1998 (Lévy continuity, used only by the alternative route): not read.
- The description's account of an independent review and of the hosted build: nothing in the repository records them; the elaboration was repeated here.

## Source issues

- **Gap** in Roesler2002 at Lemma 4.13(1)–(2), printed pp. 27–28: the source says part (1) is clear from generalized translations, whose properties it derives via the inversion theorem, and defers (2); it should derive both directly from Proposition 2.37(2); affects the proof.
- **Misprint** in BrenneckenRoesler2022 at proof of Theorem 7.1, printed p. 26 (coefficients `c_ν(η)`): the source says the ratio `[ν+μ₀+1]_(η⁺)/ν^|η|` is a product of Pochhammer symbols of `1+(1+k(n−j))/ν`; it should be `∏_j∏_(a<λ_j)(1+(1+k(n−j)+a)/ν)`; affects nothing.
- **Error** in BrenneckenRoesler2022 at proof of Theorem 7.1, printed p. 26 (after "This decays exponentially"): the source says its majorant holds for `ν ≥ ν(z)=max_i⌈‖z‖_∞ξ_i⌉`; it should be `ν > ν(z)` with the majorant at index `ν(z)+1`, since at an integer boundary the dominating integral diverges; affects the proof.

## For the human reviewers

- none
