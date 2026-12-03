#include <stdint.h>
#include <stdio.h>

uint32_t bucket_tag(uint32_t, uint32_t);
uint32_t model(uint32_t, uint32_t);

int main(void) {
    const uint32_t cases[][2] = {{6,0}, {6,1}, {6,2}, {6,3}, {UINT32_MAX,1}, {UINT32_MAX,2}, {0,UINT32_MAX}};
    for (unsigned i = 0; i < sizeof cases / sizeof cases[0]; ++i) {
        if (model(cases[i][0], cases[i][1]) != bucket_tag(cases[i][0], cases[i][1])) {
            fprintf(stderr, "incorrect result in case %u\n", i);
            return 1;
        }
    }
    puts("Mode dispatch practice passed.");
    return 0;
}
