#!/bin/bash
#SBATCH -J bigscap2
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


python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s41/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s41
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s42/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s42
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s43/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s43
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s44/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s44
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s45/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s45
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s46/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s46
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s47/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s47
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s48/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s48
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s49/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s49
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s50/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s50
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s51/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s51
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s52/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s52
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s53/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s53
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s54/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s54
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s55/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s55
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s56/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s56
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s57/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s57
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s58/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s58
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s59/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s59
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s60/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s60
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s61/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s61
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s62/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s62
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s63/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s63
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s64/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s64
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s65/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s65
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s66/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s66
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s67/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s67
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s68/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s68
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s69/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s69
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s70/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s70
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s71/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s71
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s72/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s72
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s73/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s73
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s74/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s74
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s75/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s75
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s76/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s76
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s77/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s77
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s78/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s78
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s87/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s87
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s88/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s88
python3 /N/project/luojp_CNH2/applications/BiG-SCAPE/bigscape.py -i ./antismash.10kb/s89/metag.gbk -c 24 --mode auto --mibig --cutoffs 0.5 -o ./BigScape.10kb/s89







