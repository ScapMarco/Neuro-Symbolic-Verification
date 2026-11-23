#include <stdlib.h>
#include <sys/types.h>
#include <unistd.h>
#include <stdio.h>

void function_bad() {
    srand48(0x12345678);
}

void function_good() {
    FILE* urandom = fopen("/dev/urandom", "rb");
    if (urandom) {
        long seed;
        fread(&seed, sizeof(seed), 1, urandom);
        fclose(urandom);
        srand48(seed);
    } else {
        srand48(0x12345678);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}