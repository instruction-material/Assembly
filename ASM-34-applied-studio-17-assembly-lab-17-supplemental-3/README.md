# Recover a bounded hexadecimal digit score

Reconstruct the supplied course-owned `digit_score` routine in `model.c`. The value in EDI is an unsigned 32-bit word and ESI specifies how many low hexadecimal digits are considered. Keep the supplied Assembly routine unchanged.

Identify the input bound, loop termination, mask, shift, and accumulator update. For 0x2af and count 2, record the first two low digits, the shifted value after each step, and the accumulated result. Predict what happens at count zero and when the input asks for more digits than fit in the 32-bit word. Verify the C routine on the unchanged fixtures.

From the selected role directory in the Linux x86-64 lab:

```sh
cc -g -Wall -Wextra -Werror -std=c17 main.c model.c routine.S -o lab
./lab
```

The untouched starter builds and reports a mismatch. The reference prints `Hexadecimal loop practice passed.` after all fixtures pass.
