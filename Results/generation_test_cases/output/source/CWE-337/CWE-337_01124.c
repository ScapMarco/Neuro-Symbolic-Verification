#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

static char buf[256];

void function_bad() {
    struct random_data rdata;
    char randbuf[256];
    int seed = 42;  // Predictable seed
    initstate_r(seed, buf, sizeof(buf), &rdata);
    random_r(&rdata, &seed);
    srandom_r(seed, &rdata);
}

void function_good() {
    struct random_data rdata;
    char randbuf[256];
    int fd = open("/dev/urandom", O_RDONLY);
    int seed;
    read(fd, &seed, sizeof(seed));
    close(fd);
    initstate_r(seed, buf, sizeof(buf), &rdata);
    random_r(&rdata, &seed);
    srandom_r(seed, &rdata);
}

int main() {
    function_bad();
    function_good();
    return 0;
}