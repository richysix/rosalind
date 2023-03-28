# Complementing a Strand of DNA

## Problem

Given: A DNA string _s_ of length at most 1000 bp.

Return: The reverse complement _s<sup>c</sup>_ of _s_

## Sample dataset

```
echo "AAAACCCGGT" > revc-test.txt
```

## Sample Output

Output should be a reverse complement version of the input string

ACCGGGTTTT

## R

1. My initial solution, [revc.R](revc.R), reverses the string using `stringi::stri_reverse`, splits it into individual characters with `stringr::str_split_1` and then runs a `complement` function over each individual base using `purrr::map_chr`. Finally the characters are pasted back together.
    
    Next, I searched "reverse complement dna in R" and found two other options.

1. The `chartr` function does the equivalent of the unix `tr` function. [revc-chartr.R](revc-chartr.R)

    e.g.
    ```
        chartr('ACGT', 'TGCA', dna_string)
    ```

    will change all As to Ts, Cs to Gs etc.

1. The `Biostrings` package has a `reverseComplement` function. [revc-biostrings.R](revc-biostrings.R)
    e.g.
    ```
    # create a DNAString object and pipe to reverseComplement
    DNAString(dna_string) |> 
      reverseComplement() |> 
      as.character()
    ```

I also made [revc-benchmark.R](revc-benchmark.R) which is a script to benchmark the three solutions and compare their run times.

                           expr      min        lq       mean    median        uq
                func_tr(string)   18.318   20.3925   71.27335   27.2330   29.7495
     func_biostring(bio_string)  683.784  755.6910  947.58847  827.6795  953.0020
               func_map(string) 4782.306 5098.1570 5827.97181 5649.3375 5915.0495

`chartr` is the fastest, `Biostrings` is ~30x slower and my original solution is ~200x slower.

## Python

My Python solution, [revc.py](revc.py), using slicing to reverse the string

`rev_line = line.rstrip('\n')[::-1]`

and then runs a `complement` function in a list comprehension.

`[ complement(x) for x in rev_line ]`

The `complement` function takes a string (base) and returns the correctly complemented base

```python
def complement(base):
    pattern = 'ACGT'
    replace = 'TGCA'
    for idx, test_base in enumerate(pattern):
        if base == test_base:
            return replace[idx]
    raise KeyError(f'{base} is not one of {pattern}')
```