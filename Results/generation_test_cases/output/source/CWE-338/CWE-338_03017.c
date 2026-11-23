#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

double my_drand48() {
    return (double)rand() / RAND_MAX;
}

void function_bad() {
    double session_token;
    session_token = my_drand48();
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