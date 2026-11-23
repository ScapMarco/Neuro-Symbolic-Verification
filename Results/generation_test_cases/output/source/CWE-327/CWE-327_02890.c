#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md5_transform(const unsigned char *input, unsigned char *output) {
    // Simulate MD5 hash calculation (broken algorithm)
    for (int i = 0; i < 16; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void sha256_transform(const unsigned char *input, unsigned char *output) {
    // Simulate SHA-256 hash calculation (secure algorithm)
    for (int i = 0; i < 32; i++) {
        output[i] = input[i] ^ 0xAA;
    }
}

void function_bad() {
    unsigned char data[] = "sensitive_data";
    unsigned char result[16];
    md5_transform(data, result);
    printf("MD5 result: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", result[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char data[] = "sensitive_data";
    unsigned char result[32];
    sha256_transform(data, result);
    printf("SHA256 result: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", result[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}