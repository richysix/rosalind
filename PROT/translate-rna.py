#! /usr/bin/env python

''' Script to solve the Rosalind "Translating RNA into Protein" problem '''

import argparse
import sys

def main(args):
    ''' Main body of code '''
    
    # read in aa translation table
    aa_for = {}
    with open(args.translation_table) as f:
        for line in f.readlines():
            codon, aa = line.rstrip().split(" ")
            aa_for[codon] = aa
    if args.debug:
        print(aa_for)

    # read in input
    rna = args.input_file.readline().rstrip('\n')
    aa = []
    for codon_start in range(0,len(rna),3):
        codon = rna[codon_start:(codon_start+3)]
        if codon in aa_for:
            aa.append(aa_for[codon])
            if aa[-1] == "*":
                aa.pop()
                break
        else:
            raise KeyError(f'The codon ({codon}) was not found in the translation table.')

    print("".join(aa))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, 
        help='Input file. Should contain a RNA string')
    parser.add_argument('--translation_table', metavar='FILE',
        type=str, default='aa-translation-table.txt', 
        help='Name of the amino acid translation table')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
