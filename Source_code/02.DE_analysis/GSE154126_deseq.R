#GSE154126 deseq _ T2D&ctrl

rm(list = ls())

getwd()
setwd("C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/result/")

#install.packages("BiocManager")
#BiocManager::ienstall("org.Hs.eg.db")

library(data.table)
library(org.Hs.eg.db)
library(DESeq2)

#
id_expr = "GSE154126"

#
files = list.files(pattern = id_expr)

#
idx1 = grep("count", files)
idx2 = grep("sample", files)

#
expr = fread(files[idx1])
expr = data.frame(expr, row.names = 1)

#
sample = read.table(files[idx2], header =  T)

#
idx.c = grep("Control", sample$condition_health_status)
idx.d = grep("T2D", sample$condition_health_status)

#
id.c = sample$sample_name[idx.c]
id.d = sample$sample_name[idx.d]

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


