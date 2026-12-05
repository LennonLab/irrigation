#!/bin/bash
#SBATCH -J fungi
#SBATCH -p general
#SBATCH -e fungi%j.err
#SBATCH -o fungi%j.our
#SBATCH -t 90:00:00
#SBATCH --cpus-per-task=128
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --mem=250G
#SBATCH --account=r00324

module load conda
conda activate /N/project/Lennon_Sequences/envs/metacerberus

cd /N/project/luojp_CNH2/metagenomic01/06.KEGG

metacerberus.py --fraggenescan ../03.assemble/final.contigs_derep.fa \
    --illumina \
    --meta \
    --dir_out output_fungi