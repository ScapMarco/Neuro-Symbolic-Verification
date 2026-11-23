#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void my_drand48(double *val) {
    *val = (double)rand() / RAND_MAX;
}

void function_bad() {
    double session_token;
    my_drand48(&session_token);
    printf("Weak session token generated: %f\n", session_token);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd == -1) {
        return;
    }
    double session_token;
    if (read(fd, &session_token, sizeof(session_token)) == sizeof(session_token)) {
        printf("Strong session token generated: %f\n", session_token);
    }
    close(fd);
}

int main() {
    function_bad();
    function_good();
    return 0;
}