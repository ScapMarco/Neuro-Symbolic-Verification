#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_encrypt(char* input, char* output) {
    // Simulate a weak DES encryption
    for (int i = 0; i < 8; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void sha256(char* input, char* output) {
    // Simulate a strong SHA-256 hash
    for (int i = 0; i < 32; i++) {
        output[i] = input[i % 16] + i;
    }
}

void function_bad() {
    char data[10] = "hello123";
    char encrypted[10];
    des_encrypt(data, encrypted);
    printf("Weak encryption result: %s\n", encrypted);
}

void function_good() {
    char data[10] = "hello123";
    char hashed[33];
    sha256(data, hashed);
    printf("Strong hash result: %s\n", hashed);
}

int main() {
    function_bad();
    function_good();
    return 0;
}