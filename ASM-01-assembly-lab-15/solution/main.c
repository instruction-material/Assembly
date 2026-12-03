#include <stdint.h>
#include <stdio.h>

void capture_stack(uint64_t *output);

int main(void) {
    const uint64_t expected[] = {8, 24, 0, 32, 8, 8};
    uint64_t output[] = {UINT64_MAX, UINT64_MAX, UINT64_MAX,
                         UINT64_MAX, UINT64_MAX, UINT64_MAX};
    capture_stack(output);
    for (unsigned i = 0; i < sizeof expected / sizeof expected[0]; ++i) {
        if (output[i] != expected[i]) {
            fprintf(stderr, "wrong stack observation in field %u\n", i);
            return 1;
        }
    }
    puts("Stack trace studio passed.");
    return 0;
}
