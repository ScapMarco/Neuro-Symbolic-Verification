#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>

void function_bad() {
    srandom(12345);
    int r = random();
    printf("Bad seed result: %d\n", r);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        unsigned int seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srandom(seed);
        int r = random();
        printf("Good seed result: %d\n", r);
    } else {
        srandom(time(NULL) ^ getpid());
        int r = random();
        printf("Fallback good seed result: %d\n", r);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}