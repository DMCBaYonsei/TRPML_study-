
rm(list = ls())

library(metafor)
library(data.table)
library(org.Hs.eg.db)

setwd("C:/Users/tnrud/Desktop/R_islet/deseq/")

#
id_expr = "GSE81608"

#
files = list.files(pattern = id_expr)

#
idx1 = grep("_deseq2.txt", files)
summary = fread(files[idx1])
summary = data.frame(summary, row.names = 1)

#
idx2 = "MCOLN1" #MCOLN2 MCOLN3 LAMP1 
idx2 = match(idx2, rownames(summary))
summary = summary[idx2, ]

#
summary$upper = summary$log2FoldChange + 1.96*summary$lfcSE
summary$lower = summary$log2FoldChange - 1.96*summary$lfcSE

#
summary$gene = rownames(summary)
rownames(summary) = id_expr

#
data = summary

#
id_expr = "GSE164416"

#http://127.0.0.1:19811/graphics/plot_zoom_png?width=1041&height=900
files = list.files(pattern = id_expr)

#
idx1 = grep("_deseq2.txt", files)
summary = fread(files[idx1])
summary = data.frame(summary, row.names = 1)

#
idx2 = "MCOLN1"
idx2 = match(idx2, rownames(summary))
summary = summary[idx2, ]

#
summary$upper = summary$log2FoldChange + 1.96*summary$lfcSE
summary$lower = summary$log2FoldChange - 1.96*summary$lfcSE

#
summary$gene = rownames(summary)
rownames(summary) = id_expr

#
data = rbind(data, summary)

#
id_expr = "GSE159984"

#
files = list.files(pattern = id_expr)

#
idx1 = grep("_deseq2.txt", files)
summary = fread(files[idx1])
summary = data.frame(summary, row.names = 1)

#
idx2 = "MCOLN1"
idx2 = match(idx2, rownames(summary))
summary = summary[idx2, ]

#
summary$upper = summary$log2FoldChange + 1.96*summary$lfcSE
summary$lower = summary$log2FoldChange - 1.96*summary$lfcSE

#
summary$gene = rownames(summary)
rownames(summary) = id_expr

#
data = rbind(data, summary)

#
id_expr = "GSE154126"

#
files = list.files(pattern = id_expr)

#
idx1 = grep("_deseq2.txt", files)
summary = fread(files[idx1])
summary = data.frame(summary, row.names = 1)

#
idx2 = "MCOLN1"
idx2 = match(idx2, rownames(summary))
summary = summary[idx2, ]

#
summary$upper = summary$log2FoldChange + 1.96*summary$lfcSE
summary$lower = summary$log2FoldChange - 1.96*summary$lfcSE

#
summary$gene = rownames(summary)
rownames(summary) = id_expr

#
data = rbind(data, summary)

#####
library(tidyverse)
#install.packages("gt")
library(gt)

p = data |>
  ggplot(aes(y = rownames(data))) + 
  theme_classic()

p = p +
  geom_point(aes(x = data$log2FoldChange), shape = 15, size = 2) +
  geom_linerange(aes(xmin = data$lower, xmax = data$upper), size  = 0.5)

p = p +
  geom_vline(xintercept = 0, linetype = "dashed", size = 0.3) +
  geom_hline(yintercept = 4.5, color = "red", linewidth = 0.3, linetype = "dashed")+
  labs(x = "log2FoldChange", y = "")

p = p +
  coord_cartesian(ylim = c(1,4.3), xlim = c(-2, 1))

p_mid = p +
  theme(axis.line.y = element_blank(),
        axis.ticks.y= element_blank(),
        axis.text.y= element_blank(),
        axis.title.y= element_blank(),
        axis.text.x= element_blank(),
        axis.title.x= element_blank())

#
#data$pvalue = round(data$pvalue, digits = 4)
#data$upper = round(data$upper, digits = 1)
#data$lower = round(data$lower, digits = 1)
#data$log2FoldChange = round(data$log2FoldChange, digits = 2)
#data$estimate = paste0(data$log2FoldChange, " (",data$lower," , ",data$upper,")")
                     
#p_left = data |>
#  ggplot(aes(y = rownames(data)))

#p_left = p_left + 
#  geom_text(aes(x = 0, label = rownames(data)), hjust = 0, fontface ="bold", size = 8)

#p_left = p_left + 
#  geom_text(aes(x = 1, label = estimate),
#            hjust = 0, size = 6,
#            fontface = ifelse(data$estimate == "95% CI", "bold", "plain"))+
#  coord_cartesian(ylim = c(1,5), xlim = c(0, 1))
  #geom_hline(yintercept = 5.5, color = "red", linewidth = 2, linetype = "dashed")

#p_left = p_left +
#  theme_void() +
#  coord_cartesian(xlim = c(0,4))

#p_right = data |>
#  ggplot() + 
#  geom_text(aes(x = 0, y = rownames(data), label = data$pvalue),
#            hjust = 0,
#            size = 4,
#            fontface = ifelse(data$pvalue == "p-value", "bold", "plain")) +
#  coord_cartesian(ylim = c(1,5), xlim = c(0, 0.5)) +
#  theme_void()

#p_mid = p_mid +
#  annotate("text", x = -0.5, y = 5.2, label = "p = 0.003", colour = "#ee4035", fontface = "bold") +
#  annotate("text", x = -0.12, y = 4.2, label = "0.513", colour = "#ee4035", fontface = "bold") +
#  annotate("text", x = -0.22, y = 3.2, label = "0.049", colour = "#ee4035", fontface = "bold") +
#  annotate("text", x = -0.6, y = 2.2, label = "0.165", colour = "#ee4035", fontface = "bold") +
#  annotate("text", x = -2.06, y = 1.2, label = "0.06", colour = "#ee4035", fontface = "bold")


#
library(patchwork)

p_mid

ggsave("forest-plot.png", width=2.5, height=2)
