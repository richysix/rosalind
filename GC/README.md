# Computing GC Content

## Problem

Given: At most 10 DNA strings in FASTA format (of length at most 1 kbp each).

Return: The ID of the string having the highest GC-content, followed by the GC-content of that string.

### Sample Dataset

    >Rosalind_6404
    CCTGCGGAAGATCGGCACTAGAATAGCCAGAACCGTTTCTCTGAGGCTTCCGGCCTTCCC
    TCCCACTAATAATTCTGAGG
    >Rosalind_5959
    CCATCGGTAGCGCATCCTTAGTCCAATTAAGTCCCTATCCAGGCGCTCCGCCGAAGGTCT
    ATATCCATTTGTCAGCAGACACGC
    >Rosalind_0808
    CCACCCTCGTGGTATGGCTAGGCATTCAGGAACCGGAGAACGCTTCAGACCAGCCCGGAC
    TGGGAACCTGCGGGCAGTAGGTGGAAT

### Sample Output

    Rosalind_0808
    60.919540

## Solutions

### R

1. [gc.R](gc.R)
The first solution uses the `Biostrings` package to load the sequences from the FASTA file and the `letterFrequency` function to count Cs and Gs.
    ```
    Rscript gc.R rosalind_gc_1_dataset.txt
    ```

1. [gc-2.R](gc-2.R)
This solution reads the data in with `readr::read_lines` and runs a user-defined function (`calc_gc_pc`) on each sequence using `purrr::map_dbl`.
    ```
    Rscript gc-2.R rosalind_gc_1_dataset.txt
    ```

### Python

1. [gc-content.py](gc-content.py)
This solution reads the sequences in and creates a dictionary of sequences. It then iterates through the keys of the dictionary and calculates the GC content, keeping the current values if they are larger than the previous biggest ones.
    ```
    python gc-content.py rosalind_gc_1_dataset.txt
    ```

1. [gc-content-2.py](gc-content-2.py)
This solution calculates the GC content of the sequences as they are read in and stores only those in a dictionary. It then sorted the dictionary items by value (i.e. GC content) and prints out the first tuple in the list.
    ```
    python gc-content-2.py rosalind_gc_1_dataset.txt
    ```
