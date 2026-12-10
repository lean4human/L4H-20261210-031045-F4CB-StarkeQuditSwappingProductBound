# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Starke–Basso–Céleri–Maziero conjecture on the improved product bound for qudit entanglement swapping

## Original statement

    Let $d\ge 2$ be an integer. Charlie shares two normalized bipartite pure states with Alice and Bob, with inputs
    $$
    \lvert\xi\rangle_{AC}=\sum_j c_j\lvert j,j\rangle_{AC},\qquad
    \lvert\eta\rangle_{C'B}=\sum_k b_k\lvert k,k\rangle_{C'B}.
    $$
    For a coefficient vector $a$ in Schmidt form, set $E_{\ell_1}(a)=\sum_{j\ne k}|a_ja_k|$, summing over ordered pairs of distinct indices.
    
    Charlie measures $CC'$ in the generalized Bell basis. For outcome $(p,q)$, the unnormalized state of $AB$ is
    $$
    \phi_{pq}=\frac{1}{\sqrt d}\sum_k c_{p+k}b_k\overline{\omega}^{\,qk}\lvert p+k,k\rangle_{AB},
    \qquad \omega=\exp(2\pi i/d),
    $$
    where indices are added modulo $d$. The outcome has probability $P_{pq}=\|\phi_{pq}\|^2$. For $P_{pq}>0$, write $a^{(p,q)}$ for the coefficient vector of $\phi_{pq}/\|\phi_{pq}\|$ in the displayed Schmidt form. The mean output entanglement is $\overline{E}=\sum_{p,q:\,P_{pq}>0}P_{pq}E_{\ell_1}(a^{(p,q)})$, with zero contribution from outcomes of probability zero.
    
    Does the inequality
    $$
    \overline{E}\le \frac{E_{\ell_1}(c)\,E_{\ell_1}(b)}{d-1}
    $$
    hold for every $d\ge 2$ and every pair of inputs as above?

## Source or original work

    Diego S. Starke, Marcos L. W. Basso, Lucas C. Céleri, and Jonas Maziero. “Entanglement swapping for partially entangled qudits and the role of quantum complementarity.” arXiv:2508.00813v2 (2025). DOI 10.48550/arXiv.2508.00813. Section IV.B, “The qutrit case and a conjecture,” p. 8, Eq. (59).

## Definitions and assumptions

    All four subsystems have dimension $d$. The coefficients $c_j,b_k$ are complex and satisfy $\sum_j|c_j|^2=\sum_k|b_k|^2=1$. All indices range over $\{0,\ldots,d-1\}$, with modular indexing. The exponents use representatives in $\{0,\ldots,d-1\}$. The $\ell_1$ entanglement is used in its unscaled convention.
