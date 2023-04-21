#!/usr/bin/env Rscript

library(microbenchmark)
library(ggplot2)
library(rprojroot)
proj_root <- find_root(is_rstudio_project)

fib_dynamic <- function(n, k) {
  rabbit_pairs <- vector('integer', length = n)
  for (month in seq_len(n)) {
    if (month <= 2) {
      rabbit_pairs[month] <- 1
    } else {
      rabbit_pairs[month] <- rabbit_pairs[(month - 1)] + k*rabbit_pairs[(month - 2)]
    }
  }
  return(rabbit_pairs[n])
}

fib_recursive <- function(n, k) {
  if (n <= 2){
    return(1)
  } else {
    return(fib_recursive(n-1, k) + k*fib_recursive(n-2, k))
  }
}

n <- 31
k <- 5

benchmark <- microbenchmark(fib_dynamic(n, k), fib_recursive(n, k), times = 10L)

print(benchmark)

pdf(file = file.path(proj_root, 'FIB', 'fib-benchmarking.pdf'))
autoplot(benchmark)
boxplot(benchmark)
invisible(dev.off())

library(knitr)
cat(kable(summary(benchmark),
          format = 'latex'), 
    file = file.path(proj_root, 'FIB', 'fib-benchmarking-table.tex'))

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
