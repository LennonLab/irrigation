#!/bin/bash
#SBATCH -J arcog_bla1
#SBATCH -p general
#SBATCH -o arcog_bla1%j.txt
#SBATCH -e arcog_bla1%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=24:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
##diamond 建库，ar18.fa为蛋白数据库文件
diamond makedb --in ./ar18.fa --db ./ar18
diamond blastp --max-target-seqs 1 -d ./ar18 -q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa -o arcog.diamond -p 24 -e 1e-4 