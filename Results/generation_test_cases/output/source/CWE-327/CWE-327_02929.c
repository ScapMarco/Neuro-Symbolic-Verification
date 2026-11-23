#include <stdio.h>
#include <string.h>
#include <stdint.h>

void md5(const char* input, uint8_t* output) {
    // Simulate MD5 hash calculation
    memset(output, 0, 16);
    for (int i = 0; i < strlen(input) && i < 16; i++) {
        output[i] = input[i];
    }
}

void sha256(const char* input, uint8_t* output) {
    // Simulate SHA-256 hash calculation
    memset(output, 0, 32);
    for (int i = 0; i < strlen(input) && i < 32; i++) {
        output[i] = input[i];
    }
}

void function_bad() {
    char data[] = "secret";
    uint8_t hash[16];
    md5(data, hash);
    printf("MD5 hash: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

void function_good() {
    char data[] = "secret";
    uint8_t hash[32];
    sha256(data, hash);
    printf("SHA-256 hash: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}