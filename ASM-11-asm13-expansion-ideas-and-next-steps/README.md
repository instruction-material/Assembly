# Call an external symbol and inspect its relocation

Complete `call_symbol` in `routine.S`. The incoming unsigned 32-bit value is in EDI. Call the separately compiled C function `route_weight` with that value, then add five to the returned EAX. Restore the stack before returning. The result wraps in 32 bits. For inputs 0, 4, and UINT_MAX the expected results are 6, 18, and 3.

From the selected role directory on Linux x86-64:

```sh
cc -Wall -Wextra -Werror -std=c17 -c main.c helper.c routine.S
nm -u routine.o
objdump -r routine.o
cc main.o helper.o routine.o -o lab
./lab
```

The untouched starter builds and fails the first value check. It also lacks an external reference to `route_weight`. After completing the call, find the undefined helper symbol and the corresponding relocation in `routine.o`. Then find the linked call using `objdump -d -Mintel lab`. The completed program prints `Relocation lab passed.`

Record the stack remainder immediately before the call and explain how separate object files produce a resolved call in the linked program. In a walkthrough, pause after assembling the object and predict how the linker will resolve the symbol before inspecting the executable.
