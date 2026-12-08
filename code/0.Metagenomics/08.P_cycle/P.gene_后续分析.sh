# 1）每个 ORF 取 best-hit（按 bitscore 或 evalue）, 这里bitscore在第十列
# 对每一个 query 基因（第 1 列），只保留得分最高（第 10 列，bit score 最大）的那一条比对结果
*******为什么这在 NCyc 注释中特别重要？
一个 ORF 可能命中多个 NCyc 蛋白，我这里很多行名相同
如果不筛选，会：高估功能多样性； 干扰后续 功能分类 / 基因计数 / 丰度汇总

# AI的建议，对原始的PCycDB_results.txt先进行过滤，再筛选 besthits
# 1️⃣  先过滤, identity ≥ 30, hit length ≥ 25 amino acids
awk '$3 >= 30 && $4 >= 25' PCycDB_results.txt > PCyc.filtered.txt

# 2️⃣ 再选最佳hit
sort -t $'\t' -k1,1 -k10,10nr PCyc.filtered.txt | awk -F'\t' '!seen[$1]++' > PCyc.besthit.txt


# 将第一列 k141 替换成 s55; (只替换第一列）你的文件是tab分隔的标准DIAMOND输出格式，所以不能直接全局替换，否则会误伤后面列
awk -F'\t' 'BEGIN{OFS="\t"} {$1=gensub(/^k141/,"s55",1,$1); print}' PCyc.besthit.txt > PCyc.besthit001.txt

# 更简单写法（如果确定只有第一列有 k141）; 也可以用 sed：
sed 's/^k141/s55/' input.txt > output.txt



# 1.1)  -k1,1 以第一列为主排序键；把同一个基因的所有比对结果放在一起；-k10,10nr 以 第 10 列 作为次级排序键，n是数值降低,r是降序，从大到小
sort -k1,1 -k10,10nr NCycDB_results.txt | awk '!seen[$1]++' > NCyc.besthit.txt

# 1.2)如果你想改用 e-value（第 11 列，越小越好）：
sort -k1,1 -k11,11n | awk '!seen[$1]++'

# 1.3) 如果你想同时限制 e-value + bitscore：
awk '$11 < 1e-5' NCycDB_results.with_gene.txt \
| sort -k1,1 -k10,10nr \
| awk '!seen[$1]++'

# 1.4) e-value ≤ 1e-5,  bit score ≥ 50
awk '$10 <= 1e-5 && $11 >= 50' NCycDB_results.txt > NCyc.filtered.txt


# 统计各个基因的频率
awk -F'description=' '{if(NF>1){split($2,a," "); print a[1]}}' PCycDB_results.txt | \
sed 's/_homolog//' | \
sort | uniq -c | sort -nr > P_Cycle_genes_stats.txt




***************推荐这种过滤，Liu et al., 2023 ISME 文献有记载
# 1.5) identity ≥ 30, hit length ≥ 25 amino acids
awk '$4 >= 30 && $3 >= 25 && $9 <= 1e-5' PCycDB_results.txt > PCyc.filtered.txt


# 2) 第二步; 每个 ORF 只保留一个注释（best hit）; 一个 ORF = 一个氮循环功能
 sort -k1,1 -k11,11nr PCyc.filtered.txt | awk '!seen[$1]++' > PCyc.besthit.txt


# 3) 从 besthit 中筛选“核心氮循环基因”
#  方法 1：直接 grep（简单、稳妥）
grep -E 'nifH|nifD|nifK|amoA|amoB|amoC|hao|nxrA|nxrB|nirK|nirS|norB|norC|nosZ|nrfA|napA|narG|nrfA|nrfH|nrtA|nrtB|nrtC|nrtD' \
NCyc.besthit.txt > NCyc.Ncore.txt
# 固氮 nifH/D/K; 硝化 amoA/B/C, hao, nxrA/B;  反硝化 narG/H/I, napA, nirK/S, norB/C, nosZ
# DNRA  nrfA/H;  同化/转运  nrtA/B/C/D

# 磷循环基因
grep -E 'phoA|phoD|phoX|aphA|phoN|appA|phyA|phyB|phnJ|phnG|phnH|phnI|phnK|phnL|phnM|gcd|pqqA|pqqB|pqqC|pqqD|pqqE|pstS|pstC|pstA|pstB|phoU|pitA|pitB|ppk1|ppk2|ppx|phoB|phoR' \
PCyc.besthit.txt > PCyc.Pcore.txt

# 将[]中内容中=后面内容保留，变成新的3列；Linux / awk 处理（推荐用于宏基因组大文件）
awk -F'\t' 'BEGIN{OFS="\t"}{
    match($0, /\[.*\]/, arr);
    gsub(/\[|\]/, "", arr[0]);
    split(arr[0], a, " ");
    split(a[1], b, "=");
    split(a[2], c, "=");
    split(a[3], d, "=");
    print $1,$2,$3,$4,$5,$6,$7,$8,$9,$10,b[2],c[2],d[2];
}' PCyc.Pcore.txt > PCyc.Pcore_final.txt


# 除去换行符
dos2unix NCyc.Ncore.txt
dos2unix PCyc.Pcore_final.txt
dos2unix gene.TPM.tsv

# 5) 和基因丰度（TPM / coverage）合并（核心步骤）
# ❌ 不要直接对 raw hits 计数
# 方法一; 合并 NCyc.Ncore_final.txt + TPM丰度表; 两个表格第一列表头必须相同
{
  head -n 1 PCyc.Pcore_final.txt | \
  awk '{printf "%s\t", $0}'
  head -n 1 gene.TPM.tsv | cut -f2-
  join -t $'\t' -1 1 -2 1 \
  <(tail -n +2 PCyc.Pcore_final.txt | sort -k1,1) \
  <(tail -n +2 gene.TPM.tsv | sort -k1,1)
} > PCyc_TPM.txt



# 根据第是一列Gene求和
awk -F'\t' -v OFS='\t' '
NR==1{
    ncol = NF  # 记住表头总列数（锁死）
    printf "Gene"
    for(i=14;i<=ncol;i++) printf OFS $i
    printf "\n"
    next
}

{
    gene = $11
    if(gene=="" || gene=="0") next   # 可选：过滤 gene=0 的异常行

    for(i=14;i<=ncol;i++){
        v = $i
        if(v=="" || v=="NA") v=0
        sum[gene,i] += v
    }
    gene_list[gene]=1
}

END{
    for(g in gene_list){
        printf g
        for(i=14;i<=ncol;i++){
            printf OFS (sum[g,i] + 0)
        }
        printf "\n"
    }
}
' PCyc_TPM.txt > tmp.sum.tsv

# 保留表头，下面排序（避免表头被 sort 影响）
{ head -n 1 tmp.sum.tsv; tail -n +2 tmp.sum.tsv | sort -t$'\t' -k1,1; } \
> PCyc_TPM_sum_matrix.txt




# 4) 和基因丰度（TPM / coverage）合并
# 假设你已有：
gene_id   TPM
S10_234181_1   12.8

join -1 1 -2 1 \
<(sort -k1,1 NCyc.Ncore.txt) \
<(sort -k1,1 gene_TPM.txt) \
<NCyc.Ncore.TPM.txt



