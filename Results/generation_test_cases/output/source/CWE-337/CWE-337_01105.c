#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

int function_bad()
{
    struct random_data rdata;
    char rand_buf[1024];
    int seed = 12345; // hardcoded literal seed
    srandom_r(seed, &rdata);
    return random_r(&rdata, &rand_buf);
}

int function_good()
{
    struct random_data rdata;
    char rand_buf[1024];
    int fd = open("/dev/urandom", O_RDONLY);
    int seed;
    read(fd, &seed, sizeof(seed));
    close(fd);
    srandom_r(seed, &rdata);
    return random_r(&rdata, &rand_buf);
}

int main()
{
    function_bad();
    function_good();
    return 0;
}