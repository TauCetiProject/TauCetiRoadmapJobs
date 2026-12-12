# Review of MeanFieldAndBeliefPropagation (pull request #3005 at 22c8760)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine stated results were recomputed by hand and by script at degenerate parameters and on the README's own Checks, after the move from copied definitions to the Tau Ceti declarations (`TauCeti.GraphicalModel.margin`, `SimpleGraph.IsGlobalMarkov`, `TauCeti.isWeight`, `TauCeti.ising`, `TauCeti.CurieWeiss.energy`, `TauCeti.CurieWeiss.pressure`), which were opened at the pin and say what the README says of them. There are one small correction (a sentence of the description that is out of date) and three format notes, none blocking. Left to the human reviewers: two sources could not be read from a place the sources service accepts, and one supplier, EvidenceLowerBound, is still an open pull request.

## C01 — The description still places StatisticalLearningTheory in an open pull request

The description's note on StatisticalLearningTheory says the roadmap is "by another contributor, in https://github.com/TauCetiProject/TauCetiRoadmap/pull/2515". That roadmap is now on main (`TauCetiRoadmap/StatisticalLearningTheory/README.md`, whose section "Beyond this roadmap" has the bullet on graphical models and variational inference the note describes, line 1609), so a reader is sent to a pull request for a text that is on main. The README's own scope bullet is already right. The sentence would read: "The roadmap StatisticalLearningTheory, on main, lists under …".

## N01 — The triangle Check of 3.1 is headed with the source's example but uses other values

The Check of 3.1 (README line 446) is headed "(Wainwright–Jordan, Example 4.1, pp. 79–81)" and takes `β₁₂ = β₂₃ = 9/20`, `β₁₃ = 1/20`; the source's example, read at p. 80, takes `0.4, 0.4, 0.1`. Both are correct (`1/10 + 1/10 < 9/10` here). "After Wainwright–Jordan, Example 4.1, with other values" would spare a reader the comparison. This note was made on the previous head and stands unchanged.

## N02 — Two needs lines list §2.1 although neither route uses it

The `*Needs:*` lines of 2.2 (line 375) and 3.1 (line 432), and the Dependencies lines that repeat them, list §2.1. The route of 2.2 is the induction on subtree sums and the route of 3.1 constructs the law and strips leaves directly; neither uses the factorisation identity of 2.1 (3.2 does, and lists it). Dropping §2.1 from these two lines would let 2.2 and 3.1 be proved without waiting for 2.1.

## N03 — Form of the Lean file

Line 12 of `Suggested.lean` (in the module docstring) is longer than 100 characters, and the docstring of `elbo` says "this copy is to be replaced by that declaration", which describes a future edit, not the mathematics; "copied from EvidenceLowerBound 1.3, which owns it" suffices.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `elbo_caviUpdate_sub_elbo`, formula at atoms | `p ≡ 1`, two bits, `q` uniform; `p = (1,1,1,0)`; trivial σ-algebra | `2 log 2` both sides; non-positive `p`: bound `r log(2/r) + ((1−r)/2) log(2/(1−r))`, derivative at `½` is `log 2 − ½ > 0`; trivial σ-algebra: `log Z` for all `q` | holds; both negative controls true | none |
| 1.1 gain and uniqueness | `p = (1,1,1,4)`, `q` uniform, `v = 1`; general `q_v` | expected logs `0, log 2`; update `(1/3, 2/3)`; gain `½ log(9/8) = log 3 − (3/2) log 2`; general: `elbo = log S − KL(q_v‖q*) + Σ_{w≠v} H(q_w)` | holds | none |
| 1.2 `caviSweep_iterate` | `l = []`; `V` empty; two spins `p = exp(2σ₁σ₂)`, `t = ½` | `l = []`: identity; `V = ∅`: `elbo = log p(x) = log Z`; bound `2m₁m₂ + s(m₁) + s(m₂)`; `(½,½)`: `+0.238`; `(½,−½)`: `−0.762`; `16e ≈ 43.5 > 27` | holds; saddle Check true | none |
| 1.2 limit points | cluster point `q`, `L = lim elbo` | `elbo(q) = L = elbo(sweep q)`; gains `≥ 0` sum to `0`, each `0`, each factor equals its update | route sound | none |
| 1.3 `caviCoord_ising_eq_iff` | `J = 0`; `J₁₂ = J₂₁ = −1`; diagonal `J_ii`; `ι` empty | update `∝ (e^{−c}, e^{c})` on `(false, true)`, mean `−tanh c`; `J = 0`: `q(true) = σ(2h)`; two spins: `m₁ = tanh(2m₂)`; `J_ii` term constant | holds | none |
| 1.3 `tendsto_sSup_elbo_productLaw_cwEnergy_div` | `β = 0`; `β < 0`; `N = 0` | `E[M²] = N²m² + N(1−m²)`; `elbo = N g(m) + β(1−m²)/2 ≥ N g(m) − |β|/2`; `≤ log Z_N`; `β = 0`: `N log(2 cosh h)` both | holds given CurieWeissModel 3.1 | none |
| Layer 1 Examples | `m = tanh 2m` | Hessian diagonal `−1/(1−m²)`, off-diagonal `2`; `tanh √3 ≈ 0.939 > 0.866`, so `1 − m*² < ¼` | true | none |
| 2.1 `margin_mul_prod_pow_eq_prod` | path with `p = ¼` on `x₂ = 0`; two isolated vertices; triangle law; one vertex; `V` empty; four random laws with zeros on a star, an edge and an isolated vertex (exact rationals) | path at `000`: `¼ = ½·½`; unnormalised: `1 ≠ 4`; triangle at `000`: `3/512` vs `9/2048`; random forests: `0` mismatches normalised, `6` to `64` unnormalised | holds; negative controls true | none |
| 2.1 induction step | leaf `v`, neighbour `u` in subtree `W` | `p_u·m_W = p_uv·m_{W∖v}`; `deg_W u − 1 = deg_{W∖v} u`; `p_u = 0` forces `m_W = p_uv = 0` | route sound | none |
| 2.2 `belief_bpStep_iterate_eq_margin` | path `0−1−2`; one vertex; `φ₀₁ ≡ 0`; random tree of diameter 3 with zeros, random initial messages, `t = 2, 3, 5` (exact) | leaf messages `(4,5)`; middle to end `(18,24)`; belief at `0`: `(4,10)` then `(18,48)`; `Z = 66`; diameter 3: vertex beliefs wrong at `t = 2`, exact at `3, 5`; edge beliefs exact | holds; sharpness Check true | none |
| 3.1 `exists_margin_eq_of_isLocallyConsistent` | triangle `β = 9/20, 9/20, 1/20`; edge with `τ₁ = (1,0)`; empty `X v` | `1/10 + 1/10 = 1/5 < 9/10`; zero row: `σ₁₂` is the law; empty state space excluded by `Σ τ = 1` | holds on trees, fails on the cycle | none |
| 3.2 `betheFreeEntropy_le_log_and_eq_iff` | one vertex; triangle with potentials `1/8`, `1`; `ψ = (1,0)`, `τ = (0,1)`; random star | triangle `Z = 193/256`, Bethe value `0 > log Z`; non-positive: `0 = log 1` at a non-margin; star at normalised margins: `4.525385` both; product tables: `Σ_v H(q_v)` | holds; controls true | none |
| 3.3 first direction | triangle, 4-cycle, triangle with pendant and isolated vertex (numerical fixed points) | row-sum defect `1e−16`; directional derivative `2e−10`, `2e−10`, `4e−11`; Bethe value `3.1073 > log Z = 3.1028` on the triangle | holds | none |
| 3.3 second direction | `deg ≥ 2`; leaf; isolated vertex | `Σ_u log m_uv = log τ_v − log ψ_v + c_v` at every degree; cavity weight `∝ exp(−λ_uv)`; `bpStep m u v = (T_uv/T_v) m u v`; isolated: `τ ∝ ψ` | holds | none |
| 3.3 Checks | triangle with unit potentials; one vertex `ψ = (1,0)`; empty `X v` | `c = 8c` has no positive solution; belief `(1,0)` not interior; empty sum `0 ≠ 1` | true | none |
| Tau Ceti declarations used | six definitions, three theorems, at the pin | `margin`: sum over configurations agreeing on `A`; `IsGlobalMarkov`: sets not required disjoint; `energy`: `ising` with `−β/(2N)`, field `−h`; `pressure`: `sSup` over `[−1,1]` | as the README says | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EvidenceLowerBound §1.3 | yes, at its open head | yes: `elbo p r = ∫ log (isWeight p r z) ∂r`, same body in its Lean file | supplier still an open pull request |
| 1.1 | ImportanceSamplingAndVarianceReduction §1.1 | yes, on main | yes: `isWeight`; Tau Ceti `TauCeti.isWeight` | |
| 1.3 | QuantumOptimization §1.1 | yes, on main | yes: `spin`, `ising` over ordered pairs with diagonal | |
| 1.3 | CurieWeissModel §§1.1, 1.2 | yes, on main | yes: `cwEnergy`, `partitionFunction`, `freeEnergy`, `pressure` | |
| 1.3 | CurieWeissModel §3.1 | yes, on main | yes: `tendsto_log_partitionFunction_div`, all real `β`, `h` | a target there, stated in its Lean file |
| 2.1 | GraphicalModelsAndConditionalIndependence §§1.1, 2.1, 2.2 | yes, on main | yes: `margin`, `CondIndep`, `Separates`, `IsGlobalMarkov` | Tau Ceti's form allows overlapping sets; equivalence cited |
| 2.1, 3.2 | GraphicalModelsAndConditionalIndependence §2.3 | yes, on main | yes: `Factorizes.isGlobalMarkov`, no positivity | |

- Source locators checked against the text: 16 (Blei–Kucukelbir–McAuliffe 4: (17)–(18) p. 9, (19), Algorithm 1 and the local-optimum claim p. 10; Wainwright–Jordan 12: §2.5.1 (2.8)–(2.9) pp. 27–28, (4.5)–(4.8), Proposition 4.1, Example 4.1 pp. 78–81, (4.11)–(4.21), Theorem 4.2 and proof pp. 82–86, (5.16)–(5.17) pp. 135–136, Appendix B.4 pp. 273–274). All agree with the README.
- Library declarations opened at the pin: 28 Mathlib names of the supplier contracts by `#check` (all exist; `integral_llr_tilted_right` is in `Mathlib/MeasureTheory/Measure/LogLikelihoodRatio.lean`), and in Tau Ceti `Probability/GraphicalModel/CondIndep.lean`, `UndirectedMarkov.lean`, `Factorization.lean`, `Probability/ImportanceSampling/Basic.lean`, `Combinatorics/Optimization/QuadraticBinary/Basic.lean`, `Probability/CurieWeiss/Law.lean`, `FreeEnergy.lean`, `Combinatorics/SimpleGraph/Connectivity/SetSeparator.lean`, `InformationTheory/KullbackLeibler/Tilted.lean`. Neither library has belief propagation, a Bethe free entropy or mean-field updates.
- Cross-roadmap citations resolved: 13, the four suppliers on main and EvidenceLowerBound at its open head.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with 9 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; 20 definitions with real bodies.
- Signatures: the 9 theorems keep every hypothesis (measurable singletons in 1.1 and 1.2, nonempty state spaces in 3.3); the binders that definitions drop are not used by their bodies. One-tactic probe (`first | rfl | simp | infer_instance`): 0 of 9 close.
- Headline theorems of the README: 9 (1.1, 1.2, 1.3 twice, 2.1, 2.2, 3.1, 3.2, 3.3), all stated; none declared unstatable.
- Previous review (at faee14f): no findings; its note on the pull-request number in the scope section is repaired (the bullet now names the roadmap and its section only); its note on the Check of 3.1 is not (N01).

Downstream use: belief propagation is exact on a tree after `diam` steps, 6 clauses: tree → Mathlib `SimpleGraph.IsTree`; potentials and law → 2.2 `pairwiseLaw`; update → 2.2 `bpStep`; beliefs → 2.2 `belief`, `edgeBelief`; margin → Tau Ceti `TauCeti.GraphicalModel.margin`; count → Mathlib `SimpleGraph.diam`.

Downstream use: fixed points of belief propagation are the interior stationary points of the Bethe free entropy, 5 clauses: fixed point up to scaling → 3.3 `IsBPFixedPoint`; normalised beliefs → 3.3 `normBelief`, `normEdgeBelief`; local polytope → 3.1 `IsLocallyConsistent`; functional → 3.2 `betheFreeEntropy`; stationarity → 3.3 `IsBetheStationary` over Mathlib `HasDerivAt`.

Downstream use: exact gain of a coordinate update, 4 clauses: bound → `elbo` (EvidenceLowerBound 1.3, copied) over Tau Ceti `TauCeti.isWeight`; measures → 1.1 `lawMeasure`, `productLaw`; update → 1.1 `caviCoord`, `caviUpdate`; product laws → 1.1 `productSimplex`.

Overlap check: read CurieWeissModel, GraphicalModelsAndConditionalIndependence, GlauberDynamicsOfTheIsingModel, EvidenceLowerBound, HopfieldModelThermodynamics, HopfieldNetworks (and HiddenMarkovModels, StatisticalLearningTheory, which the scope names); nothing shared. GraphicalModelsAndConditionalIndependence places message passing outside its scope, HiddenMarkovModels states only the chain recursions, CurieWeissModel computes the product-law value in a Check only, and EvidenceLowerBound does not state `elbo ≤ log Z` on finite sets as a target.

Source independence: 10 passages compared with 2 sources (Blei–Kucukelbir–McAuliffe, Wainwright–Jordan), none shared; largest share Wainwright–Jordan, about 14 of 22 locators in the layers; contents compared with Wainwright–Jordan (§2.5 exact inference, §4.1 sum-product and Bethe, §5 mean field): independent, the layers run mean field, trees, Bethe. The Mézard–Montanari draft and the Yedidia–Freeman–Weiss report could not be read.

Research link: Layer 3 is the correspondence between sum-product fixed points and Bethe stationary points of Yedidia–Freeman–Weiss (2004 report), as presented in Wainwright–Jordan (2008, Theorem 4.2); Layers 1 and 2 are the mean-field and tree results that monograph builds on. Rests on the README's references and on Wainwright–Jordan, read.

## Not verifiable

- Mézard–Montanari, draft of 9 November 2007 of Part D (Theorems 14.1–14.3, (14.53), Proposition 14.6; cited in 2.1, 2.2, 3.2, 3.3): the sources service did not accept the file's address as an author's page, and no other copy was looked for. The five locators are unchanged since the previous review, which read them.
- Yedidia–Freeman–Weiss, MERL TR2004-040, Theorem 2 (cited in 3.3): the report's host is in no licence class of the sources service. The statement of 3.3 was verified by computation and against Wainwright–Jordan, Theorem 4.2(a).

## Source issues

- **Error** in Wainwright–Jordan at Example 5.2, printed page 136: the source says every sequence of naive mean-field coordinate updates converges to a local optimum; it should be that limit points are coordinatewise fixed points, which can be saddles (two spins, uniform start); affects nothing.
- **Error** in Blei–Kucukelbir–McAuliffe at Section 2.4, printed pages 10–11: the source says coordinate ascent is guaranteed to reach a local optimum of the bound; it should be a fixed point of every coordinate update, possibly a saddle; affects nothing.

## For the human reviewers

- **Licence.** The Yedidia–Freeman–Weiss report (cited once, in 3.3, README line 539) sits on merl.com, a host the sources service does not classify; its text was not read.
- **Licence.** Mézard–Montanari is cited by the page numbers of a 2007 draft of Part D on A. Montanari's Stanford page (README lines 758–763), not of the published book; the service did not accept that address this round.
- **Scope.** One supplier, EvidenceLowerBound, is still an open pull request of the same author (the description names it as a dependency); `elbo` is copied from it in `Suggested.lean` line 53. The other four suppliers are on main.
