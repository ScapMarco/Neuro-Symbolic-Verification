#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

int function_bad() {
    struct random_data rand_data;
    char rand_state[1024];
    int result;
    
    initstate_r(12345, rand_state, sizeof(rand_state), &rand_data);
    srandom_r(12345, &rand_data);
    
    random_r(&rand_data, &result);
    return result;
}

int function_good() {
    struct random_data rand_data;
    char rand_state[1024];
    int fd;
    unsigned int seed;
    int result;
    
    fd = open("/dev/urandom", O_RDONLY);
    if (fd < 0) {
        return -1;
    }
    
    if (read(fd, &seed, sizeof(seed)) != sizeof(seed)) {
        close(fd);
        return -1;
    }
    close(fd);
    
    initstate_r(seed, rand_state, sizeof(rand_state), &rand_data);
    srandom_r(seed, &rand_data);
    
    random_r(&rand_data, &result);
    return result;
}

int main() {
    function_bad();
    function_good();
    return 0;
}