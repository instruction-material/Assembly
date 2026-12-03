#include <stdint.h>
#include <stdio.h>

typedef uint64_t (*operation)(uint64_t, uint64_t);
uint64_t invoke_adjusted(uint64_t, operation, uint64_t);

static uint64_t call_count, actual_value, actual_offset;

static uint64_t record_xor(uint64_t value, uint64_t offset) {
    ++call_count;
    actual_value = value;
    actual_offset = offset;
    return value ^ offset;
}

int main(void) {
    const uint64_t cases[][2] = {{9,4}, {3,3}, {UINT64_MAX,0}, {0,UINT64_MAX}};
    for (unsigned i = 0; i < sizeof cases / sizeof cases[0]; ++i) {
        const uint64_t value = cases[i][0], offset = cases[i][1];
        call_count = 0;
        if (invoke_adjusted(value, record_xor, offset) != (value ^ offset) + 5u ||
            call_count != 1 || actual_value != value || actual_offset != offset) {
            fprintf(stderr, "callback contract differs in case %u\n", i);
            return 1;
        }
    }
    puts("Callback ABI practice passed.");
    return 0;
}
