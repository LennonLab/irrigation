#!/bin/bash
#SBATCH -J salmon
#SBATCH -p general
#SBATCH -o salmon%j.txt
#SBATCH -e salmon%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=02:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

export PATH=$PATH:/geode2/home/u050/luojip/Quartz/miniconda3/bin
# 构建salmon index用于比对;
#salmon index -t unigene_cds.fasta -p 24 -i unigene_index # 输出index目录名称
# 每个样品分别定量; 需要至少200G内存
salmon quant --validateMappings --meta -p 24 -l IU -i ./unigene_index01 -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s02_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s02_paired_R2.clean.fq.gz -o ./salmon.abundance01/s02.quant
#salmon quant --validateMappings --meta -p 24 -l A -i unigene_index -1 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s02_R1.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s02_R2.fq.gz -o ./salmon.abundance/s02.quant
#salmon quant --validateMappings --meta -p 24 -l A -i unigene_index -1 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s03_R1.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s03_R2.fq.gz -o ./salmon.abundance/s03.quant
#salmon quant --validateMappings --meta -p 24 -l A -i unigene_index -1 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s04_R1.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/01.rawdata/s04_R2.fq.gz -o ./salmon.abundance/s04.quant










