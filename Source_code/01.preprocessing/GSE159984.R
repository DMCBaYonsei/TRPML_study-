# GSE159984 de-t2d

rm(list = ls())

getwd()
setwd("C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/result/")

library(data.table)
library(org.Hs.eg.db)

#
id_expr = "GSE159984"

#
geo_path = "C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/source/"
files = list.files(path = geo_path, pattern = id_expr)

#
idx1 = grep("de-t2d", files)
path_expr = paste0(geo_path, files[idx1])
expr = fread(path_expr)

#
expr = expr[, c(2,3,4,5,6,7,10)]
expr = expr[, c(7,1,2,3,4,5,6)]
expr = data.frame(expr)
  
row_names = make.unique(expr[, 1])
expr = data.frame(expr, row.names = row_names)
expr = expr[, -1]
expr = data.frame(expr)

#
path_storage_deseq = paste0(id_expr, "_deseq2.txt")
write.table(expr, path_storage_deseq, sep = "\t")
