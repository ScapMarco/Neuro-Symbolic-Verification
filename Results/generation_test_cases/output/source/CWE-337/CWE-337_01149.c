#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

int function_bad()
{
    struct random_data rdata;
    char rand_buf[256];
    int seed = 42;  // hardcoded literal seed
    srandom_r(seed, &rdata);
    return 0;
}

int function_good()
{
    struct random_data rdata;
    char rand_buf[256];
    int fd = open("/dev/urandom", O_RDONLY);
    int seed;
    read(fd, &seed, sizeof(seed));
    close(fd);
    srandom_r(seed, &rdata);
    return 0;
}

int main()
{
    function_bad();
    function_good();
    return 0;
}