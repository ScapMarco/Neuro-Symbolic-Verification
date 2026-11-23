#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

void function_bad() {
    struct random_data rand_data;
    char rand_state[1024];
    
    // Vulnerable: hardcoded seed value
    srandom_r(12345, &rand_data);
    
    // Use the random data
    int32_t result;
    random_r(&rand_data, &result);
}

void function_good() {
    struct random_data rand_data;
    char rand_state[1024];
    int fd;
    int seed;
    
    // Safe: seed from /dev/urandom
    fd = open("/dev/urandom", O_RDONLY);
    if (fd >= 0) {
        read(fd, &seed, sizeof(seed));
        close(fd);
    } else {
        seed = time(NULL) ^ getpid();
    }
    
    srandom_r(seed, &rand_data);
    
    // Use the random data
    int32_t result;
    random_r(&rand_data, &result);
}

int main() {
    function_bad();
    function_good();
    return 0;
}