#! /usr/bin/env python

''' Script for the Rosalind GC problem '''

import argparse
import sys

def main(args):
    ''' Main body of code '''
    
    # read in input
    seq_info = {}
    seq_id = ''
    seq_len = 0
    gc_count = 0
    for line in args.input_file:
        line = line.rstrip('\n')
        if line[0] == '>':
            if seq_id != '':
                seq_info[seq_id] = gc_count/seq_len*100
                seq_len = 0
                gc_count = 0
            seq_id = line[1:]
        else:
            seq_len = seq_len + len(line)
            gc_count = gc_count + line.count('C') + line.count('G')
    # remember to add the info for the last sequence
    seq_info[seq_id] = gc_count/seq_len*100
    
    if args.debug:
        print(seq_info)
    
    # find sequence with the highest GC
    sorted_list = sorted(seq_info.items(), key=lambda item: item[1],
                         reverse=True)
    print(sorted_list[0][0], sorted_list[0][1], sep="\n")

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, help='')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
