#include <stdio.h>
#include <string.h>
#include <stdint.h>

void md4(const unsigned char *input, size_t len, unsigned char *output) {
    // Stub implementation for MD4 - vulnerable hash function
    memset(output, 0, 16);
    for (size_t i = 0; i < len && i < 16; i++) {
        output[i] = input[i];
    }
}

void sha256(const unsigned char *input, size_t len, unsigned char *output) {
    // Stub implementation for SHA-256 - secure hash function
    memset(output, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void function_bad() {
    const char *data = "secret";
    unsigned char hash[16];
    md4((const unsigned char *)data, strlen(data), hash);
}

void function_good() {
    const char *data = "secret";
    unsigned char hash[32];
    sha256((const unsigned char *)data, strlen(data), hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}