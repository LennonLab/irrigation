#!/bin/bash
#SBATCH -J vamb1
#SBATCH -p general
#SBATCH -o vamb1%j.txt
#SBATCH -e vamb1%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=96:00:00
#SBATCH --mem=300G
#SBATCH -A r00324

export PATH=$PATH:/N/project/luojp_CNH2/miniconda3/pkgs/spades-3.13.0-0/share/bin
# 1. Run your favorite metagenomic assembler on each sample individually
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s18_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s18_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s18
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s19_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s19_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s19
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s20_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s20_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s20
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s21_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s21_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s21
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s22_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s22_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s22
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s23_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s23_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s23
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s24_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s24_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s24
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s25_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s25_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s25
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s26_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s26_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s26
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s27_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s27_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s27
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s28_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s28_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s28
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s29_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s29_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s29
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s30_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s30_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s30
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s31_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s31_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s31
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s32_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s32_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s32
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s33_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s33_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s33
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s34_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s34_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s34
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s35_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s35_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s35
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s36_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s36_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s36
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s37_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s37_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s37
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s38_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s38_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s38
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s39_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s39_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s39
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s40_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s40_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s40
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s41_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s41_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s41
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s42_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s42_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s42
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s43_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s43_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s43
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s44_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s44_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s44
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s45_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s45_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s45
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s46_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s46_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s46
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s47_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s47_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s47
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s48_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s48_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s48
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s49_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s49_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s49
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s50_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s50_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s50
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s51_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s51_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s51
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s52_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s52_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s52
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s53_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s53_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s53
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s54_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s54_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s54
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s55_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s55_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s55
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s56_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s56_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s56
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s57_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s57_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s57
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s58_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s58_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s58
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s59_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s59_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s59
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s60_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s60_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s60
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s61_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s61_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s61
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s62_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s62_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s62
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s63_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s63_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s63
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s64_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s64_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s64
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s65_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s65_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s65
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s66_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s66_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s66
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s67_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s67_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s67
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s68_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s68_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s68
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s69_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s69_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s69
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s70_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s70_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s70
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s71_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s71_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s71
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s72_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s72_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s72
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s73_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s73_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s73
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s74_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s74_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s74
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s75_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s75_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s75
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s76_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s76_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s76
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s77_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s77_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s77
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s78_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s78_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s78
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s87_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s87_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s87
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s88_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s88_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s88
spades.py --meta -1 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s89_paired_R1.clean.fq.gz -2 /N/project/luojp_CNH2/metagenomic01/02.cleandata/s89_paired_R2.clean.fq.gz -k 21,29,39,59,79,99 -t 24 -m 200 -o ./assemblies/s89



# 2. Concatenate the input contigs to a single FASTA file discarding very short contigs (e.g. < 2 kbp)
#python /N/project/luojp_CNH2/metagenomic01/05.binning/vamb/vamb-master/src/concatenate.py /path/to/catalogue.fna.gz /path/to/assemblies/sample1/contigs.fasta /path/to/assemblies/sample2/contigs.fasta
