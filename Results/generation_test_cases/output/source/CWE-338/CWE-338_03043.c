#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

long lrand48(void);

void function_bad() {
    long session_token = lrand48();
    printf("Session token (weak PRNG): %ld\n", session_token);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    long session_token;
    read(fd, &session_token, sizeof(session_token));
    close(fd);
    printf("Session token (strong PRNG): %ld\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}