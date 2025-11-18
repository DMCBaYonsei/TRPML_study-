
rm(list = ls())

library(metafor)
library(data.table)
library(org.Hs.eg.db)

setwd("C:/Users/tnrud/Desktop/R_islet/deseq/")

#metal data 넣기
metal_summary = fread("C:/Users/tnrud/Desktop/R_islet/metal/meta_analysis_T2D1.tbl")
metal_summary = data.frame(metal_summary)

#
id_gene = "MCOLN1"
idx1 = match(id_gene, metal_summary$MarkerName)
metal_summary = metal_summary[idx1, ]
summary = metal_summary

#
rownames(summary) = "Meta"
summary$log2FoldChange = metal_summary$Effect
summary$lfcSE = metal_summary$StdErr
summary$pvalue = metal_summary$P.value
summary$baseMean = NA
summary$padj = NA

#
summary$upper = summary$log2FoldChange + 1.96*summary$lfcSE
summary$lower = summary$log2FoldChange - 1.96*summary$lfcSE


#####
library(tidyverse)
#install.packages("gt")
library(gt)

p = summary |>
  ggplot(aes(y = rownames(summary))) + 
  theme_classic()

p = p +
  geom_vline(xintercept = 0, linetype = "dashed", size = 0.3) +
  #geom_hline(yintercept = 0.4, color = "red", linewidth = 2, linetype = "dashed")+
  labs(x = "log2FoldChange", y = "") +
  geom_point(aes(x = summary$log2FoldChange), shape = 23, size = 5, fill = "red") +
  geom_hline(yintercept = 1.8, color = "black")
  #geom_linerange(aes(xmin = summary$lower, xmax = summary$upper))

p = p +
  coord_cartesian(ylim = c(1,2), xlim = c(-2, 1))

p_mid = p +
  theme(axis.line.y = element_blank(),
        axis.ticks.y= element_blank(),
        axis.text.y= element_blank(),
        axis.title.y= element_blank(),
        axis.line.x = element_blank(),
        axis.ticks.x= element_blank(),
        axis.text.x= element_blank(),
        axis.title.x= element_blank())

#p_mid

ggsave("meta.png", width=2.5, height=0.8)