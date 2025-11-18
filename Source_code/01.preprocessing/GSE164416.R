# GSE164416 _ T2D & CTRL

rm(list = ls())

getwd()
setwd("C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/result/")

library(data.table)
library(org.Hs.eg.db)
library(dplyr)

#
id_expr = "GSE164416"

#
geo_path = "C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/source/"
files = list.files(path = geo_path, pattern = id_expr)

#
idx1 = grep("counts", files)
path_expr = paste0(geo_path, files[idx1])
expr = fread(path_expr)
expr = data.frame(expr)

#
#View(expr[1:100, 1:100])

#
idx1 = grep("series", files)
path_sample = paste0(geo_path, files[idx1])
sample = fread(path_sample, fill = T)
sample = sample[c(35, 42, 43, 44), -1]
sample = t(sample)
sample = data.frame(sample)
colnames(sample) = c("sample_title", "sample_source", " sample_organism", "sample_disease")

# sample name을 expr name과 일치시키기 위해서 제거하는 작업 
sample$sample_title = gsub("Islets_", "", sample$sample_title)
sample$sample_title = gsub("_T3cD", "", sample$sample_title)
sample$sample_title = gsub("_T2D", "", sample$sample_title)
sample$sample_title = gsub("_IGT", "", sample$sample_title)
sample$sample_title = gsub("_ND", "", sample$sample_title)
sample$sample_title = gsub("_IFG", "", sample$sample_title)

#
sample$sample_disease = gsub("diabetes status: ", "", sample$sample_disease)
path_storage_sample = paste0(id_expr, "_sample.txt")
write.table(sample, path_storage_sample, sep = "\t", row.names = F)

#
idx1 = match(sample$sample_title, colnames(expr))
expr = expr[, c(1,idx1)]

# Ensebl IDs to gene symbols
entrez2symbol = mapIds(org.Hs.eg.db, keys = as.character(expr[,1]), keytype = "ENSEMBL", column = "SYMBOL")
expr[, 1] = entrez2symbol
expr = expr[!is.na(expr[, 1]), ]

#중복 행을 어떻게 처리해야할지에 대해서
expr = data.frame(expr)
expr = expr[-which(duplicated(expr$ensembl)), ]

#
expr = data.frame(expr, row.names = 1)
path_storage = paste0(id_expr, "_count.txt")
write.table(expr, path_storage, sep = "\t")
