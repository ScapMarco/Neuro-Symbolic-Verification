#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

long int lrand48(void);

void function_bad() {
    long session_token = lrand48();
    printf("Weak session token: %ld\n", session_token);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    long session_token;
    read(fd, &session_token, sizeof(session_token));
    close(fd);
    printf("Strong session token: %ld\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}