# Transcribing DNA into RNA

## Problem

## Sample dataset

```
echo "GATGGAACTTGACTACGTAAATT" > rosalind_rna_test.txt
```

## Sample Output

Output should the string with all the Ts replaced by Us

GAUGGAACUUGACUACGUAAAUU

## R

The [solution](rna.R) uses `stringr::str_replace_all` to replace all 'T's with 'U's.
I have also included the script containing the code for my default R script (Rscript-optparse.R). 

To have this code included in all new R documents using Rstudio, put your code in a file named

`~/.config/rstudio/templates/default.R` on Unix/Mac
`~/AppData/Roaming/RStudio/templates/default.R` on Windows

## Python

I did two python solutions, one using the `replace` method and one using a list comprehension, because I want to practice them. Then I wondered if there was a difference in how long each one took to run, so I tested them, using the `time-rna/py` script. The `replace` solution is 50x faster than the list comprehension.
