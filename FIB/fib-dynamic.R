#!/usr/bin/env Rscript

library('optparse')

option_list <- list(
  make_option(c("-n", "--months"), action="store", default=5, type = "integer",
              help="Number of months to calculate for [default %default]"),
  make_option(c("-k", "--pairs_per_gen"), action="store", default=3, type = "integer",
              help="Number of rabbit pairs in every generation [default %default]"),
  make_option(c("-d", "--debug"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('\nScript to solve the Rosalind Fibonacci problem', 
              'https://rosalind.info/problems/fib/', sep = "\n")

cmd_line_args <- parse_args(
  OptionParser(
    option_list=option_list,
    description = desc,
    usage = "Usage: %prog [options] input_file" ),
  positional_arguments = 0
)

months <- cmd_line_args$options[['months']]
pairs_per_gen <- cmd_line_args$options[['pairs_per_gen']]
rabbit_pairs <- vector('integer', length = months)
for (month in seq_len(months)) {
  if (month <= 2) {
    rabbit_pairs[month] <- 1
  } else {
    rabbit_pairs[month] <- rabbit_pairs[(month - 1)] + pairs_per_gen*rabbit_pairs[(month - 2)]
  }
}

sprintf('%0.0f\n', rabbit_pairs[months]) |> cat()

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
