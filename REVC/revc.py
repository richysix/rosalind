#! /usr/bin/env python

''' Script for the REVC Rosalind problem '''

import argparse
import sys

def complement(base):
    pattern = 'ACGT'
    replace = 'TGCA'
    for idx, test_base in enumerate(pattern):
        if base == test_base:
            return replace[idx]
    raise KeyError(f'{base} is not one of {pattern}')


def main(args):
    ''' Main body of code '''
    
    # read in input
    for line in args.input_file:
        rev_line = line.rstrip('\n')[::-1]
        revc = ''.join([ complement(x) for x in rev_line ])
    print(revc)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, 
        help='File containing the DNA string to reverse complement')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
