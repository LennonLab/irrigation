#!/bin/bash
#SBATCH -J cog_bl2
#SBATCH -p general
#SBATCH -o cog_bl2%j.txt
#SBATCH -e cog_bl2%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
##diamond blastp 比对,阈值为e-value大于1e-4
diamond blastp --max-target-seqs 1 -d ./cog-20 -q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa -o cog.diamond -p 24 -e 1e-4 