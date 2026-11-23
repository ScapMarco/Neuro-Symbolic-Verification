#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

void random_fill(int *buffer, size_t length) {
    for (size_t i = 0; i < length; i++) {
        buffer[i] = rand() % 256;
    }
}

void random_secure(int *buffer, size_t length) {
    FILE *fp = fopen("/dev/urandom", "rb");
    if (fp != NULL) {
        fread(buffer, sizeof(int), length, fp);
        fclose(fp);
    } else {
        for (size_t i = 0; i < length; i++) {
            buffer[i] = rand() % 256;
        }
    }
}

void function_bad() {
    int session_token[16];
    random_fill(session_token, 16);
    printf("Insecure session token generated: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", session_token[i]);
    }
    printf("\n");
}

void function_good() {
    int session_token[16];
    random_secure(session_token, 16);
    printf("Secure session token generated: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", session_token[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}