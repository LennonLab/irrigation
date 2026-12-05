
# 46 unirrigated soil samples

cat s02/metag.gbk s03/metag.gbk s06/metag.gbk s08/metag.gbk s10/metag.gbk s11/metag.gbk s12/metag.gbk \
s14/metag.gbk s15/metag.gbk s19/metag.gbk s20/metag.gbk s21/metag.gbk s24/metag.gbk s25/metag.gbk \
s26/metag.gbk s27/metag.gbk s33/metag.gbk s35/metag.gbk s36/metag.gbk s37/metag.gbk s38/metag.gbk \
s39/metag.gbk s41/metag.gbk s42/metag.gbk s43/metag.gbk s44/metag.gbk s46/metag.gbk s48/metag.gbk \
s49/metag.gbk s51/metag.gbk s53/metag.gbk s55/metag.gbk s60/metag.gbk s62/metag.gbk s63/metag.gbk \
s64/metag.gbk s65/metag.gbk s66/metag.gbk s67/metag.gbk s68/metag.gbk s70/metag.gbk s71/metag.gbk \
s74/metag.gbk s76/metag.gbk s77/metag.gbk s78/metag.gbk > unirrigated.10kb.gbk


# 缩减一些样品

cat s02/metag.gbk s03/metag.gbk s06/metag.gbk s08/metag.gbk s10/metag.gbk \
s14/metag.gbk s15/metag.gbk s19/metag.gbk s20/metag.gbk s21/metag.gbk s25/metag.gbk \
s26/metag.gbk s27/metag.gbk s35/metag.gbk s36/metag.gbk s37/metag.gbk s38/metag.gbk \
s39/metag.gbk s41/metag.gbk s42/metag.gbk s43/metag.gbk s44/metag.gbk s46/metag.gbk s48/metag.gbk \
s49/metag.gbk s51/metag.gbk s53/metag.gbk s55/metag.gbk s60/metag.gbk s62/metag.gbk s63/metag.gbk \
s64/metag.gbk s65/metag.gbk s66/metag.gbk s67/metag.gbk s68/metag.gbk s70/metag.gbk s71/metag.gbk \
s74/metag.gbk s76/metag.gbk s77/metag.gbk s78/metag.gbk > unirrigated.10kb.gbk




cat s*/metag.gbk > unirrigated.5kb.gbk


cat */*.gbk > all.MAGs.gbk