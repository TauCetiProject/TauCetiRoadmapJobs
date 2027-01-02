# FIX-RT-EllipticCurveTorsorPoints~1

Repair of red-team round 1 (passes a and b) on `packages/EllipticCurveTorsorPoints`. Both findings of pass a and every small correction and note of the two passes are settled below. Files changed: `README.md` and `Suggested.lean`. `additions.json`, `additions/quadratic-cauchy-schwarz.md`, `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged.

## RT-EllipticCurveTorsorPoints~1a/F01, RT-EllipticCurveTorsorPoints~1b/C01 (P2) — applied

The finding offered two repairs. Its first one now holds. The board's main branch has accepted the design of EllipticCurveEnvironmentsPartIII (commit 2868359c1, "REV-DESIGN-EllipticCurveEnvironmentsPartIII~4 (accepted)"), and its `merge-order/ORDER.txt` lists that roadmap at line 639, before this roadmap at line 641. The `ORDER.txt` of this job's branch is older and does not have that line yet.

I read the six cited clauses again in the accepted text (`packages/EllipticCurveEnvironmentsPartIII/design/README.md` at board main):

- **1.1(e):** at any place w over a prime, for integers a, b and with no goodness assumed, ρ_w(P) = 1 for every nonzero P ∈ G_n when |n|_w = 1. That is what 3.10(b) and 3.10(e) use.
- **2.9(d):** a multiplicative map f : H → A is trivial on some K ≤ H with [G : K] dividing [G : H]·#A. That is what 3.11(a) uses.
- **3.10(c):** W_(a,b)(F) is a curve of type (a, b).
- **3.11:** the additive bijection given by a change of variables.
- **3.13(b)–(c):** naturality of that bijection under transport.
- **4.17(a):** every elliptic curve over ℚ has an admissible model over ℤ, reached by a change of variables over ℚ.

None of the six ids moved. The accepted text's own `## Downstream consumers` lists this roadmap as using exactly these six.

Changes:
- **Conventions, "Citations of the family":** "Each of these roadmaps is a supplier of this one, and this roadmap is placed after all of them." → "Each of these roadmaps is a supplier of this one." (pass b, C01). The placement is for the merge order to state, not the README.
- **Contract for EllipticCurveEnvironmentsPartIII §§3.10, 3.11 and 3.13(b)–(c):** "Mathlib's short curve" → "the short curve W_(a,b), Tau Ceti's `WeierstrassCurve.shortCurve` with Mathlib's points". This is what that section uses (pinned TauCeti/AlgebraicGeometry/EllipticCurve/ShortWeierstrass.lean, `def shortCurve`).

Evidence: the dependency check run against the board main's order (`git show origin/main:merge-order/ORDER.txt`) gives `depcheck: 177 roadmaps, 1055 edges, 0 problem(s)`. The citations stay in the bare form (see C02 below), because the roadmap has no text on content main and no open roadmap pull request.

## RT-EllipticCurveTorsorPoints~1a/F02, RT-EllipticCurveTorsorPoints~1b/C04 (P2) — applied

The old Lean headline was `Nonempty (W.sha ≃ Set.range Twist.cls)`, which only equates cardinalities. It becomes `exists_addMonoidHom_sha_twistClasses`:

```lean
∃ f : W.sha →+ TwistClassGroup W, Function.Injective f ∧ Set.range f = Set.range (Twist.cls (W := W))
```

This is pass a's form; pass b's subgroup-with-`≃+` form follows from it. README 4.16(i) changes from "in bijection" to "an injective additive map … whose image is the set of classes of twists", which is therefore a subgroup isomorphic to `WeierstrassCurve.sha` W, with the m-torsion matched.

Updated with it: the route of 4.16(i), the Summary, the Conventions list of Lean names, the module docstring and the theorem's docstring.

Why it holds: the route composes three additive maps.
- λ_(j₀), which is additive by 4.16(c), injective by (d), and has image exactly the classes of twists by (f).
- The group isomorphism Class(E) → Class(W) along the frame (4.15(d)).
- The group isomorphism of 4.16(g).

Pattern check: no other statement of the roadmap uses a bare bijection where a homomorphism is proved. 4.15(d) and 4.16(f)–(g) already state group isomorphisms.

## RT-EllipticCurveTorsorPoints~1a/C01, RT-EllipticCurveTorsorPoints~1b/C02 (small correction) — applied differently

- **Dependencies paragraph of Layer 2:** "HeightsRationalPointsAndObstructions Layer 0 (its section on Cauchy–Schwarz for nonnegative quadratic functions)" → "HeightsRationalPointsAndObstructions §0.36".
- **Needs line of 2.4:** keeps the layer form.

Evidence. On a scratch copy with `§0.36` written on the Needs line of 2.4, the section check gives `UNRESOLVED: …README.md:157: HeightsRationalPointsAndObstructions §0.36: not in the README` (1 finding, blocking). The check reads the supplier on content main, without this package's addition. With the id written only in the Dependencies paragraph it gives 0 findings. A control with a made-up `§9.99` in that paragraph also gives 0, so the check does not test ids there.

The statement 2.4(c), Scope and ownership, and the contracts already write `§0.36`. If the worker renumbers the addition (see N01), every `HeightsRationalPointsAndObstructions §0.36` it rewrites includes the new Dependencies citation.

## RT-EllipticCurveTorsorPoints~1a/C02, RT-EllipticCurveTorsorPoints~1b/N01 (small correction) — applied differently

Both passes ask for the signed form "at the latest when the suppliers have a text in the tree". Of the four suppliers, LocalDifferentsThroughEmbeddings now has one: an open roadmap pull request, #9539 at 233d19e. It is not yet in the job's index of open pull requests. Its every citation on the Needs lines and in the Dependencies paragraphs is now signed and merged into lists, for example `LocalDifferentsThroughEmbeddings 1.1; LocalDifferentsThroughEmbeddings 1.2` → `LocalDifferentsThroughEmbeddings §§1.1 and 1.2`. That is 34 runs in all.

LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII stay bare. Each still has no text on content main and no open roadmap pull request. A scratch copy that signs all four gives 24 findings, all `no roadmap has that name`: 11 for EllipticCurveEnvironmentsPartII, 7 for LocalDifferentsThroughEmbeddingsPartII and 6 for EllipticCurveEnvironmentsPartIII. The same run read LocalDifferentsThroughEmbeddings at #9539 with no finding.

At that head, the pull request's text matches the board package line for line in the cited sections. Its `## Downstream consumers` lists exactly 1.1(d)–(e), 1.2(a)–(h), 2.3(a), (d)–(f), 2.4(a)–(b), 3.5(c), (e), 3.6(c), 3.8(a), statements 7 and 8 of 3.8(b), 4.10(a), 4.11(a)–(c) and 4.12(a)–(c) for this roadmap.

The dependency check gives 1054 edges before and after the signing, with 0 problems.

## RT-EllipticCurveTorsorPoints~1a/C03 (small correction) — applied

Route of 2.3(b). The route showed only that moving the lift of P leaves the chord unchanged. It now also handles moving the lift of Q by l:

μ(l, u + v)μ(−l, u − v)/μ(l, v)² = (ε(−l)/ε(l))·φ(l, u + v)φ(l, v − u)/φ(l, v)² = ε(−l)/ε(l) = 1.

This holds because ε(a, b) = exp(πi(a² + ab + b²)) is even (EllipticCurveEnvironments §2.5, already on the Needs line of 2.3). The contract for EllipticCurveEnvironments §§2.5–2.6 now adds "ε is even".

## RT-EllipticCurveTorsorPoints~1a/C04 (small correction) — applied

- **3.12(d):** the idle "Let S be a finite set of primes containing every bad prime." is dropped. The route now takes S to be the set of bad primes, which is finite because 4a³ + 27b² ≠ 0.
- **3.10(e), same pattern:** "3.12(c)–(d) for every finite set S …" → "3.12(c) for every finite set S …", since (d) no longer has an S.

The filed 3.12(c) keeps its hypothesis on S. With (d) free of S, (c) in fact follows for every S.

Consumers: EllipticCurveTorsorPointsPartIV's design applies 3.12(d) "from M ≥ p ≥ 2, log M ≤ P^103 and T killed by M" and uses no S in it, so the stronger form serves it unchanged.

## RT-EllipticCurveTorsorPoints~1a/N01, RT-EllipticCurveTorsorPoints~1b/N02 (note) — not actionable in this package: which of the two additions keeps HeightsRationalPointsAndObstructions §0.36 depends on which package reaches the supplier first; the worker renumbers the second, together with its citations

No edit. `additions.json` keeps id 0.36, the next free id of HeightsRationalPointsAndObstructions Layer 0 on content main. `additions.package_problems` gives `[]`.

## RT-EllipticCurveTorsorPoints~1a/N02 (note) — disputed

The three Checks already name, in place, the section they use:
- the third Check of 3.7 writes "(4.14(c))";
- the Checks of 2.2 and 2.4 write "(EllipticCurveEnvironments §3.9, Checks)".

A `*Needs:*` line lists what a statement and its route need. Adding 4.14 to the Needs line of 3.7 would hold 3.7 behind Layer 4 when scheduling, for a sanity check alone. Adding EllipticCurveEnvironments §3.9 to 2.2 and 2.4 would do the same for two examples. The in-place citation already marks each as used by that Check only.

## RT-EllipticCurveTorsorPoints~1a/N03 (note) — applied

New Check under 4.16: on y² = x³ − x over ℚ, Ш(W/ℚ)[2] = 0 (TateShafarevichFiniteness §3.1, Checks). By (i), no twist of W(ℂ) has period 2. A bijection of sets alone would allow, for a Ш of type (ℤ/2)², four classes forming a cyclic group of order 4.

The contract for TateShafarevichFiniteness §3.1 now names this use. The old Check of (i) ("as a bijection with a group requires") now reads "as an additive map requires".

## RT-EllipticCurveTorsorPoints~1b/C03 (small correction) — applied

`EllipticCurveEnvironments §1.1` is added to:
- the Needs lines of 4.14 (the route of (d) uses that T² is divisible, and that m·Z = Q has finitely many solutions);
- the Needs line of 4.17 (the route of (b) uses the finite G_m);
- the Layer 4 Dependencies paragraph.

The contract line now reads "§1.1(b)–(c) (… T² is divisible) (2.2, 2.3, 3.9, 4.14, 4.17)". No cycle results: EllipticCurveEnvironments is line 93 of the order.

## RT-EllipticCurveTorsorPoints~1b/C05 (small correction) — applied

3.6(a): "(0 is smooth)" is removed from the cocycle clause. After the definition of T(K) it now reads: "so that 0 ∈ T(K_T), as g∗0 = c(g): the point 0 is smooth for ∗, that is, defined over a number field (LocalDifferentsThroughEmbeddings §1.2(f))". That is the sense of "smooth" in LocalDifferentsThroughEmbeddings §1.2(f) at both the board package and #9539.

## Checks

Elaboration: `lake env lean packages/EllipticCurveTorsorPoints/Suggested.lean`, run from the content checkout, gives three warnings `declaration uses 'sorry'` (lines 143, 150, 159) and nothing else.

`#check @name` for all 11 declarations, in one scratch copy of the file. The one changed type:

```text
exists_addMonoidHom_sha_twistClasses : ∀ (W : WeierstrassCurve ℚ) [W.IsElliptic],
  ∃ (f : ↥W.sha →+ TwistClassGroup W), Function.Injective ⇑f ∧ Set.range ⇑f = Set.range Twist.cls
```

The other ten types are unchanged and match their README clauses: `ComplexPoint`, `autAct`, `IsAlgebraicPoint`, `Twist`, `boundary`, `TwistClassGroup`, `Twist.cls`, `Twist.KilledBy`, `finite_twistClasses_nsmul_eq_zero` (with `1 ≤ m`) and `finite_sha_of_not_killedBy_period`. No binder was lost; the file has no section variables.

Dependency check (job's order):

```text
depcheck: 177 roadmaps, 1054 edges, 0 problem(s)
```

The same check with the board main's order gives `depcheck: 177 roadmaps, 1055 edges, 0 problem(s)`. Neither run has an UPWARD, CYCLE or `moved:` line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); LocalDifferentsThroughEmbeddings (#9539 at 233d19e)
sections: 0 finding(s) against 0ae314757956 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Control: `LocalDifferentsThroughEmbeddings §1.99` on the Needs line of 3.7 is refused. That shows the signed citations are now read. The control's result is under "Control" at the end.

Gate scans, run read-only with the worker's Python: `readme_identifiers_missing` [], `lean_text_hits` (all empty), `scan_process_residue` [], `scan_private_paths` []. `additions.package_problems` [].

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | EllipticCurveEnvironments §2.5 | yes (#9292 at 597216f) | yes | ε(z) = exp(πi(u² + uv + v²)), even; μ = ε·φ |
| 2.4 | HeightsRationalPointsAndObstructions Layer 0 (§0.36, this package's addition) | the addition, id free on main | yes | the Dependencies paragraph writes §0.36 |
| 3.6 | LocalDifferentsThroughEmbeddings §1.2(f) | yes (#9539 at 233d19e) | yes | smooth = defined over some number field |
| 2.2–4.17 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8, 4.10, 4.11, 4.12 (signed) | yes (#9539 at 233d19e) | yes | clauses as listed for this roadmap in its Downstream consumers |
| 3.10 | EllipticCurveEnvironmentsPartIII 1.1 | yes (accepted design, board main 2868359c1) | yes | (e) at every place over a prime |
| 3.11 | EllipticCurveEnvironmentsPartIII 2.9 | yes (accepted design) | yes | (d) the index lemma |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.10 | yes (accepted design) | yes | (c) curve of type (a, b) over F |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.11 | yes (accepted design) | yes | additive bijection of a change of variables |
| 4.15 | EllipticCurveEnvironmentsPartIII 3.13 | yes (accepted design) | yes | (b)–(c) naturality |
| 4.15 | EllipticCurveEnvironmentsPartIII 4.17 | yes (accepted design) | yes | (a) admissible model over ℤ |
| 4.14 | EllipticCurveEnvironments §1.1 | yes (#9292 at 597216f) | yes | (b) G_m ≅ (ℤ/m)², (c) T² divisible |
| 4.17 | EllipticCurveEnvironments §1.1 | yes (#9292 at 597216f) | yes | (b) G_m finite |
| 4.16 (Check) | TateShafarevichFiniteness §3.1 | yes (main) | yes | Ш(W/ℚ)[2] = 0 for y² = x³ − x, in its Checks |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.16(i) and `exists_addMonoidHom_sha_twistClasses` | trivial Ш; Ш ≅ (ℤ/2)² against a cyclic image of order 4; y² = x³ − x; m-torsion | f = 0 with image {0} = {class of the trivial twist}; a homomorphism from an exponent-2 group has image of exponent ≤ 2, never ℤ/4; Δ = −16·4·(−1)³ = 64 ≠ 0 and Ш[2] = 0 ⇒ no class x ≠ 0 of a twist with 2x = 0; m·f(y) = f(m·y) with f injective ⇒ Ш[m] ≅ {x ∈ image : m·x = 0} | holds (route through 4.16(c), (d), (f), (g) and 4.15(d)); the old statement admitted the cyclic image | strengthened |
| Lean context of the headline | `#check` | `[W.IsElliptic]` in the signature; `f : ↥W.sha →+ TwistClassGroup W` | as in the README | none |
| 2.3(b), lift of Q | l = (1, 0), u = 0, v = (0, 1/2); l = (1, 1) | φ(l, v)φ(l, v)/φ(l, v)² = i·i/i² = 1; ε(±(1, 0)) = e^(πi) = −1; ε(±(1, 1)) = e^(3πi) = −1 | factor 1, chord independent of both lifts | clause added |
| 3.12(d) without S | M = 1; y² = x³ + 1; log M = P^103 | c = 0, L = ℚ, adelicCost = 100 ≤ P^210; S = {2, 3}, Σ log p = log 6 ≈ 1.79 ≤ P; 100(1 + 6P^103)² + log 6 + 7P^103 ≤ 4908·P^206 ≤ P^210 (P⁴ ≥ 2^400) | holds; (c) follows for every S | S dropped |
| 3.10(e), consequence for 3.12 | S ⊇ primes dividing Δ | (c) follows from (d) for every S | true | wording |
| 3.6(a), 0 ∈ T(K_T) | trivial twist; shift of the trivial twist by Q | g∗0 = c(g) = 0 for g fixing ℚ; c = −∂Q vanishes on the fixer of ℚ(x(Q), y(Q)), so 0 ∈ T(K_T) there | holds | moved |
| 4.14(d), 4.17(b) needs | m = 2, Q = [(1/3, 0)] | P′ = [(1/6, 0)]; the solutions of 2Z = Q are P′ + G_2, 4 points; #G_m = m² | ECE §1.1(b)–(c) used | needs added |
| new Check of 4.16 | y² = x³ − x | Ш(W/ℚ)[2] = 0 (TateShafarevichFiniteness §3.1, Checks); (ℤ/2)² has no injective homomorphism onto ℤ/4 | true and separating | added |
| contract on EllipticCurveEnvironmentsPartIII §3.10 | `WeierstrassCurve.shortCurve` at the pin | a₁ = a₂ = a₃ = 0, a₄ = A, a₆ = B | as stated | wording |

## Maintainer notes

- **Renamed Lean name:** `nonempty_equiv_sha_twistClasses` → `exists_addMonoidHom_sha_twistClasses`. No roadmap or package cites the old name. I checked the board packages and board main; it appears only in this package's own reports and in the two reviews.
- **LocalDifferentsThroughEmbeddings** is now signed, against its open roadmap pull request #9539. LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII stay bare until each opens a roadmap pull request.
- **Merge order:** the job's `ORDER.txt` predates EllipticCurveEnvironmentsPartIII's line in the board main's order. Once the branch carries that order, the Conventions' claim that each family roadmap is a supplier is matched by the order.
- **Question pass b left for the author, not a finding:** 3.10(b) and the second clause of 3.10(d) assume P algebraic, which their routes do not use. The filed §10(b) has it, so it stays.
- **Two adders of HeightsRationalPointsAndObstructions §0.36:** this package and EllipticCurveEnvironmentsPartII. The second to merge renumbers.

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| §3 Green function and chord | 2.3 | reworded: the route of (b) gains the clause for the lift of Q; the statement is unchanged |
| §6 Twists | 3.6 | corrected: F01 (of the design review, as carried since); reworded: the filed parenthesis "(0 is smooth)" now follows the definition of T(K), with "smooth" defined there |
| §10 Inertia at good primes | 3.10 | reworded: the added clause (e) refers to 3.12(c) only; filed (a)–(d) unchanged |
| §12 Splitting field of a killed cocycle | 3.12 | reworded: the added clause (d) has no set S; the filed (a)–(c) unchanged |
| §14 Classes and periods | 4.14 | corrected: F01 (of the design review, as carried since); its Needs line gains EllipticCurveEnvironments §1.1 |
| §16 Ш inside classes of twists | 4.16 | same: the filed (a)–(e) unchanged; the added clause (i) is now an injective additive map with the classes of twists as image, and one Check is added |
| §17 Bounded periods | 4.17 | same; its Needs line gains EllipticCurveEnvironments §1.1 |

## Beyond the filed text

- 4.16(i) and its Lean headline (`exists_addMonoidHom_sha_twistClasses`) are now an injective additive map rather than a bijection, as above.
- One new Check under 4.16 (y² = x³ − x).
- The second-lift clause in the route of 2.3(b).

## Control

The section check on a scratch copy with `LocalDifferentsThroughEmbeddings §1.99` on the Needs line of 3.7:

```text
UNRESOLVED: TauCetiRoadmap/EllipticCurveTorsorPoints/README.md:239: LocalDifferentsThroughEmbeddings §1.99: not in the README
sections: 1 finding(s) against 0ae314757956 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the signed LocalDifferentsThroughEmbeddings citations are read against #9539 and resolve; the README as submitted gives 0 findings.
