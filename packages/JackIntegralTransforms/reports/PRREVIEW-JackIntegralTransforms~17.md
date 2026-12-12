# Review of JackIntegralTransforms (pull request #5473 at 3ec5a78)

**Verdict:** accepted

**Summary.** An incremental re-review of the 19 README lines changed since `3067883`. The previous review had no finding; its two small corrections and two format notes are repaired, and the reworded passages (the Gaussian route through the survey's Proposition 2.37, the reference entry separating formula (2.5) from the reproducing formulas, the n=1 normalisation) agree with the source at the stated locators and with the recomputed values, so the folder is accepted. There is one format note, not blocking, and nothing is left for a human to decide.

## N01 — The description still carries two clauses about a single round

"這次來源文字修訂只改 README；相對目前 head 的 Suggested.lean 不再修改" and, in the last paragraph, "本次 source delta 只有 README" describe one round of edits, not the pull request. They no longer contradict the account of the whole change (four lines of the module docstring of `Suggested.lean`, no declaration), so nothing misleads; dropping them would leave only text that is true of the pull request as a whole.

## Previous findings

The previous report (of `3067883`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: "apply its reproducing formula at ia and −ib"; the reference entry now reads "Proposition 2.19 and the Macdonald-type formula (2.5), pp. 8–9, supply the polynomial pairing identity. From (2.5), Proposition 2.37, pp. 14–15, proves the reproducing formulas".
- C02 — repaired: the description states once that against main only the module docstring of `Suggested.lean` changes (one line removed, three added) and no declaration; two clauses of round narration remain (N01 above).
- N01 — repaired: "M. de Jeu, *The Dunkl transform*, Invent. Math. 113 (1993), 147–162, alternative proof of Dunkl inversion"; the Rösler–Voit entry likewise ends at its provenance. Neither carries a theorem number; both are alternatives only.
- N02 — repaired: "then substitute u=√(2t)y in the integral" and "At n=1 (where k does not enter) prove `c_k=√(2π)`".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 reproduction identity via Prop. 2.37(2), as reworded | general; substitution `u=√(2t)y` | `ω_k(y)dy=(2t)^(−γ−n/2)ω_k(u)du`, `exp(−t‖y‖²)=exp(−‖u‖²/2)`; 2.37(2) at `ix/√(2t)`, `−iz/√(2t)`: `c_k e^(−(‖x‖²+‖z‖²)/4t)E_k(x/√(2t),z/√(2t))`; times `c_k⁻²` | equals `Γ_k(t,x,z)` |
| 2.3 mass one from part (2) | second argument 0 | `c_k⁻¹e^(−‖x‖²/4t)·c_k e^(‖x‖²/4t)` | 1 |
| 2.3 first moment from part (1) | p linear | `e^(−Δ_k/2)p=p`; `c_k⁻¹e^(−‖x‖²/4t)√(2t)·c_k e^(‖x‖²/4t)x/√(2t)` | x |
| 2.3 second moment from part (1) | `p=‖u‖²`; n=1 | `e^(−Δ_k/2)‖u‖²=‖u‖²−(n+2γ)`; centred moment `2t(n+2γ)`; n=1: γ=0, value 2t | as stated |
| Normalization control at n=1 | any k | weight is 1, γ=0: `c_k=∫e^(−x²/2)dx=√(2π)`; `(2π)^(−1/2)(2t)^(−1/2)e^(−(x²+z²)/4t)e^(xz/2t)=(4πt)^(−1/2)e^(−(x−z)²/4t)`; `c_k⁻²=1/(2π)` | as stated, independent of k |
| Reference entry: (2.5) is a pairing of two polynomials, 2.37 derived from it | source read | Proposition 2.19 states `[p,q]_k` as a Gaussian integral of `e^(−Δ_k/2)p·e^(−Δ_k/2)q`; proof of 2.37 opens by invoking (2.5), gets (1), then (2) by homogeneous expansion | entry accurate |

The rows for the untouched statements stand as in the previous review, of `3067883`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SpecialFunctionsGamma §10.3 | yes, on main ("The Laguerre and Hermite limits") | yes | Mehta's integral at `c=k`; citation untouched by this diff |

- Source locators checked against the text: 3 (Roesler2002 Proposition 2.19 with formula (2.5), printed pp. 8–9, lines 355–366; Proposition 2.37(1)–(2), printed p. 14, lines 610–618; its proof from (2.5), printed p. 15, lines 621–639). The seeded sample falls in the changed passages only at 2.3.
- Library declarations opened at the pin: none; the diff touches no library claim and no Lean statement.
- Cross-roadmap citations resolved: 1 (table above).
- Record of the roadmap: against the merge base no layer, item or id is removed or retitled; the diff since `3067883` adds and removes no heading; nothing changed outside the folder.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (a note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: three `sorry` warnings (lines 38, 43, 49), nothing else; the file is unchanged since `3067883`; no `set_option`, no sorry'd data.
- Pull request text: title and description read against this head; the docstring count (one line removed, three added) matches the diff against main; N01.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, SpecialFunctionsGamma; nothing shared (SpecialFunctionsGamma owns Mehta's integral, which 2.3 cites). The one other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 3 passages compared with 1 source (the reworded Proposition 2.37 route, the reference entry on Proposition 2.19 and (2.5), the normalisation sentence, against Roesler2002), none shared beyond formulas and standard names; no layer added, removed or reordered, so the arrangement was not compared again (largest share BrenneckenRoesler2022).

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
