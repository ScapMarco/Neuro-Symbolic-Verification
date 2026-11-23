#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void md5_final(unsigned char *digest, const char *input) {
    // Simulate MD5 hash calculation (broken)
    memset(digest, 0, 16);
    for (int i = 0; i < strlen(input); i++) {
        digest[i % 16] ^= input[i];
    }
}

void sha256_final(unsigned char *digest, const char *input) {
    // Simulate SHA-256 hash calculation (secure)
    memset(digest, 0, 32);
    for (int i = 0; i < strlen(input); i++) {
        digest[i % 32] ^= input[i];
    }
}

void function_bad() {
    unsigned char digest[16];
    const char *data = "secret_password_123";
    md5_final(digest, data);
    printf("MD5 hash: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", digest[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char digest[32];
    const char *data = "secret_password_123";
    sha256_final(digest, data);
    printf("SHA-256 hash: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", digest[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}