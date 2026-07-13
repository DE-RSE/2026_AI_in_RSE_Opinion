all:	paper.pdf

clean:
		latexmk -c
		rm paper.pdf

paper.pdf:	paper.tex bibliography.bib contributors.tex
		latexmk -pdflatex paper.tex

contributors.tex:	contributors.tex.j2 contributors.yml
		python3 contributors.py

