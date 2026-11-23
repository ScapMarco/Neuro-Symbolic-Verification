#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md5_final(unsigned char *digest, const char *input) {
    // Simulate MD5 hash calculation
    memset(digest, 0, 16);
    for (int i = 0; i < strlen(input) && i < 16; i++) {
        digest[i] = input[i];
    }
}

void sha256_final(unsigned char *digest, const char *input) {
    // Simulate SHA-256 hash calculation
    memset(digest, 0, 32);
    for (int i = 0; i < strlen(input) && i < 32; i++) {
        digest[i] = input[i];
    }
}

void function_bad() {
    unsigned char digest[16];
    const char *data = "sensitive_data";
    md5_final(digest, data);
    printf("MD5 hash computed\n");
}

void function_good() {
    unsigned char digest[32];
    const char *data = "sensitive_data";
    sha256_final(digest, data);
    printf("SHA-256 hash computed\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}