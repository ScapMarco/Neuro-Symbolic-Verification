#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void random_generator(int *buf, size_t len) {
    for (size_t i = 0; i < len; i++) {
        buf[i] = rand() % 256;
    }
}

void function_bad() {
    int session_token[16];
    random_generator(session_token, 16);
    printf("Weak token generated: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", session_token[i]);
    }
    printf("\n");
}

void function_good() {
    int session_token[16];
    FILE *fp = fopen("/dev/urandom", "rb");
    if (fp) {
        fread(session_token, 1, 16, fp);
        fclose(fp);
    } else {
        for (int i = 0; i < 16; i++) {
            session_token[i] = rand() % 256;
        }
    }
    printf("Strong token generated: ");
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