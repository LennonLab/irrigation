#!/bin/bash
#SBATCH -J binning
#SBATCH -p debug
#SBATCH -t 1:00:00
#SBATCH --cpus-per-task=128
#SBATCH --nodes=1
#SBATCH --tasks-per-node=1
#SBATCH --mem=250G
#SBATCH --account=r00324

metawrap binning -o ./s01 -t 24 -m 1000 -l 1500 -a ../03.assemble/s01/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s01_paired.clean_*.fastq
