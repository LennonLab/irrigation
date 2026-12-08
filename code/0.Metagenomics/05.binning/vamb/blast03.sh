#!/bin/bash
#SBATCH -J blast
#SBATCH -p general
#SBATCH -o blast%j.txt
#SBATCH -e blast%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
export PATH=$PATH:/N/project/luojp_CNH2/applications/samtools-1.11
# 将.mmi文件进行比对
for file in ./map/*.mmi; do
filename=$(basename "$file" .mmi) 
minimap2 -I 64g -t 24 -N 5 -ax sr $file --split-prefix mmsplit /N/project/luojp_CNH2/metagenomic01/02.cleandata/${filename}_paired_R1.clean.fq.gz /N/project/luojp_CNH2/metagenomic01/02.cleandata/${filename}_paired_R2.clean.fq.gz | samtools view -F 3584 -b --threads 24 > ./bam/$filename.bam 
done
