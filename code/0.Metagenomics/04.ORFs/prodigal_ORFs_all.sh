#!/bin/bash
#SBATCH -J ORF_prodigal
#SBATCH -p general
#SBATCH -o ORF_prodigal%j.txt
#SBATCH -e ORF_prodigal%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=90:00:00
#SBATCH --mem=350G
#SBATCH -A r00324


export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/total.contigs.fa -a ./amino_v3.faa -d nucl_v3.fnn -p meta

#删除第一行基因名称空格后的字符
seqkit replace -p " .+" -i nucl_v3.fnn > nucl_rename_v3.fnn
seqkit replace -p " .+" -i amino_v3.faa > amino_rename_v3.faa

#mmseqs easy-linclust amino_rename.faa ./dereplication/clusterRes ./dereplication/tmp --min-seq-id 0.95 -c 0.9 --threads 24 --cluster-mode 2 --cov-mode 1