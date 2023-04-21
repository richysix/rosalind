#! /usr/bin/env python

''' Script for the Rosalind GC problem '''

import argparse
import sys

def calc_gc(sequence):
    return((sequence.count('C') + sequence.count('G'))/len(sequence)*100)

def main(args):
    ''' Main body of code '''
    
    # read in input
    seqs = {}
    for line in args.input_file:
        line = line.rstrip('\n')
        if line[0] == '>':
            seq_id = line[1:]
            seqs[seq_id] = ''
        else:
            seqs[seq_id] = seqs[seq_id] + line
    
    if args.debug:
        print(seqs)
    
    # find sequence with the highest GC
    highest_gc_id = ''
    highest_gc_pc = 0
    for seq_id in seqs.keys():
        gc_pc = calc_gc(seqs[seq_id])
        if args.debug:
            print(f'{seq_id}, {gc_pc}')
        if gc_pc > highest_gc_pc:
            highest_gc_id = seq_id
            highest_gc_pc = gc_pc

    print(highest_gc_id, highest_gc_pc, sep="\n")

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, help='')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
