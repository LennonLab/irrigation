#!/bin/bash
#SBATCH -J KEGG
#SBATCH -p general
#SBATCH -o KEGG%j.txt
#SBATCH -e KEGG%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=96:00:00
#SBATCH --mem=500G
#SBATCH -A r00324


wget https://mmseqs.com/metaeuk/metaeuk-linux.tar.gz
tar -xzf metaeuk-linux-avx2.tar.gz
export PATH=$PWD/metaeuk/bin:$PATH


# 1. 下载RefSeq Fungi protein
wget -r -np -nd -A "*protein.faa.gz" ftp://ftp.ncbi.nlm.nih.gov/refseq/release/fungi/

gunzip *.gz
cat *.faa > refseq_fungi_proteins.faa


# 2.下载UniProt Fungi (Swiss-Prot)
wget "https://rest.uniprot.org/uniprotkb/stream?compressed=true&format=fasta&query=taxonomy_id:4751+AND+reviewed:true" \
-O uniprot_fungi_swissprot.fasta.gz

gunzip *.gz

cat refseq_fungi_proteins.faa uniprot_fungi_swissprot.fasta > fungi_proteins.fasta

cd-hit -i fungi_proteins.fast -o fungi_proteins_nr.fasta -c 0.95 -n 5 -T 32 -M 0


conda install -c conda-forge tiara deepmicrobefinder