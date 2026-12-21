# Project guide: wickham.advanced

`wickham.advanced` is a learnr2 tutorial package with one tutorial per
chapter of *Advanced R* (2nd edition), covering R’s foundations (names
and values, vectors, subsetting, control flow, functions, environments,
conditions), functional programming, object-oriented programming (base
types, S3, R6, S4), metaprogramming (expressions, quasiquotation,
evaluation, code translation), and debugging, profiling, optimization,
and Rcpp.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored.

## The source

**[*Advanced R*](https://adv-r.hadley.nz/)** (2nd edition) by Hadley
Wickham. Its R Markdown source is
[hadley/adv-r](https://github.com/hadley/adv-r), one `.Rmd` file per
chapter, published online at `https://adv-r.hadley.nz/<slug>.html`.

**License: [CC BY-NC-SA
4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)** for the book
as a whole (code also MIT), as stated in `index.Rmd` and on the website.
The guide’s *copy and adapt* rules apply (§7, *The source’s license*),
under both SA and NC. Acknowledge in the last paragraph of each
tutorial’s Summary with:
`Many sentences in this tutorial come from the chapter, used under the book's [CC BY-NC-SA 4.0 license](https://creativecommons.org/licenses/by-nc-sa/4.0/).`

Each chapter’s tutorial:

| \# | Directory | Chapter | Source file |
|----|----|----|----|
| 1 | `introduction` | [Introduction](https://adv-r.hadley.nz/introduction.html) | `Introduction.Rmd` |
| 2 | `names-and-values` | [Names and Values](https://adv-r.hadley.nz/names-values.html) | `Names-values.Rmd` |
| 3 | `vectors` | [Vectors](https://adv-r.hadley.nz/vectors-chap.html) | `Vectors.Rmd` |
| 4 | `subsetting` | [Subsetting](https://adv-r.hadley.nz/subsetting.html) | `Subsetting.Rmd` |
| 5 | `control-flow` | [Control Flow](https://adv-r.hadley.nz/control-flow.html) | `Control-flow.Rmd` |
| 6 | `functions` | [Functions](https://adv-r.hadley.nz/functions.html) | `Functions.Rmd` |
| 7 | `environments` | [Environments](https://adv-r.hadley.nz/environments.html) | `Environments.Rmd` |
| 8 | `conditions` | [Conditions](https://adv-r.hadley.nz/conditions.html) | `Conditions.Rmd` |
| 9 | `functionals` | [Functionals](https://adv-r.hadley.nz/functionals.html) | `Functionals.Rmd` |
| 10 | `function-factories` | [Function Factories](https://adv-r.hadley.nz/function-factories.html) | `Function-factories.Rmd` |
| 11 | `function-operators` | [Function Operators](https://adv-r.hadley.nz/function-operators.html) | `Function-operators.Rmd` |
| 12 | `base-types` | [Base Types](https://adv-r.hadley.nz/base-types.html) | `base-types.Rmd` |
| 13 | `s3` | [S3](https://adv-r.hadley.nz/s3.html) | `S3.Rmd` |
| 14 | `r6` | [R6](https://adv-r.hadley.nz/r6.html) | `R6.Rmd` |
| 15 | `s4` | [S4](https://adv-r.hadley.nz/s4.html) | `S4.Rmd` |
| 16 | `oo-tradeoffs` | [Trade-Offs](https://adv-r.hadley.nz/oo-tradeoffs.html) | `OO-tradeoffs.Rmd` |
| 17 | `big-picture` | [Big Picture](https://adv-r.hadley.nz/meta-big-picture.html) | `Big-picture.Rmd` |
| 18 | `expressions` | [Expressions](https://adv-r.hadley.nz/expressions.html) | `Expressions.Rmd` |
| 19 | `quasiquotation` | [Quasiquotation](https://adv-r.hadley.nz/quasiquotation.html) | `Quotation.Rmd` |
| 20 | `evaluation` | [Evaluation](https://adv-r.hadley.nz/evaluation.html) | `Evaluation.Rmd` |
| 21 | `translating-r-code` | [Translating R Code](https://adv-r.hadley.nz/translation.html) | `Translation.Rmd` |
| 22 | `debugging` | [Debugging](https://adv-r.hadley.nz/debugging.html) | `Debugging.Rmd` |
| 23 | `measuring-performance` | [Measuring Performance](https://adv-r.hadley.nz/perf-measure.html) | `Perf-measure.Rmd` |
| 24 | `improving-performance` | [Improving Performance](https://adv-r.hadley.nz/perf-improve.html) | `Perf-improve.Rmd` |
| 25 | `rcpp` | [Rewriting R Code in C++](https://adv-r.hadley.nz/rcpp.html) | `Rcpp.Rmd` |

## What this package sets

- **Reference tutorial:** `inst/tutorials/introduction/`. Copy its
  patterns.
- **Students arrive** having completed `wickham.r4ds` (or the
  equivalent), so they know the tidyverse, **ggplot2**, and Quarto.
- **Data and empirical experiments.** Several chapters in *Advanced R*
  focus on language mechanics rather than external datasets. Following
  `wickham.r4ds` (`functions`, `iteration`, `base-r`), each topic
  applies the chapter’s R programming tools either to rich built-in
  datasets (**nycflights13**, **palmerpenguins**,
  [`ggplot2::diamonds`](https://ggplot2.tidyverse.org/reference/diamonds.html),
  [`dplyr::starwars`](https://dplyr.tidyverse.org/reference/starwars.html))
  or to systematic empirical measurements of R’s behavior (memory
  scaling with
  [`lobstr::obj_size()`](https://lobstr.r-lib.org/reference/obj_size.html),
  dispatch/subsetting/vector timings with
  [`bench::mark()`](https://bench.r-lib.org/reference/mark.html) or
  [`system.time()`](https://rdrr.io/r/base/system.time.html), AST depth,
  environment chains), so every topic genuinely discovers a surprising
  quantitative finding and ends on a polished `theme_minimal()` plot!
- **RStudio references.** Leave out sentences specific to RStudio’s IDE
  panes or shortcuts, since students work in VS Code.
- **Deliberate errors.** Where a chapter teaches conditions, strict
  subsetting, or type safety through an error, show it cleanly with
  [`tryCatch()`](https://rdrr.io/r/base/conditions.html) or
  `#| error: true` (when the student was asked to add `#| error: true`).

## Departures from the guide

- **Datasets brought into language-mechanics chapters** (guide §7, *Its
  data*). Chapters whose source uses only small toy vectors
  (`Names-values`, `Vectors`, `Subsetting`, `Control-flow`,
  `Environments`, `Conditions`, OO, and Metaprogramming chapters) pair
  their tools with **nycflights13**, **palmerpenguins**, `diamonds`, or
  `bench` scaling experiments so every topic ends on a meaningful data
  or performance plot, just as `wickham.r4ds`’s Workflow and Programming
  tutorials do.
