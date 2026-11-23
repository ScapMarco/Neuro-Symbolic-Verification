#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int rand_r(unsigned int *seed);

void function_bad() {
    unsigned int session_token;
    unsigned int seed = time(NULL);
    session_token = rand_r(&seed);
    printf("Weak session token: %u\n", session_token);
}

void function_good() {
    unsigned int session_token;
    FILE *urandom = fopen("/dev/urandom", "r");
    if (urandom) {
        fread(&session_token, sizeof(session_token), 1, urandom);
        fclose(urandom);
    } else {
        session_token = 0;
    }
    printf("Strong session token: %u\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}