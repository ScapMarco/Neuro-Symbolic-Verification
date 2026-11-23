#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <time.h>

void function_bad() {
    srand(12345);
    int random_num = rand();
    printf("Bad seed random number: %d\n", random_num);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        int seed;
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
        srand(seed);
        int random_num = rand();
        printf("Good seed random number: %d\n", random_num);
    } else {
        srand(time(NULL));
        int random_num = rand();
        printf("Fallback seed random number: %d\n", random_num);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}