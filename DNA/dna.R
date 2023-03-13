#!/usr/bin/env Rscript

# AUTHOR
#
# Richard White <rich@buschlab.org>
#
# COPYRIGHT AND LICENSE
#
# This software is Copyright (c) 2023. Queen Mary University of London.
#
# This is free software, licensed under:
#
#  The GNU General Public License, Version 3, June 2007

library('optparse')

option_list <- list(
  make_option(c("-v", "--verbose"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('Script to solve the DNA Rosalind problem', 
              'https://rosalind.info/problems/dna/', sep = "\n")

cmd_args <- commandArgs(trailingOnly = TRUE)
if (length(cmd_args) == 0){
  cmd_args <- c('dna-test.txt')
}
cmd_line_args <- parse_args(
  OptionParser(
    option_list=option_list, prog = 'dna.R',
    description = desc,
    usage = "Usage: %prog [options] input_file" ),
  args = cmd_args,
  positional_arguments = 1
)

library(readr)
library(stringr)

dna_string <- read_lines(cmd_line_args$args[1])
nuc_counts <- rep(0, 4)
names(nuc_counts) <- c('A', 'C', 'G', 'T')

for (nuc in names(nuc_counts)) {
  nuc_counts[nuc] = str_count(dna_string, nuc)
}

cat(nuc_counts, "\n")
