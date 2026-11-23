#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int rand(void);

void function_bad() {
    int session_token[4];
    session_token[0] = rand();
    session_token[1] = rand();
    session_token[2] = rand();
    session_token[3] = rand();
    
    printf("Weak token: %d %d %d %d\n", session_token[0], session_token[1], session_token[2], session_token[3]);
}

void function_good() {
    int session_token[4];
    FILE* urandom = fopen("/dev/urandom", "r");
    if (urandom) {
        fread(session_token, sizeof(int), 4, urandom);
        fclose(urandom);
        printf("Strong token: %d %d %d %d\n", session_token[0], session_token[1], session_token[2], session_token[3]);
    } else {
        session_token[0] = rand();
        session_token[1] = rand();
        session_token[2] = rand();
        session_token[3] = rand();
        printf("Fallback weak token: %d %d %d %d\n", session_token[0], session_token[1], session_token[2], session_token[3]);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}