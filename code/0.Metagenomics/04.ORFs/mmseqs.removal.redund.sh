#!/bin/bash
#SBATCH -J ORF_Redun
#SBATCH -p general
#SBATCH -o ORF_Redun%j.txt
#SBATCH -e ORF_Redun%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=20:00:00
#SBATCH --mem=250G
#SBATCH -A r00324


export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
#为减少后续基因丰度计算冗余；建议将预测出的ORFs即预测蛋白序列去冗余分析;该步要先新建dereplication文件夹
mmseqs easy-linclust ./amino_rename.faa dereplication/clusterRes dereplication/tmp --min-seq-id 0.95 -c 0.9 --threads 36 --cluster-mode 2 --cov-mode 1
