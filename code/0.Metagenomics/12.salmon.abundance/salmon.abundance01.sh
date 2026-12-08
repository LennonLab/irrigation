#!/bin/bash
#SBATCH -J salmon
#SBATCH -p general
#SBATCH -o salmon%j.txt
#SBATCH -e salmon%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=300G
#SBATCH -A r00324

export PATH=$PATH:/geode2/home/u050/luojip/Quartz/miniconda3/bin
# 构建salmon index用于比对;
salmon index -t unigene_cds.fasta -p 24 -i unigene_index # 输出index目录名称
# 每个样品分别定量
#salmon quant --validateMappings --meta -p 24 -l A -i unigene_index -1 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s01_R1.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s01_R2.fq.gz -o ./salmon.abundance/s01.quant
#salmon quant --validateMappings --meta -p 24 -l A -i unigene_index -1 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s02_R1.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s02_R2.fq.gz -o ./salmon.abundance/s02.quant
#salmon quant --validateMappings --meta -p 24 -l A -i unigene_index -1 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s03_R1.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s03_R2.fq.gz -o ./salmon.abundance/s03.quant
#salmon quant --validateMappings --meta -p 24 -l A -i unigene_index -1 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s04_R1.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s04_R2.fq.gz -o ./salmon.abundance/s04.quant

# 合并生成TPM文件
salmon quantmerge --quants ./salmon.abundance/*.quant -o ./salmon/unigene.TPM

# 生成count文件
salmon quantmerge --quants ./salmon.abundance/*.quant --column NumReads -o ./salmon/unigene.count

sed -i '1 s/.quant//g' ./salmon/unigene.*
#Rscript abundance.R unigenens.tpm ./sample.txt abc # 输出图片前缀

#R plotting
#Rscript abundance.R unigenens.tpm ./sample.txt abc # 输出图片前缀











