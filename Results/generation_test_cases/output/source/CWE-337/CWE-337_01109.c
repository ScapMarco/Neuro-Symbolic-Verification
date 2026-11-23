#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>

void function_bad() {
    srand(12345);
    int r = rand();
    printf("Bad seed result: %d\n", r);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        int seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand(seed);
        int r = rand();
        printf("Good seed result: %d\n", r);
    } else {
        srand(time(NULL));
        int r = rand();
        printf("Fallback seed result: %d\n", r);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}