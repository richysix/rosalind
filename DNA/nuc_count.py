#! /usr/bin/env python

import sys
 
def count_nucleotides( counts, line ):
    for nuc in line:
        if nuc == 'A':
            counts['A'] += 1
        if nuc == 'C':
            counts['C'] += 1
        if nuc == 'G':
            counts['G'] += 1
        if nuc == 'T':
            counts['T'] += 1
    return counts

if __name__ == '__main__':
    seq_file = open(sys.argv[1])
    
    counts = { 'A':0, 'C':0, 'G':0, 'T':0 };
    for line in seq_file:
        counts = count_nucleotides( counts, line.upper() )
    
    # print totals
    print(counts['A'], counts['C'], counts['G'], counts['T'])
