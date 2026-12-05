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
#SBATCH --mem=200G
#SBATCH -A r00324

#mapping生成bam文件
export PATH=$PATH:/geode2/home/u050/luojip/Quartz/applications/coverm
#选择计算覆盖的方法，输出覆盖率结果文件; methods 默认就是 mean 结果输出
#coverm contig --methods --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s01_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s01_gene_count_coverage.csv
#coverm contig --methods --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s02_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s02_gene_count_coverage.csv
#coverm contig --methods --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s03_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s03_gene_count_coverage.csv
#coverm contig --methods --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s04_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s04_gene_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s01_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s01_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s02_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s02_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s03_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s03_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s04_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s04_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s05_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s05_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s06_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s06_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s07_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s07_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s08_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s08_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s09_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s09_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s10_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s10_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s11_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s11_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s12_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s12_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s13_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s13_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s14_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s14_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s15_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s15_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s16_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s16_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s17_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s17_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s18_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s18_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s19_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s19_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s20_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s20_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s21_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s21_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s22_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s22_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s23_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s23_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s24_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s24_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s25_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s25_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s26_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s26_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s27_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s27_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s28_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s28_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s29_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s29_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s30_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s30_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s31_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s31_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s32_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s32_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s33_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s33_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s34_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s34_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s35_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s35_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s36_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s36_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s37_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s37_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s38_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s38_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s39_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s39_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s40_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s40_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s41_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s41_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s42_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s42_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s43_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s43_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s44_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s44_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s45_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s45_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s46_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s46_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s47_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s47_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s48_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s48_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s49_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s49_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s50_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s50_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s51_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s51_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s52_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s52_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s53_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s53_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s54_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s54_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s55_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s55_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s56_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s56_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s57_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s57_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s58_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s58_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s59_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s59_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s60_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s60_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s61_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s61_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s62_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s62_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s63_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s63_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s64_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s64_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s65_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s65_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s66_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s66_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s67_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s67_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s68_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s68_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s69_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s69_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s70_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s70_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s71_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s71_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s72_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s72_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s73_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s73_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s74_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s74_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s75_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s75_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s76_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s76_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s77_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s77_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s78_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s78_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s87_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s87_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s88_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s88_count_coverage.csv
coverm contig --methods count --trim-max 90 --trim-min 10 --bam-files /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance.v1.large.file/s89_gene_filter.bam > /N/project/luojp_CNH2/metagenomic01/04.ORFs/abundance/s89_count_coverage.csv







