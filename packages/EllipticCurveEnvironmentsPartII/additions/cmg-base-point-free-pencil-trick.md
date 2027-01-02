### 3.10 The base-point-free pencil trick

Under `hF`, let `D` and `E` be divisors and `s, t ∈ L(D)` not both zero, and let `B` be the base divisor of the pencil they span: the largest divisor with `s, t ∈ L(D − B)`, that is `B(P) = D(P) + min(ord_P s, ord_P t)` with the order of `0` read as `+∞`; it is effective, and no place `P` has `s, t ∈ L(D − B − P)`. (a) The sequence `0 → L(E − D + B) → L(E)² → L(D + E)`, with `c ↦ (tc, −sc)` and `(a, b) ↦ sa + tb`, is exact: the first map is injective and its image is the kernel of the second. (b) Hence the image of `(a, b) ↦ sa + tb` has dimension `2ℓ(E) − ℓ(E − D + B)`, and when `B = 0` (no place `P` has `s, t ∈ L(D − P)`) the map is onto `L(D + E)` if and only if `ℓ(D + E) = 2ℓ(E) − ℓ(E − D)`. (c) *Genus one.* With `hex`, `g = 1` and `B = 0`: if `deg D ≥ 1` and either `deg E > deg D`, or `deg E = deg D` and `E − D` is not principal, then the map is onto. No hypothesis on `k` enters (a) and (b).

Route. (a) If `sa + tb = 0` with `a, b ∈ L(E)`, put `c = a/t` if `t ≠ 0` and `c = −b/s` if `t = 0` (then `s ≠ 0` and `a = 0`); when `s ≠ 0 ≠ t` the two expressions agree. At a place `P` one of `ord_P s`, `ord_P t` equals `B(P) − D(P)`, and the corresponding expression gives `ord_P c ≥ −E(P) + D(P) − B(P)`; so `c ∈ L(E − D + B)` and `(a, b) = (tc, −sc)`. Conversely `tc, sc ∈ L(E)` for such `c`, as `s, t ∈ L(D − B)`, and `s·tc − t·sc = 0`; the first map is injective as `s` or `t` is nonzero. (b) Rank–nullity on the finite-dimensional `L(E)²`, its image lying in `L(D + E)`. (c) In genus one with exact constants, `ℓ(A) = deg A` for `deg A ≥ 1` (Tau Ceti `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`), and `ℓ(A) = 0` for a divisor `A` of degree `0` that is not principal (a nonzero `f ∈ L(A)` has `(f) + A ≥ 0` of degree `0`, so `A = −(f)`); in both cases `ℓ(E − D) = deg E − deg D`, and `ℓ(D + E) = deg D + deg E = 2 deg E − (deg E − deg D)`.

The statements are `pencilTrick_kernel_iff` for (a), with `B` given by its two defining properties, and `pencilTrick_surjective_of_genus_eq_one` for (c).

*Needs:* Tau Ceti Riemann–Roch spaces, their finite dimension, principal divisors and genus-one Riemann–Roch (`TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`); Mathlib rank–nullity.

**Checks.**

- For `s = 1`, `t = z` transcendental and `D = (z)_∞`, the pencil has `B = 0`; with exact constants (`hex`) and in the range `deg(E − D) ≥ 2g − 1`, Riemann–Roch gives `ℓ(D + E) = 2ℓ(E) − ℓ(E − D)`, and (b) recovers Tau Ceti's `TauCeti.mem_riemannRochSpace_add_poles_iff`: every element of `L(E + (z)_∞)` is `a + zb` with `a, b ∈ L(E)`.
- In genus one with `E = D`, `ℓ(E − D) = ℓ(0) = 1`, and the image has dimension `2 deg D − 1`, one less than `ℓ(2D) = 2 deg D`: the condition that `E − D` is not principal cannot be dropped.
- For `s = 0` and `t ≠ 0`, `B = D + (t)` and `L(E − D + B) = L(E + (t))` is the set of `c` with `tc ∈ L(E)`; the kernel of `(a, b) ↦ tb` is `L(E) × 0`, the image of `c ↦ (tc, 0)`, as (a) says.
