## GSE81608 _ T2D & CTRL

rm(list = ls())

getwd()
setwd("C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/result/")

#install.packages("BiocManager")
#BiocManager::install("org.Hs.eg.db")

library(data.table)
library(org.Hs.eg.db)

#
id_expr = "GSE81608"

#
geo_path = "C:/Users/tnrud/Desktop/NGS/HA_islet_palmitate/source/"
files = list.files(path = geo_path, pattern = id_expr)

#
idx1 = grep("rpkm", files)
path_expr = paste0(geo_path, files[idx1])
expr = fread(path_expr)
expr = data.frame(expr)

# variables of expr가 많기 때문에
View(expr[1:100, 1:100])

#
idx1 = grep("series", files)
path_sample = paste0(geo_path, files[idx1])
sample = fread(path_sample, fill = T) # sample file을 확인한 이후, 필요한 정보가 어디에 있는지 적어두기
sample = sample[c(28, 39, 40, 41, 42, 43), -1] # 필요한 정보가 있는 행
sample = t(sample)
sample = data.frame(sample)
colnames(sample) = c("id", "condition", "age", "ethnicity", "sex", "cell_type")

# chr 형태의 age를 num으로 변경하는 과정
sample$age = gsub("age:", "", sample$age)
sample$age = as.numeric(sample$age)

#
idx1 = grep("F", sample$sex)
sample$sex = 1
sample$sex[idx1] = 2

#
sample$id = gsub("Pancreatic islet cell ", "", sample$id)
sample$id = gsub("s", "S", sample$id)
sample$id = gsub(" ", "_", sample$id)
path_storage_sample = paste0(id_expr, "_sample.txt")
write.table(sample, path_storage_sample, sep = "\t", row.names = F)

#
idx1 = match(sample$id, colnames(expr))
expr = expr[ ,c(1,idx1)]

#
entrez2symbol = mapIds(org.Hs.eg.db, keys = as.character(expr[,1]), keytype = "ENTREZID", column = "SYMBOL")
expr[, 1] = entrez2symbol
expr = expr[!is.na(expr[, 1]), ]

#
expr = data.frame(expr, row.names = 1)
path_storage = paste0(id_expr, "_count.txt")
write.table(expr, path_storage, sep = "\t")
