# Smoke-Test Assembly Observation

## Program

`src/smoke_test.c`

## Purpose

This observation records how a small C program is translated into assembly language.

The program:

* defines a function named `square`;
* calls that function from `main`;
* prints the input and result;
* returns successful status.

## Generated Artifact

The compiler-generated assembly is created with:

```bash
make assembly
```

The generated file is:

```text
build/smoke_test.s
```

It is intentionally stored in the ignored `build/` directory because it is a reproducible compiler artifact.

## Initial Prediction

Before inspection, I expected the assembly to contain:

* a `main` function;
* a separate `square` function because optimization is disabled;
* a function call from `main` to `square`;
* calls associated with formatted output;
* stack and register operations supporting function execution.

## Important Observation

The program was compiled with:

```text
-O0
```

At this optimization level, the compiler prioritizes debuggability and a relatively direct relationship between the source program and generated instructions.

The `square` function therefore remains visible as a separate function rather than being automatically replaced everywhere by its result or inlined into `main`.

## Source-to-Assembly Model

```text
C source
    ↓
compiler parses and analyzes the program
    ↓
compiler selects machine operations
    ↓
compiler assigns registers and stack locations
    ↓
compiler emits x86-64 assembly
```

## Compiler/Runtime Relevance

Compiler engineers work directly on transformations represented by this path:

```text
source language
    ↓
intermediate representation
    ↓
optimization
    ↓
instruction selection
    ↓
register allocation
    ↓
assembly or machine code
```

Runtime engineers must understand the resulting calling convention, stack usage, register usage, and interaction with external library functions.
