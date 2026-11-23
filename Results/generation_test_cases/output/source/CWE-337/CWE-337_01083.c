#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

void function_bad() {
    struct random_data rdata;
    char rand_buf[256];
    int seed = 12345;  // hardcoded literal seed
    initstate_r(seed, rand_buf, sizeof(rand_buf), &rdata);
    srandom_r(seed, &rdata);
}

void function_good() {
    struct random_data rdata;
    char rand_buf[256];
    int fd = open("/dev/urandom", O_RDONLY);
    int seed;
    read(fd, &seed, sizeof(seed));
    close(fd);
    initstate_r(seed, rand_buf, sizeof(rand_buf), &rdata);
    srandom_r(seed, &rdata);
}

int main() {
    function_bad();
    function_good();
    return 0;
}