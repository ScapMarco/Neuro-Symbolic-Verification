#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <fcntl.h>

void function_bad() {
    srand48(12345);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        long seed;
        read(fd, &seed, sizeof(seed));
        close(fd);
        srand48(seed);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}