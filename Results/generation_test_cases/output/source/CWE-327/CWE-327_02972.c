#include <stdio.h>
#include <string.h>
#include <stdint.h>

void des_encrypt(const char* input, char* output) {
    // Simulate weak DES encryption
    for (int i = 0; i < 8; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void sha256(const char* input, char* output) {
    // Simulate SHA-256 hashing
    for (int i = 0; i < 32; i++) {
        output[i] = input[i % 8] + i;
    }
}

void function_bad() {
    char input[9] = "password";
    char output[9];
    des_encrypt(input, output);
    printf("DES encrypted: %s\n", output);
}

void function_good() {
    char input[9] = "password";
    char output[33];
    sha256(input, output);
    printf("SHA-256 hashed: %s\n", output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}