#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int rand_r(unsigned int *seed);

void function_bad() {
    unsigned int seed = 12345;
    int session_token = rand_r(&seed);
    printf("Weak session token: %d\n", session_token);
}

void function_good() {
    int session_token;
    FILE *fp = fopen("/dev/urandom", "r");
    if (fp != NULL) {
        fread(&session_token, sizeof(session_token), 1, fp);
        fclose(fp);
        printf("Strong session token: %d\n", session_token);
    } else {
        printf("Failed to generate strong token\n");
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}