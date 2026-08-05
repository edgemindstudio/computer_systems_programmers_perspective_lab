# Smoke-Test Binary Observation

## Program

`src/smoke_test.c`

## Generated Artifacts

```text
build/smoke_test.o
build/smoke_test
```

The object file is generated with:

```bash
make object
```

The executable is generated with:

```bash
make
```

## Object-File Symbols

The command:

```bash
nm -n build/smoke_test.o
```

showed symbols including:

```text
U printf
T main
t square
```

## Symbol Interpretation

### `U printf`

`printf` is undefined in the object file.

This does not mean the program is incorrect. It means the compiler and assembler generated a reference to `printf`, but the symbol must be resolved later during linking.

### `T main`

`main` is defined in the object file's text section and is globally visible.

### `t square`

`square` is defined in the text section but has local visibility because it was declared with `static`.

## Executable Format

The executable was identified as:

* ELF64;
* x86-64;
* little-endian;
* dynamically linked;
* position-independent;
* built with debugging information;
* not stripped.

## ELF Mental Model

```text
Object file
    ├── machine instructions
    ├── data
    ├── symbols
    ├── relocation information
    └── debugging information

Linker
    ↓ resolves references and combines objects/libraries

Executable
    ├── loadable segments
    ├── entry point
    ├── dynamic-linking information
    └── runtime metadata
```

## Size Observation

The `size` command reported separate measurements for:

* text;
* initialized data;
* uninitialized data;
* total size.

These categories help distinguish executable instructions from program data.

## Compiler/Runtime Relevance

Compiler toolchains create object files containing code, symbols, and relocation information.

Linkers combine those artifacts into executables or libraries.

Runtime loaders then map executable segments and shared libraries into a process address space before transferring control to the program.
