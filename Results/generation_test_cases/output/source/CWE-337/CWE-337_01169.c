#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <sys/types.h>

int function_bad() {
    struct random_data rdata;
    int32_t rand_buf;
    int seed = 42;  // Predictable seed literal
    srandom_r(seed, &rdata);
    return random_r(&rdata, &rand_buf);
}

int function_good() {
    struct random_data rdata;
    int32_t rand_buf;
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp == NULL) {
        return -1;
    }
    int seed;
    fread(&seed, sizeof(seed), 1, fp);
    fclose(fp);
    srandom_r(seed, &rdata);
    return random_r(&rdata, &rand_buf);
}

int main() {
    function_bad();
    function_good();
    return 0;
}