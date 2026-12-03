#include <limits.h>
#include <stdio.h>

unsigned call_symbol(unsigned value);

int main(void) {
    const unsigned inputs[] = {0, 4, UINT_MAX, UINT_MAX / 3u, 100};
    for (unsigned i = 0; i < sizeof inputs / sizeof inputs[0]; ++i) {
        const unsigned value = inputs[i];
        const unsigned expected = value * 3u + 6u;
        const unsigned actual = call_symbol(value);
        if (actual != expected) {
            fprintf(stderr, "input=%u expected=%u actual=%u\n", value, expected, actual);
            return 1;
        }
    }
    puts("Relocation lab passed.");
    return 0;
}
