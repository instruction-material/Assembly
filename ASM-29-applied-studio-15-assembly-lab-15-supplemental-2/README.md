# Pass two stack locals to a nested helper

Complete `update_local_pair` in `routine.S`. Reserve two eight-byte fields in the parent frame. Save the incoming operands in order. Pass a pointer to the fields to the supplied child, which adds seven to the second field. After the child returns, XOR the first field with the updated second field, and remove the frame before returning. Use unsigned 64-bit wrapping.

For inputs 5 and 10, the child changes 10 to 17 and the returned XOR is 20. Sketch the addresses of the two fields relative to RSP before the call. Predict which field changes and confirm that the call site has 16-byte alignment.

From the selected role directory in the Linux x86-64 lab:

```sh
cc -g -Wall -Wextra -Werror -std=c17 main.c routine.S -o lab
./lab
```

The untouched starter builds and reports a mismatch. The reference prints `Stack locals practice passed.` after all fixtures pass.
