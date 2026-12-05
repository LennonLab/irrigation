# 1）每个 ORF 取 best-hit（按 bitscore 或 evalue）, 这里bitscore在第十列
# 对每一个 query 基因（第 1 列），只保留得分最高（第 10 列，bit score 最大）的那一条比对结果
*******为什么这在 NCyc 注释中特别重要？
一个 ORF 可能命中多个 NCyc 蛋白，我这里很多行名相同
如果不筛选，会：高估功能多样性； 干扰后续 功能分类 / 基因计数 / 丰度汇总

# AI的建议，对原始的PCycDB_results.txt先进行过滤，再筛选 besthits
# 1️⃣  先过滤, identity ≥ 30, hit length ≥ 25 amino acids
awk '$3 >= 30 && $4 >= 25' NCycDB_results.txt > NCyc.filtered.txt

# 2️⃣ 再选最佳hit
sort -t $'\t' -k1,1 -k10,10nr NCyc.filtered.txt | awk -F'\t' '!seen[$1]++' > NCyc.besthit.txt



# 将第一列 k141 替换成 s55; (只替换第一列）你的文件是tab分隔的标准DIAMOND输出格式，所以不能直接全局替换，否则会误伤后面列
awk -F'\t' 'BEGIN{OFS="\t"} {$1=gensub(/^k141/,"s55",1,$1); print}' NCyc.besthit.txt > NCyc.besthit001.txt

# 更简单写法（如果确定只有第一列有 k141）; 也可以用 sed：
sed 's/^k141/s55/' input.txt > output.txt



# 1.1)  -k1,1 以第一列为主排序键; 把同一个基因的所有比对结果放在一起；-k10,10nr以第10列作为次级排序键, n是数值降低,r是降序,从大到小
#  对每个ORF（query), 根据 bitscore 进行降序排列
sort -k1,1 -k10,10nr NCycDB_results.txt > NCycDB_results.001.txt
#  对每个ORF（query), 只保留bitscore最高的一条比对结果;  awk '!seen[$1]++', 去重保留第一个
sort -k1,1 -k10,10nr NCycDB_results.txt | awk '!seen[$1]++' > NCyc.besthit.txt

# 或者 如果你想改用 e-value（第 11 列，越小越好）：
sort -k1,1 -k11,11n NCycDB_results.txt | awk '!seen[$1]++'
# 1.2) 如果你想同时限制 e-value + bitscore：
awk '$11 < 1e-5' NCycDB_results.with_gene.txt | sort -k1,1 -k10,10nr | awk '!seen[$1]++'
# 1.3) e-value ≤ 1e-5,  bit score ≥ 50
awk '$10 <= 1e-5 && $11 >= 50' NCycDB_results.txt > NCyc.filtered.txt



***************推荐这种过滤，Liu et al., 2023 ISME 文献有记载
# 1.5) identity ≥ 30, hit length ≥ 25 amino acids
awk '$3 >= 30 && $4 >= 25' NCycDB_results.txt > NCyc.filtered.txt

# 2) 第二步; 每个 ORF 只保留一个注释（best hit）; 一个 ORF = 一个氮循环功能
 sort -k1,1 -k11,11nr NCyc.filtered.txt | awk '!seen[$1]++' > NCyc.besthit.txt

# 3) 从 besthit 中筛选“核心氮循环基因”
#  方法 1：直接 grep（简单、稳妥）
grep -E 'nifH|nifD|nifK|amoA|amoB|amoC|hao|nxrA|nxrB|nirK|nirS|norB|norC|nosZ|nrfA|napA|narG|nrfA|nrfH|nrtA|nrtB|nrtC|nrtD' \
NCyc.besthit.txt > NCyc.Ncore.txt
# 固氮 nifH/D/K; 硝化 amoA/B/C, hao, nxrA/B;  反硝化 narG/H/I, napA, nirK/S, norB/C, nosZ
# DNRA  nrfA/H;  同化/转运  nrtA/B/C/D

# 磷循环基因
grep -E 'phoA|phoD|phoX|aphA|phoN|appA|phyA|phyB|phnJ|phnG|phnH|phnI|phnK|phnL|phnM|gcd|pqqA|pqqB|pqqC|pqqD|pqqE|pstS|pstC|pstA|pstB|phoU|pitA|pitB|ppk1|ppk2|ppx|phoB|phoR' \
NCyc.besthit.txt > NCyc.Pcore.txt


#  方法 2（更严谨）：先提取基因名
awk -F'description=' '{print $1"\t"$2}' NCyc.besthit.txt \
| awk '{print $1"\t"$NF}' > gene_function.tmp

#  再精确筛选：
awk '$2 ~ /^nosZ|^nir|^nif|^amo|^nor|^nar|^nap|^nrf/' gene_function.tmp \
> NCyc.Ncore.txt


# 4) 和基因丰度（TPM / coverage）合并
# 假设你已有：
gene_id   TPM
S10_234181_1   12.8

join -1 1 -2 1 \
<(sort -k1,1 NCyc.Ncore.txt) \
<(sort -k1,1 gene_TPM.txt) \
<NCyc.Ncore.TPM.txt



