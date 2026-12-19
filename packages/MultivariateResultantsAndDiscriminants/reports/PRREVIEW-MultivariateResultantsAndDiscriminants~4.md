# Review of MultivariateResultantsAndDiscriminants (pull request #7190 at cb68d9f)
**Verdict:** accepted

**Summary.** Accepted: the 20 changed lines repair both small corrections of the previous review (the Koszul matrix of §1.3 is now alternating, and step 6 of §2.1 says exactly what steps 1–5 give over a factorial domain), and they introduce no new problem. The title and description agree with this head. There is one small correction (the folder's `metadata.toml` lacks `core = true`) and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — `metadata.toml` does not say that the roadmap is core

`TauCetiRoadmap/MultivariateResultantsAndDiscriminants/metadata.toml` holds the single line `topic = "math.AC"`. The roadmap is commutative algebra (resultants and discriminants of forms), which the repository's README lists among the core areas under "Say whether it is core"; its two suppliers, GroebnerEliminationAndBezout and ZeroDimensionalIdeals, both carry `topic = "math.AC"` followed by `core = true`. Workers that choose a roadmap for themselves choose among the core ones, so without the key this roadmap is passed over. Add the line `core = true` after the topic.

## N01 — Step 3 of the route of §2.1 uses the primality of §1.2, which needs `n ≥ 1`, while the target is stated for every `n`

Unchanged at this head (line 264: "`𝔄` is prime (§1.2)"). For `n = 0` there is no coefficient to choose and the ideal is the unit ideal, so `r = 1` directly; one clause in the route would say so.

## Previous findings

The previous review, of `b32aa7e`, had no finding (R); its small corrections and format note are accounted for here.

- C01 (Koszul matrix antisymmetric) — repaired: "there is an alternating (antisymmetric with zero diagonal) matrix `M` over `C` with `h = M f`"; the route says "induction gives an alternating `M′`" and "since `M̄` is alternating".
- C02 (factorial domains, step 6 of §2.1) — repaired: "give a normalized generator … it is the image of `universalResultant d` once its degree in the coefficients of each generic form `i` is known to be `∏_{j ≠ i} d j`". The description carries the same qualifier.
- N01 (step 3 of §2.1 and `n = 0`) — not repaired: the route still invokes the primality of §1.2 with no clause for `n = 0`. Written again above as N01.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| §1.3 Koszul syzygies, alternating matrix | `f = (x, y)`, `h = (y, −x)`; `s = 1`; symmetric `M = [[1]]` over `𝔽₂` | route: `c₁ = −1`, `M′ = [0]`, `M = [[0,1],[−1,0]]`, `M f = (y, −x)`; `M = [0]`, `h = 0`; `∑(MP)P = P² ≠ 0`, now excluded | holds; bordering keeps zero diagonal | none |
| §1.3 Hurwitz's theorem, step `∑ gₗ Pₗ = 0` | `M̄` alternating of size 2 over `𝔽₂`: `g = (mP₂, −mP₁)` | `mP₂P₁ − mP₁P₂ = 0` in every characteristic; diagonal terms `Mₗₗ Pₗ²` absent | holds | none |
| §2.1 step 6, factorial `k` | `n = 1`, `k = ℤ`, form `U X^d`; general: `ρ = q R_k` in the domain `k[U]` | ideal `(U)`, generator `U`, degree `1` = empty product; block degrees add, so `deg_i q = 0`, `q ∈ k`, value `1` gives `q = 1` | the sentence is true as written | none |

The rows for the statements the change does not touch stand as in the previous review, of `b32aa7e`.

The changed passages (§1.3 and step 6 of §2.1) cite no other roadmap, so there is no row of supplier citations to add; the supplier headings GroebnerEliminationAndBezout §6.3 and ZeroDimensionalIdeals §§2.1, 2.3 are still on main under those ids. None of the seeded sample's targets falls in the changed passages.

- Changed passages read in full: 5 hunks of the README (lines 169–172, 184, 201–203, 282–285); no Lean statement changed; `Suggested.lean` does not mention the Koszul matrix.
- Title and description read against this head: the roadmap is new (not on main), suppliers named with their sections agree with `## Exact supplier contracts`, the sources read and not read agree with `## References`, the paragraph on step 6 of §2.1 agrees with the new sentence, the scope sentence on sparse resultants agrees with `## Scope and ownership`; nothing contradicted, nothing left unstated.
- Automatic checks, run again at this head: all pass (one note about form, the bare `import Mathlib`, never a finding). Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No file changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 47 `sorry` warnings and nothing else.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds an id it adds.

Overlap check: read GroebnerEliminationAndBezout, ZeroDimensionalIdeals, PolynomialRemainderSequencesAndResultants; the multiplicity of a point and Stickelberger's formula are owned by ZeroDimensionalIdeals §§2.1, 2.3, the Bézout count by GroebnerEliminationAndBezout §6.3, and this roadmap cites both; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (Busé, RR-5918, as the previous review read it at Proposition 3.1, Proposition 3.11 and Theorem 3.8), none shared; the change adds, removes or reorders no layer, so the arrangement was not compared again (previous result: largest share Busé–Jouanolou, about 47 of 130 locators; independent).

Research link: the universal resultant and discriminant over `ℤ` are the objects of Jouanolou (1991) and Busé–Jouanolou (2014); Busé–Mourrain (2009) use them for iterated resultants and discriminants, Busé–Dedieu for weight properties in projective enumerative geometry. Rests on the README's References and the texts read.

Scope: mainstream mathematics — headline targets stated in Jouanolou, Adv. Math. 90 (1991), per the bibliographies of three sources read; Busé–Jouanolou, Math. Comput. Sci. 8 (2014), arXiv v1 read; Busé–Mourrain, Math. Comp. 78 (2009), arXiv v2 read. Commutative algebra; no source author matches `kim-em`; lowest rung sits on Tau Ceti's binary resultants.

## Not verifiable

- Jouanolou, *Le formalisme du résultant*, Adv. Math. 90 (1991): paywalled. Step 6 of §2.1 for a general coefficient ring rests on it, as cited through Busé–Jouanolou, Proposition 2.3.
- Busé, RR-5918: not opened again this round; the alternating matrix is the roadmap's own strengthening of the source's statement, proved by the route of §1.3, and was checked by computation.

## Source issues

- none

## For the human reviewers

- none
