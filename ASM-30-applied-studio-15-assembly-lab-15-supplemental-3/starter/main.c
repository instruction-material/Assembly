#include <stdint.h>
#include <stdio.h>

uint64_t recursive_total(uint64_t);

int main(void) {
    const uint64_t cases[] = {1, 0, 2, 3, 8, 16, 32};
    for (unsigned i = 0; i < sizeof cases / sizeof cases[0]; ++i) {
        if (recursive_total(cases[i]) != cases[i] * (cases[i] + 1u) / 2u) {
            fprintf(stderr, "incorrect result in case %u\n", i);
            return 1;
        }
    }
    puts("Recursive sum practice passed.");
    return 0;
}
