#!/bin/bash
#SBATCH -J quast
#SBATCH -p general
#SBATCH -o quast%j.txt
#SBATCH -e quast%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=20:00:00
#SBATCH --mem=100G
#SBATCH -A r00324

# awk 'BEGIN{RS=">";ORS="";first=1} /^/{if(length($0)>5000){if(first){first=0}else{print ">"}print}}' ./s01/final.contigs.fa > ./5kb.contigs/s01.contigs.fasta

seqtk seq ./s01/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s01.contigs.fasta
seqtk seq ./s02/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s02.contigs.fasta
seqtk seq ./s03/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s03.contigs.fasta
seqtk seq ./s04/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s04.contigs.fasta
seqtk seq ./s05/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s05.contigs.fasta
seqtk seq ./s06/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s06.contigs.fasta
seqtk seq ./s07/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s07.contigs.fasta
seqtk seq ./s08/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s08.contigs.fasta
seqtk seq ./s09/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s09.contigs.fasta
seqtk seq ./s10/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s10.contigs.fasta
seqtk seq ./s11/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s11.contigs.fasta
seqtk seq ./s12/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s12.contigs.fasta
seqtk seq ./s13/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s13.contigs.fasta
seqtk seq ./s14/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s14.contigs.fasta
seqtk seq ./s15/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s15.contigs.fasta
seqtk seq ./s16/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s16.contigs.fasta
seqtk seq ./s17/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s17.contigs.fasta
seqtk seq ./s18/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s18.contigs.fasta
seqtk seq ./s19/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s19.contigs.fasta
seqtk seq ./s20/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s20.contigs.fasta
seqtk seq ./s21/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s21.contigs.fasta
seqtk seq ./s22/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s22.contigs.fasta
seqtk seq ./s23/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s23.contigs.fasta
seqtk seq ./s24/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s24.contigs.fasta
seqtk seq ./s25/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s25.contigs.fasta
seqtk seq ./s26/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s26.contigs.fasta
seqtk seq ./s27/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s27.contigs.fasta
seqtk seq ./s28/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s28.contigs.fasta
seqtk seq ./s29/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s29.contigs.fasta
seqtk seq ./s30/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s30.contigs.fasta
seqtk seq ./s31/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s31.contigs.fasta
seqtk seq ./s32/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s32.contigs.fasta
seqtk seq ./s33/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s33.contigs.fasta
seqtk seq ./s34/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s34.contigs.fasta
seqtk seq ./s35/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s35.contigs.fasta
seqtk seq ./s36/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s36.contigs.fasta
seqtk seq ./s37/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s37.contigs.fasta
seqtk seq ./s38/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s38.contigs.fasta
seqtk seq ./s39/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s39.contigs.fasta
seqtk seq ./s40/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s40.contigs.fasta
seqtk seq ./s41/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s41.contigs.fasta
seqtk seq ./s42/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s42.contigs.fasta
seqtk seq ./s43/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s43.contigs.fasta
seqtk seq ./s44/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s44.contigs.fasta
seqtk seq ./s45/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s45.contigs.fasta
seqtk seq ./s46/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s46.contigs.fasta
seqtk seq ./s47/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s47.contigs.fasta
seqtk seq ./s48/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s48.contigs.fasta
seqtk seq ./s49/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s49.contigs.fasta
seqtk seq ./s50/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s50.contigs.fasta
seqtk seq ./s51/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s51.contigs.fasta
seqtk seq ./s52/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s52.contigs.fasta
seqtk seq ./s53/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s53.contigs.fasta
seqtk seq ./s54/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s54.contigs.fasta
seqtk seq ./s55/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s55.contigs.fasta
seqtk seq ./s56/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s56.contigs.fasta
seqtk seq ./s57/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s57.contigs.fasta
seqtk seq ./s58/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s58.contigs.fasta
seqtk seq ./s59/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s59.contigs.fasta
seqtk seq ./s60/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s60.contigs.fasta
seqtk seq ./s61/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s61.contigs.fasta
seqtk seq ./s62/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s62.contigs.fasta
seqtk seq ./s63/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s63.contigs.fasta
seqtk seq ./s64/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s64.contigs.fasta
seqtk seq ./s65/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s65.contigs.fasta
seqtk seq ./s66/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s66.contigs.fasta
seqtk seq ./s67/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s67.contigs.fasta
seqtk seq ./s68/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s68.contigs.fasta
seqtk seq ./s69/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s69.contigs.fasta
seqtk seq ./s70/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s70.contigs.fasta
seqtk seq ./s71/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s71.contigs.fasta
seqtk seq ./s72/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s72.contigs.fasta
seqtk seq ./s73/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s73.contigs.fasta
seqtk seq ./s74/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s74.contigs.fasta
seqtk seq ./s75/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s75.contigs.fasta
seqtk seq ./s76/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s76.contigs.fasta
seqtk seq ./s77/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s77.contigs.fasta
seqtk seq ./s78/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s78.contigs.fasta
seqtk seq ./s87/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s87.contigs.fasta
seqtk seq ./s88/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s88.contigs.fasta
seqtk seq ./s89/final.contigs.fa | awk '{if(NR%2==1){header=$0}else{if(length($0)>5000){print header;print $0}}}' > ./5kb.contigs/s89.contigs.fasta







