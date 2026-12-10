# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating function and recurrence conjectures for folded-grid rectangles (OEIS A096222)

## Original statement

    For each nonnegative integer $n$, consider the rectangular array of unit squares with side lengths
    
    $$r_n=2^{\lfloor n/2\rfloor},\qquad s_n=2^{\lceil n/2\rceil}.$$
    
    Let $a(n)$ be the number of grid-aligned rectangular placements in this array. Equivalently, count all pairs of endpoint pairs $((x_0,x_1),(y_0,y_1))$ of integers satisfying
    
    $$0\le x_0<x_1\le r_n,\qquad 0\le y_0<y_1\le s_n.$$
    
    Placements with different endpoints are distinct.
    
    Prove both of Colin Barker's conjectures on this count from OEIS A096222.
    
    1. The ordinary generating function is
    
    $$\sum_{n\ge 0} a(n)X^n=\frac{1-3X-9X^2+24X^3}{(1-2X)(1-4X)(1-8X^2)}.$$
    
    2. For every integer $n\ge 4$, the recurrence is
    
    $$a(n)=6a(n-1)-48a(n-3)+64a(n-4).$$

## Source or original work

    Colin Barker, conjecture block dated February 4, 2020, OEIS A096222, revision 13 (July 19, 2020), FORMULA; sequence submitted by Bill Liebeskind on July 29, 2004.

## Definitions and assumptions

    All natural indices, including zero, are used. The generating function is an identity in the ring of formal power series $\mathbb{Q}[[X]]$. Its denominator has constant term one and is invertible. The recurrence uses signed integer arithmetic.
