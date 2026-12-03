#include <limits.h>
#include <stdio.h>

unsigned assembly_mix(unsigned left, unsigned right);
unsigned mix_words(unsigned left, unsigned right);

int main(void) {
    const unsigned cases[][2] = {{9, 3}, {0, 0}, {0, UINT_MAX},
                                 {UINT_MAX, 0}, {UINT_MAX, UINT_MAX}};
    for (unsigned i = 0; i < sizeof cases / sizeof cases[0]; ++i) {
        const unsigned left = cases[i][0];
        const unsigned right = cases[i][1];
        const unsigned expected = mix_words(left, right);
        const unsigned actual = assembly_mix(left, right);
        if (actual != expected) {
            fprintf(stderr, "left=%u right=%u expected=%u actual=%u\n",
                    left, right, expected, actual);
            return 1;
        }
    }
    puts("Architecture comparison lab passed.");
    return 0;
}
