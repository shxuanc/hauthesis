# hauthesis root orchestration Makefile
#
# Shared sources and documentation live in src/.
# Every directory under templates/ is an independently buildable template.
# Template builds use latexmk with the root latexmkrc, so the file needs no
# template-specific path or document name. Run "make help" for the target list.

TEMPLATES := $(sort $(patsubst templates/%/,%,$(wildcard templates/*/)))
TEMPLATE_TEX = $(firstword $(wildcard templates/$@/*.tex))

LATEXMK ?= latexmk
LATEXMKRC ?= $(CURDIR)/latexmkrc
LATEX = xelatex -synctex=1 -interaction=nonstopmode -halt-on-error -file-line-error

ifeq ($(OS),Windows_NT)
SHELL_CMD = cmd /c
else
SHELL_CMD = sh -c
endif

.PHONY: all help cls doc templates clean $(TEMPLATES)

all: doc templates

help:
	$(info hauthesis build targets:)
	$(info   make cls                 unpack src/hauthesis.ins)
	$(info   make doc                 build src/hauthesis.pdf)
	$(info   make templates           build all templates)
	$(info   make S-2_thesis          build one template by directory name)
	$(info   make all                 build doc and all templates)
	$(info   make clean               remove auxiliary files)
	$(info Templates:)
	$(info   $(TEMPLATES))

cls:
	$(SHELL_CMD) "cd src && latex -interaction=nonstopmode -halt-on-error -file-line-error hauthesis.ins"

doc: cls
	$(SHELL_CMD) "cd src && $(LATEX) hauthesis.dtx"
	$(SHELL_CMD) "cd src && makeindex -s gind.ist -o hauthesis.ind hauthesis.idx"
	$(SHELL_CMD) "cd src && $(LATEX) hauthesis.dtx"
	$(SHELL_CMD) "cd src && $(LATEX) hauthesis.dtx"

templates: $(TEMPLATES)

$(TEMPLATES):
	$(LATEXMK) -cd -r "$(LATEXMKRC)" "$(TEMPLATE_TEX)"

clean:
ifeq ($(OS),Windows_NT)
	-@powershell -NoProfile -Command "Get-ChildItem -Path . -Recurse -File -Include *.aux,*.bcf,*.bbl,*.blg,*.idx,*.ilg,*.ind,*.log,*.out,*.toc,*.xdv,*.hd,*.listing,*.synctex.gz,*.fls,*.fdb_latexmk,*.run.xml | Remove-Item -Force -ErrorAction SilentlyContinue"
else
	-@find . -type f \( -name '*.aux' -o -name '*.bcf' -o -name '*.bbl' -o -name '*.blg' -o -name '*.idx' -o -name '*.ilg' -o -name '*.ind' -o -name '*.log' -o -name '*.out' -o -name '*.toc' -o -name '*.xdv' -o -name '*.hd' -o -name '*.listing' -o -name '*.synctex.gz' -o -name '*.fls' -o -name '*.fdb_latexmk' -o -name '*.run.xml' \) -delete
endif
