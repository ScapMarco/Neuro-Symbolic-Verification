#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

long session_token_bad;
long session_token_good;

void function_bad() {
    session_token_bad = lrand48();
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, &session_token_good, sizeof(session_token_good));
        close(fd);
    } else {
        session_token_good = lrand48();
    }
}

int main() {
    function_bad();
    function_good();
    printf("Bad token: %ld\n", session_token_bad);
    printf("Good token: %ld\n", session_token_good);
    return 0;
}