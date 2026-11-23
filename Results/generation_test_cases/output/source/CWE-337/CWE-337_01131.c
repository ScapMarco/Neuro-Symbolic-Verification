#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <sys/types.h>

int function_bad() {
    struct random_data rand_data;
    char rand_state[1024];
    int seed = 12345;  // hardcoded literal seed - vulnerable to predictability
    initstate_r(seed, rand_state, sizeof(rand_state), &rand_data);
    srandom_r(seed, &rand_data);
    int result;
    return random_r(&rand_data, &result) == 0 ? result : 0;
}

int function_good() {
    struct random_data rand_data;
    char rand_state[1024];
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp == NULL) return 1;
    int seed;
    fread(&seed, sizeof(seed), 1, fp);
    fclose(fp);
    initstate_r(seed, rand_state, sizeof(rand_state), &rand_data);
    srandom_r(seed, &rand_data);
    int result;
    return random_r(&rand_data, &result) == 0 ? result : 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}