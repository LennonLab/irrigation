#!/bin/bash
#SBATCH -J binning
#SBATCH -p general
#SBATCH -o binning%j.txt
#SBATCH -e binning%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=150G
#SBATCH -A r00324

export PATH=$PATH:/geode2/home/u050/luojip/Quartz/miniconda3/envs/avamb/bin
vamb --outdir vamb_bins --fasta /N/project/luojp_CNH2/metagenomic01/03.assemble/s88/final.contigs.fa -m 1500 -p 24 --jgi ./s88.metabat_depth.txt --minfasta 100000