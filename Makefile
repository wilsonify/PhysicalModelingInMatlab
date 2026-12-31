PDFLATEX ?= pdflatex
MAKEINDEX ?= makeindex
PDF := PhysicalModelingInMatlab4.pdf
ZIP := PhysicalModelingInMatlab.zip

.PHONY: all build book code check site clean

all: build

build: book code

book:
	cd book && $(PDFLATEX) -interaction=nonstopmode -halt-on-error main.tex && ($(MAKEINDEX) main.idx || true) && $(PDFLATEX) -interaction=nonstopmode -halt-on-error main.tex && $(PDFLATEX) -interaction=nonstopmode -halt-on-error main.tex && cp main.pdf ../$(PDF)

code:
	bash build.sh

check: build
	@test -s $(PDF)
	@head -c 5 $(PDF) | grep -q '%PDF'
	@test -s $(ZIP)
	@echo "PhysicalModelingInMatlab build check passed."

site: check
	rm -rf _site
	mkdir -p _site
	cp $(PDF) $(ZIP) _site/
	printf '%s\n' '<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Physical Modeling in MATLAB</title></head><body><h1>Physical Modeling in MATLAB</h1><p><a href="PhysicalModelingInMatlab4.pdf">Download the book PDF</a></p><p><a href="PhysicalModelingInMatlab.zip">Download the MATLAB code examples</a></p><embed src="PhysicalModelingInMatlab4.pdf" type="application/pdf" width="100%%" height="90%%">' '</body></html>' > _site/index.html

clean:
	rm -rf _site PhysicalModelingInMatlab book/html
	rm -f $(PDF) $(ZIP) book/main.pdf book/*.aux book/*.log book/*.idx book/*.ilg book/*.ind book/*.toc book/*.out
