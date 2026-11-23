#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>

void function_bad() {
    srand48(12345);  // Bad: hardcoded literal seed
    printf("Bad PRNG seeded with literal\n");
}

void function_good() {
    // Good: seed from high-entropy source
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        long seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand48(seed);
        printf("Good PRNG seeded with /dev/urandom\n");
    } else {
        // Fallback to time if /dev/urandom not available
        srand48(time(NULL));
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}