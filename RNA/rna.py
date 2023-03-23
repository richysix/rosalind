#! /usr/bin/env python

''' Script to solve the Rosalind problem with id RNA
https://rosalind.info/problems/rna/ '''

import argparse
import sys

def transcribe(dna, args = None):
    rna = [ "U" if nuc == "T" else nuc for nuc in dna ]
    if args is not None and args.debug:
        print('Results of the list comprehension:')
        print(rna)
    return("".join(rna))

def main(args):
    ''' Main body of code '''
    # read in input
    dna = args.input_file.read().rstrip('\n')
    if args.debug:
        print('Initial DNA string')
        print(dna)
    rna = transcribe(dna)
    if args.debug:
        print('Transcribed RNA string')
    print(rna)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, 
        help='Input file with DNA string')
    parser.add_argument('--debug', action='store_true',
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
