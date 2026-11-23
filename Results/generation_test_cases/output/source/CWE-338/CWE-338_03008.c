#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int my_random() {
    return rand() % 1000;
}

void function_bad() {
    int session_token = my_random();
    printf("Bad session token: %d\n", session_token);
}

void function_good() {
    int session_token = 0;
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        fread(&session_token, sizeof(session_token), 1, fp);
        fclose(fp);
    } else {
        session_token = rand() % 1000;
    }
    printf("Good session token: %d\n", session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}