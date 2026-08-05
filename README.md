# Computer Systems: A Programmer's Perspective Laboratory

A structured systems-learning laboratory based on *Computer Systems: A Programmer's Perspective* by Randal E. Bryant and David R. O'Hallaron.

This repository supports my long-term development as a systems engineer, with a primary career direction toward compiler and runtime engineering.

## Purpose

The purpose of this repository is to understand how programs move through and interact with the complete computer system.

The laboratory connects:

* source code;
* compilers;
* assembly language;
* machine instructions;
* object files;
* linking and loading;
* processor architecture;
* memory hierarchies;
* virtual memory;
* operating-system services;
* concurrency;
* networking;
* performance.

The objective is not merely to finish the book. It is to develop the ability to explain, inspect, implement, debug, and optimize programs across multiple system layers.

## Central Mental Model

```text
C source code
    ↓
Preprocessor
    ↓
Compiler
    ↓
Assembly code
    ↓
Assembler
    ↓
Object file
    ↓
Linker
    ↓
Executable
    ↓
Loader and operating system
    ↓
Processor executes machine instructions
    ↓
Memory hierarchy supplies instructions and data
    ↓
Program interacts with files, processes, networks, and devices
```

The book presents computer systems from the programmer's point of view.

The central question is:

> What happens below the source-code level when a program is translated, loaded, executed, and made to interact with the rest of the computer system?

## Career Relevance

This laboratory is directly relevant to compiler and runtime engineering.

### Compiler engineering

The material supports understanding of:

* machine-level data representation;
* assembly language;
* calling conventions;
* stack frames;
* instruction selection;
* registers;
* object-file formats;
* symbol resolution;
* relocation;
* linking;
* executable loading;
* code optimization;
* performance behavior.

### Runtime engineering

The material supports understanding of:

* process address spaces;
* stacks and heaps;
* dynamic memory allocation;
* virtual memory;
* memory mapping;
* caches;
* locality;
* exceptions and signals;
* process control;
* concurrency;
* synchronization;
* network I/O;
* runtime performance.

## Learning Method

Each important topic follows this cycle:

```text
Read
  ↓
Build the high-level mental model
  ↓
Explain the concept in my own words
  ↓
Predict program or machine behavior
  ↓
Write or modify a C program
  ↓
Compile and inspect generated artifacts
  ↓
Run and observe the program
  ↓
Use systems tools to investigate behavior
  ↓
Explain what happened across system layers
  ↓
Connect the lesson to compiler/runtime engineering
```

## Learning Principles

### Understand the complete path

For every program, I should learn to ask:

```text
What did I write?

How did the compiler translate it?

What machine instructions were generated?

What information exists in the object file?

How did the linker produce the executable?

How did the operating system load it?

How did the processor and memory system execute it?

What performance costs resulted?
```

### Prediction before inspection

Before examining assembly, object files, memory, or performance results, I should record what I expect to observe.

The difference between prediction and reality is used to strengthen my mental model.

### First attempt before assistance

Whenever practical, I should personally produce:

1. my initial explanation;
2. my prediction;
3. my pseudocode;
4. my first implementation;
5. my first inspection attempt;
6. my first debugging explanation.

External assistance should support clarification, review, diagnosis, and deeper reasoning rather than replace the learning process.

### Evidence over assumption

Important conclusions should be supported with tools such as:

* `clang`;
* `gcc`;
* `objdump`;
* `readelf`;
* `nm`;
* `size`;
* `file`;
* `ldd`;
* `gdb`;
* `lldb`;
* `strace`;
* `perf`;
* `time`;
* `/proc`;
* sanitizers;
* compiler optimization reports.

## Repository Structure

```text
computer_systems_programmers_perspective_lab/
├── README.md
├── ROADMAP.md
├── Makefile
├── notes/
├── exercises/
├── experiments/
├── labs/
├── projects/
├── mental_maps/
├── observations/
│   ├── assembly/
│   ├── binaries/
│   ├── debugger/
│   ├── memory/
│   └── performance/
├── scripts/
├── src/
└── tests/
```

### `notes/`

Concise explanations written in my own words.

Notes should focus on:

* the problem being solved;
* the system abstraction;
* how the mechanism works;
* where it exists in the computer-system stack;
* tradeoffs and failure cases;
* compiler/runtime relevance.

### `exercises/`

Small programs or problems that practice one concept.

Examples may include:

* bit manipulation;
* integer representation;
* floating-point behavior;
* assembly interpretation;
* stack-frame inspection;
* cache-access patterns;
* process creation;
* synchronization.

### `experiments/`

Focused investigations designed to answer one precise question.

An experiment should include:

* the question;
* the prediction;
* the source code;
* the build command;
* the observation method;
* the result;
* the explanation;
* the compiler/runtime connection.

### `labs/`

Substantial chapter-oriented laboratories inspired by the book's learning goals.

This directory may contain work involving:

* data representation;
* reverse engineering;
* assembly programming;
* buffer safety;
* cache behavior;
* shells;
* allocators;
* concurrency;
* networking.

Only original work, authorized course material, or publicly usable exercises should be stored here.

### `mental_maps/`

Diagrams and high-level representations showing how system components relate.

Examples include:

* compilation system;
* processor and instruction execution;
* memory hierarchy;
* linking and loading;
* process address space;
* virtual memory;
* exceptional control flow;
* concurrency.

### `observations/assembly/`

Generated assembly listings and explanations.

### `observations/binaries/`

Evidence from object-file and executable inspection.

Examples:

* ELF headers;
* sections;
* symbols;
* relocations;
* dynamic dependencies;
* disassembly.

### `observations/debugger/`

Debugger commands, breakpoints, register inspection, stack traces, and conclusions.

### `observations/memory/`

Address-space maps, stack and heap observations, memory-layout findings, and virtual-memory experiments.

### `observations/performance/`

Timing results, cache observations, profiling evidence, and optimization comparisons.

### `projects/`

Larger integrated programs combining several book concepts.

Projects should begin only after the supporting foundations have been studied.

### `scripts/`

Helper scripts for:

* compilation;
* assembly generation;
* binary inspection;
* testing;
* tracing;
* benchmarking;
* cleanup.

### `src/`

Foundational source files that support the laboratory itself.

### `tests/`

Automated verification for exercises, experiments, labs, and projects where appropriate.

## Multi-Level Program Analysis

For important programs, the laboratory should examine several views:

```text
Source view
    What does the C program express?

Compiler view
    How is the program transformed and optimized?

Assembly view
    What instructions and registers are used?

Binary view
    What sections, symbols, and relocations exist?

Process view
    How is the executable represented while running?

Memory view
    Where do code, data, stack, heap, and mappings live?

Processor view
    How are instructions executed?

Performance view
    What costs arise from instructions, branches, memory, and caches?
```

## Topic Completion Criteria

A topic is sufficiently complete when I can:

* explain why the mechanism exists;
* place it within the complete computer system;
* describe how it affects a running program;
* write or modify a small relevant program;
* predict its likely low-level behavior;
* inspect the generated assembly or binary where appropriate;
* observe execution with suitable tools;
* explain at least one common misconception;
* connect the topic to compiler or runtime engineering.

Perfect memorization is not required. Reference material may be consulted for instruction encodings, flags, constants, formats, and APIs.

## Current Milestone

### Milestone 0 — Laboratory Foundation

Status: In progress

The objective of Milestone 0 is to establish:

* the repository structure;
* the learning philosophy;
* a strict build foundation;
* an introductory smoke-test program;
* assembly and binary inspection;
* the first high-level mental map;
* the book roadmap;
* the initial Git commit;
* publication under the `edgemindstudio` GitHub account.

No major chapter implementation belongs in Milestone 0.

## Book

Randal E. Bryant and David R. O'Hallaron, *Computer Systems: A Programmer's Perspective*.

This repository contains original notes, exercises, experiments, observations, and implementations. It does not reproduce copyrighted book text or restricted course materials.
