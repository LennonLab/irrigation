#!/bin/bash
#SBATCH -J gene.ab
#SBATCH -p general
#SBATCH -o gene.ab3%j.txt
#SBATCH -e gene.ab3%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=96:00:00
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
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s02_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s02_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s02_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s39_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s39_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s39_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s56_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s56_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s56_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s57_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s57_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s57_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s58_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s58_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s58_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s59_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s59_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s59_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s60_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s60_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s60_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s61_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s61_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s61_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s62_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s62_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s62_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s63_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s63_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s63_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s64_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s64_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s64_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s65_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s65_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s65_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s66_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s66_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s66_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s67_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s67_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s67_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s68_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s68_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s68_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s69_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s69_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s69_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s88_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s88_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s88_gene.bam
bwa mem -t 24 ./index/gene_rep /N/project/luojp_CNH2/metagenomic01/02.cleandata/s89_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/s89_paired_R2.clean.fq.gz|samtools sort -O bam -@ 24 -o - > ./bam.file/s89_gene.bam

#选择合适的对齐阈值筛选bam文件,过滤对齐的一致性较低的reads
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s01_contigs.bam -o ./bam.file/s01_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s02_contigs.bam -o ./bam.file/s02_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s03_contigs.bam -o ./bam.file/s03_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s04_contigs.bam -o ./bam.file/s04_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s05_contigs.bam -o ./bam.file/s05_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s06_contigs.bam -o ./bam.file/s06_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s07_contigs.bam -o ./bam.file/s07_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s08_contigs.bam -o ./bam.file/s08_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s09_contigs.bam -o ./bam.file/s09_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s10_contigs.bam -o ./bam.file/s10_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s11_contigs.bam -o ./bam.file/s11_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s12_contigs.bam -o ./bam.file/s12_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s13_contigs.bam -o ./bam.file/s13_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s14_contigs.bam -o ./bam.file/s14_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s15_contigs.bam -o ./bam.file/s15_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s16_contigs.bam -o ./bam.file/s16_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s17_contigs.bam -o ./bam.file/s17_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s18_contigs.bam -o ./bam.file/s18_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s19_contigs.bam -o ./bam.file/s19_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s20_contigs.bam -o ./bam.file/s20_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s21_contigs.bam -o ./bam.file/s21_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s22_contigs.bam -o ./bam.file/s22_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s23_contigs.bam -o ./bam.file/s23_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s24_contigs.bam -o ./bam.file/s24_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s25_contigs.bam -o ./bam.file/s25_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s26_contigs.bam -o ./bam.file/s26_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s27_contigs.bam -o ./bam.file/s27_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s28_contigs.bam -o ./bam.file/s28_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s29_contigs.bam -o ./bam.file/s29_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s30_contigs.bam -o ./bam.file/s30_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s31_contigs.bam -o ./bam.file/s31_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s32_contigs.bam -o ./bam.file/s32_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s33_contigs.bam -o ./bam.file/s33_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s34_contigs.bam -o ./bam.file/s34_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s35_contigs.bam -o ./bam.file/s35_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s36_contigs.bam -o ./bam.file/s36_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s37_contigs.bam -o ./bam.file/s37_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s38_contigs.bam -o ./bam.file/s38_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s39_contigs.bam -o ./bam.file/s39_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s40_contigs.bam -o ./bam.file/s40_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s41_contigs.bam -o ./bam.file/s41_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s42_contigs.bam -o ./bam.file/s42_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s43_contigs.bam -o ./bam.file/s43_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s44_contigs.bam -o ./bam.file/s44_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s45_contigs.bam -o ./bam.file/s45_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s46_contigs.bam -o ./bam.file/s46_gene_filter.bam -t 24
coverm filter --min-read-percent-identity 0.95 --min-read-aligned-percent 0.75 -b ./bam.file/s47_contigs.bam -o ./bam.file/s47_gene_filter.bam -t 24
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
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s01_gene_filter.bam > ./abundance/s01_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s02_gene_filter.bam > ./abundance/s02_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s03_gene_filter.bam > ./abundance/s03_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s04_gene_filter.bam > ./abundance/s04_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s05_gene_filter.bam > ./abundance/s05_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s06_gene_filter.bam > ./abundance/s06_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s07_gene_filter.bam > ./abundance/s07_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s08_gene_filter.bam > ./abundance/s08_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s09_gene_filter.bam > ./abundance/s09_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s10_gene_filter.bam > ./abundance/s10_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s11_gene_filter.bam > ./abundance/s11_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s12_gene_filter.bam > ./abundance/s12_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s13_gene_filter.bam > ./abundance/s13_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s14_gene_filter.bam > ./abundance/s14_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s15_gene_filter.bam > ./abundance/s15_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s16_gene_filter.bam > ./abundance/s16_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s17_gene_filter.bam > ./abundance/s17_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s18_gene_filter.bam > ./abundance/s18_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s19_gene_filter.bam > ./abundance/s19_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s20_gene_filter.bam > ./abundance/s20_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s21_gene_filter.bam > ./abundance/s21_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s22_gene_filter.bam > ./abundance/s22_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s23_gene_filter.bam > ./abundance/s23_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s24_gene_filter.bam > ./abundance/s24_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s25_gene_filter.bam > ./abundance/s25_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s26_gene_filter.bam > ./abundance/s26_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s27_gene_filter.bam > ./abundance/s27_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s28_gene_filter.bam > ./abundance/s28_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s29_gene_filter.bam > ./abundance/s29_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s30_gene_filter.bam > ./abundance/s30_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s31_gene_filter.bam > ./abundance/s31_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s32_gene_filter.bam > ./abundance/s32_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s33_gene_filter.bam > ./abundance/s33_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s34_gene_filter.bam > ./abundance/s34_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s35_gene_filter.bam > ./abundance/s35_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s36_gene_filter.bam > ./abundance/s36_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s37_gene_filter.bam > ./abundance/s37_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s38_gene_filter.bam > ./abundance/s38_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s39_gene_filter.bam > ./abundance/s39_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s40_gene_filter.bam > ./abundance/s40_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s41_gene_filter.bam > ./abundance/s41_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s42_gene_filter.bam > ./abundance/s42_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s43_gene_filter.bam > ./abundance/s43_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s44_gene_filter.bam > ./abundance/s44_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s45_gene_filter.bam > ./abundance/s45_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s46_gene_filter.bam > ./abundance/s46_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s47_gene_filter.bam > ./abundance/s47_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s48_gene_filter.bam > ./abundance/s48_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s49_gene_filter.bam > ./abundance/s49_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s50_gene_filter.bam > ./abundance/s50_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s51_gene_filter.bam > ./abundance/s51_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s52_gene_filter.bam > ./abundance/s52_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s53_gene_filter.bam > ./abundance/s53_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s54_gene_filter.bam > ./abundance/s54_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s55_gene_filter.bam > ./abundance/s55_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s56_gene_filter.bam > ./abundance/s56_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s57_gene_filter.bam > ./abundance/s57_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s58_gene_filter.bam > ./abundance/s58_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s59_gene_filter.bam > ./abundance/s59_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s60_gene_filter.bam > ./abundance/s60_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s61_gene_filter.bam > ./abundance/s61_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s62_gene_filter.bam > ./abundance/s62_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s63_gene_filter.bam > ./abundance/s63_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s64_gene_filter.bam > ./abundance/s64_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s65_gene_filter.bam > ./abundance/s65_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s66_gene_filter.bam > ./abundance/s66_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s67_gene_filter.bam > ./abundance/s67_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s68_gene_filter.bam > ./abundance/s68_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s69_gene_filter.bam > ./abundance/s69_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s70_gene_filter.bam > ./abundance/s70_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s71_gene_filter.bam > ./abundance/s71_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s72_gene_filter.bam > ./abundance/s72_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s73_gene_filter.bam > ./abundance/s73_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s74_gene_filter.bam > ./abundance/s74_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s75_gene_filter.bam > ./abundance/s75_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s76_gene_filter.bam > ./abundance/s76_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s77_gene_filter.bam > ./abundance/s77_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s78_gene_filter.bam > ./abundance/s78_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s87_gene_filter.bam > ./abundance/s87_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s88_gene_filter.bam > ./abundance/s88_gene_rpkm_coverage.csv
coverm contig --methods rpkm --trim-max 90 --trim-min 10 --bam-files ./bam.file/s89_gene_filter.bam > ./abundance/s89_gene_rpkm_coverage.csv



