#include <stdint.h>

uint32_t model(uint32_t value, uint32_t count) {
    if (count > 8u) count = 8;
    uint32_t total = 0;
    for (uint32_t i = 0; i < count; ++i) {
        total += value & 15u;
        value >>= 4;
    }
    return total;
}
