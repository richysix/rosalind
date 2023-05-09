#!/usr/bin/env Rscript

library('optparse')

option_list <- list(
  make_option(c("-d", "--debug"), action="store_true", default=FALSE,
              help="Print extra output [default %default]")
)

desc <- paste('\nScript to solve the Rosalind "Mendel\'s First Law" problem', sep = "\n")

library('rprojroot')
if (any(commandArgs() == '--interactive')) {
  cmd_args <- file.path(find_root(is_rstudio_project), 'IPRB', 'test-iprb.txt')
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

packages <- c('tidyverse', 'magrittr')
for( package in packages ){
    suppressPackageStartupMessages( suppressWarnings( library(package, character.only = TRUE) ) )
}

prob_of_A_in_offspring <- function(gt1, gt2) {
  if (gt1 == 'AA' || gt2 == 'AA') {
    return(1)
  } else {
    alleles1 <- str_split_1(gt1, "")
    alleles2 <- str_split_1(gt2, "")
    A <- matrix(0, nrow = length(alleles1),
                ncol = length(alleles2)) |> 
      magrittr::set_colnames(alleles1) |> 
      magrittr::set_rownames(alleles2)
    for (i in seq_along(alleles1)) {
      if (rownames(A)[i] == 'A') {
        A[i,] <- 1
      }
    }
    for (j in seq_along(alleles2)) {
      if (colnames(A)[j] == 'A') {
        A[,j] <- 1
      }
    }
    return(sum(A)/length(A))
  }
}

gts <- c('AA', 'Aa', 'aa')
frequencies <- read_lines(cmd_line_args$args[1])[1] |> 
  str_split_1(" ") |> 
  as.integer() |> 
  magrittr::set_names(gts)

gt_probs_1 <- frequencies / sum(frequencies)

gt_probs_2 <- matrix(NA_real_, nrow = 3, ncol = 3) |> 
  magrittr::set_colnames(gts) |> 
  magrittr::set_rownames(gts)
prob_of_A <- matrix(NA_real_, nrow = 3, ncol = 3) |> 
  magrittr::set_colnames(gts) |> 
  magrittr::set_rownames(gts)

for (i in seq_along(gts)) {
  gt <- gts[i]
  new_freq <- frequencies
  new_freq[gt] <- new_freq[gt] - 1
  gt_probs_2[i,] <- new_freq / sum(new_freq)
  
  for(j in seq_along(gts)) {
    gt2 <- gts[j]
    prob_of_A[i,j] <- prob_of_A_in_offspring(gt, gt2)
  }
}

(gt_probs_1 * gt_probs_2 * prob_of_A) |> 
  sum() |> 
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
