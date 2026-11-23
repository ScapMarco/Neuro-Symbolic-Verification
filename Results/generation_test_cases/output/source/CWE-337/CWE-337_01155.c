#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

void function_bad() {
    srand(12345);
    int random_value = rand();
    printf("Bad seed value: %d\n", random_value);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        int seed;
        read(fd, &seed, sizeof(seed));
        close(fd);
        srand(seed);
        int random_value = rand();
        printf("Good seed value: %d\n", random_value);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}