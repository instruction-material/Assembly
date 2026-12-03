# Course Source Manifest

Canonical source repository: `Assembly`

## Mapped Catalog Courses

- `assembly`: Assembly

## Verification Gate

- Run `./verify-course-source.sh` from this repository root before treating the source pack as ready.
- The verification gate checks for this manifest, the source backlog ledger, source-like files, removed Replit metadata, and any repo-specific readiness files.
- Project-specific unit tests or build commands should still be run inside individual project folders when a project includes its own test harness.

## Active Catalog Targets

| Folder |
| --- |
| `ASM-01-asm0-setup-and-tooling-supplemental-2` |
| `ASM-01-assembly-lab-15` |
| `ASM-02-asm0-setup-and-tooling-supplemental-3` |
| `ASM-02-assembly-lab-16` |
| `ASM-03-assembly-lab-17` |
| `ASM-03-unit-1-machine-model-and-toolchain-supplemental-2` |
| `ASM-04-asm0-setup-and-tooling` |
| `ASM-04-unit-1-machine-model-and-toolchain-supplemental-3` |
| `ASM-05-unit-1-machine-model-and-toolchain` |
| `ASM-05-unit-2-registers-and-data-movement-supplemental-2` |
| `ASM-06-unit-2-registers-and-data-movement-supplemental-3` |
| `ASM-06-unit-3-arithmetic-and-logic` |
| `ASM-07-unit-3-arithmetic-and-logic-supplemental-2` |
| `ASM-07-unit-5-the-stack-and-function-calls` |
| `ASM-08-unit-3-arithmetic-and-logic-supplemental-3` |
| `ASM-08-unit-9-reading-compiler-output` |
| `ASM-09-unit-10-debugging-at-instruction-level` |
| `ASM-09-unit-4-branching-and-loops-supplemental-2` |
| `ASM-10-unit-11-performance-and-code-shape` |
| `ASM-10-unit-4-branching-and-loops-supplemental-3` |
| `ASM-11-asm13-expansion-ideas-and-next-steps` |
| `ASM-11-unit-5-the-stack-and-function-calls-supplemental-2` |
| `ASM-12-unit-5-the-stack-and-function-calls-supplemental-3` |
| `ASM-13-unit-6-calling-conventions-and-abi-supplemental-2` |
| `ASM-14-unit-6-calling-conventions-and-abi-supplemental-3` |
| `ASM-15-unit-7-memory-addressing-and-data-structures-supplemental-2` |
| `ASM-16-unit-7-memory-addressing-and-data-structures-supplemental-3` |
| `ASM-17-unit-8-system-calls-and-runtime-interaction-supplemental-2` |
| `ASM-18-unit-8-system-calls-and-runtime-interaction-supplemental-3` |
| `ASM-19-unit-9-reading-compiler-output-supplemental-2` |
| `ASM-20-unit-9-reading-compiler-output-supplemental-3` |
| `ASM-25-unit-12-security-and-reliability-visibility-supplemental-2` |
| `ASM-26-unit-12-security-and-reliability-visibility-supplemental-3` |
| `ASM-27-asm13-expansion-ideas-and-next-steps-supplemental-2` |
| `ASM-28-asm13-expansion-ideas-and-next-steps-supplemental-3` |
| `ASM-29-applied-studio-15-assembly-lab-15-supplemental-2` |
| `ASM-30-applied-studio-15-assembly-lab-15-supplemental-3` |
| `ASM-31-applied-studio-16-assembly-lab-16-supplemental-2` |
| `ASM-32-applied-studio-16-assembly-lab-16-supplemental-3` |
| `ASM-33-applied-studio-17-assembly-lab-17-supplemental-2` |
| `ASM-34-applied-studio-17-assembly-lab-17-supplemental-3` |
| `ASM1-Integer-Calculator` |
| `ASM2-Array-Sum-and-Search` |
| `ASM3-String-Length-and-Copy` |
| `ASM4-Call-C-Helper-from-Assembly` |
| `ASM5-Tiny-Command-Line-Parser` |
| `ASM6-Reverse-Engineering-Toy-Program` |

## Source Inventory

- Top-level folders: 51
- Active linked folders: 51
- Ledgered inactive/support folders: 0
- Source-like files: 369

## Unit 6 optional source contracts

The two mapped Unit 6 supplemental folders have distinct argument-register and stack-argument investigations. Run test/verify_abi_optional.py with each compiler; require actual native call mappings, helper results, argument-seven slot evidence, preserved registers and rejected regressions before site integration.

## Unit 7 optional memory contracts

The two mapped Unit 7 supplemental folders separate pointer-table record lookup from bounded overlap copying. Require both compiler jobs, independent value checks and actual owned-memory debugger observations before site integration.

## Historical source folders

These folders preserve earlier links. The current lessons use the replacement projects shown here.

| Historical folder | Current project |
| --- | --- |
| `ASM-21-unit-10-debugging-at-instruction-level-supplemental-2` | `ASM-09-unit-10-debugging-at-instruction-level` |
| `ASM-22-unit-10-debugging-at-instruction-level-supplemental-3` | `ASM-09-unit-10-debugging-at-instruction-level` |
| `ASM-23-unit-11-performance-and-code-shape-supplemental-2` | `ASM-10-unit-11-performance-and-code-shape` |
| `ASM-24-unit-11-performance-and-code-shape-supplemental-3` | `ASM-10-unit-11-performance-and-code-shape` |
