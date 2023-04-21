# Rabbits and Recurrence Relations

## Problem

Given: Positive integers n≤40 and k≤5.

Return: The total number of rabbit pairs that will be present after **n** months, if we begin with 1 pair and in each generation, every pair of reproduction-age rabbits produces a litter of **k** rabbit pairs (instead of only 1 pair).

## Sample Dataset

n = 5, k = 3

## Sample Output

19

## Solutions

### R

1. [fib-dynamic.R](fib-dynamic.R) 
My first solution is a dynamic programming one where the solution is built up using information calculated earlier. 

    ```R
    Rscript fib-dynamic.R -n 31 -k 5
    ```

1. [fib-recursive.R](fib-recursive.R)
The second solution uses a recursive approach, where the `fib` function calls itself to calculate the value for the previous 2 months. The problem with this approach is that without saving the results of previous calculations, the `fib` function is called many times, increasing the runtime of this solution. 

    ```R
    Rscript fib-recursive.R -n 31 -k 5
    ```

#### Benchmarking

[fib-benchmark.R](fib-benchmark.R) compares the runtime of the two solutions.

|expr                 |         min|           lq|        mean |       median |          uq |         max |neval |
|---------------------|------------|-------------|-------------|--------------|-------------|-------------|------|
|fib_dynamic(n, k)    |        5.64|        6.515|  1.59945e+01|       19.4095|       21.596|       30.891| 10 |
|fib_recursive(n, k)  |  1495145.28|  1506401.413|  1.52848e+06|  1509068.0020|  1517513.473|  1680742.218| 10 |

### Python

I implemented the dynamic programming version in Python as well.

1. [fib-dynamic.py](fib-dynamic.py)

