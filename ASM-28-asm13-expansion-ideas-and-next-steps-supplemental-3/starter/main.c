#include <stdint.h>
#include <stdio.h>

void add_four(const uint32_t *left, const uint32_t *right, uint32_t *output);

int main(void) {
    _Alignas(16) const uint32_t left[5] = {0, 1, UINT32_MAX, 0x80000000u, 10};
    _Alignas(16) const uint32_t right[5] = {0, 5, 1, 0x80000000u, 13};
    _Alignas(16) uint32_t storage[6] = {71, 51, 52, 53, 54, 72};
    add_four(left + 1, right + 1, storage + 1);
    for (unsigned i = 0; i < 4; ++i) {
        const uint32_t expected = left[i + 1] + right[i + 1];
        if (storage[i + 1] != expected) {
            fprintf(stderr, "incorrect result in lane %u\n", i);
            return 1;
        }
    }
    if (storage[0] != 71 || storage[5] != 72) {
        fputs("store changed a neighboring element\n", stderr);
        return 1;
    }
    puts("Packed lane lab passed.");
    return 0;
}
