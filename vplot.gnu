set terminal pngcairo size 900,900 enhanced font "Arial,14"
set output 'vplot.png'

# Make sure labels & colorbar are not cut off
set lmargin 10
set rmargin 15
set tmargin 5
set bmargin 5

set title "V-plot of cfDNA fragments"
set xlabel "Genomic position"
set ylabel "Fragment length (bp)"
set cblabel "Count"

set key off
set view map

# Colorbar settings: avoid empty range and use a simple palette
set cbrange [0:2]
set palette defined (0 "white", 1 "red")

# x = col1 (position), y = col2 (length), z = col3 (count -> color)
# big visible points + palette + colorbar
plot 'vplot_long.txt' using 1:2:3 with points pt 7 ps 4 palette notitle
