#include <stdlib.h>
#include <sys/types.h>
#include <unistd.h>
#include <fcntl.h>

void function_bad() {
    srand48(12345);
    long int r = lrand48();
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        unsigned long seed;
        if (read(fd, &seed, sizeof(seed)) == sizeof(seed)) {
            srand48(seed);
        }
        close(fd);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}