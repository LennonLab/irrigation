#!/bin/bash
#SBATCH -J bin2
#SBATCH -p general
#SBATCH -o binning2%j.txt
#SBATCH -e binning2%j.err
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

metawrap binning -o ./s26 -t 24 -m 1000 -l 1500 -a ../03.assemble/s26/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s26_paired.clean_*.fastq
metawrap binning -o ./s27 -t 24 -m 1000 -l 1500 -a ../03.assemble/s27/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s27_paired.clean_*.fastq
metawrap binning -o ./s28 -t 24 -m 1000 -l 1500 -a ../03.assemble/s28/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s28_paired.clean_*.fastq
metawrap binning -o ./s29 -t 24 -m 1000 -l 1500 -a ../03.assemble/s29/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s29_paired.clean_*.fastq
metawrap binning -o ./s30 -t 24 -m 1000 -l 1500 -a ../03.assemble/s30/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s30_paired.clean_*.fastq
metawrap binning -o ./s31 -t 24 -m 1000 -l 1500 -a ../03.assemble/s31/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s31_paired.clean_*.fastq
metawrap binning -o ./s32 -t 24 -m 1000 -l 1500 -a ../03.assemble/s32/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s32_paired.clean_*.fastq
metawrap binning -o ./s33 -t 24 -m 1000 -l 1500 -a ../03.assemble/s33/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s33_paired.clean_*.fastq
metawrap binning -o ./s34 -t 24 -m 1000 -l 1500 -a ../03.assemble/s34/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s34_paired.clean_*.fastq
metawrap binning -o ./s35 -t 24 -m 1000 -l 1500 -a ../03.assemble/s35/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s35_paired.clean_*.fastq
metawrap binning -o ./s36 -t 24 -m 1000 -l 1500 -a ../03.assemble/s36/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s36_paired.clean_*.fastq
metawrap binning -o ./s37 -t 24 -m 1000 -l 1500 -a ../03.assemble/s37/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s37_paired.clean_*.fastq
metawrap binning -o ./s38 -t 24 -m 1000 -l 1500 -a ../03.assemble/s38/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s38_paired.clean_*.fastq
metawrap binning -o ./s39 -t 24 -m 1000 -l 1500 -a ../03.assemble/s39/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s39_paired.clean_*.fastq
metawrap binning -o ./s40 -t 24 -m 1000 -l 1500 -a ../03.assemble/s40/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s40_paired.clean_*.fastq
metawrap binning -o ./s41 -t 24 -m 1000 -l 1500 -a ../03.assemble/s41/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s41_paired.clean_*.fastq
metawrap binning -o ./s42 -t 24 -m 1000 -l 1500 -a ../03.assemble/s42/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s42_paired.clean_*.fastq
metawrap binning -o ./s43 -t 24 -m 1000 -l 1500 -a ../03.assemble/s43/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s43_paired.clean_*.fastq
metawrap binning -o ./s44 -t 24 -m 1000 -l 1500 -a ../03.assemble/s44/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s44_paired.clean_*.fastq
metawrap binning -o ./s45 -t 24 -m 1000 -l 1500 -a ../03.assemble/s45/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s45_paired.clean_*.fastq
metawrap binning -o ./s46 -t 24 -m 1000 -l 1500 -a ../03.assemble/s46/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s46_paired.clean_*.fastq
metawrap binning -o ./s47 -t 24 -m 1000 -l 1500 -a ../03.assemble/s47/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s47_paired.clean_*.fastq
metawrap binning -o ./s48 -t 24 -m 1000 -l 1500 -a ../03.assemble/s48/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s48_paired.clean_*.fastq
metawrap binning -o ./s49 -t 24 -m 1000 -l 1500 -a ../03.assemble/s49/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s49_paired.clean_*.fastq
metawrap binning -o ./s50 -t 24 -m 1000 -l 1500 -a ../03.assemble/s50/final.contigs.fa  --metabat2 --maxbin2 --concoct 02.cleandata/s50_paired.clean_*.fastq










