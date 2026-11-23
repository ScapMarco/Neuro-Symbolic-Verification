#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

static int32_t rand_buf[256];
static struct random_data rand_data;

void function_bad() {
    srandom_r(12345, &rand_data);
    int r = random_r(&rand_data, rand_buf);
    printf("Bad seed result: %d\n", r);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        int seed;
        if (read(fd, &seed, sizeof(seed)) == sizeof(seed)) {
            srandom_r(seed, &rand_data);
            int r = random_r(&rand_data, rand_buf);
            printf("Good seed result: %d\n", r);
        }
        close(fd);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}