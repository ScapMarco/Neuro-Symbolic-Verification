#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

int my_random(int max) {
    return rand() % max;
}

void function_bad() {
    int session_token = my_random(1000000);
    printf("Bad session token: %d\n", session_token);
}

void function_good() {
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp) {
        int session_token;
        fread(&session_token, sizeof(session_token), 1, fp);
        fclose(fp);
        printf("Good session token: %d\n", session_token);
    } else {
        srand(time(NULL));
        int session_token = rand();
        printf("Good session token (fallback): %d\n", session_token);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}