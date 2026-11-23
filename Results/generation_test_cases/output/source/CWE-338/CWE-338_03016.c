#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

int my_random() {
    return rand();
}

void function_bad() {
    int session_token = my_random();
    printf("Bad session token: %d\n", session_token);
}

void function_good() {
    int session_token;
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, &session_token, sizeof(session_token));
        close(fd);
        printf("Good session token: %d\n", session_token);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}