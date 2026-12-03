unsigned model_activity(unsigned count, unsigned flags) {
    if ((flags & 1u) == 0) return 0;
    if (count < 6u) return 1;
    if (count < 20u) return 2;
    return 3;
}
