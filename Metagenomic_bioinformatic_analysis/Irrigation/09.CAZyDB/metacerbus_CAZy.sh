#!/bin/bash
#SBATCH -J CAZy
#SBATCH -p general
#SBATCH -e CAZy%j.err
#SBATCH -o CAZy%j.our
#SBATCH -t 90:00:00
#SBATCH --cpus-per-task=128
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --mem=250G
#SBATCH --account=r00324

module load conda
conda activate /N/project/Lennon_Sequences/envs/metacerberus

cd /N/project/luojp_CNH2/metagenomic01/CAZyDB

metacerberus.py --protein /N/project/luojp_CNH2/metagenomic01/04.ORFs/dereplication/clusterRes_rep_seq.faa \
    --hmm CAZy \
    --dir_out output_CAZy