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
    FILE* frand = fopen("/dev/urandom", "r");
    if (frand) {
        long int seed;
        fread(&seed, sizeof(seed), 1, frand);
        fclose(frand);
        srand48(seed);
    } else {
        srand48(time(NULL) ^ getpid()); 
    }
    long int r = lrand48();
    printf("Good seed result: %ld\n", r);
}

int main() {
    function_bad();
    function_good();
    return 0;
}