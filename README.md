# CS 361 — Logic Programming (Prolog) & Functional Programming (SML)

This repository contains the **Prolog** and **Standard ML (SML)** programs from the CS 361 lecture slides, along with test suites and recorded execution outputs demonstrating testing across standard, edge, and failure cases.

## Repository Structure

- `prolog/src/` — Prolog source files adapted from the predicate logic and Prolog slides (facts, rules, recursion, list operations, cut, and sorting).
- `prolog/tests/` — Prolog test queries/runners and captured SWI-Prolog session output (`test_output.txt`).
- `sml/src/` — SML source files adapted from the functional programming and SML slides (functions, recursion, lists, pattern matching, higher-order/curried functions, `Nat` datatype, and binary trees).
- `sml/tests/` — SML test cases and captured SML interpreter output (`test_output.txt`).

## Running the Code & Tests

### Prolog (SWI-Prolog)
Load a source file or run the test suite from the terminal:

```bash
swipl -s prolog/src/likes.pl
swipl -g run_tests -t halt prolog/tests/run_tests.pl
