# Catalan multiplicity in the Boolean lattice incidence spectrum

Iliya Ravesh · December 2026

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
