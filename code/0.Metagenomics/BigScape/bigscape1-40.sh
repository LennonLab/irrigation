#!/bin/bash
#SBATCH -J bigscap1
#SBATCH -p general
#SBATCH -o bigscape%j.txt
#SBATCH -e bigscape%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=72:00:00
#SBATCH --mem=200G
#SBATCH -A r00324


python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s01/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s01
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s02/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s02
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s03/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s03
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s04/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s04
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s05/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s05
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s06/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s06
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s07/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s07
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s08/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s08
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s09/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s09
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s10/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s10
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s11/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s11
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s12/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s12
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s13/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s13
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s14/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s14
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s15/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s15
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s16/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s16
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s17/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s17
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s18/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s18
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s19/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s19
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s20/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s20
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s21/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s21
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s22/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s22
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s23/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s23
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s24/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s24
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s25/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s25
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s26/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s26
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s27/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s27
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s28/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s28
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s29/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s29
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s30/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s30
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s31/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s31
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s32/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s32
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s33/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s33
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s34/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s34
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s35/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s35
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s36/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s36
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s37/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s37
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s38/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s38
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s39/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s39
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s40/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s40







