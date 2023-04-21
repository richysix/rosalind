#!/usr/bin/env Rscript

library('optparse')

option_list <- list(
  make_option(c("-d", "--debug"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('\nScript to solve the Rosalind GC content problem', 
              'https://rosalind.info/problems/gc/', sep = "\n")

library('rprojroot')
if (length(commandArgs(trailingOnly = TRUE)) == 0) {
  cmd_args <- file.path(find_root(is_rstudio_project), 'GC', 'gc-test.fasta')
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

packages <- c('tidyverse')
for( package in packages ){
    suppressPackageStartupMessages( suppressWarnings( library(package, character.only = TRUE) ) )
}

seqs <- list()
for (line in read_lines(cmd_args[1])) {
  if (grepl("^>", line)) {
    seq_id <- sub(">", "", line)
    seqs[[seq_id]] <- character()
    i <- 1
  } else {
    seqs[[seq_id]][i] <- line
    i <- i + 1
  }
}

seqs <- purrr::map(seqs, paste0, collapse = "")

calc_gc_pc <- function(dna) {
  gc_count <- 0
  bases <- stringr::str_split_1(dna, pattern = "")
  for (base in bases) {
    if (base == 'C' | base == 'G') {
      gc_count <- gc_count + 1
    }
  }
  return(gc_count/length(bases))
}

gc_content <- purrr::map_dbl(seqs, calc_gc_pc) |> 
  sort(decreasing = TRUE)

cat(names(gc_content[1]), gc_content[1]*100, sep = '\n')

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
