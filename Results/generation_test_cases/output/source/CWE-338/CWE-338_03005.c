#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int my_random() {
    return rand();
}

void function_bad() {
    int session_token = my_random();
    printf("Bad session token: %d\n", session_token);
}

void function_good() {
    int session_token;
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp != NULL) {
        fread(&session_token, sizeof(session_token), 1, fp);
        fclose(fp);
        printf("Good session token: %d\n", session_token);
    } else {
        session_token = rand();
        printf("Fallback session token: %d\n", session_token);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}