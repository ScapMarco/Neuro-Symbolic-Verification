#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

long int random() {
    return rand();
}

void generate_session_token(char* token, int length) {
    for (int i = 0; i < length; i++) {
        token[i] = 'a' + (random() % 26);
    }
    token[length] = '\0';
}

void function_bad() {
    char session_token[17];
    srand(12345); // Weak PRNG initialization
    generate_session_token(session_token, 16);
    printf("Bad token: %s\n", session_token);
}

void function_good() {
    char session_token[17];
    FILE* urandom = fopen("/dev/urandom", "r");
    if (urandom) {
        fread(session_token, 1, 16, urandom);
        fclose(urandom);
        for (int i = 0; i < 16; i++) {
            session_token[i] = 'a' + (session_token[i] % 26);
        }
    } else {
        srand(54321);
        generate_session_token(session_token, 16);
    }
    session_token[16] = '\0';
    printf("Good token: %s\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}