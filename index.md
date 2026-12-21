# Advanced R Tutorials

Package website: <https://learnr2-tutorials.github.io/wickham.advanced/>

## About this package

**wickham.advanced** is a collection of tutorials, one per chapter,
accompanying [*Advanced R*](https://adv-r.hadley.nz/) (2nd edition) by
Hadley Wickham. Students work through each chapter’s R programming ideas
— foundations, functional programming, object-oriented systems,
metaprogramming, debugging, benchmarking, and C++ integration — using AI
to build empirical experiments and data analyses in their own Quarto
document. Built with **[learnr2](https://github.com/PPBDS/learnr2)**:
each tutorial is a Quarto document rendered to a static web page.

The tutorials use sentences from the book, some adapted, under its [CC
BY-NC-SA 4.0
license](https://creativecommons.org/licenses/by-nc-sa/4.0/). That
material may not be used commercially, and stays under the same license.
Everything else in the package is MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r

remotes::install_github("learnr2-tutorials/wickham.advanced", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials
use. Rendering a tutorial requires the [Quarto
CLI](https://quarto.org/docs/get-started/).

## Suggested paths

The book is organized into five parts that can be studied end-to-end or
by programming paradigm:

- **Foundations:** Chapters 1 to 8.
- **Functional programming:** Chapters 9 to 11.
- **Object-oriented programming:** Chapters 12 to 16.
- **Metaprogramming:** Chapters 17 to 21.
- **Techniques (debugging, performance, C++):** Chapters 22 to 25.

No tutorial relies on setup done in another.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials
extension for VS
Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which
lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with
[`learnr2::run_tutorial()`](https://ppbds.github.io/learnr2/reference/run_tutorial.html),
providing the short name of the tutorial and the package name.

``` R
learnr2::run_tutorial(name = "introduction",
                      package = "wickham.advanced")
```

One tutorial accompanies each of the book’s twenty-five chapters:

- *Introduction* (“introduction”). Chapter 1: why R’s vectorised,
  functional, copy-on-modify, and object-oriented design works, and two
  meta-techniques for learning R deeply: reading source code and running
  small experiments. The first topic measures speed, shallow copies, and
  base and S3 column storage across 336,776 flights in **nycflights13**,
  finding that integers take 1.35 MB while doubles and pooled strings
  take 2.69 to 2.92 MB and six whole-number double columns waste 8.1 MB.
  The second reads [`mean()`](https://rdrr.io/r/base/mean.html) and
  `near()`, isolates a binary floating-point bug with a four-number
  reprex, and finds that dropping the 10% of weather rows missing
  sea-level pressure erases two-thirds of New York City’s 2013 rainfall.
- *Names and Values* (“names-and-values”). Chapter 2: bindings,
  non-syntactic names, copy-on-modify, shared references and object
  sizes with **lobstr**, modify-in-place, **rlang** environments, and
  garbage collection. The first topic measures column versus row edits
  on `flights` (2.69 MB versus 26.94 MB) and shows that shared lists and
  pooled strings add only 8 bytes per element while `1:1e6` stays at 680
  bytes; the second traces and benchmarks why centering columns in a
  `data.frame` loop copies the container repeatedly and scales
  quadratically compared with modifying a `list` in place.
- *Vectors* (“vectors”). Chapter 3: atomic vectors, coercion, typed
  missing values, attributes, and S3 atomic vectors, then lists,
  matrices, data frames, tibbles, and `NULL`. The first topic inspects
  `flights` and finds that default `as.Date(time_hour)` uses UTC and
  shifts 38,444 evening New York departures (20.3% of JetBlue’s flights)
  onto tomorrow’s date. The second unpacks `starwars` list-columns to
  show that 77% of characters, including 7-film R2-D2, pilot zero
  starships while every multi-ship pilot appears in at least three
  films.
- *Subsetting* (“subsetting”). Chapter 4: the six ways to subset
  vectors, how `[`, `[[`, and `$` act on lists, matrices, data frames,
  and tibbles, `drop = FALSE`, subassignment, and subsetting
  applications from character lookup tables and
  [`match()`](https://rdrr.io/r/base/match.html) to bootstrap resampling
  and set operations. The first topic maps shared named characters
  across seven Star Wars films and finds that same-trilogy films share
  14.5 characters on average versus 5.5 across trilogies, with R2-D2 as
  the lone character linking Episodes I and II to Episode VII. The
  second uncovers 7,602 unindexed Puerto Rico and U.S. Virgin Islands
  flights, 3 westbound flights that made up over an hour in the air, and
  why 12 of 16 NYC airlines arrive early on the median flight yet late
  on the mean.
- *Control Flow* (“control-flow”). Chapter 5: choices with `if`,
  [`ifelse()`](https://rdrr.io/r/base/ifelse.html), `case_when()`, and
  [`switch()`](https://rdrr.io/r/base/switch.html), and loops with
  `for`, `while`, and `repeat`. The first topic exposes
  [`ifelse()`](https://rdrr.io/r/base/ifelse.html)’s type-coercion and
  `Date`-stripping traps on `flights`, then pairs
  [`switch()`](https://rdrr.io/r/base/switch.html) fall-through with
  `case_when()` to show that afternoon storms make summer flights fail
  to arrive on time more often than winter ones (69.0% vs. 70.9% on
  time, passing 46% disrupted from 6 p.m. onward). The second tests
  [`next`](https://rdrr.io/r/base/Control.html),
  [`break`](https://rdrr.io/r/base/Control.html), `1:length(x)`
  vs. `seq_along(x)`, and S3 attribute stripping in `for` loops, then
  benchmarks why growing a vector with
  [`c()`](https://rdrr.io/r/base/c.html) scales quadratically in
  $`O(n^2)`$ time and memory (122.5 MB at 8,000 elements) while
  preallocating with [`vector()`](https://rdrr.io/r/base/vector.html)
  scales linearly.
- *Functions* (“functions”). Chapter 6: function components
  ([`formals()`](https://rdrr.io/r/base/formals.html),
  [`body()`](https://rdrr.io/r/base/body.html),
  [`environment()`](https://rdrr.io/r/base/environment.html)), primitive
  functions, first-class function lists and
  [`do.call()`](https://rdrr.io/r/base/do.call.html), function
  composition, lexical scoping, lazy evaluation and promises, `%||%` and
  `...`, [`on.exit()`](https://rdrr.io/r/base/on.exit.html) cleanup
  handlers, and prefix, infix, replacement and special forms. The first
  topic writes a self-contained coefficient of variation function on
  **palmerpenguins**, catches a dynamic-lookup bug, and finds that
  pooling species doubles every trait’s apparent spread while body mass
  (10% to 12% CV) still varies three times as much as flipper length (3%
  to 4%) within each species. The second wraps
  [`mean()`](https://rdrr.io/r/base/mean.html) with `%||%` and `...` on
  **nycflights13** and shows that a 3.1% right tail of two-hour-plus
  delays pushes the ordinary mean late by 10 a.m., whereas the 10%
  trimmed mean stays early until 2 p.m. and the median flight arrives on
  time or early in 17 of 19 hours.
- *Environments* (“environments”). Chapter 7: environment bindings and
  reference semantics with **rlang**, parent chains to `empty_env()`,
  super assignment, delayed and active bindings, recursive ancestor
  search with `where()`, and package namespaces. The first topic
  measures **rlang** and the nine core **tidyverse** packages and finds
  that 61% of their 5,480 bindings live privately inside namespaces (85%
  in **tibble** and 71% in **rlang**). The second topic traces execution
  environments, closures, call stacks with **lobstr**, and explicit
  hashmaps on `planes` and `flights`, showing that hashed environment
  lookups stay flat below 0.05 ms while named list lookups grow linearly
  to more than 100 times slower at 10,000 keys.
- *Conditions* (“conditions”). Chapter 8: Signalling, ignoring, and
  handling errors, warnings, and messages across NYC flight routes, and
  recovering weighed Antarctic penguins with custom classed conditions.
- *Functionals* (“functionals”). Chapter 9: Mapping models across
  airlines and months in New York City flights with
  [`purrr::map()`](https://purrr.tidyverse.org/reference/map.html) and
  `pmap()`, and uncovering volatility drag in compounded wealth with
  `reduce()`, `accumulate()`, predicate functionals, and
  [`vapply()`](https://rdrr.io/r/base/lapply.html).
- *Function Factories* (“function-factories”). Chapter 10: Manufactured
  environments, [`force()`](https://rdrr.io/r/base/force.html), stateful
  counters, **scales** and **ggplot2** graphical factories on
  `diamonds`, and Box-Cox, bootstrap, and Poisson maximum-likelihood
  factories across NYC airport schedules.
- *Function Operators* (“function-operators”). Chapter 11: wrapping
  functions with **purrr**’s `safely()`, `possibly()`, `quietly()`, and
  `transpose()`, caching computations with **memoise**, and writing
  custom operators with [`force()`](https://rdrr.io/r/base/force.html)
  and closure state. The first topic fits delay regressions across all
  105 destinations in `flights` and rescues 26 single-origin routes
  (`46%` over 1,500 miles) to show that schedule padding shaves 1.8
  minutes off on-time arrival delay per 1,000 miles; the second counts
  and benchmarks recursive Fibonacci calls to show cold memoisation
  losing to hashing overhead below `n = 18` before cutting `n = 24` from
  150,049 calls to 25.
- *Base Types* (“base-types”). Chapter 12: distinguishing base objects
  from OO objects with
  [`is.object()`](https://rdrr.io/r/base/is.object.html), **sloop**’s
  `otype()` and `s3_class()`,
  [`typeof()`](https://rdrr.io/r/base/typeof.html) versus
  [`mode()`](https://rdrr.io/r/base/mode.html) across R’s 25 C-level
  base types, and R’s three meanings of `"numeric"`. The first topic
  dissects a linear model fitted to `diamonds` and finds that five
  row-length components hold 99.8% of its 11.2 MB while the 19
  coefficients take 1.64 kB. The second audits
  [`is.double()`](https://rdrr.io/r/base/double.html) versus
  [`is.numeric()`](https://rdrr.io/r/base/numeric.html) on `flights`,
  protects `POSIXct` timestamps from integer coercion, and cuts the
  table’s memory by 33.1%, from 40.7 MB to 27.2 MB.
- *S3* (“s3”). Chapter 13: S3 classes, constructors, validators,
  helpers, generics, inheritance with
  [`NextMethod()`](https://rdrr.io/r/base/UseMethod.html) and
  [`vctrs::vec_restore()`](https://vctrs.r-lib.org/reference/vec_proxy.html),
  and method dispatch across base and tidyverse classes.
- *R6* (“r6”). Chapter 14: building encapsulated, mutable classes with
  **R6**, method chaining with `invisible(self)`, `$initialize()`,
  `$print()`, `$set()`, inheritance with `super$`, `private` fields, and
  `active` bindings, then reference semantics, `$clone(deep = TRUE)`,
  finalizers, and shared default-field bugs. The first topic streams the
  12 months of `flights` through a constant-memory `RunningStats` class
  and finds that June and July storms push the year-to-date arrival
  delay to 9.4 minutes before early September arrivals (-4.0 minutes)
  pull it back near 6 minutes; the second fixes a shared default **R6**
  field and a shallow clone on per-airport monitors to show that all
  three New York City airports run early through noon before afternoon
  delays lift Newark to 9.1 minutes, ahead of LaGuardia (5.8) and JFK
  (5.6).
- *S4* (“s4”). Chapter 15: formal classes, typed slots, prototypes,
  validators and accessor generics with **methods**, plus multiple
  inheritance and multiple dispatch. The first topic validates
  `diamonds` and finds 20 zero-dimension stones, three misplaced decimal
  points above 30 mm, and 77 more stones whose reported depth disagrees
  with $`200 z / (x + y)`$, including diamonds whose `z` slot copied
  `carat`. The second inspects **Matrix**’s `dgCMatrix` and `dgeMatrix`
  classes on aircraft routes (89.5% empty) and across densities, showing
  that sparse storage crosses dense storage at 66.7% non-zero entries
  and grows 50% larger when full.
- *Trade-Offs* (“oo-tradeoffs”). Chapter 16: S3 versus S4 formality,
  validation, and multiple dispatch, and S3 copy-on-modify versus **R6**
  reference semantics, namespacing, threading state, and method
  chaining. The first topic implements flight routes in S3 and S4,
  builds the 4,043-by-104 plane-destination sparse matrix with
  **Matrix** (6.3 times smaller than a dense matrix at 10.6% nonzero),
  and shows that `dgCMatrix` stops saving memory above 66.7% nonzero
  entries; the second implements S3 and **R6** stacks and benchmarks
  1,000 arrival updates across fleet sizes, finding that S3 runs faster
  on small state while **R6** stays flat and wins past roughly 150
  aircraft.
- *Big Picture* (“big-picture”). Chapter 17: Capturing and generating
  code trees across 32 penguin regressions, and fixing environment
  collisions with quosures in NYC flight delays.
- *Expressions* (“expressions”). Chapter 18: abstract syntax trees with
  **lobstr**, constants, symbols, call objects, operator precedence, and
  parsing strings with **rlang**, then recursive
  [`switch()`](https://rdrr.io/r/base/switch.html) walkers over ASTs and
  pairlists. The first topic finds that because `&` binds tighter than
  `|`, omitting parentheses in a `JFK` and `LGA` delay filter selects
  all 111,279 `JFK` flights and spikes to 98% of departures at 11 p.m.
  when `LGA` closes. The second writes recursive AST walkers to detect
  free variables and shows that an 8-step native pipe (`|>`) adds 1 call
  level per step while saving 24 AST nodes and 8 temporary variables
  over intermediate `<-` assignments.
- *Quasiquotation* (“quasiquotation”). Chapter 19: quoting expressions
  and symbols with **rlang** (`expr()`, `enexpr()`, `ensym()`,
  `exprs()`, `enexprs()`), unquoting with `!!`, `!!!`, and `:=`, tidy
  dots with `list2()` and `exec()`, and generating calls and functions
  with `call2()` and `new_function()`. The first topic builds **dplyr**
  and **ggplot2** helpers on `diamonds` to show that Internally Flawless
  stones sell for a quarter of the median price of flawed stones overall
  only because they are cut smaller, rising monotonically with clarity
  inside every carat band. The second generates multi-way array slices
  and degree-1-to-4 polynomial models of price on carat, finding that
  right-censoring at \$18,823 tricks a cubic fit into predicting
  -\$14,410 at 5 carats.
- *Evaluation* (“evaluation”). Chapter 20: Evaluating expressions and
  nested quosures to measure in-flight delay recovery, and using data
  masks and pronouns to uncover Simpson’s paradox in penguin bills.
- *Translating R Code* (“translating-r-code”). Chapter 21: building
  domain-specific languages with first-class environments, lexical
  scoping, S3 escaping, and AST walking in **rlang** and **purrr**,
  alongside SQL translation in **dbplyr**. The first topic builds a
  110-tag HTML DSL with dynamic tag support and finds that repeating
  `class` attributes on every `<td>` cell bloats sparse numeric
  `starwars` columns up to 13.8x over CSV; the second builds a
  four-layer LaTeX math translator, inspects SQL dialect differences,
  and shows that dropping `NULL` arrival delays hides up to 7.1
  percentage points of regional cancellations and flips Endeavor Air and
  Mesa past JetBlue and Frontier.
- *Debugging* (“debugging”). Chapter 22: a four-step scientific
  debugging workflow using call stacks, lazy-evaluation trees with
  **rlang** and **lobstr**, interactive debuggers, condition escalators,
  and automated **testthat** checks. The first topic fixes `2400`
  midnight encodings and overnight wrap-arounds across 328,521 flights,
  showing that dropping negative clock differences makes 11 p.m.
  departures look 3.1 minutes early instead of 14.0 minutes late; the
  second escalates unexpected messages and warnings with
  `options(warn = 2)` on `weather` to show that recycling a 24-hour
  baseline across 165 missing rows fabricates ±7.7 °F waves that hide
  New York City’s ±1.7 °F coastal microclimates.
- *Measuring Performance* (“measuring-performance”). Chapter 23:
  profiling with [`Rprof()`](https://rdrr.io/r/utils/Rprof.html) and
  [`summaryRprof()`](https://rdrr.io/r/utils/summaryRprof.html),
  copy-on-modify memory churn, lazy-evaluation call stacks with
  [`force()`](https://rdrr.io/r/base/force.html), and microbenchmarking
  with **bench**’s `mark()` and `press()`, practiced on `flights`. The
  first topic profiles a three-stage delay pipeline where sines,
  cosines, and z-scores take almost no time while growing a logical
  vector with [`c()`](https://rdrr.io/r/base/c.html) copies memory
  quadratically, reaching 30.7 MB (2,007 times `d > 60`) at 4,000
  flights. The second scales six vector and data-frame operations from
  100 to 336,776 flights, showing $`O(1)`$ column extraction with `[[`
  and `[`, `sum(x) / length(x)` running twice as fast as `mean(x)`, and
  [`dplyr::filter()`](https://dplyr.tidyverse.org/reference/filter.html)
  starting ten times slower than base logical indexing at 100 rows
  before catching it at full dataset scale.
- *Improving Performance* (“improving-performance”). Chapter 24:
  organising safe benchmarks with **bench**, doing as little work as
  possible with tailored functions and explicit types, avoiding
  quadratic copies in loops, and vectorising with C and BLAS matrix
  operations. The first topic strips formula parsing, model frames, and
  R loops out of [`lm()`](https://rdrr.io/r/stats/lm.html) to cut memory
  from 28.2 MB to 12.9 MB and speed up 1,000 bootstrap flight
  regressions nearly 90-fold. The second topic rewrites 1,000 Welch
  two-sample [`t.test()`](https://rdrr.io/r/stats/t.test.html) calls
  into [`rowMeans()`](https://rdrr.io/r/base/colSums.html) and
  [`rowSums()`](https://rdrr.io/r/base/colSums.html) on a 1,000-by-50
  experiment matrix for a roughly 1,000-fold speedup.
- *Rewriting R Code in C++* (“rcpp”). Chapter 25: compiling scalar,
  vector, list, and missing-value-safe C++ functions with **Rcpp**, and
  using iterators, algorithms, and containers from the C++ Standard
  Template Library alongside **bench**. The first topic writes a
  missing-value-safe exponential moving average in C++
  (`NumericVector::is_na()` stops Newark’s single August `NA` from
  poisoning all 3,112 remaining hours) and catches a single-hour sensor
  glitch on May 8, 2013 at 10 p.m. when JFK plunged 44.3°F below its
  24-hour moving average to 13.1°F while Newark and LaGuardia stayed at
  59°F. The second tests `std::accumulate()`, `std::upper_bound()`,
  `std::vector`, and `std::unordered_set` on `flights`, verifies
  identical Gibbs sampler chains in C++, and shows compiled C++ loops
  running over 100 times faster than R loops and roughly 3 times faster
  than vectorised R while allocating a tenth of the memory (`78.2 KB`
  vs. `821 KB` at `n = 10,000`).
