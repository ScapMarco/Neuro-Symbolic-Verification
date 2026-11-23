#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_encrypt(char* input, char* output) {
    // Weak DES encryption stub
    for (int i = 0; i < 8; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void sha256(char* input, char* output) {
    // Strong SHA-256 hash stub
    for (int i = 0; i < 32; i++) {
        output[i] = input[i % 16] + i;
    }
}

void function_bad() {
    char data[100] = "sensitive_data_for_encryption";
    char encrypted[100];
    des_encrypt(data, encrypted);
}

void function_good() {
    char data[100] = "sensitive_data_for_encryption";
    char hashed[100];
    sha256(data, hashed);
}

int main() {
    function_bad();
    function_good();
    return 0;
}