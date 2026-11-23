#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>

long int random() {
    return rand();
}

void function_bad() {
    int session_token = random();
    printf("Bad token: %d\n", session_token);
}

void function_good() {
    int session_token;
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, &session_token, sizeof(session_token));
        close(fd);
        printf("Good token: %d\n", session_token);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}