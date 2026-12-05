#!/bin/bash
#SBATCH -J cdhit
#SBATCH -p general
#SBATCH -o cdhit%j.txt
#SBATCH -e cdhit%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

#使用coverm对比对上的reads进行过滤
export PATH=$PATH:/N/project/luojp_CNH2/applications/cd-hit
## 现将每个样品第一行以样品名重命名；将多样品预测出的转录本(ffn)和氨基酸序列(faa)分别合并
cat ./s*/*.ffn > all.trans.fa
cat ./s*/*.faa > all.pep.fa

## 提取编码序列ID
#sed -n "s/ .*// all.pep.fa | s/^>\(\S\+\).*$/\1/p" all.pep.fa > all.cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' all.pep.fa > all.cds.id

## 基于编码序列ID提取CDS序列
seqtk subseq all.trans.fa all.cds.id > all.cds.fa


## 利用cd-hit对CDS进行聚类
cd-hit-est -i all.cds.fa \ # 输入数据
-o all.cds.cdhit \ # 输出数据
-c 0.95 \ # 相似性大于等于95%的聚为一类
-aS 0.9 \ # 控制短序列比对严格程度，表示比对区间要占到短序列的90%
-M 32000 \ # 使用的内存32G
-T 24 # 线程数

# 提取输出的all.cds.cdhit结果中的原始unigene ID
awk '$1 ~/^>/{print $1}' all.cds.cdhit | sed 's/^>//' > unigene.id

# 基于unigene ID 提取其氨基酸序列文件
seqtk subseq all.pep.fa unigene.id > unigene_pep.fasta

# 改名
mv all.cds.cdhit unigene_cds.fasta

