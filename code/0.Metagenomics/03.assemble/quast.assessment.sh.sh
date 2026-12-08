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

python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s01/final.contigs.fa -o ./quast.evaluation/s01
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s02/final.contigs.fa -o ./quast.evaluation/s02
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s03/final.contigs.fa -o ./quast.evaluation/s03
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s04/final.contigs.fa -o ./quast.evaluation/s04
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s05/final.contigs.fa -o ./quast.evaluation/s05
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s06/final.contigs.fa -o ./quast.evaluation/s06
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s07/final.contigs.fa -o ./quast.evaluation/s07
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s08/final.contigs.fa -o ./quast.evaluation/s08
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s09/final.contigs.fa -o ./quast.evaluation/s09
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s10/final.contigs.fa -o ./quast.evaluation/s10
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s11/final.contigs.fa -o ./quast.evaluation/s11
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s12/final.contigs.fa -o ./quast.evaluation/s12
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s13/final.contigs.fa -o ./quast.evaluation/s13
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s14/final.contigs.fa -o ./quast.evaluation/s14
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s15/final.contigs.fa -o ./quast.evaluation/s15
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s16/final.contigs.fa -o ./quast.evaluation/s16
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s17/final.contigs.fa -o ./quast.evaluation/s17
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s18/final.contigs.fa -o ./quast.evaluation/s18
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s19/final.contigs.fa -o ./quast.evaluation/s19
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s20/final.contigs.fa -o ./quast.evaluation/s20
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s21/final.contigs.fa -o ./quast.evaluation/s21
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s22/final.contigs.fa -o ./quast.evaluation/s22
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s23/final.contigs.fa -o ./quast.evaluation/s23
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s24/final.contigs.fa -o ./quast.evaluation/s24
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s25/final.contigs.fa -o ./quast.evaluation/s25
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s26/final.contigs.fa -o ./quast.evaluation/s26
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s27/final.contigs.fa -o ./quast.evaluation/s27
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s28/final.contigs.fa -o ./quast.evaluation/s28
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s29/final.contigs.fa -o ./quast.evaluation/s29
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s30/final.contigs.fa -o ./quast.evaluation/s30
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s31/final.contigs.fa -o ./quast.evaluation/s31
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s32/final.contigs.fa -o ./quast.evaluation/s32
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s33/final.contigs.fa -o ./quast.evaluation/s33
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s34/final.contigs.fa -o ./quast.evaluation/s34
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s35/final.contigs.fa -o ./quast.evaluation/s35
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s36/final.contigs.fa -o ./quast.evaluation/s36
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s37/final.contigs.fa -o ./quast.evaluation/s37
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s38/final.contigs.fa -o ./quast.evaluation/s38
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s39/final.contigs.fa -o ./quast.evaluation/s39
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s40/final.contigs.fa -o ./quast.evaluation/s40
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s41/final.contigs.fa -o ./quast.evaluation/s41
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s42/final.contigs.fa -o ./quast.evaluation/s42
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s43/final.contigs.fa -o ./quast.evaluation/s43
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s44/final.contigs.fa -o ./quast.evaluation/s44
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s45/final.contigs.fa -o ./quast.evaluation/s45
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s46/final.contigs.fa -o ./quast.evaluation/s46
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s47/final.contigs.fa -o ./quast.evaluation/s47
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s48/final.contigs.fa -o ./quast.evaluation/s48
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s49/final.contigs.fa -o ./quast.evaluation/s49
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s50/final.contigs.fa -o ./quast.evaluation/s50
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s51/final.contigs.fa -o ./quast.evaluation/s51
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s52/final.contigs.fa -o ./quast.evaluation/s52
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s53/final.contigs.fa -o ./quast.evaluation/s53
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s54/final.contigs.fa -o ./quast.evaluation/s54
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s55/final.contigs.fa -o ./quast.evaluation/s55
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s56/final.contigs.fa -o ./quast.evaluation/s56
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s57/final.contigs.fa -o ./quast.evaluation/s57
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s58/final.contigs.fa -o ./quast.evaluation/s58
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s59/final.contigs.fa -o ./quast.evaluation/s59
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s60/final.contigs.fa -o ./quast.evaluation/s60
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s61/final.contigs.fa -o ./quast.evaluation/s61
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s62/final.contigs.fa -o ./quast.evaluation/s62
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s63/final.contigs.fa -o ./quast.evaluation/s63
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s64/final.contigs.fa -o ./quast.evaluation/s64
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s65/final.contigs.fa -o ./quast.evaluation/s65
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s66/final.contigs.fa -o ./quast.evaluation/s66
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s67/final.contigs.fa -o ./quast.evaluation/s67
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s68/final.contigs.fa -o ./quast.evaluation/s68
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s69/final.contigs.fa -o ./quast.evaluation/s69
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s70/final.contigs.fa -o ./quast.evaluation/s70
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s71/final.contigs.fa -o ./quast.evaluation/s71
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s72/final.contigs.fa -o ./quast.evaluation/s72
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s73/final.contigs.fa -o ./quast.evaluation/s73
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s74/final.contigs.fa -o ./quast.evaluation/s74
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s75/final.contigs.fa -o ./quast.evaluation/s75
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s76/final.contigs.fa -o ./quast.evaluation/s76
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s77/final.contigs.fa -o ./quast.evaluation/s77
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s78/final.contigs.fa -o ./quast.evaluation/s78
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s87/final.contigs.fa -o ./quast.evaluation/s87
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s88/final.contigs.fa -o ./quast.evaluation/s88
python /geode2/home/u050/luojip/Quartz/miniconda3/bin/quast -t 24 ./s89/final.contigs.fa -o ./quast.evaluation/s89

