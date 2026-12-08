#!/bin/bash
#SBATCH -J bin1
#SBATCH -p gpu
#SBATCH -o binning1%j.txt
#SBATCH -e binning1%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=40
#SBATCH --gpus-per-node=4
#SBATCH --time=48:00:00
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/applications/metaWRAP/bin
unset PYTHONPATH
unset PYTHONHOME

export PYTHONNOUSERSITE=1
export PYTHONUSERBASE=/tmp/$USER-python

#metawrap binning -o ./s01 -t 24 -m 1000 -l 1500 -a ../03.assemble/s01/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s01_paired.clean_*.fastq
metawrap binning -o ./s02 -t 24 -m 1000 -l 1500 -a ../03.assemble/s02/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s02_paired.clean_*.fastq
metawrap binning -o ./s03 -t 24 -m 1000 -l 1500 -a ../03.assemble/s03/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s03_paired.clean_*.fastq
metawrap binning -o ./s04 -t 24 -m 1000 -l 1500 -a ../03.assemble/s04/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s04_paired.clean_*.fastq
metawrap binning -o ./s05 -t 24 -m 1000 -l 1500 -a ../03.assemble/s05/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s05_paired.clean_*.fastq
metawrap binning -o ./s06 -t 24 -m 1000 -l 1500 -a ../03.assemble/s06/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s06_paired.clean_*.fastq
metawrap binning -o ./s07 -t 24 -m 1000 -l 1500 -a ../03.assemble/s07/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s07_paired.clean_*.fastq
metawrap binning -o ./s08 -t 24 -m 1000 -l 1500 -a ../03.assemble/s08/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s08_paired.clean_*.fastq
metawrap binning -o ./s09 -t 24 -m 1000 -l 1500 -a ../03.assemble/s09/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s09_paired.clean_*.fastq
metawrap binning -o ./s10 -t 24 -m 1000 -l 1500 -a ../03.assemble/s10/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s10_paired.clean_*.fastq
metawrap binning -o ./s11 -t 24 -m 1000 -l 1500 -a ../03.assemble/s11/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s11_paired.clean_*.fastq
metawrap binning -o ./s12 -t 24 -m 1000 -l 1500 -a ../03.assemble/s12/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s12_paired.clean_*.fastq
metawrap binning -o ./s13 -t 24 -m 1000 -l 1500 -a ../03.assemble/s13/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s13_paired.clean_*.fastq
metawrap binning -o ./s14 -t 24 -m 1000 -l 1500 -a ../03.assemble/s14/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s14_paired.clean_*.fastq
metawrap binning -o ./s15 -t 24 -m 1000 -l 1500 -a ../03.assemble/s15/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s15_paired.clean_*.fastq
metawrap binning -o ./s16 -t 24 -m 1000 -l 1500 -a ../03.assemble/s16/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s16_paired.clean_*.fastq
metawrap binning -o ./s17 -t 24 -m 1000 -l 1500 -a ../03.assemble/s17/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s17_paired.clean_*.fastq
metawrap binning -o ./s18 -t 24 -m 1000 -l 1500 -a ../03.assemble/s18/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s18_paired.clean_*.fastq
metawrap binning -o ./s19 -t 24 -m 1000 -l 1500 -a ../03.assemble/s19/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s19_paired.clean_*.fastq
metawrap binning -o ./s20 -t 24 -m 1000 -l 1500 -a ../03.assemble/s20/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s20_paired.clean_*.fastq
metawrap binning -o ./s21 -t 24 -m 1000 -l 1500 -a ../03.assemble/s21/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s21_paired.clean_*.fastq
metawrap binning -o ./s22 -t 24 -m 1000 -l 1500 -a ../03.assemble/s22/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s22_paired.clean_*.fastq
metawrap binning -o ./s23 -t 24 -m 1000 -l 1500 -a ../03.assemble/s23/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s23_paired.clean_*.fastq
metawrap binning -o ./s24 -t 24 -m 1000 -l 1500 -a ../03.assemble/s24/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s24_paired.clean_*.fastq
metawrap binning -o ./s25 -t 24 -m 1000 -l 1500 -a ../03.assemble/s25/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s25_paired.clean_*.fastq

