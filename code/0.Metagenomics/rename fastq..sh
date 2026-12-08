


# 批处理; 修改解压后样品名称；
s01_paired_R1.clean.fq 修改成 s01_paired.clean_1.fastq



# forward fastq
for f in *_paired_R1.clean.fq; do
    new=$(echo "$f" | sed 's/_R1.clean.fq/.clean_1.fastq/')
    mv "$f" "$new"
done



# Reverse fastq
for f in *_paired_R2.clean.fq; do
    new=$(echo "$f" | sed 's/_R2.clean.fq/.clean_2.fastq/')
    mv "$f" "$new"
done



# 或者用bash内置方法

for f in *_paired_R1.clean.fq; do
    mv "$f" "${f/_R1.clean.fq/.clean_1.fastq}"
done