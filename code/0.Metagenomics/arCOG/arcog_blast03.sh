#!/bin/bash
#SBATCH -J arCOG
#SBATCH -p general
#SBATCH -o arCOG%j.txt
#SBATCH -e arCOG%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=24:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
##diamond blastp 比对,阈值为e-value大于1e-4;输入蛋白数据比对
diamond blastp --max-target-seqs 1 -d ./ar18 -q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa -o arCOG.tsv -p 24 -e 1e-4 
diamond blastp --max-target-seqs 1 -d ./ar18 -q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa --outfmt 102 -o arCOG.m8 -p 24 -e 1e-4 