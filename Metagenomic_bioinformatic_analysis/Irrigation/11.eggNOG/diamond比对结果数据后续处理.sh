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


# 1). 第11列是E值，这里根据0.00001筛选
awk -F"/t" '$11<0.00001' eggNOG.emapper.annotations > eggNOG.emapper.annotations_1e-5

# 2). 筛选分数最高的预测基因的id的结果
sort -k1,1 -u eggNOG.emapper.annotations > eggNOG.emapper.annotations_one