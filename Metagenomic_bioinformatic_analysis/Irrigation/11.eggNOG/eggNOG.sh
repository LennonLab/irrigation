#!/bin/bash
#SBATCH -J eggNOG
#SBATCH -p general
#SBATCH -o eggNOG%j.txt
#SBATCH -e eggNOG%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
#功能注释，--seed_ortholog_value参数设置e-value; 务必将eggnog.db和eggnog_proteins.dmnd数据库都存在data文件夹中
python3.8 /N/project/luojp_CNH2/miniconda3/bin/emapper.py -i /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa --data_dir data/ -m diamond --cpu 24 --seed_ortholog_evalue 0.0001 --override -o eggNOG 
