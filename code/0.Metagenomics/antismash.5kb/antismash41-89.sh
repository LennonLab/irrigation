#!/bin/bash
#SBATCH -J anti20
#SBATCH -p general
#SBATCH -o antismash%j.txt
#SBATCH -e antismash%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=96:00:00
#SBATCH --mem=250G
#SBATCH -A r00324


##注意，gbk文件第一行日期出现了中文要替换成英文，否则会报错
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s41/metag.gbk --output-dir ./single/s41
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s42/metag.gbk --output-dir ./single/s42
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s43/metag.gbk --output-dir ./single/s43
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s44/metag.gbk --output-dir ./single/s44
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s45/metag.gbk --output-dir ./single/s45
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s46/metag.gbk --output-dir ./single/s46
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s47/metag.gbk --output-dir ./single/s47
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s48/metag.gbk --output-dir ./single/s48
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s49/metag.gbk --output-dir ./single/s49
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s50/metag.gbk --output-dir ./single/s50
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s51/metag.gbk --output-dir ./single/s51
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s52/metag.gbk --output-dir ./single/s52
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s53/metag.gbk --output-dir ./single/s53
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s54/metag.gbk --output-dir ./single/s54
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s55/metag.gbk --output-dir ./single/s55
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s56/metag.gbk --output-dir ./single/s56
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s57/metag.gbk --output-dir ./single/s57
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s58/metag.gbk --output-dir ./single/s58
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s59/metag.gbk --output-dir ./single/s59
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s60/metag.gbk --output-dir ./single/s60
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s61/metag.gbk --output-dir ./single/s61
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s62/metag.gbk --output-dir ./single/s62
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s63/metag.gbk --output-dir ./single/s63
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s64/metag.gbk --output-dir ./single/s64
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s65/metag.gbk --output-dir ./single/s65
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s66/metag.gbk --output-dir ./single/s66
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s67/metag.gbk --output-dir ./single/s67
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s68/metag.gbk --output-dir ./single/s68
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s69/metag.gbk --output-dir ./single/s69
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s70/metag.gbk --output-dir ./single/s70
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s71/metag.gbk --output-dir ./single/s71
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s72/metag.gbk --output-dir ./single/s72
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s73/metag.gbk --output-dir ./single/s73
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s74/metag.gbk --output-dir ./single/s74
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s75/metag.gbk --output-dir ./single/s75
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s76/metag.gbk --output-dir ./single/s76
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s77/metag.gbk --output-dir ./single/s77
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s78/metag.gbk --output-dir ./single/s78
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s87/metag.gbk --output-dir ./single/s87
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s88/metag.gbk --output-dir ./single/s88
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s89/metag.gbk --output-dir ./single/s89

