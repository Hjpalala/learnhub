# LaTeX PDF Transformation Examples

This directory contains ready-to-use LaTeX examples for transforming PDF files.

## Available Examples

### 1. **merge-pdfs.tex**
Combine multiple PDF files into a single document with a table of contents.
```bash
pdflatex merge-pdfs.tex
```

### 2. **rotate-pdf.tex**
Rotate PDF pages by any angle (90, 180, 270 degrees).
```bash
pdflatex rotate-pdf.tex
```

### 3. **add-page-numbers.tex**
Add page numbers, headers, and footers to an existing PDF.
```bash
pdflatex add-page-numbers.tex
```

### 4. **add-watermark.tex**
Add watermarks like "DRAFT", "CONFIDENTIAL", or custom text to PDF pages.
```bash
pdflatex add-watermark.tex
```

### 5. **extract-pages.tex**
Extract specific pages from a PDF (e.g., pages 1-5, odd pages, even pages).
```bash
pdflatex extract-pages.tex
```

### 6. **nup-layout.tex**
Create N-up layouts (multiple pages per sheet, like 2x2 or 2x1).
```bash
pdflatex nup-layout.tex
```

### 7. **crop-trim-pdf.tex**
Trim margins and crop PDF pages.
```bash
pdflatex crop-trim-pdf.tex
```

## How to Use

1. **Choose an example** that matches your needs
2. **Edit the .tex file** and replace `input.pdf` with your actual PDF filename
3. **Compile** using one of these methods:
   ```bash
   # Method 1: Using pdflatex
   pdflatex example-name.tex

   # Method 2: Using latexmk (recommended)
   latexmk -pdf example-name.tex

   # Method 3: Multiple passes for TOC
   pdflatex example-name.tex
   pdflatex example-name.tex
   ```

4. **Output** will be generated as `example-name.pdf`

## Prerequisites

### Required LaTeX Packages
All examples use the `pdfpages` package, which should be included in most LaTeX distributions.

### Installation

**For Ubuntu/Debian:**
```bash
sudo apt-get install texlive-latex-extra
```

**For macOS:**
```bash
brew install --cask mactex
```

**For Windows:**
Download and install [MiKTeX](https://miktex.org/) or [TeX Live](https://www.tug.org/texlive/)

## Tips

- Always keep a backup of your original PDF files
- Test with a small PDF first before processing large documents
- Check the PDF page count if using page ranges
- Use `fitpaper=true` option to avoid scaling issues
- For large PDFs, compilation may take a few moments

## Common Issues

### Issue: "File not found"
**Solution:** Ensure the PDF file is in the same directory as the .tex file, or provide the full path.

### Issue: "Missing package"
**Solution:** Install the required package:
```bash
# Ubuntu/Debian
sudo apt-get install texlive-latex-extra texlive-pictures

# Or use tlmgr
tlmgr install pdfpages
```

### Issue: Compilation fails
**Solution:** Try compiling twice:
```bash
pdflatex file.tex
pdflatex file.tex
```

## Customization

Each example includes commented alternatives. Uncomment sections to try different options:

```latex
% This is commented out
% \includepdf[pages=1]{input.pdf}

% This will be used
\includepdf[pages=-]{input.pdf}
```

## More Information

For comprehensive documentation, see the main `pdf-transform.tex` file in the parent directory.
