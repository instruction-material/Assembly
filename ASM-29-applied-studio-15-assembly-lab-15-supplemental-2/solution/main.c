#include <stdint.h>
#include <stdio.h>

uint64_t update_local_pair(uint64_t, uint64_t);

int main(void) {
    const uint64_t cases[][2] = {{5,10}, {0,0}, {UINT64_MAX, UINT64_MAX}, {14, UINT64_MAX - 4u}};
    for (unsigned i = 0; i < sizeof cases / sizeof cases[0]; ++i) {
        if (update_local_pair(cases[i][0], cases[i][1]) != (cases[i][0] ^ (cases[i][1] + 7u))) {
            fprintf(stderr, "incorrect result in case %u\n", i);
            return 1;
        }
    }
    puts("Stack locals practice passed.");
    return 0;
}
