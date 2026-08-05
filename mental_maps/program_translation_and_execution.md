# Program Translation and Execution Mental Map

## Complete High-Level Path

```text
┌─────────────────────────────────────────────────────────────┐
│                     SOURCE PROGRAM                          │
│                                                             │
│                    src/smoke_test.c                         │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                       PREPROCESSOR                           │
│                                                             │
│  Expands headers, macros, and conditional compilation       │
│                                                             │
│                 build/smoke_test.i                          │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                         COMPILER                             │
│                                                             │
│  Parses C, analyzes meaning, performs transformations,       │
│  selects instructions, and emits assembly                   │
│                                                             │
│                 build/smoke_test.s                          │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                         ASSEMBLER                            │
│                                                             │
│  Converts assembly into machine code and creates symbols    │
│  and relocation information                                 │
│                                                             │
│                 build/smoke_test.o                          │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                           LINKER                             │
│                                                             │
│  Resolves symbols, combines object files and libraries,     │
│  and creates an executable                                  │
│                                                             │
│                   build/smoke_test                          │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                 OPERATING SYSTEM / LOADER                    │
│                                                             │
│  Creates the process, maps executable segments and shared   │
│  libraries, prepares the stack, and transfers control       │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    PROCESSOR EXECUTION                       │
│                                                             │
│  CPU fetches, decodes, and executes machine instructions    │
│  using registers, caches, and main memory                    │
└─────────────────────────────┬───────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                    OBSERVABLE PROGRAM                        │
│                                                             │
│  Computer Systems Laboratory                                │
│  Input: 7                                                   │
│  Square: 49                                                 │
└─────────────────────────────────────────────────────────────┘
```

## Important Distinction

```text
Compiler
    translates source-level meaning into lower-level operations

Assembler
    encodes assembly instructions into machine-code bytes

Linker
    resolves references and combines program components

Loader
    places the executable and libraries into a running process

Processor
    executes the resulting machine instructions
```

## Relationship to Compiler and Runtime Engineering

```text
Compiler engineering
    source language
        ↓
    intermediate representations
        ↓
    optimization
        ↓
    machine code and object files

Runtime engineering
    executable loading
        ↓
    process initialization
        ↓
    memory management
        ↓
    library interaction
        ↓
    execution support
```
