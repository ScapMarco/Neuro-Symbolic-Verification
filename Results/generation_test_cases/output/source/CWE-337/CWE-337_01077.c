#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <fcntl.h>

void function_bad() {
    srand(12345);
    int r = rand();
    printf("Bad seed result: %d\n", r);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        int seed;
        read(fd, &seed, sizeof(seed));
        close(fd);
        srand(seed);
        int r = rand();
        printf("Good seed result: %d\n", r);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}