#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>

void function_bad() {
    srandom(12345); // Bad: hardcoded literal seed
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        int seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srandom(seed); // Good: high-entropy seed from /dev/urandom
    } else {
        srandom(time(NULL) ^ getpid()); // Fallback, but not ideal
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}