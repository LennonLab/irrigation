#!/bin/bash
#SBATCH -J KOfam
#SBATCH -p general
#SBATCH -e KOfam%j.err
#SBATCH -o KOfam%j.our
#SBATCH -t 94:00:00
#SBATCH --cpus-per-task=128
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --mem=400G
#SBATCH --account=r00324

module load conda
conda activate /N/project/Lennon_Sequences/envs/metacerberus

cd /N/project/luojp_CNH2/metagenomic01/06.KEGG

metacerberus.py --protein ./clusterRes_rep_seq_part_01.faa \
    --hmm KOFam_all \
    --dir_out output_KOFam_01