#!/bin/bash
#SBATCH -J p.cyc
#SBATCH -p general
#SBATCH -o P.cyc%j.txt
#SBATCH -e P.cyc%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=90:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

export PATH=$PATH:/geode2/home/u050/luojip/Quartz/miniconda3/bin

#diamond makedb --in PCycDBv1.1.faa --db PCyc

diamond blastp --db PCyc \
--query /N/project/luojp_CNH2/metagenomic01/04.ORFs/dereplication/clusterRes_rep_seq.faa \
--outfmt 6 \
    qseqid \
    sseqid \
    pident \
    length \
    qlen \
    slen \
    qcovhsp \
    scovhsp \
    evalue \
    bitscore \
    stitle \
    --ultra-sensitive \
    --threads 24 \
    -e 1e-5 \
    --out PCycDB_results.txt