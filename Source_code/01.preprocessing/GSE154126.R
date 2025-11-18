#GSE154126

rm(list = ls())

getwd()
setwd("C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/result/")

library(data.table)
library(org.Hs.eg.db)

#
id_expr = "GSE154126"

geo_path = "C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/source/"
files = list.files(path = geo_path, pattern = id_expr)

#
idx1 = grep("norm", files)
path_expr = paste0(geo_path, files[idx1])
expr = fread(path_expr)
expr = data.frame(expr)
expr = expr[complete.cases(expr[, 1]), ]
row.names(expr) = expr[, 1]
expr = expr[, -1]

#
sample = expr
sample = t(sample)
sample = sample[, c(1:6)]
sample = data.frame(sample)

expr = expr[-c(1:6), ]

# 특정한 값만 추출하기기
sample = sample[sample$CellType == "beta", ]
sample = sample[sample$condition_age_group == "Adult", ] 
sample = sample[, -c(5,6)]

sample$sample_name = NA
sample$sample_name = row.names(sample)
sample = sample[, c(5,1,2,3,4)]

#
path_storage_sample = paste0(id_expr, "_sample.txt")
write.table(sample, path_storage_sample, sep = "\t", row.names = F)

path_storage = paste0(id_expr, "_count.txt")
write.table(expr, path_storage, sep = "\t")


# expr file에 sample에 관한 data가 다 들어 있음 -> 아래를 실행할 필요 X
idx1 = grep("GPL11154", files)
path_sample = paste0(geo_path, files[idx1])
sample1 = fread(path_sample, fill = T) # sample file을 확인한 이후, 필요한 정보가 어디에 있는지 적어두기

#
idx2 = grep("GPL16791", files)
path_sample = paste0(geo_path, files[idx1])
sample2 = fread(path_sample, fill = T)

# sample1과 sample2가 동일하기 때문에, sample1을 사용할 예정정
sample1 = sample1[c(39, 46, 47, 48, 49, 51, 53), -1] # 필요한 정보가 있는 행
sample1 = t(sample1)
sample1 = data.frame(sample1)
colnames(sample1) = c("sample_title", "sample", "organism", "tissue", "organ", "disease", "cell_type")

# 확인해본 결과 control만 있어서 expr에서 sample을 추출출
sample1$tissue = gsub("tissue: ", "", sample1$tissue)
sample1$organ = gsub("celltype: ", "", sample1$organ)
sample1$disease = gsub("healthcategory: ", "", sample1$disease)
sample1$cell_type = gsub("celltype: ", "", sample1$cell_type)





