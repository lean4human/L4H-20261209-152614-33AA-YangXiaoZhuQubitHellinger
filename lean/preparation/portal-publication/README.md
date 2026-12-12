# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Improved Hellinger lower bounds for exact qubit designs

## Original statement

    Let \(\iota\) be a finite index type and let \(t\ge 4\). Let \(w:\iota\to\mathbb R\) and \(\psi:\iota\to(\mathrm{Fin}\,2\to\mathbb C)\) form a positively weighted exact complex projective qubit \(t\)-design: every weight is positive, the weights sum to one, every ket is unit, and the weighted tensor moments through order \(t\) equal the corresponding symmetric-subspace projector divided by the moment order plus one. For unit qubit kets \(x,y\), write \(\rho_z=|z\rangle\langle z|\), \(\epsilon=1-\operatorname{Re}\operatorname{tr}(\rho_x\rho_y)\), and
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

    Trureturing contributors, Hellinger separation for exact qubit designs. Theorems one point three and one point five in the fixed Blueprint and their accompanying Lean proofs establish the qubit bounds and both Born normalizations. Zhiyao Yang, Bowen Xiao and Huangjun Zhu give the design and distance conventions and the odd-order baseline in Sharp Uniform Fisher Information Bounds from Projective Designs. The first preprint version, dated November twelfth, twenty twenty-six, asks about the general bound after equation sixty-five.

## Definitions and assumptions

    The design is finite and positively weighted. Its weights sum to one, its qubit kets are unit, and its weighted tensor moment at each order from one through \(t\) equals the corresponding symmetric-subspace projector divided by the moment order plus one. The state vectors \(x,y\) are arbitrary unit vectors in \(\mathbb C^2\). The Hellinger quantity is the unhalved squared Hellinger distance used in Eq. (50), and the Born law uses the single-copy effects \(2w_i|\psi_i\rangle\langle\psi_i|\). The higher-order clause assumes \(3\le k\) and \(2k-1\le t\).

## Source attribution

Authors: Trureturing contributors

Location: Theorems one point three and one point five in the fixed Blueprint chapter Hellinger separation for exact qubit designs, with their accompanying Lean proofs.

Registration kind: `written-result`

Zhiyao Yang, Bowen Xiao and Huangjun Zhu proved the odd-order baseline in proposition thirteen and asked about its optimality in the stated dimension range. Trureturing contributors proved the improved linear and polynomial qubit bounds from fourth-order exactness, including the higher-order qubit clause and both Born normalizations.

Previous manuscript commit: `aa5cf937cbbed18f5e8635d20f479cd2d87d23ae`

## 中文题名

精确量子比特设计的改进 Hellinger 下界

## 中文题面

设 \(\iota\) 是有限指标类型，且 \(t\ge4\)。令 \(w:\iota\to\mathbb R\) 与 \(\psi:\iota\to(\mathrm{Fin}\,2\to\mathbb C)\) 构成正权精确复射影量子比特 \(t\)-设计，即每个权重为正、权重和为一、每个量子比特 ket 为单位向量，并且从一阶到 \(t\) 阶的加权张量矩各等于相应的对称子空间投影除以矩阶数加一。对任意单位量子比特 ket \(x,y\)，记 \(\rho_z=|z\rangle\langle z|\)、\(\epsilon=1-\operatorname{Re}\operatorname{tr}(\rho_x\rho_y)\)，并令
\[
H^2=\sum_{i\in\iota}\left(\sqrt{\operatorname{Re}\operatorname{tr}(\rho_x\,2w_i\rho_{\psi_i})}-\sqrt{\operatorname{Re}\operatorname{tr}(\rho_y\,2w_i\rho_{\psi_i})}\right)^2
\]。
则下列两个不等式均成立
\[
\frac{163}{480}\epsilon\le H^2\qquad
\frac{\epsilon(176-13\epsilon)}{480}\le H^2
\]。
此外，对每个满足 \(k\ge3\) 且 \(2k-1\le t\) 的 \(k\)，同一设计和态还满足
\[
\left(\frac13+\frac1{160}\right)\epsilon\le H^2
\]，
且两组 Born 概率之和都等于一。

## 中文假设

设计是有限的正权设计，权重和为一，每个量子比特 ket 是单位向量，并且从一阶到 \(t\) 阶的加权张量矩各等于相应的对称子空间投影除以矩阶数加一。态向量 \(x,y\) 是 \(\mathbb C^2\) 中任意单位向量。Hellinger 量采用公式 (50) 中未除以二的平方 Hellinger 距离，Born 定律使用单拷贝效应 \(2w_i|\psi_i\rangle\langle\psi_i|\)。高阶子句假设 \(3\le k\) 且 \(2k-1\le t\)。

## 中文来源说明

Trureturing 贡献者在固定版 Blueprint 的《Hellinger separation for exact qubit designs》中给出定理一点三和一点五及对应的 Lean 证明，确立量子比特下界和两组 Born 概率的归一化。Zhiyao Yang、Bowen Xiao 和 Huangjun Zhu 在《Sharp Uniform Fisher Information Bounds from Projective Designs》中给出设计与距离的定义及奇数阶基准。二零二六年十一月十二日发布的预印本第一版在第六十五式后询问一般下界的最优性。

## Mathematical value

Fourth-order exactness yields a uniform qubit coefficient larger than one third by one one-hundred-sixtieth. The polynomial bound is stronger than this linear bound at strictly intermediate infidelities. The result covers the higher-order qubit range of proposition thirteen.

## 中文价值说明

四阶精确性使量子比特情形的统一系数比三分之一高出一百六十分之一。不保真度严格介于零与一之间时，多项式下界强于该线性下界。结果覆盖命题十三的高阶量子比特情形。
