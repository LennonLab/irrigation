#!/bin/bash
#SBATCH -J bigscap1
#SBATCH -p general
#SBATCH -o bigscape%j.txt
#SBATCH -e bigscape%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=90:00:00
#SBATCH --mem=300G
#SBATCH -A r00324

sed -n '/##FASTA/q;p' s61/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s61/s61.CDS_names.txt
sed -n '/##FASTA/q;p' s62/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s62/s62.CDS_names.txt
sed -n '/##FASTA/q;p' s63/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s63/s63.CDS_names.txt
sed -n '/##FASTA/q;p' s64/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s64/s64.CDS_names.txt
sed -n '/##FASTA/q;p' s65/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s65/s65.CDS_names.txt
sed -n '/##FASTA/q;p' s66/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s66/s66.CDS_names.txt
sed -n '/##FASTA/q;p' s67/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s67/s67.CDS_names.txt
sed -n '/##FASTA/q;p' s68/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s68/s68.CDS_names.txt
sed -n '/##FASTA/q;p' s69/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s69/s69.CDS_names.txt
sed -n '/##FASTA/q;p' s70/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s70/s70.CDS_names.txt
sed -n '/##FASTA/q;p' s71/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s71/s71.CDS_names.txt
sed -n '/##FASTA/q;p' s72/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s72/s72.CDS_names.txt
sed -n '/##FASTA/q;p' s73/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s73/s73.CDS_names.txt
sed -n '/##FASTA/q;p' s74/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s74/s74.CDS_names.txt
sed -n '/##FASTA/q;p' s75/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s75/s75.CDS_names.txt
sed -n '/##FASTA/q;p' s76/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s76/s76.CDS_names.txt
sed -n '/##FASTA/q;p' s77/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s77/s77.CDS_names.txt
sed -n '/##FASTA/q;p' s78/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s78/s78.CDS_names.txt
sed -n '/##FASTA/q;p' s87/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s87/s87.CDS_names.txt
sed -n '/##FASTA/q;p' s88/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s88/s88.CDS_names.txt
sed -n '/##FASTA/q;p' s89/metagG.gff | awk '$3=="CDS"' | awk '{print $9'} | awk 'gsub(";.*","")' | awk 'gsub("ID=","")' > s89/s89.CDS_names.txt








# 从氨基酸序列中提取序列名称
sed -n 's/^>\(\S\+\).*$/\1/p' s61/*.faa > s61/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s62/*.faa > s62/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s63/*.faa > s63/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s64/*.faa > s64/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s65/*.faa > s65/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s66/*.faa > s66/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s67/*.faa > s67/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s68/*.faa > s68/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s69/*.faa > s69/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s70/*.faa > s70/cds.id

sed -n 's/^>\(\S\+\).*$/\1/p' s71/*.faa > s71/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s72/*.faa > s72/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s73/*.faa > s73/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s74/*.faa > s74/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s75/*.faa > s75/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s76/*.faa > s76/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s77/*.faa > s77/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s78/*.faa > s78/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s87/*.faa > s87/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s88/*.faa > s88/cds.id
sed -n 's/^>\(\S\+\).*$/\1/p' s89/*.faa > s89/cds.id


# 基于cds.id从 .ffn 中提取编码序列
seqtk subseq s61/*.ffn s61/cds.id > s61/cds.fa
seqtk subseq s62/*.ffn s62/cds.id > s62/cds.fa
seqtk subseq s63/*.ffn s63/cds.id > s63/cds.fa
seqtk subseq s64/*.ffn s64/cds.id > s64/cds.fa
seqtk subseq s65/*.ffn s65/cds.id > s65/cds.fa
seqtk subseq s66/*.ffn s66/cds.id > s66/cds.fa
seqtk subseq s67/*.ffn s67/cds.id > s67/cds.fa
seqtk subseq s68/*.ffn s68/cds.id > s68/cds.fa
seqtk subseq s69/*.ffn s69/cds.id > s69/cds.fa
seqtk subseq s70/*.ffn s70/cds.id > s70/cds.fa

seqtk subseq s71/*.ffn s71/cds.id > s71/cds.fa
seqtk subseq s72/*.ffn s72/cds.id > s72/cds.fa
seqtk subseq s73/*.ffn s73/cds.id > s73/cds.fa
seqtk subseq s74/*.ffn s74/cds.id > s74/cds.fa
seqtk subseq s75/*.ffn s75/cds.id > s75/cds.fa
seqtk subseq s76/*.ffn s76/cds.id > s76/cds.fa
seqtk subseq s77/*.ffn s77/cds.id > s77/cds.fa
seqtk subseq s78/*.ffn s78/cds.id > s78/cds.fa
seqtk subseq s87/*.ffn s87/cds.id > s87/cds.fa
seqtk subseq s88/*.ffn s88/cds.id > s88/cds.fa
seqtk subseq s89/*.ffn s89/cds.id > s89/cds.fa



