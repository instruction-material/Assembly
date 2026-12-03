# Map a toy mode dispatch to C

Reconstruct the supplied course-owned `bucket_tag` function in `model.c`. The two 32-bit unsigned inputs are a value in EDI and a mode in ESI. Keep `routine.S` unchanged.

Draw a row for each equality branch and one for the fall-through path. Trace the returned EAX for the same value with modes 0, 1, 2, and 3. Check how the logical shift treats the high bit. Compare your predictions with the supplied fixtures, then choose a different input that distinguishes the shift and mask paths.

From the selected role directory in the Linux x86-64 lab:

```sh
cc -g -Wall -Wextra -Werror -std=c17 main.c model.c routine.S -o lab
./lab
```

The untouched starter builds and reports a mismatch. The reference prints `Mode dispatch practice passed.` after all fixtures pass.
