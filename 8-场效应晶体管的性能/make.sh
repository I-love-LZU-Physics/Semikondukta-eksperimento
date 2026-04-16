#! /bin/sh
# cairosvg *.svg -o *.pdf
pdfjam P25.pdf TiO2.pdf --nup 1x2 --no-landscape --outfile file1.pdf
pdfjam Ct⁄C0随时间变化曲线.pdf Ct⁄C0取对数拟合.pdf --nup 1x2 --no-landscape --outfile file2.pdf
pdfjam file1.pdf file2.pdf --outfile 光催化数据图.pdf
find *.pdf -not \( -name '光催化数据图.pdf' \) | xargs rm -v
