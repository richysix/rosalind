#! /usr/bin/env python

''' Script purpose '''

import argparse
import sys

def main(args):
    ''' Main body of code '''
    
    # read in input
    dna_1 = args.input_file.readline().rstrip('\n')
    dna_2 = args.input_file.readline().rstrip('\n')
    if args.debug:
        print('dna1 =', dna_1)
        print('dna2 =', dna_2)
    hamm = 0
    for base_1, base_2 in zip(dna_1, dna_2):
        if base_1 != base_2:
            hamm += 1
    
    print(hamm)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, help='')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
