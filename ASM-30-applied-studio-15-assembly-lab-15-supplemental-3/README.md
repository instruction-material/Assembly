# Trace a bounded recursive sum

Complete `recursive_total` in `routine.S`. The input is an unsigned integer from 0 through 32. Return zero at the base case. For a positive input, call the same routine with one less, then add the current frame’s saved input to the result. Preserve it in that frame before the call and restore the stack afterward.

For input 3, entry arguments are 3, 2, 1, and 0. The returns are 0, 1, 3, and 6. Predict the changes in RSP before each recursive call and the first value added on the way back out. Repeat for zero, where there is no recursive call.

From the selected role directory in the Linux x86-64 lab:

```sh
cc -g -Wall -Wextra -Werror -std=c17 main.c routine.S -o lab
./lab
```

The untouched starter builds and reports a mismatch. The reference prints `Recursive sum practice passed.` after all fixtures pass.
