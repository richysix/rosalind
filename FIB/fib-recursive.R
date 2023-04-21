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

fib <- function(n, k) {
  if (cmd_line_args$options[['debug']]) {
    cat('n =', n, '\n')
  }  
  if (n <= 2){
    return(1)
  } else {
    return(fib(n-1, k) + k*fib(n-2, k))
  }
}

sprintf('%0.0f\n', fib(months, pairs_per_gen)) |> cat()

# pairs_rabbits <- rep(0, months)
# pairs_rabbits[1:2] <- 1
# fib_cached <- function(n, k) {
#   if (pairs_rabbits[n] != 0){
#     return(pairs_rabbits[n])
#   } else {
#     pairs_rabbits[n] <- fib_cached(n-1, k) + k*fib_cached(n-2, k)
#     return(pairs_rabbits[n])
#   }
# }
# 
# print(Sys.time())
# sprintf('%0.0f\n', fib_cached(months, pairs_per_gen)) |> cat()
# print(Sys.time())
# warnings()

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
