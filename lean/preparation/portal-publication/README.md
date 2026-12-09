# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonoptimality of the higher-order qubit Hellinger coefficient (Yang–Xiao–Zhu, after Eq. (65))

## Original statement

    Let \(\iota\) be a finite index type and let \(t\ge 4\). Let \(w:\iota\to\mathbb R\) and \(\psi:\iota\to(\mathrm{Fin}\,2\to\mathbb C)\) form a positively weighted exact complex projective qubit \(t\)-design: every weight is positive, the weights sum to one, every ket is unit, and the entrywise tensor moments agree with the symmetric-projector moments through order \(t\). For unit qubit kets \(x,y\), write \(\rho_z=|z\rangle\langle z|\), \(\epsilon=1-\operatorname{Re}\operatorname{tr}(\rho_x\rho_y)\), and
    \[
    H^2=\sum_{i\in\iota}\left(\sqrt{\operatorname{Re}\operatorname{tr}(\rho_x\,2w_i\rho_{\psi_i})}-\sqrt{\operatorname{Re}\operatorname{tr}(\rho_y\,2w_i\rho_{\psi_i})}\right)^2.
    \]
    Then
    \[
    \frac{163}{480}\epsilon\le H^2\quad\text{and}\quad
    \frac{\epsilon(176-13\epsilon)}{480}\le H^2.
    \]
    Moreover, for every \(k\ge3\) with \(2k-1\le t\), the same design and states satisfy
    \[
    \left(\frac13+\frac1{160}\right)\epsilon\le H^2,
    \]
    and both Born-probability sums are one.

## Source or original work

    Zhiyao Yang, Bowen Xiao, and Huangjun Zhu, Sharp Uniform Fisher Information Bounds from Projective Designs, arXiv:2611.17288v1 (12 November 2026). Proposition 13 and the open optimality question immediately after Eq. (65), with the qubit conclusion formalized by the fixed TrureTuring declaration.

## Definitions and assumptions

    The design is finite and positively weighted. Its weights sum to one, its qubit kets are unit, and its exact tensor-moment identities hold at every order from one through \(t\). The state vectors \(x,y\) are arbitrary unit vectors in \(\mathbb C^2\). The Hellinger quantity is the unhalved squared Hellinger distance used in Eq. (50), and the Born law uses the single-copy effects \(2w_i|\psi_i\rangle\langle\psi_i|\). The higher-order clause assumes \(3\le k\) and \(2k-1\le t\).
