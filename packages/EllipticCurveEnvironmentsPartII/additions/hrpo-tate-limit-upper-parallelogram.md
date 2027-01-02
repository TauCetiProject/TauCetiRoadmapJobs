### 0.36 Tate's limit under an approximate upper parallelogram inequality

Let G be an abelian group, A, B ∈ ℝ, and f : G → ℝ with f(x + y) + f(x − y) ≤ 2f(x) + 2f(y) + A for all x, y ∈ G and 4f(x) − B ≤ f(2x) for all x ∈ G. Then −B ≤ f(2x) − 4f(x) ≤ 3A/2 for every x, so §0.18 applies to f along the doubling map x ↦ 2x with d = 4 and C = max(|B|, 3|A|/2), and Tate's limit q of f is quadratic, q(x + y) + q(x − y) = 2q(x) + 2q(y) for all x, y, with the one-sided bounds f − B/3 ≤ q ≤ f + A/2. In particular A = 0 gives a quadratic q with f − B/3 ≤ q ≤ f.

Route. x = y = 0 gives f(0) ≥ −A/2, and y = x gives f(2x) ≤ 4f(x) − f(0) + A ≤ 4f(x) + 3A/2. The iterates fₙ(x) = 4⁻ⁿf(2ⁿx) converge to q (§0.18), and f_(n+1)(x) − fₙ(x) = 4^(−n−1)(f(2^(n+1)x) − 4f(2ⁿx)) lies in [−B/4^(n+1), (3A/2)/4^(n+1)]; as Σ_(n≥0) 4^(−n−1) = 1/3, summing gives f − B/3 ≤ q ≤ f + A/2. The n-th iterate satisfies the upper inequality with A/4ⁿ in place of A, so q satisfies it with 0. Applied at (x + y, x − y), with q(2x) = 4q(x) (Tau Ceti `TauCeti.tateLimit_comp`), it gives 4q(x) + 4q(y) ≤ 2q(x + y) + 2q(x − y), the reverse inequality, so the parallelogram law holds with equality.

*Needs:* §0.18; real series.

**Checks.**

- On ℤ, f(x) = x² + 1 satisfies both hypotheses with A = −2 and B = 3, each with equality, and q(x) = x² meets both bounds, f − B/3 = x² = f + A/2; with A = −3 the upper hypothesis fails at x = y = 0.
- On ℤ, f(0) = 0 and f(x) = x² + 1 for x ≠ 0 satisfy the hypotheses with A = 0 and B = 3 (not with B = 2: 4f(1) − 2 = 6 > 5 = f(2)); q(x) = x² attains the lower bound f − B/3 at every x ≠ 0, while the cruder bound f − B is not attained.
- A quadratic f satisfies the hypotheses with A = B = 0, and then q = f.
