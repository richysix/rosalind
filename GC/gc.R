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

packages <- c('Biostrings', 'tidyverse')
for( package in packages ){
    suppressPackageStartupMessages( suppressWarnings( library(package, character.only = TRUE) ) )
}

# read in fasta file
DNA_seqs <- readDNAStringSet(cmd_line_args$args[1])
gc_stats <- tibble(name = names(DNA_seqs),
       seq_length = width(DNA_seqs),
       gc = as.vector(letterFrequency(DNA_seqs, letters = c('CG')))) |> 
  mutate(gc_pc = gc/seq_length*100) |> 
  arrange(desc(gc_pc))

pull(gc_stats, name) |> 
  magrittr::extract(1) |> 
  cat('\n')
pull(gc_stats, gc_pc) |> 
  magrittr::extract(1) |> 
  cat('\n')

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
