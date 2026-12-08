#!/bin/bash
#SBATCH -J gene.ab
#SBATCH -p general
#SBATCH -o gene.ab3%j.txt
#SBATCH -e gene.ab3%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=12:00:00
#SBATCH --mem 300G
#SBATCH -A r00324

#从ORFs或去冗余的氨基酸序列中提取代表性（核苷酸/氨基酸）序列，生成fasta文件
export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
##前期total.gene.fa已经去冗余了，所以这里用amino_rename.faa分析
#seqkit seq -n ./dereplication/amino_rename.faa > ./dereplication/gene_rep.txt
#sed -i ' s/ //g' ./dereplication/gene_rep.txt
#seqkit grep -f ./dereplication/gene_rep.txt nucl_rename.fnn > ./dereplication/gene_rep.fa

#mapping前代表性核苷酸序列建立索引
export PATH=$PATH:/N/project/luojp_CNH2/applications/bwa
export PATH=$PATH:/N/project/luojp_CNH2/applications/samtools-1.11
export PATH=$PATH:/geode2/home/u050/luojip/Quartz/applications/coverm
#mapping前代表性核苷酸序列建立索引
#bwa index -p ./index/gene_rep ./dereplication/gene_rep.fa

#选择合适的对齐阈值筛选bam文件,过滤对齐的一致性较低的reads
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s02_contigs.bam -o ./bam.file/s02_gene_filter.bam -t 24
