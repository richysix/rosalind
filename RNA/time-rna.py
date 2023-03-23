#! /usr/bin/env python

''' Compare two functions for transcribing a DNA string to RNA '''

import timeit

from rna_replace import transcribe as t_replace
from rna import transcribe as t_list_comp

dna = open('rosalind_rna_1_dataset.txt').read().rstrip('\n')
t1 = timeit.repeat(lambda: t_replace(dna), number = 10000)
t2 = timeit.repeat(lambda: t_list_comp(dna), number = 10000)

print(f'Replace - Min: {min(t1)}, Mean: {sum(t1)/len(t1)}, Max = {max(t1)}')
print(f'List comprehension - Min: {min(t2)}, Mean: {sum(t2)/len(t2)}, Max = {max(t2)}')
