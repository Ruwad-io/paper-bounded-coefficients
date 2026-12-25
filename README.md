> **This paper is now part of** “The price of subtraction for the assignment problem”: https://github.com/Ruwad-io/papers/tree/main/price-of-subtraction. This repository is kept as a read-only archive.

# How much degree does subtraction need for the assignment problem?

**Sameh Mohamed** — Ruwad, Paris, France — abonur@ruwad.io

> **Superseded:** this paper is merged into *The price of subtraction for the assignment problem*
> ([paper-price-of-subtraction](https://github.com/Ruwad-io/paper-price-of-subtraction),
> doi:[10.5281/zenodo.25506431](https://doi.org/10.5281/zenodo.25506431)).

Paper, computer checks. arXiv: *to be added*. DOI: [10.5281/zenodo.25544709](https://doi.org/10.5281/zenodo.25544709).

<!-- figure -->
![A four-by-four table of values with the best assignment in gold, above a scale of sizes marked 2n and 3n.](figure.png)

*Four workers, four jobs, a value for each pair. In gold, the best assignment: total 33. Below, the size of numbers allowed: under 3n (red), exact circuits must be huge; on 0/1 inputs the threshold is 2n (blue), and it is tight.* Figure drawn for [ruwad.io/research](https://ruwad.io/research/).
<!-- /figure -->

## In plain words

Ten workers and ten jobs: give each worker one job so that the total value is the highest.
Neural networks built from "add", "take the larger" and "subtract" can compute this best
value. Recent preprints claim small networks of this kind exist, but they use very large
numbers inside.

This paper asks how large these numbers must be. It measures them by a quantity called
the *formal degree*, which bounds every slope that appears inside the network. The answer
is a threshold: if the degree stays below about 3 times the number of workers, the
network must be huge, larger than any polynomial. If the network only needs to work when
every value is 0 or 1, the threshold is 2 times the number of workers, and there it is
exact: degree 2n is enough. The paper also shows where its methods stop.

Why it matters: "small network" claims can hide huge numbers. This paper shows that, for
this problem, smallness has to be paid for with large numbers.

## Technical summary

Recent preprints claim polynomial-size $`(\max,+,-)`$ circuits, equivalently ReLU networks, for the value $`f_n(w)=\max_\pi\sum_i w_{i\pi(i)}`$ of the assignment problem, whereas without subtraction exponential size is necessary. These constructions use large numbers. We ask how large the numbers have to be, measuring them by the *formal degree* $`\Delta`$ of the circuit, which bounds every gradient that occurs inside it. Our main result is a threshold: every exact $`(\max,+,-)`$ circuit for $`f_n`$ on $`\mathbb{R}^{n\times n}`$ of formal degree $`\Delta<(3-\varepsilon)n`$ has superpolynomial size, for every $`\varepsilon=n^{-o(1)}`$; for circuits that are only required to be exact on $`0/1`$ inputs the threshold is $`2n`$, and there it is tight. We also show where this method stops: monotone separators, piece counting and every argument that only looks at Boolean inputs cannot go beyond degree $`3n`$ (respectively $`65n`$). Along the way we prove that the degree needed to write a $`(\max,+,-)`$ circuit as a difference of two $`(\max,+)`$ circuits grows exponentially in the depth of nested negations, and that this is optimal. The conjecture that polynomial size forces superpolynomial degree remains open.

## Contents

```
paper/   main.tex, main.pdf
code/    computer checks and certificates cited in the paper
```

## Build the paper

```bash
cd paper && latexmk -pdf main.tex
```

## Run the computer checks

Python 3.10 or later, with `pip install numpy`.

```bash
cd code && bash run_all.sh
```

File names cited in the paper are relative to `code/`.

## Cite

```bibtex
@misc{Mohamed2026BoundedCoefficients,
  author = {Sameh Mohamed},
  title  = {How much degree does subtraction need for the assignment problem?},
  year   = {2026},
  note   = {arXiv: to be added},
  doi    = {10.5281/zenodo.25544709},
  url    = {https://github.com/Ruwad-io/paper-bounded-coefficients}
}
```

## Licence

Code and Lean files: Apache License 2.0 (`LICENSE`).
Text and figures of the paper: CC BY 4.0 (`LICENSE-TEXT`).
