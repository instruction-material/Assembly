# Trace a saved stack frame through a nested call

Complete `capture_stack` in `routine.S`. RDI points to six writable eight-byte fields. Capture the entry stack pointer in RDX and use it as the reference for the two downward distances. Begin a frame with a saved RBP and a 16-byte local reservation. Save the output pointer in a local slot before calling the supplied child.

| Field | Expected value |
| --- | --- |
| Entry RSP modulo 16 | 8 |
| Bytes down from entry immediately before the nested call | 24 |
| RSP modulo 16 immediately before the nested call | 0 |
| Bytes down from entry inside the child | 32 |
| Child entry RSP modulo 16 | 8 |
| Restored parent RSP modulo 16 just before return | 8 |

Leave the child unchanged. Pass the output pointer and entry RSP to it in RDI and RDX. It deliberately overwrites RDI before returning, so recover the saved pointer from the frame before writing the last field. Restore the frame pointer and stack before returning to C.

From the selected role directory on Linux x86-64, run `cc -g -Wall -Wextra -Werror -std=c17 main.c routine.S -o lab && ./lab`. The untouched starter builds and fails the first field check. The reference prints `Stack trace studio passed.`

Trace the frame at function entry, before the nested call, at the child’s first instruction, and just before the outer return. Predict which adjustment accounts for the eight-byte difference between the call site and child entry before stepping through `call`.
