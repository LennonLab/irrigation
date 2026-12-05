#!/bin/bash
#SBATCH -J anti20
#SBATCH -p general
#SBATCH -o antismash%j.txt
#SBATCH -e antismash%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=24
#SBATCH --time=90:00:00
#SBATCH --mem=250G
#SBATCH -A r00324


##注意，gbk文件第一行日期出现了中文要替换成英文，否则会报错
#antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s01/metag.gbk --output-dir ./single/s01
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s37/metag.gbk --output-dir ./single/s37
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s38/metag.gbk --output-dir ./single/s38
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s39/metag.gbk --output-dir ./single/s39
antismash --cb-general --cb-subclusters --cb-knownclusters --asf --pfam2go --cc-mibig --genefinding-tool prodigal --smcog-trees --allow-long-headers /N/project/luojp_CNH2/metagenomic01/prokka.5kb/s40/metag.gbk --output-dir ./single/s40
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

