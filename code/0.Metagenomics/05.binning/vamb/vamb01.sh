#!/bin/bash
#SBATCH -J vamb2
#SBATCH -p general
#SBATCH -o vamb2%j.txt
#SBATCH -e vamb2%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=05:00:00
#SBATCH --mem=50G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/metagenomic01/05.binning/vamb/vamb-master/src
# 1. 取序列长度大于2000的序列
for file in /N/project/luojp_CNH2/metagenomic01/03.assemble/contigs/*.fa; do
filename=$(basename "$file" .fa)
python /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/vamb-master/src/concatenate.py ./concatenate/$filename.fna.gz $file
done




