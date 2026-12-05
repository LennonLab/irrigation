#!/bin/bash
#SBATCH -J antis.5k
#SBATCH -p general
#SBATCH -o antismash%j.txt
#SBATCH -e antismash%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=12:00:00
#SBATCH --mem=500G
#SBATCH -A r00324


##注意，gbk文件第一行日期出现了中文要替换成英文，否则会报错
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/unirrigated.5kb.gbk --output-dir ./unirrigated


