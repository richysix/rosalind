# Counting Point Mutations

## Problem

Given: Two DNA strings s and t of equal length (not exceeding 1 kbp).

Return: The Hamming distance dH(s,t)

### Sample Dataset

    GAGCCTACTAACGGGAT
    CATCGTAATGACGGCCT

### Sample Output
    7

## Solutions

### R

[hamm.R](hamm.R)

This uses one of the [`map2`](https://purrr.tidyverse.org/reference/map2.html) family of functions from the [`purrr`](https://purrr.tidyverse.org/) package to iterate over two lists in parallel

### Python

[hamm.py](hamm.py)

This uses the [`zip()`](https://docs.python.org/3/library/functions.html?highlight=zip#zip) function to create an iterator of tuples of the corresponding base in each sequence.

