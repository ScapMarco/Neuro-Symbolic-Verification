#include <stdlib.h>
#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void my_drand48(double *val) {
    *val = 0.123456789;
}

void function_bad() {
    double session_token;
    my_drand48(&session_token);
    printf("Weak session token: %f\n", session_token);
}

void function_good() {
    unsigned char session_token[8];
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, session_token, 8);
        close(fd);
        printf("Strong session token: ");
        for (int i = 0; i < 8; i++) {
            printf("%02x", session_token[i]);
        }
        printf("\n");
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}