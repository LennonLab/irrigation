#!/bin/bash
#SBATCH -J P_cyc
#SBATCH -p general
#SBATCH -o P_cyc%j.txt
#SBATCH -e P_cyc%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=01:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

awk '!a[$1]++{print}' PCycDB_results.txt > PCycDB_results2.txt