#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <time.h>

void function_bad() {
    srand48(12345); // Bad: hardcoded literal seed
    printf("Random number: %ld\n", lrand48());
}

void function_good() {
    // Good: seed from high-entropy source
    FILE* urandom = fopen("/dev/urandom", "r");
    if (urandom) {
        long seed;
        fread(&seed, sizeof(seed), 1, urandom);
        fclose(urandom);
        srand48(seed);
    } else {
        // Fallback to time if /dev/urandom is not available
        srand48(time(NULL));
    }
    printf("Random number: %ld\n", lrand48());
}

int main() {
    function_bad();
    function_good();
    return 0;
}