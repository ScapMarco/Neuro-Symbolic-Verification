#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>
#include <stdio.h>

void function_bad() {
    srand48(12345);
}

void function_good() {
    long seed;
    FILE *fp = fopen("/dev/urandom", "rb");
    if (fp != NULL) {
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand48(seed);
    } else {
        srand48(time(NULL));
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}