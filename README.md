# ed-to-grep

A minimal reimplementation of `grep`, based on Brian Kernighan’s classic **ed-to-grep** assignment (Princeton CS 333). The goal is to practice working with legacy C code and regular expressions, while using modern version control instead of keeping multiple file copies.

---

## Features
- Reads from stdin or one/more files
- Prints matching lines (with `filename:` prefixes for multiple files)
- Exit codes:
  - `0` → matches found
  - `1` → no matches
  - `2` → errors

---

## Usage
Compile:
```bash
gcc -std=c99 -Wall -o grep ed.c
```

## Run

```bash
./grep pattern file1 file2 ...
echo "foo" | ./grep foo   # stdin example
```

## Tests

Run the test suite:

```bash
./test_grep.c
```

## Notes

* Regex support matches the original ed subset.
* This project is for learning, inspired by Kernighan’s assignment
* Git replaces the “make copies + undo” workflow from the original instructions.