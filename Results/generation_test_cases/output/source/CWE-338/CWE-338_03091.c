#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

int random_int(int max) {
    return rand() % max;
}

void function_bad() {
    int session_token = random_int(1000000);
    printf("Bad session token: %d\n", session_token);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    int session_token;
    read(fd, &session_token, sizeof(session_token));
    close(fd);
    printf("Good session token: %d\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}