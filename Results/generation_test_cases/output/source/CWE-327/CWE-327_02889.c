#include <stdio.h>
#include <string.h>
#include <stdlib.h>

// Weak cryptographic primitive sink function
void mdc2_final(unsigned char *data, unsigned int len, unsigned char *digest) {
    // Simulate weak MD2 hash (actually just a dummy implementation)
    for (int i = 0; i < 16; i++) {
        digest[i] = data[i % len] ^ i;
    }
}

// Safe cryptographic primitive replacement
void sha256_final(unsigned char *data, unsigned int len, unsigned char *digest) {
    // Simulate SHA-256 hash (dummy implementation)
    for (int i = 0; i < 32; i++) {
        digest[i] = data[i % len] + i;
    }
}

void function_bad() {
    char input[] = "sensitive_data";
    unsigned char digest[16];
    mdc2_final((unsigned char*)input, strlen(input), digest);
}

void function_good() {
    char input[] = "sensitive_data";
    unsigned char digest[32];
    sha256_final((unsigned char*)input, strlen(input), digest);
}

int main() {
    function_bad();
    function_good();
    return 0;
}