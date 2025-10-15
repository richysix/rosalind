#!/usr/bin/env Rscript

library('optparse')

option_list <- list(
  make_option("--aa_table", action="store", type='character', 
              default='PROT/aa-translation-table.txt',
              help="Print extra output [default %default]"),
  make_option(c("-d", "--debug"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('Script to solve the Rosalind problem', 
              '"Translating RNA into Protein"', sep = "\n")


library('rprojroot')
if (interactive()) {
  cmd_args <- file.path(find_root(is_rstudio_project), 'PROT', 'rna-test.txt')
} else {
  cmd_args <- commandArgs(trailingOnly = TRUE)
}

cmd_line_args <- parse_args(
  OptionParser(
    option_list=option_list,
    description = desc,
    prog = 'translate-rna.R',
    usage = "Usage: %prog [options] input_file" ),
  args = cmd_args,
  positional_arguments = 1
)

packages <- c('tidyverse')
for( package in packages ){
    suppressPackageStartupMessages( suppressWarnings( library(package, character.only = TRUE) ) )
}

# open amino acid translation table
aa_data <- 
  read_delim(cmd_line_args$options[['aa_table']], delim = " ",
             col_names = FALSE, show_col_types = FALSE)
amino_acids <- aa_data[[2]]
names(amino_acids) <- aa_data[[1]]

rna <- read_lines(cmd_line_args$args[1])

codons <- stringr::str_sub(rna, start = seq(1, str_length(rna), 3), end = seq(3, str_length(rna), 3))

map_chr(codons, ~ amino_acids[.x]) |> 
  paste0(collapse = "") |> 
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
