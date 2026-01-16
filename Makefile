# Makefile for LaTeX PDF Transformations
# Usage: make [target]

.PHONY: all help clean examples main install-deps

# Default target
all: help

# Main documentation
main:
	@echo "Compiling main documentation..."
	@pdflatex -interaction=nonstopmode pdf-transform.tex
	@pdflatex -interaction=nonstopmode pdf-transform.tex
	@echo "Generated: pdf-transform.pdf"

# Compile all examples
examples:
	@echo "Compiling all examples..."
	@for file in examples/*.tex; do \
		echo "Compiling $$file..."; \
		cd examples && pdflatex -interaction=nonstopmode $$(basename $$file) > /dev/null 2>&1 && cd ..; \
	done
	@echo "All examples compiled!"

# Clean auxiliary files
clean:
	@echo "Cleaning auxiliary files..."
	@rm -f *.aux *.log *.out *.toc *.nav *.snm
	@rm -f examples/*.aux examples/*.log examples/*.out examples/*.toc
	@echo "Cleanup complete!"

# Clean all generated PDFs
clean-all: clean
	@echo "Removing all generated PDFs..."
	@rm -f *.pdf examples/*.pdf
	@echo "All PDFs removed!"

# Individual example targets
merge:
	@echo "Compiling merge-pdfs example..."
	@cd examples && pdflatex -interaction=nonstopmode merge-pdfs.tex
	@cd examples && pdflatex -interaction=nonstopmode merge-pdfs.tex
	@echo "Generated: examples/merge-pdfs.pdf"

rotate:
	@echo "Compiling rotate-pdf example..."
	@cd examples && pdflatex -interaction=nonstopmode rotate-pdf.tex
	@echo "Generated: examples/rotate-pdf.pdf"

page-numbers:
	@echo "Compiling add-page-numbers example..."
	@cd examples && pdflatex -interaction=nonstopmode add-page-numbers.tex
	@echo "Generated: examples/add-page-numbers.pdf"

watermark:
	@echo "Compiling add-watermark example..."
	@cd examples && pdflatex -interaction=nonstopmode add-watermark.tex
	@echo "Generated: examples/add-watermark.pdf"

extract:
	@echo "Compiling extract-pages example..."
	@cd examples && pdflatex -interaction=nonstopmode extract-pages.tex
	@echo "Generated: examples/extract-pages.pdf"

nup:
	@echo "Compiling nup-layout example..."
	@cd examples && pdflatex -interaction=nonstopmode nup-layout.tex
	@echo "Generated: examples/nup-layout.pdf"

crop:
	@echo "Compiling crop-trim-pdf example..."
	@cd examples && pdflatex -interaction=nonstopmode crop-trim-pdf.tex
	@echo "Generated: examples/crop-trim-pdf.pdf"

# Install dependencies
install-deps:
	@echo "Checking LaTeX installation..."
	@if command -v pdflatex > /dev/null; then \
		echo "✓ LaTeX is installed"; \
	else \
		echo "✗ LaTeX is not installed"; \
		echo ""; \
		echo "Install instructions:"; \
		echo "  Ubuntu/Debian: sudo apt-get install texlive-latex-extra texlive-pictures"; \
		echo "  macOS: brew install --cask mactex"; \
		echo "  Windows: Download MiKTeX or TeX Live"; \
	fi

# Make compile script executable
setup:
	@chmod +x compile-pdf.sh
	@echo "compile-pdf.sh is now executable"

# Help message
help:
	@echo "LaTeX PDF Transformation Makefile"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@echo "  main         - Compile main documentation (pdf-transform.tex)"
	@echo "  examples     - Compile all examples"
	@echo "  merge        - Compile merge-pdfs example"
	@echo "  rotate       - Compile rotate-pdf example"
	@echo "  page-numbers - Compile add-page-numbers example"
	@echo "  watermark    - Compile add-watermark example"
	@echo "  extract      - Compile extract-pages example"
	@echo "  nup          - Compile nup-layout example"
	@echo "  crop         - Compile crop-trim-pdf example"
	@echo "  clean        - Remove auxiliary files"
	@echo "  clean-all    - Remove all generated files including PDFs"
	@echo "  install-deps - Check and show how to install dependencies"
	@echo "  setup        - Make compile-pdf.sh executable"
	@echo "  help         - Show this help message"
	@echo ""
	@echo "Examples:"
	@echo "  make main"
	@echo "  make examples"
	@echo "  make merge"
	@echo "  make clean"
