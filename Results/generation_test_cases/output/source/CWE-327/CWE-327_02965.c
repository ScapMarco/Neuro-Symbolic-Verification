#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_set_key(unsigned char *key, int keylen) {
    // Stub implementation for RC2 weak cryptographic algorithm
    if (keylen < 5 || keylen > 128) {
        return;
    }
    // Simulate weak key setup
    unsigned char dummy[16];
    for (int i = 0; i < 16; i++) {
        dummy[i] = key[i % keylen];
    }
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    // Stub implementation for SHA-256 secure cryptographic algorithm
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + len);
    }
}

void function_bad() {
    unsigned char key[16] = "weakkey123456789";
    rc2_set_key(key, 16);
}

void function_good() {
    unsigned char input[10] = "securedata";
    unsigned char output[32];
    sha256(input, 10, output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}