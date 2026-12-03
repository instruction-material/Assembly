unsigned mix_words(unsigned left, unsigned right) {
    return (left ^ right) + left;
}
