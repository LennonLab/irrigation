#!/bin/bash
#SBATCH -J refine3
#SBATCH -p general
#SBATCH -o refine3%j.txt
#SBATCH -e refine3%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=90:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

metawrap bin_refinement -o bin.refine70.5/s46 -t 24 -A binning/s46/concoct_bins/ -B binning/s46/metabat2_bins/ -C binning/s46/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s47 -t 24 -A binning/s47/concoct_bins/ -B binning/s47/metabat2_bins/ -C binning/s47/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s48 -t 24 -A binning/s48/concoct_bins/ -B binning/s48/metabat2_bins/ -C binning/s48/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s49 -t 24 -A binning/s49/concoct_bins/ -B binning/s49/metabat2_bins/ -C binning/s49/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s50 -t 24 -A binning/s50/concoct_bins/ -B binning/s50/metabat2_bins/ -C binning/s50/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s51 -t 24 -A binning/s51/concoct_bins/ -B binning/s51/metabat2_bins/ -C binning/s51/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s52 -t 24 -A binning/s52/concoct_bins/ -B binning/s52/metabat2_bins/ -C binning/s52/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s53 -t 24 -A binning/s53/concoct_bins/ -B binning/s53/metabat2_bins/ -C binning/s53/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s54 -t 24 -A binning/s54/concoct_bins/ -B binning/s54/metabat2_bins/ -C binning/s54/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s55 -t 24 -A binning/s55/concoct_bins/ -B binning/s55/metabat2_bins/ -C binning/s55/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s56 -t 24 -A binning/s56/concoct_bins/ -B binning/s56/metabat2_bins/ -C binning/s56/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s57 -t 24 -A binning/s57/concoct_bins/ -B binning/s57/metabat2_bins/ -C binning/s57/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s58 -t 24 -A binning/s58/concoct_bins/ -B binning/s58/metabat2_bins/ -C binning/s58/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s59 -t 24 -A binning/s59/concoct_bins/ -B binning/s59/metabat2_bins/ -C binning/s59/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s60 -t 24 -A binning/s60/concoct_bins/ -B binning/s60/metabat2_bins/ -C binning/s60/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s61 -t 24 -A binning/s61/concoct_bins/ -B binning/s61/metabat2_bins/ -C binning/s61/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s62 -t 24 -A binning/s62/concoct_bins/ -B binning/s62/metabat2_bins/ -C binning/s62/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s63 -t 24 -A binning/s63/concoct_bins/ -B binning/s63/metabat2_bins/ -C binning/s63/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s64 -t 24 -A binning/s64/concoct_bins/ -B binning/s64/metabat2_bins/ -C binning/s64/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s65 -t 24 -A binning/s65/concoct_bins/ -B binning/s65/metabat2_bins/ -C binning/s65/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s66 -t 24 -A binning/s66/concoct_bins/ -B binning/s66/metabat2_bins/ -C binning/s66/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s67 -t 24 -A binning/s67/concoct_bins/ -B binning/s67/metabat2_bins/ -C binning/s67/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s68 -t 24 -A binning/s68/concoct_bins/ -B binning/s68/metabat2_bins/ -C binning/s68/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s69 -t 24 -A binning/s69/concoct_bins/ -B binning/s69/metabat2_bins/ -C binning/s69/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s70 -t 24 -A binning/s70/concoct_bins/ -B binning/s70/metabat2_bins/ -C binning/s70/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s71 -t 24 -A binning/s71/concoct_bins/ -B binning/s71/metabat2_bins/ -C binning/s71/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s72 -t 24 -A binning/s72/concoct_bins/ -B binning/s72/metabat2_bins/ -C binning/s72/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s73 -t 24 -A binning/s73/concoct_bins/ -B binning/s73/metabat2_bins/ -C binning/s73/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s74 -t 24 -A binning/s74/concoct_bins/ -B binning/s74/metabat2_bins/ -C binning/s74/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s75 -t 24 -A binning/s75/concoct_bins/ -B binning/s75/metabat2_bins/ -C binning/s75/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s76 -t 24 -A binning/s76/concoct_bins/ -B binning/s76/metabat2_bins/ -C binning/s76/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s77 -t 24 -A binning/s77/concoct_bins/ -B binning/s77/metabat2_bins/ -C binning/s77/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s78 -t 24 -A binning/s78/concoct_bins/ -B binning/s78/metabat2_bins/ -C binning/s78/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s87 -t 24 -A binning/s87/concoct_bins/ -B binning/s87/metabat2_bins/ -C binning/s87/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s88 -t 24 -A binning/s88/concoct_bins/ -B binning/s88/metabat2_bins/ -C binning/s88/maxbin2_bins/ -c 70 -x 5
metawrap bin_refinement -o bin.refine70.5/s89 -t 24 -A binning/s89/concoct_bins/ -B binning/s89/metabat2_bins/ -C binning/s89/maxbin2_bins/ -c 70 -x 5




