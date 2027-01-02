module

public import Mathlib.NumberTheory.NumberField.Discriminant.Basic

/-!
# Elliptic curve torsor points, part IV: target signatures

`README.md` is the roadmap; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headline theorems of the
roadmap that are statable there, with only the simple definitions they need.

The headline theorems of the roadmap are:

* *two prescribed reductions* (README 5.21(a)–(b)): the approximation property of
  EllipticCurveTorsorPoints §3.13(d) holds. For a metrized theta model `E`, a finite set `S` of
  primes containing every bad prime, all large parameters `u`, a prime `p ∉ S` with
  `P ≤ log p ≤ 2P`, and a twist `T` killed by some `M` with `p ≤ M`, `log M ≤ P^103` and every
  orbit of its twisted action of size at least `P^(10B)`, the twist has a point of height at most
  `P²/D²` over a number field `K` with `Fine(S, u, p, T, K, ·)`, reducing to the centre plus a
  `D`-torsion point at a fraction `1 − P^(−200)` of the embeddings `K → ℂ_p`; and, for each
  `D`-torsion point `τ`, a point of height at most `X^20·√X` reducing to the centre and to the
  centre plus `τ`, each at a fraction `X^(−40)` of the embeddings;
* *the ordinary request without hardness at every admissible level* (README 5.21(c)): the first
  half of the above without the condition on orbits, at every level `n ≤ D` whose prime factors
  lie in `S`, with height bound `P²/n²` and `n`-torsion in place of `D`-torsion.

Neither headline is statable at the pins, and nothing is stated in their place. The pinned
libraries carry some of the ingredients: Mathlib's Weierstrass curves and their points over `ℂ`,
intermediate fields of `ℂ` over `ℚ`, discriminants and root discriminants of number fields,
different ideals and `ℂ_[p]`, and Tau Ceti's canonical height of a point over a field with
admissible absolute values (`WeierstrassCurve.Affine.Point.canonicalHeight`). They do not carry
the objects the statements are made of:

* metrized theta models, an elliptic curve presented on the torus `T² = (ℝ/ℤ)²` with a metric at
  every place of `ℂ` (EllipticCurveEnvironments §4.11(c));
* twists of such a model: a cocycle on the automorphisms of `ℂ` with values in `T²`, vanishing on
  the fixer of a number field, with a centre at every field isomorphism `ℂ → ℂ_p` subject to two
  laws and a real point, together with the twisted action, the points defined over a subfield,
  "killed by `m`" and hardness (EllipticCurveTorsorPoints §3.6);
* the disc function `ρ_e` at a field isomorphism `e : ℂ → ℂ_p` (EllipticCurveEnvironmentsPartII
  §2.7), in which the reductions are stated;
* the height of a metrized theta model on algebraic points, an adelic sum of Green functions over
  all places of `ℂ` (EllipticCurveTorsorPoints §2.4), whose normalisation the bounds `P²/D²` and
  `X^20·√X` depend on;
* the predicates Input, Fine and Often_K (EllipticCurveTorsorPoints §3.13(a)–(c)), built
  from these and from the local different at a field isomorphism `ℂ → ℂ_p`
  (LocalDifferentsThroughEmbeddings §2.4(a)).

Writing all of these here would be a long encoding of the objects of four other roadmaps, not the
few simple definitions an acceptance test may carry; the headlines become statable once those
roadmaps' declarations are in the pinned libraries. The README's lemmas, Checks and worked examples
stay in the README.
-/

namespace TauCetiRoadmap.EllipticCurveTorsorPointsPartIV

end TauCetiRoadmap.EllipticCurveTorsorPointsPartIV
