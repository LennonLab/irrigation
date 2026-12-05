#!/bin/bash
#SBATCH -J checkm1
#SBATCH -p general
#SBATCH -o checkm1%j.txt
#SBATCH -e checkm1%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=35:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

# source activate checkm
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s51_qa.txt bin.refine70.5/s51/metawrap_70_5_bins ./checkm/s51
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s52_qa.txt bin.refine70.5/s52/metawrap_70_5_bins ./checkm/s52
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s53_qa.txt bin.refine70.5/s53/metawrap_70_5_bins ./checkm/s53
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s54_qa.txt bin.refine70.5/s54/metawrap_70_5_bins ./checkm/s54
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s55_qa.txt bin.refine70.5/s55/metawrap_70_5_bins ./checkm/s55
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s56_qa.txt bin.refine70.5/s56/metawrap_70_5_bins ./checkm/s56
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s57_qa.txt bin.refine70.5/s57/metawrap_70_5_bins ./checkm/s57
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s58_qa.txt bin.refine70.5/s58/metawrap_70_5_bins ./checkm/s58
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s59_qa.txt bin.refine70.5/s59/metawrap_70_5_bins ./checkm/s59
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s60_qa.txt bin.refine70.5/s60/metawrap_70_5_bins ./checkm/s60
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s61_qa.txt bin.refine70.5/s61/metawrap_70_5_bins ./checkm/s61
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s62_qa.txt bin.refine70.5/s62/metawrap_70_5_bins ./checkm/s62
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s63_qa.txt bin.refine70.5/s63/metawrap_70_5_bins ./checkm/s63
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s64_qa.txt bin.refine70.5/s64/metawrap_70_5_bins ./checkm/s64
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s65_qa.txt bin.refine70.5/s65/metawrap_70_5_bins ./checkm/s65
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s66_qa.txt bin.refine70.5/s66/metawrap_70_5_bins ./checkm/s66
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s67_qa.txt bin.refine70.5/s67/metawrap_70_5_bins ./checkm/s67
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s68_qa.txt bin.refine70.5/s68/metawrap_70_5_bins ./checkm/s68
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s69_qa.txt bin.refine70.5/s69/metawrap_70_5_bins ./checkm/s69
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s70_qa.txt bin.refine70.5/s70/metawrap_70_5_bins ./checkm/s70
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s71_qa.txt bin.refine70.5/s71/metawrap_70_5_bins ./checkm/s71
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s72_qa.txt bin.refine70.5/s72/metawrap_70_5_bins ./checkm/s72
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s73_qa.txt bin.refine70.5/s73/metawrap_70_5_bins ./checkm/s73
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s74_qa.txt bin.refine70.5/s74/metawrap_70_5_bins ./checkm/s74
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s75_qa.txt bin.refine70.5/s75/metawrap_70_5_bins ./checkm/s75
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s76_qa.txt bin.refine70.5/s76/metawrap_70_5_bins ./checkm/s76
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s77_qa.txt bin.refine70.5/s77/metawrap_70_5_bins ./checkm/s77
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s78_qa.txt bin.refine70.5/s78/metawrap_70_5_bins ./checkm/s78
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s87_qa.txt bin.refine70.5/s87/metawrap_70_5_bins ./checkm/s87
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s88_qa.txt bin.refine70.5/s88/metawrap_70_5_bins ./checkm/s88
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s89_qa.txt bin.refine70.5/s89/metawrap_70_5_bins ./checkm/s89

