#include <stdint.h>
#include <stdio.h>

int32_t mixed_total(int8_t, uint16_t);

int main(void) {
    const int32_t cases[][2] = {{-5,300}, {-128,65535}, {127,65535}, {-128,0}, {0,0}};
    for (unsigned i = 0; i < sizeof cases / sizeof cases[0]; ++i) {
        if (mixed_total((int8_t)cases[i][0], (uint16_t)cases[i][1]) != cases[i][0] + cases[i][1]) {
            fprintf(stderr, "incorrect result in case %u\n", i);
            return 1;
        }
    }
    puts("Mixed-width ABI practice passed.");
    return 0;
}
