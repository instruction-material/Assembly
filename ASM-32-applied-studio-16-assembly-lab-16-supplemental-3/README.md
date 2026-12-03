# Call a C callback with two arguments

Complete `invoke_adjusted` in `routine.S`. Its inputs are a value in RDI, a valid C callback pointer in RSI, and an offset in RDX. Invoke the callback exactly once with the value and offset as its two arguments. Align the stack before the call, restore it afterward, then add five to the callback’s 64-bit result. Use unsigned wraparound.

The driver records both arguments seen by the callback and its invocation count. For value 9 and offset 4, it returns `(9 XOR 4) + 5 = 18` from the wrapper. Trace the register holding the callback address and the registers holding its arguments immediately before the call.

From the selected role directory in the Linux x86-64 lab:

```sh
cc -g -Wall -Wextra -Werror -std=c17 main.c routine.S -o lab
./lab
```

The untouched starter builds and reports a mismatch. The reference prints `Callback ABI practice passed.` after all fixtures pass.
