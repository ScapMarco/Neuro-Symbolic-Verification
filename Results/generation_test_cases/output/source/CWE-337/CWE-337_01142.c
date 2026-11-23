#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

int function_bad()
{
    struct random_data rand_data;
    char rand_state[1024];
    int seed = 12345;  // hardcoded literal seed - vulnerable to predictability
    initstate_r(seed, rand_state, sizeof(rand_state), &rand_data);
    srandom_r(seed, &rand_data);
    int result;
    random_r(&rand_data, &result);
    return result % 100;
}

int function_good()
{
    struct random_data rand_data;
    char rand_state[1024];
    int fd = open("/dev/urandom", O_RDONLY);
    int seed;
    if (read(fd, &seed, sizeof(seed)) == sizeof(seed)) {
        initstate_r(seed, rand_state, sizeof(rand_state), &rand_data);
        srandom_r(seed, &rand_data);
    }
    close(fd);
    int result;
    random_r(&rand_data, &result);
    return result % 100;
}

int main()
{
    function_bad();
    function_good();
    return 0;
}