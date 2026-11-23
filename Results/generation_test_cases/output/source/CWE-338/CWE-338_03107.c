#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

int rand_r(unsigned int *seed);

void sink_function(unsigned int *session_token) {
    printf("Session token: %u\n", *session_token);
}

void function_bad() {
    unsigned int session_token;
    unsigned int seed = (unsigned int)time(NULL);
    session_token = rand_r(&seed);
    sink_function(&session_token);
}

void function_good() {
    unsigned int session_token;
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp != NULL) {
        fread(&session_token, sizeof(session_token), 1, fp);
        fclose(fp);
    } else {
        session_token = (unsigned int)time(NULL);
    }
    sink_function(&session_token);
}

int main() {
    function_bad();
    function_good();
    return 0;
}