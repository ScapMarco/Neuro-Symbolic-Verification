#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad()
{
    struct random_data rdata;
    char randbuf[256];
    int seed = 12345;  // hardcoded literal seed
    initstate_r(seed, randbuf, sizeof(randbuf), &rdata);
    srandom_r(seed, &rdata);
}

void function_good()
{
    struct random_data rdata;
    char randbuf[256];
    FILE *fp = fopen("/dev/urandom", "r");
    int seed;
    if (fp != NULL) {
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
    } else {
        seed = time(NULL) ^ getpid();
    }
    initstate_r(seed, randbuf, sizeof(randbuf), &rdata);
    srandom_r(seed, &rdata);
}

int main()
{
    function_bad();
    function_good();
    return 0;
}