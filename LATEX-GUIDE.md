# LaTeX PDF Transformation Guide

Complete guide for transforming PDF files using LaTeX.

## 📚 Overview

This repository contains comprehensive LaTeX examples for PDF transformations including:
- Merging multiple PDFs
- Rotating pages
- Adding page numbers and headers/footers
- Adding watermarks
- Extracting specific pages
- Creating N-up layouts (multiple pages per sheet)
- Cropping and trimming pages

## 🚀 Quick Start

### Prerequisites

Install LaTeX on your system:

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install texlive-latex-extra texlive-pictures
```

**macOS:**
```bash
brew install --cask mactex
```

**Windows:**
- Download and install [MiKTeX](https://miktex.org/) or [TeX Live](https://www.tug.org/texlive/)

### Basic Usage

1. **Using the compile script:**
```bash
chmod +x compile-pdf.sh
./compile-pdf.sh examples/merge-pdfs.tex
```

2. **Using Make:**
```bash
make main           # Compile main documentation
make examples       # Compile all examples
make merge          # Compile specific example
```

3. **Using pdflatex directly:**
```bash
pdflatex pdf-transform.tex
```

## 📁 Project Structure

```
learnhub/
├── pdf-transform.tex          # Main documentation with all examples
├── compile-pdf.sh             # Compilation helper script
├── Makefile                   # Make targets for easy compilation
├── LATEX-GUIDE.md            # This file
└── examples/
    ├── README.md              # Examples documentation
    ├── merge-pdfs.tex         # Merge multiple PDFs
    ├── rotate-pdf.tex         # Rotate PDF pages
    ├── add-page-numbers.tex   # Add page numbers
    ├── add-watermark.tex      # Add watermarks
    ├── extract-pages.tex      # Extract specific pages
    ├── nup-layout.tex         # N-up layouts
    └── crop-trim-pdf.tex      # Crop/trim pages
```

## 📖 Common Use Cases

### 1. Merge Multiple PDFs

**File:** `examples/merge-pdfs.tex`

```latex
\documentclass{article}
\usepackage{pdfpages}
\begin{document}
\includepdf[pages=-]{document1.pdf}
\includepdf[pages=-]{document2.pdf}
\includepdf[pages=-]{document3.pdf}
\end{document}
```

**Compile:**
```bash
pdflatex merge-pdfs.tex
```

### 2. Rotate PDF Pages

**File:** `examples/rotate-pdf.tex`

```latex
% Rotate all pages 90 degrees
\includepdf[pages=-, angle=90]{input.pdf}

% Rotate specific pages
\includepdf[pages=1, angle=0]{input.pdf}
\includepdf[pages=2, angle=90]{input.pdf}
\includepdf[pages=3, angle=180]{input.pdf}
```

### 3. Add Page Numbers

**File:** `examples/add-page-numbers.tex`

```latex
\usepackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyfoot[C]{Page \thepage}
\includepdf[pages=-, pagecommand={\thispagestyle{fancy}}]{input.pdf}
```

### 4. Add Watermark

**File:** `examples/add-watermark.tex`

```latex
\includepdf[pages=-,
    pagecommand={
        \begin{tikzpicture}[remember picture, overlay]
            \node[rotate=45, scale=10, text opacity=0.2]
                at (current page.center) {DRAFT};
        \end{tikzpicture}
    }
]{input.pdf}
```

### 5. Extract Pages

**File:** `examples/extract-pages.tex`

```latex
% Extract pages 1, 3, 5, and 7-10
\includepdf[pages={1,3,5,7-10}]{input.pdf}

% Extract odd pages
\includepdf[pages={1,3,...,99}]{input.pdf}

% Extract even pages
\includepdf[pages={2,4,...,100}]{input.pdf}
```

### 6. N-up Layout (Multiple Pages Per Sheet)

**File:** `examples/nup-layout.tex`

```latex
% 2 pages side by side
\includepdf[pages=-, nup=2x1, landscape]{input.pdf}

% 4 pages in 2x2 grid
\includepdf[pages=-, nup=2x2, landscape]{input.pdf}
```

### 7. Crop/Trim Pages

**File:** `examples/crop-trim-pdf.tex`

```latex
% Trim 2cm from all sides (left, bottom, right, top)
\includepdf[pages=-, trim=2cm 2cm 2cm 2cm, clip]{input.pdf}
```

## 🔧 pdfpages Package Options

| Option | Description | Example |
|--------|-------------|---------|
| `pages={...}` | Specify pages to include | `pages={1,3-5,7}` |
| `pages=-` | Include all pages | `pages=-` |
| `angle=X` | Rotate by X degrees | `angle=90` |
| `scale=X` | Scale to X (1.0 = 100%) | `scale=0.8` |
| `nup=MxN` | M×N pages per sheet | `nup=2x2` |
| `landscape` | Landscape orientation | `landscape` |
| `frame=true` | Add frame around pages | `frame=true` |
| `trim=L B R T` | Trim margins (left, bottom, right, top) | `trim=1cm 1cm 1cm 1cm` |
| `clip` | Apply trimming | `clip` |
| `fitpaper=true` | Fit to page size | `fitpaper=true` |
| `pagecommand={}` | Execute command per page | `pagecommand={\thispagestyle{fancy}}` |

## 💡 Tips and Best Practices

1. **Always backup original PDFs** before transformation
2. **Test with small PDFs first** before processing large documents
3. **Run pdflatex twice** when using table of contents or cross-references
4. **Use `fitpaper=true`** to avoid unexpected scaling
5. **Combine `trim` with `clip`** for proper margin removal
6. **Check PDF page count** before using page ranges
7. **Use `draft` mode** during development for faster compilation:
   ```latex
   \documentclass[draft]{article}
   ```

## 🐛 Troubleshooting

### PDF Not Found Error
```
! LaTeX Error: File `input.pdf' not found.
```
**Solution:** Ensure the PDF is in the same directory or provide full path:
```latex
\includepdf[pages=-]{/path/to/input.pdf}
```

### Package Not Found
```
! LaTeX Error: File `pdfpages.sty' not found.
```
**Solution:** Install missing packages:
```bash
sudo apt-get install texlive-latex-extra texlive-pictures
# or
tlmgr install pdfpages
```

### Compilation Hangs
**Solution:** Run with `nonstopmode`:
```bash
pdflatex -interaction=nonstopmode file.tex
```

### Wrong Page Count
**Solution:** Compile twice for TOC and references:
```bash
pdflatex file.tex
pdflatex file.tex
```

## 📚 Additional Resources

- [pdfpages Package Documentation](https://ctan.org/pkg/pdfpages)
- [LaTeX Project](https://www.latex-project.org/)
- [TeX Stack Exchange](https://tex.stackexchange.com/)
- [CTAN - Comprehensive TeX Archive Network](https://www.ctan.org/)

## 🎯 Advanced Examples

### Create a Booklet
```latex
\includepdf[pages=-, nup=2x2, landscape, signature=4]{input.pdf}
```

### Add Custom Headers and Footers
```latex
\usepackage{fancyhdr}
\pagestyle{fancy}
\fancyhead[L]{Left Header}
\fancyhead[C]{Center Header}
\fancyhead[R]{Right Header}
\fancyfoot[L]{Left Footer}
\fancyfoot[C]{\thepage}
\fancyfoot[R]{Right Footer}

\includepdf[pages=-, pagecommand={\thispagestyle{fancy}}]{input.pdf}
```

### Conditional Page Inclusion
```latex
% Include different pages based on conditions
\iftrue
    \includepdf[pages=1-10]{input.pdf}
\else
    \includepdf[pages=11-20]{input.pdf}
\fi
```

### Batch Processing Script
```bash
#!/bin/bash
# Process all PDFs in a directory
for pdf in *.pdf; do
    echo "Processing $pdf..."
    pdflatex -interaction=nonstopmode "\
        \documentclass{article}\
        \usepackage{pdfpages}\
        \begin{document}\
        \includepdf[pages=-, angle=90]{$pdf}\
        \end{document}"
done
```

## 📝 License

This LaTeX PDF transformation guide is part of the LearnHub project and is provided as educational material.

## 🤝 Contributing

Feel free to submit issues or pull requests to improve these examples!

---

**Happy PDF Transforming! 📄✨**
