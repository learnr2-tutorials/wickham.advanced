#' Tutorials for Advanced R
#'
#' A collection of interactive tutorials, one per chapter, accompanying
#' *Advanced R* (2nd edition) by Hadley Wickham. Tutorials are built with the
#' learnr2 package: Quarto documents rendered to static web pages. Students do
#' the work in their own `analysis.qmd`, using AI, and submit evidence of each
#' step.
#'
#' @description
#' The wickham.advanced package provides interactive tutorials on R foundations, functional programming, S3/R6/S4 object-oriented programming, tidy evaluation and metaprogramming, debugging, profiling, optimization, and Rcpp.
#'
#' @section Tutorials:
#' \itemize{
#'   \item \strong{Introduction} (introduction): Chapter 1 --- vectorisation, functional programming, metaprogramming, copy-on-modify with lobstr, typeof(), class(), and sloop::otype(), reading source code, scientific hypothesis-testing, minimal reprexes, and dplyr::near()
#'   \item \strong{Names and Values} (names-and-values): Chapter 2 --- bindings, non-syntactic names, copy-on-modify, obj_addr(), ref(), obj_size(), global string pool, ALTREP sequences, modify-in-place, environments, and garbage collection
#'   \item \strong{Vectors} (vectors): Chapter 3 --- atomic vectors, coercion and typed missing values, attributes and matrices, S3 atomic vectors (factors, Date, POSIXct, difftime), lists, data frames versus tibbles, list-columns, and NULL
#'   \item \strong{Subsetting} (subsetting): Chapter 4 --- atomic, list, matrix, and data frame subsetting with [, [[, and $, partial matching, drop = FALSE, purrr::pluck(), subassignment, character lookup tables, match() and order(), rep() count expansion, bootstrap resampling, and Boolean versus set algebra
#'   \item \strong{Control Flow} (control-flow): Chapter 5 --- scalar if, invalid conditions, vectorised ifelse() vs. dplyr::if_else() and case_when(), switch() fall-through, for loops with next and break, seq_along() vs. 1:length(), S3 attribute preservation with [[, while and repeat, and preallocating output containers vs. quadratic c() growth
#'   \item \strong{Functions} (functions): Chapter 6 --- function components (formals(), body(), environment()), primitive functions, first-class functions and do.call(), function composition, lexical scoping, lazy evaluation and promises, \%||\% and ..., invisible() and on.exit(), and prefix, infix, replacement, and special forms
#'   \item \strong{Environments} (environments): Chapter 7 --- rlang::env() and reference semantics, parent chains and empty_env(), super assignment, delayed and active bindings, recursive where(), search path, fn_env() and package namespaces, execution environments, call stacks with lobstr::cst(), dynamic scoping, and constant-time environment hashmaps
#'   \item \strong{Conditions} (conditions): Chapter 8 --- Signalling, ignoring, and handling errors, warnings, and messages across NYC flight routes, and recovering weighed Antarctic penguins with custom classed conditions.
#'   \item \strong{Functionals} (functionals): Chapter 9 --- Mapping models across airlines and months in New York City flights with purrr, and uncovering volatility drag in compounded wealth with reduce(), accumulate(), predicate functionals, and vapply().
#'   \item \strong{Function Factories} (function-factories): Chapter 10 --- Manufactured environments, force(), stateful counters, scales and ggplot2 graphical factories, and Box-Cox, bootstrap, and Poisson MLE statistical factories.
#'   \item \strong{Function Operators} (function-operators): Chapter 11 --- purrr::safely(), possibly(), quietly(), and transpose(), base R's Vectorize(), caching overlapping subproblems with memoise::memoise() and forget(), and stateful custom operators for call counting, progress dots, delays, and rate limiting
#'   \item \strong{Base Types} (base-types): Chapter 12 --- base versus OO objects, is.object(), sloop::otype(), sloop::s3_class(), typeof(), R's 25 base types, mode(), and the three meanings of numeric
#'   \item \strong{S3} (s3): Chapter 13 --- S3 classes, constructors, validators, helpers, generics, inheritance with \code{NextMethod()} and \code{vctrs::vec_restore()}, and method dispatch across base and tidyverse classes.
#'   \item \strong{R6} (r6): Chapter 14 --- R6Class(), $new(), self$, method chaining with invisible(self), $initialize(), $print(), $set(), inheritance with inherit and super$, private fields, active bindings, reference semantics, $clone() and $clone(deep = TRUE), private finalize(), R6 default-field bugs, and R6 versus base reference classes
#'   \item \strong{S4} (s4): Chapter 15 --- setClass() with slots and prototype, new() and helper constructors, setValidity() and validObject(), setGeneric() and setMethod(), show() and replacement accessors, contains and multiple inheritance, multiple dispatch, .Data and setOldClass(), and sparse versus dense matrices in Matrix
#'   \item \strong{Trade-Offs} (oo-tradeoffs): Chapter 16 --- S4 versus S3 formality, slot validation, multiple dispatch, and Matrix sparse representations, and R6 versus S3 namespacing, threading state with zeallot's \%<-\%, method chaining, cloning, and mutable state performance
#'   \item \strong{Big Picture} (big-picture): Chapter 17 --- Capturing and generating code trees with \pkg{rlang} and \pkg{lobstr} across 32 penguin regressions, and evaluating expressions in environments, data masks, and quosures to avoid variable collisions in NYC flight delays.
#'   \item \strong{Expressions} (expressions): Chapter 18 --- abstract syntax trees, constants, symbols, call objects, operator precedence, parsing strings, and recursive AST walkers that detect free variables and measure how native pipes reshape multi-step pipelines.
#'   \item \strong{Quasiquotation} (quasiquotation): Chapter 19 --- quoting with expr(), enexpr(), ensym(), exprs(), and enexprs(), unquoting with !!, !!!, and :=, base R non-quoting, tidy dots with list2(), dots_list(), and exec(), and generating array slices, model formulas, and functions with call2(), purrr, and new_function()
#'   \item \strong{Evaluation} (evaluation): Chapter 20 --- Evaluating expressions and nested quosures to measure in-flight delay recovery, and using data masks and pronouns to uncover Simpson's paradox in penguin bills.
#'   \item \strong{Translating R Code} (translating-r-code): Chapter 21 --- domain-specific languages, S3 HTML escaping, new_function() tag factories, void tags, data-mask evaluation with eval_tidy(), dynamic AST environments, LaTeX math translation, and dbplyr::translate_sql()
#'   \item \strong{Debugging} (debugging): Chapter 22 --- four-step debugging strategy, traceback(), rlang backtraces and lobstr::cst() under lazy evaluation, browser(), recover(), debugonce(), trace(), print debugging and dump.frames(), escalating messages and warnings with withCallingHandlers() and options(warn = 2), vctrs::vec_recycle_common(), and testthat regression tests
#'   \item \strong{Measuring Performance} (measuring-performance): Chapter 23 --- sampling profilers with Rprof() and summaryRprof(), total versus self time, copy-on-modify memory churn and garbage collection, C boundaries, anonymous functions, lazy evaluation and force(), microbenchmarking with bench::mark() and bench::press(), right-skewed timing distributions, unit calibration, and scaling across input sizes
#'   \item \strong{Improving Performance} (improving-performance): Chapter 24 --- organising benchmarks with bench::mark(), checking existing solutions, doing less work (colMeans(), vapply(), factor levels, colClasses, mean.default(), quickdf(), lm.fit(), .lm.fit()), vectorisation (rowSums(), findInterval(), crossprod()), avoiding copies in loops, and the 1,000 two-sample t-test case study
#'   \item \strong{Rewriting R Code in C++} (rcpp): Chapter 25 --- sourceCpp() and Rcpp::export, scalar and NumericVector functions, 0-based indexing, List and .inherits(), scalar and vector missing values (NA_REAL and NumericVector::is_na()), STL iterators, std::accumulate(), std::upper_bound(), std::vector, std::unordered_set, Gibbs sampler and vectorisation case studies
#' }
#'
#' @section Running Tutorials:
#' To run a tutorial, use:
#' \code{learnr2::run_tutorial(name = "tutorial_name", package = "wickham.advanced")}
#'
#' @importFrom learnr2 question
#'
#' @keywords internal
"_PACKAGE"
