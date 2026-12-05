#!/bin/bash
#SBATCH -J checkm1
#SBATCH -p general
#SBATCH -o checkm1%j.txt
#SBATCH -e checkm1%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=luojip@iu.edu
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=24
#SBATCH --time=45:00:00
#SBATCH --mem=200G
#SBATCH -A r00324

# source activate checkm
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s01_qa.txt bin.refine70.5/s01/metawrap_70_5_bins ./checkm/s01
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s02_qa.txt bin.refine70.5/s02/metawrap_70_5_bins ./checkm/s02
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s03_qa.txt bin.refine70.5/s03/metawrap_70_5_bins ./checkm/s03
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s04_qa.txt bin.refine70.5/s04/metawrap_70_5_bins ./checkm/s04
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s05_qa.txt bin.refine70.5/s05/metawrap_70_5_bins ./checkm/s05
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s06_qa.txt bin.refine70.5/s06/metawrap_70_5_bins ./checkm/s06
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s07_qa.txt bin.refine70.5/s07/metawrap_70_5_bins ./checkm/s07
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s08_qa.txt bin.refine70.5/s08/metawrap_70_5_bins ./checkm/s08
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s09_qa.txt bin.refine70.5/s09/metawrap_70_5_bins ./checkm/s09
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s10_qa.txt bin.refine70.5/s10/metawrap_70_5_bins ./checkm/s10
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s11_qa.txt bin.refine70.5/s11/metawrap_70_5_bins ./checkm/s11
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s12_qa.txt bin.refine70.5/s12/metawrap_70_5_bins ./checkm/s12
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s13_qa.txt bin.refine70.5/s13/metawrap_70_5_bins ./checkm/s13
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s14_qa.txt bin.refine70.5/s14/metawrap_70_5_bins ./checkm/s14
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s15_qa.txt bin.refine70.5/s15/metawrap_70_5_bins ./checkm/s15
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s16_qa.txt bin.refine70.5/s16/metawrap_70_5_bins ./checkm/s16
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s17_qa.txt bin.refine70.5/s17/metawrap_70_5_bins ./checkm/s17
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s18_qa.txt bin.refine70.5/s18/metawrap_70_5_bins ./checkm/s18
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s19_qa.txt bin.refine70.5/s19/metawrap_70_5_bins ./checkm/s19
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s20_qa.txt bin.refine70.5/s20/metawrap_70_5_bins ./checkm/s20
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s21_qa.txt bin.refine70.5/s21/metawrap_70_5_bins ./checkm/s21
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s22_qa.txt bin.refine70.5/s22/metawrap_70_5_bins ./checkm/s22
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s23_qa.txt bin.refine70.5/s23/metawrap_70_5_bins ./checkm/s23
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s24_qa.txt bin.refine70.5/s24/metawrap_70_5_bins ./checkm/s24
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s25_qa.txt bin.refine70.5/s25/metawrap_70_5_bins ./checkm/s25
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s26_qa.txt bin.refine70.5/s26/metawrap_70_5_bins ./checkm/s26
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s27_qa.txt bin.refine70.5/s27/metawrap_70_5_bins ./checkm/s27
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s28_qa.txt bin.refine70.5/s28/metawrap_70_5_bins ./checkm/s28
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s29_qa.txt bin.refine70.5/s29/metawrap_70_5_bins ./checkm/s29
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s30_qa.txt bin.refine70.5/s30/metawrap_70_5_bins ./checkm/s30
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s31_qa.txt bin.refine70.5/s31/metawrap_70_5_bins ./checkm/s31
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s32_qa.txt bin.refine70.5/s32/metawrap_70_5_bins ./checkm/s32
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s33_qa.txt bin.refine70.5/s33/metawrap_70_5_bins ./checkm/s33
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s34_qa.txt bin.refine70.5/s34/metawrap_70_5_bins ./checkm/s34
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s35_qa.txt bin.refine70.5/s35/metawrap_70_5_bins ./checkm/s35
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s36_qa.txt bin.refine70.5/s36/metawrap_70_5_bins ./checkm/s36
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s37_qa.txt bin.refine70.5/s37/metawrap_70_5_bins ./checkm/s37
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s38_qa.txt bin.refine70.5/s38/metawrap_70_5_bins ./checkm/s38
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s39_qa.txt bin.refine70.5/s39/metawrap_70_5_bins ./checkm/s39
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s40_qa.txt bin.refine70.5/s40/metawrap_70_5_bins ./checkm/s40
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s41_qa.txt bin.refine70.5/s41/metawrap_70_5_bins ./checkm/s41
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s42_qa.txt bin.refine70.5/s42/metawrap_70_5_bins ./checkm/s42
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s43_qa.txt bin.refine70.5/s43/metawrap_70_5_bins ./checkm/s43
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s44_qa.txt bin.refine70.5/s44/metawrap_70_5_bins ./checkm/s44
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s45_qa.txt bin.refine70.5/s45/metawrap_70_5_bins ./checkm/s45
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s46_qa.txt bin.refine70.5/s46/metawrap_70_5_bins ./checkm/s46
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s47_qa.txt bin.refine70.5/s47/metawrap_70_5_bins ./checkm/s47
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s48_qa.txt bin.refine70.5/s48/metawrap_70_5_bins ./checkm/s48
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s49_qa.txt bin.refine70.5/s49/metawrap_70_5_bins ./checkm/s49
checkm lineage_wf -t 24 -x fa --tab_table -f ./checkm/s50_qa.txt bin.refine70.5/s50/metawrap_70_5_bins ./checkm/s50



