# target : dependencies
#     command (starts with a TAB)

.PHONY : all clean

# defining all
all : report/count_report.html

# defining cleanup
clean :
	rm -f results/isles.dat results/figure/isles.png results/abyss.dat results/figure/abyss.png results/last.dat results/figure/last.png results/sierra.dat results/figure/sierra.png
	rm -f report/count_report.html
	rm -rf report/count_report_files

# keep the .dat files (make would otherwise delete them as intermediates)
.SECONDARY :

# count words: any data/NAME.txt -> results/NAME.dat
results/%.dat : data/%.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=$< --output_file=$@

# plot: any results/NAME.dat -> results/figure/NAME.png
results/figure/%.png : results/%.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=$< --output_file=$@

# create html report
report/count_report.html : report/count_report.qmd results/figure/isles.png results/figure/abyss.png results/figure/last.png results/figure/sierra.png
	quarto render report/count_report.qmd