# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chu et al.’s Schreier-type multiset recurrence for (s, p, q) = (2, 1, 4)

## Original statement

    Let $a_n=|\mathcal{A}^{(2)}_{1,4,n}|$ count the admissible submultisets below. Verify the initial values $(a_1,a_2,a_3,a_4,a_5)=(1,3,8,18,41)$ and prove that for every $n\ge 6$,
    
    $$a_n=3a_{n-1}-3a_{n-2}+3a_{n-3}+2a_{n-4}+a_{n-5}.$$

## Source or original work

    Chu, Geng, King, Miller, Tresch and Vasseur, Linear Recurrences from Counting Schreier-Type Multisets, §5, item 3. arXiv v1 and the Integers edition give the same data and conjectured recurrence.

## Definitions and assumptions

    For each positive integer $n$, the ground multiset contains two copies of each integer from $1$ to $n-1$ and one copy of $n$. An admissible submultiset $F$ contains $n$ and satisfies $|F|\le 4\min F$. The size $|F|$ counts multiplicities. Each distinct submultiset is counted once. The sequence starts at $n=1$ and the signed recurrence is an identity in $\mathbb{Z}$.
