---
name: coding-style
description: >-
  Shared coding style for expressiveness, single responsibility, and design
  boundaries. Use when writing or reviewing code. For language conventions,
  read the matching file in references/. Repo-specific layout, tooling, and
  local exceptions stay in that repo's own skill.
---

# Coding style

Follow these guidelines. If the code you are changing does not, say so, and consider whether to rework it now or later.

Leave the code better than you found it. The exception is a conscious decision to take on, or keep a bit of strategic tech debt. Say what that debt is and why it stays.

Part of that is unifying behavior. If two code workflows are really the same thing, they belong in one shared service. Do not repeat them. Do not abstract things that only look similar, and do not invent a shared service for a single caller.

If this repo has its own skill for layout, tooling, logging, models, or a local exception, follow that skill for those details. This skill is the shared craft.

## Design rules

Follow the usual design practices: SOLID, encapsulation, loose coupling, and no hidden side effects.

The only time to break one is when there is no way around it, and keeping it would create far more complexity, mess, and risk. If that happens, call it out.

## Comments

Comments should almost never be used. If you need one to explain something, first ask whether the code can be made more expressive.

A comment is only for the rare case of a non-obvious decision or constraint that the code cannot say. Do not narrate what the code already says.

Exported functions, classes, and other public APIs are the exception: write TSDoc or JSDoc there when the name and signature do not carry the full story (see [references/typescript.md](references/typescript.md)).

## Readability

Readability is single responsibility and expressiveness.

A function, type, or module does one thing. Names, types, and structure say what that thing is. If a name needs a comment, rename it.

- One idea per line. A clear few lines beat a nested one-liner.
- Use names that carry meaning, not bare action verbs. A name like `_check()` or `_look()` says what the code does but not what it is for. Prefer a name that says what is being decided or produced, such as `_is_customer_eligible_for_refund()` or `_find_overdue_invoices()`.
- When a value changes meaning, give it a new name.
- Branch on the decision, not on the mechanism that happens to implement it today.
- Name a magic number and its unit once. Compare against the enum or constant, not a bare string copied at each call site.
- Return early instead of nesting.
- Delete dead code. Do not comment it out.
- Fix the lint finding. Silencing it needs a short comment that says why.
- Function and variable names should convey as much meaning and intent as possible while not being too long or complicated to read.
- Always avoid abbreviations unless they are developer-specific abbreviations that are widely considered common knowledge among software developers (ex: "HTTP").
- Avoid "If" in function names. Name a function after what it does, not after the condition it checks.

### File focus, readability, and size

- Files whose code is focused on a single purpose are best.
  - This tends to mean that smaller files are better, as they are by nature more focused.
- All other guidelines for good code (like single responsibility, decoupling, etc.) are the primary way to keep code and files focused.
- Smaller files are more readable.
  - Rule of thumb: all of the important concepts of a block of code should be visible on a screen at once.
    - Humans read and interpret code better when they can see code without scrolling and with less vertical eye movement.
    - This tends to mean 40-80 lines of code.

## Language

When the language matters, read the matching reference:

- Terraform: [references/terraform.md](references/terraform.md)
- TypeScript: [references/typescript.md](references/typescript.md)

## Pre-existing code

When writing new code, or editing pre-existing code, apply these coding style principles.

With respect to other pre-existing code, we want two things that are in tension with each other:

1. We want all our code to be clean and meeting our current coding standards.
   - This implies that we should be cleaning up pre-existing code as we go.
2. We want our code changes to be small, focused, and quick.
   - This implies that we should leave pre-existing code that we're not otherwise changing alone.

This means we need to be intentional about when we refactor pre-existing code.

When you identify code that has problems (including violations of our coding style), alert the human in charge of the project.
Propose improvements and communicate how much code would need to change.
The human will evaluate and decide how much to take on.

For refactors, see the [refactor](../refactor/SKILL.md) skill. If a refactor is too large, it may warrant a separate ticket. Confer with the human if unsure.
