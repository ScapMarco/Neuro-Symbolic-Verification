#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

long mrand48(void);

void function_bad() {
    long session_token = mrand48();
    printf("Weak session token: %ld\n", session_token);
}

void function_good() {
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd == -1) {
        return;
    }
    long session_token;
    if (read(fd, &session_token, sizeof(session_token)) == sizeof(session_token)) {
        printf("Strong session token: %ld\n", session_token);
    }
    close(fd);
}

int main() {
    function_bad();
    function_good();
    return 0;
}