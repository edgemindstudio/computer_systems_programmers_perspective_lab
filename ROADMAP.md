# Computer Systems: A Programmer's Perspective Laboratory Roadmap

This roadmap organizes the study of *Computer Systems: A Programmer's Perspective* by Randal E. Bryant and David R. O'Hallaron into practical systems-engineering milestones.

Progress is measured by demonstrated understanding, implementation, inspection, debugging, and explanation—not only by reading chapters.

## Progress States

Each milestone or topic may have one of these states:

* Not started
* Reading
* Implementing
* Inspecting
* Experimenting
* Reviewing
* Complete
* Revisit later

A topic is complete only when its completion criteria have been satisfied.

---

## Milestone 0 — Laboratory Foundation

**Status:** In progress

### Objective

Establish a clean, reproducible environment for studying programs across source, compiler, assembly, binary, process, memory, and performance layers.

### Deliverables

* [x] Create the repository.
* [x] Initialize Git on the `main` branch.
* [x] Create the repository directory structure.
* [x] Write the repository purpose and learning method in `README.md`.
* [x] Define the study roadmap.
* [x] Add a suitable `.gitignore`.
* [x] Establish a strict C build configuration.
* [x] Add an introductory smoke-test program.
* [x] Compile and run the smoke test.
* [x] Generate and inspect assembly output.
* [x] Generate and inspect an object file.
* [x] Inspect the executable with binary tools.
* [x] Add the first high-level systems mental map.
* [x] Review the repository foundation.
* [ ] Create the initial Git commit.
* [ ] Publish the repository under `edgemindstudio`.

### Completion Criteria

Milestone 0 is complete when:

* the repository builds successfully;
* the smoke-test program runs successfully;
* assembly output can be generated;
* an object file and executable can be inspected;
* generated build artifacts are excluded from Git;
* the learning process is documented;
* the first mental map is stored in the repository;
* the working tree is clean after publication.

No major chapter exercise belongs in this milestone.

---

## Milestone 1 — A Tour of Computer Systems

**Status:** Not started

### Core Questions

* What happens to a C program from source to execution?
* What roles do the preprocessor, compiler, assembler, and linker play?
* What is stored in source, assembly, object, and executable files?
* How does the operating system load and run a program?
* What are the processor, main memory, buses, and I/O devices?
* What is the memory hierarchy?
* Why does abstraction matter in computer systems?

### Planned Outputs

* compilation-system mental map;
* source-to-executable experiment;
* preprocessor output inspection;
* generated assembly inspection;
* object-file inspection;
* executable inspection;
* dynamic-library dependency observation;
* introductory process and memory observation.

### Completion Criteria

I can:

* explain the complete compilation pipeline;
* distinguish source, assembly, object, and executable files;
* identify the roles of the compiler, assembler, linker, loader, and operating system;
* explain why caches and memory hierarchy matter;
* inspect the basic artifacts produced from a C program;
* connect the compilation pipeline to compiler and runtime engineering.

---

## Milestone 2 — Information Representation and Manipulation

**Status:** Not started

### Core Topics

* bytes and bit patterns;
* hexadecimal notation;
* word size;
* byte ordering;
* integer representations;
* signed and unsigned values;
* two's complement;
* integer arithmetic;
* overflow;
* bitwise operations;
* shifts;
* floating-point representation;
* rounding and precision.

### Planned Exercises

* convert between binary, hexadecimal, and decimal;
* inspect byte representations;
* detect machine byte order;
* manipulate bit fields;
* compare signed and unsigned behavior;
* demonstrate integer overflow;
* inspect floating-point bit patterns.

### Planned Experiments

* endianness observation;
* signed-versus-unsigned comparison surprises;
* arithmetic overflow behavior;
* right-shift behavior;
* floating-point rounding;
* precision loss;
* special floating-point values.

### Compiler/Runtime Connection

* constant folding;
* integer promotion;
* machine-type lowering;
* ABI data representation;
* bit manipulation;
* numerical runtime behavior;
* portability and undefined behavior.

---

## Milestone 3 — Machine-Level Representation of Programs

**Status:** Not started

### Core Topics

* x86-64 registers;
* operand forms;
* data movement;
* arithmetic and logical instructions;
* condition codes;
* control flow;
* loops;
* procedures;
* calling conventions;
* stack frames;
* local variables;
* arrays;
* structures;
* unions;
* memory alignment;
* machine-code encoding.

### Planned Exercises

* translate simple C expressions into assembly reasoning;
* identify function arguments and return values;
* trace stack-frame changes;
* inspect loops and conditionals;
* inspect arrays and structures;
* write small assembly routines where appropriate.

### Planned Experiments

* compare `-O0`, `-O1`, `-O2`, and `-O3`;
* inspect register allocation;
* inspect inlining;
* inspect tail calls;
* observe stack-frame omission;
* compare signed and unsigned branches;
* inspect structure layout.

### Compiler/Runtime Connection

* instruction selection;
* register allocation;
* calling conventions;
* stack maps;
* code generation;
* debugging information;
* JIT emission;
* ABI compatibility.

---

## Milestone 4 — Processor Architecture

**Status:** Not started

### Core Topics

* instruction-set architecture;
* sequential processor models;
* instruction fetch;
* decode;
* execute;
* memory access;
* write-back;
* pipelining;
* hazards;
* stalls;
* forwarding;
* branch prediction;
* processor performance.

### Planned Outputs

* instruction-execution mental map;
* processor-stage walkthrough;
* dependency and hazard exercises;
* branch behavior observations;
* instruction timing analysis.

### Compiler/Runtime Connection

* instruction scheduling;
* branch layout;
* dependency chains;
* latency and throughput;
* code-generation tradeoffs;
* performance-aware optimization.

---

## Milestone 5 — Program Optimization

**Status:** Not started

### Core Topics

* optimization blockers;
* procedure calls;
* memory aliasing;
* loop transformations;
* common subexpressions;
* code motion;
* strength reduction;
* loop unrolling;
* parallelism;
* vectorization;
* branch behavior;
* measurement methodology.

### Planned Experiments

* optimization-level comparison;
* function-call overhead;
* aliasing effects;
* loop-unrolling effects;
* branch-prediction effects;
* vectorized versus scalar execution;
* benchmark reliability.

### Compiler/Runtime Connection

* optimization passes;
* alias analysis;
* inlining;
* loop optimization;
* auto-vectorization;
* profile-guided optimization;
* runtime performance engineering.

---

## Milestone 6 — Memory Hierarchy and Locality

**Status:** Not started

### Core Topics

* storage technologies;
* locality;
* cache organization;
* cache lines;
* sets and associativity;
* cache hits and misses;
* replacement;
* write policies;
* spatial locality;
* temporal locality;
* cache-friendly programming.

### Planned Exercises

* analyze address decomposition;
* compute cache set mappings;
* reason about hit and miss behavior;
* compare row-major and column-major access;
* restructure code for locality.

### Planned Experiments

* sequential versus strided memory access;
* row-major versus column-major traversal;
* working-set size changes;
* cache-sensitive matrix operations;
* locality-aware data layouts.

### Compiler/Runtime Connection

* data-layout optimization;
* garbage-collector locality;
* runtime object representation;
* cache-aware code generation;
* prefetching;
* memory-performance profiling.

---

## Milestone 7 — Linking

**Status:** Not started

### Core Topics

* object files;
* ELF format;
* sections;
* symbols;
* symbol resolution;
* static libraries;
* relocation;
* executable linking;
* dynamic linking;
* shared libraries;
* loading;
* position-independent code.

### Planned Exercises

* compile separate translation units;
* inspect symbols;
* create a static library;
* inspect relocations;
* link manually;
* inspect shared-library dependencies;
* intentionally trigger linker errors.

### Planned Experiments

* strong and weak symbol behavior;
* duplicate symbols;
* undefined references;
* static versus dynamic linking;
* symbol visibility;
* relocation inspection;
* position-independent executables.

### Compiler/Runtime Connection

* compiler drivers;
* object generation;
* link-time optimization;
* symbol tables;
* relocation;
* loaders;
* dynamic runtimes;
* plugin systems;
* JIT linking.

---

## Milestone 8 — Exceptional Control Flow

**Status:** Not started

### Core Topics

* exceptions;
* interrupts;
* traps;
* faults;
* aborts;
* processes;
* context switching;
* process creation;
* program execution;
* signals;
* nonlocal jumps.

### Planned Exercises

* inspect process identifiers;
* create child processes;
* execute another program;
* wait for child completion;
* install a signal handler;
* inspect process state.

### Planned Experiments

* process creation and inheritance;
* signal delivery;
* interrupted execution;
* child exit status;
* zombie processes;
* context-switch observation.

### Compiler/Runtime Connection

* exception handling;
* process orchestration;
* crash handling;
* signal interaction;
* runtime fault management;
* debugging and profiling.

---

## Milestone 9 — Virtual Memory

**Status:** Not started

### Core Topics

* virtual address spaces;
* physical memory;
* address translation;
* pages;
* page tables;
* translation lookaside buffers;
* page faults;
* memory mapping;
* protection;
* shared mappings;
* process memory layout.

### Planned Exercises

* inspect `/proc/<pid>/maps`;
* map files and anonymous memory;
* inspect permissions;
* calculate address translations conceptually;
* observe page-aligned behavior.

### Planned Experiments

* private versus shared mappings;
* copy-on-write;
* page-fault behavior;
* memory protection;
* mapped-file visibility;
* address-space randomization observations.

### Compiler/Runtime Connection

* runtime heaps;
* stacks;
* garbage collection;
* JIT code memory;
* loaders;
* memory protection;
* sandboxing;
* large address-space management.

---

## Milestone 10 — Dynamic Memory Allocation

**Status:** Not started

### Core Topics

* heap organization;
* allocator requirements;
* fragmentation;
* free lists;
* splitting;
* coalescing;
* boundary tags;
* implicit lists;
* explicit lists;
* segregated lists;
* allocation policies;
* garbage collection concepts.

### Planned Exercises

* model heap blocks;
* implement allocation metadata;
* split and coalesce blocks;
* build a small allocator;
* test allocation and deallocation patterns.

### Planned Experiments

* internal fragmentation;
* external fragmentation;
* allocation-policy comparisons;
* alignment behavior;
* allocator performance;
* memory errors with sanitizers.

### Compiler/Runtime Connection

* runtime allocators;
* compiler arenas;
* object allocation;
* garbage collection;
* metadata design;
* memory safety;
* allocator performance.

---

## Milestone 11 — System-Level I/O

**Status:** Not started

### Core Topics

* Unix I/O;
* file descriptors;
* files;
* open;
* read;
* write;
* close;
* metadata;
* directory operations;
* robust I/O;
* buffering.

### Planned Exercises

* open and read a file;
* write a file;
* implement robust reading and writing;
* inspect file metadata;
* create a simple file-copy tool.

### Compiler/Runtime Connection

* source-file reading;
* object-file writing;
* diagnostics;
* pipes;
* logs;
* runtime resource I/O.

---

## Milestone 12 — Network Programming

**Status:** Not started

### Core Topics

* client-server model;
* networks;
* IP addresses;
* domain names;
* sockets;
* socket addresses;
* clients;
* servers;
* connection handling;
* robust network I/O.

### Planned Exercises

* inspect addresses;
* build a basic client;
* build a basic server;
* exchange messages;
* handle connection errors.

### Compiler/Runtime Connection

* distributed build systems;
* remote compilation;
* language servers;
* debugger protocols;
* runtime services;
* distributed runtimes.

---

## Milestone 13 — Concurrent Programming

**Status:** Not started

### Core Topics

* process-based concurrency;
* I/O multiplexing;
* thread-based concurrency;
* shared state;
* race conditions;
* synchronization;
* semaphores;
* deadlocks;
* thread safety;
* concurrent servers.

### Planned Exercises

* create and join threads;
* protect shared state;
* implement producer-consumer coordination;
* build a simple concurrent service;
* diagnose race conditions.

### Planned Experiments

* unsynchronized updates;
* mutex behavior;
* semaphore coordination;
* deadlock construction;
* thread-sanitizer observation;
* concurrency performance.

### Compiler/Runtime Connection

* parallel compilation;
* work-stealing runtimes;
* thread pools;
* concurrent garbage collection;
* runtime schedulers;
* synchronization design.

---

## Milestone 14 — Integrated Systems Project

**Status:** Not started

### Objective

Build one meaningful project that integrates several concepts from the book.

### Candidate Projects

* ELF and executable inspector;
* compiler-driver prototype;
* cache-aware data-processing tool;
* process supervisor;
* memory allocator;
* mini shell;
* concurrent server;
* runtime memory inspector.

### Required Engineering Qualities

The project should include:

* documented requirements;
* clear architecture;
* strict compilation;
* tests;
* binary and assembly inspection;
* debugger evidence;
* performance observations;
* careful error handling;
* compiler/runtime relevance analysis.

---

## Final Book Retrospective

**Status:** Not started

At the end of the book, document:

* what I can now explain;
* what I can now inspect;
* what I can now implement;
* what I can now debug;
* which assumptions were corrected;
* which topics require deeper study;
* how the material improved my compiler/runtime preparation;
* what project or book should follow;
* a complete computer-systems mental map drawn from memory.

---

## Standard Topic Workflow

Every important topic should follow this sequence:

1. Identify the problem.
2. Place the topic in the complete system.
3. Read the relevant material.
4. Explain the concept in my own words.
5. State a prediction.
6. Write pseudocode or solve a small reasoning problem.
7. Implement or modify a program.
8. Compile with strict warnings.
9. Generate relevant intermediate artifacts.
10. Inspect assembly, object files, binaries, memory, or performance as appropriate.
11. Run and observe the program.
12. Explain discrepancies.
13. Add tests where appropriate.
14. Connect the lesson to compiler/runtime engineering.
15. Review before marking the topic complete.
16. Commit the completed learning unit.

---

## Current Next Step

Complete Milestone 0 by adding:

1. `.gitignore`;
2. the initial strict `Makefile`;
3. a small smoke-test program;
4. assembly-generation support;
5. object-file and executable inspection;
6. the first systems mental map;
7. the initial review, commit, and GitHub publication.
