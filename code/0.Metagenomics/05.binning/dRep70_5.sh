#!/bin/bash
#SBATCH -J dRep
#SBATCH -p general
#SBATCH -o dRep%j.txt
#SBATCH -e dRep%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=24:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

#cp bin_refine/S14_refine/metawrap_50_10_bins/*.fa ./drep_cluster

#  source activate drep_env
#dRep dereplicate -p 24 Dereplicate70_10/ -g drep_cluster70.5/*.fa --S_algorithm fastANI -comp 70 -con 5 -pa 0.9 -sa 0.95 -nc 0.30 -cm larger --clusterAlg centroid

# 这一步为了提速dRep过程，先综合前期CheckM结果，这样dRep就不用重复跑了，非常吃算力, 耗时最长
#cat checkm/*.txt > checkm_QC_all.tsv  #合并所有checkm结果

# 如果每个文件都有表头（很常见），需要去重：
#awk 'FNR==1 && NR!=1 {next} {print}' checkm/*.txt > checkm_QC_all.tsv
# 第二步：生成 genomeInfo.csv
#awk -F'\t' 'NR==1 {print "genome,completeness,contamination"} \
#NR>1 {print $1".fa,"$12","$13}' checkm_QC_all.tsv > genomeInfo.csv

# 检查是否和你的 MAG 文件匹配; 两者应该接近（差 1 是 header）
#ls drep_cluster70.5/*.fa | wc -l
#wc -l genomeInfo.csv

dRep dereplicate -p 24 Dereplicate70_10/ \
  -g drep_cluster/*.fa \
  --genomeInfo genomeInfo.csv \
  --S_algorithm fastANI \
  --greedy_secondary_clustering \
  -comp 70 -con 10 \
  -pa 0.90 -sa 0.95 -nc 0.30




