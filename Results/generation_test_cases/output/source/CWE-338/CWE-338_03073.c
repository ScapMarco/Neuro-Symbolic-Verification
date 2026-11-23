#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>

long int random() {
    return rand();
}

void generate_session_token_bad(char *token, int len) {
    int i;
    for (i = 0; i < len - 1; i++) {
        token[i] = 'A' + (random() % 26);
    }
    token[len - 1] = '\0';
}

void generate_session_token_good(char *token, int len) {
    int i;
    int fd = open("/dev/urandom", O_RDONLY);
    if (fd != -1) {
        read(fd, token, len - 1);
        close(fd);
        for (i = 0; i < len - 1; i++) {
            token[i] = 'A' + (token[i] % 26);
        }
    } else {
        for (i = 0; i < len - 1; i++) {
            token[i] = 'A' + (random() % 26);
        }
    }
    token[len - 1] = '\0';
}

void function_bad() {
    char session_token[33];
    generate_session_token_bad(session_token, 33);
    printf("Bad token: %s\n", session_token);
}

void function_good() {
    char session_token[33];
    generate_session_token_good(session_token, 33);
    printf("Good token: %s\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}