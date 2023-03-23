#!/usr/bin/env Rscript

library('optparse')

option_list <- list(
  make_option(c("-d", "--debug"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('\nScript to solve the Rosalind RNA problem', 
              'https://rosalind.info/problems/rna/',
              sep = "\n")

cmd_line_args <- parse_args(
  OptionParser(
    option_list=option_list,
    description = desc,
    usage = "Usage: %prog [options] input_file" ),
  positional_arguments = 1
)

if (cmd_line_args$options[['debug']]) {
  print(cmd_line_args)
  stop()
}

library(readr)
library(stringr)

read_lines(cmd_line_args$args[1]) |>
  str_replace_all(fixed("T"), "U") |>
  cat("\n", sep = "")

# # equivalent without pipes
# dna_string <- read_lines(cmd_line_args$args[1])
# rna_string <- str_replace_all(dna_string, fixed("T"), "U")
# cat(rna_string, "\n", sep = "")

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

