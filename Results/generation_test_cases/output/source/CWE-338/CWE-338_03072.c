#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int rand(void);

void function_bad() {
    int session_token = rand();
    printf("Session token (weak PRNG): %d\n", session_token);
}

void function_good() {
    int session_token;
    FILE* urandom = fopen("/dev/urandom", "r");
    if (urandom) {
        fread(&session_token, sizeof(session_token), 1, urandom);
        fclose(urandom);
    } else {
        session_token = rand();
    }
    printf("Session token (strong PRNG): %d\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}