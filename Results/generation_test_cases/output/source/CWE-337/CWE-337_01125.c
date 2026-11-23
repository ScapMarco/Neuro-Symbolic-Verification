#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>
#include <stdio.h>

void function_bad() {
    srand48(12345);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        long seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand48(seed);
    } else {
        srand48(time(NULL) ^ getpid());
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}