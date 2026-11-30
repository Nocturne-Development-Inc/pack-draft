---
name: refactor
description: >-
  Guide refactors that improve code quality without changing behavior. Use when
  restructuring code, reducing duplication, or when the user asks for a refactor.
---

# Refactoring

Changing the code to improve its quality **without** changing its functionality.

Quality includes:

- readability
- testability
- extensibility / flexibility
- reducing repetition and increasing reuse

See [coding-style](../coding-style/SKILL.md) for details on what makes for good code.

Refactoring often goes hand-in-hand with improving a software application, including:

- fixing bugs
- adding features
- improving security
- writing tests and proving functionality
- improving performance
- improving reliability

Strictly speaking though, these are enhancements, not refactoring. In practice, the lines blur between them.

## Principles

See Martin Fowler's seminal book [Refactoring](https://martinfowler.com/books/refactoring.html), and the corpus of software engineering work that followed.

If a refactor is too large, it may warrant a separate ticket. Confer with the human if unsure.