#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <string.h>

void my_drand48(double *value) {
    *value = (double)rand() / RAND_MAX;
}

void function_bad() {
    double session_token;
    my_drand48(&session_token);
    // Use of weak PRNG for session token
    (void)session_token;
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        double session_token;
        read(fd, &session_token, sizeof(session_token));
        close(fd);
        // Use of cryptographically secure PRNG for session token
        (void)session_token;
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}