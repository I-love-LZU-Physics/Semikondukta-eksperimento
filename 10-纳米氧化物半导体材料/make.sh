#! /bin/fish
set svgfile $(find *.svg | sed 's/.svg//')
for fname in $svgfile
	cairosvg $fname.svg -o $fname.pdf
end
pdfjam $svgfile[1].pdf $svgfile[2].pdf --nup 1x2 --no-landscape --outfile file1.pdf
pdfjam $svgfile[3].pdf $svgfile[4].pdf --nup 1x2 --no-landscape --outfile file2.pdf
pdfjam file2.pdf file1.pdf --outfile 实验数据图.pdf
find *.pdf -not \( -name '实验数据图.pdf' -or -name '*实验报告.pdf' \) | xargs rm -v


# /bin/bash
# svgfile=$(find *.svg | sed 's/.svg//')
# for fname in $svgfile
# do
# 	cairosvg $fname.svg -o $fname.pdf
# done
# pdfjam "${svgfile[1]}".pdf" ${svgfile[2]}".pdf" ${svgfile[3]}".pdf" ${svgfile[4]}".pdf"" --nup 2x2 --no-landscape --outfile file1.pdf
# pdfjam ${svgfile[5]}.pdf ${svgfile[6]}.pdf --nup 1x1 --no-landscape --outfile file2.pdf
# pdfjam file1.pdf file2.pdf --outfile 实验数据图.pdf
# find *.pdf -not \( -name '实验数据图.pdf' -or -name '单光子计数实验报告.pdf' \) | xargs rm -v