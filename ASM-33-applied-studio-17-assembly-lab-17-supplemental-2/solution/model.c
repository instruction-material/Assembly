#include <stdint.h>

uint32_t model(uint32_t value, uint32_t mode) {
    if (mode == 1) return value >> 1;
    if (mode == 2) return value & 7u;
    return value ^ 3u;
}
