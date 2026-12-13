# Rational factors and Catalan multiplicity in the Boolean lattice incidence spectrum

Iliya Ravesh · December 2026

## Reciprocal splitting in even degrees

[Working note](paper/EvenSieve.pdf) · [LaTeX](EvenSieve.tex) · [Sieve](sieve.py) · [Projective check](projective.py) · [Unresolved residue-sign pairs](exceptions.txt)

For even Pascal degree $2m$ the residual is $X^t h(X+2/X)$. The note rules out splitting into two rational halves exchanged by $X\mapsto 2/X$ for both signs throughout $3\le m<14035893164092800$, and for all ranks outside 80 residue-sign pairs modulo 613368531270855360. This leaves the irreducibility of $h$ unresolved. **The verified full factor-count range remains 0–1000.**

To reproduce the parity sieve, run `python sieve.py` and `python projective.py` with python-flint 0.9.0 and assertions enabled. Compare the sorted lines of `second.txt` and `exceptions.txt`. Each line contains the residue of $m$ and the intrinsic sign. Both programs use only odd primes through 97. The note gives a separate argument at 2.

## Odd blocks and a finite extension

[Working note](paper/OddBlocks.pdf) · [LaTeX](OddBlocks.tex) · [Lean congruence lemma](OddKernel.lean) · [Computation log](degrees.txt)

For odd symmetric powers, opposite intrinsic interchange signs have disjoint nonzero spectra, even across different degrees. In degree $d=3 \pmod 4$ the note determines the 2-adic valuations after translation by 3, excluding the eigenvalue 3. For $d=1 \pmod 4$ above 1 the possible multiplicity of 3 is bounded by $\lfloor d/12\rfloor$. The general factor count and odd Catalan multiplicity are still open in this work.

The modular degree test used by @sunidhiashtekar through 801 on the [Left to Solve desk](https://lefttosolve.com/p/mo-369515) gives the conjectured factor count through rank 1000 here. Each line records the degree of the symmetric power, sign, residual degree, SHA-256 of the ascending coefficient list modulo 1000003 and number of primes used. The log alone does not establish irreducibility. Regenerate it with Python, python-flint 0.9.0 and a C++ compiler on Linux. Keep Python assertions enabled.

```sh
g++ -O3 -march=native -ffp-contract=off -fno-trapping-math -shared -fPIC hessenberg.cpp -o h.so
python certify.py 5 1000 1 > regenerated.txt
python audit.py regenerated.txt > ordered.txt
diff degrees.txt ordered.txt
python crosscheck.py
python valuations.py
```

The last two scripts independently check both signs at the first prime for degrees 1–38, 801, 802, 999 and 1000, and the valuation predictions over the integers for odd degrees through 101. The Lean 4.33.1 file checks the local modular kernel argument only. The note is AI-assisted and has not undergone external review.

## Question 1 — lower bound for all ranks

[Read the new note](paper/FactorGrowth.pdf) · [Source](FactorGrowth.tex) · [Lean lemmas](Bounds.lean) · [Exact base cases](exact.txt)

Let $a_n$ count the distinct monic rational irreducible factors of the characteristic polynomial. The note establishes $a_{n+2} \\ge a_n+2$ and hence $a_n \\ge n+1$. Two distinct new factors arise from opposite complement sectors. A counterexample to equality would persist at every larger rank of the same parity. The upper bound is unresolved. This is a partial result for the first question.

The scalar estimates and conditional deductions are checked in Lean 4.33.1. The invariant subspaces, spectral estimates for the matrices and passage to rational minimal polynomials are proved in the note. The two exact calculations use different characteristic polynomial algorithms and share SymPy's factorization routine.

```sh
lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true Bounds.lean
python3 verify.py
python3 direct.py
pdflatex -output-directory=paper FactorGrowth.tex
pdflatex -output-directory=paper FactorGrowth.tex
```

## Question 2 — Catalan multiplicity

For the subset-inclusion matrix \(C_{2m}\) on a Boolean lattice, the multiplicity of the eigenvalue \(2\) in \(C_{2m}+C_{2m}^{\mathsf T}\) is the \(m\)-th Catalan number. The preprint gives a complete proof of Question 2 of [MathOverflow 369515](https://mathoverflow.net/questions/369515).

- [Preprint (PDF)](paper/MO369515.pdf)
- [LaTeX source](Manuscript.tex)
- [Lean source](MO369515.lean)

## Verification

The Lean declaration `MO369515.eigen_two_eq_common_fixed_vectors` checks the general matrix lemma identifying the eigenspace. The manuscript gives the tensor identities and dimension calculation. With [Elan](https://github.com/leanprover/elan), run the following from the repository root.

```sh
lake update
lake exe cache get
lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true MO369515.lean
```

The project pins Lean 4.33.1 and Mathlib. Run `pdflatex Manuscript.tex` twice to rebuild the PDF. OpenAI Codex developed the argument, formalized the matrix lemma, and drafted the preprint.

## Scope of the extended check

The theorem `incidence_step` now derives the projection identities and identifies the eigenspace at 2 with the joint fixed space of the incidence matrix and its transpose, assuming the four displayed matrix identities in its signature. The tensor construction and the Catalan dimension calculation remain in the manuscript. This addresses the multiplicity question and leaves the distinct irreducible factor count in Question 1 unresolved. OpenAI Codex assisted with the extension.
