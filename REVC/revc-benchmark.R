#!/usr/bin/env Rscript

packages <- c('readr', 'stringi', 'stringr', 'purrr', 'Biostrings', 'microbenchmark')
for( package in packages ){
  suppressPackageStartupMessages( suppressWarnings( library(package, character.only = TRUE) ) )
}

string <- 'GAGTGCGTTACCGTTGAGGTAAGCTCGGTACGCCGGAATTAGAACTGGTCTATGCTGCGGGAGGTATTACTGCCACGTATCTGCTTTTCCGTGGGACTCCGCTCCGAAGGACACTCAACTCTATGGTACTTAGAATCGGTCACCCAAGTCCAGTGAGACAAAAAAAAGGTTCGGTACCGACAATTGGCCAGACAGTAGCATTCACACGTAGACGGCCCTAAGCGCCCGGGCGTGTAGCGCATGAGTCAACCGTATCGTATAGAGATTAGCAAGTTATACGTGCAGTCATGCCCCCAAAGGGCTATTTGCTGTATCTTCACGTGGCGTTCAAGCCTTCTCCACGGAACACCCCCCAGTACAAAATTCACGAGAGGAAGTCGTCAGAGGTGTGACCGTCGTGGTTAGGGTAACTCACGCGATTATACCTCGCTTATAGGGCCCGTTTCGGGGGATGGCCTGACGATTAGATGGGCGTGAGGCTCACCAACCTGCTTTTAATCTGAACAGCTACAAAGGACAAAGTTACGAGCCCGTGGAATGCTCACTTGTTCTGAGCTGGGTACCATATGTGTATGAGGACTAACTAGAGTCCCGACTTTACTTTTAAACCGATTGCCCAAAGTTGCTTGCCTGGTTCCACGGGTAAAGAGTGAAGTAAAGATACCGACTTCTCGTCGGGTCGTTCTCCTTGTGCACTACCCAGGTTTACTTGGGTTTTAAGGTTGACACAAGTTAACCTCCTGCGGCTTCAGCGCTAGCGACCAACGGTGCGGACAGTCCCTCTTGCGGGATATACGTAAATTCAAGACTATTGGGCTAAAATTCAGTGGCGCACGCAAATGGCAGGCCCCATGGTACACATTGCCCTATGTGAAAACTTACGTATTTTGTATGGTGCGATCCACTCAGCTCGCTCGCCTAGCTAGATTAT'

complement_chartr <- function(string, from, to){
  chartr(from, to, string)
}
func_tr <- function(string) {
  complement_chartr(string, "ACGT", "TGCA")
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
func_map <- function(string) {
  str_split_1(string, pattern = boundary("character")) |> 
  purrr::map_chr(complement) |> 
  paste(collapse = "")
}

func_biostring <- function(dna_string) {
  reverseComplement(dna_string) |> 
    as.character()
}

bio_string <- DNAString(string)
microbenchmark(func_tr(string), func_biostring(bio_string), func_map(string), times = 100L)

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
