#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc4_set_key(unsigned char *key, int keylen) {
    // Stub implementation of broken RC4 algorithm
    printf("RC4 key set with length: %d\n", keylen);
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    // Stub implementation of SHA-256 algorithm
    printf("SHA-256 computed on %d bytes\n", len);
    memset(output, 0x42, 32); // Fill with dummy data
}

void function_bad() {
    unsigned char key[16] = "abcdefghijklmnop";
    rc4_set_key(key, 16);
}

void function_good() {
    unsigned char input[16] = "abcdefghijklmnop";
    unsigned char output[32];
    sha256(input, 16, output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}