#!/usr/bin/env Rscript

library('optparse')
library('rprojroot')
option_list <- list(
  make_option(c("-d", "--debug"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('\nScript to solve the Rosalind HAMM content problem', 
              'https://rosalind.info/problems/hamm/', sep = "\n")
cmd_args <- commandArgs(trailingOnly = TRUE)
if (length(cmd_args) == 0) {
  cmd_args <- file.path(find_root(is_rstudio_project), 'HAMM', 'test-hamm.txt')
}
cmd_line_args <- parse_args(
  OptionParser(
    option_list=option_list,
    description = desc,
    usage = "Usage: %prog [options] input_file" ),
  args = cmd_args,
  positional_arguments = 1
)

packages <- c('tidyverse')
for( package in packages ){
    suppressPackageStartupMessages( suppressWarnings( library(package, character.only = TRUE) ) )
}

dna <- read_lines(cmd_line_args$args[1])
bases <- str_split(dna, pattern = "")
purrr::map2_lgl(bases[[1]], bases[[2]], ~ .x != .y) |> 
  sum() |> 
  cat('\n')

# other ways to write the function that compares the bases
# purrr::map2_lgl(bases[[1]], bases[[2]], function(base1, base2){ base1 != base2 })

# comp <- function(base1, base2){ 
#   base1 != base2 
# }
# purrr::map2_lgl(bases[[1]], bases[[2]], comp)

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
