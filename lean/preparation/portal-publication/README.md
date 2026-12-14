# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are the higher odd-order Hellinger bounds for projective designs sharp?

## Original statement

    For integers \(d\ge2\) and \(k\ge3\), let \(b_{d,k}\) be the coefficient from Proposition 13, given by
    \[
    b_{d,k}=\frac13\left(1-\frac{(d-2)_{k-1}}{\binom{k+2}{3}(d+1)_{k-1}}\right),\qquad
    (a)_j=\prod_{\ell=0}^{j-1}(a+\ell),\quad (a)_0=1.
    \]
    Let
    \[
    B_{d,k}=\inf_{\substack{t\ge 2k-1,\ E\in\mathcal E_t(d)\\ \rho,\sigma\in\mathcal P(\mathbb C^d),\ \rho\ne\sigma}}
    \frac{H^2(p_\rho,p_\sigma)}{\epsilon(\rho,\sigma)}.
    \]
    Here \(\mathcal E_t(d)\) is the class of finite positively weighted exact complex projective \(t\)-designs and \(\mathcal P(\mathbb C^d)\) is the set of pure-state density matrices. Proposition 13 proves \(B_{d,k}\ge b_{d,k}\). Is \(B_{d,k}=b_{d,k}\) for every pair of integers \(d\ge2\) and \(k\ge3\)?

## Source or original work

    Zhiyao Yang, Bowen Xiao and Huangjun Zhu, Sharp Uniform Fisher Information Bounds from Projective Designs, arXiv:2611.17288v1, 12 November 2026. Section V.A, printed page 12, immediately after equation (65). Section VI, printed page 15, asks again whether the odd-order Hellinger bounds can be improved beyond third order.

## Definitions and assumptions

    Let \(d,k\) be integers with \(d\ge2\) and \(k\ge3\). For every integer \(t\ge 2k-1\), consider all finite weighted complex projective \(t\)-designs \(E=\{(w_i,\phi_i)\}_{i\in I}\) in \(\mathbb C^d\), where \(\phi_i=|\psi_i\rangle\langle\psi_i|\) for unit kets \(\psi_i\), \(w_i>0\), and \(\sum_i w_i=1\). For \(1\le s\le t\), exactness means
    \[
    \sum_{i\in I} w_i\phi_i^{\otimes s}=\frac{P_{\mathrm{sym}}^{(s)}}{\binom{d+s-1}{s}},
    \]
    where \(P_{\mathrm{sym}}^{(s)}\) is the orthogonal projection onto the symmetric tensors in \((\mathbb C^d)^{\otimes s}\). The associated finite rank-one measurement has effects \(d w_i\phi_i\) and Born probabilities \(p_{\rho,i}=\operatorname{tr}(d w_i\phi_i\rho)\). For pure states \(\rho,\sigma\), use the unhalved squared Hellinger distance and the pure-state infidelity
    \[
    H^2(p_\rho,p_\sigma)=\sum_{i\in I}(\sqrt{p_{\rho,i}}-\sqrt{p_{\sigma,i}})^2,\qquad
    \epsilon(\rho,\sigma)=1-\operatorname{tr}(\rho\sigma).
    \]

## Source attribution

Authors: Zhiyao Yang, Bowen Xiao, Huangjun Zhu

Location: Section V.A, printed p. 12, sentence after Eq. (65); Section VI, printed p. 15

Registration kind: `open-question`

Yang, Xiao and Zhu proved the uniform lower bound and posed the sharpness question. Trureturing contributors established a fourth-order qubit refinement that improves the coefficient by one one-hundred-sixtieth in dimension two at every higher odd order. This suffices to refute universal optimality.

Previous manuscript commit: `6bc5e21f5f805c92c34f86bc033943ee77aa3da3`

## 中文题名

高于三阶的奇数阶射影设计 Hellinger 下界是否总是最优？

## 中文题面

对整数 \(d\ge2\) 和 \(k\ge3\)，记命题 13 的系数为 \(b_{d,k}\)，其表达式为
\[
b_{d,k}=\frac13\left(1-\frac{(d-2)_{k-1}}{\binom{k+2}{3}(d+1)_{k-1}}\right),\qquad
(a)_j=\prod_{\ell=0}^{j-1}(a+\ell),\quad (a)_0=1.
\]
记
\[
B_{d,k}=\inf_{\substack{t\ge 2k-1,\ E\in\mathcal E_t(d)\\ \rho,\sigma\in\mathcal P(\mathbb C^d),\ \rho\ne\sigma}}
\frac{H^2(p_\rho,p_\sigma)}{\epsilon(\rho,\sigma)}.
\]
其中 \(\mathcal E_t(d)\) 是有限正权精确复射影 \(t\)-设计的集合，\(\mathcal P(\mathbb C^d)\) 是纯态密度矩阵的集合。命题 13 已证明 \(B_{d,k}\ge b_{d,k}\)。是否对每一对整数 \(d\ge2\)、\(k\ge3\)，都有 \(B_{d,k}=b_{d,k}\)？

## 中文假设

设 \(d,k\) 为整数，\(d\ge2\)、\(k\ge3\)。对每个整数 \(t\ge2k-1\)，考虑 \(\mathbb C^d\) 中所有有限正权复射影 \(t\)-设计 \(E=\{(w_i,\phi_i)\}_{i\in I}\)。其中 \(\phi_i=|\psi_i\rangle\langle\psi_i|\)，\(\psi_i\) 为单位 ket，\(w_i>0\)，且 \(\sum_i w_i=1\)。对 \(1\le s\le t\)，精确性要求
\[
\sum_{i\in I} w_i\phi_i^{\otimes s}=\frac{P_{\mathrm{sym}}^{(s)}}{\binom{d+s-1}{s}},
\]
其中 \(P_{\mathrm{sym}}^{(s)}\) 是 \((\mathbb C^d)^{\otimes s}\) 中对称张量子空间的正交投影。对应的有限秩一测量具有测量效应 \(d w_i\phi_i\)，其 Born 概率为 \(p_{\rho,i}=\operatorname{tr}(d w_i\phi_i\rho)\)。对纯态 \(\rho,\sigma\)，采用未除以二的平方 Hellinger 距离与纯态不保真度
\[
H^2(p_\rho,p_\sigma)=\sum_{i\in I}(\sqrt{p_{\rho,i}}-\sqrt{p_{\sigma,i}})^2,\qquad
\epsilon(\rho,\sigma)=1-\operatorname{tr}(\rho\sigma).
\]

## 中文来源说明

Zhiyao Yang、Bowen Xiao 和 Huangjun Zhu，《Sharp Uniform Fisher Information Bounds from Projective Designs》，arXiv:2611.17288v1，2026 年 11 月 12 日。印刷第 12 页第 V.A 节式（65）后提出原问，印刷第 15 页第 VI 节再次询问三阶以上的奇数阶 Hellinger 下界能否改进。

## Mathematical value

The question asks whether Proposition 13 gives the best uniform guarantee for distinguishing distinct pure states in every dimension and at every higher odd design order.

## 中文价值说明

原问考察命题十三在每个维数和每个高于三阶的奇数设计阶上，是否都给出区分不同纯态的最佳统一保证。
