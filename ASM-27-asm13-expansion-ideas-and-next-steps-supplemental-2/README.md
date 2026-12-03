# Compare the same C function on x86-64 and ARM64

Complete `assembly_mix` in `routine.S` on the Linux x86-64 course target. It accepts unsigned 32-bit arguments in EDI and ESI and returns `(left XOR right) + left` in EAX, using 32-bit wrapping. Input 9 and 3 gives 19.

Generate two listings from the same freestanding C file with Clang, then build and run the x86-64 implementation:

```sh
clang --target=x86_64-linux-gnu -O2 -S -masm=intel compare.c -o mix-x86-64.s
clang --target=aarch64-linux-gnu -O2 -S compare.c -o mix-arm64.s
cc -Wall -Wextra -Werror -std=c17 main.c compare.c routine.S -o lab
./lab
```

The untouched starter builds and fails the first value check. The completed program prints `Architecture comparison lab passed.` The ARM64 listing is for inspection. Identify inputs W0 and W1, result W0, and the instructions that implement the XOR and add. Compare these roles with EDI, ESI, and EAX. Predict each target’s data flow before opening the listings and record one difference in instruction operands or register reuse.
