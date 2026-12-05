#!/bin/bash
#SBATCH -J refine2
#SBATCH -p general
#SBATCH -o refine2%j.txt
#SBATCH -e refine2%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=70:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

metawrap bin_refinement -o bin.refine70.5/s21 -t 24 -A binning/s21/concoct_bins/ -B binning/s21/metabat2_bins/ -C binning/s21/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s22 -t 24 -A binning/s22/concoct_bins/ -B binning/s22/metabat2_bins/ -C binning/s22/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s23 -t 24 -A binning/s23/concoct_bins/ -B binning/s23/metabat2_bins/ -C binning/s23/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s24 -t 24 -A binning/s24/concoct_bins/ -B binning/s24/metabat2_bins/ -C binning/s24/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s25 -t 24 -A binning/s25/concoct_bins/ -B binning/s25/metabat2_bins/ -C binning/s25/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s26 -t 24 -A binning/s26/concoct_bins/ -B binning/s26/metabat2_bins/ -C binning/s26/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s27 -t 24 -A binning/s27/concoct_bins/ -B binning/s27/metabat2_bins/ -C binning/s27/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s28 -t 24 -A binning/s28/concoct_bins/ -B binning/s28/metabat2_bins/ -C binning/s28/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s29 -t 24 -A binning/s29/concoct_bins/ -B binning/s29/metabat2_bins/ -C binning/s29/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s30 -t 24 -A binning/s30/concoct_bins/ -B binning/s30/metabat2_bins/ -C binning/s30/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s31 -t 24 -A binning/s31/concoct_bins/ -B binning/s31/metabat2_bins/ -C binning/s31/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s32 -t 24 -A binning/s32/concoct_bins/ -B binning/s32/metabat2_bins/ -C binning/s32/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s33 -t 24 -A binning/s33/concoct_bins/ -B binning/s33/metabat2_bins/ -C binning/s33/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s34 -t 24 -A binning/s34/concoct_bins/ -B binning/s34/metabat2_bins/ -C binning/s34/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s35 -t 24 -A binning/s35/concoct_bins/ -B binning/s35/metabat2_bins/ -C binning/s35/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s36 -t 24 -A binning/s36/concoct_bins/ -B binning/s36/metabat2_bins/ -C binning/s36/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s37 -t 24 -A binning/s37/concoct_bins/ -B binning/s37/metabat2_bins/ -C binning/s37/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s38 -t 24 -A binning/s38/concoct_bins/ -B binning/s38/metabat2_bins/ -C binning/s38/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s39 -t 24 -A binning/s39/concoct_bins/ -B binning/s39/metabat2_bins/ -C binning/s39/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s40 -t 24 -A binning/s40/concoct_bins/ -B binning/s40/metabat2_bins/ -C binning/s40/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s41 -t 24 -A binning/s41/concoct_bins/ -B binning/s41/metabat2_bins/ -C binning/s41/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s42 -t 24 -A binning/s42/concoct_bins/ -B binning/s42/metabat2_bins/ -C binning/s42/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s43 -t 24 -A binning/s43/concoct_bins/ -B binning/s43/metabat2_bins/ -C binning/s43/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s44 -t 24 -A binning/s44/concoct_bins/ -B binning/s44/metabat2_bins/ -C binning/s44/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s45 -t 24 -A binning/s45/concoct_bins/ -B binning/s45/metabat2_bins/ -C binning/s45/maxbin2_bins/ -c 70 -x 5




