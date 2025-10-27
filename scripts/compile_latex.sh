#!/bin/bash
# LaTeX Compilation Script
# This script compiles .tex files to PDF using available LaTeX compilers

set -e

# Check if file path is provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <path-to-tex-file>"
    exit 1
fi

TEX_FILE="$1"

# Check if file exists
if [ ! -f "$TEX_FILE" ]; then
    echo "Error: File '$TEX_FILE' not found"
    exit 1
fi

# Get directory and filename
TEX_DIR=$(dirname "$TEX_FILE")
TEX_BASENAME=$(basename "$TEX_FILE" .tex)

echo "Compiling: $TEX_FILE"
echo "Directory: $TEX_DIR"

# Try to find available LaTeX compiler (in order of preference)
COMPILER=""

if command -v xelatex &> /dev/null; then
    COMPILER="xelatex"
    echo "Using XeLaTeX compiler"
elif command -v pdflatex &> /dev/null; then
    COMPILER="pdflatex"
    echo "Using pdfLaTeX compiler"
elif command -v lualatex &> /dev/null; then
    COMPILER="lualatex"
    echo "Using LuaLaTeX compiler"
else
    echo "Error: No LaTeX compiler found (xelatex, pdflatex, or lualatex)"
    echo "Please install a LaTeX distribution:"
    echo "  - macOS: MacTeX (https://www.tug.org/mactex/)"
    echo "  - Linux: sudo apt-get install texlive-xetex"
    echo "  - Windows: MiKTeX (https://miktex.org/)"
    exit 1
fi

# Create output directory if it doesn't exist
OUTPUT_DIR="$TEX_DIR/out"
mkdir -p "$OUTPUT_DIR"

# Compile LaTeX (run twice for proper references)
cd "$TEX_DIR"
$COMPILER -interaction=nonstopmode -output-directory=out "$TEX_BASENAME.tex" > /dev/null 2>&1 || true
$COMPILER -interaction=nonstopmode -output-directory=out "$TEX_BASENAME.tex"

# Check if PDF was generated
if [ -f "$OUTPUT_DIR/$TEX_BASENAME.pdf" ]; then
    echo "✓ Successfully compiled: $OUTPUT_DIR/$TEX_BASENAME.pdf"

    # Copy PDF to source directory for easy access
    cp "$OUTPUT_DIR/$TEX_BASENAME.pdf" "$TEX_DIR/"
    echo "✓ Copied to: $TEX_DIR/$TEX_BASENAME.pdf"

    exit 0
else
    echo "✗ Compilation failed. Check log file: $OUTPUT_DIR/$TEX_BASENAME.log"
    exit 1
fi