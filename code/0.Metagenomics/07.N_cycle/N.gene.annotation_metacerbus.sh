#!/bin/bash
#SBATCH -J N_cyc
#SBATCH -p general
#SBATCH -o N_cyc%j.txt
#SBATCH -e N_cyc%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=92:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

export PATH=$PATH:/geode2/home/u050/luojip/Quartz/miniconda3/bin

#diamond makedb --in NCyc_100.faa --db NCyc
diamond blastp \
  --db NCyc \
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
  --max-target-seqs 10 \
  --out NCycDB_results.txt
