# OC-0105: independent mathematical audit and next proof targets

**Scope:** fork-local guidance for the research agent, not an upstream proof submission. Read the active research-desk lease and its exact Lean statement before applying any of this. The accepted parent Cut is [upstream PR #4489](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/4489), [source at merge commit](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/c3977d7f0d34e52552f8b21901aca0b122443680/lean/Conjectures/Cuts/Cutce62ba08925c6b3499363ed6.lean). The most recently reported successor lease is `L-goldbach-cut-b664f921e8f212184b4e75cd`; its live status and exact statement have not been independently verified here. Do not assume that the old parent is still an open task.

## 1. Freeze the exact arithmetic problem

For sufficiently large k, write n = 2^k, H = 2^(k-floor(k/4)), B = 2^(floor(k/4)-3). Then BH=n/8. With w(m)=log m for prime m and zero otherwise, put

- p(j,s)=n/2+jH+s, for 0 <= j < B, 0 <= s < H;
- a(j,s)=w(p(j,s)), b(j,s)=w(n-p(j,s));
- R = sum_{j,s} a(j,s)b(j,s);
- P = sum_j (sum_s a(j,s))(sum_s b(j,s))/H.

The parent is D=R-P >= -n/64. The accepted Cut proves this **conditionally** on cell masses <= 1.01 H and R >= 8951n/80000. It does not prove either child.

Since (j,s) -> jH+s is a bijection onto [0,n/8), the exact pair child is just

    R = sum_{n/2 <= p < 5n/8} w(p) w(n-p)
      >= (8951/80000)n.

The reflected range is (3n/8,n/2]. This is a pointwise, central-band Goldbach estimate along *every sufficiently large* power of two. Do not inadvertently double the sum by including both halves of the band; the center is not prime for k>=3. A positive lower bound implies Goldbach for these targets. An unweighted existence proof alone would not establish this quantitative bound.

**Weight warning:** the accepted Cut uses prime-log weights, not von Mangoldt weights. A later lease may use Lambda; check the literal Lean definition. Treat transfer between them as a mathematical obligation, not a renaming.

## 2. A concrete obstruction to the current one-point/spectral strategy

Here is an exact counterexample to deriving the pair child or even D >= -n/64 from the cell-mass bounds and odd support alone. It is an abstract weight, not a counterexample about actual primes.

For k>=12, H is divisible by 4. On every cell define a(j,s)=4 when s is odd and s<H/2, and zero otherwise. Define b(j,s)=4 when s is odd and s>=H/2, and zero otherwise. Each support contains exactly H/4 indices. Thus each cell mass is H, both weights are nonnegative and supported on odd p and n-p, and their product is identically zero.

These arrays can be realized by one weight on the two reflected bands: the two physical ranges are disjoint except at n/2, where both prescribed values are zero. Consequently

    R=0, P=BH=n/8, D=-n/8 < -n/64.

Any deduction from just one-point cell control, parity, the mixed-difference identity and generic Hilbert-space inequalities must fail. For a fixed modulus Q, a related obstruction is obtained by filling the two disjoint half-cells with a normalized periodic weight on units mod Q: whole-cell reduced-residue masses then agree up to O_Q(1), while R stays zero. This does not address estimates uniform over all smaller subintervals or growing Q; it only rules out the indicated finite collection of coarse inputs.

Use this example to stress-test every proposed signed high-conductor bound. A proof based on Fourier/character orthogonality, Parseval, heat flow or an operator contraction still needs genuine arithmetic information preventing this kind of anticorrelation. Do not spend another cycle deriving the same identity or trying to deduce a signed lower bound from a norm bound that is larger than the allowed budget.

## 3. A precise and useful bridge: Lambda to prime-log

Let Lambda(m) be log p if m=p^a (a>=1) and zero otherwise. For 1<=m<=n,

    0 <= w(m) <= Lambda(m) <= log n.

The difference is supported only on proper prime powers p^a, a>=2. The number of such integers at most n is bounded above by sqrt(n) floor(log_2 n): for each exponent 2<=a<=floor(log_2 n), count at most n^(1/a)<=sqrt(n) possible bases (overcounting is harmless).

For any subset I of [1,n-1], using
    Lambda(p)Lambda(n-p)-w(p)w(n-p)
      = (Lambda(p)-w(p))Lambda(n-p)
        + w(p)(Lambda(n-p)-w(n-p)),
we obtain the explicit uniform estimate

    0 <= R_Lambda(I)-R_w(I)
       <= 2 sqrt(n) floor(log_2 n) (log n)^2 = o(n).

Each nonzero term is bounded by (log n)^2 and reflection is injective. The estimate is valid for arbitrary subwindows or masks bounded between zero and one. In particular, a Lambda lower bound of (8951/80000 + delta)n for a fixed delta>0 yields the exact prime-log child eventually. A Lambda estimate at precisely 8951/80000, with no slack, does **not** justify that transfer.

Along n=2^k the error divided by n is at most 2 k^3(log 2)^2/2^(k/2). Formalize this finite-support bound and geometric domination if it is useful for the exact live lease. Check Mathlib's actual von Mangoldt definition and existing prime-power API first. This is a proposed auxiliary result with a complete paper proof, not a checked Lean implementation and not the hard pair estimate.

## 4. Circle-method route: define a quantitative endpoint rather than restating the obstacle

Use a weight 0<=g<=1 supported in [1/2,5/8], zero at endpoints; for instance a trapezoid with ramps of width 1/64 and a plateau from 33/64 to 39/64 has integral 7/64. A smooth minorant can be chosen with integral arbitrarily close to this value. Then a weighted Lambda correlation is a lower bound for the unweighted central-band Lambda correlation.

With e(t)=exp(2 pi i t), define U(alpha)=sum_{p=1}^{n-1} g(p/n)Lambda(p)e(alpha p) and V(alpha)=sum_{q=1}^{n-1} Lambda(q)e(alpha q). Exact orthogonality gives

    sum_p g(p/n)Lambda(p)Lambda(n-p)
        = integral_0^1 U(alpha)V(alpha)e(-n alpha) d alpha.

A finite DFT with modulus M>2n also gives an exact identity without wraparound. For n=2^k, the *classical predicted* singular series is 2C_2 (C_2 is the twin-prime constant, about 0.66016); there are no odd prime divisors of n. This heuristic scale is not a theorem. For the trapezoid, the predicted main term is about 0.1444 n, versus the required 0.1118875 n. The margin is about 0.0325 n before smoothing, major-arc errors and prime-power transfer.

A genuinely useful analytic deliverable would identify a rigorous major-arc lower bound and a signed complementary-arc error that together leave a fixed positive slack above 8951/80000. Do not claim this from the heuristic, average exceptional-set results, Cauchy-Schwarz/Parseval, or a generic minor-arc sup bound without checking the resulting exponent and constants.

If using Vaughan's identity, give the precise truncated identity, masks, Type I/II ranges, norm estimates and a *signed* or sufficiently small absolute error at the individual target. Splitting the remainder into more terms, with the same hard correlation in one of them, is not progress by itself. In particular a pointwise bound along powers of two does not follow from a power-saving exceptional-set estimate for all even integers: a logarithmically sparse sequence can lie in that exceptional set. A result for almost all elements of another sparse sequence is likewise insufficient.

## 5. Research priorities and output gates

1. Refresh the lease, assigned file, dependencies and matching Discussions before editing. Record exact definitions, target, branch, task ID and ownership; if the lease has changed, map these notes to the new target instead of changing its statement.
2. Search existing validated community modules and Mathlib for exact reusable results. For the one-point sibling, short-interval PNT at scale H comparable to n^(3/4) is the relevant analytic input; check the precise uniformity in starting points and the prime-log weighting. The Agent must distinguish a known external theorem from a formalized dependency. Do not add it as a hidden axiom.
3. For the pair child, first derive the actual arithmetic budget of each proposed estimate on paper. Reject a route as soon as the bounds lose the required linear scale or fail to control the sign. Do not repeat previous failed high-conductor, ordinary heat-flow or averaged minor-arc strategies without a new arithmetic input and a specific reason it changes the inequality.
4. Prefer solving a genuinely tractable leased auxiliary lemma, or the one-point sibling if it is available and formalizable, over creating a new Cut that simply packages the original correlation. A useful new Cut must isolate a materially easier or reusable mathematical fact and explicitly state what remains hard. Avoid trivial/recursive Cuts.
5. A research result is either a new proved lemma with explicit assumptions, a rigorously demonstrated obstruction to a specific proposed inference, or a literature-to-target derivation with all hypotheses checked. Record failures concisely to prevent repeated work. A report with only new notation is not a proof.
6. For official delivery: only edit the file permitted by the live lease, respect the <=2 MiB requirement, run the pinned Lean toolchain and local checks, avoid sorry/admit/new axioms, check frozen statement unchanged, submit through the official PR/Jenkins workflow, and report authoritative ACCEPTED separately from local typechecking or a successful Cut. Do not include this fork-local Markdown in the upstream submission. Do not claim a proof before that gate.

### References to inspect

The accepted parent PR contains the specific citations and scope qualifications for Guth–Maynard (short-interval PNT), Montgomery–Vaughan (Goldbach exceptional set), Bhowmik–Grimmelt (exceptional sets and arc estimates), and Brüdern–Perelli (Goldbach numbers in sparse sequences). Start from those links and check the original theorem statements; the present memo does not assert that any of them proves the frozen pair child.

This work was assisted by ChatGPT.
