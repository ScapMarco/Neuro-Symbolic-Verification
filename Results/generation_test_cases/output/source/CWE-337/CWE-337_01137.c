#include <stdlib.h>
#include <sys/types.h>
#include <unistd.h>
#include <stdio.h>

void function_bad() {
    srand48(0x12345678);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "rb");
    if (fp) {
        long seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand48(seed);
    } else {
        srand48(0x87654321);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}