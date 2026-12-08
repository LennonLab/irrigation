#!/bin/bash
#SBATCH -J mmi
#SBATCH -p general
#SBATCH -o mmi%j.txt
#SBATCH -e mmi%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=24:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

#创建索引文件mmi
minimap2 -d s01.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s01.contigs.fna.gz
minimap2 -d s02.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s02.contigs.fna.gz
minimap2 -d s03.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s03.contigs.fna.gz
minimap2 -d s04.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s04.contigs.fna.gz
minimap2 -d s05.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s05.contigs.fna.gz
minimap2 -d s06.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s06.contigs.fna.gz
minimap2 -d s07.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s07.contigs.fna.gz
minimap2 -d s08.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s08.contigs.fna.gz
minimap2 -d s09.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s09.contigs.fna.gz
minimap2 -d s10.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s10.contigs.fna.gz
minimap2 -d s11.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s11.contigs.fna.gz
minimap2 -d s12.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s12.contigs.fna.gz
minimap2 -d s13.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s13.contigs.fna.gz
minimap2 -d s14.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s14.contigs.fna.gz
minimap2 -d s15.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s15.contigs.fna.gz
minimap2 -d s16.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s16.contigs.fna.gz
minimap2 -d s17.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s17.contigs.fna.gz
minimap2 -d s18.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s18.contigs.fna.gz
minimap2 -d s19.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s19.contigs.fna.gz
minimap2 -d s20.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s20.contigs.fna.gz
minimap2 -d s21.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s21.contigs.fna.gz
minimap2 -d s22.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s22.contigs.fna.gz
minimap2 -d s23.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s23.contigs.fna.gz
minimap2 -d s24.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s24.contigs.fna.gz
minimap2 -d s25.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s25.contigs.fna.gz
minimap2 -d s26.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s26.contigs.fna.gz
minimap2 -d s27.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s27.contigs.fna.gz
minimap2 -d s28.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s28.contigs.fna.gz
minimap2 -d s29.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s29.contigs.fna.gz
minimap2 -d s30.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s30.contigs.fna.gz
minimap2 -d s31.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s31.contigs.fna.gz
minimap2 -d s32.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s32.contigs.fna.gz
minimap2 -d s33.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s33.contigs.fna.gz
minimap2 -d s34.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s34.contigs.fna.gz
minimap2 -d s35.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s35.contigs.fna.gz
minimap2 -d s36.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s36.contigs.fna.gz
minimap2 -d s37.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s37.contigs.fna.gz
minimap2 -d s38.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s38.contigs.fna.gz
minimap2 -d s39.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s39.contigs.fna.gz
minimap2 -d s40.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s40.contigs.fna.gz
minimap2 -d s41.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s41.contigs.fna.gz
minimap2 -d s42.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s42.contigs.fna.gz
minimap2 -d s43.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s43.contigs.fna.gz
minimap2 -d s44.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s44.contigs.fna.gz
minimap2 -d s45.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s45.contigs.fna.gz
minimap2 -d s46.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s46.contigs.fna.gz
minimap2 -d s47.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s47.contigs.fna.gz
minimap2 -d s48.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s48.contigs.fna.gz
minimap2 -d s49.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s49.contigs.fna.gz
minimap2 -d s50.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s50.contigs.fna.gz
minimap2 -d s51.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s51.contigs.fna.gz
minimap2 -d s52.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s52.contigs.fna.gz
minimap2 -d s53.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s53.contigs.fna.gz
minimap2 -d s54.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s54.contigs.fna.gz
minimap2 -d s55.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s55.contigs.fna.gz
minimap2 -d s56.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s56.contigs.fna.gz
minimap2 -d s57.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s57.contigs.fna.gz
minimap2 -d s58.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s58.contigs.fna.gz
minimap2 -d s59.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s59.contigs.fna.gz
minimap2 -d s60.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s60.contigs.fna.gz
minimap2 -d s61.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s61.contigs.fna.gz
minimap2 -d s62.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s62.contigs.fna.gz
minimap2 -d s63.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s63.contigs.fna.gz
minimap2 -d s64.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s64.contigs.fna.gz
minimap2 -d s65.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s65.contigs.fna.gz
minimap2 -d s66.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s66.contigs.fna.gz
minimap2 -d s67.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s67.contigs.fna.gz
minimap2 -d s68.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s68.contigs.fna.gz
minimap2 -d s69.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s69.contigs.fna.gz
minimap2 -d s70.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s70.contigs.fna.gz
minimap2 -d s71.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s71.contigs.fna.gz
minimap2 -d s72.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s72.contigs.fna.gz
minimap2 -d s73.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s73.contigs.fna.gz
minimap2 -d s74.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s74.contigs.fna.gz
minimap2 -d s75.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s75.contigs.fna.gz
minimap2 -d s76.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s76.contigs.fna.gz
minimap2 -d s77.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s77.contigs.fna.gz
minimap2 -d s78.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s78.contigs.fna.gz
minimap2 -d s87.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s87.contigs.fna.gz
minimap2 -d s88.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s88.contigs.fna.gz
minimap2 -d s89.mmi /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/concatenate/s89.contigs.fna.gz









