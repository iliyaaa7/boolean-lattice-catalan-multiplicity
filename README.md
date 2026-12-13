# Rational factors and Catalan multiplicity in the Boolean lattice incidence spectrum

Iliya Ravesh · December 2026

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
