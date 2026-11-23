#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int my_random(int max) {
    return rand() % max;
}

void function_bad() {
    int session_token = my_random(1000000);
    printf("Bad session token: %d\n", session_token);
}

void function_good() {
    int session_token;
    FILE* urandom = fopen("/dev/urandom", "r");
    if (urandom) {
        fread(&session_token, sizeof(session_token), 1, urandom);
        fclose(urandom);
    } else {
        session_token = rand() % 1000000;
    }
    printf("Good session token: %d\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}