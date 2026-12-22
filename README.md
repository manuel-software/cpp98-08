# C++98 module 08: Templated containers, iterators, algorithms

The STL: algorithms over containers, iterator ranges, and adapting std::stack. Part of [cpp98](https://mlrcbsousa.github.io/cpp98-00/), a personal learning project of nine modules of small C++98 programs.

- Docs for this module: https://mlrcbsousa.github.io/cpp98-00/module-08/
- Runner (source and recorded runs in the browser): https://mlrcbsousa.github.io/cpp98-00/demo/#08

## Exercises

| Folder | Exercise | What it does |
| --- | --- | --- |
| [`ex00`](ex00/) | easyfind | Finds the first occurrence of an int in any container of ints with std::find, and throws when it is missing. |
| [`ex01`](ex01/) | Span | Stores up to N ints and reports the shortest and longest span between them, adding a whole iterator range at once. |
| [`ex02`](ex02/) | MutantStack | A std::stack that is iterable, by exposing the iterators of its underlying container. |

## Build and test

```bash
make            # builds every exercise in its folder (or: make -C ex00)
make test       # recorded runs, built with AddressSanitizer, LeakSanitizer and UBSan
make help       # all targets
```

Each exercise compiles with `-Wall -Wextra -Werror -std=c++98` and no external libraries. `tests/run.sh` builds each one with sanitizers and compares its output, error output, exit code and written files with the cases in `tests/cases/`; see [testing](https://mlrcbsousa.github.io/cpp98-00/testing/). CI runs it with g++ and clang++.

## AI usage

An AI assistant helped write the docs, the test harness and recorded cases, and the browser runner; the exercise code is my own.
