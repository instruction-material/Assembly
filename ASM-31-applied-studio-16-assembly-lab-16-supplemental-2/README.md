# Mix signed bytes and unsigned words correctly

Complete `mixed_total` in `routine.S`. The C caller provides a signed 8-bit value in DIL and an unsigned 16-bit value in SI. Read the declared width of each input. Widen the signed byte with sign extension and the unsigned word with zero extension. Add the widened values and return a signed 32-bit total in EAX.

For −5 and 300, the result is 295. For −128 and 65535, it is 65407. Explain what the incorrect result would be if you interpreted either argument using the other argument’s signedness. Then apply the same reasoning to the mixed-sign cases in the driver.

From the selected role directory in the Linux x86-64 lab:

```sh
cc -g -Wall -Wextra -Werror -std=c17 main.c routine.S -o lab
./lab
```

The untouched starter builds and reports a mismatch. The reference prints `Mixed-width ABI practice passed.` after all fixtures pass.
