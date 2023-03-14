#!/usr/bin/env Rscript

# Script to solve the DNA Rosalind problem
# https://rosalind.info/problems/dna/

cmd_args <- commandArgs(trailingOnly = TRUE)

library(readr)
library(stringr)

dna_string <- read_lines(cmd_args[1])
nuc_counts <- rep(0, 4)
names(nuc_counts) <- c('A', 'C', 'G', 'T')

for (nuc in names(nuc_counts)) {
  nuc_counts[nuc] = str_count(dna_string, nuc)
}

cat(nuc_counts, "\n")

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

