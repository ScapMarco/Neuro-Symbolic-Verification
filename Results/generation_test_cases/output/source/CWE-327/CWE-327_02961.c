#include <stdio.h>
#include <string.h>
#include <stdlib.h>

// Weak cryptographic primitive sink function
void mdc2_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Simulate a weak hash function (MD2/MD5-like behavior)
    for (int i = 0; i < 16; i++) {
        digest[i] = data[i % len] ^ i;
    }
}

// Safe cryptographic primitive replacement
void sha256_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Simulate a strong hash function (SHA-256-like behavior)
    for (int i = 0; i < 32; i++) {
        digest[i] = (data[i % len] + i) % 256;
    }
}

void function_bad() {
    unsigned char data[] = "Sensitive data for hashing";
    unsigned char digest[16];
    
    // Vulnerable call to weak cryptographic algorithm
    mdc2_final(digest, data, strlen((char*)data));
    
    printf("Weak hash result: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", digest[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char data[] = "Sensitive data for hashing";
    unsigned char digest[32];
    
    // Safe call to strong cryptographic algorithm
    sha256_final(digest, data, strlen((char*)data));
    
    printf("Strong hash result: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", digest[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}