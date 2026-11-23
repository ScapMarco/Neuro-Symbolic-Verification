#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <sys/types.h>

int function_bad() {
    struct random_data rand_data;
    char rand_state[1024];
    int seed = 42;  // hardcoded literal seed
    initstate_r(seed, rand_state, sizeof(rand_state), &rand_data);
    srandom_r(seed, &rand_data);
    int result;
    random_r(&rand_data, &result);
    return result;
}

int function_good() {
    struct random_data rand_data;
    char rand_state[1024];
    FILE *fp = fopen("/dev/urandom", "r");
    int seed;
    fread(&seed, sizeof(seed), 1, fp);
    fclose(fp);
    initstate_r(seed, rand_state, sizeof(rand_state), &rand_data);
    srandom_r(seed, &rand_data);
    int result;
    random_r(&rand_data, &result);
    return result;
}

int main() {
    function_bad();
    function_good();
    return 0;
}