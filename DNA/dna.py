#! /usr/bin/env python

''' Script to solve the Rosalind problem with id DNA
https://rosalind.info/problems/dna/ '''

import sys

def count_nucleotides(dna_string):
    n_counts = {
        'A': 0,
        'C': 0,
        'G': 0,
        'T': 0
    }
    for nucleotide in dna_string:
        if nucleotide not in n_counts.keys():
            msg = f'Nucleotide = "{nucleotide}": not one of A, C, G or T!'
            sys.exit(msg)
        n_counts[nucleotide] = n_counts[nucleotide] + 1
    return(n_counts)

# read in input
input_filename = sys.argv[1]
with open(input_filename) as in_file:
    for line in in_file:
        counts = count_nucleotides(line.rstrip('\n'))

print(" ".join([ str(counts[nuc]) for nuc in counts.keys() ]))
# equivalent to
# nuc_counts = []
# for nuc in counts.keys():
#     nuc_counts.append(str(counts[nuc]))
# print(" ".join(nuc_counts))
