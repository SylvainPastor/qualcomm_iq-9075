DOCS := IQ9075-vs-JETSON.md IQ-9075_EVAL_KIT.md OPEN-Q-9075IQ_SOM.md
PDFS := $(DOCS:.md=.pdf)

PANDOC   := pandoc
ENGINE   := xelatex
PANDOC_FLAGS := \
	--pdf-engine=$(ENGINE) \
	--variable geometry:margin=2cm \
	--variable fontsize=11pt \
	--variable colorlinks=true \
	--variable linkcolor=blue \
	--variable urlcolor=blue \
	--variable monofont="DejaVu Sans Mono" \
	--table-of-contents \
	--toc-depth=3 \
	--highlight-style=tango \
	--include-in-header=header.tex

# System packages required to build the PDFs (pandoc + XeLaTeX + fonts).
APT_DEPS := \
	pandoc \
	texlive-xetex \
	texlive-fonts-recommended \
	texlive-fonts-extra \
	texlive-latex-extra \
	fonts-dejavu

.PHONY: all clean deps check-deps help

all: $(PDFS)

%.pdf: %.md header.tex
	$(PANDOC) $(PANDOC_FLAGS) -o $@ $<

deps:  ## Install system dependencies (pandoc + XeLaTeX + fonts)
	@missing=""; \
	for pkg in $(APT_DEPS); do \
		dpkg -s "$$pkg" >/dev/null 2>&1 || missing="$$missing $$pkg"; \
	done; \
	if [ -n "$$missing" ]; then \
		echo "Installing:$$missing"; \
		sudo apt-get update -qq && \
		sudo DEBIAN_FRONTEND=noninteractive apt-get install -y $$missing; \
	else \
		echo "All dependencies already installed."; \
	fi

check-deps:  ## Check whether all dependencies are present (no install)
	@ok=1; \
	for pkg in $(APT_DEPS); do \
		if dpkg -s "$$pkg" >/dev/null 2>&1; then \
			printf "  \033[32m✓\033[0m %s\n" "$$pkg"; \
		else \
			printf "  \033[31m✗\033[0m %s (missing)\n" "$$pkg"; \
			ok=0; \
		fi; \
	done; \
	[ $$ok -eq 1 ] || { echo "Run: make deps"; exit 1; }

clean:  ## Remove generated PDFs
	rm -f $(PDFS)

help:  ## List available targets
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?##/ \
		{printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)