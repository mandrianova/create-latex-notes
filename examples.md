# Examples of Using the Create LaTeX Notes Skill

## Example 1: Basic Usage
**User request:**
```
Create LaTeX notes for CM3065 Intelligent Signal Processing course
```

**Expected workflow:**
1. Skill scans `src/CM3065 Intelligent Signal Processing/` directory
2. Identifies all `.md`, `.ipynb`, and `.pdf` files
3. Extracts key concepts from each week/module:
   - Week 1: Digital audio representation, sampling rate, quantization
   - Week 2: Audio programming basics
   - Week 3-4: Filtering, FIR filters, convolution
   - Week 5-6: Frequency domain, DFT, FFT
   - Week 7-8: Feature extraction (time/frequency domain)
   - Week 9-10: Speech recognition, ASR
4. Generates `src/CM3065 Intelligent Signal Processing/cm3065-cheat-sheet.tex`
5. Compiles with XeLaTeX to produce PDF
6. Reports success or any errors

**Sample output structure:**
```latex
\topic{Digital Audio}{%
    \concept{Sampling}: Converting analog to digital at rate $f_s$ Hz.\\
    \concept{Nyquist Theorem}: $f_s \geq 2f_{max}$ to avoid aliasing.\\
    \concept{Bit depth}: Number of bits per sample (e.g., 16-bit = 65536 levels).%
}
```

## Example 2: Handling Multiple File Types
**User request:**
```
Generate cheat sheet for Machine Learning with Python course, include code examples from Jupyter notebooks
```

**Expected workflow:**
1. Scans `src/Machine Learning with Python/` directory
2. Processes:
   - `.md` files: Extracts theory, definitions
   - `.ipynb` files: Extracts key algorithms (KNN, Decision Trees, Random Forests, etc.)
   - Includes essential code snippets like `sklearn` usage
3. Organizes by topics (not module numbers):
   - ML Fundamentals, Linear Regression, Logistic Regression
   - K-NN, Decision Trees, Random Forest, SVM
   - K-Means, DBSCAN, PCA
   - Evaluation Metrics, Cross-Validation
4. Saves to `src/Machine Learning with Python/ml-cheat-sheet.tex`

**Sample code inclusion:**
```latex
\topic{K-Means in sklearn}{%
    \texttt{from sklearn.cluster import KMeans}\\
    \texttt{kmeans = KMeans(n\_clusters=3).fit(X)}\\
    \texttt{labels = kmeans.predict(X)}%
}
```

**See full example:** [machine-learning-cheat-sheet.tex](examples/machine-learning-cheat-sheet.tex) | [PDF](examples/machine-learning-cheat-sheet.pdf)

## Example 3: Math-Heavy Course
**User request:**
```
Create LaTeX notes for Introduction to Deep Learning course with all formulas
```

**Expected workflow:**
1. Extracts mathematical formulas from course materials
2. Formats properly in LaTeX math mode
3. Includes:
   - Activation functions: sigmoid, ReLU, tanh
   - Backpropagation formulas
   - Gradient descent equations
   - Loss functions

**Sample formula formatting:**
```latex
\topic{Activation Functions}{%
    \concept{Sigmoid}: $\sigma(x) = \frac{1}{1+e^{-x}}$, range (0,1).\\
    \concept{ReLU}: $f(x) = \max(0,x)$, solves vanishing gradient.\\
    \concept{Tanh}: $\tanh(x) = \frac{e^x - e^{-x}}{e^x + e^{-x}}$, range (-1,1).%
}
```

## Example 4: Error Handling
**User request:**
```
Create notes for CM3010 Databases course
```

**Scenario: Compilation error due to special character**

**Expected behavior:**
1. Generates `.tex` file
2. Runs XeLaTeX compilation
3. Detects error in `.log` file:
```
! Missing $ inserted.
<inserted text>
                $
l.42 ...xt{Complexity}: O(n log n) time
```
4. Reports to user:
```
Compilation failed at line 42. Error: Missing $ for math mode.
The text "O(n log n)" should be wrapped in $ symbols.
Would you like me to fix this and recompile?
```
5. After user confirmation, fixes the line:
```latex
\concept{Complexity}: $O(n \log n)$ time
```
6. Recompiles successfully

## Example 5: Partial Course Coverage
**User request:**
```
Create notes for only Week 1-5 of CM3065
```

**Expected workflow:**
1. Asks for clarification: "Should I process only Week 1-5 directories, or all content but focus on topics from weeks 1-5?"
2. User clarifies: "Only Week 1-5 directories"
3. Scans only specified weeks
4. Generates partial cheat sheet with note at top:
```latex
\topic{Coverage Note}{%
    This cheat sheet covers Weeks 1-5 only.%
}
```

## Example 6: Updating Existing Notes
**User request:**
```
Add Week 10 content to existing cm3065-cheat-sheet.tex
```

**Expected workflow:**
1. Reads existing `.tex` file
2. Extracts Week 10 content from source
3. Appends new section to existing file (before `\end{multicols}` and `\end{document}`)
4. Maintains consistent formatting with existing content
5. Recompiles PDF

## Previously Generated Cheat Sheets

These are examples of successfully generated LaTeX cheat sheets from past courses:

### All examples are in this skill's examples directory:

1. **[Machine Learning with Python](examples/machine-learning-cheat-sheet.tex)** - [PDF](examples/machine-learning-cheat-sheet.pdf)
   - Comprehensive ML reference with sklearn examples
   - 22 topics: regression, classification, clustering, evaluation
   - Includes formulas, algorithms, and best practices

2. **[CM2015 Programming with Data](examples/cm2015-programming-with-data-cheat-sheet.tex)**
   - Python data structures, pandas, NumPy

3. **[CM2025 Computer Security](examples/cm2025-computer-security-cheat-sheet.tex)**
   - Cryptography, network security, vulnerabilities

4. **[CM2045 Professional Practice](examples/cm2045-professional-practice-cheat-sheet.tex)**
   - Ethics, project management, professional conduct

5. **[Foundations of Computer Science (Math)](examples/fcs-foundations-of-cs-cheat-sheet.tex)**
   - Logic, set theory, proof techniques, number theory

6. **[Software Design](examples/software-design-cheat-sheet.tex)**
   - Design patterns, UML, SOLID principles

7. **[Databases Networks and the Web](examples/databases-networks-web-cheat-sheet.tex)**
   - SQL, database design, HTTP, networking

8. **[Algorithms and Data Structures](examples/algorithms-data-structures-cheat-sheet.tex)**
   - Sorting algorithms, complexity analysis, data structures

## Formatting Guidelines from Examples

Based on the Machine Learning example, here are key formatting patterns:

### 1. Use `\topic` for all sections
```latex
\topic{Topic Name}{%
    \concept{Item 1}: Description.\\
    \concept{Item 2}: Description.\\
    \concept{Item 3}: Description.%
}
```

### 2. Avoid bullet points, use concepts instead
```latex
% ❌ Don't do this:
\textbullet\ Item one
\textbullet\ Item two

% ✅ Do this:
\concept{Item One}: Description.\\
\concept{Item Two}: Description.
```

### 3. Keep formulas inline when possible
```latex
\concept{MSE}: $\frac{1}{n}\sum(y-\hat{y})^2$
```

### 4. Code snippets in `\texttt{}`
```latex
\concept{sklearn}: \texttt{KMeans(n\_clusters=3).fit(X)}
```

### 5. Multiple related items under one concept
```latex
\concept{Distance Metrics}: Euclidean $d = \sqrt{\sum(x_i-y_i)^2}$, Manhattan $d = \sum|x_i-y_i|$
```

## Tips for Best Results
- **Be specific**: Mention the exact course code or directory name
- **Clarify scope**: Specify if you want full course or specific weeks/topics
- **Mention special needs**: If you need extra code examples, more formulas, etc.
- **Review generated file**: Check the `.tex` file before final compilation if you have specific formatting preferences
- **Iterative refinement**: You can ask to add, remove, or reorganize sections after initial generation
- **Use concepts, not bullets**: Structure content with `\concept{}` for better readability