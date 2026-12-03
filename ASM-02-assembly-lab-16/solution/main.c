#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <limits.h>

struct pair_report { int64_t sum; int64_t difference; };
_Static_assert(offsetof(struct pair_report, sum) == 0, "sum offset");
_Static_assert(offsetof(struct pair_report, difference) == 8, "difference offset");
_Static_assert(sizeof(struct pair_report) == 16, "report size");

void summarize_pair(int32_t, int32_t, struct pair_report *);

int main(void) {
    const int32_t inputs[][2] = {{-10, 7}, {0, 0}, {12, -15},
                                {INT32_MAX, INT32_MIN}, {INT32_MIN, INT32_MAX}};
    for (unsigned i = 0; i < sizeof inputs / sizeof inputs[0]; ++i) {
        const int32_t left = inputs[i][0], right = inputs[i][1];
        struct pair_report report = {INT64_MAX, INT64_MAX};
        summarize_pair(left, right, &report);
        if (report.sum != (int64_t)left + right ||
            report.difference != (int64_t)left - right) {
            fprintf(stderr, "incorrect output fields in case %u\n", i);
            return 1;
        }
    }
    puts("ABI integration studio passed.");
    return 0;
}
