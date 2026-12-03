#include <limits.h>
#include <stdio.h>

unsigned classify_activity(unsigned, unsigned);
unsigned model_activity(unsigned, unsigned);

int main(void) {
    for (unsigned count = 0; count <= 24; ++count) {
        for (unsigned flags = 0; flags <= 7; ++flags) {
            if (model_activity(count, flags) != classify_activity(count, flags)) {
                fprintf(stderr, "model differs at count=%u flags=%u\n", count, flags);
                return 1;
            }
        }
    }
    if (model_activity(UINT_MAX, 1u) != 3 ||
        classify_activity(UINT_MAX, 1u) != 3 ||
        model_activity(UINT_MAX, UINT_MAX - 1u) != 0 ||
        classify_activity(UINT_MAX, UINT_MAX - 1u) != 0) {
        fputs("unsigned boundary differs\n", stderr);
        return 1;
    }
    puts("Reverse trace studio passed.");
    return 0;
}
