#!/bin/bash

# LaTeX PDF Transformation Compiler
# Usage: ./compile-pdf.sh [filename.tex]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Check if LaTeX is installed
if ! command -v pdflatex &> /dev/null; then
    print_error "pdflatex is not installed!"
    echo "Please install LaTeX:"
    echo "  Ubuntu/Debian: sudo apt-get install texlive-latex-extra"
    echo "  macOS: brew install --cask mactex"
    echo "  Windows: Download MiKTeX or TeX Live"
    exit 1
fi

# Check if file argument is provided
if [ $# -eq 0 ]; then
    print_info "LaTeX PDF Transformation Compiler"
    echo ""
    echo "Usage: $0 <filename.tex>"
    echo ""
    echo "Examples:"
    echo "  $0 pdf-transform.tex"
    echo "  $0 examples/merge-pdfs.tex"
    echo ""
    echo "Available examples:"
    if [ -d "examples" ]; then
        for file in examples/*.tex; do
            echo "  - $(basename "$file")"
        done
    fi
    exit 1
fi

TEX_FILE="$1"

# Check if file exists
if [ ! -f "$TEX_FILE" ]; then
    print_error "File not found: $TEX_FILE"
    exit 1
fi

# Get directory and filename
DIR=$(dirname "$TEX_FILE")
BASENAME=$(basename "$TEX_FILE" .tex)

print_info "Compiling $TEX_FILE..."

# Change to directory if needed
if [ "$DIR" != "." ]; then
    cd "$DIR"
    TEX_FILE=$(basename "$TEX_FILE")
fi

# Compile LaTeX (run twice for TOC and references)
print_info "First pass..."
pdflatex -interaction=nonstopmode "$TEX_FILE" > /dev/null 2>&1 || {
    print_warning "First pass had warnings, checking output..."
    pdflatex -interaction=nonstopmode "$TEX_FILE" | tail -20
}

print_info "Second pass..."
pdflatex -interaction=nonstopmode "$TEX_FILE" > /dev/null 2>&1 || {
    print_warning "Second pass had warnings"
}

# Clean up auxiliary files
print_info "Cleaning up auxiliary files..."
rm -f "${BASENAME}.aux" "${BASENAME}.log" "${BASENAME}.out" \
      "${BASENAME}.toc" "${BASENAME}.nav" "${BASENAME}.snm" 2>/dev/null || true

# Check if PDF was created
if [ -f "${BASENAME}.pdf" ]; then
    print_info "Success! Generated: ${BASENAME}.pdf"

    # Get file size
    SIZE=$(du -h "${BASENAME}.pdf" | cut -f1)
    print_info "File size: $SIZE"

    # Get page count if pdfinfo is available
    if command -v pdfinfo &> /dev/null; then
        PAGES=$(pdfinfo "${BASENAME}.pdf" 2>/dev/null | grep "Pages:" | awk '{print $2}')
        if [ ! -z "$PAGES" ]; then
            print_info "Pages: $PAGES"
        fi
    fi
else
    print_error "Failed to generate PDF"
    print_info "Check ${BASENAME}.log for details"
    exit 1
fi

print_info "Done!"
