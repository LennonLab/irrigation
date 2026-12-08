#!/bin/bash
#SBATCH -J bigscap1
#SBATCH -p general
#SBATCH -o bigscape%j.txt
#SBATCH -e bigscape%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=90:00:00
#SBATCH --mem=300G
#SBATCH -A r00324


python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/all.unirrigated.gbk --cutoffs 0.5 --clan_cutoff 0.5 0.7 --mibig -c 24 -o ./BigScape.10kb/unirrigated
