#! /usr/bin/env python

''' Script to solve the Rosalind FIB problem '''

import argparse
import sys

def main(args):
    ''' Main body of code '''
    
    # read in input
    line = args.input_file.readline().rstrip('\n')
    n, k = [int(x) for x in line.split(" ")]

    if args.debug:
        print(f'Number of months = {n}\nNumber of rabbit pairs per generation = {k}')
    rabbit_pairs = []
    for i in range(n):
        if i < 2:
            rabbit_pairs.append(1)
        else:
            rabbit_pairs.append(rabbit_pairs[i-1] + k*rabbit_pairs[i-2])
    print(f'Number of pairs at month {n} = {rabbit_pairs[-1]}')

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, help='')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
