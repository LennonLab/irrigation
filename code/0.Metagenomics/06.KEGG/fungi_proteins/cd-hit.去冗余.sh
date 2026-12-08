#!/bin/bash
#SBATCH -J cd-hit
#SBATCH -p general
#SBATCH -o cd-hit%j.txt
#SBATCH -e cd-hit%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=90:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

cd-hit -i fungi_proteins.fasta -o fungi_proteins_nr.fasta -c 0.95 -n 5 -T 32 -M 0