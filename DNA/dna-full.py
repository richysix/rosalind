#! /usr/bin/env python

''' Script to solve the Rosalind problem with id DNA
https://rosalind.info/problems/dna/ '''

import argparse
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
            sys.exit('One of the nucelotides is not one of A, C, G or T!')
        n_counts[nucleotide] = n_counts[nucleotide] + 1
    return(n_counts)

def main(args):
    ''' Main body of code '''
    
    # read in input
    with open(args.input_file) as in_file:
        for line in in_file:
            counts = count_nucleotides(line.rstrip('\n'))
    
    print(" ".join([ str(counts[nuc]) for nuc in counts.keys() ]))
    # equivalent to
    # nuc_counts = []
    # for nuc in counts.keys():
    #     nuc_counts.append(str(counts[nuc]))
    # print(" ".join(nuc_counts))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=str, default='dna-test.txt', help='Input file')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
