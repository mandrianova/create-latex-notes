# Create LaTeX Notes Skill

Generate structured, exam-ready LaTeX cheat sheets from course materials.

## Quick Start

Invoke the skill:
```
@create-latex-notes
```

Then provide a course:
```
Create cheat sheet for CM3065 Intelligent Signal Processing
```

## Requirements

- **XeLaTeX**, **pdfLaTeX**, or **LuaLaTeX** compiler installed on your system
  - macOS: Install [MacTeX](https://www.tug.org/mactex/) (includes all compilers)
  - Linux: `sudo apt-get install texlive-xetex` or `texlive-full`
  - Windows: Install [MiKTeX](https://miktex.org/) or [TeX Live](https://www.tug.org/texlive/)

The provided compilation script (`scripts/compile_latex.sh`) automatically detects which compiler is available and uses it. You can customize the script if needed for your specific system setup.

## Features

- **Multi-format support**: Processes `.md`, `.ipynb`, and `.pdf` files
- **Dense layout**: 3-column A4 format optimized for maximum information
- **Auto-compilation**: Generates both `.tex` and `.pdf` files with error checking
- **English output**: All notes generated in English regardless of interaction language
- **Orphan header prevention**: Custom `\topic` command keeps titles with content
- **Optimized spacing**: Minimal gaps between sections for maximum density

## What Gets Included

Priority (highest to lowest):
1. Core definitions and concepts
2. Mathematical formulas
3. Algorithms with complexity analysis
4. Essential code snippets
5. Selected examples

Content is organized by **topics** (not module/week numbers) for better reference during exams.

## File Structure

```
.claude/skills/create-latex-notes/
├── SKILL.md                                          # Main skill instructions
├── examples.md                                       # Usage examples
├── README.md                                         # This file
├── scripts/
│   └── compile_latex.sh                              # Universal LaTeX compilation script
├── templates/
│   └── template.tex                                  # LaTeX template (compact 3-column)
└── examples/
    ├── machine-learning-cheat-sheet.tex              # Machine Learning with Python
    ├── machine-learning-cheat-sheet.pdf              # (compiled PDF)
    ├── cm2015-programming-with-data-cheat-sheet.tex  # CM2015 Programming with Data
    ├── cm2025-computer-security-cheat-sheet.tex      # CM2025 Computer Security
    ├── cm2045-professional-practice-cheat-sheet.tex  # CM2045 Professional Practice
    ├── fcs-foundations-of-cs-cheat-sheet.tex         # Foundations of Computer Science
    ├── software-design-cheat-sheet.tex               # Software Design
    ├── databases-networks-web-cheat-sheet.tex        # Databases Networks and the Web
    └── algorithms-data-structures-cheat-sheet.tex    # Algorithms and Data Structures
```

## Template Features

This template is optimized for exam cheat sheets:

### Layout
- ✅ 3-column layout for maximum density
- ✅ 0.5cm margins on all sides
- ✅ No page numbers (`\pagestyle{empty}`)
- ✅ No column separators (cleaner look)
- ✅ `\scriptsize` font for compact text

### Spacing
- ✅ Zero display math spacing (`\abovedisplayskip{0pt}`)
- ✅ Minimal vertical spacing between topics
- ✅ `\raggedright` for better narrow column text flow

### Custom Commands
- ✅ `\topic{Title}{content}` - Prevents orphan headers
- ✅ `\concept{Term}` - Bold formatting for key terms
- ✅ `\formula{math}` - Colored formulas

### Orphan Prevention
The `\topic` command uses:
- `\needspace{4\baselineskip}` - Ensures minimum space
- `samepage` environment - Keeps title with table
- `gather*` environment - Groups content
- Negative `vspace` - Eliminates gaps

## Formatting Best Practices

### ✅ Do This
```latex
\topic{Linear Regression}{%
    \concept{Simple}: $y = \beta_0 + \beta_1 x$\\
    \concept{Multiple}: $y = X\beta$\\
    \concept{MSE}: $\frac{1}{n}\sum(y-\hat{y})^2$%
}
```

### ❌ Don't Do This
```latex
% Don't use module numbers in headers
\textbf{Module 2: Linear Regression}

% Don't use bullet points
\textbullet\ Item one
\textbullet\ Item two

% Don't forget \\ at the end
\concept{Last item}: Description.
```

## Tips

- **Start small**: Test with 1-2 topics first, then expand
- **Focus on testable content**: Prioritize what appears in exams
- **Keep it brief**: 1-2 line explanations maximum
- **Use formulas liberally**: They convey info efficiently
- **Avoid bullet points**: Use `\concept{}` formatting instead
- **Pages auto-distribute**: No need to calculate space manually

## Customizing Compilation

If you need to customize the LaTeX compilation for your system:

1. **Edit the compilation script**: Open `scripts/compile_latex.sh`
2. **Modify compiler settings**: Change compiler flags or order of preference
3. **Add system-specific paths**: Update paths to LaTeX binaries if needed

Example modifications:
```bash
# Change compiler preference order
if command -v pdflatex &> /dev/null; then
    COMPILER="pdflatex"
# Add custom path for macOS
elif [ -f "/Library/TeX/texbin/xelatex" ]; then
    COMPILER="/Library/TeX/texbin/xelatex"
```

The skill will automatically use your modified script.

## Common Issues

**Compilation errors?**
- Check for unescaped special characters: `#`, `$`, `%`, `&`, `_`, `{`, `}`
- Verify math mode: wrap formulas in `$...$`
- Ensure all `\begin{...}` have matching `\end{...}`
- Make sure content ends with `\\` before closing `}`

**No compiler found?**
- Install a LaTeX distribution (see Requirements section)
- Or modify `scripts/compile_latex.sh` to add your compiler path

**Bottom table border missing?**
- Always end content with `\\` in `\topic{}{content\\}`

**Orphan headers (title on one page, table on another)?**
- Use `\topic{}{}` command instead of manual formatting
- It automatically prevents orphans

**Text overflow?**
- Shorten explanations
- Use abbreviations consistently
- Consider splitting complex topics into multiple smaller topics

## Examples

See [examples.md](examples.md) for detailed usage scenarios and formatting guidelines.

All example cheat sheets are available in the [examples/](examples/) directory:
- [Machine Learning with Python](examples/machine-learning-cheat-sheet.tex) ([PDF](examples/machine-learning-cheat-sheet.pdf))
- [CM2015 Programming with Data](examples/cm2015-programming-with-data-cheat-sheet.tex)
- [CM2025 Computer Security](examples/cm2025-computer-security-cheat-sheet.tex)
- [CM2045 Professional Practice](examples/cm2045-professional-practice-cheat-sheet.tex)
- [Foundations of Computer Science](examples/fcs-foundations-of-cs-cheat-sheet.tex)
- [Software Design](examples/software-design-cheat-sheet.tex)
- [Databases Networks and the Web](examples/databases-networks-web-cheat-sheet.tex)
- [Algorithms and Data Structures](examples/algorithms-data-structures-cheat-sheet.tex)

## Version History

- **v3.1** (2025-10-27): Added universal compilation script, moved all examples to examples/ directory
- **v3.0** (2025-10-27): Removed density calculator, optimized spacing, added examples directory
- **v2.0** (2025-10-27): Compact template, orphan prevention, concept-based formatting
- **v1.0** (2025): Initial version