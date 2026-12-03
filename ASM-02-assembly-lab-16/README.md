# Write a two-field C result from Assembly

Complete `summarize_pair` in `routine.S`. Its C prototype is `void summarize_pair(int32_t left, int32_t right, struct pair_report *report);`. The values arrive in EDI and ESI. RDX holds a pointer to a caller-owned structure. Sign-extend both values to 64 bits before computing the sum and the signed difference `left - right`.

Write the two 64-bit results at offsets 0 and 8. The C driver checks the layout before running. Use the full pointer and keep the two fields in order. For `(-10, 7)` expect `(-3, -17)`. For `(INT32_MAX, INT32_MIN)` expect `(-1, 4294967295)`.

From the selected role directory on Linux x86-64, run `cc -g -Wall -Wextra -Werror -std=c17 main.c routine.S -o lab && ./lab`. The untouched starter builds but leaves the output fields unwritten. The reference prints `ABI integration studio passed.`

Draw the incoming arguments and the two output fields. Predict the bytes written by each instruction, then compare the driver’s results. Add a changed pair with both inputs negative and explain which fields would be wrong if the inputs were zero-extended.
