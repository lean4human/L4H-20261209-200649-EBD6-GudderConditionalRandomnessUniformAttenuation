# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does conditional randomness imply uniform attenuation for finite quantum observables?

## Original statement

    Let $H$ be any finite-dimensional complex Hilbert space with identity $I$. Let $A=(A_x)_{x\in\Omega_A}$ and $B=(B_y)_{y\in\Omega_B}$ be finite positive operator-valued measures (POVMs) on $H$ with $m=|\Omega_A|\ge 1$ and $n=|\Omega_B|\ge 1$. Write $E\circ F=E^{1/2}FE^{1/2}$ for the sequential product, where $E^{1/2}$ is the positive square root.
    
    Suppose $A$ and $B$ are conditionally random relative to each other, as in Condition (2).
    
    $$
    \begin{aligned}
    (B\mid A)_y &= \sum_{x\in\Omega_A} A_x\circ B_y = \frac{1}{n}I
    &&\text{for every }y\in\Omega_B,\\
    (A\mid B)_x &= \sum_{y\in\Omega_B} B_y\circ A_x = \frac{1}{m}I
    &&\text{for every }x\in\Omega_A.
    \end{aligned}
    $$
    
    Must each observable uniformly attenuate the other? That is, does Condition (1) hold for every $x\in\Omega_A$ and $y\in\Omega_B$?
    
    $$
    A_x\circ B_y=\frac{1}{n}A_x,\qquad B_y\circ A_x=\frac{1}{m}B_y.
    $$

## Source or original work

    Stan Gudder. Mutually Unbiased Quantum Observables. arXiv:2110.03099v1, 6 October 2021. DOI 10.48550/arXiv.2110.03099. Section 2, p. 6, first paragraph after the proof of Theorem 2.1, specifically the converse of part (i). Conditions (1) and (2) are on p. 5.

## Definitions and assumptions

    Each $A_x$ and $B_y$ is positive semidefinite. The POVM normalizations are $\sum_{x\in\Omega_A} A_x=I$ and $\sum_{y\in\Omega_B} B_y=I$. The question covers general POVMs, including unsharp observables.
