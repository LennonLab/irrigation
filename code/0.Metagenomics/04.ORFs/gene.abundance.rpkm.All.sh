#!/bin/bash
#SBATCH -J gene_abund3
#SBATCH -p general
#SBATCH -o gene_abund3%j.txt
#SBATCH -e gene_abund3%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=96:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

#mapping生成bam文件
export PATH=$PATH:/geode2/home/u050/luojip/Quartz/applications/coverm
#选择合适的对齐阈值筛选bam文件,过滤对齐的一致性较低的reads
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/bam_all/all_gene.bam -o /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/bam_all/all_gene_filter.bam -t 24

#选择计算覆盖的方法，输出覆盖率结果文件; methods 默认就是 mean 结果输出
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/bam_all/all_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/all_gene_rpkm_coverage.csv
