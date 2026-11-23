#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mdc2_init(const char* data, unsigned char* output) {
    // Simulate a weak cryptographic hash (MD5-like)
    for (int i = 0; i < 16; i++) {
        output[i] = (unsigned char)(i * 17 + data[0]);
    }
}

void sha256(const char* data, unsigned char* output) {
    // Simulate a strong cryptographic hash (SHA-256-like)
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i * 23 + data[0] * 7);
    }
}

void function_bad() {
    char input[] = "sensitive_data";
    unsigned char hash[16];
    mdc2_init(input, hash);
}

void function_good() {
    char input[] = "sensitive_data";
    unsigned char hash[32];
    sha256(input, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}