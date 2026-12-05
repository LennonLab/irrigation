#!/bin/bash
#SBATCH -J refine1
#SBATCH -p general
#SBATCH -o refine1%j.txt
#SBATCH -e refine1%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=24:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

metawrap bin_refinement -o bin.refine70.5/s19 -t 24 -A binning/s19/concoct_bins/ -B binning/s19/metabat2_bins/ -C binning/s19/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s31 -t 24 -A binning/s31/concoct_bins/ -B binning/s31/metabat2_bins/ -C binning/s31/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s41 -t 24 -A binning/s41/concoct_bins/ -B binning/s41/metabat2_bins/ -C binning/s41/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s62 -t 24 -A binning/s62/concoct_bins/ -B binning/s62/metabat2_bins/ -C binning/s62/maxbin2_bins/ -c 70 -x 5



