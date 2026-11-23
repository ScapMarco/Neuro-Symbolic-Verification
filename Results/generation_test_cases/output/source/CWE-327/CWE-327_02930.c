#include <stdio.h>
#include <string.h>
#include <stdlib.h>

// Weak cryptographic primitive sink function
void mdc2_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Simulate a weak hash function (MD2-like behavior)
    for (int i = 0; i < 16; i++) {
        digest[i] = 0;
    }
    for (size_t i = 0; i < len; i++) {
        digest[i % 16] ^= data[i];
    }
}

// Safe cryptographic primitive function
void sha256_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Simulate a secure hash function (SHA-256-like behavior)
    for (int i = 0; i < 32; i++) {
        digest[i] = 0;
    }
    for (size_t i = 0; i < len; i++) {
        digest[i % 32] ^= data[i];
    }
}

void function_bad() {
    const char *input = "test data for weak hash";
    unsigned char digest[16];
    mdc2_final(digest, (unsigned char *)input, strlen(input));
}

void function_good() {
    const char *input = "test data for secure hash";
    unsigned char digest[32];
    sha256_final(digest, (unsigned char *)input, strlen(input));
}

int main() {
    function_bad();
    function_good();
    return 0;
}