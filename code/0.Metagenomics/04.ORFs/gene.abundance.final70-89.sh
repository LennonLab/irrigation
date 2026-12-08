#!/bin/bash
#SBATCH -J gene70
#SBATCH -p general
#SBATCH -o gene.ab3%j.txt
#SBATCH -e gene.ab3%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=20:00:00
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

#mapping生成bam文件
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s88_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s88_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s88_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s89_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s89_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s89_gene.bam

#选择合适的对齐阈值筛选bam文件,过滤对齐的一致性较低的reads
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s01_gene.bam -o ./bam.file/s01_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s02_gene.bam -o ./bam.file/s02_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s03_gene.bam -o ./bam.file/s03_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s04_gene.bam -o ./bam.file/s04_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s05_gene.bam -o ./bam.file/s05_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s06_gene.bam -o ./bam.file/s06_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s07_gene.bam -o ./bam.file/s07_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s08_gene.bam -o ./bam.file/s08_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s09_gene.bam -o ./bam.file/s09_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s10_gene.bam -o ./bam.file/s10_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s11_gene.bam -o ./bam.file/s11_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s12_gene.bam -o ./bam.file/s12_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s13_gene.bam -o ./bam.file/s13_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s14_gene.bam -o ./bam.file/s14_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s15_gene.bam -o ./bam.file/s15_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s16_gene.bam -o ./bam.file/s16_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s17_gene.bam -o ./bam.file/s17_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s18_gene.bam -o ./bam.file/s18_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s19_gene.bam -o ./bam.file/s19_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s20_gene.bam -o ./bam.file/s20_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s21_gene.bam -o ./bam.file/s21_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s22_gene.bam -o ./bam.file/s22_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s23_gene.bam -o ./bam.file/s23_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s24_gene.bam -o ./bam.file/s24_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s25_gene.bam -o ./bam.file/s25_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s26_gene.bam -o ./bam.file/s26_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s27_gene.bam -o ./bam.file/s27_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s28_gene.bam -o ./bam.file/s28_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s29_gene.bam -o ./bam.file/s29_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s30_gene.bam -o ./bam.file/s30_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s31_gene.bam -o ./bam.file/s31_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s32_gene.bam -o ./bam.file/s32_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s33_gene.bam -o ./bam.file/s33_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s34_gene.bam -o ./bam.file/s34_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s35_gene.bam -o ./bam.file/s35_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s36_gene.bam -o ./bam.file/s36_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s37_gene.bam -o ./bam.file/s37_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s38_gene.bam -o ./bam.file/s38_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s39_gene.bam -o ./bam.file/s39_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s40_gene.bam -o ./bam.file/s40_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s41_gene.bam -o ./bam.file/s41_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s42_gene.bam -o ./bam.file/s42_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s43_gene.bam -o ./bam.file/s43_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s44_gene.bam -o ./bam.file/s44_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s45_gene.bam -o ./bam.file/s45_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s46_gene.bam -o ./bam.file/s46_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s47_gene.bam -o ./bam.file/s47_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s48_gene.bam -o ./bam.file/s48_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s49_gene.bam -o ./bam.file/s49_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s50_gene.bam -o ./bam.file/s50_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s51_gene.bam -o ./bam.file/s51_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s52_gene.bam -o ./bam.file/s52_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s53_gene.bam -o ./bam.file/s53_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s54_gene.bam -o ./bam.file/s54_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s55_gene.bam -o ./bam.file/s55_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s56_gene.bam -o ./bam.file/s56_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s57_gene.bam -o ./bam.file/s57_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s58_gene.bam -o ./bam.file/s58_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s59_gene.bam -o ./bam.file/s59_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s60_gene.bam -o ./bam.file/s60_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s61_gene.bam -o ./bam.file/s61_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s62_gene.bam -o ./bam.file/s62_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s63_gene.bam -o ./bam.file/s63_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s64_gene.bam -o ./bam.file/s64_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s65_gene.bam -o ./bam.file/s65_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s66_gene.bam -o ./bam.file/s66_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s67_gene.bam -o ./bam.file/s67_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s68_gene.bam -o ./bam.file/s68_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s69_gene.bam -o ./bam.file/s69_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s70_gene.bam -o ./bam.file/s70_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s71_gene.bam -o ./bam.file/s71_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s72_gene.bam -o ./bam.file/s72_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s73_gene.bam -o ./bam.file/s73_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s74_gene.bam -o ./bam.file/s74_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s75_gene.bam -o ./bam.file/s75_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s76_gene.bam -o ./bam.file/s76_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s77_gene.bam -o ./bam.file/s77_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s78_gene.bam -o ./bam.file/s78_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s87_gene.bam -o ./bam.file/s87_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s88_gene.bam -o ./bam.file/s88_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s89_gene.bam -o ./bam.file/s89_gene_filter.bam -t 24

#选择计算覆盖的方法，输出覆盖率结果文件
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s73_gene_filter.bam > ./abundance/s73_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s74_gene_filter.bam > ./abundance/s74_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s75_gene_filter.bam > ./abundance/s75_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s76_gene_filter.bam > ./abundance/s76_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s77_gene_filter.bam > ./abundance/s77_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s78_gene_filter.bam > ./abundance/s78_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s87_gene_filter.bam > ./abundance/s87_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s88_gene_filter.bam > ./abundance/s88_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s89_gene_filter.bam > ./abundance/s89_gene_rpkm_coverage.csv



