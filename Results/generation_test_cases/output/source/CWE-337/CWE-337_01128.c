#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

void function_bad() {
    struct random_data rand_data;
    char rand_state[128];
    
    rand_data.state = (int32_t *)rand_state;
    rand_data.fptr = NULL;
    rand_data.rptr = NULL;
    rand_data.rand_type = 3;
    rand_data.rand_deg = 31;
    rand_data.rand_sep = 3;
    rand_data.end_ptr = NULL;
    
    srandom_r(12345, &rand_data);
}

void function_good() {
    struct random_data rand_data;
    char rand_state[128];
    int fd;
    unsigned int seed;
    
    rand_data.state = (int32_t *)rand_state;
    rand_data.fptr = NULL;
    rand_data.rptr = NULL;
    rand_data.rand_type = 3;
    rand_data.rand_deg = 31;
    rand_data.rand_sep = 3;
    rand_data.end_ptr = NULL;
    
    fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, &seed, sizeof(seed));
        close(fd);
        srandom_r(seed, &rand_data);
    } else {
        srandom_r(time(NULL), &rand_data);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}