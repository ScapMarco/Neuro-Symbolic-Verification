#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad() {
    struct random_data rdata;
    char randbuf[100];
    int seed = 42;  // hardcoded literal seed - vulnerable to predictability
    srandom_r(seed, &rdata);
    random_r(&rdata, &seed);
}

void function_good() {
    struct random_data rdata;
    char randbuf[100];
    int seed;
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
    } else {
        seed = time(NULL) ^ getpid();
    }
    srandom_r(seed, &rdata);
    random_r(&rdata, &seed);
}

int main() {
    function_bad();
    function_good();
    return 0;
}