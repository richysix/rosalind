#!/usr/bin/env Rscript

library('optparse')

option_list <- list(
  make_option(c("-d", "--debug"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('\nScript to solve the Rosalind RNA problem', 
              'https://rosalind.info/problems/revc/',
              sep = "\n")

# use a test file for interactive use
library('rprojroot')
if (length(commandArgs(trailingOnly = TRUE)) == 0) {
  cmd_args <- file.path(find_root(is_rstudio_project), 'REVC', 'revc-test.txt')
} else {
  cmd_args <- commandArgs(trailingOnly = TRUE)
}
cmd_line_args <- parse_args(
  OptionParser(
    option_list=option_list,
    description = desc,
    usage = "Usage: %prog [options] input_file" ),
  args = cmd_args,
  positional_arguments = 1
)

packages <- c('readr', 'stringi', 'stringr', 'purrr')
for( package in packages ){
    suppressPackageStartupMessages( suppressWarnings( library(package, character.only = TRUE) ) )
}

complement <- function(base){
  complements <- c("A" = "T",
                   "C" = "G",
                   "G" = "C",
                   "T" = "A")
  for (x in names(complements)) {
    if(base == x){
      return(complements[x] |> unname())
    }
  }
}
read_lines(cmd_line_args$args[1]) |>
  stri_reverse() |> 
  str_split_1(pattern = boundary("character")) |> 
  purrr::map_chr(complement) |> 
  paste(collapse = "") |> 
  cat("\n", sep = "")

# read_lines(cmd_line_args$args[1]) |>
#   stri_reverse() |> 
#   str_replace_all(c(fixed("A"),fixed("C"), fixed("G"), fixed("T")),
#                   c("T", "C", "G", "A"))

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
