#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <time.h>

void function_bad() {
    srand48(12345);
    long int r = lrand48();
    printf("Bad seed result: %ld\n", r);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        long int seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand48(seed);
        long int r = lrand48();
        printf("Good seed result: %ld\n", r);
    } else {
        srand48(54321);
        long int r = lrand48();
        printf("Fallback good seed result: %ld\n", r);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}