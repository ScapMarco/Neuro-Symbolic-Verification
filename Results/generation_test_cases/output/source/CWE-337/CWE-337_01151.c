#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <time.h>

void function_bad() {
    srand48(12345);  // Predictable seed
    long int r = lrand48();
    printf("Bad random number: %ld\n", r);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        unsigned long seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand48(seed);
    } else {
        srand48(time(NULL) ^ getpid());  // Fallback, but not ideal
    }
    long int r = lrand48();
    printf("Good random number: %ld\n", r);
}

int main() {
    function_bad();
    function_good();
    return 0;
}