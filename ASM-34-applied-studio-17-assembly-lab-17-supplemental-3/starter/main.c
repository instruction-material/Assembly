#include <stdint.h>
#include <stdio.h>

uint32_t digit_score(uint32_t, uint32_t);
uint32_t model(uint32_t, uint32_t);

int main(void) {
    const uint32_t cases[][2] = {{0x2af,2}, {0x2af,3}, {0,8}, {UINT32_MAX,0}, {UINT32_MAX,8}, {UINT32_MAX,12}, {0x80000000u,UINT32_MAX}};
    for (unsigned i = 0; i < sizeof cases / sizeof cases[0]; ++i) {
        if (model(cases[i][0], cases[i][1]) != digit_score(cases[i][0], cases[i][1])) {
            fprintf(stderr, "incorrect result in case %u\n", i);
            return 1;
        }
    }
    puts("Hexadecimal loop practice passed.");
    return 0;
}
