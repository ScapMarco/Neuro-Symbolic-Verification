#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

static void function_bad() {
    struct random_data rand_data;
    char rand_state[1024];
    
    // Vulnerable: hardcoded seed value
    srandom_r(12345, &rand_data);
    
    // Use the random number generator
    int32_t rand_num;
    random_r(&rand_data, &rand_num);
}

static void function_good() {
    struct random_data rand_data;
    char rand_state[1024];
    int fd;
    int seed;
    
    // Safe: seed from /dev/urandom
    fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, &seed, sizeof(seed));
        close(fd);
        srandom_r(seed, &rand_data);
    } else {
        // Fallback to time-based seeding if /dev/urandom is not available
        srandom_r(time(NULL), &rand_data);
    }
    
    // Use the random number generator
    int32_t rand_num;
    random_r(&rand_data, &rand_num);
}

int main() {
    function_bad();
    function_good();
    return 0;
}