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

# #
geo_path = "C:/Users/tnrud/Desktop/R_palmitate/deseq/"
files = list.files(path = geo_path, pattern = "deseq2")

for(i in 1:length(files)){
  print(i)
  summary = read.table(paste0(geo_path, files[i]), sep = "\t")
  summary$marker = rownames(summary)
  summary$effect = summary$log2FoldChange
  summary$stderr = summary$lfcSE
  summary = summary[, c("marker", "effect", "stderr")]
  summary = summary[complete.cases(summary), ]
  file_storage = gsub("deseq2", "metal", files[i])
  write.table(summary, file_storage, sep = "\t", row.names = F, quote = F)
}
# 
# files = list.files(pattern = "limma")
# for(i in 1:length(files)){
#   summary = read.table(files[i])
#   summary$marker = rownames(summary)
#   summary$effect = summary$logFC
#   summary$stderr = summary$logFC/summary$t
#   summary = summary[, c("marker", "effect", "stderr")]
#   summary = summary[complete.cases(summary), ]
#   file_storage = gsub("limma", "metal", files[i])
#   write.table(summary, file_storage, sep = "\t", row.names = F, quote = F)
# }
