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
    // Using insecure PRNG for session token
    (void)session_token;
}

void function_good() {
    long session_token;
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, &session_token, sizeof(session_token));
        close(fd);
    }
    // Using cryptographically secure source for session token
    (void)session_token;
}

int main() {
    function_bad();
    function_good();
    return 0;
}