# Reconstruct a toy activity classifier

Reconstruct the behavior of the supplied course-owned `classify_activity` function in `model.c`. Keep `routine.S` unchanged. The two unsigned 32-bit inputs are a count in EDI and a set of flags in ESI. The result is an unsigned category code in EAX.

From the selected role directory on Linux x86-64, run:

```sh
cc -g -Wall -Wextra -Werror -std=c17 main.c model.c routine.S -o lab
objdump -d -Mintel --disassemble=classify_activity lab
./lab
```

The untouched model builds and disagrees with the course routine. The reference prints `Reverse trace studio passed.` Locate the first flag check, the comparisons, and all values that can reach the return. Predict test rows at one value below and exactly at each boundary, and explain the role of the unsigned comparison for UINT_MAX. Verify the reconstructed C result against the course routine on all fixtures.

In a walkthrough, make the initial truth table from the instructions before running the comparator. Scope the activity to this supplied toy routine and its documented input values.
