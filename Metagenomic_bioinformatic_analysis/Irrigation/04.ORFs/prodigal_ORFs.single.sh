#!/bin/bash
#SBATCH -J ORF_prodigal
#SBATCH -p general
#SBATCH -o ORF_prodigal%j.txt
#SBATCH -e ORF_prodigal%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=65:00:00
#SBATCH --mem=250G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/bin
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s01/final.contigs.fa -a ./amino/s01.amino.faa -d ./nucl/s01.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s02/final.contigs.fa -a ./amino/s02.amino.faa -d ./nucl/s02.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s03/final.contigs.fa -a ./amino/s03.amino.faa -d ./nucl/s03.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s04/final.contigs.fa -a ./amino/s04.amino.faa -d ./nucl/s04.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s05/final.contigs.fa -a ./amino/s05.amino.faa -d ./nucl/s05.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s06/final.contigs.fa -a ./amino/s06.amino.faa -d ./nucl/s06.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s07/final.contigs.fa -a ./amino/s07.amino.faa -d ./nucl/s07.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s08/final.contigs.fa -a ./amino/s08.amino.faa -d ./nucl/s08.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s09/final.contigs.fa -a ./amino/s09.amino.faa -d ./nucl/s09.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s10/final.contigs.fa -a ./amino/s10.amino.faa -d ./nucl/s10.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s11/final.contigs.fa -a ./amino/s11.amino.faa -d ./nucl/s11.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s12/final.contigs.fa -a ./amino/s12.amino.faa -d ./nucl/s12.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s13/final.contigs.fa -a ./amino/s13.amino.faa -d ./nucl/s13.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s14/final.contigs.fa -a ./amino/s14.amino.faa -d ./nucl/s14.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s15/final.contigs.fa -a ./amino/s15.amino.faa -d ./nucl/s15.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s16/final.contigs.fa -a ./amino/s16.amino.faa -d ./nucl/s16.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s17/final.contigs.fa -a ./amino/s17.amino.faa -d ./nucl/s17.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s18/final.contigs.fa -a ./amino/s18.amino.faa -d ./nucl/s18.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s19/final.contigs.fa -a ./amino/s19.amino.faa -d ./nucl/s19.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s20/final.contigs.fa -a ./amino/s20.amino.faa -d ./nucl/s20.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s21/final.contigs.fa -a ./amino/s21.amino.faa -d ./nucl/s21.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s22/final.contigs.fa -a ./amino/s22.amino.faa -d ./nucl/s22.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s23/final.contigs.fa -a ./amino/s23.amino.faa -d ./nucl/s23.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s24/final.contigs.fa -a ./amino/s24.amino.faa -d ./nucl/s24.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s25/final.contigs.fa -a ./amino/s25.amino.faa -d ./nucl/s25.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s26/final.contigs.fa -a ./amino/s26.amino.faa -d ./nucl/s26.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s27/final.contigs.fa -a ./amino/s27.amino.faa -d ./nucl/s27.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s28/final.contigs.fa -a ./amino/s28.amino.faa -d ./nucl/s28.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s29/final.contigs.fa -a ./amino/s29.amino.faa -d ./nucl/s29.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s30/final.contigs.fa -a ./amino/s30.amino.faa -d ./nucl/s30.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s31/final.contigs.fa -a ./amino/s31.amino.faa -d ./nucl/s31.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s32/final.contigs.fa -a ./amino/s32.amino.faa -d ./nucl/s32.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s33/final.contigs.fa -a ./amino/s33.amino.faa -d ./nucl/s33.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s34/final.contigs.fa -a ./amino/s34.amino.faa -d ./nucl/s34.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s35/final.contigs.fa -a ./amino/s35.amino.faa -d ./nucl/s35.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s36/final.contigs.fa -a ./amino/s36.amino.faa -d ./nucl/s36.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s37/final.contigs.fa -a ./amino/s37.amino.faa -d ./nucl/s37.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s38/final.contigs.fa -a ./amino/s38.amino.faa -d ./nucl/s38.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s39/final.contigs.fa -a ./amino/s39.amino.faa -d ./nucl/s39.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s40/final.contigs.fa -a ./amino/s40.amino.faa -d ./nucl/s40.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s41/final.contigs.fa -a ./amino/s41.amino.faa -d ./nucl/s41.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s42/final.contigs.fa -a ./amino/s42.amino.faa -d ./nucl/s42.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s43/final.contigs.fa -a ./amino/s43.amino.faa -d ./nucl/s43.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s44/final.contigs.fa -a ./amino/s44.amino.faa -d ./nucl/s44.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s45/final.contigs.fa -a ./amino/s45.amino.faa -d ./nucl/s45.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s46/final.contigs.fa -a ./amino/s46.amino.faa -d ./nucl/s46.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s47/final.contigs.fa -a ./amino/s47.amino.faa -d ./nucl/s47.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s48/final.contigs.fa -a ./amino/s48.amino.faa -d ./nucl/s48.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s49/final.contigs.fa -a ./amino/s49.amino.faa -d ./nucl/s49.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s50/final.contigs.fa -a ./amino/s50.amino.faa -d ./nucl/s50.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s51/final.contigs.fa -a ./amino/s51.amino.faa -d ./nucl/s51.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s52/final.contigs.fa -a ./amino/s52.amino.faa -d ./nucl/s52.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s53/final.contigs.fa -a ./amino/s53.amino.faa -d ./nucl/s53.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s54/final.contigs.fa -a ./amino/s54.amino.faa -d ./nucl/s54.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s55/final.contigs.fa -a ./amino/s55.amino.faa -d ./nucl/s55.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s56/final.contigs.fa -a ./amino/s56.amino.faa -d ./nucl/s56.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s57/final.contigs.fa -a ./amino/s57.amino.faa -d ./nucl/s57.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s58/final.contigs.fa -a ./amino/s58.amino.faa -d ./nucl/s58.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s59/final.contigs.fa -a ./amino/s59.amino.faa -d ./nucl/s59.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s60/final.contigs.fa -a ./amino/s60.amino.faa -d ./nucl/s60.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s61/final.contigs.fa -a ./amino/s61.amino.faa -d ./nucl/s61.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s62/final.contigs.fa -a ./amino/s62.amino.faa -d ./nucl/s62.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s63/final.contigs.fa -a ./amino/s63.amino.faa -d ./nucl/s63.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s64/final.contigs.fa -a ./amino/s64.amino.faa -d ./nucl/s64.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s65/final.contigs.fa -a ./amino/s65.amino.faa -d ./nucl/s65.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s66/final.contigs.fa -a ./amino/s66.amino.faa -d ./nucl/s66.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s67/final.contigs.fa -a ./amino/s67.amino.faa -d ./nucl/s67.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s68/final.contigs.fa -a ./amino/s68.amino.faa -d ./nucl/s68.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s69/final.contigs.fa -a ./amino/s69.amino.faa -d ./nucl/s69.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s70/final.contigs.fa -a ./amino/s70.amino.faa -d ./nucl/s70.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s71/final.contigs.fa -a ./amino/s71.amino.faa -d ./nucl/s71.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s72/final.contigs.fa -a ./amino/s72.amino.faa -d ./nucl/s72.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s73/final.contigs.fa -a ./amino/s73.amino.faa -d ./nucl/s73.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s74/final.contigs.fa -a ./amino/s74.amino.faa -d ./nucl/s74.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s75/final.contigs.fa -a ./amino/s75.amino.faa -d ./nucl/s75.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s76/final.contigs.fa -a ./amino/s76.amino.faa -d ./nucl/s76.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s77/final.contigs.fa -a ./amino/s77.amino.faa -d ./nucl/s77.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s78/final.contigs.fa -a ./amino/s78.amino.faa -d ./nucl/s78.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s87/final.contigs.fa -a ./amino/s87.amino.faa -d ./nucl/s87.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s88/final.contigs.fa -a ./amino/s88.amino.faa -d ./nucl/s88.nucl.fnn -p meta
prodigal -i /N/project/luojp_CNH2/metagenomic01/03.assemble/s89/final.contigs.fa -a ./amino/s89.amino.faa -d ./nucl/s89.nucl.fnn -p meta








