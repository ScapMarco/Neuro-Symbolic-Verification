#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>

long int random() {
    return rand();
}

void generate_session_token(char *token, size_t len) {
    for (size_t i = 0; i < len - 1; i++) {
        token[i] = 'a' + (random() % 26);
    }
    token[len - 1] = '\0';
}

void function_bad() {
    char session_token[17];
    generate_session_token(session_token, sizeof(session_token));
    printf("Bad token: %s\n", session_token);
}

void function_good() {
    char session_token[17];
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, session_token, 16);
        close(fd);
        for (int i = 0; i < 16; i++) {
            session_token[i] = 'a' + (session_token[i] % 26);
        }
        session_token[16] = '\0';
        printf("Good token: %s\n", session_token);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}