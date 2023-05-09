# Mendel's First Law

## Problem

Given: Three positive integers k, m, and n, representing a population containing 
k+m+n organisms: 
- k individuals are homozygous dominant for a factor
- m are heterozygous
- n are homozygous recessive.

Return: The probability that two randomly selected mating organisms will 
produce an individual possessing a dominant allele (and thus displaying the 
dominant phenotype). Assume that any two organisms can mate.

### Sample Dataset
    2 2 2

### Sample Output
    0.78333

## Solutions

### R

[iprb.R](iprb.R)

The R solutions uses 3 matrices to represent the probabilities:

1. The probability of choosing each genotype for the first individual of a pair
1. The probability of choosing each genotype for the second individual of a pair depending on what the first genotype is
1. The probability of a pair of genotypes producing offspring with a Dominant allele

e.g. with k = 2, m = 2, n = 2  
The columns and rows are in the order AA, Aa, aa
```math
\begin{bmatrix}
0.3333333 & 0.3333333 & 0.3333333
\end{bmatrix}
\begin{bmatrix}
0.06666667 & 0.13333333 & 0.13333333\\
0.13333333 & 0.05000000 & 0.06666667\\
0.13333333 & 0.06666667 & 0.00000000
\end{bmatrix}
\begin{bmatrix}
1 & 1 & 1\\
1 & 0.75 & 0.5\\
1 & 0.5 & 0
\end{bmatrix}
```

It then multiplies these matrices together and add up all the values to get the overall probability

[iprb-2.R](iprb-2.R)

In the previous version of the script, the probabilities of a dominant allele given 2 genotypes were hard-coded.  
e.g. if either of the genotypes is 'AA', then the probability is 1 etc.

In this version, the probability for each genotype pair is calculated from the genotypes.

### Python

[iprb.py](iprb.py)

This script uses 2 nested loops over the possible genotype combinations and for each combination works out the probability of the individuals being chosen and the probability of an offspring from the cross having a dominant allele. It keeps a running total of the probability.

[iprb-2.py](iprb-2.py)

This is the same variant as above, where a function is used to calculate the probability of a dominant allele given the parental genotypes.
