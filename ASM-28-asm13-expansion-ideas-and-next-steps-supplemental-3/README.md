# Add four packed 32-bit lanes with SSE2

Complete `add_four` in `routine.S` using SSE2 on Linux x86-64. Three pointers arrive in RDI, RSI, and RDX. Each input points to four readable 32-bit values. The destination has space for four values and is separate from the inputs. The buffers can be unaligned to 16 bytes. Use `movdqu` to load and store the 16-byte blocks, and `paddd` to add corresponding lanes with 32-bit wrapping.

From the selected role directory:

```sh
cc -Wall -Wextra -Werror -std=c17 main.c routine.S -o lab
./lab
```

The starter builds and fails the first lane check. Predict the result of adding `[1, UINT32_MAX, 0x80000000, 10]` to `[5, 1, 0x80000000, 13]`. The result is `[6, 0, 0, 23]`; each lane wraps independently, and the neighboring destination elements must retain 71 and 72. The completed program prints `Packed lane lab passed.` Change one lane and predict which output changes before running the test again.
