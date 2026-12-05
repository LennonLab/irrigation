#!/bin/bash
#SBATCH -J CAZyDB
#SBATCH -p general
#SBATCH -o CAZyDB%j.txt
#SBATCH -e CAZyDB%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
time diamond makedb --in CAZyDB.07312020.fa --db ./db/CAZyDB.07312020

diamond blastp --db ./db/CAZyDB.07312020 --query /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa --threads 24 -e 1e-5 --outfmt 6 --max-target-seqs 1 --quiet --sensitive --out ./temp/gene_diamond.f6