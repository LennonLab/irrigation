#!/bin/bash
#SBATCH -J dRep
#SBATCH -p debug
#SBATCH -t 1:00:00
#SBATCH --cpus-per-task=128
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --mem=250G
#SBATCH --account=r00324


#cp bin_refine/S14_refine/metawrap_50_10_bins/*.fa ./drep_cluster
export PATH=$PATH:/geode2/home/u050/luojip/Quartz/miniconda3/envs/checkm/bin/checkm

# source activate drep_env
dRep dereplicate -p 24 Dereplicate.50_10_001/ -g bin_refine/S7_refine/metawrap_50_10_bins/*.fa --S_algorithm fastANI -comp 50 -con 10 -pa 0.9 -sa 0.95 -nc 0.30 -cm larger --clusterAlg centroid
#dRep dereplicate -p 24 Dereplicate.50_10/ -g drep_cluster/*.fa --S_algorithm fastANI -comp 50 -con 10 -pa 0.9 -sa 0.95 -nc 0.30 -cm larger --clusterAlg centroid