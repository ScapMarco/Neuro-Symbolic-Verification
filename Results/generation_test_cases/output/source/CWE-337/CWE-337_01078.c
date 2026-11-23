#include <stdlib.h>
#include <sys/types.h>
#include <unistd.h>
#include <stdio.h>

void function_bad() {
    srand48(12345); // Bad: hardcoded seed
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        long seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand48(seed);
    } else {
        srand48(12345); // Fallback, but not ideal
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}