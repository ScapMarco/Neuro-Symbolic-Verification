#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>

void function_bad() {
    srand(12345);
    int random_value = rand();
    printf("Bad seed value: %d\n", random_value);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        int seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand(seed);
        int random_value = rand();
        printf("Good seed value: %d\n", random_value);
    } else {
        srand(time(NULL));
        int random_value = rand();
        printf("Fallback seed value: %d\n", random_value);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}