#Making commend for cmd

rm(list = ls())

library(data.table)
library(org.Hs.eg.db)
library(Orthology.eg.db)
#library(WGCNA)
library(DESeq2)

wd = "C:/Users/tnrud/Desktop/R_palmitate/metal/"
setwd("C:/Users/tnrud/Desktop/R_palmitate/metal/")

#METAL = "C:/metal/metal"
#
command = NULL
# candidate = c("GSE156109_metal.txt", 
#               "GSE144709_metal.txt", 
#               "GSE196704_metal.txt",
#               "GSE159984_metal.txt",
#               "GSE162876_fpc_metal.txt",
#               "GSE176042_metal.txt")
candidate = c("GSE156109_metal.txt", 
              "GSE144709_metal.txt", 
              "GSE196704_metal.txt",
              "GSE159984_metal.txt")

for(i in 1:length(candidate)){
  if(i == 1){
    candidate.i = candidate[i]
    command.i = paste0(
      "MARKER marker
EFFECT effect
SCHEME STDERR
STDERR stderr
SEPARATOR TAB
PROCESS ", wd, candidate.i, "\n")
    command = paste0(command, command.i)
    
  } else {
    candidate.i = candidate[i]
    command.i = paste0(
      "MARKER marker
EFFECT effect
STDERR stderr
SEPARATOR TAB
PROCESS ", wd, candidate.i, "\n")
    command = paste0(command, command.i)
    
    
  }
}

command_final = paste0(
  "OUTFILE ",  wd, "meta_analysis_", "palmitate", " .tbl
ANALYZE")
command = paste0(command, command_final)
write.table(command, "command_palmitate.txt", quote = F, row.names = F, col.names = F)

