#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <sys/types.h>

int function_bad()
{
    struct random_data rdata;
    char randbuf[100];
    int seed = 42; // hardcoded literal seed
    srandom_r(seed, &rdata);
    return 0;
}

int function_good()
{
    struct random_data rdata;
    char randbuf[100];
    FILE *fp = fopen("/dev/urandom", "r");
    int seed;
    if (fp != NULL) {
        fread(&seed, sizeof(seed), 1, fp);
        fclose(fp);
    } else {
        seed = time(NULL) ^ getpid();
    }
    srandom_r(seed, &rdata);
    return 0;
}

int main()
{
    function_bad();
    function_good();
    return 0;
}