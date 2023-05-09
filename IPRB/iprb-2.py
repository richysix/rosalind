#! /usr/bin/env python

''' Script to solve the Rosalind "Mendel's First Law" problem '''

import argparse
import sys

def prob_of_A(gt1, gt2):
    if gt1 == 'AA' or gt2 == 'AA':
        return(1)
    else:
        A_count = 0
        offspring_count = 0
        for allele1 in gt1:
            for allele2 in gt2:
                if allele1 == 'A' or allele2 == 'A':
                    A_count += 1
                offspring_count += 1
        return(A_count/offspring_count)

def main(args):
    ''' Main body of code '''
    
    # read in input
    gt_frequencies = [ int(x) for x in args.input_file.readline().rstrip('\n').split(" ") ]
    current_freq = gt_frequencies.copy()
    genotypes = ['AA', 'Aa', 'aa']
    p_dom = 0
    for idx1, gt1 in enumerate(genotypes):
        p_gt1 = current_freq[idx1] / sum(current_freq)
        current_freq[idx1] -= 1
        if args.debug:
            print(current_freq)
        for idx2, gt2 in enumerate(genotypes):
            p_gt2 = current_freq[idx2] / sum(current_freq)
            prob_of_A_in_offspring = prob_of_A(gt1, gt2)
            p_dom += p_gt1 * p_gt2 * prob_of_A_in_offspring
            if args.debug:
                print(idx1, gt1, p_gt1, idx2, gt2, p_gt2, p_gt1 * p_gt2, prob_of_A_in_offspring, p_dom)
        current_freq = gt_frequencies.copy()
    
    print(p_dom)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='')
    parser.add_argument('input_file', nargs='?', metavar='FILE',
        type=argparse.FileType('r'), default=sys.stdin, help='')
    parser.add_argument('--debug', action='count', default=0,
        help='Prints debugging information')
    args = parser.parse_args()
    main(args)
