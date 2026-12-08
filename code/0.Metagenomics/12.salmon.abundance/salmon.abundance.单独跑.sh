#!/bin/bash
#SBATCH -J salmon
#SBATCH -p general
#SBATCH -o salmon%j.txt
#SBATCH -e salmon%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=70:00:00
#SBATCH --mem=450G
#SBATCH -A r00324

#export PATH=$PATH:/geode2/home/u050/luojip/Quartz/miniconda3/bin
# 构建salmon index用于比对; 注意 --type puff 与其他版本不同；用salmon index -h 查看细节
salmon index -t /N/project/luojp_CNH2/metagenomic01/04.ORFs/dereplication/gene_rep.fa -i salmon_index -p 24    #--type puff -k 31

# 每个样品分别定量
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s01_paired_R1.clean.fq.gz -2 ../02.cleandata/s01_paired_R2.clean.fq.gz --output ./s01.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s02_paired_R1.clean.fq.gz -2 ../02.cleandata/s02_paired_R2.clean.fq.gz --output ./s02.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s03_paired_R1.clean.fq.gz -2 ../02.cleandata/s03_paired_R2.clean.fq.gz --output ./s03.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s04_paired_R1.clean.fq.gz -2 ../02.cleandata/s04_paired_R2.clean.fq.gz --output ./s04.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s05_paired_R1.clean.fq.gz -2 ../02.cleandata/s05_paired_R2.clean.fq.gz --output ./s05.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s06_paired_R1.clean.fq.gz -2 ../02.cleandata/s06_paired_R2.clean.fq.gz --output ./s06.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s07_paired_R1.clean.fq.gz -2 ../02.cleandata/s07_paired_R2.clean.fq.gz --output ./s07.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s08_paired_R1.clean.fq.gz -2 ../02.cleandata/s08_paired_R2.clean.fq.gz --output ./s08.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s09_paired_R1.clean.fq.gz -2 ../02.cleandata/s09_paired_R2.clean.fq.gz --output ./s09.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s10_paired_R1.clean.fq.gz -2 ../02.cleandata/s10_paired_R2.clean.fq.gz --output ./s10.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s11_paired_R1.clean.fq.gz -2 ../02.cleandata/s11_paired_R2.clean.fq.gz --output ./s11.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s12_paired_R1.clean.fq.gz -2 ../02.cleandata/s12_paired_R2.clean.fq.gz --output ./s12.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s13_paired_R1.clean.fq.gz -2 ../02.cleandata/s13_paired_R2.clean.fq.gz --output ./s13.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s14_paired_R1.clean.fq.gz -2 ../02.cleandata/s14_paired_R2.clean.fq.gz --output ./s14.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s15_paired_R1.clean.fq.gz -2 ../02.cleandata/s15_paired_R2.clean.fq.gz --output ./s15.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s16_paired_R1.clean.fq.gz -2 ../02.cleandata/s16_paired_R2.clean.fq.gz --output ./s16.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s17_paired_R1.clean.fq.gz -2 ../02.cleandata/s17_paired_R2.clean.fq.gz --output ./s17.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s18_paired_R1.clean.fq.gz -2 ../02.cleandata/s18_paired_R2.clean.fq.gz --output ./s18.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s19_paired_R1.clean.fq.gz -2 ../02.cleandata/s19_paired_R2.clean.fq.gz --output ./s19.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s20_paired_R1.clean.fq.gz -2 ../02.cleandata/s20_paired_R2.clean.fq.gz --output ./s20.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s21_paired_R1.clean.fq.gz -2 ../02.cleandata/s21_paired_R2.clean.fq.gz --output ./s21.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s22_paired_R1.clean.fq.gz -2 ../02.cleandata/s22_paired_R2.clean.fq.gz --output ./s22.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s23_paired_R1.clean.fq.gz -2 ../02.cleandata/s23_paired_R2.clean.fq.gz --output ./s23.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s24_paired_R1.clean.fq.gz -2 ../02.cleandata/s24_paired_R2.clean.fq.gz --output ./s24.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s25_paired_R1.clean.fq.gz -2 ../02.cleandata/s25_paired_R2.clean.fq.gz --output ./s25.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s26_paired_R1.clean.fq.gz -2 ../02.cleandata/s26_paired_R2.clean.fq.gz --output ./s26.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s27_paired_R1.clean.fq.gz -2 ../02.cleandata/s27_paired_R2.clean.fq.gz --output ./s27.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s28_paired_R1.clean.fq.gz -2 ../02.cleandata/s28_paired_R2.clean.fq.gz --output ./s28.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s29_paired_R1.clean.fq.gz -2 ../02.cleandata/s29_paired_R2.clean.fq.gz --output ./s29.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s30_paired_R1.clean.fq.gz -2 ../02.cleandata/s30_paired_R2.clean.fq.gz --output ./s30.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s31_paired_R1.clean.fq.gz -2 ../02.cleandata/s31_paired_R2.clean.fq.gz --output ./s31.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s32_paired_R1.clean.fq.gz -2 ../02.cleandata/s32_paired_R2.clean.fq.gz --output ./s32.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s33_paired_R1.clean.fq.gz -2 ../02.cleandata/s33_paired_R2.clean.fq.gz --output ./s33.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s34_paired_R1.clean.fq.gz -2 ../02.cleandata/s34_paired_R2.clean.fq.gz --output ./s34.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s35_paired_R1.clean.fq.gz -2 ../02.cleandata/s35_paired_R2.clean.fq.gz --output ./s35.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s36_paired_R1.clean.fq.gz -2 ../02.cleandata/s36_paired_R2.clean.fq.gz --output ./s36.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s37_paired_R1.clean.fq.gz -2 ../02.cleandata/s37_paired_R2.clean.fq.gz --output ./s37.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s38_paired_R1.clean.fq.gz -2 ../02.cleandata/s38_paired_R2.clean.fq.gz --output ./s38.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s39_paired_R1.clean.fq.gz -2 ../02.cleandata/s39_paired_R2.clean.fq.gz --output ./s39.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s40_paired_R1.clean.fq.gz -2 ../02.cleandata/s40_paired_R2.clean.fq.gz --output ./s40.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s41_paired_R1.clean.fq.gz -2 ../02.cleandata/s41_paired_R2.clean.fq.gz --output ./s41.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s42_paired_R1.clean.fq.gz -2 ../02.cleandata/s42_paired_R2.clean.fq.gz --output ./s42.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s43_paired_R1.clean.fq.gz -2 ../02.cleandata/s43_paired_R2.clean.fq.gz --output ./s43.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s44_paired_R1.clean.fq.gz -2 ../02.cleandata/s44_paired_R2.clean.fq.gz --output ./s44.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s45_paired_R1.clean.fq.gz -2 ../02.cleandata/s45_paired_R2.clean.fq.gz --output ./s45.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s46_paired_R1.clean.fq.gz -2 ../02.cleandata/s46_paired_R2.clean.fq.gz --output ./s46.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s47_paired_R1.clean.fq.gz -2 ../02.cleandata/s47_paired_R2.clean.fq.gz --output ./s47.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s48_paired_R1.clean.fq.gz -2 ../02.cleandata/s48_paired_R2.clean.fq.gz --output ./s48.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s49_paired_R1.clean.fq.gz -2 ../02.cleandata/s49_paired_R2.clean.fq.gz --output ./s49.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s50_paired_R1.clean.fq.gz -2 ../02.cleandata/s50_paired_R2.clean.fq.gz --output ./s50.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s51_paired_R1.clean.fq.gz -2 ../02.cleandata/s51_paired_R2.clean.fq.gz --output ./s51.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s52_paired_R1.clean.fq.gz -2 ../02.cleandata/s52_paired_R2.clean.fq.gz --output ./s52.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s53_paired_R1.clean.fq.gz -2 ../02.cleandata/s53_paired_R2.clean.fq.gz --output ./s53.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s54_paired_R1.clean.fq.gz -2 ../02.cleandata/s54_paired_R2.clean.fq.gz --output ./s54.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s55_paired_R1.clean.fq.gz -2 ../02.cleandata/s55_paired_R2.clean.fq.gz --output ./s55.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s56_paired_R1.clean.fq.gz -2 ../02.cleandata/s56_paired_R2.clean.fq.gz --output ./s56.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s57_paired_R1.clean.fq.gz -2 ../02.cleandata/s57_paired_R2.clean.fq.gz --output ./s57.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s58_paired_R1.clean.fq.gz -2 ../02.cleandata/s58_paired_R2.clean.fq.gz --output ./s58.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s59_paired_R1.clean.fq.gz -2 ../02.cleandata/s59_paired_R2.clean.fq.gz --output ./s59.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s60_paired_R1.clean.fq.gz -2 ../02.cleandata/s60_paired_R2.clean.fq.gz --output ./s60.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s61_paired_R1.clean.fq.gz -2 ../02.cleandata/s61_paired_R2.clean.fq.gz --output ./s61.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s62_paired_R1.clean.fq.gz -2 ../02.cleandata/s62_paired_R2.clean.fq.gz --output ./s62.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s63_paired_R1.clean.fq.gz -2 ../02.cleandata/s63_paired_R2.clean.fq.gz --output ./s63.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s64_paired_R1.clean.fq.gz -2 ../02.cleandata/s64_paired_R2.clean.fq.gz --output ./s64.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s65_paired_R1.clean.fq.gz -2 ../02.cleandata/s65_paired_R2.clean.fq.gz --output ./s65.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s66_paired_R1.clean.fq.gz -2 ../02.cleandata/s66_paired_R2.clean.fq.gz --output ./s66.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s67_paired_R1.clean.fq.gz -2 ../02.cleandata/s67_paired_R2.clean.fq.gz --output ./s67.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s68_paired_R1.clean.fq.gz -2 ../02.cleandata/s68_paired_R2.clean.fq.gz --output ./s68.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s69_paired_R1.clean.fq.gz -2 ../02.cleandata/s69_paired_R2.clean.fq.gz --output ./s69.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s70_paired_R1.clean.fq.gz -2 ../02.cleandata/s70_paired_R2.clean.fq.gz --output ./s70.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s71_paired_R1.clean.fq.gz -2 ../02.cleandata/s71_paired_R2.clean.fq.gz --output ./s71.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s72_paired_R1.clean.fq.gz -2 ../02.cleandata/s72_paired_R2.clean.fq.gz --output ./s72.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s73_paired_R1.clean.fq.gz -2 ../02.cleandata/s73_paired_R2.clean.fq.gz --output ./s73.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s74_paired_R1.clean.fq.gz -2 ../02.cleandata/s74_paired_R2.clean.fq.gz --output ./s74.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s75_paired_R1.clean.fq.gz -2 ../02.cleandata/s75_paired_R2.clean.fq.gz --output ./s75.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s76_paired_R1.clean.fq.gz -2 ../02.cleandata/s76_paired_R2.clean.fq.gz --output ./s76.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s77_paired_R1.clean.fq.gz -2 ../02.cleandata/s77_paired_R2.clean.fq.gz --output ./s77.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s78_paired_R1.clean.fq.gz -2 ../02.cleandata/s78_paired_R2.clean.fq.gz --output ./s78.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s87_paired_R1.clean.fq.gz -2 ../02.cleandata/s87_paired_R2.clean.fq.gz --output ./s87.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s88_paired_R1.clean.fq.gz -2 ../02.cleandata/s88_paired_R2.clean.fq.gz --output ./s88.quant
salmon quant -i salmon_index --libType A -p 24 --meta -1 ../02.cleandata/s89_paired_R1.clean.fq.gz -2 ../02.cleandata/s89_paired_R2.clean.fq.gz --output ./s89.quant


# 合并生成TPM文件
salmon quantmerge \
--quants s01.quant/ s02.quant/ s03.quant/ s04.quant/ s05.quant/ s06.quant/ \
s07.quant/ s08.quant/ s09.quant/ s10.quant/ s11.quant/ s12.quant/ \
s13.quant/ s14.quant/ s15.quant/ s16.quant/ s17.quant/ s18.quant/ \
s19.quant/ s20.quant/ s21.quant/ s22.quant/ s23.quant/ s24.quant/ \
s25.quant/ s26.quant/ s27.quant/ s28.quant/ s29.quant/ s30.quant/ \
s31.quant/ s32.quant/ s33.quant/ s34.quant/ s35.quant/ s36.quant/ \
s37.quant/ s38.quant/ s39.quant/ s40.quant/ s41.quant/ s42.quant/ \
s43.quant/ s44.quant/ s45.quant/ s46.quant/ s47.quant/ s48.quant/ \
s49.quant/ s50.quant/ s51.quant/ s52.quant/ s53.quant/ s54.quant/ \
s55.quant/ s56.quant/ s57.quant/ s58.quant/ s59.quant/ s60.quant/ \
s61.quant/ s62.quant/ s63.quant/ s64.quant/ s65.quant/ s66.quant/ \
s67.quant/ s68.quant/ s69.quant/ s70.quant/ s71.quant/ s72.quant/ \
s73.quant/ s74.quant/ s75.quant/ s76.quant/ s76.quant/ s77.quant/ \
s78.quant/ s87.quant/ s88.quant/ s89.quant/ \
--names s01 s02 s03 s04 s05 s06 s07 s08 s09 s10 s11 s12 s13 s14 s15 s16 s17 s18 s19 s20 \  # 样品顺序
s21 s22 s23 s24 s25 s26 s27 s28 s29 s30 s31 s32 s33 s34 s35 s36 s37 s38 s39 s40 \
s41 s42 s43 s44 s45 s46 s47 s48 s49 s50 s51 s52 s53 s54 s55 s56 s57 s58 s59 s60 \
s61 s62 s63 s64 s65 s66 s67 s68 s69 s70 s71 s72 s73 s74 s75 s76 s77 s78 s87 s88 s89 \
--column tpm \
--output unigene.TPM


# 生成count文件
salmon quantmerge \
--quants s01.quant/ s02.quant/ s03.quant/ s04.quant/ s05.quant/ s06.quant/ \
s07.quant/ s08.quant/ s09.quant/ s10.quant/ s11.quant/ s12.quant/ \
s13.quant/ s14.quant/ s15.quant/ s16.quant/ s17.quant/ s18.quant/ \
s19.quant/ s20.quant/ s21.quant/ s22.quant/ s23.quant/ s24.quant/ \
s25.quant/ s26.quant/ s27.quant/ s28.quant/ s29.quant/ s30.quant/ \
s31.quant/ s32.quant/ s33.quant/ s34.quant/ s35.quant/ s36.quant/ \
s37.quant/ s38.quant/ s39.quant/ s40.quant/ s41.quant/ s42.quant/ \
s43.quant/ s44.quant/ s45.quant/ s46.quant/ s47.quant/ s48.quant/ \
s49.quant/ s50.quant/ s51.quant/ s52.quant/ s53.quant/ s54.quant/ \
s55.quant/ s56.quant/ s57.quant/ s58.quant/ s59.quant/ s60.quant/ \
s61.quant/ s62.quant/ s63.quant/ s64.quant/ s65.quant/ s66.quant/ \
s67.quant/ s68.quant/ s69.quant/ s70.quant/ s71.quant/ s72.quant/ \
s73.quant/ s74.quant/ s75.quant/ s76.quant/ s76.quant/ s77.quant/ \
s78.quant/ s87.quant/ s88.quant/ s89.quant/ \
--names s01 s02 s03 s04 s05 s06 s07 s08 s09 s10 s11 s12 s13 s14 s15 s16 s17 s18 s19 s20 \  # 样品顺序
s21 s22 s23 s24 s25 s26 s27 s28 s29 s30 s31 s32 s33 s34 s35 s36 s37 s38 s39 s40 \
s41 s42 s43 s44 s45 s46 s47 s48 s49 s50 s51 s52 s53 s54 s55 s56 s57 s58 s59 s60 \
s61 s62 s63 s64 s65 s66 s67 s68 s69 s70 s71 s72 s73 s74 s75 s76 s77 s78 s87 s88 s89 \
--column numreads \
--output unigene.count

# sed -i '1 s/.quant//g' ./salmon/unigene.*
# Rscript abundance.R unigenens.tpm ./sample.txt abc # 输出图片前缀

