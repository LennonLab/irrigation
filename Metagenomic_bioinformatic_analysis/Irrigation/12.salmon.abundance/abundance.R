#!/usr/bin/env Rscript
library(argparser, quietly=TRUE)# Create a parser
p <- arg_parser("Draw figure for tpm matrix")

# Add command line arguments
p <- add_argument(p, "tpm", help="input: gene tpm matrix", type="character" )
p <- add_argument(p, "sample_info", help="input: sample.txt ", type="character" )
p <- add_argument(p, "output", help="output prefix", type="character")


# Parse the command line arguments
argv <- parse_args(p)

expfile <- argv$tpm
sampfile <- argv$sample_info
outpre <- argv$output


expfile <- "./unigenens.tpm"
sampfile <- "../../P2.Taxonomic_profiling/01.taxon/sample.txt"
outpre <- "test"

gene_exp <- read.delim(expfile , row.names=1)
sample_info <- read.delim(sampfile, header=FALSE)

#去掉低丰度基因
gene_exp <- gene_exp[rowSums(gene_exp>1)>2, ] 

rownames(sample_info) <- sample_info$V2

library(pheatmap)
library(tidyverse)
library(RColorBrewer)

## 丰度热图
if (nrow(gene_exp) < 1000) {
pdf(paste(outpre, "heatmap.pdf", sep = "."), width = 7, height = 10)
pheatmap(log10(gene_exp + 1),
         show_rownames = F,
         show_colnames = T,
         cluster_rows = T,
         cluster_cols = F,
         border_color = NA,
        # scale = 'row',
         )
dev.off()

}



## 相关性分析
exp_cor <- cor(gene_exp,
	method ="pearson" # “pearson”, “kendall”, “spearman”
)

pdf(paste(outpre, "cor.pdf", sep = "."))
pheatmap(exp_cor,
        show_rownames = T,
        show_colnames = T,
        cluster_rows = F,
        cluster_cols = F,
        display_numbers = T,
        number_color = "black"
        )
dev.off()

pdf(paste(outpre, "cor-cluster.pdf", sep = "."))
pheatmap(exp_cor,
         show_rownames = T,
         show_colnames = T,
         cluster_rows = T,
         cluster_cols = T,
         display_numbers = T,
         number_color = "black"
)
dev.off()




gnum <- length(levels(as.factor(sample_info$V1)))

Colors <- c()
for ( color in c("Set1", "Set2", "Set3", "Dark2", "Paired")) {
  Colors <- c( Colors, brewer.pal(8, color))
}


data <- gather(gene_exp, key = "sample", value = "TPM")

## 箱线图

pdf(paste(outpre, "boxplot.pdf", sep = "."), width = 10, height = 7)
ggplot(data , aes( sample , log10(TPM+1) )) +
        geom_boxplot(aes(fill = sample), outlier.shape = 21) +
        theme_test() 

dev.off()


## 密度分布图
pdf(paste(outpre, "density.pdf", sep = "."),width = 10, height = 7)

ggplot(data, aes(log10(TPM+1)) ) +
  geom_density(alpha = 0.4, aes(color = sample ) ) +
  theme_test() 
dev.off()

## pca分析
library(PCAtools)

sample_info <- sample_info[colnames(gene_exp),]

p <- pca(gene_exp,metadata = sample_info,scale=T)
pdf(paste(outpre, "pca.pdf", sep = "."))
biplot(p, 
       x = 'PC1',                 # x 轴
       y = 'PC2',                 # y 轴
       colby = 'V1',              # 颜色映射
      # shape = 'stage',          # 形状映射
       legendPosition = 'right',  # 图例位置
       lab =  # 样本名称显示
       )+
       scale_color_manual(values = Colors[1:length(unique(sample_info$V1))] )+
       theme_test() +
       labs(
         color = NULL
       )
dev.off()

