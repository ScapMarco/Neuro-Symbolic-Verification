#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>

void function_bad() {
    srandom(12345);
    int rand_val = random();
    printf("Bad seed value: %d\n", rand_val);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        unsigned int seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srandom(seed);
        int rand_val = random();
        printf("Good seed value: %d\n", rand_val);
    } else {
        srandom(time(NULL));
        int rand_val = random();
        printf("Fallback seed value: %d\n", rand_val);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}