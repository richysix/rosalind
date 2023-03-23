#! /usr/bin/env python

''' Script to solve the Rosalind problem with id RNA
https://rosalind.info/problems/rna/ '''

import argparse
import sys

def transcribe(dna):
    rna = dna.replace("T", "U")
    return(rna)

def main(args):
    ''' Main body of code '''
    # read in input
    dna = args.input_file.read().rstrip('\n')
    rna = transcribe(dna)
    print(rna)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, 
        help='Input file with DNA string')
    args = parser.parse_args()
    main(args)
