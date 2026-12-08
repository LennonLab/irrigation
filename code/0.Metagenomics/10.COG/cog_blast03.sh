#!/bin/bash
#SBATCH -J diamo4
#SBATCH -p gpu
#SBATCH -A r00324
#SBATCH -o diamond04%j.txt
#SBATCH -e diamond04%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --gpus-per-node=4
#SBATCH --time=30:00:00

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
##diamond blastp 比对,阈值为e-value大于1e-4;cog-20.fa为蛋白参考数据库；输出tsv格式文件;
diamond makedb --in ./cog-20.fa --taxonmap ./cog.map/prot.accession2taxid.FULL.gz --taxonnodes ./cog.taxon/nodes.dmp --taxonnames ./cog.taxon/names.dmp --db ./cog-20

#diamond blastp --max-target-seqs 1 -d ./cog-20 -q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa -o cog.genes.tsv -p 24 -e 1e-4
# 输出带有基因NCBI分类学文件; --db/-d是第一步建库中输出的.dmnd格式化数据
# diamond blastp --max-target-seqs 1 -d ./cog-20 -q /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa --outfmt 102 -o cog.genes.m8 -p 24 -e 1e-4 
diamond blastp --max-target-seqs 1 \
--db ./cog-20.dmnd \
-q /N/project/luojp_CNH2/metagenomic02/04.ORFs/amino_rename.faa \
--outfmt 6 qseqid sseqid pident length evalue bitscore stitle \
-p 24 \
-e 1e-5 \
-o ./cog-20/cog.anno01.txt