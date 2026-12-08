#!/bin/bash
#SBATCH -J KEGG
#SBATCH -p general
#SBATCH -o KEGG%j.txt
#SBATCH -e KEGG%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=96:00:00
#SBATCH --mem=500G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/metagenomic01/KEGG/kofamscan
exec_annotation --format detail-tsv -o KOfam.new.txt /N/project/luojp_CNH2/metagenomic01/04.ORFs/amino_rename.faa -p kofamscan/db/profiles -k kofamscan/db/ko_list --cpu 24 -E 1e-5