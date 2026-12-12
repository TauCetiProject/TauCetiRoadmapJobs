# Review of LinearHyperbolicCauchyProblems (pull request #5487 at 259e50c)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the degenerate Hölder–Gevrey statement of §11.2 is now attributed to Colombini, Jannelli and Spagnolo (1983) in the README, the Lean docstring and the description, and no repair introduced a new problem. One small correction is carried over (sources are still cited by chapter or article only), with no format note, and one earlier question for the author stays open; neither blocks. The human reviewers are left the same three points as before: most cited books could not be read, so wording and arrangement were not compared with the most-cited one.

## C01 — Sources are still cited by chapter or by article only

A reader cannot find a statement from "Hörmander II, Chapter 12" or "Benzoni-Gavage and Serre, Chapter 2" without reading the chapter; the overview still says "They are cited by chapter or article" (line 53), and the new attribution in §11.2 (line 1312) names the 1983 paper without its theorem. The locators I read in the previous round are: Colombini–Jannelli–Spagnolo, Theorem 1, p. 297, for the degenerate bullet of §11.2; Colombini–De Giorgi–Spagnolo, Theorem 2 (ii), p. 521, and Theorems 3–4 for the strictly hyperbolic bullet, and its §8 for the first Check; Chazarain, Definition 2.9 and Theorem 2.10, p. 182, for §10.1, Proposition 4.4, p. 199, for its second bullet, and Theorem 1.2, p. 176, with Theorem 3.1, p. 191, for §10.2. Adding these, and the theorem or section number at the other "Prove (…)" lines, would settle it.

## Questions for the author

- **§10.3.** Does Flaschka–Strang (1971) prove the necessity of the Levi condition at the generality stated (variable coefficients, any constant multiplicity, any number of space variables)? Chazarain (1974), p. 175, says that necessary conditions had then been proved in particular cases and credits Flaschka and Strang with the formulation. The section is unchanged and I could not read Flaschka–Strang (paywalled), so the question stands as asked before.

## Previous findings

- R01 — repaired: §11.2 reads "Prove (Colombini, Jannelli and Spagnolo 1983, in the degenerate cases; Colombini, De Giorgi and Spagnolo 1979, in the strictly hyperbolic cases)"; the theorem is `cjs_degenerate`; the 1983 paper is in the References.
- C01 — not repaired: "They are cited by chapter or article" (line 53); written again as C01.
- C02 — repaired: §6.1 and the Tau Ceti contracts name the two `TemperedDistribution` declarations of `Analysis/Sobolev/BesselPotential/Friedrichs.lean` as the scalar Schwartz case; the description says the same.
- C03 — repaired: §5.2 now concludes "statement (c) of §4.3" fails; the Check of §10.1 uses §4.2's logarithmic bound and Gårding's theorem, for the scalar model.
- C04 — repaired: `cauchyKovalevskaya_unique` no longer assumes `hu₀`; `IsHyperbolicWrt.norm_eval_ge` keeps `hP`, the option offered (its name and dot notation rest on it).
- N01 — repaired: the `*Needs:*` lines of §10.1, §11.1, §11.2 and §11.3 and Layer 11's Dependencies mark §4.2, §10.1, §7.2 and §7.1 as used by the Checks only.
- Question on §10.2 — answered: the section says the global form on `ℝⁿ`, statement and route, is "this roadmap's own".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 11.2 `cjs_degenerate` (renamed, docstring) | `ξ = 0`; `T < 0`; `K < 0`, `T > 0`; energy with `ε = |ξ|^{−1/(1+α/2)}` | `v = v₀ + tw₀`: `C ≥ 1 + T`, `exp(C·0) = 1`; empty interval: vacuous; `K < 0`: hypothesis false; `E′ = 2(a_ε − a)ξ²Re(v v̄′) + a_ε′ξ²|v|² ≤ C(ε^{α/2}|ξ| + ε^{−1})E` | holds; attribution now Colombini–Jannelli–Spagnolo Theorem 1 (`k = 0`) | none |
| 1.3 `cauchyKovalevskaya_unique` (hypothesis dropped) | `ε ≤ 0`; `ε > 0` | empty ball: `EqOn` trivial; `ε > 0`: `u₀ = u(0, ·)` analytic near `x₀`, Taylor coefficients at `(0, x₀)` fixed by `A`, `b`, then identity theorem on the ball | holds without `hu₀` | none |
| 5.2 weak hyperbolicity (sample; sentence changed) | Jordan chain, `B: e₁ ↦ e_r`, `ξ = ρξ₀` | eigenvalue `iλρ + ρ^{1−1/r}`; multiplier norm `≥ e^{tρ^{1−1/r}}`, beats `C(1+ρ)^{s′−s}` for every `s′`: (c) of §4.3 fails | holds | none |
| 10.1 first Check (changed) | `∂ₜ² + a∂ₓ = −D_t² + iaD_x`, `a = 1`, `a = −1` | `P_m(θ) = −1 ≠ 0`; roots `−τ = (|aξ|/2)^{1/2}`, exceeds `C log(2 + |ξ|) + C`; `a < 0` by `x ↦ −x`; §4.2's necessity route gives the bound from well-posedness | holds | none |
| 6.1 library case (added) | Tau Ceti statements read at the pin | commutator `ψJ_εu − J_ε(ψu)`: `Hˢ → H^{s+1}` for `|ε| ≤ 1`; `ψ∂^m` form: `Hˢ → H^{s−k+1}`, `k` the order; `θ(0) = 1`: bound `sup|θ|`, `J_εu → u` in `Hˢ` | README sentence agrees with all three | none |
| 10.2 (sentence added) | `P = D_t^r` | loss `r − 1` as before; the sentence claims only the route's origin | holds | none |

The rows of the statements the change does not touch stand as in the previous review, of `b1997e7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | PseudodifferentialOperators §2.1, §4.1, §5.1 | yes | yes | headings 2.1, 4.1, 5.1 on main; unchanged use |
| §6.1 | CompressibleEulerEquations §4.4 | yes | yes | Friedrichs mollifiers and the `L²` lemma |
| §6.1, Scope | ComplexKahlerGeometry §5.4 (through PseudodifferentialOperators §5.1) | yes | yes | as in the previous review |
| §10.1 | PseudodifferentialOperators §4.1 | yes | yes | composition and adjoints |
| Scope (Layer 6 bullet) | SymmetricHyperbolicSystems Layers 2 and 7 | yes | yes | the energy method; general `A⁰` |

- Source locators: none newly opened; the changed attributions of §11.2 match what the previous round read in Colombini–Jannelli–Spagnolo (Theorem 1, p. 297) and Colombini–De Giorgi–Spagnolo (Theorem 2 (ii), Theorems 3–4, §8). Of the seeded sample only §5.2 falls in a changed passage; it cites books I could not read and was recomputed (row above).
- Library declarations opened at the pin: 3, all in Tau Ceti `Analysis/Sobolev/BesselPotential/Friedrichs.lean` (`TemperedDistribution.exists_besselPotential_smulLeftCLM_fourierMultiplierCLM_sub_eq_and_norm_le`, its `iteratedLineDerivOp` form, `TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto`).
- Cross-roadmap citations of the changed sections resolved on main: 8 sections of 4 roadmaps, all found.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the folder.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, 18 `sorry` warnings and no other; the two touched declarations were read in their elaborated form (`cjs_degenerate` has the statement of the former `cdgs_degenerate`; `cauchyKovalevskaya_unique` lost only `hu₀`).
- README and Lean agree on the rename: no occurrence of the old name remains in either file or in the description.
- Pull request text: the title and description match this head (Layer 11 line, the Tau Ceti Friedrichs lemma, `cjs_degenerate`, the route of §10.2).
- No layer was added, removed or reordered.

Overlap check: read SemilinearWaveEquations, SymmetricHyperbolicSystems, CompressibleEulerEquations (the closest by vocabulary, on main and open); nothing shared, as in the previous review; the change adds no object.

Source independence: changed passages only; 4 passages compared (the two attributions of §11.2 with the previous round's notes on 2 sources, the added sentences of §6.1 with the module docstring of the pinned Tau Ceti file), none shared with a source; largest share Benzoni-Gavage–Serre, 10 of about 73 citations, its text and contents unread; arrangement not compared again (no layer changed).

Research link: Layers 10–11 state Chazarain (1974), Colombini–De Giorgi–Spagnolo (1979), Colombini–Jannelli–Spagnolo (1983) and Colombini–Spagnolo (1982) on weakly hyperbolic Cauchy problems, which later work on Levi conditions and irregular coefficients starts from; Layer 12 is Kato (1970, 1973), the linear input of quasilinear hyperbolic theory. Rests on the three papers read and the README's consumers section.

## Not verifiable

- John, Folland, Hörmander I and II, Taylor II, Benzoni-Gavage–Serre, Pazy, Evans: books behind a paywall; the sampled §5.2 (changed) and the other sections citing them were not compared with them.
- Flaschka–Strang (1971), Kreiss (1962), Gårding (1951), Colombini–Spagnolo (1982): paywalled; cited by article only.
- Rauch (2012, 1986), Nirenberg (1972), Nishida (1977), Kato (1970, 1973), Mizohata (1961), Lax (1957), Brenner (1966), Friedrichs (1944), Leray (1953): no legal copy read, as in the previous review; none is touched by the change.

## Source issues

- none

## For the human reviewers

- **Not tested.** Benzoni-Gavage–Serre has the largest share of the citations (10 of about 73, Layers 5, 6 and 8); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- **Scope of checking.** The description states that the text was not checked against the sources and that the routes of §5.3, §6.3, §10.2 and §12.4 follow no cited source; of 26 sources three were read (Chazarain 1974 and the two Pisa papers of §11.2).
- **Source status.** Leray (1953) is a set of lecture notes of the Institute for Advanced Study, cited for §§9.1–9.3 beside Taylor II and Hörmander II; I found no published or open copy.
