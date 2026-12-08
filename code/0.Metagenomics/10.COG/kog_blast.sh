#!/bin/bash
#SBATCH -J KOG
#SBATCH -p gpu
#SBATCH -o KOG.bl%j.txt
#SBATCH -e KOG.bl%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --gpus-per-node=4
#SBATCH --time=10:00:00
#SBATCH --mem=300G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
##diamond 建库，ar18.fa为蛋白数据库文件
#diamond makedb --in ./kyva --db ./kog

##diamond blastp 比对,阈值为e-value大于1e-4;输入蛋白数据比对
diamond blastp --max-target-seqs 1 \
-d ./kog.diamond \
-q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa \
-p 24 \
-e 1e-5 \
-o kog.txt \