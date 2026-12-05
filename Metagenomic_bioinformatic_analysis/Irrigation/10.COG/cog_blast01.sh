#!/bin/bash
#SBATCH -J cog
#SBATCH -p gpu
#SBATCH -A r00324
#SBATCH -o cog%j.txt
#SBATCH -e cog%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --gpus-per-node=4
#SBATCH --time=30:00:00

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
##diamond 建库，cog-20.fa为蛋白数据库文件
#diamond makedb --in ./cog-20.fa --db ./cog-20
##diamond blastp 比对,阈值为e-value大于1e-4; -q输入的是蛋白数据
diamond blastp --max-target-seqs 1 \
-d ./cog-20 \
-q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa \
-p 24 \
--outfmt 8 \
-e 1e-5
-o ./cog-20/cog.out.m8 \