PROJECT 3 — V-PLOT GENERATION (README)

This project generates a V-plot matrix and a long-format file from cfDNA fragment data, followed by a plot using gnuplot.

---------------------------------------------
1. INPUT FORMAT
---------------------------------------------
The input is read from standard input (stdin), where each line contains:
    position   length

Example:
    -50 150
    10 130
    200 180

---------------------------------------------
2. PYTHON SCRIPT (project3.py)
---------------------------------------------
The script:
• Defines a genomic position range: -1000 to +1000
• Defines fragment length range: 50 to 400 bp
• Builds a matrix counting occurrences at each (position, length)
• Prints a matrix table where:
    - Row 1 is header of positions
    - Column 1 of each row is fragment length

Output: vplot_matrix.txt

---------------------------------------------
3. CONVERSION TO LONG FORMAT (vplot_long.txt)
---------------------------------------------
Use AWK to extract only non‑zero entries:

    awk -v PM=-1000 'NR>1 {
      L = $1
      for (i = 2; i <= NF; i++) {
        if ($i != 0) {
          pos = PM + (i - 2)
          print pos, L, $i
        }
      }
    }' vplot_matrix.txt > vplot_long.txt

This produces a file of 3 columns:
    position   length   count

---------------------------------------------
4. GNUPLOT VISUALIZATION
---------------------------------------------
The gnuplot script (vplot.gnu):

    set terminal pngcairo size 900,900 enhanced font "Arial,14"
    set output 'vplot.png'

    set title "V-plot of cfDNA fragments"
    set xlabel "Genomic position"
    set ylabel "Fragment length (bp)"
    set cblabel "Count"
    set key off
    set view map

    set palette defined (0 "white", 1 "red")

    plot 'vplot_long.txt' using 1:2:3 with points pt 7 ps 5 palette

Run:
    gnuplot vplot.gnu

Output: vplot.png

---------------------------------------------
5. FILES PRODUCED
---------------------------------------------
• project3.py — main script
• vplot_matrix.txt — wide matrix
• vplot_long.txt — long table (position, length, count)
• vplot.gnu — plot script
• vplot.png — visual V‑plot

---------------------------------------------
END OF README
---------------------------------------------
