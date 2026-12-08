#!/bin/bash
#SBATCH -J bin3
#SBATCH -p general
#SBATCH -o binning3%j.txt
#SBATCH -e binning3%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=96:00:00
#SBATCH --mem=300G
#SBATCH -A r00324

unset PYTHONPATH
unset PYTHONHOME
export PYTHONNOUSERSITE=1
export PYTHONUSERBASE=/tmp/$USER-python

metawrap binning -o ./s51 -t 24 -m 1000 -l 1500 -a ../03.assemble/s51/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s51_paired.clean_*.fastq
metawrap binning -o ./s52 -t 24 -m 1000 -l 1500 -a ../03.assemble/s52/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s52_paired.clean_*.fastq
metawrap binning -o ./s53 -t 24 -m 1000 -l 1500 -a ../03.assemble/s53/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s53_paired.clean_*.fastq
metawrap binning -o ./s54 -t 24 -m 1000 -l 1500 -a ../03.assemble/s54/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s54_paired.clean_*.fastq
metawrap binning -o ./s55 -t 24 -m 1000 -l 1500 -a ../03.assemble/s55/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s55_paired.clean_*.fastq
metawrap binning -o ./s56 -t 24 -m 1000 -l 1500 -a ../03.assemble/s56/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s56_paired.clean_*.fastq
metawrap binning -o ./s57 -t 24 -m 1000 -l 1500 -a ../03.assemble/s57/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s57_paired.clean_*.fastq
metawrap binning -o ./s58 -t 24 -m 1000 -l 1500 -a ../03.assemble/s58/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s58_paired.clean_*.fastq
metawrap binning -o ./s59 -t 24 -m 1000 -l 1500 -a ../03.assemble/s59/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s59_paired.clean_*.fastq
metawrap binning -o ./s60 -t 24 -m 1000 -l 1500 -a ../03.assemble/s60/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s60_paired.clean_*.fastq
metawrap binning -o ./s61 -t 24 -m 1000 -l 1500 -a ../03.assemble/s61/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s61_paired.clean_*.fastq
metawrap binning -o ./s62 -t 24 -m 1000 -l 1500 -a ../03.assemble/s62/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s62_paired.clean_*.fastq
metawrap binning -o ./s63 -t 24 -m 1000 -l 1500 -a ../03.assemble/s63/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s63_paired.clean_*.fastq
metawrap binning -o ./s64 -t 24 -m 1000 -l 1500 -a ../03.assemble/s64/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s64_paired.clean_*.fastq
metawrap binning -o ./s65 -t 24 -m 1000 -l 1500 -a ../03.assemble/s65/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s65_paired.clean_*.fastq
metawrap binning -o ./s66 -t 24 -m 1000 -l 1500 -a ../03.assemble/s66/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s66_paired.clean_*.fastq
metawrap binning -o ./s67 -t 24 -m 1000 -l 1500 -a ../03.assemble/s67/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s67_paired.clean_*.fastq
metawrap binning -o ./s68 -t 24 -m 1000 -l 1500 -a ../03.assemble/s68/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s68_paired.clean_*.fastq
metawrap binning -o ./s69 -t 24 -m 1000 -l 1500 -a ../03.assemble/s69/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s69_paired.clean_*.fastq
metawrap binning -o ./s70 -t 24 -m 1000 -l 1500 -a ../03.assemble/s70/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s70_paired.clean_*.fastq
metawrap binning -o ./s71 -t 24 -m 1000 -l 1500 -a ../03.assemble/s71/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s71_paired.clean_*.fastq
metawrap binning -o ./s72 -t 24 -m 1000 -l 1500 -a ../03.assemble/s72/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s72_paired.clean_*.fastq
metawrap binning -o ./s73 -t 24 -m 1000 -l 1500 -a ../03.assemble/s73/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s73_paired.clean_*.fastq
metawrap binning -o ./s74 -t 24 -m 1000 -l 1500 -a ../03.assemble/s74/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s74_paired.clean_*.fastq
metawrap binning -o ./s75 -t 24 -m 1000 -l 1500 -a ../03.assemble/s75/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s75_paired.clean_*.fastq
metawrap binning -o ./s76 -t 24 -m 1000 -l 1500 -a ../03.assemble/s76/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s76_paired.clean_*.fastq
metawrap binning -o ./s77 -t 24 -m 1000 -l 1500 -a ../03.assemble/s77/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s77_paired.clean_*.fastq
metawrap binning -o ./s78 -t 24 -m 1000 -l 1500 -a ../03.assemble/s78/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s78_paired.clean_*.fastq
metawrap binning -o ./s87 -t 24 -m 1000 -l 1500 -a ../03.assemble/s87/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s87_paired.clean_*.fastq
metawrap binning -o ./s88 -t 24 -m 1000 -l 1500 -a ../03.assemble/s88/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s88_paired.clean_*.fastq
metawrap binning -o ./s89 -t 24 -m 1000 -l 1500 -a ../03.assemble/s89/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s89_paired.clean_*.fastq










