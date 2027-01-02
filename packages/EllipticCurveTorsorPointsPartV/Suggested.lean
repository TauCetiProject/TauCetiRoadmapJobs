module

public import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.NumberField

/-!
# Elliptic curve torsor points, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headline theorems of the
roadmap that are statable at the pins. None is, for the reasons below, so the file states no
theorem; it pins the library declaration that the last headline concludes about.

The headline theorems, none of them statable at the pins:

* *One field for all requests* (README 3.15(d)): if `S` is suitable for a metrized theta model `E`,
  then `Wide(E, S, u)` holds for all large parameters `u`. It needs the metrized theta model, its
  torus with the action of the automorphisms of `ℂ` and its local metrics `δ_e` and disc functions
  `ρ_e` at the isomorphisms `e : ℂ ≃ ℂ_p` (EllipticCurveEnvironments and its Part II), the canonical
  height of its points (EllipticCurveTorsorPoints 2.4), local differents, inertia subgroups and
  unramified parts at such isomorphisms (LocalDifferentsThroughEmbeddings and its Part II), and,
  built on all of these, the arenas, poles, source fields, readiness and opening units of the
  README. None of these carriers is in Mathlib or Tau Ceti at the pins, and writing them here would
  be a long encoding of the roadmap's whole Layers 1 and 3.
* *Realisation* (README 5.20(a)): a centered arena, a rated catalog, a pole and ready fields give
  `SeedOutput(E, u)`. It needs, beyond the carriers above, switches with their lightness and
  following, realisation over the places above a prime, prepared offsets, twists with their
  centres and the catalog of requests (EllipticCurveTorsorPoints 3.6 and the README's Layers 1, 2
  and 4).
* *The reduction to seeds* (README 5.20(b)–(c)): the failure of `SeedOutput(E, u)` for all large `u`
  (with the approximation property of EllipticCurveTorsorPoints 3.13(d) for (b)) bounds the periods
  of the twists of `E` and gives the finiteness of `Ш_loc(W/ℚ)` for every Weierstrass curve `W`
  over `ℚ` with nonzero discriminant (framed on `E`, for (c)). Its hypothesis is a statement about
  `SeedOutput`, whose carriers are those of the two previous items, and its conclusion is about the
  locally trivial classes of twists of EllipticCurveTorsorPoints 4.14–4.16.
* *Tau Ceti's Ш* (README 5.20(d)): under the hypothesis (H2), that `SeedOutput(E, u)` fails for all
  large `u` for every metrized theta model `E`, Tau Ceti's `WeierstrassCurve.sha` of every
  Weierstrass curve over `ℚ` with nonzero discriminant is finite. The conclusion is statable at the
  pins (the declaration pinned below), but the hypothesis (H2) is not: it quantifies over metrized
  theta models and asserts the failure of `SeedOutput`, both carriers of the previous items.
-/

@[expose] public section

namespace TauCetiRoadmap.EllipticCurveTorsorPointsPartV

/- Tau Ceti's Tate–Shafarevich group of a Weierstrass curve over a number field, whose finiteness
over `ℚ` is the conclusion of README 5.20(d) (through EllipticCurveTorsorPoints 4.16(g)). -/
#check @WeierstrassCurve.sha

end TauCetiRoadmap.EllipticCurveTorsorPointsPartV
