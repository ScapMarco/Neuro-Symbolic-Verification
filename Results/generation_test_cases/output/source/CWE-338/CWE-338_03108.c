#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <stdio.h>

double drand48_wrapper(double *val) {
    *val = (double)rand() / RAND_MAX;
    return *val;
}

void function_bad() {
    double session_token;
    drand48_wrapper(&session_token);
    printf("Weak session token: %f\n", session_token);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    double session_token;
    read(fd, &session_token, sizeof(session_token));
    close(fd);
    printf("Strong session token: %f\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}