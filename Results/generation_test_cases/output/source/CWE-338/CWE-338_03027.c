#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void my_drand48(double *value) {
    *value = (double)rand() / RAND_MAX;
}

void function_bad() {
    double session_token;
    my_drand48(&session_token);
    printf("Weak session token: %f\n", session_token);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        double session_token;
        read(fd, &session_token, sizeof(session_token));
        close(fd);
        printf("Strong session token: %f\n", session_token);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}