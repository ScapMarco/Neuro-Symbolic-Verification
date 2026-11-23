#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mdc2(const char* input, unsigned char* output) {
    // Weak cryptographic primitive - stub implementation
    for (int i = 0; i < 16; i++) {
        output[i] = input[i % strlen(input)] ^ i;
    }
}

void sha256(const char* input, unsigned char* output) {
    // Strong cryptographic primitive - stub implementation
    for (int i = 0; i < 32; i++) {
        output[i] = input[i % strlen(input)] + i;
    }
}

void function_bad() {
    char data[] = "sensitive_data";
    unsigned char hash[16];
    mdc2(data, hash);
}

void function_good() {
    char data[] = "sensitive_data";
    unsigned char hash[32];
    sha256(data, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}