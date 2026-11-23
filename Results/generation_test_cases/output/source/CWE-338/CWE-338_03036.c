#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void my_drand48(long *value) {
    *value = lrand48();
}

void function_bad() {
    long session_token;
    my_drand48(&session_token);
    // Use of weak PRNG for security token
}

void function_good() {
    long session_token;
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, &session_token, sizeof(session_token));
        close(fd);
    }
    // Use of cryptographically secure PRNG for security token
}

int main() {
    function_bad();
    function_good();
    return 0;
}