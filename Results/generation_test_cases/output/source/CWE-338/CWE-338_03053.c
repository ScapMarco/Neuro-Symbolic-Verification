#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

int rand(void);

void sink_function(int* session_token) {
    printf("Session token generated: %d\n", *session_token);
}

void function_bad() {
    int session_token;
    srand(time(NULL));
    session_token = rand();
    sink_function(&session_token);
}

void function_good() {
    int session_token;
    FILE* urandom = fopen("/dev/urandom", "r");
    if (urandom != NULL) {
        fread(&session_token, sizeof(session_token), 1, urandom);
        fclose(urandom);
    } else {
        session_token = rand();
    }
    sink_function(&session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}