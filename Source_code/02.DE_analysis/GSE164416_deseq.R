#GSE164416 _ T2D & CTRL

rm(list = ls())

getwd()
setwd("C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/result/")

library(data.table)
library(org.Hs.eg.db)
library(DESeq2)

#
id_expr = "GSE164416"

#
files = list.files(pattern = id_expr)

#
idx1 = grep("count", files)
idx2 = grep("sample", files)

#
expr = fread(files[idx1])
expr = data.frame(expr, row.names = 1)

#
sample = read.table(files[idx2], header = T)

#
idx1 = grep("Pancreatic islets",sample$sample_source)
sample = sample[idx1, ]
expr = expr[, idx1]

#
idx.c = grep("ND", sample$sample_disease)
idx.d = grep("T2D", sample$sample_disease)

#
id.c = sample$sample_title[idx.c]
id.d = sample$sample_title[idx.d]

# Deseq
expr_dds = expr[, c(id.c, id.d)]

#expression 비교하기 위해서 expr_dds 저장
path_storage_expr_dds = paste0(id_expr, "_expr_dds.txt")
write.table(expr_dds, path_storage_expr_dds, sep = "\t", row.names = T)

disease = c(rep(0, length(id.c)), rep(1, length(id.d)))
design = model.matrix(~ disease)
rownames(design) = colnames(expr_dds)

# Deseq
expr_dds = round(expr_dds, 0) + 1

dds = DESeqDataSetFromMatrix(countData = expr_dds,
                             colData = design,
                             design = ~ disease)
dds = DESeq(dds)

result = data.frame(results(dds))
result_path = paste0(id_expr, "_deseq2.txt")
write.table(result, result_path, sep = "\t")


